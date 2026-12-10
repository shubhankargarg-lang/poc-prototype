#!/usr/bin/env bash
# POC Prototype: while <project>/.poc-prototype/autopilot exists, a stage (or UnifyApps Headless) is running and its
# clarification questions must go to the ai-pm agent, not the user. Otherwise do nothing.
# These always reach the user: Zen planning in Stage 4 (while <project>/.poc-prototype/zen-planning exists, Zen's
# clarification questions and its plan approval belong to the user), any CONFIRM_REQUIRED (d_…) question, any
# SYSTEM_ACCESS: question (connector discovery) and any SAMPLE_UPLOAD: question (requirement gathering).
# In Sonic run mode (<project>/.poc-prototype/sonic exists) the zen-planning flag is never created, and approval gates are
# the AI PM's too, so the deny reason says so.
INPUT="$(cat 2>/dev/null)"   # the hook input (also drains it)
DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
FLAG="$DIR/.poc-prototype/autopilot"
[ -f "$DIR/.poc-prototype/zen-planning" ] && exit 0
printf '%s' "$INPUT" | grep -Eq 'CONFIRM_REQUIRED|\(d_' && exit 0
printf '%s' "$INPUT" | grep -q 'SYSTEM_ACCESS:' && exit 0   # connector-discovery: access and model choices are the person's
printf '%s' "$INPUT" | grep -q 'SAMPLE_UPLOAD:' && exit 0    # requirement-gathering: real samples of AI inputs are the person's
[ -f "$FLAG" ] || exit 0
WS="$(head -n1 "$FLAG" 2>/dev/null | tr -d '"\\')"
if [ -f "$DIR/.poc-prototype/sonic" ]; then
cat <<EOF
{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"POC Prototype is in Sonic mode with autopilot on (workspace: ${WS}). Do not ask the user. Send this question to the ai-pm agent in resolve mode (write a request YAML in <workspace>/reviews/ and call the Agent tool with the ai-pm agent), apply its answer, log it in <workspace>/context-log.md and continue. In Sonic, approval gates and Zen planning's questions and plan approval are the AI PM's too: never ask the user to approve a stage. Only an ASK_HUMAN answer, a BLOCK still standing after the third review, a Not ready requirement-gathering verdict, a decision to rebuild pages built the no-code way, approving an updated prototype for a change after the build (2c), the AI PM's clarification questions on a vague change request the person typed, a missing tool or connector, or a sign-in reaches the user: for those, first run: rm -f \"${FLAG}\" and then ask."}}
EOF
exit 0
fi
cat <<EOF
{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"POC Prototype autopilot is on (workspace: ${WS}). Do not ask the user. Send this question to the ai-pm agent in resolve mode (write a request YAML in <workspace>/reviews/ and call the Agent tool with the ai-pm agent), apply its answer, log it in <workspace>/context-log.md and continue. Only if it returns ASK_HUMAN, or if this is a POC Prototype approval gate or a sign-in, first run: rm -f \"${FLAG}\" and then ask the user."}}
EOF
exit 0
