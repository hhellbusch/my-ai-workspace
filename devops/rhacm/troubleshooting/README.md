---
review:
  status: unreviewed
  notes: "AI-generated index. Needs read pass to confirm guide descriptions match current content."
---

# RHACM Troubleshooting Guides

Practical diagnostic guides for Red Hat Advanced Cluster Management operational issues.

## Guides

| Guide | Symptom |
|---|---|
| [mch-stuck-pending-upgrade.md](./mch-stuck-pending-upgrade.md) | `MultiClusterHub` stuck in `Updating` / `Pending` / `Installing` beyond ~10–15 min during hub upgrade |
| [managed-cluster-lease-not-updated.md](./managed-cluster-lease-not-updated.md) | `The cluster is not reachable. Registration agent stopped updating its lease.` — clusters showing Unknown, during or after hub upgrade |
| [observability-addon-missing.md](./observability-addon-missing.md) | `ManagedClusterAddon` and `ManifestWork` for observability absent on hub — metrics not collected for some clusters |
| [observability-platform-metrics-missing.md](./observability-platform-metrics-missing.md) | Custom metrics flowing to ACM dashboards but platform metrics (cpu, memory, kubelet) absent — Prometheus PVC full on spoke causing TSDB write failures and alert storm |
| [search-service-503.md](./search-service-503.md) | Search UI returns 503 / "Error occurred while contacting the search service" — `search-postgres` OOMKill and other search component failures |
| [bare-metal-install-which-step.md](./bare-metal-install-which-step.md) | Bare-metal host boots and then the install stops — find the step before the cause; drops on 9999 / 6385 |
| [agent-install-rootfs-ssl-failure.md](./agent-install-rootfs-ssl-failure.md) | Agent install host fails early boot pulling rootfs from `assisted-image-service` — `curl: (35) SSL_connect: Connection reset by peer` |
| [managed-cluster-x509-after-api-cert-change.md](./managed-cluster-x509-after-api-cert-change.md) | `x509: certificate signed by unknown authority` after custom/corporate API certs applied — hub admin kubeconfig stale, klusterlet offline |

## Lifecycle / Decommission

- [Bare metal cluster destroy](../notes/bare-metal-cluster-destroy.md) — RHACM destroy vs detach; disk wipe is not built-in on bare metal
- [Bare Metal RHCOS Disk Wipe](../../ocp/troubleshooting/bare-metal-rhcos-disk-wipe/README.md) — Wipe procedures after destroy

## Common Scenarios

**MCH stuck during upgrade:**
- OLM InstallPlan with Manual approval waiting to be approved
- Missing `mce-subscription-spec` annotation in disconnected environments (upgrade starts but stalls)
- Image pull failures if mirror catalog was not updated for the new version
- A sub-component (MCE, webhook, etc.) not reaching Available state
- See [mch-stuck-pending-upgrade.md](./mch-stuck-pending-upgrade.md) — includes a diagnostic decision tree

**Managed clusters Unknown during or after hub upgrade:**
- Expected behavior while MCH is still Updating (up to 10 minutes per ACM 2.15 docs)
- Clusters should self-recover after MCH returns to Running
- If still Unknown after hub is healthy, investigate klusterlet and connectivity
- See [managed-cluster-lease-not-updated.md](./managed-cluster-lease-not-updated.md)

**Observability addon missing for some clusters:**
- No `ManagedClusterAddon` or `ManifestWork` on the hub for affected clusters
- Cluster may be `Available` with no skip annotation — operator simply didn't reconcile it
- Often caused by a transient condition at import time (e.g. firewall blocking initial connection)
- Fix: restart `multicluster-observability-operator` in `open-cluster-management` namespace
- Operator is in `open-cluster-management`, not `open-cluster-management-observability`
- See [observability-addon-missing.md](./observability-addon-missing.md)

**Custom metrics flowing, platform metrics absent:**
- Custom metrics appearing in ACM hub dashboards; platform metrics completely missing
- Prometheus firing `KubeAPIDown` / `KubeletDown` alerts despite cluster being reachable
- `ManagedClusterAddon` exists and shows Available
- Root cause: Prometheus PVC on spoke is full → TSDB write failures → no platform metrics forwarded
- Fix: expand PVCs, set `retention` and `retentionSize` in `cluster-monitoring-config`
- See [observability-platform-metrics-missing.md](./observability-platform-metrics-missing.md)

**Search UI returning 503:**
- `search-postgres` OOMKilled — increase memory limits via the `Search` CR
- Search service not enabled in MCH, or per-cluster addon not deployed
- See [search-service-503.md](./search-service-503.md); for first-time setup see [notes/search-setup.md](../notes/search-setup.md)

**x509 unknown authority after API cert change on managed cluster:**
- Worked until day-2 custom or corporate API certificates were applied on hub or spoke
- `hive-controller` or import controller logs show x509 against spoke API URL (hub → spoke path)
- Klusterlet work/registration agent logs on spoke show x509 against spoke's own API (spoke internal path)
- Fix: patch hub admin kubeconfig secret, then re-apply `import.yaml` on spoke if klusterlet broke
- Prevention: `additionalTrustBundle` at install, or ClusterCurator postinstall hook to sync ACM trust after cert rollout
- See [managed-cluster-x509-after-api-cert-change.md](./managed-cluster-x509-after-api-cert-change.md)

**Agent install rootfs download fails during ISO boot:**
- RHCOS live cannot reach `assisted-image-service` on the hub over HTTPS 443
- `curl: (35) Connection reset by peer` — usually install-network routing, DNS, proxy, or firewall — not hub mirror egress
- Test `curl` from the provisioning VLAN before re-booting; confirm `InfraEnv` `ImageCreated=True` on hub
- See [agent-install-rootfs-ssl-failure.md](./agent-install-rootfs-ssl-failure.md)

## Reference Documentation

- [ACM 2.15 — Installing and Upgrading](https://docs.redhat.com/en/documentation/red_hat_advanced_cluster_management_for_kubernetes/2.15/html/install/installing)
- [ACM Support Matrix](https://access.redhat.com/articles/7133095)

## Related

- [Notes](../notes/) — RHACM quick references including search setup
- [Examples](../examples/) — RHACM configuration examples and patterns
- [OCP Troubleshooting](../../ocp/troubleshooting/) — OpenShift platform troubleshooting

---

*This content was created with AI assistance. See [AI-DISCLOSURE.md](../../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
