<p align="center"><img src="images/hero.svg" alt="hypnos" width="720"></p>

# hypnos: samples

<p align="center"><b>The hypnos samples lane: 5 of 30 Harbor task bundles.</b></p>

<p align="center"><a href="#task-overview"><img src="https://img.shields.io/badge/bundles-5_of_30-845EF7" alt="bundles: 5 of 30"></a> <a href="#task-overview"><img src="https://img.shields.io/badge/sealed-5-845EF7" alt="sealed: 5"></a> <a href="#task-overview"><img src="https://img.shields.io/badge/measured-5_of_5%2C_5_unattested-845EF7" alt="measured: 5 of 5, 5 unattested"></a></p>

<p align="center"><sub><a href="#research-paper">Research paper</a> | <a href="#research-problem-statement">Research problem statement</a> | <a href="#research-experimentation-design">Research experimentation design</a> | <a href="#task-overview">Task overview</a> | <a href="#harbor-format-walkthrough">Harbor format walkthrough</a> | <a href="#contact">Contact</a></sub></p>

## Research paper

_Not yet written._

## Research problem statement

_Not yet written._

## Research experimentation design

_Not yet written._

## Task overview

The public sample of this corpus: at most 30 Harbor task bundles, anchors first, then in seal order.

Each bundle is one Harbor task in a directory named by its content-derived uuid5, so the name doubles as an integrity check. This page is rendered from the resident bundles on every reconcile; a value a bundle does not carry reads `absent`, and the page never fills one in.

| Property | Value |
| --- | --- |
| Bundles | 5 of 30 |
| Sealed | 5 of 5 |
| Registrations | sample (5) |
| Audit verdicts | none (5) |
| Harbor schema | 1.4 (5) |

Pass rates are measured by the trials recorded in each bundle, not by a signed pilot, and no tier is claimed.

A model marked unattested counts trials the bundle held when it was sealed, and no execution attestation binds them.

| Bundle | Model | Trials | Successes | pass@1 | pass@5 |
| --- | --- | --- | --- | --- | --- |
| 33715a43-5ec2-50c0-91a7-1beff9cbf66b | gpt-6.1-sol (unattested) | 1 | 0 | 0.00 | - |
| 9d748c0a-e6a9-5328-9c34-2dbbe3fb48ad | gpt-6.1-sol (unattested) | 1 | 0 | 0.00 | - |
| abf4e028-0a14-59f3-8d81-456c03830eea | gpt-6.1-sol (unattested) | 1 | 0 | 0.00 | - |
| ddfc5375-1252-56f9-8ad0-fec1bbf6eb9a | gpt-6.1-sol (unattested) | 1 | 0 | 0.00 | - |
| e2b615ba-f3c7-55e3-898d-353bf459f701 | gpt-6.1-sol (unattested) | 1 | 0 | 0.00 | - |

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#131a33","primaryTextColor":"#e8ecff","primaryBorderColor":"#845EF7","lineColor":"#22d3ee","fontFamily":"monospace"}}}%%
xychart-beta
    x-axis ["gpt-6.1-sol (unattested)"]
    y-axis "pass@1" 0 --> 1
    bar [0.00]
```

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#131a33","primaryTextColor":"#e8ecff","primaryBorderColor":"#845EF7","lineColor":"#22d3ee","fontFamily":"monospace"}}}%%
xychart-beta
    x-axis ["issue-resolution", "rewardkit", "rust", "minifier", "swc", "typescript", "biome", "crd-generator", "dead-code-elimination", "declaration-merging"]
    y-axis 0 --> 5
    bar [5, 4, 4, 2, 2, 2, 1, 1, 1, 1]
```

The verdict is the audit outcome recorded at the sealed digest, and `none` means no verdict has landed for that digest yet. Only an authoring run removes a bundle from this lane, so removal waits for the next one.

| uuid | Verdict | Sealed digest | Stream |
| --- | --- | --- | --- |
| 33715a43-5ec2-50c0-91a7-1beff9cbf66b | none | `75c9cd91cdbbb3cae45b196b1708e3846608102aa9476be134188d0803897372` | forge-piyush-chandra-ethara-ai-20261110t175529z-6060e2 |
| 9d748c0a-e6a9-5328-9c34-2dbbe3fb48ad | none | `84972a546b89e34f73437e42bf2aabfb171fd7035a46a07481f4d78395e5ac09` | forge-piyush-chandra-ethara-ai-20261110t175529z-6060e2 |
| abf4e028-0a14-59f3-8d81-456c03830eea | none | `e770d4c12ad19044d821e69468b90685fc17ade1e86bec8c6990771933d9fe83` | forge-piyush-chandra-ethara-ai-20261110t175529z-6060e2 |
| ddfc5375-1252-56f9-8ad0-fec1bbf6eb9a | none | `beae63ec002e08bf49ae65e4a4ab366fc8efdf31b6a71d0c2cdbe6dc63d46aa4` | forge-piyush-chandra-ethara-ai-20261110t175529z-6060e2 |
| e2b615ba-f3c7-55e3-898d-353bf459f701 | none | `b119b4ff69e997c54d947192114f435f1905d2b2e979bd9934d3d9dfc993b940` | forge-piyush-chandra-ethara-ai-20261110t175529z-6060e2 |

