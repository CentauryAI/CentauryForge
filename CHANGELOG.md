# Changelog

All notable changes to Centaury Forge are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/). Versioning: [SemVer](https://semver.org/).

## [0.1.0] — 2026-07-07

Initial release. The complete decomposition of Anthropic's *The Founder's Playbook:
Building an AI-Native Startup* into a Claude Code plugin.

### Added
- **29 stage-aware skills** across Idea, MVP, Launch, Scale, plus 3 cross-cutting
  (`stage-navigator`, `devils-advocate`, `surface-router`).
- **6 operator agents**: `founder-coach`, `idea-validator`, `mvp-architect`,
  `launch-operator`, `scale-strategist`, `red-team`.
- **6 orchestrator commands**: `centaury`, `validate`, `ship-gate`, `pre-mortem`,
  `moat`, `stage-up`.
- **Stage harness**: `centaury` CLI + `.centaury/state.json` state file.
- **Hooks**: `SessionStart` stage-context injection; `UserPromptSubmit` non-blocking
  guardrail against premature building, scope creep/scaling, and confirmation bias.
- Marketplace + `plugin.json` manifest; `npx centaury-forge` installer wrapper.
- `docs/PLAYBOOK-MAP.md` full traceability; `docs/PRIOR-ART.md` research notes.
