---
name: security-review
description: Use before any real user touches the MVP to run a first-pass security review of AI-generated code — auth, data exposure, injection, and dependencies.
allowed-tools: Read Grep Glob Bash
---

## When to use

- Before deploying the MVP to any real user. A security review before any user touches your app is the minimum responsible threshold for releasing an MVP.
- After any AI-generated change touches auth, API responses, user input, secrets, or dependencies.

Changed since main:
!`git diff --stat main...HEAD 2>/dev/null | tail -20`

## The play

Agentic coding tools generate code that *works*, not code that is inherently secure. Functional code has a feedback loop — the feature works or it doesn't. Security vulnerabilities are invisible until exploited, so nothing alerts a first-time founder that something is wrong. Your responsibility: know what is in your codebase, understand your exposure vectors, and don't ship obvious vulnerabilities to users trusting you with their data. Claude runs a useful *first-pass*. It is NOT a substitute for security tooling, or at higher stakes a human reviewer — founders who treat it as one are the ones in the breach stories.

## Do this

1. Inventory the attack surface. In **Claude Code**:

```
Inventory this app for a pre-launch security review. List every route/endpoint,
the data each returns, where user input enters (params, body, headers, uploads),
and every place secrets or env vars are read. Output as a table. Do not change code.
```

2. Run the four-axis brief over core application code. In **Claude Code**, one prompt, the exact four axes:

```
Review this codebase for security before I ship to real users. Four axes, in order:
  1. Authentication & session handling
  2. Data exposure in API responses
  3. Input validation & injection risks
  4. Dependencies with known vulnerabilities
For each finding give: file:line, severity (critical/high/med/low), the exploit
scenario, and the concrete fix. Rank by severity. Report only — do NOT patch yet.
```

3. Escalate with Claude Code Security if available. It scans the codebase and suggests targeted patches for human review, surfacing issues traditional methods miss (limited beta at the playbook's publication — check current availability). If it's not enabled, step 2 stands as your first pass.

4. Triage every finding — assess whether each requires a fix. In **Chat** or **Claude Code**:

```
For each finding in SECURITY-REVIEW.md decide: FIX NOW / ACCEPT (with reason) /
DEFER (with the condition that reopens it). Tag every finding touching
authentication, secrets, or data handling as HUMAN-REVIEW-REQUIRED — I do not
accept those on your word alone.
```

5. Route the trust-boundary findings to a human. Anything touching authentication, secrets, or data handling gets human eyes — Claude is not the reviewer of record. In **Claude Cowork**:

```
Package the HUMAN-REVIEW-REQUIRED findings into a one-page brief a security-literate
human can review in 15 minutes: what, where, the exploit, and the proposed patch.
```

6. Adversarial pass on the ship decision. Run `/centaury-forge:devils-advocate` against your "secure enough to launch" call — force it to name the vector you rationalized away.

## Output

Save findings to `SECURITY-REVIEW.md`: each finding with file:line, severity, exploit scenario, decision (fix / accept / defer), and whether it went to human review. Commit it — it's your record of what you knew before you shipped.

## Anti-pattern it defends against

Treating Claude's first-pass as a substitute for security tooling or a human reviewer, and shipping AI-generated code you never inventoried. There's no feedback loop that will warn you — the first signal is a breach.

## Exit signal

No open critical or high findings; every authentication/secrets/data-handling finding has had human review; `SECURITY-REVIEW.md` committed and current with the deploy.
