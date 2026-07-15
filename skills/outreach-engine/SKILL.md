---
name: outreach-engine
description: Use in the Idea stage to run discovery logistics in Claude Cowork — build a verified prospect list, send personalized outreach, schedule via Gmail/Calendar MCP, and keep a live tracking sheet.
---

## When to use

You have a validated interview target profile (job titles, company types, seniority levels) and need to talk to real prospects, but the operational lift — sourcing, emailing, scheduling, follow-up — is eating the time you should spend preparing for the conversations. This runs on **Claude Cowork**, not Chat or Claude Code: Cowork does the coordination, you do the interviews.

## The play

Hand Cowork the target profile and let it own the pipeline end to end: research prospects with verified contact info, draft personalized outreach at scale, connect Gmail + Google Calendar over MCP to book interviews, chase non-responders on a cadence, and update a tracking sheet after every step so you always know where each prospect stands.

## Do this

1. Save your validated target profile to `discovery/target-profile.md` (from your discovery work), then point Cowork at it and have it build the list.

```
Claude Cowork: read discovery/target-profile.md. Research and compile a
structured prospect list of 30 people matching those job titles, company
types, and seniority levels, with verified contact information (name, role,
company, email, LinkedIn, why they fit). Save to discovery/prospects.csv.
Flag any contact whose email you could not verify.
```

2. Draft the personalized outreach sequence — tailored per person, not a mail-merge blast.

```
For each prospect in discovery/prospects.csv, draft a personalized cold
outreach email tailored to their specific role and company context: one
concrete reason I'm reaching out to *them*, a 20-minute interview ask, two
time options. Then draft a day-seven follow-up for anyone who hasn't replied.
Save drafts to discovery/outreach/ as one file per prospect. Do NOT send yet.
```

3. Stand up the tracking sheet with the exact pipeline columns.

```
Create discovery/tracking-sheet (Google Sheet or CSV) with columns:
name, company, role, outreach status, follow-up cadence, interview completion,
notes. Seed one row per prospect from prospects.csv, status = "not sent".
```

4. Before it sends anything, run the outreach through the structured devil's advocate so you don't burn your best prospects on a weak opener.

```
/centaury-forge:devils-advocate — attack these outreach drafts. Where does
the ask sound like every other founder's? Which "why you" reasons are generic
enough to be copy-pasted to anyone? Which prospects am I wasting by contacting
cold when a warm intro exists? Rank the 30 by likelihood of a reply.
```

5. Turn it live. Cowork sends, watches the inbox, schedules, and keeps the sheet current.

```
Send the approved drafts. Connect Gmail and Google Calendar via MCP: manage
each thread, handle scheduling requests, and get confirmed interviews on my
calendar (30 min, buffer between them). Fire the day-seven follow-up for
non-responders. After every step, update discovery/tracking-sheet so status,
follow-up cadence, and interview completion always reflect reality.
```

6. Check the funnel each morning while you prep questions.

!`test -f discovery/tracking-sheet.csv && echo "--- pipeline ---" && cat discovery/tracking-sheet.csv || echo "tracking sheet not created yet"`

## Output

- `discovery/prospects.csv` — verified prospect list
- `discovery/outreach/` — one personalized draft (+ day-seven follow-up) per prospect
- `discovery/tracking-sheet` — live pipeline: outreach status, follow-up cadence, interview completion

## Anti-pattern it defends against

Founder-as-scheduler: hand-writing 30 emails, losing threads in the inbox, forgetting the day-seven nudge, never knowing who's where — and arriving at interviews unprepared because logistics ate the week. Let Cowork run coordination; you run the conversations.

## Exit signal

Enough interviews confirmed on the calendar to test the hypothesis, sheet current, and your prep time is going to questions — not chasing replies. Take what you hear into `/centaury-forge:devils-advocate` and the next Idea-stage play.
