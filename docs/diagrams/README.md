# Architecture & Design Diagrams

All project diagrams are stored as version-controlled Mermaid source files (`.mmd`) alongside rendered `.svg` (vector) and `.png` (high-DPI 2x raster) exports ready for FYP documentation, presentations, and `.docx` reports.

## Diagram Index

| Diagram | Source | SVG | PNG | Purpose |
|---|---|---|---|---|
| **C4 Level 1 — System Context** | [c4-level1-context.mmd](c4-level1-context.mmd) | [SVG](c4-level1-context.svg) | [PNG](c4-level1-context.png) | Actors, hardware sensor, Mailpit, CSV inputs, and system boundary |
| **C4 Level 2 — Container Diagram** | [c4-level2-container.mmd](c4-level2-container.mmd) | [SVG](c4-level2-container.svg) | [PNG](c4-level2-container.png) | Browser UIs, WebAuthn, DRF API, PostgreSQL, Redis, Celery, Mailpit, Local Volumes |
| **C4 Level 3 — Component Diagram** | [c4-level3-components.mmd](c4-level3-components.mmd) | [SVG](c4-level3-components.svg) | [PNG](c4-level3-components.png) | Modular monolith Django apps & internal dependency boundaries |
| **Blind-Signature Voting Sequence** | [sequence-blind-signature-voting.mmd](sequence-blind-signature-voting.mmd) | [SVG](sequence-blind-signature-voting.svg) | [PNG](sequence-blind-signature-voting.png) | Two-stage unlinkable ballot authorization and anonymous cast flow |
| **Domain Entity-Relationship Model** | [erd-domain-models.mmd](erd-domain-models.mmd) | [SVG](erd-domain-models.svg) | [PNG](erd-domain-models.png) | `NadraCitizen`, `BiometricCredential`, per-election `Voter`, `AnonymousBallot` |
| **Election Lifecycle State Machine** | [state-election-lifecycle.mmd](state-election-lifecycle.mmd) | [SVG](state-election-lifecycle.svg) | [PNG](state-election-lifecycle.png) | States, strict NA/PA gate, freeze boundary, and single-OPEN constraint |

## Re-Rendering After Edits

Run from PowerShell (requires Node.js):

```powershell
.\E-Voting-System-For-Visually-Impaired\docs\diagrams\render-diagrams.ps1
```
