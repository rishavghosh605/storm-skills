# Situation
- Type: decision (adopt/build/choose tooling)
- Core question: Which approach should a Claude Code user adopt for multi-perspective, cited research reports: (A) the custom storm-skills (storm-research + storm-roles) built in this session, (B) coolTheWorld/stanford-oval-storm-skills (unofficial native STORM port), or (C) jordan-gibbs/hyperresearch (deep-research harness)?
- Domain: LLM agent tooling, research-report quality, plugin supply-chain security
- Stakes: low money, moderate trust risk (reports may inform decisions; third-party prompt-only plugins can change agent behavior)
- Stakeholders: the user (power user, non-specialist in STORM internals), anyone relying on the reports
- Known facts: B has 4 stars, Apache-2.0, last push 2026-08-15, slash-only, has resume + perspective gate. C has 5,350 stars, MIT, adversarial critics + cite-check, 1.5-2.5h per full run, hosted option exists. A is untested, has context->roles step and claim audit.
- Assumptions: user wants reports for real decisions, values cited accuracy over speed.
- Unknowns: real-world report quality of each; maintenance outlook; cost per run.
- Deliverable: recommendation memo. Freshness: current (2026).
