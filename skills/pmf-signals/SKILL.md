---
name: pmf-signals
description: Use during MVP iteration to test for genuine product-market fit with the Sean Ellis test, the effort test, and the retention/revenue/referral pattern.
allowed-tools: Read Write Edit
---

## When to use

You are iterating on the MVP and need to decide, honestly, whether you have
product-market fit — no matter how finished or unfinished the product feels.
Declaring PMF is a judgement call that combines founder intuition with
collected evidence. This skill assembles the evidence so your intuition is not
arguing with itself. Run it every iteration cycle, not once.

## The play

No single data point confirms PMF; it is a pattern that has to hold across
multiple iteration cycles before you can call it. You triangulate three
independent litmus tests — the Sean Ellis test, the effort test, and the
retention/revenue/referral exit condition — and only trust the call when all
three point the same way for one specific, identifiable group of users.

## Do this

1. Run the Sean Ellis test on active users (Chat to design, Claude Code to
   instrument).

```
Draft a Sean Ellis PMF survey for my active users. Required question: "How
would you feel if you could no longer use this product?" with four choices:
very disappointed / somewhat disappointed / not disappointed / N/A. Add two
open follow-ups: what type of person benefits most, and the main benefit they
get. Define "active user" for my product so I only survey people who have
actually used it. Write it to pmf/sean-ellis-survey.md and tell me the minimum
response count for the 40% threshold to mean anything.
```

2. Score it. More than 40% "very disappointed" is a meaningful PMF indicator.

```
Here are my Sean Ellis responses: [paste/CSV]. Compute the share who said
"very disappointed" over the active-user base. Is it above 40%? Segment that
group — what do they share that the "not disappointed" group lacks? That
segment is your identifiable group. Append the number and the segment to
pmf/pmf-tracker.md.
```

3. Run the effort test — log what it costs to keep users engaged (Claude
   Cowork).

```
Build pmf/effort-log.md as a weekly table: outreach sent, incentives given,
personal follow-ups, hours of founder energy spent keeping users engaged, vs
users who returned on their own. Pre-PMF, retention only holds while I push;
post-PMF the product pulls users back without me. Add a per-user column
flagging whether each returned because I intervened or on their own.
```

4. Read the effort trend — is it pulling or still pushing?

```
Read pmf/effort-log.md over the last 4 weeks. Is retention still requiring
constant intervention — outreach, incentives, personal follow-up, heroic
founder energy — or is the product starting to pull users back on its own?
Give me the ratio of self-returning vs intervention-driven users and whether
the trend is toward pulling or still pushing.
```

5. Track the exit condition across cycles: retention, revenue, referral.

```
Read pmf/pmf-tracker.md. For this iteration cycle, log the three exit-condition
signals for my specific identifiable group: RETENTION (they come back), REVENUE
(they pay), REFERRAL (they tell others). One data point does not confirm PMF —
show whether the pattern holds across the last 3 cycles or only spiked once.
Flag any signal that appeared in a single cycle only.
```

6. Pressure-test the call before you make it. Run
   /centaury-forge:devils-advocate against pmf/pmf-tracker.md — is the 40% real
   or a small-sample artifact, is the product actually pulling or am I still
   the engine, does the pattern hold across cycles or is it one lucky spike?

7. Make the judgement call (Claude Cowork).

```
Read pmf/sean-ellis-survey.md results, pmf/effort-log.md, and pmf/pmf-tracker.md.
PMF is a judgement call combining my intuition with this evidence, not one
metric. Lay out the case FOR and AGAINST declaring PMF: is >40% very
disappointed, is the product pulling instead of pushing, does
retention/revenue/referral hold across cycles for one identifiable group? Name
the single weakest link. Do not declare PMF for me — give the honest read and
let me call it.
```

## Output

- `pmf/sean-ellis-survey.md` — the survey + the minimum-response threshold.
- `pmf/effort-log.md` — weekly intervention cost vs self-returning users.
- `pmf/pmf-tracker.md` — per-cycle 40% number, identifiable segment, and the
  retention/revenue/referral pattern across cycles.

## Anti-pattern it defends against

Declaring PMF off one good cycle, off a product that merely feels finished, or
off retention you are personally propping up with heroic energy. Mistaking your
own founder effort for product pull is the trap the effort test exists to
catch. No single data point earns the call.

## Exit signal

More than 40% of active users say "very disappointed," the product pulls users
back instead of you pushing them, and retention/revenue/referral holds across
multiple iteration cycles for one specific, identifiable group — and that
pattern survives a devil's advocate pass. That is the clean exit from the MVP
stage.
