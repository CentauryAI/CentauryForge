---
name: tech-debt-audit
description: Use in the Launch stage to run a full architectural audit of the MVP codebase with Claude Code and sequence remediation before the debt compounds.
allowed-tools: Read Write Edit Bash Grep Glob
---

## When to use

You have launched. The MVP codebase — built for speed and validation, "ran
well enough to prove the product worked" — is now under production traffic,
new features, and growing complexity, and the shortcuts are surfacing. The
debt you took on at MVP was a reasonable velocity tradeoff; in Launch it
starts accruing interest, and the longer it sits the more expensive it is to
fix. Run this before the next feature wave, not after it doubles the mess.

## The play

Three moves in order: a systematic **architectural audit** in Claude Code to
find the structural weaknesses; **targeted refactoring** of the worst of them;
and a **meaningful expansion of test coverage** so the next round of feature
work does not reintroduce the same problems. Claude Code produces the
findings; Claude triages and sequences them across your sprints. Then the MVP
decisions that only ever lived in your head get written into CLAUDE.md.

## Do this

1. Run the full audit in **Claude Code**:

```
Audit this MVP codebase for technical debt. Produce a PRIORITIZED list in
three sections:
1. Structural weaknesses — where the codebase is brittle, and the shortcuts
   that will become expensive to maintain as we add features.
2. Test coverage gaps — where coverage is thin enough that the next round of
   feature work will reintroduce the same problems. Name the files.
3. Refactoring candidates — ranked by cost-of-delay, not by how ugly it looks.
For each item: file/module, why it hurts now, blast radius if untouched, rough
effort. Write it all to tech-debt-audit.md. Do not fix anything yet.
```

2. Pressure-test the "acceptable debt" calls before they become law. Run
   /centaury-forge:devils-advocate on the audit:

```
Read tech-debt-audit.md. Attack my severity ranking. Which item I ranked low
is the actual landmine under production traffic? Which "refactor candidate" is
cosmetic and safe to leave for a year? Where is coverage thin on a money or
auth path and I under-called it?
```

3. Feed the findings back to **Claude (Chat)** to triage and sequence across
   sprints:

```
Here is tech-debt-audit.md: <paste>. My sprint cadence: <e.g. 2 weeks>. My
committed feature roadmap for the next 2 sprints: <paste>.
Sequence the remediation into four buckets:
- FIX BEFORE NEXT RELEASE — significant issues that block or endanger it
- PARALLEL — safe to handle alongside feature development
- WAIT A SPRINT — real but deferrable
- ACCEPTABLE ONGOING DEBT — fine to carry given our current stage, named
Justify each placement against blast radius and effort. Write remediation-plan.md.
```

4. Capture the MVP architecture into **CLAUDE.md** so every future session
   starts from shared understanding:

```
The MVP made these architectural decisions that were never written down:
<dump what lived in your head — patterns chosen, shortcuts taken, why>.
Write them into CLAUDE.md: how the system was designed and WHY, plus the
accepted-debt items from remediation-plan.md so no session "fixes" a
deliberate tradeoff by accident. Terse, imperative, scannable.
```

5. Execute only the FIX-BEFORE-NEXT-RELEASE bucket now, in **Claude Code**,
   and close the coverage gap as you go:

```
Read remediation-plan.md and CLAUDE.md. Take the FIX BEFORE NEXT RELEASE
bucket only. For each: write the failing/characterization test FIRST, then
refactor until it passes, staying inside the CLAUDE.md boundaries. Report each
as done + covered. Leave the other buckets untouched.
```

## Output

- `tech-debt-audit.md` — prioritized structural weaknesses, coverage gaps,
  refactor candidates
- `remediation-plan.md` — four-bucket sequence across sprints
- updated `CLAUDE.md` — MVP decisions and accepted-debt list, committed

## Anti-pattern it defends against

Letting velocity-era shortcuts compound silently until every new feature costs
double and the next sprint reintroduces the same bugs on uncovered code.
Also: a big-bang rewrite of everything at once — the plan fixes only what
endangers the release and consciously carries the rest.

## Exit signal

The FIX-BEFORE-NEXT-RELEASE bucket is done and covered by tests,
remediation-plan.md holds the sequenced rest, and CLAUDE.md records the
architecture and the debt you are deliberately carrying. Ship the next release.
