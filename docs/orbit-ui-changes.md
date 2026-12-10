# Orbit UI for POC Prototype: no change needed

POC Prototype writes to Orbit · POC Studio with **only the values POC Studio already writes**, so POC Build Loop shows
its POCs as they are, with no UI change. Each gate shows one main file:

| Gate (as the UI labels it today) | Shows for a POC Prototype POC | Written as |
|---|---|---|
| G1 · Understand | **the BRD** (`.docx`) + the client sources (Slack, Gmail, Drive, meetings) as inputs | `type requirements`, name "BRD" (G1's main slot) |
| G2 · Plan | **the HTML prototype** (rendered from its `.html` link) | `type design_system`, name "HTML prototype", `file_kind html` (G2's main slot) |
| G3 · Build | the app (preview link) | `type app` (unchanged) |
| G4 · Deliver | demo script, deck, demo video on the shared drive | unchanged |

Statuses, stages, gates, activities, iterations, Slack gate messages, the owner nudge, Observability rows (with
session logs) and feedback tickets all use POC Studio's existing values. Select fields (iteration `skill` and
`root_skill`, feedback `skill`) take POC Studio's keys: the BRD half maps to `scoping-l1-first`, the prototype half to
`design-system`, the run to `poc-orchestrator`. The real skill names appear only in text fields (Observability `skill`
and `label`, document names and summaries).

**What people will notice:** the gates keep POC Studio's labels (Understand · Plan · Build · Deliver); a document's type
label may read "Requirements" for the BRD and "Design system" for the prototype, while its name says "BRD" and "HTML
prototype"; G2 has no separate BRD or wireframes document.

**Optional later** (only if you want the labels to match): a `pipeline` field on the POC row to show
BRD · HTML · Build · Collaterals, and a `prototype` document type. The plugin does not need either.

**Check on the first test POC:** G1 shows the BRD in the Requirement Gathering slot, G2 renders the prototype `.html` in
the design-system slot, and G2 does not wait for a BRD or wireframes document before showing "approved".
