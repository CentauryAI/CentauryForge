---
name: data-flywheel
description: Use in the Scale stage to compound accumulated user-behavior data into a defensible advantage and write the moat narrative it supports.
---

## When to use

You have real usage at scale and are collecting interaction data (accept/reject
signals, workflow traces). You need to turn that raw exhaust into a compounding,
copy-proof advantage — and into a moat narrative product marketing can ship.

Live flywheel state:
!`centaury status`

## The play

Compounding value: each improvement makes the product more useful, which drives
more usage, which creates more feedback, which drives more improvement. The data
that spins this loop is time-locked and context-specific — a copycat cannot buy
the behavioral fingerprint of thousands of users who have refined their
workflows inside your product. Your job: find the highest-signal patterns, wire
each into systematic model improvement, then name the moat honestly.

Surfaces: run the audit and moat narrative in **Chat** or **Claude Cowork**;
build the accept/reject instrumentation and pipeline in **Claude Code**.

## Do this

1. Audit the interaction data (Chat / Cowork). Feed Claude a summary: what you
   collect, how long you have been collecting it, how users engage over time.

```
Here's a summary of our product's interaction data: [what we collect, how long
we've been collecting it, what we know about how users engage over time]. Audit
it. Identify the THREE highest-signal behavioral patterns — weight accept/reject
signals (which outputs users keep vs. discard) highest. For each: how strong the
signal is, and what it reveals about our users' patterns, preferences, and edge
cases. Save to data-audit.md.
```

2. Design a feedback loop per pattern (Chat / Cowork) that converts ongoing
   usage into systematic model improvement.

```
For each of the three patterns, design a feedback loop that turns ongoing usage
into a systematic model improvement: what signal to capture, how it informs the
product roadmap, and the improvement it drives. Draw the loop explicitly:
usage -> feedback -> improvement -> more useful -> more usage. Save to
data-flywheel.md.
```

3. Instrument capture (Claude Code). Make accept/reject logging real and
   uniform across surfaces.

```
Wire the accept/reject instrumentation for pattern #1 in data-flywheel.md: log
which outputs users accept and which they reject, tagged so we can slice by user
segment and cohort age. Add the event schema to CLAUDE.md so every current and
future surface logs the same signal identically.
```

4. Stress the moat before you claim it. Run the structured devil's advocate.

```
/centaury-forge:devils-advocate on this claim: a well-resourced competitor
starting today could not replicate our data advantage in under two years. Attack
it — where could they buy, scrape, synthesize, or shortcut around our behavioral
fingerprint? Where is the loop leaky (data we log but never feed back)? List each
survivable claim vs. each one that dies.
```

5. Draft the one-page moat narrative (Chat / Cowork), grounded only in claims
   that survived step 4.

```
Draft a ONE-PAGE moat narrative for product marketing: the story of how our data
flywheel works, how long it has been spinning, and why a well-resourced
competitor starting today could not replicate it in under two years. Use only the
surviving claims from the devil's advocate pass — no unbacked defensibility.
Save to moat-narrative.md.
```

## Output

- `data-audit.md` — the three highest-signal patterns, ranked by signal strength.
- `data-flywheel.md` — one designed feedback loop per pattern.
- `CLAUDE.md` — the shared accept/reject event schema, so instrumentation stays uniform.
- `moat-narrative.md` — the one-page story, every claim survived devil's advocate.

## Anti-pattern it defends against

Vanity data hoarding: treating raw log volume as a moat while nothing flows back
into improvement, so the loop never spins. And claiming defensibility a
competitor can simply buy or scrape — a moat narrative that dies the moment
anyone with a budget reads it. The moat is the compounding accept/reject loop,
not the size of the table.

## Exit signal

Each of the three patterns drives at least one shipped improvement; the loop is
instrumented and measurably tightening (usage up, reject rate down); and
`moat-narrative.md` survives /centaury-forge:devils-advocate with a credible
replication time above two years.
