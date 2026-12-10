# Orbit UI for POC Prototype

## Works today, with no UI change

POC Prototype writes only values POC Studio already writes, so its POCs show up in POC Build Loop as they are, one
main file per gate:

| Gate (label today) | Shows for a POC Prototype POC | Written as |
|---|---|---|
| G1 · Understand | **the BRD** (`.docx`) + the client sources as inputs | `type requirements`, name "BRD" (G1's main slot) |
| G2 · Plan | **the HTML prototype** (rendered from its `.html` link) | `type design_system`, name "HTML prototype", `file_kind html` (G2's main slot) |
| G3 · Build | the app (preview link) | `type app` |
| G4 · Deliver | demo script, deck, demo video on the shared drive | unchanged |

Statuses, stages, activities, iterations, Slack gate messages, the owner nudge, Observability rows and feedback
tickets all use the existing values. Iteration and feedback `skill` keys: the BRD half → `scoping-l1-first`, the
prototype half → `design-system`, the run → `poc-orchestrator`.

## Small UI changes so it reads right (recommended)

Without these, the files land in the right gates but some labels read as POC Studio's ("Requirements",
"Design system", "Understand", "Plan"). Each is a display change only; the data stays as it is.

1. **Show the document's `name` on the gate tile and document card** (not, or as well as, its `type` label). Then G1
   reads "BRD" and G2 reads "HTML prototype". If the UI already shows `name`, nothing to do.
2. **Gate and stage labels for POC Prototype POCs.** The plugin writes `pipeline: "poc_prototype"` on the POC row
   whenever that field exists. Add the field (single select `poc_studio` / `poc_prototype`, empty = `poc_studio`) and
   label the gates by it:
   - `poc_prototype`: **G1 BRD · G2 HTML · G3 Build · G4 Collaterals**; stages `2_research_assess` "Gathering the asks"
     · `3_scope` "BRD approved" · `4_design_system` "HTML prototype" · `5_build` "Building" · `6_finalize` "App
     review" · `7_collaterals` "Collaterals" · `8_demo_ready` "Demo ready".
   - `poc_studio` or empty: as today.
3. **Slack gate messages:** use the same gate names when `pipeline` is `poc_prototype` ("G1 · BRD ready for review",
   "G2 · HTML prototype ready for review").
4. **G2 empty slots:** for `poc_prototype`, hide the BRD and wireframes slots in G2 (there are none; the BRD is in G1).

The plugin needs no change for any of these: it already writes `name` and `pipeline`.

## Check on the first test POC

- G1 shows the BRD in the Requirement Gathering slot; G2 renders the prototype `.html` in the design-system slot.
- G2 can be shown as approved without a BRD or wireframes document in G2.
- The POC row accepts or refuses `pipeline` without breaking anything (the plugin drops it if refused).
