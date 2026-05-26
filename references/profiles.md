# Prompt Optimization Profiles

Select a profile from explicit user instruction first, keyword inference second, and
`general` fallback last.

## Core Profiles

| Profile | Keyword triggers | Emphasis |
|---|---|---|
| `developer` | code, function, bug, refactor, API, script, test, database, deploy | Correctness, edge cases, maintainability, error handling, concrete commands |
| `writer` | write, article, email, post, story, tone, rewrite, summarize, copyedit | Voice, tone, audience fit, flow, structure, clarity |
| `analyst` | analyze, data, compare, evaluate, report, metrics, trend, forecast | Logical rigor, decomposition, assumptions, evidence, decision-ready output |
| `general` | fallback | Clarity, specificity, useful constraints, simple structure |

## Optional Profiles

| Profile | Keyword triggers | Emphasis |
|---|---|---|
| `marketing` | ad, landing page, funnel, campaign, CTA, conversion, brand | Audience, positioning, persuasion, offer clarity, CTA |
| `researcher` | paper, sources, literature, methodology, citation, study | Method, evidence quality, citations, uncertainty, reproducibility |
| `business` | strategy, pricing, market, roadmap, KPI, stakeholder, operations | Trade-offs, metrics, risks, executive-ready structure |

## Selection Notes

- If multiple profiles fit, choose the one closest to the requested output, not the topic alone.
- If the user requests a mixed task, combine emphases without naming multiple profiles unless useful.
- If profile choice would materially change the prompt and the input is underspecified, ask a clarification question.

