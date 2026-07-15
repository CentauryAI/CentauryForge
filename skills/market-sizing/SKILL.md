---
name: market-sizing
description: Use in the Idea stage to build TAM/SAM/SOM models from public data, pressure-test their assumptions, and map the buyer landscape.
---

!`centaury status 2>/dev/null || true`

## When to use

Idea stage, once you have a problem hypothesis worth sizing. Re-run this every time the hypothesis shifts — market research and competitive mapping are not a one-time exercise; discoveries keep landing through MVP and Launch, so repeat then too.

## The play

Turn dense sources into clean inputs with Claude Cowork, model TAM/SAM/SOM in Chat, then decide timing and differentiation from the market's motion (expanding / consolidating / mature) and who actually holds the budget.

## Do this

1. **Extract clean figures from the dense sources.** In Claude Cowork, load the industry reports, analyst filings, and market-research PDFs.

```
Read the attached reports. Extract every figure relevant to sizing [MARKET]:
total spend, unit counts, segment breakdowns, growth rates, ASPs, adoption
%. For each: the number, the exact source line, the year, and the definition
used. Flag figures that conflict across sources. Output a clean table only.
```

2. **Build TAM/SAM/SOM.** Paste that table into Chat.

```
Using ONLY the extracted table, build TAM / SAM / SOM for [PRODUCT].
Show the formula and every input per layer. TAM = whole market. SAM = the
segment my product actually serves ([SEGMENT/GEO/BUYER]). SOM = realistic
capture in 3 years given [my channel / price / capacity]. State each
assumption as a labeled line I can attack later.
```

3. **Pressure-test the assumptions.** Do not trust your own model.

```
List every assumption behind these three numbers, ranked by how much the
result moves if it's wrong. For the top 5, give the load-bearing input, a
defensible low/base/high, and what public evidence would confirm or kill it.
```

Then invoke `/centaury-forge:devils-advocate` on the model — force the case that the market is 10x smaller than your SOM implies.

4. **Classify the market's motion.** Timing and differentiation depend on it.

```
From the extracted data, is [MARKET] expanding, consolidating, or mature?
Cite the signals (growth rate, M&A activity, new-entrant count, price
trend). Then: what does that state mean for my TIMING and where I must
DIFFERENTIATE to win?
```

5. **Map the buyer landscape.** Sizing is fiction if you can't name who pays.

```
For [PRODUCT] in [SEGMENT], map the buyer: who holds the BUDGET, who
INFLUENCES the decision, who USES it. Are budget-holder and user the same
person? Give the likely titles, the deal-blocker at each seat, and how each
one changes my SAM.
```

## Output

Save the model to `research/market-model.md` (TAM/SAM/SOM + formulas + labeled assumptions + market-motion verdict) and the buyer map to `research/buyer-map.md`. These are living docs — date each revision and update when the hypothesis evolves.

```
Write research/market-model.md and research/buyer-map.md from the above.
Header each with today's date and the hypothesis version they size.
```

## Anti-pattern it defends against

A confident top-down TAM with no named buyer and no attacked assumption — a big number that feels like validation but proves nothing. Sizing without buyer budget and without a devil's advocate pass is confirmation bias in a spreadsheet.

## Exit signal

You can state SAM and SOM with every assumption sourced and stress-tested, you know whether the market is expanding / consolidating / mature, and you can name the budget-holder. Carry these into the MVP stage and re-open them the moment the hypothesis changes.
