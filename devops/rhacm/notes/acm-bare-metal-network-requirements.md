---
review:
  status: unreviewed
  notes: "AI-generated 2026-07-08, corrected 2026-12-26. Until then this page said that Ironic runs on the cluster being installed; for an install through ACM it runs on the hub. Port directions checked against the source of the network table (ACM 2.10 to 2.16) and of the operators. Not tried on a real install."
---

# ACM Bare Metal — Network Ports and Blocked-Port Symptoms

**Audience:** Platform engineers and network teams scoping firewall rules for ACM CIM / Assisted Installer bare-metal cluster provisioning (virtual media path, no provisioning network).

**Purpose:** Map required ports to install phase, traffic direction, and typical symptoms when a path is blocked — so firewall requests cite Red Hat docs and symptoms narrow which rule is missing.

**Scope:** Agent-based install via ACM (`BareMetalHost` + `InfraEnv` → `Agent` → `AgentClusterInstall`). Generic placeholders only; no environment-specific hostnames or IPs.

**Prerequisites:** CIM enabled on hub. See [cim-hub-setup.md](./cim-hub-setup.md).

**Related:**

- [networking-requirements-2.16.md](./networking-requirements-2.16.md) — ongoing hub ↔ managed cluster management (post-install)
- [agent-install-rootfs-ssl-failure.md](../troubleshooting/agent-install-rootfs-ssl-failure.md) — discovery-phase 443 deep dive
- [managed-cluster-lease-not-updated.md](../troubleshooting/managed-cluster-lease-not-updated.md) — klusterlet lease / Unknown status
- [`devops/bare-metal-dev-sandbox/catalog/checks.yaml`](../../bare-metal-dev-sandbox/catalog/checks.yaml) — `network_firewall_install_ports` preflight check IDs
- [`devops/bare-metal-dev-sandbox/HARNESS.md`](../../bare-metal-dev-sandbox/HARNESS.md) — sandbox harness overview

**Official sources:**