| Keyword | Bundles |
| --- | --- |
| issue-resolution | 5 |
| rewardkit | 4 |
| rust | 4 |
| minifier | 2 |
| swc | 2 |
| typescript | 2 |
| biome | 1 |
| crd-generator | 1 |
| dead-code-elimination | 1 |
| declaration-merging | 1 |
| enums | 1 |
| es-modules | 1 |
| fabric8 | 1 |
| jackson | 1 |
| java | 1 |
| javascript | 1 |
| kubernetes | 1 |
| linter | 1 |
| maven | 1 |
| miscompilation | 1 |
| namespaces | 1 |
| oxc | 1 |
| reachability | 1 |
| serialization | 1 |
| type-inference | 1 |

| Bundle | Task | Keywords | Registration | Sealed at |
| --- | --- | --- | --- | --- |
| [`33715a43-5ec2-50c0-91a7-1beff9cbf66b`](33715a43-5ec2-50c0-91a7-1beff9cbf66b/) | `ethara/33715a43-5ec2-50c0-91a7-1beff9cbf66b` | biome, issue-resolution, linter, rewardkit, rust, type-inference, typescript | sample | 2026-11-30T10:35:40Z |
| [`9d748c0a-e6a9-5328-9c34-2dbbe3fb48ad`](9d748c0a-e6a9-5328-9c34-2dbbe3fb48ad/) | `ethara/9d748c0a-e6a9-5328-9c34-2dbbe3fb48ad` | crd-generator, fabric8, issue-resolution, jackson, java, kubernetes, maven, serialization | sample | 2026-11-30T10:36:47Z |
| [`abf4e028-0a14-59f3-8d81-456c03830eea`](abf4e028-0a14-59f3-8d81-456c03830eea/) | `ethara/abf4e028-0a14-59f3-8d81-456c03830eea` | declaration-merging, enums, issue-resolution, namespaces, rewardkit, rust, swc, typescript | sample | 2026-11-30T10:37:05Z |
| [`ddfc5375-1252-56f9-8ad0-fec1bbf6eb9a`](ddfc5375-1252-56f9-8ad0-fec1bbf6eb9a/) | `ethara/ddfc5375-1252-56f9-8ad0-fec1bbf6eb9a` | dead-code-elimination, issue-resolution, minifier, oxc, reachability, rewardkit, rust | sample | 2026-11-30T10:37:23Z |
| [`e2b615ba-f3c7-55e3-898d-353bf459f701`](e2b615ba-f3c7-55e3-898d-353bf459f701/) | `ethara/e2b615ba-f3c7-55e3-898d-353bf459f701` | es-modules, issue-resolution, javascript, minifier, miscompilation, rewardkit, rust, swc | sample | 2026-11-30T10:37:41Z |

## Harbor format walkthrough

| Entry | Role |
| --- | --- |
| `task.toml` | runner manifest |
| `instruction.md` | objective the agent reads |
| `environment/` | agent sandbox image |
| `tests/` | verifier, hidden from the agent |
| `solution/` | private oracle |
| `solution/trials/` | recorded trial outputs, hidden from the solver |

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#131a33","primaryTextColor":"#e8ecff","primaryBorderColor":"#845EF7","lineColor":"#22d3ee","fontFamily":"monospace"}}}%%
flowchart LR
    bundle["&lt;uuid&gt;/"]
    bundle --> n0["task.toml<br/>runner manifest"]
    bundle --> n1["instruction.md<br/>objective the agent reads"]
    bundle --> n2["environment/<br/>agent sandbox image"]
    bundle --> n3["tests/<br/>verifier, hidden from the agent"]
    bundle --> n4["solution/<br/>private oracle"]
```

1. `task.toml` declares the schema, the metadata, the agent, and the environment.
2. `instruction.md` is what the agent reads.
3. `environment/` builds the sandbox the agent works in.
4. `tests/` grades the result.
5. `solution/` is the private oracle.
6. Run one bundle with Harbor against its directory: `harbor run -p <bundle> -a <agent> -e docker`.

Each bundle directory is a complete Harbor task: `task.toml` is the runner manifest, `instruction.md` the objective, `environment/` the sandbox image, and `tests/` the verifier. Point a Harbor runner at one bundle directory to reproduce it; `solution/` stays private.

## Contact

[research@ethara.ai](mailto:research@ethara.ai)

Copyright (c) 2026 Green Rider Technology LLP (Ethara AI). All rights reserved.
