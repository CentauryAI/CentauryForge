---
name: compliance-workstream
description: Use in the Launch stage to turn security and compliance into a continuous product workstream — code-level review plus the controls enterprise buyers require before they sign.
---

## When to use

Production scale is arriving: real users, real customer data, maybe payments
or a regulated buyer. At MVP with a handful of beta users and no sensitive
data, security was theoretical. It is now real exposure. Run this BEFORE the
next wave of users, not after — and re-run it every development cycle, not
once.

## The play

Make security and compliance a **product workstream**, not a one-time
project. Use **Claude Code** to surface code-level issues that come up in
SOC 2, GDPR, or HIPAA audits and whatever standards your target market
requires — this surfaces both vulnerabilities and compliance gaps. Feed the
findings to **Chat** to prioritize remediation and design the controls, audit
logging, and access management enterprise buyers ask for before they sign.
Treat everything that surfaces as required remediation, not a suggestion.
AI scans are an aid, not a substitute for qualified compliance review.

## Do this

1. Name the frameworks your target market actually requires. In **Chat**:

```
My Launch-stage product handles <data types>, sells into <market /
industry>, processes payments: <y/n>. Which of SOC 2, GDPR, HIPAA apply,
and what other standards does this market require? List only what applies
to me and why — no generic checklist.
```

2. Run the code-level security review in **Claude Code**, oriented to those
   frameworks:

```
Do a code-level security review of this codebase oriented to <SOC 2 / GDPR
/ HIPAA / other from step 1>. Surface both vulnerabilities and compliance
gaps: authn/authz, secrets handling, data-at-rest/in-transit, PII flows,
audit-log coverage, access management, dependency CVEs. Output a table:
finding, file:line, framework it maps to, severity.
```

   Save raw output to `security-scan-<date>.md`.

3. Feed that output back to **Chat** and demand the two deliverables from the
   playbook exercise:

```
Here is the scan output: <paste>. Produce two things:
1. A prioritized security remediation SEQUENCE (what to fix first and why —
   exposure, blast radius, effort).
2. A list of DOCUMENTATION and CONTROLS I must produce to satisfy a
   compliance review from a prospective enterprise buyer — audit logging,
   access management, data-handling policy, whatever the frameworks demand.
```

   Save as `remediation-plan.md` and `controls-checklist.md`.

4. Stress-test before you commit engineering weeks. Run
   /centaury-forge:devils-advocate on the plan:

```
Attack this remediation sequence and controls list. Which "high priority"
finding is actually noise? Which real exposure did the AI scan miss because
it only reads code, not architecture or process? Which control would a real
SOC 2 / HIPAA auditor reject as insufficient?
```

5. Wire it into the cycle. Compliance documentation needs continual
   maintenance — use **Claude Cowork** to keep `controls-checklist.md`
   current as code changes, and re-run step 2 each release before new users
   arrive.

6. Approaching an enterprise contract or international market? The same
   Claude Code scan preps you for an independent security assessment:

```
Given remediation-plan.md and controls-checklist.md, what will an
independent security assessor test that we have NOT yet covered? Draft the
evidence package I should have ready.
```

## Output

`security-scan-<date>.md`, `remediation-plan.md`, `controls-checklist.md` —
committed and kept current. The remediation sequence drives sprint work; the
controls checklist is what you hand a buyer's security team.

## Anti-pattern it defends against

Deferring security and compliance until after production scale, then treating
findings as optional suggestions. The hypothetical becomes real exposure the
moment real users depend on you, and enterprise deals stall on controls you
never built. Running it as a one-time project instead of a maintained
workstream lets the docs rot the day after they pass.

## Exit signal

Every high-severity finding is remediated or has a dated owner, the controls
checklist survived a devil's-advocate pass, and you can hand a prospective
enterprise buyer's security team a current evidence package without a scramble.
Keep the workstream running each cycle.
