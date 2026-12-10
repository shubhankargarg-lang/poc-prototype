# POC Prototype

A Claude Code / Claude desktop plugin that takes a client's raw asks to a detailed BRD and a working,
presenter-ready HTML prototype on the client's own Orbit ES theme, with three human review gates.

Wraps the `poc-solution-to-prototype` skill (v1.7.0). **Test build: no Orbit write-back.** Everything stays in the
Claude chat and the local workspace.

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
skills/poc-solution-to-prototype/ the skill: SKILL.md, references/, scripts/, assets/, templates/
scripts/release.sh                version bump + push
```
