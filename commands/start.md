---
description: Run a POC from the client's raw asks to a prototype, a built UnifyApps app and its demo collaterals — 4 gates (BRD, HTML, Build, Collaterals), each written back to Orbit
argument-hint: <Client> | <Use case> | <POC ID> [| <where the asks live: Slack thread, email, meeting, files>]
---

Start (or resume) a POC, from the client's raw asks to a BRD, a working HTML prototype, the built app and its demo
collaterals: **$ARGUMENTS**

The arguments are `<Client> | <Use case> | <POC ID> [| <where the asks live>]`, e.g.
`/poc-prototype:start Acme Foods | Order exceptions | POC-acme-20261210 | #acme-poc and the 3 Dec kickoff notes`.
**The POC ID is mandatory** (it must exist in Orbit · POC Studio): if it is missing, ask once and wait. Where the asks
live is optional; the skill asks for it in its intake round.

## Step 0 — make sure this is the latest POC Prototype (always first)

This command was loaded from **POC Prototype v3.2.0**. Before anything else, run this check with the Bash tool:

```bash
LOADED="3.2.0"
python3 - "$LOADED" <<'PY'
import json, subprocess, sys, urllib.request
loaded = sys.argv[1]
url = "https://raw.githubusercontent.com/shubhankargarg-lang/poc-prototype/main/.claude-plugin/plugin.json"
try:
    latest = json.load(urllib.request.urlopen(url, timeout=10))["version"]
except Exception as e:
    print(f"UPDATE_CHECK_FAILED {e}"); sys.exit(0)
v = lambda s: tuple(int(x) for x in s.split("."))
if v(latest) <= v(loaded):
    print(f"UP_TO_DATE {loaded}"); sys.exit(0)
def run(*cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    print("$", " ".join(cmd)); print((r.stdout + r.stderr).strip()); return r.returncode
ok = run("claude", "plugin", "marketplace", "update", "unifyapps-poc-prototype") == 0
for scope in ("user", "project", "local"):
    if ok and run("claude", "plugin", "update", "poc-prototype@unifyapps-poc-prototype", "-s", scope) == 0:
        print(f"UPDATED {loaded} -> {latest}"); sys.exit(0)
print(f"UPDATE_FAILED {loaded} -> {latest}")
PY
```

Then act on the last line it printed:

- **`UP_TO_DATE`** → carry on.
- **`UPDATED <old> -> <new>`** → stop. Tell the person: "POC Prototype was updated from <old> to <new>. Type
  `/reload-plugins`, then run `/poc-prototype:start $ARGUMENTS` again."
- **`UPDATE_FAILED` or `UPDATE_CHECK_FAILED`** → do not block the run. Say in one line which version you are running
  on and that the update check could not run, then carry on.

## Step 1 — run the pipeline

Load the `prototype-orchestrator` skill (Skill tool: `poc-prototype:prototype-orchestrator`) and follow it from
**0 · Setup**, with the arguments above as the client and the starting pointers. If a workspace for this client and
use case already exists, it resumes from there.

The pipeline (the skill's own Gates A, B and C are asked in the chat along the way): gather the asks from Slack, Gmail, Drive and meeting notes → BRD → **G1 BRD** → HTML prototype →
**G2 HTML** → build with UnifyApps Headless (Nebula) → **G3 Build** → demo script, demo video and deck →
**G4 Collaterals**.

## Orbit write-back

Every gate is written back to Orbit · POC Studio by the `orbit-writeback` skill, as POC Studio does: G1 the BRD doc
and the client sources, G2 the HTML prototype, G3 the app (preview link), G4 the demo script and deck, with the demo
video on the company Google Drive (`POC Studio Video Library`). Every skill run gets an Observability row with its
session log. The person's Slack, Gmail, Drive and Calendar are read-only.

Before the run starts, retry anything still waiting to reach Orbit from an earlier run in this folder (the
`failed_writes` of each `*/*/state.json` and the `.poc-prototype/outbox/`), as orbit-writeback "When a write fails" says.
