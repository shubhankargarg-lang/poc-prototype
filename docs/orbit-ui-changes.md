# Orbit UI changes for POC Prototype (POC Build Loop · Orbit · POC Studio)

POC Prototype writes to the **same objects** as POC Studio (`orbit_studio_poc`, `orbit_studio_document`,
`orbit_studio_activity`, `orbit_studio_iteration`, `orbit_studio_skill_run`, `orbit_studio_feedback`,
`orbit_studio_feedback_event`) with the same fields, ids and moments. Only the gates differ:

| Gate | POC Studio today | POC Prototype |
|---|---|---|
| G1 (`g1`, phase `understand`) | Requirement Gathering + client files | **BRD** (`type brd`, `.docx`) + client sources (`type slack`, `doc_role input`) |
| G2 (`g2`, phase `plan`) | BRD, wireframes, design system | **HTML prototype** (`type prototype`, `.html`) |
| G3 (`g3`, phase `build`) | App | App (unchanged) |
| G4 (`g4`, phase `deliver`) | Script, deck, video | Script, deck, video (unchanged; video on the shared drive) |

The plugin already sends fallbacks for everything below, so it can write today; these changes make the UI show it
right.

## Must have

1. **`orbit_studio_poc` · new field `pipeline`** (single select: `poc_studio`, `poc_prototype`; empty = `poc_studio`).
   The plugin sets `poc_prototype` at Setup. The UI uses it to label the gates:
   - `poc_studio`: G1 Understand · G2 Plan · G3 Build · G4 Deliver (today)
   - `poc_prototype`: **G1 BRD · G2 HTML · G3 Build · G4 Collaterals**
2. **`orbit_studio_document` · `type` option `prototype`** ("HTML prototype"). Render it like the design system /
   wireframes today: the `.html` from `file_link` in an iframe, with "Open in new tab". Fallback until it exists: the
   plugin writes `type wireframes` with a summary starting "HTML prototype:".
3. **Gate pack order for `poc_prototype`:** G1 lists the **BRD first**, then the client sources (inputs). G2 shows the
   prototype. G3 and G4 as today.
4. **Stage labels** for `poc_prototype` (same codes, different meaning while the gate is posted):
   `2_research_assess` "Gathering the asks" · `3_scope` "BRD" · `4_design_system` "HTML prototype" · `5_build`
   "Building" · `6_finalize` "App review" · `7_collaterals` "Collaterals" · `8_demo_ready` "Demo ready".
5. **Slack gate messages** (the `slack_notification` workflow): use the gate names above when `pipeline` is
   `poc_prototype` ("G1 · BRD ready for review", "G2 · HTML prototype ready for review", …).

## Options to add (selects)

| Object · field | Add | Fallback the plugin uses until then |
|---|---|---|
| `orbit_studio_iteration` · `skill`, `root_skill` | `poc-solution-to-prototype`, `prototype-orchestrator` | `scoping-l1-first` (G1) / `wireframes` (G2); `poc-orchestrator` |
| `orbit_studio_feedback` · `skill` | `poc-solution-to-prototype`, `prototype-orchestrator` | `general` |
| `orbit_studio_skill_run` · `skill` | none needed if it is a text field; add both to any skill filter in the Observability view | — |

## Nice to have

- **Observability view:** a filter by `pipeline`, and the prototype skill's two rows per POC ("BRD v<N>" on g1,
  "Prototype v<N>" on g2) grouped under their gates.
- **Iterations panel:** G2 iterations open the prototype at the screen named in the iteration (the plugin keeps the
  before and after screenshots locally for the outcome check).
- **POC list:** a pipeline badge (POC Studio / POC Prototype).

## Unchanged

POC ID format and lookup, document ids (`<poc_id>__<stage>__<slug>__v<N>`), statuses, `slack_notification` (M1 and
M5 only), the owner nudge workflow, the Preview link rule for apps, the video's shared drive, feedback tickets
(`FB-<ms>`, status `to_be_assigned`), and every "Never" rule.

## To confirm on the tenant before the first test run

The plugin's session could not read the live schemas. Please confirm on orbit.uat that: `type` on
`orbit_studio_document` is a select (so `prototype` must be added) or text; `skill` and `root_skill` on
`orbit_studio_iteration` and `skill` on `orbit_studio_feedback` are selects or text; and `orbit_studio_poc` accepts a
new `pipeline` field without breaking existing views.
