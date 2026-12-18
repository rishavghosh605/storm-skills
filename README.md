# storm-skills

Two Claude Code skills built from a study of Stanford OVAL's STORM / Co-STORM.

| Skill | Role |
|---|---|
| `storm-research` | Customizable skeleton of the STORM pipeline (perspectives -> grounded conversations -> audit -> outline -> write -> review). Configure in `config.md`, swap stages/templates. |
| `storm-learn` | Learning mode: asks a few probe questions to find your level, picks teaching roles, builds a diagram-first guide (sliders, worked examples, check questions) grounded by `storm-research`. |
| `storm-roles` | Reads the current situation/context, picks the best expert roles, then runs `storm-research` with those roles and returns the report. |

## Install
```bash
mkdir -p ~/.claude/skills            # or <project>/.claude/skills
cp -r storm-research storm-roles storm-learn ~/.claude/skills/
```
Use: "Analyse this situation with storm-roles: ..." or invoke `/storm-research <topic>` directly.

## What STORM is (short)
Two stages. **Pre-writing**: discover perspectives from related Wikipedia pages, then simulate a conversation between a persona-driven asker and a search-grounded expert to collect references, then outline. **Writing**: fill the outline section by section with citations, then polish. Co-STORM adds a moderator, multiple LLM experts and a human-steerable mind map. Source: `stanford-oval/storm`, papers [2402.14207](https://arxiv.org/abs/2402.14207), [2408.15232](https://www.arxiv.org/abs/2408.15232).

## Research notes (verified after connecting GitHub)
| Repo | Stars | Last push | What it is | Use for |
|---|---|---|---|---|
| [stanford-oval/storm](https://github.com/stanford-oval/storm) | 32,066 | 2025-09-30 | Original STORM + Co-STORM, MIT, pip `knowledge-storm` | The reference design; I read the source |
| [coolTheWorld/stanford-oval-storm-skills](https://github.com/coolTheWorld/stanford-oval-storm-skills) | 4 | 2026-08-15 | Unofficial native Claude Code port (`/storm:research`, `/storm:discuss`), Apache-2.0 | Closest existing work: resumable `run.json`, perspective gate, append-only reference pool, strict "fetched pages only" citation rule. Has no context-to-roles step |
| [jordan-gibbs/hyperresearch](https://github.com/jordan-gibbs/hyperresearch) | 5,350 | 2026-12-08 | Deep-research harness for Claude Code/Codex, MIT | Adversarial critics + cite-checker pass (not STORM, but the best idea for fixing STORM's trust gap) |
| [assafelovic/gpt-researcher](https://github.com/assafelovic/gpt-researcher) | 31,217 | 2026-12-16 | Planner / executor / reviewer / reviser agents | Reviewer-reviser loop |
| [langchain-ai/open_deep_research](https://github.com/langchain-ai/open_deep_research) | not checked | n/a | Supervisor + parallel researchers | Parallel orchestration |
| [sionic-ai/storm-cookbook](https://github.com/sionic-ai/storm-cookbook) | 39 | 2025-08-14 | Guide to building with STORM | Reference only |

Other deep-research repos seen in search (not STORM-based): Alibaba-NLP/DeepResearch (20.2k), dzhng/deep-research (20.0k), MiroThinker (8.5k).

**Where this project differs:** storm-roles (situation -> roles -> STORM) does not exist in the ports I found; storm-research adds a claim audit, contradiction reporting and a cite-check pass, borrowed in spirit from hyperresearch.

**Limits:** I did not execute the third-party repos. GitHub search is relevance/stars-ranked and I only ran a handful of queries, so lesser-known forks may exist. Web search found no dedicated follow-up papers on improving STORM's question asking. These skills have not been run end to end; try one `quick` run and tune `config.md`.
