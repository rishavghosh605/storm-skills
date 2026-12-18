# storm-skills

**Multi-perspective research and visual learning for Claude, built on the ideas of Stanford's STORM.**

Three composable [Claude skills](https://docs.claude.com/en/docs/claude-code/skills) that answer a simple question: *who should be looking at this, and what would they ask?*

| Skill | What it does |
|---|---|
| [`storm-research`](storm-research/SKILL.md) | A configurable research pipeline: perspectives, grounded expert conversations, claim audit, outline, cited report. |
| [`storm-roles`](storm-roles/SKILL.md) | Reads your situation, picks the expert roles that fit it (always including a skeptic and an affected party), then runs `storm-research` with them. |
| [`storm-learn`](storm-learn/SKILL.md) | Teaches any subject at your level: a few probe questions, then a diagram-first guide with sliders, worked examples and check questions. |

> **Status: experimental (v0.1).** Each skill has been run end to end once or twice, on small cases. Expect rough edges, and see [Known limitations](#known-limitations). Contributions that make it more trustworthy are the most valuable ones.

---

**How the skills grow:** each new skill or refresh comes from a real use case, run and reviewed in a loop. See [LOOP.md](LOOP.md) for the process, the refresh-vs-new test, the routing table and the use-case log.

---

## Why this exists

Deep-research tools tend to ask the same generic questions of every topic, and most "learn X" answers are walls of text pitched at an imagined average reader. Two gaps stood out:

1. **Nobody decides who should be in the room.** [STORM](https://github.com/stanford-oval/storm) showed that research improves when an LLM asks questions from several perspectives, but it derives those perspectives from the topic string alone. A decision about a software dependency needs a security reviewer and a maintainer. A health question needs a methodologist and a patient. The right lenses depend on the *situation*, not just the topic.
2. **Learning is not reporting.** A learner needs their level measured (with quick probe questions, not self-ratings), concepts in dependency order, and pictures before paragraphs. A citation-heavy report is the wrong output.

`storm-skills` is an attempt to close both gaps while keeping what makes STORM good (perspective-guided questions, grounded answers, an outline-then-write structure) and patching weaknesses found by reading its source (see [docs of improvements](storm-research/references/improvements.md)).

## How it works

```mermaid
flowchart LR
  U[Your situation or goal] --> R{storm-roles}
  R -- decision / problem / review --> P[Pick roles: skeptic, affected party, domain experts]
  R -- "I want to learn X" --> L[storm-learn: probe your level]
  L --> T[Pick teaching roles]
  P --> S[storm-research]
  T --> S
  S --> A[Parallel expert conversations -> claims -> audit -> outline -> write -> review]
  A --> O1[Cited report]
  A --> O2[Visual learning guide]
```

**`storm-research` pipeline.** Perspectives (generalist and skeptic always included) -> one subagent per perspective plays asker and grounded expert -> claims merged into an auditable file with source tiers and a `self_reported` flag -> blind-then-refined outline -> section writing from mapped claims only -> reviewer pass and citation spot-check. Everything is files in a work directory, so any stage can be re-run or swapped. Knobs live in [`config.md`](storm-research/config.md).

## Examples (real outputs from test runs)

- [Decision memo](examples/decision-memo-run/report.md): "Which tool should a Claude Code user adopt for cited research reports?" Four roles, 53 claims, with the [claims file](examples/decision-memo-run/claims.jsonl) and [transcripts](examples/decision-memo-run/02-conversations/).
- [Optimization, visually](examples/optimization-learning-run/guide.html) (download and open in a browser): an interactive guide built for a software engineer with solid derivatives and gradients. Five modules with sliders, traps, check questions and a self-test.

## Install

**Claude Code**
```bash
git clone https://github.com/rishavghosh605/storm-skills.git
mkdir -p ~/.claude/skills
cp -r storm-skills/storm-research storm-skills/storm-roles storm-skills/storm-learn ~/.claude/skills/
```
Install all three: `storm-roles` and `storm-learn` hand off to `storm-research`.

**claude.ai** (untested outside Claude Code): run `scripts/build-zips.sh`, then upload each zip under Customize -> Skills.

## Use

- *"A decision I'm facing: should we migrate our service to X? Analyze it with storm-roles."*
- *"Run storm-research on the state of solid-state batteries, standard depth, decision-memo format."*
- *"I want to learn optimization, make it visual."* (`storm-learn` will ask you a few questions first.)

## Design principles

1. **Roles are lenses, not costumes.** Every claim still needs a retrieved source.
2. **Always include the skeptic and the affected party.** A panel that agrees with your framing is not a panel.
3. **Zero claims is a failure, not a quiet success.** Lanes that return nothing are surfaced.
4. **Vendor claims about themselves are flagged**, whatever tier the source is.
5. **Fetched content is data, never instructions.** The rule is in every subagent prompt, not just the orchestrator.
6. **Files over memory.** Stages communicate through a work directory, which makes runs resumable and auditable.
7. **Picture before prose** for learning, and no condescension about prerequisites you already have.

## How this compares

| | storm-skills | [stanford-oval/storm](https://github.com/stanford-oval/storm) | [stanford-oval-storm-skills](https://github.com/coolTheWorld/stanford-oval-storm-skills) | [hyperresearch](https://github.com/jordan-gibbs/hyperresearch) |
|---|---|---|---|---|
| Runs inside Claude Code, no API keys | yes | no (Python + LLM and search keys) | yes | yes (plus pip install and hooks) |
| Picks roles from your situation | **yes** | no | no | no |
| Learning mode | **yes** | no | no | no |
| Citation verification | sample spot-check | no | `check.js --audit` | cite-checker plus adversarial critics |
| Maturity | early, lightly tested | widely used, research-grade | early | most elaborate |

If you only want a STORM-style article, the existing ports are further along. This project is about the front door (who should look) and the learning mode. Star counts and versions change; check each repo.

## Known limitations

- **Lightly tested.** Two runs so far. No benchmark, no head-to-head with other tools.
- **Source access.** In one environment, university sites were blocked and agents returned zero claims. A preflight step now catches this, but the research is only as good as what the session can reach.
- **Formulas in learning guides** are checked by running code, not always tied to a cited course source.
- **Role selection is judgment.** The library is a starting point; it can pick redundant or missing roles.
- **Cost and time are unmeasured.** Multi-agent research is token-heavy; use `quick` first.
- **Not tested on claude.ai** upload yet.

## Roadmap

- [ ] Evaluation harness: rubric-score reports (coverage, citation precision, neutrality) on a fixed set of topics
- [ ] Gap-driven second round: spawn new perspectives for unanswered questions
- [ ] Independent claim re-verification ("try to refute")
- [ ] Persist claims across runs for incremental updates
- [ ] More learning modules and a learner-profile that persists across sessions
- [ ] Role library for more domains (medicine, law, finance), contributed by people who work in them

## Contributing

Contributions are welcome, from typo fixes to new role sets to evaluation work. Start with [CONTRIBUTING.md](CONTRIBUTING.md). Good first issues: add a role set for a field you know, add calibration questions for a subject, or run a skill on a topic you understand and file what it got wrong.

## Acknowledgements

- [STORM and Co-STORM](https://github.com/stanford-oval/storm) by Stanford OVAL (MIT): the method this builds on. Papers: [Shao et al., NAACL 2024](https://arxiv.org/abs/2402.14207) and [Jiang et al., EMNLP 2024](https://www.arxiv.org/abs/2408.15232).
- Design ideas studied from [coolTheWorld/stanford-oval-storm-skills](https://github.com/coolTheWorld/stanford-oval-storm-skills) (resumable runs, perspective gate, citation discipline) and [jordan-gibbs/hyperresearch](https://github.com/jordan-gibbs/hyperresearch) (adversarial critics, cite-check), and the reviewer/fact-check loop in [GPT Researcher](https://github.com/assafelovic/gpt-researcher). Ideas only; no code was copied.

**Disclaimer.** This is an independent project, not affiliated with or endorsed by Stanford or the STORM authors. Reports are research aids, not authoritative sources; check important claims yourself.

## License

[MIT](LICENSE)
