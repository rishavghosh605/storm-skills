# Calibration question bank

## Opening (one message, max 4 questions)
1. What do you want to be able to DO after this (build, pass, decide, just understand)?
2. Background in one line? (job/field, programming, math you're comfortable with)
3. Quick check (pick letters): {2-3 probes below for the subject}
4. Format: mostly diagrams (default) - want interactive sliders / code examples / both?

## Probe patterns
- Prerequisite probe: one concrete micro-question per prerequisite with 3 options + "not sure". "Not sure" = missing.
- Self-rating is unreliable; prefer probes.

## Example: Optimization (for an engineer with general math)
- A. d/dx of x^2 is: (a) x  (b) 2x  (c) x^2/2  (d) not sure
- B. The gradient of f(x,y) points: (a) toward the minimum (b) toward steepest increase (c) along the contour line (d) not sure
- C. Which matrix property makes a quadratic bowl-shaped (convex)? (a) symmetric (b) positive definite (c) invertible (d) not sure
- D. Have you used gradient descent / an optimizer library before? (never / used, did not tune / tuned)
Interpretation: A wrong -> patch calculus basics. B wrong -> teach gradient with a hill picture first. C wrong -> teach convexity visually before Hessians. D "never" -> start from "why optimize" with a loss curve.

## Example: Data structures/algorithms, statistics, linear algebra
Write 3 probes the same way: one definition check, one apply-it check, one "what happens if" check.

## Calibration output (profile.md)
goal / background / per-prerequisite level (solid|shaky|missing) / analogies that work / format / time budget
