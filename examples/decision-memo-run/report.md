# Decision memo: which tool for multi-perspective cited research in Claude Code?

*Test run of storm-roles -> storm-research at `quick` depth, 2026-12-18. Roles: skeptic, end-user, security/maintenance reviewer, methodology evaluator. 53 claims, 0 malformed. Options: **A** this repo's storm-skills, **B** coolTheWorld/stanford-oval-storm-skills, **C** jordan-gibbs/hyperresearch.*

## Recommendation
1. **Default to B for STORM-style reports** if you want the lowest-risk install: it is prompt-only, with no hooks or install step.
2. **Use C only when citation verification matters more than setup risk.** It has the strongest checking design (cite-checker plus four adversarial critics) but installs code and hooks.
3. **Keep A's `storm-roles` as the front door** (it is the only one that derives roles from your situation), but treat A as unproven until it has been run on a real task.

No source I found compares A, B and C on the same task, so this ranks designs and risks, not measured report quality.

## What each option is
| | A (this repo) | B | C |
|---|---|---|---|
| Install | copy folders | plugin, prompt-only | `pip install` then `hyperresearch install` |
| Runs code / hooks | none | none | writes a PreToolUse hook into `.claude/settings.json`; installs a Chromium browser [S5] |
| Context -> roles | **yes** | no | no |
| Verification | sample cite-check, claim audit [S1] | zero-token `check.js --audit` of citations [S2] | cite-checker plus 4 adversarial critics [S3] |
| Time per run | untested | not published | light ~30-40 min, full ~1.5-2.5 h (self-reported) [S4] |
| Cost published | no | no | no (budget cap exists) [S4] |
| Maintenance | new, untested | 1 owner, v0.2.2 | 1 author, Alpha, 22 releases Apr-Nov 2026 [S6] |

## Findings by perspective
**Skeptic.** C's headline "#1 on DRACO, 77.7" is vendor-reported, covers 10 of DRACO's 100 tasks, and is for the hosted product, not the skill you install [S3][S7]. The DRACO paper does not list hyperresearch among the systems it evaluates [S7]. B was acceptance-tested only on Sonnet 5 at xhigh effort, and a Haiku orchestrator skipped every state-file step in its own A/B run [S8]. Several B modes are listed as untested end to end [S8].

**End-user.** Multi-agent research uses about 15x the tokens of chat and only pays off on high-value questions [S9]. Only C publishes timings; none publish dollar cost. B and C both resume interrupted runs [S4][S10]. For ordinary questions, B's `quick` depth or C's `light` tier is the sensible entry point; neither has evidence that it is enough.

**Security and maintenance.** B's agents have narrow tool grants (researcher: search, fetch, write; expert: search, fetch, read; writer: read, write) and untrusted-content rules; its docs say the permission settings, not the prompts, are the real boundary [S2b]. C's subagents get Bash; its changelog admits an install bug that overwrote an unparseable `settings.json` and lost a user's permission and deny rules [S6]. Both B and C have a bus factor of 1.

**Methodology.** C has the most rigorous verification design, but its tool locks are enforced on Claude Code and only instructed on Codex [S3]. B admits aggregator sources are its softest edge [S2]. STORM itself reported source-bias transfer and over-association of facts, and says it is a pre-writing aid [S11].

## Where perspectives disagree or evidence conflicts
- **Security vs. methodology:** C is the best-verified design and the largest install footprint. Choosing between them is a risk-tolerance call, not a fact.
- **Tier labels:** the skeptic tiered vendor README claims as "blog-forum" while the others used "primary". I added a `self_reported` flag to fix this (see below).
- **Claim about A:** the security agent said A had no untrusted-content rule. Partly right: the rule was in `storm-research/SKILL.md` but **missing from the subagent template**, so agents that fetch the web never saw it. Fixed.

## Confidence and gaps
- **Higher confidence (read directly from repo files):** each option's tool grants, hooks, install steps and documented limitations.
- **Single-source or self-reported:** all of C's benchmark and timing claims; B's audit pass counts.
- **Not found:** independent head-to-head quality evidence; cost per run for any option; B's commit cadence (shallow clone, no API history); whether B's `@claude` workflow is limited to trusted commenters (unaudited); whether the open-source C skill scores like the hosted one.
- **Blocked:** `hyperresearch.ai/benchmarks/draco` could not be opened (host not allowed in this session), so the 77.7 provenance is unverified. Allowing that host would let a re-run check it.
- **This test's own limits:** I relied on the four subagents' reported quotes and did not independently reopen their sources; the full cite-check stage, parallel writers and a second round for open questions were not run.

## Sources
- S1 `/home/user/storm-skills/storm-research/SKILL.md` (local)
- S2 coolTheWorld/stanford-oval-storm-skills README, SECURITY.md, agents/ (local clone); S2b same repo's agent tool lists
- S3 jordan-gibbs/hyperresearch README and docs (local clone)
- S4 https://pypi.org/project/hyperresearch/
- S5 hyperresearch installer source (local clone)
- S6 hyperresearch CHANGELOG and pyproject; https://pypi.org/pypi/hyperresearch/json
- S7 https://arxiv.org/html/2602.11685v1 (DRACO paper)
- S8 stanford-oval-storm-skills SPEC.md (local clone)
- S9 Anthropic engineering post on its multi-agent research system
- S10 https://github.com/coolTheWorld/stanford-oval-storm-skills
- S11 https://arxiv.org/abs/2402.14207
Full claim list with quotes: `claims.jsonl`; transcripts: `02-conversations/`.
