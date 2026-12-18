---
name: storm-roles
description: Reads the current situation or context (the user's request, open files, repo, conversation, documents) and decides which expert roles should examine it, then runs storm-research with those roles as its perspectives to produce a cited report. Use when the user describes a situation, decision, problem or project and wants a multi-expert analysis or report, without specifying who should weigh in.
---

# storm-roles

Front door for `storm-research`. It answers: "Given THIS situation, who should be in the room?" and then makes them do the research.

## Step 1 - Read the situation (do not skip)
Gather context before choosing anyone: the user's message; relevant files/repo/README if a working directory is in play; earlier conversation; any documents or links given. Write `situation.md` (from `templates/situation.md`) capturing:
- **Type**: decision | eligibility/fit check (does THIS person qualify for or fit these specific options?) | diagnosis/problem | landscape/overview | risk review | plan/strategy | due diligence | learning
- **Domain(s)** and **stakes** (reversibility, money, safety, legal exposure)
- **Stakeholders** and who is affected
- **Known facts vs. assumptions vs. unknowns**
- **Deliverable** the user needs and **freshness** needed
If a critical fact is missing and cannot be inferred, ask at most 2 questions; otherwise proceed and state assumptions.
- **Provided sources:** if the user gave links or files, list them; they go to `storm-research` as `provided_sources`.
- **Person-specific asks** (eligibility/fit, applications, "is this right for me"): fill the profile checklist in `templates/situation.md` from what the user already said. Ask for the missing items that decide eligibility in ONE message, then proceed while waiting, stating each gap as an assumption. Facts that arrive later update the profile and the fit verdicts.

## Step 1b - Route to a sibling skill when one fits better
Check the routing table in the repo's `LOOP.md` (skills added after this file was written are listed there). Today:
- **learning** (user wants to understand/study a subject or course, or asks for visual/at-my-level explanations): hand off to `storm-learn`. It calibrates the learner's level, picks teaching roles, grounds content via `storm-research`, and builds a visual-first guide. Do not produce a decision-style report for learning requests.
- Everything else stays here.

## Step 2 - Select roles
Use `references/role-library.md`. Method:
1. Map the situation type + domains to candidate roles (library has per-situation starter sets).
2. Add **situation-specific roles** the library lacks (e.g. "regulator for <jurisdiction>", "maintainer of <the project in the repo>").
3. Score each candidate 0-3 on: *relevance to the goal*, *distinct viewpoint (not redundant with another pick)*, *likelihood of surfacing an unknown unknown*. Keep the top `N` (default 5; 3 for quick, 7 for deep).
4. Enforce composition rules: at least one **Skeptic/Red-team**, one **End-user/Affected party**, one **Domain expert closest to the core problem**; include a **Generalist/Synthesizer** last. No two roles with the same incentive and the same lens.
5. For each role write: *mandate, what they care about, what they'd doubt, 3 seed questions*. Save `roster.md` (from `templates/roster.md`) and show the user the roster in one compact table with a one-line justification each. Do not wait for approval unless the user asked to approve; they can reply with changes.

## Step 3 - Run STORM with the roster
Invoke the `storm-research` skill with `topic` = the situation's core question, `goal` = deliverable, `perspectives` = the roster (each role -> one perspective; seed questions become the asker's first questions). Pass `provided_sources` and the profile when present. Pass depth based on stakes: high stakes or irreversible -> `deep`; a few provided sources -> `quick`; otherwise `standard`. For eligibility/fit checks use `report.format: action-brief`.

## Step 4 - Deliver
Return the `storm-research` report plus a short "Who looked at this and why" header listing roles and any role that returned thin evidence. Offer: re-run with different roles, deepen one role, or switch report format.

## Rules
- Roles are *lenses*, not personas to roleplay theatrically; every claim still needs a retrieved source.
- Never pick roles only because they agree with the user's framing; the skeptic and an affected party are mandatory.
- State which role choices were judgment calls.
