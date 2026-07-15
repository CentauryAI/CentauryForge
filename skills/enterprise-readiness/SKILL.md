---
name: enterprise-readiness
description: Use in the Scale stage to run a gap analysis against your ideal enterprise buyers — the docs, SLAs, and support infrastructure procurement requires before signing a multi-year contract.
---

## When to use

You have reached the Scale stage. Buyers no longer evaluate only your product — they want proof your organization can be a dependable, long-term infrastructure partner. Institutional buyers signing multi-year contracts demand documentation, SLAs, and support infrastructure before they sign, and hold you to them after. Run this before you promise anything to an enterprise procurement team.

Current forge state:
!`centaury status`

## The play

The challenge is no longer the codebase — it is everything built around it. Anchor the work in three named accounts, produce one gap analysis, then sequence the fixes across the three surfaces: Chat drafts the written infrastructure, Claude Code hardens the codebase and builds the observability that makes SLAs enforceable, Claude Cowork runs the operational support layer.

## Do this

1. Name the three accounts and produce the gap analysis (Chat). Pick your three most demanding prospects, or three ideal customers you would love to sign.

```
For each of these 3 accounts: [ACCT 1], [ACCT 2], [ACCT 3].
Produce a gap analysis: what documentation, SLAs, and support
infrastructure would an enterprise procurement team at each expect
to see before signing a multi-year contract — and where do we
currently fall short? Table per account: Requirement | Their
expected bar | Our current state | Gap | Owning surface (Chat /
Claude Code / Claude Cowork). Save as enterprise-gap-analysis.md.
```

2. Draft the written infrastructure procurement expects (Chat). Convert institutional knowledge into a system that scales.

```
From enterprise-gap-analysis.md, draft the written infrastructure
enterprise procurement expects: product documentation, support
playbooks, and SLAs. For each SLA, state the metric, the target,
the measurement method, and the remedy on breach. Flag any target
we cannot yet measure. Save docs to /enterprise/ and SLAs to
enterprise-slas.md.
```

3. Harden the codebase and build the observability that makes SLAs enforceable (Claude Code).

```
Audit and harden this codebase against the reliability and security
standards the gap analysis lists for these enterprise contracts.
Then build the technical support infrastructure a Discord community
never needed: logging, monitoring, incident-response tooling, and
the observability layer that makes each SLA in enterprise-slas.md
actually enforceable. An SLA we cannot measure is not a commitment —
list every one that lacks instrumentation.
```

4. Stand up the operational support layer (Claude Cowork).

```
Run the operational layer of enterprise support from the gap
analysis: ticket routing, escalation workflows, documentation
updates triggered by product changes, renewal tracking, and the
reporting cadences enterprise customer success relies on. Map each
to an owner and a trigger. Save as support-operations.md.
```

5. Stress-test the commitments before you sign anything. Run /centaury-forge:devils-advocate on the SLAs.

```
Attack enterprise-slas.md as the procurement team's technical
reviewer. Which target will we breach first under real load? Which
remedy is unbounded liability? Which "supported" claim has no
observability behind it? Rank by likelihood we get held to it and
fail.
```

## Output

- `enterprise-gap-analysis.md` — per-account requirement/gap/owner table
- `/enterprise/` docs + `enterprise-slas.md` — measurable SLAs with remedies
- Codebase: logging, monitoring, incident-response, observability landed
- `support-operations.md` — routing, escalation, renewal, reporting cadences

## Anti-pattern it defends against

Promising enterprise-grade guarantees to close a deal, then discovering post-signature that no logging, monitoring, or observability exists to measure — let alone enforce — the SLA you committed to. Never sign an SLA the observability layer cannot prove.

## Exit signal

All three named accounts have zero open red gaps, every SLA in `enterprise-slas.md` is instrumented and measurable, and Claude Cowork is running renewal and reporting cadences without you in the loop.
