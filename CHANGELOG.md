# POC Prototype — changelog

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
