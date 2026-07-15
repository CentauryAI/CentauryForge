---
name: architecture-first
description: Use at the start of the MVP stage to define architecture before writing code and capture it as a CLAUDE.md the whole build reads from.
---

## When to use

The MVP stage has begun and you are tempted to open Claude Code and start
generating features. Stop. Run this first. Do it once per new
codebase/service, and re-run when scale assumptions or core dependencies
change.

## The play

Before Claude Code writes a line of production code, use **Chat** to define
and document the architectural decisions that govern everything built this
stage — the patterns to follow, the dependencies to avoid, the tradeoffs you
are consciously accepting and why. Save that output as **CLAUDE.md**: the
architectural context document, the first artifact of your build, the
project-level instructions the Agent SDK reads automatically in a directory.
It is persistent memory. Without it every Claude Code session starts from
scratch and infers its own structural assumptions — the codebase comes out
functional but structurally incoherent, and incoherent codebases collapse and
get rebuilt from scratch.

## Do this

1. In **Chat**, describe the build. Paste:

```
I'm defining architecture for my MVP before writing code. Interview me
until you have enough to write principles — do NOT answer yet.
The build: <one line>. Core problem it solves: <...>. Users it serves:
<...>. Scale I realistically expect in the next six months: <numbers>.
Constraints: <team size, budget, latency, compliance, existing stack>.
```

2. Turn answers into governing decisions. Paste:

```
Now define, for THIS MVP at THIS scale:
1. Architectural principles that should govern the build (5-8, each testable)
2. Dependencies to AVOID given my constraints, and why
3. Tradeoffs I'm consciously accepting at this stage, named explicitly
4. The directory/module boundaries Claude Code must not cross
Be specific. No generic best-practice list — tie every item to my scale
numbers and constraints above.
```

3. Stress-test it before it becomes law. Run /centaury-forge:devils-advocate
   on the draft:

```
Attack this architecture. Where does it break at 10x my six-month scale?
Which "conscious tradeoff" is actually a landmine? Which avoided dependency
am I avoiding out of habit, not reason?
```

4. Write the survivor to disk. Paste:

```
Format the final decisions as a CLAUDE.md: a Principles section, a
Dependencies (use / avoid) section, an Accepted Tradeoffs section, and a
Boundaries section Claude Code must respect. Terse, imperative, scannable.
```

   Save it as `CLAUDE.md` at repo root. Split into per-directory CLAUDE.md
   files where a subsystem needs its own rules.

5. Only now open **Claude Code**. First session, confirm it reads the
   guardrails:

```
Read CLAUDE.md. Restate the architectural principles and boundaries you
will operate inside for this build in your own words before we start.
```

## Output

`CLAUDE.md` (one or more) committed at repo root — the guardrails every
subsequent Claude Code and Claude Cowork session depends on. Update it when a
decision changes; never let the code drift from it silently.

## Anti-pattern it defends against

Skipping specs and context files, then hitting the wall where every new
session needs the codebase re-explained and AI-generated changes drift from
the original vision. Persistent context from day one keeps AI a force
multiplier instead of a source of entropy. Legibility is foundational.

## Exit signal

CLAUDE.md exists at repo root, survived a devil's-advocate pass, and a fresh
Claude Code session correctly restates your boundaries without being re-taught.
Now build.
