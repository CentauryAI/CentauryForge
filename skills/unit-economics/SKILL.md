---
name: unit-economics
description: Use in the Launch stage to prove growth is repeatable and channel-driven with defensible CAC, LTV, and payback.
---

## When to use

Launch stage, Growth Repeatability. Fire this when someone asks "is our growth
real?" — i.e. can you acquire users predictably through specific channels with
understood unit economics, not just retain them. This is Launch exit criterion
#1: **Growth is repeatable and channel-driven.** The pass condition: CAC, LTV,
and payback period are numbers you know and can defend.

Live state:
!`centaury status`

## The play

Founder-led growth works only to a point. You separate channels that are
**repeatable and defensible** from ones that ran on **ephemeral founder hustle**
(a well-timed post, personal relationships with early customers), model CAC by
channel, LTV, and payback, then set the thresholds that mean growth is genuinely
channel-driven rather than founder-driven.

## Do this

1. **Inventory channels, split hustle from engine.** In Chat, force the taxonomy:
```
Here are every acquisition channel that produced a signup or a paying customer
in the last 90 days: [paste raw list + rough volumes]. For each channel classify
it as REPEATABLE-DEFENSIBLE or FOUNDER-LED-HUSTLE. Founder-led = only moved
because I personally posted, DM'd, or knew the customer. Push back if I'm
flattering a channel that's really just me.
```

2. **Model CAC by channel.** In Claude Cowork, build the spreadsheet together:
```
Build a CAC-by-channel model from this data: [spend, ad cost, my hours + loaded
hourly rate, tools, referral incentives] and [customers acquired] per channel.
Attribute my founder time as a real cost. Output CAC per channel and flag which
CACs are rising month over month.
```

3. **Model LTV.** Same doc:
```
From this retention and revenue data [cohorts, churn, ARPU, gross margin],
compute LTV per segment. State every assumption (churn curve, margin, horizon)
as an editable cell. Give me an LTV I can defend to an investor, not the
optimistic one.
```

4. **Compute payback period per channel.** Same doc:
```
Using the CAC-by-channel and LTV models, compute payback period (months to
recover CAC) for each REPEATABLE-DEFENSIBLE channel. Rank channels by payback.
Mark any channel where payback is longer than our runway can fund.
```

5. **Set the channel-driven thresholds.** Decide the bar before you grade:
```
Propose unit-economics thresholds (LTV:CAC ratio, max payback period, min
volume) that would let us honestly say growth is CHANNEL-DRIVEN not
FOUNDER-DRIVEN for this business. Justify each number against our margins and
runway. These become our go/no-go gates for scaling a channel.
```

6. **Adversarial check — mandatory.** Run /centaury-forge:devils-advocate on the
whole model before you trust it:
```
/centaury-forge:devils-advocate
Attack this unit-economics model: [paste artifact]. Where am I hiding founder
hustle inside a "channel"? Which cohort is too young to prove LTV? What breaks
CAC if I stop personally posting?
```

7. **Persist and watch the limit signals.** In Claude Code, save the model and a
tracker, then monitor the three warning signs:
```
Save the model to unit-economics.md and generate cac-ltv-tracker.csv with a row
per channel (CAC, LTV, LTV:CAC, payback, monthly volume) and a monthly column.
Add a check that flags: flattening user curves, rising CAC, or pipeline that
only moves when I'm personally involved. Wire it to run monthly.
```

## Output

- `unit-economics.md` — CAC-by-channel, LTV, payback, thresholds, defensible narrative.
- `cac-ltv-tracker.csv` — per-channel numbers tracked monthly with limit-signal flags.
- A go/no-go verdict on each channel: scale, fix, or kill.

## Anti-pattern it defends against

Mistaking founder-led hustle for a growth engine — counting a viral post or a
personal relationship as a repeatable channel, then scaling spend against
economics you can't actually defend. Also: a single blended CAC that hides one
dying channel behind one lucky one.

## Exit signal

Every scaled channel is REPEATABLE-DEFENSIBLE, clears your LTV:CAC and payback
thresholds, and survived devil's advocate. Growth no longer requires the founder
personally in the pipeline. Launch exit criterion #1 met — move to the next.
