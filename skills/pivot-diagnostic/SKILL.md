---
name: pivot-diagnostic
description: Use when three or more MVP iteration cycles have not moved toward product-market fit, to run a structured diagnostic that decides adjust, pivot, or return to the Idea stage.
allowed-tools: Read Write Edit
---

## When to use

You have completed three or more iteration cycles and your retention and
engagement have not moved meaningfully toward your PMF benchmarks. Before you
burn another cycle, stop and read what the data is telling you. Results that do
not confirm your starting direction are not failure — they are the MVP stage
working as designed, surfacing this before you over-invest in the wrong answer.

## The play

Feed Claude your retention data, your user feedback, and your original problem
hypothesis, and run the three diagnostic questions the playbook prescribes. The
answers — not your attachment to what you built — decide whether you adjust,
pivot, or return to the Idea stage. Most founders skip this and keep iterating
on the wrong answer; you run it cold.

## Do this

1. Assemble the evidence. In Claude Cowork, pull the three inputs into one file:

```
Create pivot-diagnostic.md. Pull in three sections: (1) retention/engagement
data across all my iteration cycles so far, (2) raw user feedback verbatim, not
summarized, (3) my ORIGINAL problem hypothesis as first written. Do not
interpret yet — just lay the three side by side.
```

2. Q1 — Is a segment responding differently? In Chat:

```
Read pivot-diagnostic.md. Question 1: is there a segment in this data
responding differently than the rest? The right audience is often already in
the data, just underweighted — the users who are NOT converting may never have
been the right target. Slice by every attribute I have. Name the segment and
the evidence, or state plainly there is none.
```

3. Q2 — Positioning problem or product problem? In Chat:

```
Question 2: the gap between the value I designed and the value users
experienced — is it a POSITIONING problem or a PRODUCT problem? Positioning: an
adjustment to onboarding, messaging, or core-feature emphasis fixes it without
changing what I built. Product: the disconnect runs deeper. Weigh the feedback
for which, and say which the evidence favors.
```

4. Q3 — What would have to be true, and is it realistic? In Chat:

```
Question 3: what would have to be true for the CURRENT product to find genuine
PMF? List each condition. Then, given what the retention and feedback actually
show, is that scenario realistic — or am I betting on a reality this data does
not support? Be blunt.
```

5. Adversarially test the reading before you commit. Run
   /centaury-forge:devils-advocate against pivot-diagnostic.md. It exists to
   kill the comfortable answer — usually "adjust" when the honest read is
   "pivot". Fold its strongest objection back in.

6. Call it. In Claude Cowork:

```
Read pivot-diagnostic.md plus the devil's-advocate pass. From the three
answers, choose one: ADJUST (right audience, positioning fix — name the
onboarding/messaging/feature change), PIVOT (right space, wrong product — name
the new bet), or RETURN TO IDEA STAGE (hypothesis itself did not hold). Write
the decision and the single piece of evidence that tips it to a DECISION block
at the top of the file.
```

## Output

- `pivot-diagnostic.md` — the three inputs, the three answered questions, the
  devil's-advocate pass, and a DECISION block reading adjust / pivot / return to
  Idea stage, with the one piece of evidence that tipped it.

## Anti-pattern it defends against

Endless iteration as a substitute for a decision — sanding the same wrong
answer because a pivot feels like admitting defeat. The MVP stage is built to
surface this; refusing to read it is the actual failure. Equally: calling
"pivot" on a positioning problem a messaging fix would have solved. Q2 exists to
keep you from throwing out a product that worked and an audience that was there.

## Exit signal

The DECISION block is filled with adjust, pivot, or return to Idea stage, backed
by the three diagnostic answers and one tipping piece of evidence — and you are
acting on it, not opening a fourth blind iteration cycle.
