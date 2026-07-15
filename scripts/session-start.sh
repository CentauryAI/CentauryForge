#!/usr/bin/env sh
# Centaury Forge — SessionStart hook.
# Injects the founder's current stage, goal, exit criteria, and the one
# discipline the playbook says matters most at that stage. Plain stdout is
# added to Claude's context for SessionStart (no JSON needed). Stays silent
# until a stage is set, so it never nags a repo that doesn't use Centaury.
set -eu

PROJECT="${CLAUDE_PROJECT_DIR:-$PWD}"
STATE="$PROJECT/.centaury/state.json"
[ -f "$STATE" ] || exit 0

stage=$(sed -n 's/.*"stage"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p' "$STATE" | head -1)
[ -n "${stage:-}" ] || exit 0

case "$stage" in
  idea)
    goal="research-oriented validation — assemble evidence that a real problem exists and your solution addresses it, BEFORE building."
    gate="(1) Is the problem real and specific? (2) Does your solution address the ACTUAL problem validation revealed? (3) Is there enough signal to justify building?"
    watch="Do NOT mistake building for validating — 42% of startups build something nobody wanted. A prototype is a pressure-testing prop for real conversations; the conversations are the evidence." ;;
  mvp)
    goal="translate the validated problem into the smallest working product real users will use — moving fast WITHOUT accruing agentic technical debt."
    gate="genuine evidence of product-market fit: a specific, identifiable group returns (retention), pays (revenue), or refers (referral)."
    watch="Define architecture and scope in writing BEFORE building (CLAUDE.md + scope doc). Every effortless feature is defensible alone; that is exactly how zero-friction scope creep kills the MVP. Run a security review before any user touches it." ;;
  launch)
    goal="turn early traction into a repeatable, sustainable growth engine and build systems that free founder attention."
    gate="growth is repeatable and channel-driven (CAC/LTV/payback you can defend); the product handles production workloads; operations run without founder bottlenecks."
    watch="Technical debt is now due and security/compliance are no longer deferrable. The founder becoming the bottleneck is the failure mode — systematize, don't firefight. Beware expansion before you're ready." ;;
  scale)
    goal="build systematic, auditable growth and a defensible moat through accumulated depth; the founder shifts from builder to public-facing executive."
    gate="a threshold event — sustainable profitability, IPO-readiness, or acquisition. Litmus: 'If a well-funded incumbent copied your product today, would your users stay?'"
    watch="Delegate the operational layer to systems you actually trust. Compound accumulated data and workflow lock-in into a moat a copycat can't recreate in under two years." ;;
  *) exit 0 ;;
esac

cat <<EOF
[Centaury Forge] Founder stage: ${stage}.
- Stage goal: ${goal}
- Exit criteria: ${gate}
- Discipline to hold: ${watch}
Pressure-test with /centaury-forge:devils-advocate (a core move at every stage). Run /centaury-forge:centaury for a full status read and next actions.
EOF
exit 0
