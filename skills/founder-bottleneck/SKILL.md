---
name: founder-bottleneck
description: Use in the Launch stage to audit everything the founder personally handles and systematize it into automate / delegate-to-a-human / founder-only work.
---

## When to use

You are in the Launch stage and you have become the constraint. At MVP, being
in every loop was an asset; now support volume grows, product decisions stack,
and operational complexity multiplies around you. There is rarely a clean
moment when it flips — the risk is missing it and staying in builder mode while
the org stalls. Run this when you see the telltale signs:

- Decisions that should take an hour now take a week to get to.
- Support requests pile up because only you know the answer.
- Operational tasks only happen when you personally remember to do them.

## The play

Do an all-out audit of everything you personally handle, from the tiniest task
to the highest-stakes decision. Then sort it into three buckets — **automate
entirely / human-but-not-you / founder-judgment** — and design the workflow
logic for the automation candidates. The shift is from doing the work to
designing the systems that do the work. Drive it in **Claude Cowork**.

## Do this

1. In **Claude Cowork**, run the structured audit. Hold nothing back — the
   tiny recurring stuff is where you are quietly buried. Paste:

```
Run a structured audit of my current operational load as founder. Interview
me until you have captured EVERYTHING I personally handle:
- every recurring task (daily/weekly/monthly), even trivial ones
- every decision that lands on my desk
- every workflow that only happens because I remember to do it
For each: how often, how long it takes me, and what breaks if I stop.
Do not categorize yet. Build the raw inventory first.
```

2. Categorize the inventory. Paste:

```
Now categorize every item into exactly one bucket:
1. AUTOMATE ENTIRELY — no human judgment required
2. HUMAN-BUT-NOT-YOU — needs a person, not specifically the founder
3. FOUNDER-JUDGMENT — genuinely merits my time and attention
For each item name the bucket and one line of why. Flag anything I only kept
in bucket 3 out of habit or control, not real need.
```

3. Stress-test the split — bucket 3 is almost always too fat. Run
   /centaury-forge:devils-advocate on the categorization:

```
Attack this categorization. Which FOUNDER-JUDGMENT items am I hoarding that
a rule or a hire could handle? Which AUTOMATE items hide a judgment call that
will produce garbage unattended? Where does "only I know this" mean I never
wrote it down, not that it needs me?
```

4. Design the workflow logic for every automation candidate. Paste:

```
For each AUTOMATE-ENTIRELY item, design the workflow logic:
- TRIGGER: what starts it
- DECISION RULES: the explicit rules that replace my judgment
- OUTPUT: what it produces
- DESTINATION: where the output goes when it is done, and who is notified
Make the rules concrete enough to hand to Claude Code to build.
```

5. Save the audit and hand off the builds. Write the inventory + buckets to
   `bottleneck-audit.md` and the automation specs to `workflow-logic.md`. For
   each automation candidate, take its spec into **Claude Code** and build the
   workflow; for HUMAN-BUT-NOT-YOU items, write the one-page handoff doc so
   the answer lives outside your head.

## Output

- `bottleneck-audit.md` — the full operational inventory, each item tagged
  automate / human-but-not-you / founder-judgment.
- `workflow-logic.md` — trigger, decision rules, output, and destination for
  every automation candidate, ready for Claude Code.

## Anti-pattern it defends against

Staying in builder mode: keeping every loop, calling the pile of unwritten
answers "judgment," and letting the org stall around a founder who never
transitioned from doing the work to designing the systems that do it.

## Exit signal

Bucket 3 is small and honest, the automate candidates are running as workflows
or specced for Claude Code, and the human-but-not-you answers live in docs, not
your memory. Decisions stop waiting a week for you.
