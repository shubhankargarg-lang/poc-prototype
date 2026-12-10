# POC Prototype — changelog

## 3.2.0 · 10 Dec 2026
- Checked against POC Build Loop's code: documents are placed by `gate_pack`, labelled by `type` (any value reads),
  and opened by file extension. So G1 writes the BRD as `type brd` and G2 the prototype as `type prototype` (shows
  "Prototype · HTML prototype"), each in its gate, with no UI change. Real skill names in iterations and feedback,
  with a one-time fallback if Orbit refuses a value.

## 3.1.1 · 10 Dec 2026
- Writes `pipeline: "poc_prototype"` on the POC row when that field exists (dropped silently if not), so the UI can
  label the gates BRD · HTML · Build · Collaterals later. `docs/orbit-ui-changes.md` lists the small display changes.

## 3.1.0 · 10 Dec 2026
- **No Orbit UI change needed:** the write-back uses only POC Studio's existing values. G1's BRD is written as
  `type requirements` (name "BRD") and G2's prototype as `type design_system` (name "HTML prototype", `.html`), in
  each gate's main slot, with POC Studio's stage codes. No `pipeline` field, no new document type; select fields take
  POC Studio's skill keys. `docs/orbit-ui-changes.md` now says what shows where.

## 3.0.0 · 10 Dec 2026
- **Orbit write-back on every gate**, as POC Studio does it, through a bundled `orbit-writeback` skill:
  G1 BRD (the BRD `.docx` + client sources as inputs), G2 HTML (the prototype `.html`, document type `prototype`),
  G3 Build (the app's preview link, `solution_id`), G4 Collaterals (script PDF, deck, demo video on the
  `POC Studio Video Library` shared drive). Moments M1–M7 and M2c: posted, approved and confirmed, changes asked,
  stage moves, Zen plan and fallback activities, new versions, blocked, gate feedback onto iterations.
- Observability: one `orbit_studio_skill_run` row per skill run with its session log and real tokens
  (`skill_run_row.py`, `session_log.py`, the `skill-run-log` hook); the prototype skill gets two rows (BRD, prototype).
- `/poc-prototype:feedback` files tickets in POC Build Loop and reads their status.
- The POC ID is mandatory again: `/poc-prototype:start <Client> | <Use case> | <POC ID> [| <where the asks live>]`.
- The POC row carries `pipeline: poc_prototype`; new Orbit options have fallbacks until they exist (see
  orbit-writeback "Orbit options this plugin needs").

## 2.3.0 · 10 Dec 2026
- The skill's Gates A, B, C and its theme check all go to the person in the chat, as the skill defines them; then G1 BRD, G2 HTML, G3 Build, G4 Collaterals. The AI PM no longer answers any of the skill's gates.

## 2.2.0 · 10 Dec 2026
- The skill's Gate A (problem) is asked to the person in the chat again; Gates B and C stay with the AI PM.

## 2.1.0 · 10 Dec 2026
- Four gates, matching the Orbit UI: **G1 BRD** → **G2 HTML** → **G3 Build** → **G4 Collaterals**.
- Stage 1 split into 1a BRD (skill Phases 0–6) and 1b HTML prototype (Phase 7).
- The skill's own Gates A (problem), B (solution), C (first journey) and its theme check are answered by the AI PM
  (`stage: prototype`, resolve); each decision is shown at G1 or G2. The Phase 0 intake round still goes to the person.
- Still no write-back.

## 2.0.0 · 10 Dec 2026
- New `prototype-orchestrator`: Prototype → **G1 Prototype review** → build with UnifyApps Headless (Nebula) →
  **G2 Build verify** → collaterals (demo script, demo video, deck) → **G3 Collaterals**.
- Bundled, so the plugin runs on its own: `ai-pm` (skill + agent), `platform-master`, `poc-collateral-studio`,
  `poc-collateral-setup`, seed lessons, `references/anti-slop.md`, and the question-routing hooks.
- Own folders: flags in `.poc-prototype/`, lessons and Orbit session in `~/.local/poc-prototype/`; the build in
  `02-build/`, the collaterals in `03-collaterals/`.
- No Orbit write-back, no Observability rows, no Drive upload of the video; no POC ID needed.

## 1.7.0 · 10 Dec 2026
- First release: the `poc-solution-to-prototype` skill (v1.7.0) and `/poc-prototype:start`.
