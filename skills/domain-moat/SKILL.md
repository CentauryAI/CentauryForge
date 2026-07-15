---
name: domain-moat
description: Use in the Scale stage to externalize a founder's domain expertise into reusable Claude context, Skills, and an edge-case test suite that maps the moat.
---

## When to use
You have a real vertical you know first-hand and a product people use. Now make your knowledge unreplicable: move what lives in your head into context the product can reach, so its depth and breadth compound month over month in ways a generalist AI cannot match.

## The play
Three surfaces, one substrate:
- **Chat** — capture, organize, and refine founder knowledge into structured, searchable context via extended conversations, projects, and memory.
- **Claude Cowork** — codify recurring workflows into Skills that run the same way every time ("how I audit a commercial lease," "how I triage a patient intake form").
- **Claude Code** — translate field frustrations into validation logic, prompt refinements, an MCP integration with a niche industry system, and an edge-case test suite that maps your moat.

## Do this

1. **Brain-dump the substrate (Chat).** Open a project and empty your head into it — jargon, regulatory gotchas, edge cases, frustrations, and the reasons the obvious answers do not work.
   ```
   Interview me like a domain expert onboarding a new hire in <vertical>. Pull out
   industry jargon, regulatory gotchas, edge cases, and the frustrations where the
   obvious answer fails and why. Ask one sharp question at a time. Organize my
   answers into a structured, searchable substrate and save it to domain/substrate.md.
   ```

2. **Find the edge case a generalist gets wrong.** Name the one thing a generic competitor would definitely botch in your vertical — your 340B moment.
   ```
   In <vertical>, what is one edge case a generalist tool would definitely get wrong
   — the equivalent of a generic medical billing tool breaking on 340B drug program
   claims? List 5 candidates from domain/substrate.md, then help me pick the one I
   have actually seen in the field.
   ```

3. **Stress-test the moat claim.** Run the devil's advocate before you build one line.
   ```
   /centaury-forge:devils-advocate Argue the edge case I picked is NOT a moat: a
   generalist already handles it, it is too rare to matter, or it is trivial to copy.
   Then tell me what would make it genuinely defensible.
   ```

4. **Build the moat test — not a unit test (Claude Code).** From a scenario you actually saw, encode the correct behavior a generalist would miss.
   ```
   Build a dedicated test case for this edge case from a real scenario I saw:
   <scenario>. This is a domain scenario test, NOT a unit test — it encodes correct
   behavior a generalist would get wrong. Put it in domain/moat-tests/ and make the
   product's logic pass it. Every time a similar case surfaces I will add another.
   ```

5. **Codify the recurring workflow as a Skill (Claude Cowork).** Turn a routine you repeat into a reusable routine Claude runs identically every time.
   ```
   Codify how I <audit a commercial lease / triage a patient intake form> into a
   Skill that runs the same way every time. Draft the SKILL.md from domain/substrate.md
   — the checks I always run, the traps I always look for. Save it under skills/.
   ```

6. **Wire the niche integration.** Connect the system your competitors have never heard of.
   ```
   Draft an MCP integration for <niche industry system>. Map the fields my substrate
   cares about and add validation logic for the frustrations in domain/substrate.md.
   ```

## Output
- `domain/substrate.md` — the proprietary knowledge substrate; grows over months into something no generalist AI can match.
- `domain/moat-tests/` — edge-case scenario tests. The file count is a literal map of your moat.
- `skills/*` — codified recurring workflows.
- `moat-map.md` — narrative tying each test to the competitor gap it exploits.

Current moat map size (scenario tests encoded):
!`ls domain/moat-tests/ 2>/dev/null | wc -l`

## Anti-pattern it defends against
Leaving expertise in your head or in Slack where the product cannot reach it — shipping a generic tool any generalist AI matches in a weekend. And writing unit tests instead of scenario tests, so the moat never gets mapped.

## Exit signal
Your test suite reads as a map of your moat: every recurring field edge case has a scenario test, competitors demonstrably break where you pass, and a new hire — human or AI — onboards straight from domain/substrate.md.
