---
name: problem-hypothesis
description: Use at the very start of the Idea stage to sharpen a fuzzy problem into a single testable hypothesis before any validation or building.
---

## When to use

You have a fuzzy observation, not a validated claim, and no artifact yet. Run this
BEFORE any validation, customer outreach, or building. If you cannot state who has
the problem, how often, how severely, and what they do about it now, you are not
ready to validate.

## The play

Convert an observation into ONE testable hypothesis, then attack it. An observation
("people struggle with expense reporting") points at nothing you can test. A
hypothesis names the WHO, the quantified cost, and the structural cause:

- Testable: "Finance managers at mid-market companies spend four-plus hours a week
  reconciling submissions because their current tools don't integrate with their
  accounting software."
- Testable: "In-house legal teams at mid-market companies spend 3+ days per contract
  review cycle because redlines are managed across email threads rather than a single
  version-controlled document."
- Not testable: "Contract review takes too long."

Do the sharpening in Chat or Claude Cowork; save the final artifact from Claude Code.

## Do this

1. Dump the raw observation and force specificity. Paste into Chat:

```
Here's a rough problem I keep noticing: <observation>.
Interrogate it until it is specific. Answer precisely, and flag every answer
that is still vague and what's missing to make it concrete:
- WHO exactly has this (role, company size/segment)?
- HOW OFTEN does it hit them?
- HOW SEVERELY (hours, dollars, or risk per occurrence)?
- WHAT do they do about it today?
```

2. Rewrite it as one hypothesis matching the named template:

```
Rewrite my problem as ONE testable hypothesis in this exact shape:
"[specific WHO] spend [quantified cost] on [task] because [structural cause]."
Benchmark mine against these two testable examples:
- "Finance managers at mid-market companies spend four-plus hours a week
  reconciling submissions because their current tools don't integrate with
  their accounting software."
- "In-house legal teams at mid-market companies spend 3+ days per contract
  review cycle because redlines are managed across email threads rather than
  a single version-controlled document."
Then contrast mine with the non-testable version ("Contract review takes too
long") and tell me which of the four specificity questions mine still can't answer.
```

3. Gate it. Do not proceed until every question has a precise answer:

```
Score my hypothesis. For each of WHO / HOW OFTEN / HOW SEVERELY /
WHAT-THEY-DO-NOW, is the answer precise enough to design a validation test
around? If any is still an observation and not a claim, say so and tell me
not to proceed.
```

4. Attack it. Force disconfirming evidence a supportive synthesis would bury:

```
Now argue against this hypothesis. Surface disconfirming evidence:
- negative market signals
- failed competitors who tried this exact wedge and why they failed
- structural obstacles: why the pain persists and why buyers tolerate it today
What would have to be true for this to be a bad problem to chase?
```

Then run /centaury-forge:devils-advocate for the full structured adversarial pass.

5. Persist the result from Claude Code:

```
Write to PROBLEM.md, one page, no filler:
- the final one-sentence testable hypothesis
- precise answers to WHO / HOW OFTEN / HOW SEVERELY / WHAT-THEY-DO-NOW
- the top 3 disconfirming risks and what would falsify the hypothesis
```

## Output

A single `PROBLEM.md`: one testable hypothesis in template form, the four specificity
answers, and the named disconfirming risks. This is the input to every later stage.

## Anti-pattern it defends against

Moving to validation or building on an observation that cannot answer who / how often
/ how severely / what-they-do-now. An untestable problem statement passes no test
because there is nothing to test — you burn weeks validating a sentence, not a claim.

## Exit signal

Hypothesis fits the template, all four questions have precise answers, and it survived
the adversarial pass with named risks, not hand-waves. Only then hand off to validation.
