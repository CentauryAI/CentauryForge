---
name: operational-handoff
description: Use in the Scale stage to map the founder's operational bottlenecks and hand day-to-day work to Claude Cowork while keeping the judgment calls on the founder's plate.
allowed-tools: Bash Read Write Edit
---

## When to use
- Scale stage, once the Launch-stage systems exist and you must decide what to actually let go of.
- You suspect you have become the bottleneck, or you are afraid that handing off will lose context only you have.

Current state: !`centaury status`

## The play
Scale makes two demands on the systems Launch built: (1) mature them until they
are fully trustworthy, then (2) actually trust them. The hard part is codifying
the institutional knowledge that lives only in your head into systems that are
documented, auditable, and transferable. Hand off too much, too fast and
critical decisions get made without crucial context only you can provide; hold
on too long and you become the bottleneck. Think in Chat, delegate to Claude
Cowork, build the guardrails in Claude Code.

## Do this

1. Build the founder-only list first — everything not on it is a delegation candidate.
```
Scale stage. Build the list of things ONLY I should still be doing at this
stage. Seed it with the playbook's four: product narrative decisions, board
relationships, enterprise deals, and founder-to-founder conversations. Add any
others that genuinely require context only I hold — justify each in one line.
Be strict: if a task is documentable and transferable, it does NOT belong here.
Output as FOUNDER-ONLY.md.
```
Save it as `FOUNDER-ONLY.md`.

2. Produce the bottleneck map of your current operational layer.
```
Map my operational layer as a table: every workflow, decision, and approval
currently routed through me. Columns: item | what routes through me | is this
documented anywhere but my head? | on FOUNDER-ONLY.md (yes/no).
No filler, one row per real thing I touch in a normal week.
Output as BOTTLENECK-MAP.md.
```
Save it as `BOTTLENECK-MAP.md`.

3. Run the week-away stress test on the map.
```
For each row in BOTTLENECK-MAP.md, extrapolate what happens when I am
unavailable for a week. Mark STALLS or RUNS. The ones that stall are where I
am still hands-on enough to derail progress. Return only the STALLS list,
ranked by how fast the stall causes damage.
```

4. Diagnose each stalling workflow and fix or replace the automation.
```
For each stalling workflow, tell me which is missing or too weak: handoff
criteria, escalation paths, or exception handling. Recommend the specific fix,
and say whether I should UPDATE the existing Claude Cowork automation or
REPLACE it. Do not hand off any workflow whose stall traces to missing context
I have not yet written down.
```

5. Cross-check stalls against the founder-only list.
```
Cross-reference the STALLS list with FOUNDER-ONLY.md. For each stall NOT on the
founder-only list, this is a hand-it-off-now candidate: give the handoff
criteria, escalation path, and exception rules Claude Cowork needs to run it
unsupervised. For each stall that IS on the list, the fix is a better escalation
path to me, not automation — draft that path.
```

6. Send every proposed handoff through the structured devil's advocate.
Run /centaury-forge:devils-advocate on each "hand it off now" item before you flip
the switch. The move it must survive: "what irreversible decision could this
automation make without context only the founder holds?" Only hand off what
survives; keep the rest on your plate with a tightened escalation path.

## Output
- `FOUNDER-ONLY.md` — the guarded list of founder-only work.
- `BOTTLENECK-MAP.md` — the operational layer, week-away verdicts, and per-workflow fixes (update vs replace).
Re-run steps 2-3 each Scale cycle; the map is a living document, not a one-shot.

## Anti-pattern it defends against
Both failure modes at once: dumping everything onto AI automation so critical
calls get made without founder context, and clutching the whole operational
layer so you stay the single point of failure. The map forces each workflow to
earn its handoff or its keep — no vibes.

## Exit signal
Nothing on FOUNDER-ONLY.md is automated, everything off it is delegated or
running in Claude Cowork, and a full week of your absence stalls nothing on
BOTTLENECK-MAP.md.
