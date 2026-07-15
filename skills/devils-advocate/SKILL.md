---
name: devils-advocate
description: Use to pressure-test any idea, plan, metric, or thesis by turning Claude into a structured adversary that argues against you and hunts disconfirming evidence — a core move at every stage.
allowed-tools: WebSearch WebFetch Read Write
---

## When to use

Before committing real time or money to any idea, plan, metric, roadmap, or thesis — and after any research pass that came back flattering. Confirmation bias now comes with a research engine: ask an AI tool for evidence supporting what you already believe and it will find it. This skill points the same engine the other way. It is a core use case at every stage of the startup life cycle; every other `/centaury-forge` play should end by running this one.

## The play

AI follows your direction. A founder who stops asking hard questions can assemble an elaborate, well-researched-looking case for a bad idea while feeling fully confident they performed due diligence. The antidote is the same tool pointed the opposite way — Claude pressure-tests an idea as thoroughly as it validates one. Run it in Chat for a fast gut-check, in Claude Cowork when you want to sit inside the doc and iterate, or in Claude Code when the thesis is backed by data or files in the repo.

## Do this

Run at least moves 1, 2, and 4 on anything you are about to commit to. Paste your idea, plan, or numbers where bracketed.

1. Argue against it and hunt disconfirming evidence.
```
Argue AGAINST this idea. Do not hedge, do not balance it with the upside.
[paste idea / one-paragraph thesis]
Surface only disconfirming evidence: negative market signals, competitors
who tried this and failed, customer behavior patterns that cut against it,
and structural obstacles a supportive synthesis would quietly deprioritize.
For each, cite a real source or say "no evidence found". Give me the 5
strongest reasons this fails.
```

2. Pre-mortem — assume it already failed.
```
It is 12 months from today and [idea/plan] has failed. Write the post-mortem.
Enumerate the most likely causes of death, ranked by probability, each with
the earliest warning sign I could see now. Specific to my situation, not
generic startup risks.
```

3. Steelman the competitor.
```
Make the most compelling possible argument for why [competitor] succeeds in
this market and I do not. Steelman them: distribution, capital, timing, and
structural advantages. What do they see that I am ignoring?
```

4. Skeptic's read of the metrics.
```
Here are my numbers: [paste metrics / dashboard / cohort data].
What would a skeptic say about these numbers? Separate real signal from
flattering noise. Which are vanity metrics, survivorship-biased, or too small
a sample to trust? What single number, if true, would falsify my story?
```

Extension — scenario planning / roadmap: `Give me base, downside, and upside scenarios for [plan]; for the downside, what breaks first and what is the leading indicator I would watch?`

Save the result next to your original thesis in `decisions/devils-advocate-[topic]-[date].md`, so the counter-case is on record when you revisit the decision.

## Output

A written adversarial case: ranked failure modes, disconfirming evidence with sources (or an explicit "none found"), the competitor's strongest hand, and which metrics are noise. It lives beside the pro-case, never replacing it — you decide against both.

## Anti-pattern it defends against

Due-diligence theater: building an elaborate, well-researched-looking case for a bad idea by only ever asking the research engine to agree with you, then mistaking that for rigor.

## Exit signal

When research and structured adversarial thinking surface evidence that your idea needs revision, that is the signal to pivot — not a cue to re-run the search until it flatters you again. If moves 1–4 turn up no disconfirming evidence you cannot answer, proceed with the decision on record.
