---
name: stage-navigator
description: Use at the start of a founder session or when unsure what to do next — reads the current stage and returns its goal, exit criteria, top failure modes, and exactly which Centaury Forge skills to run next.
allowed-tools: Bash Read
---

## When to use
First thing in a session, or any time you catch yourself asking "what now?".
Never guess the stage — read it, confirm the exit gate, route to the right skill.

Current state: !`centaury status`

## The play
The playbook remaps the startup lifecycle into four stages — IDEA, MVP, LAUNCH,
SCALE — each with one goal, one exit gate, a founder role, and a fixed skill set.
Working the wrong stage's play is the core failure. This skill pins you to the
right one. All work happens across three surfaces: Chat (think), Claude Cowork
(delegate), Claude Code (build). Run /centaury-forge:devils-advocate on any exit
call before you advance.

## Do this
1. Read stage from `.centaury/state.json` (shown above). Unset → `centaury stage idea`.

2. Load the matching card. Paste the block for your stage to Claude:

```
Stage = IDEA. My role: research partner (validate a real problem before building).
Exit gate — problem-solution fit, all three YES:
(1) is the problem real and specific? (2) does my solution address the ACTUAL
problem validation revealed? (3) is enough signal to justify building?
Top failure modes: building before validating; leading questions; a solution
answering a problem nobody confirmed.
Score me 0-3 on the gate from what you know. Then name the ONE skill to run next
from: problem-hypothesis, competitor-map, market-sizing, trend-scan,
customer-discovery, outreach-engine, solution-concept, signal-prototype.
```

```
Stage = MVP. My role: direct the construction crew (smallest working product).
Exit gate — genuine evidence of product-market fit: a specific, identifiable
group RETURNS (retention), PAYS (revenue), or REFERS (referral).
Top failure modes: scope creep past the smallest product; shipping without
measurement; mistaking vanity signups for PMF; refusing to run pivot-diagnostic.
Which of return/pay/refer do I have hard evidence for? Then name the ONE next
skill from: architecture-first, session-harness, scope-guardian, security-review,
measurement-framework, pmf-signals, pivot-diagnostic.
```

```
Stage = LAUNCH. My role: systems architect (build systems that free my attention).
Exit gate — all three: (a) growth repeatable and channel-driven with defensible
CAC/LTV/payback; (b) product handles production workloads (hardened security,
compliance, reliability); (c) operations run without me as bottleneck.
Top failure modes: founder is the only working channel; tech debt blocking scale;
compliance deferred; no unit economics.
Score a/b/c. Then name the ONE next skill from: tech-debt-audit,
founder-bottleneck, compliance-workstream, pm-operating-system, unit-economics.
```

```
Stage = SCALE. My role: public-facing executive (systematic growth + a moat).
Exit gate — a threshold event: sustainable profitability, IPO-readiness, or
acquisition. Litmus: if a well-funded incumbent copied my product today, would
my users stay?
Top failure modes: growth that doesn't compound; no accumulated-depth moat;
still founder-dependent operations.
Answer the litmus with the specific reason users stay. Then name the ONE next
skill from: operational-handoff, enterprise-readiness, gtm-engine, domain-moat,
data-flywheel, workflow-lockin.
```

3. Run the single skill Claude named. Do not batch stages.

4. When you believe the gate is met, pressure-test before advancing:

```
I think I've cleared the <STAGE> exit gate: <your evidence, per criterion>.
Run /centaury-forge:devils-advocate against this. Where is the evidence thin,
the sample biased, or a criterion only partly met? Do NOT let me pass on vibes.
```

5. Gate survives the challenge → advance with /centaury-forge:stage-up (it moves
   `.centaury/state.json`). Save the exit-gate evidence to `.centaury/<stage>-exit.md`.

## Output
A one-line stage readout, a gate score per criterion, and the exact next skill to
run. Persistent artifact: `.centaury/<stage>-exit.md` capturing the evidence that
cleared each gate — the audit trail stage-up reads.

## Anti-pattern it defends against
Running the wrong stage's motion — polishing an MVP that has no validated problem,
scaling a launch with no defensible CAC/LTV. Also: self-certifying an exit gate
without the devil's-advocate pass.

## Exit signal
You know your stage, its gate score, and the one skill to run next — then run it.
