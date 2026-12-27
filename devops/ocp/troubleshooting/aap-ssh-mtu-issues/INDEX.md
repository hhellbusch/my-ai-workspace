---
review:
  status: unreviewed
  notes: "Shortened 2026-12-26: links to the removed examples and to the removed accuracy review are gone, and so are the unproven tested versions."
---

# AAP SSH MTU Issues — Index

> **Not tested.** An AI wrote this guide on 2026-02-04 from general knowledge, and nobody has recorded running it against a real cluster. An earlier version claimed tested versions and came with "real-world" examples; there was no evidence for either, and both were removed on 2026-12-26. Read the commands before you run them.

| You want to | Go to |
|---|---|
| Understand the problem and work through it | [README.md](README.md) |
| Run one command now, or find the usual MTU values | [QUICK-REFERENCE.md](QUICK-REFERENCE.md) |
| Collect the facts with a script | [diagnose-mtu.sh](diagnose-mtu.sh): `./diagnose-mtu.sh <aap-namespace> <target-host-ip>` |
| Know why single nodes can't have their own MTU | [MTU-NODE-CONFIGURATION.md](MTU-NODE-CONFIGURATION.md) |
| Tell the network team what to change | [QUICK-REFERENCE.md](QUICK-REFERENCE.md#network-team-quick-reference) |

Related: [CoreOS networking issues](../coreos-networking-issues/), [API slowness](../api-slowness-web-console/).

---

*This content was created with AI assistance. See [AI-DISCLOSURE.md](../../../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
