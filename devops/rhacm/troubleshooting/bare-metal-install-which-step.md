---
review:
  status: unreviewed
  notes: "AI-generated 2026-12-26 from a troubleshooting log of 2026-07-02. The log stops before the cause was confirmed, so this page is about the method. Port roles and the order of the steps were checked by a second AI agent against the source of the Red Hat docs, assisted-service and cluster-baremetal-operator, not on a running install."
---

# Which Step Is the Install Stuck In? — Bare Metal Through ACM

> **Audience:** Anyone whose bare-metal install through ACM boots and then stops, above all when the person (or agent) doing the thinking can't log in to the system.
>
> **Purpose:** Find the step that stopped before arguing about the cause. Also: how a wrong answer about where two ports lead came about, and what would have caught it sooner.

---

## The situation

New Dell servers (17th generation, iDRAC10) were being installed through ACM, with the boot image attached as virtual media.
The hosts booted. Then the install stopped.

The first guess was the corporate proxy or a missing certificate.
Then the network team mentioned dropped traffic on TCP 9999 and 6385, and the guess changed.

The log ends there. It doesn't say what the cause turned out to be, and this page doesn't pretend to know.

---

## Find the step first

By default, ACM installs a bare-metal host with the *converged flow* ([assisted-service docs](https://github.com/openshift/assisted-service/blob/master/docs/hive-integration/README.md#bare-metal-operator-integration-using-the-converged-flow)).
The image the host boots sets up two agents, one after the other.
The *Ironic agent* lets the hub inspect and control the machine.
The *assisted agent* then does the OpenShift install.

1. The BMC fetches the image from the hub.
2. The host boots it.
3. The host pulls and starts the Ironic agent, which reports to Ironic on the hub.
4. On Ironic's word the host pulls and starts the assisted agent, which registers with the hub.
5. The install runs and pulls images.
6. The new cluster joins the hub.

Two commands on the hub narrow it down:

```bash
oc get baremetalhost -A
oc get agent -A
```

| What you see | Step | Path to check |
|---|---|---|
| The BMC accepts the image, the host doesn't boot it | 1 | BMC → hub, 6180 and 6183 |
| The host stops early in boot with a `rootfs` or `curl` error | 2 | Host → hub, 443; proxy and certificate |
| The host is up, the `BareMetalHost` stays in `inspecting` (steps 1 and 2 show `inspecting` too: look at the console first) | 3 | Host → registry, 443, for the agent's image; then host → hub, 6385 |
| The `BareMetalHost` is in `provisioning`, and no `Agent` appears | 3 or 4 | Hub → host, 9999; then host → registry and hub, 443 |
| An `Agent` exists but doesn't become ready | 4 | Host → hub, 443; the agent's validation messages |
| The install starts, then hangs | 5 | Host → registry, 443; proxy and pull secret |
| The cluster is up, the hub shows `Unknown` | 6 | Cluster → hub, 6443 |

The table follows from the docs and the source code. The symptoms were not reproduced one by one.

**Firewall or proxy?** Drops seen on 9999 or 6385 need a firewall rule.
No drops doesn't clear the proxy, though: if `noProxy` is too narrow, this traffic goes to the proxy instead.
`noProxy` on the `InfraEnv` must list the hub's API address and control-plane nodes.
`noProxy` on the hub must list the hosts and their BMCs.

Every port with its direction: [ACM bare metal: network ports](../notes/acm-bare-metal-network-requirements.md).
Step 2 in detail: [rootfs download fails](agent-install-rootfs-ssl-failure.md).

---

## The right ports, the wrong machines

The log was right that drops on 9999 and 6385 point at the firewall.
It got two other things wrong:

- It said these are not discovery ports, so the installation itself had likely begun. In the converged flow they are needed before the assisted agent even starts.
- It said Ironic runs on the bootstrap machine of the new cluster. That is how an install *without* a hub works. Through ACM, Ironic runs on the hub.

So the firewall rules it drafted had the right port numbers between the wrong machines.
Such a rule gets approved, gets opened, and changes nothing.

### How that happened

Red Hat documents the same ports in two places: once for an install without a hub, once for ACM.
The log used the first table.

Within two weeks the same answer went into this repository's port reference.
By then the ACM table had been found, and it said something else.
The page noted the difference and told readers to trust the wrong table.
It stayed that way for more than five months.

### What would have caught it

1. **Check that the document describes your kind of install.** A matching port number isn't enough.
2. **Treat a contradiction in the official docs as a finding.** Settle it before writing on.
3. **Ask for source and destination, not only the port.** One dropped packet with the hub's address in it would have settled the question. The log asked for exactly that, but gave its answer before the reply came.

---

## When the agent can't see the system

Here the agent had no access to anything. A person carried questions out and observations back.
That works, and it changes how to ask:

- **Ask for the one observation that splits the possibilities.** "Does an `Agent` exist?" beats a page of commands. The log sent three blocks of commands at once; two short ones would have done.
- **Say what each answer would mean before you get it.** Then the person at the keyboard can stop as soon as it's clear.
- **Carry general words only.** Product, version, port, direction, state. No host names, addresses or logs. That also keeps the notes fit to share.
- **Write down how it ended.** This log doesn't, so nobody can tell from it which guess was right. One line would have made it twice as useful.

---

## Dell notes that hold

From the OpenShift 4.20 docs, for virtual media:

- Use `idrac-virtualmedia://` for the BMC address. `redfish-virtualmedia://` doesn't work on Dell hardware.
- Firmware listed as tested on the 17th generation (iDRAC10): 1.20.25.00, 1.20.60.50 and 1.20.70.50. That list is for installs without a hub.
- Set *Attach Mode* to *AutoAttach* in the iDRAC console.

---

*This content was created with AI assistance. See [AI-DISCLOSURE.md](../../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
