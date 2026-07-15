---
name: scope-guardian
description: Use throughout the MVP stage to write and enforce a scope document that kills zero-friction scope creep before it sprawls the product.
allowed-tools: Read Write Edit
---

## When to use
- Right before you write the first line of the MVP, and every time a "just one more edge case" idea surfaces mid-build.
- Building with Claude Code feels effortless and nearly free — that is exactly when scope sprawls. Adding a feature takes an afternoon instead of a sprint, so the real cost of engineering time no longer polices you.

## The play
Zero-friction scope creep sprawls the product one defensible addition at a time. The antidote is a written scope definition created BEFORE building begins: what the product does, what it deliberately does NOT do, and the specific evidence from real users that would justify adding something new. It moves the decision point from "should we build this?" to "a critical mass of users have told us they cannot get value from the product without this?" Draft it in Chat, enforce it in Claude Code, and treat every Code session as executing decisions already made — not an invitation to throw in new ones.

## Do this

1. Draft the scope doc in Chat before any build session.
```
Act as my product scope partner. From this MVP concept: <paste concept>
Write SCOPE.md with three sections, no filler:
1. DOES — the specific jobs this MVP does, for one user, one workflow.
2. DELIBERATELY DOES NOT — edge cases, workflows, integrations we consciously
   refuse at v1, each with one line on why it waits.
3. FEATURE AMENDMENT CRITERIA — the specific evidence from real users that
   would justify adding something new.
Keep DOES short enough to build this week. Push back on anything that reads
as founder enthusiasm rather than a job a real user has today.
```
Save the result as `SCOPE.md` in the repo root.

2. Make the amendment bar unforgeable.
```
For each item in SCOPE.md > DELIBERATELY DOES NOT, write the exact trigger
that would flip it into DOES. Phrase every trigger as: "a critical mass of
users have told us they cannot get value from the product without <X>."
No trigger may be satisfiable by my opinion alone — only by user evidence.
```

3. When a new feature idea surfaces (it will), pressure-test it before touching code.
```
New idea: <paste idea>. Do not tell me whether it is good.
Classify it: genuine signal from users, or founder enthusiasm dressed up as
product thinking? Name which SCOPE.md amendment criterion it would satisfy,
and separate the user evidence I actually have from what I am assuming. If
the evidence is not there, tell me to log it, not build it.
```

4. Send survivors through the structured devil's advocate.
Run /centaury-forge:devils-advocate on any idea that passes step 3 before it enters SCOPE.md. Amend the file only if it survives; append it under DOES with a dated note on the user evidence that justified it.

5. Guard the build session in Claude Code.
```
Read SCOPE.md. This session executes only what is in DOES. If any task I give
you would add behavior outside DOES, stop and name it as scope creep before
writing code. Do not helpfully handle edge cases that DELIBERATELY DOES NOT
lists — those are decisions, not omissions.
```
Pin it by adding one line to the repo `CLAUDE.md`: "Scope: obey SCOPE.md, flag anything outside DOES."

## Output
- `SCOPE.md` (DOES / DELIBERATELY DOES NOT / FEATURE AMENDMENT CRITERIA), versioned in the repo.
- A one-line scope guard in `CLAUDE.md` so every Claude Code session inherits it.
- A parked-ideas log (append rejected ideas with the missing user evidence) so nothing is lost — just not built yet.

## Anti-pattern it defends against
Each addition is individually defensible — of course the product should handle that edge case, of course users will want that workflow — and none feels like scope creep in the moment because each takes so little effort. The product sprawls beyond its original boundaries and you lose direction and momentum. Writing the boundary down first is the only forcing function left once engineering time stops being the cost.

## Exit signal
The DOES set ships and real users are on it; new ideas now route through the amendment criteria automatically instead of straight into the build. Hand scope-vs-signal questions off to the traction and moat-stage skills.
