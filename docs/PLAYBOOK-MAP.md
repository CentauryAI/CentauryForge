# Playbook → Centaury Forge: traceability map

Every exercise, framework, failure mode, and decision gate in Anthropic's
*[The Founder's Playbook: Building an AI-Native Startup](https://claude.com/blog/the-founders-playbook)*
(36 pages, May 2026) mapped to the Centaury Forge component that operationalizes it.
This is the "complete decomposition" — nothing in the playbook is left on the page.

Legend: 🛠️ skill · 🤖 agent · ⌘ command · 🪝 hook/harness

---

## Ch.1 — The startup lifecycle, rebooted (p.3–4)

| Playbook content | Component |
|---|---|
| Four stages: Idea → MVP → Launch → Scale; `validate → raise → hire → build` arc erased | 🛠️ `stage-navigator`, 🤖 `founder-coach`, ⌘ `centaury`, 🪝 `centaury` CLI + `SessionStart` hook |
| "Map the shortest path between idea and exit" | ⌘ `stage-up` (gate-checked stage advance) |

## Ch.2 — What it means to be a founder is changing (p.5–7)

| Playbook content | Component |
|---|---|
| Conversational intelligence & research; strategic thinking partner (devil's advocate, pre-mortems, scenario planning) | 🛠️ `devils-advocate`, 🤖 `red-team` |
| Agentic coding (Claude Code as always-available engineer) | 🛠️ `signal-prototype`, `architecture-first`, `session-harness` |
| Workflow automation (Claude Cowork as on-demand ops team) | 🛠️ `outreach-engine`, `founder-bottleneck`, `pm-operating-system`, `operational-handoff` |
| Timing & orchestration; founder as orchestrator | 🤖 `founder-coach` |

## Ch.3 — Idea Stage (p.8–14)

| Playbook content | Component |
|---|---|
| Idea-stage goal + the ordered questions | 🤖 `idea-validator`, ⌘ `validate` |
| Exit criteria: 3 questions (real/specific? actual problem? enough signal?) | 🛠️ `stage-navigator`, ⌘ `stage-up` |
| Failure modes: mistaking building for validating; premature scaling; loss of objectivity | 🪝 `UserPromptSubmit` guardrail, 🤖 `red-team` |
| Choosing the right Claude surface (Chat/Cowork/Code table, p.11) | 🛠️ `surface-router` |
| Sharpen problem into a testable hypothesis ("Contract review takes too long" → specific) | 🛠️ `problem-hypothesis` |
| Structured devil's advocate; disconfirming evidence (p.10, p.12) | 🛠️ `devils-advocate` |
| Competitor neglect antidote; map by tier; steelman each; synthesize reviews (p.12) | 🛠️ `competitor-map` |
| TAM/SAM/SOM + pressure-test + buyer landscape (p.12) | 🛠️ `market-sizing` |
| Three external trends, tailwind/headwind (p.12) | 🛠️ `trend-scan` |
| Customer discovery: who/what/how, past-not-future questions, 5-interview synthesis (p.12–13) | 🛠️ `customer-discovery` |
| Outreach & scheduling automation with Cowork + Gmail/Calendar MCP (p.13) | 🛠️ `outreach-engine` |
| Final solution concept; 3 load-bearing assumptions (p.14) | 🛠️ `solution-concept` |
| Lightweight prototype: single core interaction, 5 people (p.14) | 🛠️ `signal-prototype` |

## Ch.4 — MVP Stage (p.15–20)

| Playbook content | Component |
|---|---|
| MVP goal (validated problem → smallest product; fast without tech debt; persistent context) | 🤖 `mvp-architect` |
| Exit criteria: genuine PMF (retention/revenue/referral) | 🛠️ `pmf-signals`, ⌘ `ship-gate`, `stage-up` |
| Failure modes: agentic tech debt, false PMF, zero-friction scope creep, insecure by inexperience | 🪝 `UserPromptSubmit` guardrail, 🤖 `red-team` |
| Define architecture before building → save as CLAUDE.md (p.17–18) | 🛠️ `architecture-first` |
| Session template + end-of-session log; anti-drift (p.18) | 🛠️ `session-harness` |
| Scope doc: does / deliberately doesn't / amendment criteria (p.17–18) | 🛠️ `scope-guardian` |
| Security review before any user (auth, data exposure, injection, deps; Claude Code Security) (p.18) | 🛠️ `security-review` |
| Measurement framework before launch; Day 7/30; false-positive definition (p.19) | 🛠️ `measurement-framework` |
| Sean Ellis >40%; effort test (push vs pull) (p.19) | 🛠️ `pmf-signals` |
| Pivot diagnostic: 3 cycles → 3 questions; segment/positioning/product (p.19–20) | 🛠️ `pivot-diagnostic` |
| Discovery & feedback logistics with Cowork (p.19) | 🛠️ `founder-bottleneck` (shared logistics), `customer-discovery` |

## Ch.5 — Launch Stage (p.21–24)

| Playbook content | Component |
|---|---|
| Launch goal (traction → repeatable growth engine; systems that free attention) | 🤖 `launch-operator` |
| Exit criteria: repeatable channel-driven growth / production-ready / no founder bottleneck | 🛠️ `unit-economics`, `stage-navigator`, ⌘ `stage-up` |
| Failure modes: tech debt due, founder-bottleneck, security/compliance deferrable, premature expansion | 🪝 guardrail, 🤖 `red-team` |
| Full architectural audit → prioritized, sequenced remediation (p.22–24) | 🛠️ `tech-debt-audit` |
| Operational audit → automate / human-not-you / founder-judgment (p.23–24) | 🛠️ `founder-bottleneck` |
| SOC2/GDPR/HIPAA code-level review + controls; continuous workstream (p.23–24) | 🛠️ `compliance-workstream` |
| PM operating system: sprint cadence, spec template, bug triage tree, metrics brief (p.24) | 🛠️ `pm-operating-system` |
| Unit economics: CAC/LTV/payback, channel-driven vs founder-driven (p.22) | 🛠️ `unit-economics` |

## Ch.6 — Scale Stage (p.25–30)

| Playbook content | Component |
|---|---|
| Scale goal (systematic growth; moat through accumulated depth; founder → executive) | 🤖 `scale-strategist` |
| Exit criteria: threshold event (profitability / IPO / acquisition); "would users stay if copied?" | 🛠️ `stage-navigator`, ⌘ `stage-up`, `moat` |
| Delegate the operational layer; bottleneck map (p.26–28) | 🛠️ `operational-handoff` |
| Enterprise-grade infra: docs/SLAs/support; 3-prospect gap analysis; observability (p.27–28) | 🛠️ `enterprise-readiness` |
| Build a real GTM function: segmentation, messaging, sales playbooks, analyst relations, investor narrative (p.27–29) | 🛠️ `gtm-engine` |
| Domain expertise → AI context, Skills, edge-case test suite = moat map (p.29) | 🛠️ `domain-moat` |
| Compound user data → flywheel; moat narrative one-pager (p.29) | 🛠️ `data-flywheel` |
| Workflow lock-in: integration depth map, APIs/webhooks/SDKs, top-10 audit (p.30) | 🛠️ `workflow-lockin` |
| Consolidated moat analysis | ⌘ `moat`, 🤖 `scale-strategist` |

## Ch.7 — Same job, new rules (p.31–32)

| Playbook content | Component |
|---|---|
| "Bottlenecks are no longer what you can build, but what you choose to build" | The whole plugin's posture — enforced by 🪝 guardrail + 🤖 `red-team` |

## Resources (p.33–35)

The playbook's founder stories (Carta Healthcare, Anything, Cogent, Airtree, Duvo, Zingage, Kindora, Wordsmith, GC AI, HumanLayer/Ambral/Vulcan) and links inform `domain-moat`, `data-flywheel`, and `workflow-lockin` examples. See [PRIOR-ART.md](PRIOR-ART.md).
