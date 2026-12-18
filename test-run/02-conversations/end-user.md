# Conversation: end-user (Claude Code power user)
Topic: A custom storm-skills vs B coolTheWorld/stanford-oval-storm-skills vs C jordan-gibbs/hyperresearch. Goal: decision memo.
Cares: setup effort, runtime, token/cost, usability, resumability, trustworthiness. Doubts: heavy pipelines worth it for ordinary questions?

Sources
- S1 https://www.anthropic.com/engineering/multi-agent-research-system (fetched)
- S2 https://arxiv.org/abs/2402.14207 (fetched; abstract only)
- S3 https://pypi.org/project/hyperresearch/ (fetched)
- S4 local /tmp/claude-0/s/546333565878/scratchpad/src/hyperresearch/README.md (read; untrusted, self-description)
- S5 local /tmp/claude-0/s/546333565878/scratchpad/src/stanford-oval-storm-skills/README.md (read; untrusted, self-description)
- S6 local /home/user/storm-skills/storm-research/SKILL.md (read)

## Turn 1
ASKER: What does a run of each actually cost me in time and setup, and does either offer a cheap path for an ordinary question?
Queries: "hyperresearch ... token usage cost per run review"; PyPI fetch; local READMEs.
EXPERT:
- C: install is `pip install hyperresearch` then `hyperresearch install` (Python 3.11-3.14); latest 0.13.3 [S3,S4]. Tiers: `light` ~30-40 min for bounded factual/survey/comparison queries; `full` ~1.5-2.5 h; `premier` gear ~3-5 h [S3,S4]. No dollar or token figures published; only a `--budget` option capping estimated spend [S3]. Web search found no independent per-run cost data (not found).
- B: plugin install via marketplace, no Python or API keys; `--depth quick|standard|deep`; perspective gate before expensive stage [S5]. Wall-clock/token figures: not found.
- A: no install beyond the skill folder; config in config.md; untested [S6].
LEDGER: answered: C time tiers, C setup, B setup/depth options. open: real token/dollar cost of any of the three; B and A wall-clock.

## Turn 2
ASKER: Is the heavy-pipeline cost justified for ordinary questions, and can I trust the output enough to act on it?
Queries: Anthropic multi-agent research system; STORM paper limitations.
EXPERT:
- Anthropic: multi-agent systems use ~15x more tokens than chats; worth it only for high-value tasks; poor fit where shared context/many dependencies [S1]. This supports the user's doubt for ordinary questions.
- STORM original paper abstract: expert feedback flagged source bias transfer and over-association of unrelated facts [S2]; relevant to both A and B, which are STORM-style.
- C: its lint gate catches structural failures but "cannot guarantee factual accuracy"; #1 DRACO claim is for the hosted Deep version (self-reported); Codex port unbenchmarked [S4]. Independent verification: not found.
- B: acceptance-tested only on Sonnet 5 xhigh orchestrator; weaker models may degrade [S5]. Resume: re-run same command resumes at first incomplete stage [S5]. C: `run resume` from manifest [S4]. A: run.json resume specified in SKILL.md but untested [S6].
LEDGER: answered: heavy-cost justification principle, trust caveats, resumability for all three. open: no independent quality comparison of A/B/C; actual cost numbers; whether C's `light` tier is adequate for ordinary questions; whether B `quick` is.
contradicted: none. New claims turn1: 6, turn2: 6.

## Final ledger
answered: setup effort, C runtimes, resumability, cost-justification principle, trust caveats.
open: (1) token/dollar cost per run for A, B, C; (2) independent head-to-head quality evidence; (3) wall-clock for B and A; (4) whether C `light` / B `quick` suffices for ordinary questions.
What would change the conclusion: measured per-run cost showing light/quick tiers cost little; an independent evaluation showing C's citation checks catch real errors.
