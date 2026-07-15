#!/usr/bin/env sh
# Centaury Forge — UserPromptSubmit hook.
# A non-blocking nudge against the playbook's core failure modes, scoped to the
# founder's current stage. Exit 0 always: this coaches, it never blocks. Reads
# the raw prompt JSON from stdin and scans it — no jq/python dependency.
set -eu

PROJECT="${CLAUDE_PROJECT_DIR:-$PWD}"
STATE="$PROJECT/.centaury/state.json"
stage=""
[ -f "$STATE" ] && stage=$(sed -n 's/.*"stage"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p' "$STATE" | head -1)
[ -n "${stage:-}" ] || exit 0

low=$(cat | tr '[:upper:]' '[:lower:]')
match() { printf '%s' "$low" | grep -Eq "$1"; }

# Idea stage — mistaking building for validating.
if [ "$stage" = "idea" ] && match 'just build|start building|start coding|skip (the )?validation|build (the )?(mvp|product|app|it) now|straight to (build|code)|lets? build'; then
  echo "[Centaury Forge · Idea guardrail] The #1 startup failure mode is mistaking building for validating — 42% built something nobody wanted. Before production code: is the problem real, specific, and frequent for a reachable group? A prototype is a prop for real conversations, not proof. If validation is genuinely done, say so and proceed. (/centaury-forge:signal-prototype)"
fi

# MVP stage — zero-friction scope creep / premature scaling.
if [ "$stage" = "mvp" ] && match 'premature|scale it|scaling|scale up|add (a |another |one more )?feature|new feature|extra feature|handle every|just one more'; then
  echo "[Centaury Forge · MVP guardrail] Zero-friction scope creep and premature scaling are the MVP killers — each feature is defensible in isolation. Pressure-test against your scope doc: what evidence from real users justifies this now, before PMF? (/centaury-forge:scope-guardian)"
fi

# Idea/MVP — confirmation bias with a research engine.
if { [ "$stage" = "idea" ] || [ "$stage" = "mvp" ]; } && match 'prove that|confirm that|find evidence that|show that .*(works|is right|will succeed|is big)|validate (my|the|this) (idea|assumption|market)|make .* look'; then
  echo "[Centaury Forge] Confirmation bias now comes with a research engine — ask AI to support what you believe and it will. Point the same tool the opposite way and ask it to REFUTE. (/centaury-forge:devils-advocate)"
fi

exit 0
