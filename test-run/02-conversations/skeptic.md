# Conversation: Skeptic / red-team
Topic: Which tooling for multi-perspective cited research reports: (A) custom storm-skills, (B) coolTheWorld/stanford-oval-storm-skills, (C) jordan-gibbs/hyperresearch
Goal: decision memo | Cares about: failure modes, weak evidence, hidden incentives | Doubts: newer/self-built tooling beats established
Limits: 2 turns, 2 queries/turn, top 2, stale stop 2

Sources
- S1 local /tmp/claude-0/s/546333565878/scratchpad/src/hyperresearch/README.md (opened)
- S2 https://pypi.org/project/hyperresearch/ (opened via WebFetch)
- S3 DRACO arXiv 2602.11685 / Perplexity — known ONLY via WebSearch result summary; the paper itself was NOT opened
- S4 local .../stanford-oval-storm-skills/SECURITY.md (opened)
- S5 local .../stanford-oval-storm-skills/SPEC.md + README.md (grep/opened)
- S6 local .../hyperresearch/CHANGELOG.md (opened via grep)
- S7 /home/user/storm-skills/README.md research notes (our own, unverified here)

## Turn 1
**Asker (Skeptic):** What would you check first, and what evidence settles it? — Who produced C's headline "#1 on DRACO, 77.7", on what, and is it independently validated?

**Expert:**
- C's README headline: "Its hosted version, Hyperresearch Deep, is #1 on the DRACO deep research benchmark at 77.7 (10 tasks)". [S1] So the score is for the maintainer's hosted product, not the open-source skill a Claude Code user would run. [S1]
- The chart says "10 tasks, same judge"; PyPI repeats it, names no judge and no one who ran the evaluation, and gives no label such as self-reported. Method lives on hyperresearch.ai/benchmarks/draco. [S1][S2] I could not open that page (host not in session's allowed network) → not found.
- DRACO is a Perplexity-built benchmark (100 tasks, 10 domains, tasks sampled from Perplexity user requests); Perplexity's own paper reports Perplexity Deep Research strongest. [S3, search summary only] Hence the benchmark has a vendor origin independent of C, and C uses 10 of its 100 tasks.
- Contradiction: a first WebSearch summary described the claim as a DeepResearch-Bench RACE leaderboard pilot with "third party validation pending". Neither the opened README nor PyPI says that; treated as unreliable/outdated. [S1][S2]
- Net: nothing opened shows independent validation of C's quality claim.

Ledger: answered = provenance of C's claim; open = judge identity, per-task scores, OSS-vs-hosted gap; contradicted = RACE-pilot description. New claims: 4.

## Turn 2
**Asker (Skeptic):** What is commonly believed that may be wrong, and what are the failure modes of the *alternatives* (B) and of adopting C locally? — "established/popular = safer", "prompt-only = harmless".

**Expert:**
- B is a prompt-only plugin, explicitly "no runtime code executes on install"; tool grants are enforced by scripts/check.js in CI, but path discipline and untrusted-fetch handling are "instructed by prompt", "defense in depth ... not guarantees"; permission settings are the real boundary. [S4]
- B states its orchestration only passes acceptance on Sonnet 5 xhigh; a Haiku orchestrator skipped every state-file step and botched the References pass in an A/B run. [S5]
- B's SPEC lists unexercised paths: English topic, --yes, --fresh, --depth deep, a genuinely failing lane. [S5]
- B's own hardening rule against content-farm sources was first deferred, then "falsified" by its own baseline run. [S5]
- C is not prompt-only: install writes a PreToolUse hook (hook.js) into .claude/settings.json and, on Codex, a Stop hook that blocks session end mid-pipeline. [S1][S6] Changelog admits install once overwrote an unparseable settings.json, losing permissions and deny rules, exit 0; and a shipped PreToolUse reminder "had never once been delivered" until fixed. [S6] These are disclosed, fixed bugs — evidence of honesty but also of shipping churn (v0.13.3 on 2026-11-16). [S2]
- B's popularity/maintenance: 4 stars, single author, last push 2026-08-15 per our own notes (not re-verified). [S7]
- Not found: any independent head-to-head of A, B, C report quality; cost per run for any.

Ledger: answered = failure modes/security boundaries of B and C; open = real-world quality head-to-head, A's untested status, C OSS vs hosted gap, C cost/time; contradicted = RACE-pilot description. New claims: 7.

## Final ledger
answered: C benchmark provenance; B and C security posture; B model-dependence; C changelog-evidenced bugs
open: (1) judge model + per-task scores of C's DRACO run (page unreachable); (2) does OSS hyperresearch match hosted Deep; (3) any independent comparison of A/B/C; (4) cost/time per run; (5) A's own failure modes (untested)
contradicted: "RACE leaderboard pilot, third-party pending" (search summary) vs README/PyPI DRACO wording
What would change my conclusion: an independent/replicated eval of the OSS skill, or a side-by-side run on the same topic scored blind by a third party.
