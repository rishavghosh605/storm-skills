---
name: storm-learn
description: Visual-first, level-calibrated teaching on any subject or course (e.g. optimization, a math topic, a framework). Asks a few quick questions to find the learner's level, picks teaching roles, grounds the content with storm-research, and produces a diagram-heavy, low-text learning guide with worked examples and check questions. Use when the user says they want to learn, understand, or study something, or asks for it explained "visually" or "at my level".
---

# storm-learn

Teaching mode of the STORM skills. `storm-roles` routes here when the situation type is **learning**. Principle: **less text, more pictures, tuned to what this learner already knows.**

## Step 1 - Calibrate (ask first, briefly)
Ask at most 4 questions in ONE message, then wait. Use `references/calibration-questions.md`. Always cover:
1. **Goal**: why learn this (use at work, exam, curiosity, build something)?
2. **Background**: what they already know (job, languages, math level). Remember known profile facts from the conversation or memory (e.g. software engineer, solid general math) and do not re-ask them; confirm in one line instead.
3. **Probe questions**: 2-3 tiny, concrete prerequisite checks for THIS subject (e.g. for optimization: "what is a derivative of x^2? what does a gradient point toward?"). Answer-by-letter options so it takes 20 seconds. These measure level better than "beginner/intermediate".
4. **Format**: visual-heavy default; ask only if they want interactive widgets, code examples, or printable.
If the user already gave enough, skip to Step 2 and state your assumed level in one line so they can correct it.
Save `profile.md` (template): level per prerequisite (solid / shaky / missing), goal, preferred analogies (e.g. code), time budget.

## Step 2 - Choose teaching roles
From the role set below pick 4-6 (3 for quick). Always include Scaffolder, Visual Designer, Misconception Hunter, and Fact-checker.
| Role | Job |
|---|---|
| Prerequisite Mapper | Dependency graph of ideas; flags what the profile marks shaky/missing and slots a 5-minute patch before it is needed |
| Scaffolder (Teacher) | Orders concepts simplest-first; picks analogies from the learner's world (software, if they are an engineer) |
| Visual Designer | For every concept, chooses the picture: diagram, plot, flow, table, animation or slider (`references/visual-patterns.md`) |
| Worked-Example Author | Small numeric examples, then the same in short code; shows each step, no skipped algebra at the learner's shaky spots |
| Practitioner | Why it matters, where it shows up in real work, rules of thumb |
| Misconception Hunter | Common wrong beliefs and traps, turned into check questions |
| Historian / Intuition Builder | Optional: where the idea came from, to make it stick |
| Fact-checker | Verifies formulas, claims, and citations against retrieved sources |

## Step 3 - Ground it with STORM
Run `storm-research` with `perspectives` = the chosen roles, `goal` = "teach <subject> to <profile summary>", `depth` quick or standard, `report.format: learning-guide`. Roles ask what a learner at this level would trip on; the expert answers only from fetched sources (textbooks, lecture notes, docs). Keep the claims file: formulas and definitions must trace to a source or be derived and checked in a code run.

## Step 4 - Build the guide (visual-first rules)
Output follows `templates/learning-guide.md`. Hard rules:
- **Picture before prose.** Each concept = one visual, then <= 60 words, then a tiny example, then ONE check question. If you wrote a paragraph, replace it with a diagram.
- **Sequence**: map of the whole subject on one page -> concepts in dependency order -> mini-project -> cheat sheet.
- **Level fit**: define a term only if the profile marks it shaky/missing; otherwise use it. Math shown with numbers first, symbols second, code third (for engineers).
- **Active recall**: check questions have answers hidden behind a toggle/reveal; end with a 5-question self-test sorted easy to hard.
- **Interactive where it earns its place**: sliders/plots for anything with a parameter (step size, learning rate, constraint). Build as one self-contained HTML file (inline SVG/JS, no external libs) saved to `workdir/guide.html`; if artifact publishing is available, publish it (call the artifacts guide first) and give the link; also save `guide.md` as fallback.
- Accessibility: no color-only meaning, readable contrast, label axes.
- Cite sources in a footer list; keep derivations checkable.

## Step 5 - Close the loop
Ask 2 questions: which part felt too fast/slow, and which check questions they missed. Update `profile.md` and offer the next module. Offer re-runs with a different level, more code, or more visuals.

## Rules
- Do not teach beyond what the sources and your derivations support; say "not covered" instead of bluffing.
- Never condescend: shaky prerequisites get a short patch, not a lecture.
