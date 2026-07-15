---
name: surface-router
description: Use when unsure whether to reach for Chat, Claude Cowork, or Claude Code — maps a task to the right Claude surface.
---

## When to use

You have a task and don't know where to run it. Same Claude underneath all three
surfaces — what changes is the workspace around it. Route before you start so you
stop grinding quick questions through heavy setups, or babysitting Chat for work
that needs codebase or folder access.

## The play

| If the task is... | Surface | Workspace it gives you |
|---|---|---|
| a question, a rewrite, a quick brainstorm | **Chat** | fast, conversational, no setup |
| research, analysis, or a finished document built from your files and systems | **Claude Cowork** | folder access, connectors, skills, scheduled runs |
| writing, testing, or shipping software | **Claude Code** | codebase access, diffs, git, local/IDE/sandboxed cloud environments |

## Do this

1. Route the task. Paste to Chat:

```
Route this task to Chat, Claude Cowork, or Claude Code:
- Question, rewrite, or quick brainstorm -> Chat (fast, no setup)
- Research/analysis or a finished doc built from my files and systems -> Cowork (folder access, connectors, skills, scheduled runs)
- Writing, testing, or shipping software -> Claude Code (codebase, diffs, git, dev envs)
Task: <paste task>. Name one surface, one line why, and the first prompt I send there.
```

2. Chat — the constant small tasks of running a company:

```
[Chat] <paste the dense investor memo / long Slack thread>.
Give me the one-sentence takeaway, and flag any claim I should sanity-check before the board meeting.
```

3. Claude Cowork — knowledge work that takes time and produces something finished:

```
[Claude Cowork] Point at the folder <path> of customer call transcripts.
Produce a themed findings doc: top themes, frequency, verbatim quotes. Save as findings.md in that folder.
```

   Standing run — schedule it, don't redo it every week:

```
[Claude Cowork] Standing task, every Monday 8am: pull this week's KPIs via <connector>,
write a one-page weekly KPI brief, drop it in <shared folder>.
```

4. Claude Code — the agentic coding environment for your engineers, prototype to
   production without waiting on headcount:

```
[Claude Code] Plan Mode. <feature or fix>. Read the codebase, propose the diff, don't write yet.
On my approval: implement, run tests, open a PR.
```

5. Before you commit a multi-day Cowork run or a large Code build, pressure-test
   the plan with /centaury-forge:devils-advocate — a wrong surface choice is cheap
   to fix now, expensive after the setup.

## Output

Keep a `surface-map.md` at the repo root mapping recurring task types to the
surface you settled on (e.g. "weekly KPI brief -> Cowork scheduled run"). Route
new one-offs against it first; only re-decide when a task doesn't match a row.

## Anti-pattern it defends against

One-surface tunnel vision: forcing a 30-second question through a full Cowork
folder setup, hand-pasting files into Chat when Cowork has connectors, or waiting
on a new hire for software Claude Code can prototype to production today.

## Exit signal

The task is running on the surface that fits it, and `surface-map.md` lets you
route the next one without asking.
