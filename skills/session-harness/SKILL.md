---
name: session-harness
description: Use throughout the MVP stage to run disciplined Claude Code sessions — open from SCOPE.md plus CLAUDE.md, log decisions at session end, and stop architectural drift.
---

## When to use

Every Claude Code session during the MVP build. Open with it, close with it. The
surface here is Claude Code; use Chat or Claude Cowork to draft the scope and
architecture prose, but the per-session discipline lives in this harness.

Current architectural context (recent log):
!`tail -n 15 CLAUDE.md 2>/dev/null || echo "no CLAUDE.md yet — create one this session"`

## The play

Agentic technical debt compounds. Without specs and architectural constraints
written where the model can read them, each session re-derives foundational
decisions from scratch and those decisions drift — you end up with a codebase
that has no coherent mental model, not because any single piece is bad but
because the pieces were never designed to fit together, and it surfaces late.
The fix is mechanical: start every session from (1) the scope document and (2)
CLAUDE.md; end every session by updating CLAUDE.md with the decisions the
session surfaced. Five minutes of documentation per session is cheap insurance
against drift. The goal is a codebase whose structure you can explain, not just
one that runs.

## Do this

1. Open — reload the ground truth before touching code.
```
Read SCOPE.md and CLAUDE.md. In 5 bullets restate the current architecture,
the module boundaries, and what is explicitly OUT of scope. Flag any part of
today's task that SCOPE.md does not already cover. Do not write code yet.
```

2. Frame the session from the template.
```
Fill SESSION_TEMPLATE.md for today. TASK = <one sentence>. Pull the
constraints and patterns from CLAUDE.md that I must observe. List every
architectural decision this task will force me to make. Still no code.
```

3. Adversarial check on the plan before building — a core move at every stage.
```
/centaury-forge:devils-advocate — attack this session's plan. Which decision
here silently contradicts CLAUDE.md? Which introduces a piece that will not
fit the existing mental model? Which foundational choice am I re-deriving
instead of reading from the log?
```

4. Build under the constraints; surface every new decision.
```
Implement the task. Rule: any decision NOT already in CLAUDE.md — a new
dependency, a new boundary, a new pattern, a new assumption — STOP and name it
before you code it. Match the existing patterns; do not re-derive settled
choices from scratch.
```

5. Close — log the session into CLAUDE.md (the 5-minute insurance).
```
Append a dated entry to the "## Session Log" section of CLAUDE.md: WHAT was
built, WHICH decisions were made, WHAT assumptions the session introduced.
Then update the architecture section above it if any boundary moved. Keep the
whole entry under 10 lines.
```

## Output

- `SCOPE.md` — what the MVP is and is not; revisited (not rewritten) each session.
- `CLAUDE.md` — architectural context plus a dated `## Session Log`; the single
  source of truth the next session reads first.
- `SESSION_TEMPLATE.md` — reusable frame: context ref, this session's task,
  constraints/patterns to observe.

## Anti-pattern it defends against

Sessions that each re-derive foundations from scratch → architectural drift → a
codebase that runs but no one can explain. The failure surfaces late, when
pieces that were never designed to fit collide. Also guards against skipping
the close step: an undocumented decision is a decision the next session will
silently overwrite.

## Exit signal

You can explain the codebase's structure from CLAUDE.md alone, and a fresh
session re-derives nothing — it reads the log and continues. If new sessions
keep re-litigating settled decisions, your CLAUDE.md is stale; tighten step 5.
