---
name: competitor-map
description: Use in the Idea stage to map the competitive landscape by tier and steelman each rival — the antidote to competitor neglect.
allowed-tools: WebSearch WebFetch Write
---

## When to use

You have a solution hypothesis and are about to fall in love with it. Run this
before you write a scope doc or a pitch. Competitor neglect — focusing so hard
on your own vision that you systematically underweight what others are doing —
is a startup-specific failure mode. This forces the opposite.

## The play

Two exercises, both grounded in one move: make Claude argue the case *against*
you. First map every rival by tier, then steelman why each could win while you
do not. Then use publicly available customer feedback as free qualitative
research to check problem-solution fit.

## Do this

1. **Map the landscape by tier.** In Chat or Claude Code:

   ```
   Map the competitive landscape for [my idea] into four tiers:
   1. Direct competitors — same problem, same buyer
   2. Indirect competitors — different approach, same job-to-be-done
   3. Potential acquirers — incumbents who could buy or build this
   4. Adjacent players — one product move from entering our space
   For each named player give: their wedge, pricing, and who buys them.
   Output a markdown table. Do NOT dismiss anyone yet.
   ```

2. **Steelman each tier — the competitor-neglect antidote.** Same thread:

   ```
   For each tier above, make the MOST compelling argument for why that
   competitor succeeds while we do not: why their approach is actually
   better, why customers would choose them, why our differentiators are
   less defensible than we think. Argue the strongest version of each
   threat, not the version that is easiest to dismiss.
   ```

   Then pressure-test the map with /centaury-forge:devils-advocate — the
   structured devil's advocate is a core move at every stage.

3. **Mine competitor reviews for free qualitative research.** Direct Claude
   Cowork (or Claude Code) to synthesize publicly available feedback:

   ```
   Synthesize publicly available customer reviews for [competitors] across
   [G2, Reddit, App Store, Trustpilot, support forums]. Surface the top
   recurring complaints and unmet needs existing solutions have NOT
   resolved. Rank by frequency. Cite the source for each.
   ```

4. **Check problem-solution fit against the complaints.** Same thread:

   ```
   Compare our hypothesis to the unresolved-complaint list. Which of the
   top complaints does our idea directly address? Rate each: strong /
   partial / none. If we address one or more, that is evidence of
   problem-solution fit — say so. If we address none, say that plainly.
   ```

5. **Save the artifact.** Write the four-tier table, the per-tier steelman, the
   ranked unresolved-complaint list, and the fit verdict to
   `competitor-map.md`. Revisit it whenever the idea shifts.

## Output

`competitor-map.md` containing: (1) landscape table across all four tiers,
(2) the strongest win-argument for each tier, (3) ranked list of complaints
existing solutions have not resolved with sources, (4) a strong/partial/none
fit verdict per top complaint.

## Anti-pattern it defends against

Competitor neglect: naming two obvious direct rivals, dismissing the easy
version of each threat, and never checking whether real customers already
complain about the exact gap you claim to fill.

## Exit signal

You can state the single strongest case for why each tier beats you — and you
have either matched your hypothesis to one or more unresolved complaints
(problem-solution fit signal) or knowingly confirmed it matches none.
