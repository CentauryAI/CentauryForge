---
name: solution-concept
description: Use near the end of the Idea stage to design and stress-test the final solution concept against the problem the validation actually revealed, not the one you assumed going in.
---

## When to use

Validation is done: the problem is real, you know who has it, and you have a
solution concept the evidence supports. Run this before you leave the Idea
stage and start building. Skip it and you build for the problem you assumed,
not the one you found.

Stage context: !`centaury status`

## The play

Reality checkpoint. Use Chat (thinking) and Claude Cowork (drafting the doc)
to develop and challenge the concept from every angle — gaps, alternatives,
scale — and to force the core question: does this design address the problem
validation revealed, or the problem you walked in with?

## Do this

1. Restate the concept against the evidence. In Chat, paste your solution
   concept and your validation findings:
   ```
   Here is my solution concept: <paste>. Here is what validation actually
   found — the real problem, who has it, the evidence: <paste>. Two things:
   (1) restate the problem my validation revealed in one sentence, in your
   words. (2) Tell me where my design is solving the problem I ASSUMED going
   in versus the problem the evidence shows. Be specific about the drift.
   ```

2. The three-assumptions exercise (core move). Still in Chat:
   ```
   Identify the three assumptions this design depends on most heavily. For
   each: (a) name it precisely, (b) state what would have to be true for it
   to hold, (c) state the consequences if it does NOT hold. Rank them by how
   much of the design collapses if the assumption is wrong.
   ```

3. Gaps and alternatives:
   ```
   Given the problem validation revealed, what are the gaps in this design —
   what does it not address that it should? Then propose 2-3 genuinely
   different alternative solution concepts that attack the same problem, and
   say what each buys me that mine doesn't.
   ```

4. Stress the weakest assumption at scale:
   ```
   Take assumption #1 from the ranked list. What would have to be true for
   this solution to work not just for my first users but at scale? Where does
   the design break first as volume/variety/edge cases grow?
   ```

5. Adversarial pass. Run /centaury-forge:devils-advocate on the concept doc
   before you lock it — treat every assumption that survived above as a claim
   to be broken, not a foundation.

6. Save the artifact. In Claude Cowork, capture the outcome:
   ```
   Draft solution-concept.md: the problem as validation revealed it, the
   final concept, the three ranked assumptions with what-must-be-true and
   consequences, the alternatives considered and why rejected, and the
   scale-break points. Keep it tight enough to reread before every build
   decision.
   ```
   Write it to `docs/solution-concept.md`.

## Output

`docs/solution-concept.md` — the concept, the three load-bearing assumptions
with their conditions and failure consequences, rejected alternatives, and
known scale-break points. This is the reference the Build stage checks
against.

## Anti-pattern it defends against

Building the solution to the problem you assumed at the start, because the
concept never got re-anchored to what validation actually surfaced. Also
guards against a concept whose survival depends on unexamined assumptions you
never wrote down.

## Exit signal

You can name the three assumptions the design most depends on, what each needs
to be true, and what breaks if it fails — and `docs/solution-concept.md`
records all of it. Then move to the Build stage.
