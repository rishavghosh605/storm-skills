# The use-case loop

How these skills grow. Use cases come from the maintainer, one at a time. Each one is run with the skills as they are, and what that run teaches feeds back into the skills. Nobody adds a skill because it sounds useful; a skill exists because a real use case needed it.

## One turn of the loop

1. **Intake.** Write the use case down in the log below, in the maintainer's words: what they want, who it is for, what a good result looks like.
2. **Run.** Use the existing skills as they are (usually `storm-roles` as the front door). Keep the work directory: `situation.md`, `roster.md`, `claims.jsonl`, transcripts, report.
3. **Retro.** Right after the run, note in the log:
   - what worked,
   - where the skill was wrong, missing a step, or had to be worked around (quote the step),
   - what the output needed that no skill produced.
4. **Decide: refresh or new.** Use the distinctness test below. Default is refresh.
5. **Change.** Make the smallest change that fixes an observed failure. Each change names the use case that caused it (per CONTRIBUTING: "a new rule should fix a failure you observed").
6. **Re-check.** If the change is large, re-run the same use case at `quick` depth and compare.
7. **Sync.** Update the routing table and README table, and re-upload any changed skill to the Claude account (`scripts/build-zips.sh`, or re-save `SKILL.md`), so the account copy does not drift from this repo.

## Distinctness test (refresh vs. new skill)

Make a **new** skill only if all four are true. Otherwise refresh an existing one (new template, report format, role set, or step).

1. **Different input.** It starts from something the others do not take (e.g. a document to critique, a claim to verify, a previous run to update), not just a different topic.
2. **Different output contract.** The deliverable has a different shape, not just a different heading list. A new report layout is a template in `storm-research/templates/report.md`, not a skill.
3. **Different steps.** At least one stage is added, removed, or reordered in a way that would make an existing skill's instructions wrong if merged in.
4. **Different trigger.** A user would phrase the request differently, so the `description` can route to it without stealing requests from a sibling.

Two quick smells that mean "refresh, don't add": the new `SKILL.md` would mostly say "run storm-research with these roles", or its description overlaps a sibling's by more than one clause.

## Routing table

`storm-roles` reads this table to hand off. Add a row whenever a skill is added.

| Situation | Skill |
|---|---|
| Learn / understand / study a subject, "explain visually", "at my level" | `storm-learn` |
| Topic report with no situation context, or a roster is already given | `storm-research` |
| Any other situation, decision, problem, review, plan | `storm-roles` |

## Use-case log

Newest first. One entry per use case.

<!--
### UC-n: <short name> (<date>)
- Ask (maintainer's words):
- Skill(s) run / depth:
- Output: <path or link>
- Worked:
- Failed or worked around:
- Decision: refresh <skill> | new <skill> | no change, because:
- Change made: <PR/commit>
-->

### UC-1: Scholarship report for an LMU master's student (2026-12-18)
- Ask: "give me a report on [two scholarship URLs], I am a master's student at LMU." Profile (nationality, programme, semester, referees, volunteering) arrived in two follow-up messages.
- Skill(s) run / depth: storm-roles -> storm-research, lanes run inline instead of subagents.
- Output: Claude Doc report; feedback in project file `storm-feedback/usecase-01-lmu-scholarships.md`.
- Worked: preflight (curl was proxy-blocked, WebFetch worked); citation discipline and tiering; the skeptic found a 'no other funding' clause that collides with a second grant; disagreements section caught German vs English deadline mismatch and two different amount ranges.
- Failed or worked around: no situation type for person-specific eligibility; per-perspective subagents would re-fetch the same pages; no step to follow given links into PDFs/sub-pages; no profile intake; wiki-shaped report; skill assumed `report.md` while the session wanted a doc; WebFetch summarises even when asked for verbatim text; file ceremony heavy for a 2-source task.
- Decision: **refresh, no new skill.** Distinctness test: the trigger and output differ, but the steps are a mode of the existing pipeline (shared evidence pass instead of fan-out) and apply to any link-anchored ask, not only eligibility. One use case is not enough to split a skill.
- Change made: storm-roles gets an eligibility/fit type, a profile checklist and a role set; storm-research gets provided-sources mode (one-level crawl, language diff, shared evidence, lenses), a docs-connector output rule and a quick path; conversation-agent gets a WebFetch tip; new `action-brief` report format.

## Audit before the first use case (2026-12-18)

Fixed in this pass:
- `storm-research` Stage 2 said agents append to a shared `claims.jsonl` via `templates/claim.md`, which does not exist and contradicts the per-agent `claims-<perspective>.jsonl` rule in `templates/conversation-agent.md`. Now points at the per-agent files.
- `storm-learn` asks for `report.format: learning-guide`, which `config.md` did not list. Listed, with a pointer to the storm-learn template.
- `scripts/build-zips.sh` hard-coded three skill names; it now packages every folder with a `SKILL.md`, so new skills are not forgotten.
- `storm-roles` routing now reads this file's table, so adding a skill does not require editing storm-roles.

Noted, not changed (waiting for a use case to show whether it matters):
- Example `claims.jsonl` files cite local `/tmp/...` and `/home/...` paths as URLs. Readers cannot open them. A future run that cites local files should record a repo-relative path instead.
- No skill takes a document or artifact as its main input; `storm-roles` reads context but always ends in a web-research report.
- No way to update a previous run; each run starts from zero (roadmap item).
- No independent "try to refute" verification (roadmap item).
- Cost and time per run are still unmeasured. Log them in each use-case entry.