- [OCP 4.20 — Ensuring required ports are open (IPI bare metal)](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/installing_on_bare_metal/installer-provisioned-infrastructure#ensuring-required-ports-are-open)
- [OCP 4.20 — Port access for out-of-band management (virtual media)](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/installing_on_bare_metal/installer-provisioned-infrastructure#nw-osp-setup-virt-media_oob-management-port-access)
- [ACM 2.16 — Network configuration for multicluster engine, source text](https://github.com/stolostron/rhacm-docs/blob/2.16_stage/clusters/about/mce_networking.adoc): called the *MCE network table* below
- [ACM 2.16 — Networking (hub ↔ managed cluster)](https://docs.redhat.com/en/documentation/red_hat_advanced_cluster_management_for_kubernetes/2.16/html-single/networking/index)

---

> **Corrected on 2026-12-26.** This page used to place Ironic on the cluster being installed, and told you to distrust the MCE table. That was wrong for an install through ACM. If you requested firewall rules from the old version, check them against the table below. How the mistake happened: [Which step is the install stuck in?](../troubleshooting/bare-metal-install-which-step.md)

---

## Install phases (read this first)

What is special to an install through ACM runs between the host, its BMC, and the **hub**. Registries, time and the traffic between the nodes come on top.

```mermaid
flowchart LR
    BMC[BMC] -->|6180, 6183 fetch the ISO| HUB[ACM hub: assisted service + Ironic]
    HOST[Host booted from the ISO] -->|443 register, rootfs| HUB
    HOST -->|6385, 6388 report to Ironic| HUB
    HUB -->|443 Redfish| BMC
    HUB -->|9999 drive the Ironic agent| HOST
    HOST --> DONE[New cluster]
    DONE <-->|6443, 443| HUB
```

| Phase | When | Traffic path | Primary doc |
|-------|------|--------------|-------------|
| **1 — Boot and discovery** | The BMC attaches the ISO; the host boots it, is inspected and registers | BMC and host ↔ **hub** | MCE network table |
| **2 — Install** | `AgentClusterInstall` installing | Host → **hub** and registries on 443; Ironic on the hub still controls power; nodes talk to each other | MCE network table, OCP cluster ports |
| **3 — ACM management** | `ManagedCluster` imported | **New cluster ↔ hub** | ACM 2.16 Networking |

> **Virtual media / no provisioning network:** Skip DHCP/TFTP ports (67, 68, 69). Use `idrac-virtualmedia://` (Dell), not `redfish-virtualmedia://`.

---

## Phases 1 and 2 — host and BMC ↔ hub

By default ACM uses the *converged flow*: the discovery ISO also sets up the Ironic agent, which the host pulls from a registry, and the host has to register with the Bare Metal Operator **on the hub** ([assisted-service, converged flow](https://github.com/openshift/assisted-service/blob/master/docs/hive-integration/README.md#bare-metal-operator-integration-using-the-converged-flow)). So 9999 and 6385 are in use **before** the installation itself starts.

| Port | Protocol | Direction | Purpose | If blocked — likely symptoms |
|------|----------|-----------|---------|------------------------------|
| **443** | HTTPS | Hub → BMC | Redfish: attach the ISO, power, boot order | `BareMetalHost` stays in `registering` or reports an error |
| **6180** | TCP | BMC and boot firmware → hub | Boot image for virtual media over HTTP | The BMC accepts the attach but the host doesn't boot the ISO |
| **6183** | TCP | BMC → hub | The same over TLS | Same as 6180 |
| **443** | HTTPS | Host → `assisted-image-service-multicluster-engine.apps.<hub-domain>` | Live rootfs (`coreos.live.rootfs_url`) | Early boot hangs; `curl: (35) Connection reset by peer`; kernel panic `unknown-block(0,0)` |
| **6385** | TCP (TLS) | Host → hub, API VIP | The Ironic agent reports to Ironic | `BareMetalHost` stays in `inspecting`; drops on **6385** with the hub as destination |
| **6388** | TCP | Host → hub | The same, straight to the metal3 pod, when there is no provisioning network; in the table since ACM 2.14, and required there when the hub runs in a public cloud | Same as 6385 |
| **9999** | TCP (TLS) | Hub → host | Ironic drives the agent on the host | `BareMetalHost` stays in `provisioning` and no `Agent` appears; drops on **9999** with the host as destination |
| **443** | HTTPS | Host → `assisted-service-multicluster-engine.apps.<hub-domain>` | Agent registration, validation, install steps | No `Agent` on the hub, or it stops reporting |
| **443** | HTTPS | Host → container registries | Image pulls, first of all the two agents | `BareMetalHost` stays in `inspecting`, no `Agent`, or the install hangs while pulling |
| **123** | UDP | Host → NTP server | Time | Certificate errors from clock skew |

The symptoms follow from the docs and the source code. They were not reproduced.

**Hub egress (separate rule):** Hub `assisted-image-service` → mirror or `AgentServiceConfig` image source on **443** (or **80** disconnected). Symptom on hub: `InfraEnv` `ImageCreated=False`; ISO never generated.

**Proxy note:** Hosts use `InfraEnv.spec.proxy`, also for the Ironic agent; see [cim-hub-setup.md](./cim-hub-setup.md). Its `noProxy` must cover the hub's API VIP and control-plane IPs. If the hub itself has a proxy, its `noProxy` must cover the hosts and their BMCs. Otherwise the traffic for 6385 and 9999 goes to the proxy, and the firewall shows no drop.

**Older hubs:** up to OpenShift 4.16, also open host → hub **5050** (Ironic Inspector), to the same addresses as 6385.

**Converged flow switched off** (`ALLOW_CONVERGED_FLOW=false`): the ISO sets up no Ironic agent, so 9999, 6385 and 6388 drop out, and so do inspection and cleaning. The BMC still needs its image.

**Deeper guide:** [agent-install-rootfs-ssl-failure.md](../troubleshooting/agent-install-rootfs-ssl-failure.md)

### Example firewall rules

```
# Hosts and their BMCs -> hub
ALLOW TCP <bmc-subnet>, <install-vlan-subnet>  ->  <hub-control-plane-ips>:6180
ALLOW TCP <bmc-subnet>                         ->  <hub-control-plane-ips>:6183
ALLOW TCP <install-vlan-subnet>                ->  <hub-api-vip>, <hub-control-plane-ips>:6385
ALLOW TCP <install-vlan-subnet>                ->  <hub-control-plane-ips>:6388
ALLOW TCP <install-vlan-subnet>                ->  <hub-ingress-vip>:443

# Hub -> hosts and their BMCs
ALLOW TCP <hub-control-plane-ips>              ->  <install-vlan-subnet>:9999
ALLOW TCP <hub-control-plane-ips>              ->  <bmc-subnet>:443

# Others
ALLOW UDP <install-vlan-subnet>                ->  <ntp-server-ip>:123
ALLOW TCP <install-vlan-subnet>                ->  <registry-or-mirror>:443
ALLOW TCP <hub-node-subnet>                    ->  <mirror-or-registry-vip>:443
```

Hosts get the hub's API VIP for 6385 when the hub runs on bare metal, vSphere or OpenStack without a provisioning network. With a provisioning network it is the provisioning IP, and `externalIPs` in the hub's `Provisioning` resource overrides both.

### Not the same: an install without a hub

`openshift-install` with installer-provisioned infrastructure (IPI) runs Ironic on the bootstrap machine and later on the new control plane. There the same ports run **between the nodes of the new cluster**, plus BMC → bootstrap and control plane on 6180/6183 ([OCP 4.20, required ports](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/installing_on_bare_metal/installer-provisioned-infrastructure#ensuring-required-ports-are-open)). Reading that table for an ACM install gives rules with the wrong source and destination.

---

## Phase 3 — ACM management (new cluster ↔ hub)

Required once the cluster API exists and Hive auto-imports. Bidirectional **443** and **6443**. See [networking-requirements-2.16.md](./networking-requirements-2.16.md).

| Port | Protocol | Direction | Purpose | If blocked — typical symptoms |
|------|----------|-----------|---------|-------------------------------|
| **6443** | HTTPS | Managed cluster → hub API server | Klusterlet registration agent watches hub | `ManagedCluster` `AvailableUnknown`; *"connection check from the managed cluster to the hub cluster has failed"*; stale `ManagedClusterLease`; cluster shows **Unknown** in ACM console |
| **6443** | HTTPS | Hub → managed cluster API | Hub provisions/manages klusterlet | Import incomplete; hub cannot reach spoke API |
| **443** | HTTPS | Managed cluster → hub routes | Metrics and alerts push | Observability gaps; addon status degraded (may not block install) |
| **443** | HTTPS | Hub → managed cluster routes | Log retrieval via work manager | Search console cannot pull pod logs from spoke |

**Critical — klusterlet and proxy:** Registration and work agents use **mTLS to the hub API**.
A naive HTTP proxy (TLS terminate / no CONNECT) breaks them — prefer hub **6443** via bypass or `noProxy`, or an OCM-supported CONNECT forward proxy.
Symptom matches hub connection check failure even when discovery proxy worked.
Full Envoy / dual-hub write-up: [acm-forward-proxy-envoy.md](./acm-forward-proxy-envoy.md).

**MCE note:** Managed cluster must reach **hub control plane node IPs**, not only a VIP — confirm firewall allows the actual API endpoint set.

### Example firewall rules (Phase 3)

```
ALLOW TCP <new-cluster-node-subnet>  →  <hub-api-endpoint>:6443
ALLOW TCP <new-cluster-node-subnet>  →  <hub-ingress-vip>:443
ALLOW TCP <hub-node-subnet>            →  <new-cluster-api-vip>:6443
ALLOW TCP <hub-node-subnet>            →  <new-cluster-ingress-vip>:443
```

**Deeper guides:**

- [managed-cluster-lease-not-updated.md](../troubleshooting/managed-cluster-lease-not-updated.md) — lease / connectivity
- [managed-cluster-x509-after-api-cert-change.md](../troubleshooting/managed-cluster-x509-after-api-cert-change.md) — x509 after API cert rollout

---

## Symptom → phase quick lookup

Use this when triaging live — map the symptom back to the phase and port set.

| Symptom | Likely phase | Check ports / path |
|---------|--------------|-------------------|
| Host is up, `BareMetalHost` stays in `inspecting` (also shown while the ISO or rootfs fails) | 1 | Host → registry:443 for the agent's image, then host → hub:6385 |
| `BareMetalHost` in `provisioning`, no `Agent` | 1 | Hub → host:9999, then host → registry:443 and `assisted-service`:443 |
| `curl: (35)` or rootfs URL failure in boot logs | 1 | 443 to `assisted-image-service`; proxy/`trustedCA` |
| Kernel panic `unknown-block(0,0)` at boot | 1 or boot order | Rootfs 443 **or** booted from empty local disk (not firewall) |
| `InfraEnv` `ImageCreated=False` | 1 (hub) | Hub → mirror 443 |
| Drops on **9999** | 1 or 2 | Hub → host:9999 |
| Drops on **6385** or **6388** | 1 or 2 | Host → hub:6385, 6388 |
| `metal3-state:6388` 502 in the hub's logs | 1 (hub) | Health of the metal3 pod first, then the firewall |
| Virtual media attached, host doesn't boot it | 1 | BMC → hub:6180 or 6183 |
| `ManagedCluster` imported; hub connection check failed | 3 | 6443 + 443 bidirectional; klusterlet proxy bypass |
| Cluster **Unknown**; lease not updating | 3 | 6443 managed → hub API |

---

## Preflight automation

The bare-metal dev sandbox probes 6180, 6183, 9999 and 6385 as check ID `network_firewall_install_ports`. Its descriptions follow the install without a hub; for ACM, probe 6180, 6183 and 6385 on the hub, and 9999 from the hub to the host. See [HARNESS.md](../../bare-metal-dev-sandbox/HARNESS.md).

The other probes are environment-specific (hub routes, API VIPs) — validate from a jump host on the install VLAN with `curl` to hub routes and API health endpoints.

---

## What to hand the network team

One-page ask (fill placeholders only):

1. **Hosts → hub:** TCP 443 to the assisted-service and assisted-image-service routes; TCP 6385 to the API VIP and the control-plane nodes; TCP 6388 to the control-plane nodes.
2. **Hub → hosts:** TCP 9999. **Hub → BMC:** TCP 443.
3. **BMC → hub:** TCP 6180 (boot firmware too) and 6183.
4. **Hosts → registries and time:** TCP 443, UDP 123.
5. **New cluster ↔ hub:** Bidirectional TCP 443 and 6443; klusterlet must not traverse HTTP proxy.
6. **Hub → mirror:** TCP 443 for ISO/rootfs cache (disconnected: may include 80).

---

*AI-assisted content. See [AI-DISCLOSURE.md](../../../AI-DISCLOSURE.md).*
