---
description: Start a POC from a client's raw asks to a BRD and a working HTML prototype (no Orbit write-back)
argument-hint: <Client> | <Where the asks live: Slack thread, email, meeting, files>
---

Start a POC, from the client's raw asks to a BRD and a working HTML prototype: **$ARGUMENTS**

The arguments are `<Client> | <Where the asks live>`. Both are optional; anything missing is asked for in Phase 0.

## Step 0 — make sure this is the latest POC Prototype (always first)

This command was loaded from **POC Prototype v1.7.0**. Before anything else, run this check with the Bash tool:

```bash
LOADED="1.7.0"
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

## Step 1 — run the skill

Load the `poc-solution-to-prototype` skill (Skill tool: `poc-prototype:poc-solution-to-prototype`) and follow it from
Phase 0 · Intake, using the arguments above as the starting pointers.

## Where the work lives (test build — no write-back)

- **No Orbit write-back.** Do not write rows, documents or files to Orbit (orbit.uat.unifyapps.com) or any other
  system of record. Nothing is pushed anywhere outside this chat.
- Keep every working file (`raw-asks.md`, `glossary.md`, `decision-log.md`, `brd.md`, `data-pack.json`, the
  prototype) in the local workspace, and show results in the Claude chat: send the BRD and the prototype to the
  person in the chat (as files, or as artifacts where the session offers them) at each gate.
- Reading from connectors (Slack, Gmail, Drive, meeting notes) to gather the asks is fine; sending messages or
  posting anywhere still needs the person's yes.
