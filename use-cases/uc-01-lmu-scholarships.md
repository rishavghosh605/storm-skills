# Storm skills feedback: use case 1, scholarship report for an LMU master's student

**Ask:** "give me a report on [two scholarship URLs], I am a master's student at LMU." User profile arrived in two follow-up messages mid-run (nationality, programme, semester, referees, volunteering).
**Output:** a Claude Doc report (bottom line, profile/assumptions, comparison table, 2027 calendar, per-scholarship detail, checklist, disagreements/confidence, 13 sources).

## What worked
- **Preflight rule (storm-research)** paid off immediately: curl to lmu.de and hans-rudolf-stiftung.de was proxy-blocked, while WebFetch worked. Without the preflight the run could have silently produced zero claims.
- **Citation discipline** (fetched pages only, tiering, snippets never cited) gave a clean primary/third-party split. Third-party listings (myStipendium) were used only to fill gaps and labelled as such.
- **"Where perspectives disagree" + "Confidence & gaps"** sections were genuinely useful here: they surfaced real source conflicts (7 vs 8 March deadline on LMU's German vs English page; EUR 100-350 vs 200-350 on two Hans-Rudolf pages; BESUD deadline).
- **The skeptic lens** found the most valuable insight: SIST excludes anyone with "other funding from any source", which may collide with a Hans-Rudolf grant. A plain summary would have missed it.

## What worked poorly / gaps
1. **Wrong situation type.** storm-roles has no type for "personal eligibility / fit check against specific documents". The closest (decision / due diligence) push towards a generic landscape report. This use case is *document-anchored and person-specific*: the user's profile is the key input, and the sources are mostly given.
2. **Subagent fan-out is overkill for link-anchored asks.** Two sites + ~10 sub-pages/PDFs. Five parallel perspective agents would each re-fetch the same pages. I ran the lanes inline instead (one fetch pass, lenses applied to the same evidence). The skill should have a "provided-sources mode": fetch the given pages + their sub-pages once into a shared evidence file, then apply roles as lenses, with web search only for gaps.
3. **No step to crawl sub-pages/PDFs of given links.** The real facts (amounts, income caps, documents) lived in linked PDFs and sub-pages, not the landing pages. Add an explicit "follow links one level from provided URLs, prioritising PDFs and pages named eligibility/selection/application/FAQ" step.
4. **No user-profile intake.** storm-roles allows at most 2 questions but has no notion of a *profile checklist* (nationality, degree, semester, income, language level, prior funding) for eligibility-type tasks. The profile arrived piecemeal; a template would let the skill ask once, up front, or state assumptions explicitly (which I did by hand in a "Your profile and assumptions" section).
5. **Report template is wiki-shaped.** For this use case the right shape was: bottom line + do-first actions, a fit table (option x amount x deadline x fit), a dated calendar, a checklist. Suggest a `report.format: eligibility` (or `action-brief`) template.
6. **Output target mismatch.** storm-research writes `report.md` to a workdir; the environment wanted a Claude Doc filled section by section. The skill should say "if a docs connector is present, write the report there, one section per call" rather than assuming a markdown file.
7. **Multilingual sources.** Hans-Rudolf is German-only; LMU has German and English pages that disagree. Add a rule: when a source exists in two languages, fetch both and diff key facts (dates, amounts).
8. **WebFetch summariser loses detail.** Asking for "verbatim" content still returns summaries; useful practice was asking targeted questions (e.g. "list hrefs to PDFs", "exact deadline text"). Worth noting in conversation-agent.md.
9. **Roster ceremony is heavy for small asks.** Writing situation.md / roster.md / claims.jsonl for a 2-source task added little. Consider a `quick` path that keeps the lenses and the audit table but skips the file ceremony.

## Lenses actually used (inline)
Eligibility analyst (domain expert), International student/affected party, Skeptic (conflicts, fine print, income caps), Deadline/timeline planner, Synthesizer.

## Follow-ups the person asked after delivery (added 2026-12-18)
- "Put the information in a neat, simple dashboard." The report was a long doc; the person wanted an at-a-glance view (fit table, amounts, deadlines). Gap: action-brief had no glance view.
- "What's that called? What is the difference between the completion [scholarship] and this thing? If I take the completion, do I have to finish within one more year?" Gap: the report used programme names and terms without explaining them or the conditions attached (duration, what happens if you don't finish).
