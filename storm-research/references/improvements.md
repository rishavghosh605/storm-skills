# Improvements over upstream STORM (and where each is implemented here)

Evidence tags: **[code]** verified by reading `stanford-oval/storm` source (HEAD, last commit 2025-09-30); **[paper]** from the STORM / Co-STORM papers' reported limitations; **[peer]** pattern seen in GPT-Researcher / open_deep_research source.

| # | Weakness in upstream | Evidence | Fix in this skill |
|---|---|---|---|
| 1 | Experts answer from **top-1 snippet per result, capped at 1000 words**; the docstring says "filter out unreliable sources" but no filtering exists | [code] `knowledge_curation.py` TopicExpert | Expert opens full pages (WebFetch), top_k per query, answers with verbatim quotes (Stage 2) |
| 2 | Personas come only from Wikipedia TOCs of related topics; no guaranteed adversary or affected party | [code] `persona_generator.py` | Mandatory skeptic + generalist; `storm-roles` derives roles from the actual situation (Co-STORM's focus-based expert prompt already hints at "opposite stands") |
| 3 | Fixed budget (3 turns x 3 perspectives, 3 queries, top-3) regardless of topic difficulty | [code] `STORMWikiRunnerArguments` | Adaptive stop on "no new claims" + depth presets; budget cap |
| 4 | Conversation ends on exact string match `"Thank you so much for your help!"`; asker sees only last 4 full turns, older answers replaced with "Omit the answer" | [code] `ConvSimulator`, `WikiWriter` | Running ledger (answered/open/contradicted) replaces brittle stop phrase and truncated memory |
| 5 | Source bias and tone leak into articles (7/10 editors found text non-neutral) | [paper] | Source tiering, attribution rule, neutral-tone review pass |
| 6 | Over-inference beyond what sources say, not just hallucination | [paper] | Claims file with verbatim quote; writer limited to mapped claims; reviewer checks unsupported inference |
| 7 | No contradiction handling; disagreements averaged away | [code] no such module | Stage 3 audit + "Where perspectives disagree" section |
| 8 | Persona/outline parsing by regex on free text (`\d+\.\s*(.*)`), fragile | [code] | Structured files (claims.jsonl, roster cards) |
| 9 | Output is Wikipedia-style only; roadmap lists other formats as future work | [paper][code README] | `report.format` templates: wiki / brief / decision-memo / comparison |
| 10 | No separate fact-check/reviser loop | [peer] GPT-Researcher has `reviewer`, `reviser`, `fact_checker`, `human` agents | Stage 6 reviewer pass |
| 11 | Sequential-ish orchestration, thread pool only | [peer] open_deep_research supervisor + parallel researchers | Parallel subagents per perspective |
| 12 | Maintenance risk: pinned `dspy_ai==2.4.9`; one commit in 2025 after the Jan release | [code] | Native, dependency-free implementation; optional Python bridge only |
| 13 | Roles chosen once, up front, from the topic string alone | [code] | `storm-roles` reads real context first; re-run roster after Stage 3 if gaps appear |

## Borrowed from existing ports/harnesses (verified by reading their repos)
- Resumable `run.json`, perspective gate, blind-draft-then-refine outline, append-only reference pool, snippets-never-citable rule: `coolTheWorld/stanford-oval-storm-skills`.
- Adversarial critics and a cite-check that blocks hallucinated quotes: `jordan-gibbs/hyperresearch` (step list in its README: corpus critic, 4 parallel critics, cite-check).
Differentiators kept here: situation-derived roles (`storm-roles`), claims.jsonl audit with source tiers, contradiction section.

## Not yet done (ideas to add next)
- Gap-driven second round: after Stage 3, spawn extra perspectives for unanswered `open` items.
- Claim-level cross-source verification via an independent second retrieval ("try to refute").
- Evaluation harness: rubric-score reports (coverage, citation precision, neutrality) against a small set of topics, like FreshWiki / WildSeek in the upstream project.
- Persist claims across runs so reports can be incrementally updated.
