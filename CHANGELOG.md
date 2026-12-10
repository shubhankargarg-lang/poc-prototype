# POC Prototype — changelog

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
