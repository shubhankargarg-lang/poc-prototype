#!/usr/bin/env bash
# Bump POC Prototype to a new version everywhere the update check reads it, then commit and push.
# usage: scripts/release.sh 1.8.0 "what changed"
set -euo pipefail
NEW="$1"; MSG="${2:-Release $1}"
cd "$(dirname "$0")/.."
OLD="$(python3 -c 'import json;print(json.load(open(".claude-plugin/plugin.json"))["version"])')"
python3 - "$NEW" <<'PY'
import glob, json, re, sys
new = sys.argv[1]
p = ".claude-plugin/plugin.json"; d = json.load(open(p)); d["version"] = new
open(p, "w").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
p = ".claude-plugin/marketplace.json"; d = json.load(open(p))
for pl in d["plugins"]:
    if pl["name"] == "poc-prototype": pl["version"] = new
open(p, "w").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
for p in sorted(glob.glob("commands/*.md")):
    s = open(p).read()
    if 'LOADED="' not in s: continue
    s = re.sub(r'POC Prototype v\d+\.\d+\.\d+', f'POC Prototype v{new}', s)
    s = re.sub(r'LOADED="\d+\.\d+\.\d+"', f'LOADED="{new}"', s)
    open(p, "w").write(s)
PY
echo "poc-prototype $OLD -> $NEW"
git add -A && git commit -m "$MSG (v$NEW)" && git push origin HEAD:main
