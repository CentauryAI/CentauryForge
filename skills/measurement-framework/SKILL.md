---
name: measurement-framework
description: Use before the MVP launches to define the metrics, benchmarks, and false-positive definition that separate real product-market fit from flattering noise.
allowed-tools: Read Write Edit
---

## When to use

Before your MVP ships and before the first user signs up. Run it once now;
re-run only if the product's core value action changes. If you have already
launched and are tracking data, you are late — do it anyway, today, before you
read another dashboard.

## The play

Founders who mistake early traction for PMF are the same ones who started
tracking data after launch, choosing metrics to assess what was working rather
than to surface what was not. The antidote: establish your measurement
framework before the first user shows up. Use Claude to define which metrics
matter for THIS product, what the benchmarks are, and which patterns in the
data are genuine PMF versus flattering noise. Lock retention benchmarks,
activation criteria, and Day 7 and Day 30 targets before releasing the MVP.
Then define what a false positive looks like — so you cannot rationalize noise
into a success story once the numbers start flattering you.

## Do this

1. In **Chat**, name the metrics that matter for this specific product:

```
I'm setting my measurement framework BEFORE my MVP launches — before the
first user. Product: <one line>. Core value action a user takes: <...>.
Who the user is: <...>. Business model: <...>.
Interview me until you can name the 4-6 metrics that actually signal
product-market fit for THIS product. No generic SaaS KPIs, no vanity metrics.
Tie every metric to my core value action. Do NOT answer yet — interview first.
```

2. Set benchmarks and time-boxed targets:

```
For each metric define: activation criteria (what "activated" means for my
core value action), retention benchmarks, and explicit Day 7 and Day 30
targets — a number to hit, with the reasoning. Where a benchmark is inferred
from comparable products, say so and give the range. Write it to
measurement-framework.md.
```

3. Define the false positive — before any data can flatter you:

```
Define what a FALSE POSITIVE looks like for my specific product: the traction
that will feel like PMF but isn't. Cover at least signups without activation,
revenue without retention, and initial enthusiasm without repeat usage —
translated into MY product's actions and numbers. State each as a rule:
"if <metric pattern> then it's noise, not PMF." Append to
measurement-framework.md.
```

4. Stress-test the framework before it goes live. Run
   /centaury-forge:devils-advocate on measurement-framework.md:

```
Attack this framework. Which target did I set low enough to guarantee I
declare victory? Which "activation" event is too cheap to mean anything?
Which false-positive rule did I write soft enough to talk my way past it?
```

5. In **Claude Cowork**, build the scoreboard the framework feeds:

```
Create pmf-tracking.md as a table from measurement-framework.md: one row per
metric, columns for benchmark, Day 7 target, Day 30 target, actual, and a
verdict cell (on-track / false-positive-triggered / miss). Add a weekly
readout block at the bottom.
```

6. In **Claude Code**, instrument the product so the numbers arrive on their
   own — wire the events for activation and retention before launch, not after:

```
Read measurement-framework.md. Add event tracking for exactly the activation
and retention events it defines — nothing more. Each event must map to one
metric in the file. No vanity events. Show me where each fires.
```

7. When data arrives, run the skeptic pass in **Chat**:

```
Here is my first <N> weeks of data against measurement-framework.md: <paste>.
Make the adversarial case against my own traction. What would a skeptic say
about these numbers? Which false-positive rules just fired? Am I looking at
PMF or flattering noise? Be blunt — assume I'm fooling myself.
```

## Output

- `measurement-framework.md` — the metrics, activation criteria, retention
  benchmarks, Day 7/Day 30 targets, and the explicit false-positive rules
- `pmf-tracking.md` — the live scoreboard the framework feeds

## Anti-pattern it defends against

Tracking data only after launch, with metrics chosen to confirm what's working
rather than surface what's not — then mis-identifying early traction as PMF.
Benchmarks and a false-positive definition set BEFORE the first user remove the
room to rationalize noise into a success story.

## Exit signal

measurement-framework.md exists with named metrics, activation criteria,
retention benchmarks, Day 7/Day 30 targets, and false-positive rules; it
survived a devil's-advocate pass; pmf-tracking.md is ready; and the events are
instrumented — all before the first user signs up. Now launch.
