---
name: trend-scan
description: Use in the Idea stage to name the regulatory, technological, and demographic trends that tailwind or headwind your specific hypothesis over the next two years.
allowed-tools: Read Write WebSearch WebFetch
---

!`centaury status`

## When to use

Idea stage, once you have a problem-hypothesis (from /centaury-forge:problem-hypothesis) and before you commit tokens to building. This reads the *timing*: are you entering at the right moment, or fighting the tide? Pairs with /centaury-forge:market-sizing (how big) and /centaury-forge:competitor-map (who else).

## The play

Use Claude to listen for early indicators that tell you whether you are entering at the right moment. Track where the conversation is already happening and the exact language users reach for, mine analogous markets for what worked and what did not, then run the core exercise: name three external trends — regulatory, technological, demographic — that could significantly affect your market in the next two years, and score each as a tailwind or a headwind for *your specific hypothesis*.

## Do this

1. **Find the live conversation and its exact language.** Run in Chat with web search on, or in Claude Code.

```
My problem hypothesis: <paste from problem-hypothesis.md>.
Find where people ALREADY talk about this problem. Name the specific
subreddits and LinkedIn groups where the conversation is happening now.
Quote the exact language they reach for when describing the issue — verbatim
phrases, not my paraphrase. Flag any phrase that recurs across sources.
```

2. **Mine analogous markets.**

```
Identify 3 analogous markets where a similar problem was already solved.
For each: name the analog explicitly, then what worked, what did NOT, and
the one lesson that transfers to my hypothesis. No generic "companies did X".
```

3. **Run the core exercise — three trends, tailwind vs headwind.**

```
Identify three external trends — one regulatory, one technological, one
demographic — that could significantly affect my market in the next two
years. For EACH: state it in one line, then judge whether it is a TAILWIND
or a HEADWIND for THIS specific hypothesis (not the market in general), and
say why. Rate your confidence low/med/high and cite the signal behind it.
End with a one-line timing verdict: am I early, on time, or late?
```

4. **Attack the read with the structured adversary.** Never accept your own trend narrative unchallenged.

```
Run /centaury-forge:devils-advocate on the trend read above. For each
tailwind: is it a durable structural shift or a story I want to be true?
Which "trend" is really just my optimism? What headwind did I leave off?
```

5. **Save the artifact.**

```
Write trend-scan.md. A table with columns: Trend | Type (reg/tech/demo) |
Tailwind or Headwind | Why (for my hypothesis) | Confidence | Signal.
Below it: the timing verdict, the recurring user phrases from step 1, and
the analogous-market lessons from step 2.
```

## Output

`trend-scan.md` — the three-trend table with tailwind/headwind verdicts, a timing verdict (early / on time / late), the verbatim user language, and transferable lessons from analogous markets. It feeds /centaury-forge:market-sizing and the /centaury-forge:validate gate.

## Anti-pattern it defends against

Entering at the wrong moment: mistaking a fading fad, or your own optimism, for a structural tailwind — and missing the headwind that quietly kills the bet. Confirmation bias dressed up as a market read. Trends scored "for the market in general" instead of for *your* hypothesis.

## Exit signal

You can name three external trends with honest tailwind/headwind verdicts, and either at least one is a genuine tailwind you are timed to catch, or you have surfaced a headwind serious enough to reconsider the hypothesis before building.
