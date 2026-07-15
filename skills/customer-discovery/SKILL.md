---
name: customer-discovery
description: Use in the Idea stage to plan and run customer discovery — who to talk to, what to ask, and how to read answers without fooling yourself.
---

## When to use

You have a problem hypothesis and need to validate it against real people before building. Two things decide what you learn: the quality of your questions and whether you are asking the right people. This skill drives both, plus honest post-interview analysis.

## The play

Precise target profile beats a long contact list. Questions that surface what people DID beat questions about what they THINK they would do. Then read the evidence adversarially so you do not just confirm what you hoped.

## Do this

1. Define the target profile (Chat). A precise profile is infinitely more valuable than a long list.

```
My hypothesis: [problem] felt acutely by [rough who]. Turn this into a precise
target profile: exact job titles, company types, team structures, seniority
levels most likely to feel this pain acutely. Then list where they are
reachable — communities, events, LinkedIn groups, Slack workspaces — and a
prioritization framework ranking who to reach first by how close they sit to
the problem. If my hypothesis implies more than one persona, split them.
```
Save as `discovery/target-profile.md`.

2. Draft your interview questions BY HAND first — do not let Claude write them cold.

3. Audit the questions (Exercise A, Chat). Order them to surface behavior, not speculation.

```
Here are my draft interview questions: [paste]. Audit each one. Flag any that
is leading, future-facing, or too broad. The rookie mistake is asking "would
you use something like this?" instead of "tell me about the last time you
dealt with this problem" — rewrite every offender into a past-behavior
question. Then pick the two or three moments most likely to produce a
deflection and design a follow-up probe for each. If I have multiple personas,
give me a distinct question set per persona.
```
Save as `discovery/interview-framework.md`.

4. Pressure-test the framework before you spend interviews on it. Run /centaury-forge:devils-advocate against `discovery/interview-framework.md` and `discovery/target-profile.md` — is the profile too broad to be reachable, are any questions still fishing for the answer you want?

5. After EACH interview, analyze the notes (Chat or Claude Code).

```
Here are my raw notes from interview [n]: [paste]. Separate into three: what
CONFIRMED my hypothesis, what CHALLENGED it, and what was genuinely
SURPRISING. Quote the person's actual words for each; do not paraphrase into
agreement. Append to my running log.
```
Append to `discovery/interview-log.md`.

6. Every FIVE interviews, synthesize and check for wishful reading (Exercise B, Claude Cowork).

```
Read my last five interviews in discovery/interview-log.md. Produce two lists:
evidence that SUPPORTS my hypothesis, evidence that CHALLENGES it. If the
support list is significantly longer, tell me straight — does that asymmetry
reflect the data, or does it reflect what I was hoping to find? Point to the
specific notes that would change my mind if I read them honestly.
```

7. When the two lists point somewhere other than your original hypothesis, run /centaury-forge:devils-advocate on your interpretation before you decide to persevere or pivot.

## Output

- `discovery/target-profile.md` — titles, company types, team structures, seniority, reachable-where, priority ranking, personas.
- `discovery/interview-framework.md` — audited past-behavior questions per persona, with deflection probes.
- `discovery/interview-log.md` — per-interview confirm/challenge/surprise entries, quoted.

## Anti-pattern it defends against

Asking generic future-tense questions ("would you use this?"), talking to whoever is easy to reach, and reading transcripts for validation. If the support list always runs longer than the challenge list, you are interviewing your own hope, not the market.

## Exit signal

You can name the specific persona who feels the pain acutely, the challenge list survives a devil's advocate pass, and the surprises have stopped being surprising — the problem is understood well enough to scope a solution.
