# POC Prototype

A Claude Code / Claude desktop plugin that runs a UnifyApps POC from the client's raw asks to a built app and its demo
collaterals, with four approval gates (the same four as the Orbit UI):

**Asks (Slack, Gmail, Drive, meeting notes) → BRD → G1 BRD → HTML prototype → G2 HTML → UnifyApps Headless (Nebula)
build → G3 Build → demo script, demo video, deck → G4 Collaterals**

An AI PM answers the stages' questions and reviews the build and the collaterals, and decides the skill's own solution and first-journey checks (you confirm the problem statement in the chat), so you are only asked at the gates
(and for Zen's build plan, sign-ins and confirmations). It runs on its own: it does not need POC Studio installed.
**No Orbit write-back:** every file and decision stays in your local client folder and in the chat.

## Needs

- **UnifyApps Headless** (`ua` plugin) installed, for the build stage.
- Connectors are optional but make the first stage much better: Slack, Gmail, Google Drive, Granola.
- Python 3 and Node. The collateral tools (ffmpeg, LibreOffice, Playwright, voice model…) install themselves on first
  run on a Mac, without admin rights.

## Install (for testers)

In Claude Code or the Claude desktop app chat box:

```
/plugin marketplace add shubhankargarg-lang/poc-prototype
/plugin install poc-prototype@unifyapps-poc-prototype
/reload-plugins
```

Or in the UI: `/plugin` → **+** → **Add marketplace** → `shubhankargarg-lang/poc-prototype` → **POC Prototype** →
**Add to computer**, then open a new chat.

> If the repo is private, each tester needs read access to it on GitHub.

## Use

```
/poc-prototype:start <Client> | <where the asks live>
```

Example: `/poc-prototype:start Acme Foods | #acme-poc Slack channel and the 3 Dec kickoff notes`

You can also just ask: *"New POC for <client>: the asks are in <Slack thread / email / meeting>."* — the skill
triggers on its own.

## Update

Every `/poc-prototype:start` checks GitHub for a newer version first. Manual update:

```
/plugin marketplace update unifyapps-poc-prototype
/plugin update poc-prototype@unifyapps-poc-prototype
/reload-plugins
```

## Releasing a change (maintainers)

Every push to `main` needs a new version number, because the update check compares versions:

```
scripts/release.sh 1.8.0 "what changed"
```

## Layout

```
.claude-plugin/plugin.json        plugin manifest
.claude-plugin/marketplace.json   marketplace (so the repo installs with /plugin marketplace add)
commands/start.md                 /poc-prototype:start
skills/prototype-orchestrator/    the pipeline: stages, the 4 gates, the build request, no write-back
skills/poc-solution-to-prototype/ stage 1: asks → BRD → HTML prototype
skills/platform-master/           stage 2: platform pointers, Zen plan review, browser fallback
skills/poc-collateral-studio/     stage 3: demo script, video, deck (tools: poc-collateral-setup)
skills/ai-pm/ + agents/ai-pm.md   answers stage questions, reviews the build and the collaterals
hooks/                            routes stage questions to the AI PM while a stage runs
lessons/, references/             AI PM seed lessons, shared writing rules
scripts/release.sh                version bump + push
```
