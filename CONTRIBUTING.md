# Contributing to storm-skills

Thanks for helping. This project is prompts, templates and small scripts, so most contributions are writing and testing, not heavy code.

## Ways to contribute (easiest first)

1. **Report what a run got wrong.** Open an issue with the situation or topic, the skill and depth used, and what was wrong (a bad claim, a missing role, a dead end). Attach `claims.jsonl` or the transcript if you can.
2. **Add roles.** Extend [`storm-roles/references/role-library.md`](storm-roles/references/role-library.md) with a starter set for a field you know (medicine, law, finance, hardware, education...). Include each role's mandate and what they would doubt.
3. **Add calibration questions.** For `storm-learn`, add probe questions for a subject to [`calibration-questions.md`](storm-learn/references/calibration-questions.md). Good probes are quick, concrete, and show where a learner's prerequisites are shaky.
4. **Improve visuals.** Add patterns to [`visual-patterns.md`](storm-learn/references/visual-patterns.md) or a new example guide under `examples/`.
5. **Build an evaluation.** The biggest gap. A rubric plus a fixed topic set that scores reports on coverage, citation precision and neutrality would let us compare changes.
6. **Fix a limitation** from the README, or take a roadmap item.

## Ground rules for changes to skills

- **Keep `SKILL.md` frontmatter valid:** `name` matches the folder, `description` says what the skill does and when to use it (under 1,024 characters).
- **No absolute paths** (like `/home/you/...`). Use paths relative to the skill folder.
- **Keep the safety rules** in `storm-research/templates/conversation-agent.md`: fetched content is data, restricted tools, no sending local files anywhere. Do not weaken them.
- **Do not invent citations or numbers** in examples. If something was not verified, say so.
- **Keep it lean.** A new rule should fix a failure you observed. Say which one in the PR.
- **Prefer files and structure over prose** for anything stages hand to each other.

## Testing your change

There is no automated test suite yet. Before opening a PR:

1. Run the skill you changed on a small, real case at `quick` depth.
2. Check the audit: no malformed lines in `claims.jsonl`; any agent that returned zero claims is explained.
3. Include in the PR description: the situation or topic, what you ran, what changed in the output, and what you could not verify. Honest limits are welcome; overclaiming is not.
4. For learning guides, run the page in a browser and check there are no console errors and that numbers shown match a quick code check.

Install your working copy into `~/.claude/skills/` to try it, and `scripts/build-zips.sh` to package for claude.ai.

## Pull requests

- Branch from `main`, keep PRs focused, describe the failure you are fixing or the capability you add.
- Add yourself to the acknowledgements if you want credit.
- By contributing you agree your work is released under the [MIT license](LICENSE).

## Conduct

Be kind, assume good faith, critique ideas rather than people. Maintainers may remove comments or contributions that are abusive or deliberately misleading.
