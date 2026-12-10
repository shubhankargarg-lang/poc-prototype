---
description: Run a POC from the client's raw asks to a prototype, a built UnifyApps app and its demo collaterals — 4 gates (BRD, HTML, Build, Collaterals), no Orbit write-back
argument-hint: <Client> | <Where the asks live: Slack thread, email, meeting, files>
---

Start a POC, from the client's raw asks to a BRD and a working HTML prototype: **$ARGUMENTS**

The arguments are `<Client> | <Where the asks live>`. Both are optional; anything missing is asked for in Phase 0.

## Step 0 — make sure this is the latest POC Prototype (always first)

This command was loaded from **POC Prototype v2.3.0**. Before anything else, run this check with the Bash tool:

```bash
LOADED="2.3.0"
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

## No write-back (test build)

Nothing is written to Orbit · POC Studio and nothing is uploaded to Drive. Every file and decision stays in the local
client folder and in this chat. The person's Slack, Gmail, Drive and Calendar are read-only. The only thing created
outside the folder is the app itself, built and published on Orbit UAT by UnifyApps Headless.
