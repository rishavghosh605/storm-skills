# Conversation: methodology (Research-methodology evaluator)
Topic: Which tooling for multi-perspective cited research reports: (A) custom storm-skills, (B) coolTheWorld/stanford-oval-storm-skills, (C) jordan-gibbs/hyperresearch
Limits: 2 turns, 2 queries/turn, top 2. Stopped at max_turns.

Sources
- S1 local: /home/user/storm-skills/storm-research/SKILL.md (option A)
- S2 local clone: stanford-oval-storm-skills/SPEC.md (option B)
- S3 local clone: hyperresearch/README.md (option C)
- S4 local clone: hyperresearch/codex_bench/README.md
- S5 https://arxiv.org/html/2602.11685v1 (DRACO paper)
- S6 https://arxiv.org/abs/2402.14207 (STORM paper abstract)
- S7 local clone: storm/README.md
- NOT OPENED: https://hyperresearch.ai/benchmarks/draco (host blocked by session network: ENOTFOUND; must be allowed in network settings). Per-task scores/judge/method for the 77.7 claim are therefore unverified.

## Turn 1
ASKER: Which design actually enforces citation verification and adversarial review, rather than just claiming it?
EXPERT:
- A (S1) hard rule: only fetched pages citable; Stage 6 cite-check re-opens a *sample* of sentence-source bindings (all in `deep`); dedicated skeptic perspective always included; Stage 3 claim audit tiers sources. Enforcement is by prompt only; no checker script.
- B (S2) strict citation discipline (snippets route only, no encyclopedias), plus a zero-token Node `check.js` with `--audit <run-dir>` that machine-verifies a finished run's citations; 5 audited runs, 28/28, 23/23, 43/43 citations traceable (author-reported, self-run). Source quality "remains the softest edge" (aggregator citations persisted). No built-in adversary/skeptic lane stated in what I opened.
- C (S3) cite-checker audits every citation-sentence binding, hallucinated quotes are hard gate blocks, independence audit clusters syndicated copies, 4 parallel adversarial critics, tool-locked patcher ([Read, Edit]) on Claude Code; on Codex the lock is "instructions, not enforcement". Pipeline 1.5-2.5h per full run.
ASKER's ledger: answered: enforcement mechanisms. open: independent evidence these work.

## Turn 2
ASKER: What independent evidence backs the benchmark claims (DRACO 77.7; STORM paper)?
EXPERT:
- DRACO (S5): authors from Perplexity + Harvard; 100 tasks, 10 domains; primary judge Gemini-3-Pro; 5 judge runs per output with mean/SD; limits: absolute scores depend on judge, single-turn, English, text-only. Paper evaluates Perplexity DR, Gemini DR, OpenAI DR, Claude Opus - hyperresearch is not in the paper.
- Hyperresearch's claim (S3): "#1 ... at 77.7 (10 tasks)" for the *hosted* "Deep" product, 10 of 100 tasks, vendor-run, "same judge"; the README's own Codex port "has not been benchmarked yet". The local repo README references its Finance/Academic/Law reports as produced "by our current Deep writer" - i.e. not necessarily the open-source skill. Method page unreachable -> not found. No variance/CI given in what I read.
- STORM (S6): FreshWiki; outline assessments; Wikipedia-editor feedback; +25% absolute "organized", +10% broad coverage vs outline-driven RAG baseline; authors flag source bias transfer and over-association of unrelated facts. Not a verifiability/citation-accuracy benchmark in the abstract. S7: "cannot produce publication-ready articles".
- B's SPEC (S2) claims port fidelity to the paper's ablation ("conversation mechanism... paper's biggest ablation win") - that ablation was not opened; not verified. B/A have no quantitative quality benchmark at all, only mechanical/citation-traceability audits.
Ledger: new claims this turn >0. Stop: max_turns.

## Final ledger
answered: enforcement mechanisms of A/B/C; provenance of DRACO and STORM evidence.
contradicted: none outright; tension - C headline benchmark is for hosted product, not the OSS skill the user would install.
open:
1. DRACO method page (hyperresearch.ai) unreadable: which 10 tasks, judge, were competitor numbers re-run? (blocked host)
2. Does OSS hyperresearch score comparably to hosted "Deep"?
3. STORM paper's ablation of conversation/perspective (B's design claim) unverified.
4. No head-to-head of A vs B vs C on any common task; no perspective-diversity evidence for any.
5. Whether B has an adversarial/skeptic lane (not seen in opened files).
