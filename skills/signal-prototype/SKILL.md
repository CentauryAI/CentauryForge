---
name: signal-prototype
description: Use at the end of the Idea stage to build the single-core-interaction prototype in Claude Code and test it on five real people from the validated target profile.
allowed-tools: Read Write Edit Bash
---

## When to use

You have a validated hypothesis and a stress-tested solution concept, and you
are finally ready to build. This is where Claude Code enters the Idea stage.
You are NOT building a real-world product — you are constructing a functional
sample of your idea to use in customer and investor conversations. The
prototype is a pressure-testing prop; the five conversations are the real
evidence.

## The play

Before, you proved the problem is real. Now you ask potential users to engage
with the proposed solution. Define the single core interaction your solution
depends on, direct Claude Code to build ONLY that, then put it in front of
five people from your validated target profile and ask them to try it. Those
five conversations decide: keep building, or go back to the drawing board.

## Do this

1. Name the one core interaction. In Chat, force it down to a single step:

```
My validated hypothesis: <paste>. My solution concept: <paste>.
Name the SINGLE core interaction the whole solution depends on — the one
moment a user touches this and either gets it or doesn't. One sentence.
Then list what the prototype must NOT include to stay at minimum surface
area. Write it to core-interaction.md.
```

2. Stress-test the scope before you build. Run
   /centaury-forge:devils-advocate against core-interaction.md — if the core
   interaction is wrong, everything you build is wasted motion.

3. Direct Claude Code to build ONLY that interaction:

```
Read core-interaction.md. Build the minimum surface area needed for a real
human to perform ONLY that single core interaction and get a genuine
reaction. No auth, no settings, no second feature, no polish beyond what the
interaction needs. Fake/hardcode everything off the critical path. It must
run locally and be handable to a stranger. Stop when the one interaction
works end to end.
```

4. Set up the five-person test. In Claude Cowork, make the tracking sheet:

```
Create prototype-test.md as a table: 5 rows for 5 testers from my validated
target profile. Columns: name, profile-fit, what they tried to do, where
they hesitated, exact words on first reaction, did the core interaction land
(y/n), follow-up quote. Add a decision block at the bottom: keep building /
back to drawing board, with the evidence that tips it.
```

5. Run the five sessions. Hand each person the prototype, say as little as
   possible, and ask them to try it. Watch where they hesitate; capture their
   exact words, not your interpretation. Log each into prototype-test.md
   immediately after.

6. Synthesize and decide. In Claude Cowork:

```
Read prototype-test.md across all 5 testers. What did the interaction reveal
that a dozen problem-solution interviews could not? Did the core interaction
land? Fill the decision block: keep building or back to the drawing board,
and name the single strongest piece of evidence for that call.
```

## Output

- `core-interaction.md` — the single interaction + explicit out-of-scope list
- a running local prototype of that one interaction
- `prototype-test.md` — five reactions + the keep/redraw decision

## Anti-pattern it defends against

Treating a working prototype as proof you are solving a real problem. It is
not. A slick build is easy to mistake for evidence — the evidence is what five
real people say when they touch it. Do not build a second feature until the
first interaction lands. Do not skip the five conversations because the demo
"obviously" works.

## Exit signal

Five people from the validated profile have tried the core interaction and you
have logged their reactions, and the decision block reads either "keep
building" (interaction landed) or "back to the drawing board" (it did not).
Either outcome is a clean exit from the Idea stage.
