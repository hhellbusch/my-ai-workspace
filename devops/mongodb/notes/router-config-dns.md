---
review:
  status: unreviewed
  notes: "2026-10-08, reworded 2026-12-26. A model built to understand something observed, not a finding. DNS timings, nsswitch, and dnsmasq config were not measured on the routers. MongoDB ticket text is from the public Jira summaries."
---

# Router-to-config DNS — cause, symptom, or the loop

> **Audience:** Whoever is deciding whether the next capture on the mongos hosts is DNSMasq, NSS, or the mongos process itself.
>
> **Purpose:** Show why slow local DNS and dropped config-server connections can each produce the other, and which measurement splits them.

This note started from watching a sharded cluster: connections between the mongos routers and the config servers kept dropping, while MongoDB logged many DNS lookups that took several seconds each.
The lookups went to a local DNSMasq and did not show up as DNS leaving the host.
What follows is an attempt to understand how those two things can belong together.
It is a way to think and a list of measurements, not a report of what the cause was.

---

## What is steady state

Clients talk to mongos.
mongos talks to the shards that hold the data, and to the config server replica set that stores the map of which chunks live where.
The config-server sockets are supposed to stay open.
DNS is on the path that opens a socket, not on the path that uses one.

```mermaid
flowchart LR
  APP[clients] --> MS[mongos]
  MS -->|query| SH[shard data nodes]
  MS -->|metadata on an open socket| CS[config servers]
```

A resolver timeout does not reset a TCP session that is already up.
It delays the next handshake.
MongoDB then records the peer as failed once the connect deadline passes.
The public ticket [SERVER-53662](https://jira.mongodb.org/browse/SERVER-53662) shows that pair of lines together: `DNS resolution while connecting to <host> took Nms`, then `Marking host <host> as failed` with `NetworkInterfaceExceededTimeLimit: Couldn't get a connection within the time limit`.
Live-socket resets and idle timeouts are a different event.
They still cause a reconnect, and the reconnect is where DNS shows up.

---

## Where the seconds go

mongos resolves the config host with `getaddrinfo` on a networking thread, and the warning is that call's wall time.
Wall time includes a slow answer, and it also includes the thread sitting runnable while the process is starved.
Three clocks can print the same line.

```mermaid
flowchart TB
  MS[mongos executor]
  NSS["getaddrinfo — nsswitch, search list, A and AAAA"]
  DM[DNSMasq on 127.0.0.1]
  FWD[DNSMasq forward]
  CS[config server]

  MS -->|open socket| NSS
  NSS --> DM
  DM -->|cache miss| FWD
  FWD -->|answer or timeout| DM
  DM --> NSS
  NSS --> MS
  MS -->|TCP handshake| CS
```

| Clock | What it measures | Fast result means |
|-------|------------------|-------------------|
| `dig @127.0.0.1` | DNSMasq, one query, no NSS | The cache or the forward answered |
| `getent hosts` | The call mongos makes | NSS, search suffixes, AAAA, mdns, or sssd are quiet |
| MongoDB's warning | Wall time on the executor thread | The thread actually got through `getaddrinfo` quickly |

A cache hit from DNSMasq is sub-millisecond.
Multi-second answers to `127.0.0.1` mean something is waiting out a timeout.
Common shapes, given traffic that never leaves the host: DNSMasq forwards and the forward is dropped on the box, the forward target is another local resolver that does not answer, or AAAA queries die while A queries do not.
`dig` of an A record will look healthy in that last case.
`getaddrinfo` asks for both.

DNSMasq's upstream default is 150 concurrent forwards (`--dns-forward-max`).
Past that it refuses new ones, and glibc waits out `resolv.conf` (default timeout 5 seconds, two attempts) even though the packet never left.
One thread doing two-second lookups back to back gets through about thirty a minute.
Many more than that means they overlap.
The overlap is across routers on the host, or across the extra queries one `getaddrinfo` emits (search suffixes, A and AAAA).

---

## The same log line, three ways

```mermaid
flowchart TD
  start[Slow DNS warnings and config connections failing]
  start --> dig[Time dig @127.0.0.1 for a config hostname]
  dig --> digslow{dig takes seconds?}
  digslow -->|yes| box[DNSMasq is in a timeout: forward drop, dead local upstream, or the forward queue]
  digslow -->|no| getent[Time getent hosts for the same name]
  getent --> getslow{getent takes seconds?}
  getslow -->|yes| nss[The stall is in NSS. dig never walks that path.]
  getslow -->|no| proc[The resolver is fine. The MongoDB timer is the router process.]
```

MongoDB has already hit the third branch in the field.
[SERVER-53662](https://jira.mongodb.org/browse/SERVER-53662) describes the warnings on one mongos while the rest of the cluster stayed quiet, and suspects a slowdown inside that process.
Putting the names in `/etc/hosts` did not stop the warnings.
The ticket was closed as "Gone away", so the suspicion was never confirmed.
[SERVER-89509](https://jira.mongodb.org/browse/SERVER-89509) is the same report on 5.0.22 and was closed as works as designed.
The closing rationale is not in the public summary, so the hosts-file observation is the part this note relies on: the warning can fire when a normal DNS round trip is not the slow part.

On 6.2 and later, `taskExecutorPoolSize` is fixed at 1 ([SERVER-102410](https://jira.mongodb.org/browse/SERVER-102410)).
One reactor thread does the egress work, and it resolves serially.
A synchronous resolve that takes seconds stops heartbeats and new handshakes on that router for the same interval.

---

## How the two feed each other

```mermaid
flowchart LR
  A[config connection misses its deadline] --> B[routers open replacements together]
  B --> C[getaddrinfo pile-up on each host]
  C --> D[DNSMasq queue or NSS timeout]
  D --> E[handshake still pending when the deadline fires]
  E --> A
```

A short config-server blip is enough to start it.
Every router reconnects at once, the lookups overlap, the replacements miss their deadline, and the next wave starts.
The first dropped socket can be ordinary.
The volume after that can be the loop.

---

## What is still unchecked

These were not measured on the routers:

- `dig @127.0.0.1` versus `getent hosts` for a config hostname, taken during the event, including a second `dig` immediately after the first.
- Whether DNSMasq's forward packets stay on the box or only the mongos-to-`127.0.0.1` packets do.
- A versus AAAA, and the `search` / `ndots` lines in `resolv.conf`.
- The `hosts:` line in `nsswitch.conf`.
- Whether the MongoDB lines are `NetworkInterfaceExceededTimeLimit` on connect, or closes of sockets that were already established.
- `dns-forward-max` and the running DNSMasq config. 150 is the upstream default, not a measured setting.
- MongoDB version, since the single-executor note applies only from 6.2 on.

---

*This content was created with AI assistance. See [AI-DISCLOSURE.md](../../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
