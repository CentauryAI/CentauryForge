---
name: gtm-engine
description: Use in the Scale stage to build a real go-to-market function — segmentation, messaging architecture, sales playbooks, analyst relations, and investor-facing narratives.
---

Current state: !`centaury status`

## When to use

Founder-led selling has hit its ceiling. The signals: flattening user curves, rising customer acquisition costs, and a pipeline that only moves when you are personally in the room. Idea/MVP/Launch growth ran on a Product Hunt post and personal relationships; that stops working in Scale. You now need a dedicated growth engine reaching entire audiences — new users, enterprise buyers, investors, Wall Street analysts — each with its own vocabulary and its own standards. The GTM function does not have to be large to be effective. The same AI infrastructure that built the product bootstraps bringing it to market.

## The play

Build the foundational GTM resources from scratch on **Chat**, harden them against `/centaury-forge:devils-advocate`, then split execution across surfaces: **Claude Code** builds the product marketing infrastructure buyers now demand, and **Claude Cowork** runs the recurring commercial motion. Claude's job across all of it is to translate one product's value props into a marketing approach relevant to each audience segment.

## Do this

1. Segment the market. Name the audiences and what each evaluates you against.

```
Chat: I'm entering Scale. Build a market segmentation for [product]. Define
each target audience — individual new users, enterprise buyers, investors,
public/Wall Street analysts — with its own vocabulary, buying criteria, and the
standard it judges me against. For each, name the one value prop that lands and
the one that falls flat. Save to gtm/segmentation.md.
```

2. Build the messaging architecture — value props translated per segment, under one brand voice and story.

```
Chat: read gtm/segmentation.md. Build a messaging architecture: our brand
voice/story, then per-segment messaging that translates the same underlying
value props into that audience's language. No claim should read identically to
two segments. Save to gtm/messaging-architecture.md.
```

3. Stand up the sales playbook and the analyst relations strategy — motions you have probably never run before.

```
Chat: using gtm/messaging-architecture.md, draft (a) a sales playbook —
qualification, discovery questions, objection handling, and stage gates for
enterprise buyers; and (b) an analyst relations strategy — who to brief, the
narrative, briefing cadence. Save to gtm/sales-playbook.md and
gtm/analyst-relations.md.
```

4. Write the investor-facing metrics narrative for the audiences that judge you on numbers.

```
Chat: draft the investor-facing metrics narrative — the growth and efficiency
story public investors, enterprise buyers, and Wall Street analysts expect,
tied to the metrics that actually matter at this stage. Save to
gtm/investor-narrative.md.
```

5. Attack the whole stack before it ships. This is a required gate.

```
/centaury-forge:devils-advocate — read everything in gtm/. Where does the
messaging collapse into generic startup speak? Which segment's "standard" have
I flattered myself about? Which sales-playbook objection have I no real answer
to? Where does the investor narrative overreach the metrics? Rank by damage.
```

6. Have Claude Code build the product marketing infrastructure. In Scale, buyers evaluate technically — a Loom video and a sales deck no longer suffice.

```
Claude Code: build the demo environment for [product] — an interactive demo
buyers can drive themselves, plus sandbox tenants, API references, integration
documentation, and technical one-pagers per segment. A well-built demo closes
deals while I'm in board meetings; make it self-serve and current.
```

7. Hand Claude Cowork the recurring commercial motion — the tactical execution layer.

```
Claude Cowork: own the recurring GTM cycles off gtm/. Run content pipelines
and outbound sequences from the messaging architecture, analyst briefing
logistics from the AR strategy, newsroom/PR cadences, CRM hygiene, and weekly
pipeline reporting. Update the pipeline report every cycle so I always know
where the funnel stands.
```

## Output

- `gtm/segmentation.md`, `gtm/messaging-architecture.md`, `gtm/sales-playbook.md`, `gtm/analyst-relations.md`, `gtm/investor-narrative.md` — the GTM foundation
- A live demo environment, sandbox tenants, API references, integration docs, and technical one-pagers (Claude Code)
- Running content, outbound, AR, PR, CRM, and pipeline-reporting cycles (Claude Cowork)

## Anti-pattern it defends against

Founder-as-pipeline: growth that only moves when you personally sell, one undifferentiated pitch fired at every audience, and "evaluation" that means emailing a Loom and a deck. That is the ceiling you already hit — do not rebuild it with more hours.

## Exit signal

Pipeline advances without you in every meeting, each segment gets its own message, buyers self-evaluate in the demo environment, and Cowork runs the cycles. GTM is a function, not a founder. Re-run `/centaury-forge:devils-advocate` on the narrative before any board or investor conversation.
