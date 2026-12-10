# POC Prototype

A Claude Code / Claude desktop plugin that runs a UnifyApps POC from the client's raw asks to a built app and its demo
collaterals, with four approval gates (the same four as the Orbit UI):

**Asks (Slack, Gmail, Drive, meeting notes) → BRD → G1 BRD → HTML prototype → G2 HTML → UnifyApps Headless (Nebula)
build → G3 Build → demo script, demo video, deck → G4 Collaterals**

An AI PM answers the stages' questions and reviews the build and the collaterals, so between gates you are only asked at the skill's own checks (Gate A problem, Gate B solution, Gate C first journey) and the four gates
(and for Zen's build plan, sign-ins and confirmations). It runs on its own: it does not need POC Studio installed.
**Every gate is written back to Orbit · POC Studio** (documents, activities, iterations, the POC row, Observability rows with session logs), and the demo video goes to the company Google Drive.

## Needs

- **UnifyApps Headless** (`ua` plugin) installed and set up in your folder (`/ua:setup` on orbit.uat.unifyapps.com): the build and the Orbit write-back both use it.
- A **POC ID** that exists in Orbit · POC Studio (`POC-<client>-<YYYYMMDD>`).
- **Google Drive for desktop** with the `POC Studio Video Library` shared drive, for the demo video (the run checks it and falls back to your own `POC Studio` folder).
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
/poc-prototype:start <Client> | <Use case> | <POC ID> [| <where the asks live>]
/poc-prototype:feedback <your feedback>          # files a ticket in POC Build Loop (FB-<n>)
/poc-prototype:feedback status FB-<n>            # reads a ticket's status
```

Example: `/poc-prototype:start Acme Foods | Order exceptions | POC-acme-20261210 | #acme-poc and the 3 Dec kickoff notes`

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
commands/feedback.md              /poc-prototype:feedback
skills/orbit-writeback/           Orbit write-back at each gate, video to Drive, Observability rows, feedback tickets
skills/prototype-orchestrator/    the pipeline: stages, the 4 gates, the build request, the Orbit moments
skills/poc-solution-to-prototype/ stage 1: asks → BRD → HTML prototype
skills/platform-master/           stage 2: platform pointers, Zen plan review, browser fallback
skills/poc-collateral-studio/     stage 3: demo script, video, deck (tools: poc-collateral-setup)
skills/ai-pm/ + agents/ai-pm.md   answers stage questions, reviews the build and the collaterals
hooks/                            routes stage questions to the AI PM, nudges the POC owner in Slack, logs skill runs
lessons/, references/             AI PM seed lessons, shared writing rules
scripts/release.sh                version bump + push
```
