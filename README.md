<div align="center">

# 🜲 Centaury Forge

**The AI-native founder's operating system for Claude Code.**

Anthropic's *[The Founder's Playbook: Building an AI-Native Startup](https://claude.com/blog/the-founders-playbook)* — decomposed into **29 stage-aware skills**, **6 operator agents**, **6 orchestrator commands**, and a **disciplinary hook harness** that carries a startup from *Idea* to *Scale*.

</div>

---

## Why this exists

The playbook's core claim: AI erased the three bottlenecks that used to gate every stage of a startup — **capital, headcount, technical skill**. What's left is *judgment* — knowing *what* to build, *when*, and *when to stop*. But the same tools that make building effortless make it dangerously easy to skip validation, mistake a prototype for proof, scale prematurely, and drown in confirmation bias delivered by a research engine.

Centaury Forge turns the playbook's discipline into a plugin: skills you can invoke, agents that run each stage, and hooks that nudge you off the failure modes *before* you commit tokens to the wrong thing. It doesn't just help you build faster — it makes you validate harder.

> The bottlenecks are no longer what you can build, but what you *choose* to build.

---

## The four stages

| Stage | Goal | You leave when… |
|-------|------|-----------------|
| 💡 **Idea** | Research-oriented validation → problem-solution fit | (1) the problem is real & specific, (2) your solution addresses the *actual* problem validation revealed, (3) there's enough signal to justify building |
| 🌱 **MVP** | Smallest working product, *without* accruing technical debt | genuine PMF evidence: a specific group **returns** (retention), **pays** (revenue), or **refers** (referral) |
| 🪜 **Launch** | Repeatable, channel-driven growth + founder-independent ops | growth is repeatable (defensible CAC/LTV/payback), the product handles production, ops run without you |
| ⭕ **Scale** | Systematic growth + a defensible moat through accumulated depth | a threshold event — profitability, IPO-readiness, or acquisition. *"If a well-funded incumbent copied you today, would your users stay?"* |

Your role shifts with the stage: **research partner → construction-crew director → systems architect → public-facing executive.**

---

## Install

**Recommended — marketplace:**

```bash
claude plugin marketplace add Solar2004/centaury-forge
claude plugin install centaury-forge@centaury
```

**One-liner (npx wrapper around the two commands above):**

```bash
npx centaury-forge install
```

**Local dev, no install (run from a checkout):**

```bash
claude --plugin-dir /path/to/centaury-forge
# or: npx centaury-forge local   → prints this command
```

**As a personal skills-dir plugin:**

```bash
cp -r centaury-forge ~/.claude/skills/centaury-forge   # loads as centaury-forge@skills-dir
```

Then set your stage and go:

```bash
centaury stage idea          # or mvp | launch | scale
```
```text
/centaury-forge:centaury     # full status read + next actions
```

---

## The stage harness

A tiny per-project state file, `.centaury/state.json`, records which stage you're in. Two things read it:

- **`centaury` CLI** (`bin/`, on your PATH while the plugin is enabled) — `centaury stage <idea|mvp|launch|scale>`, `centaury status`.
- **Hooks** (`hooks/hooks.json`):
  - **`SessionStart`** injects your current stage, its goal, exit criteria, and the *one* discipline that matters most there.
  - **`UserPromptSubmit`** is a *non-blocking* guardrail: if you reach for building before validating (Idea), for scope creep or premature scaling (MVP), or ask AI to confirm what you already believe (Idea/MVP), it drops a one-line, playbook-grounded nudge. It never blocks — it coaches.

Advance stages with `/centaury-forge:stage-up`, which checks the exit gate *adversarially* and refuses to advance on optimism.

---

## Catalog

Everything is namespaced `/centaury-forge:<name>`.

### Cross-cutting skills
| Skill | Use |
|-------|-----|
| `stage-navigator` | Where am I, what's the goal/gate, which skills run next |
| `devils-advocate` | Structured adversary — refute, pre-mortem, disconfirm. A core move at every stage |
| `surface-router` | Pick the right Claude surface: Chat vs Claude Cowork vs Claude Code |

### 💡 Idea
`problem-hypothesis` · `competitor-map` · `market-sizing` · `trend-scan` · `customer-discovery` · `outreach-engine` · `solution-concept` · `signal-prototype`

### 🌱 MVP
`architecture-first` · `session-harness` · `scope-guardian` · `security-review` · `measurement-framework` · `pmf-signals` · `pivot-diagnostic`

### 🪜 Launch
`tech-debt-audit` · `founder-bottleneck` · `compliance-workstream` · `pm-operating-system` · `unit-economics`

### ⭕ Scale
`operational-handoff` · `enterprise-readiness` · `gtm-engine` · `domain-moat` · `data-flywheel` · `workflow-lockin`

### Agents (`@centaury-forge:<name>`)
| Agent | Role |
|-------|------|
| `founder-coach` | Orchestrator — reads your stage, routes to the right operator + skills, holds you to the gate |
| `idea-validator` | Runs the Idea-stage validation gauntlet; won't greenlight a build without real evidence |
| `mvp-architect` | Architecture-first, scope discipline, security review, PMF measurement |
| `launch-operator` | Tech-debt audit, founder-bottleneck removal, compliance, PM operating system, unit economics |
| `scale-strategist` | Operational handoff, enterprise readiness, GTM, and the three moat plays |
| `red-team` | The skeptic — refutes theses, runs pre-mortems, detects false PMF. Blunt, never flattering |

### Commands
| Command | Does |
|---------|------|
| `/centaury-forge:centaury` | Status read + highest-leverage next action |
| `/centaury-forge:validate` | Full Idea-stage validation gauntlet → go/no-go on building |
| `/centaury-forge:ship-gate` | MVP→Launch gate: blocks until security + measurement + PMF check out |
| `/centaury-forge:pre-mortem` | Red-team a plan/thesis/metrics before committing |
| `/centaury-forge:moat` | Scale moat analysis + one-page moat narrative |
| `/centaury-forge:stage-up` | Check the exit gate and advance the stage if genuinely met |

Full traceability from each playbook page to each component: **[docs/PLAYBOOK-MAP.md](docs/PLAYBOOK-MAP.md)**.

---

## A typical run

```text
centaury stage idea
/centaury-forge:validate            # sharpen hypothesis → competitors → market → discovery → concept
                                    # (idea-validator stays adversarial the whole way)
/centaury-forge:stage-up            # gate: 3 questions answered with real evidence? → mvp

/centaury-forge:architecture-first  # → CLAUDE.md before any code
/centaury-forge:scope-guardian      # → scope doc before any feature
… build …
/centaury-forge:ship-gate           # security + measurement + PMF must pass → launch

/centaury-forge:moat                # domain depth + data flywheel + workflow lock-in
```

---

## Design notes

Centaury Forge deliberately exploits Claude Code features most skill packs ignore: **stage-scoped hooks** that inject context and coach on failure modes; **agents that preload their stage's skills** (`skills:` frontmatter) so an operator arrives already equipped; **`disable-model-invocation`** on state-mutating gates (`ship-gate`, `stage-up`) so Claude never advances your stage on its own; **dynamic context injection** (`centaury status`) so commands read live state; and a **`bin/` CLI on PATH** for the state harness. See [docs/PLAYBOOK-MAP.md](docs/PLAYBOOK-MAP.md) and [docs/PRIOR-ART.md](docs/PRIOR-ART.md).

## Credits

Built on Anthropic's *[The Founder's Playbook: Building an AI-Native Startup](https://claude.com/blog/the-founders-playbook)* (May 2026). Centaury Forge is an independent, unofficial operationalization of that guide. All stage models, exercises, and named tests originate there.

## License

MIT — see [LICENSE](LICENSE).
