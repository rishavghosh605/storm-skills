# Misconception Hunter (examiner) - optimization misconceptions

Sources opened (abstract pages; PDF fetches returned binary, other hosts not resolvable):
- S1 https://arxiv.org/abs/1406.2572 (Dauphin et al., saddle point problem)
- S2 https://arxiv.org/abs/1611.06310 (Local minima in training of neural networks)
- S3 https://arxiv.org/abs/1602.07320 (Lipton, Stuck in a What?)
- S4 https://arxiv.org/abs/1812.06486 (Non-attracting regions of local minima)
- S5 https://arxiv.org/abs/2412.11773 (Unified theory of GD under generalized smoothness)

## Turn 1
**Asker:** "Neural nets get stuck in local minima" - is that the right account of why training stalls?
**Expert:** Partly outdated.
- S1: the real difficulty is saddle points, not local minima; saddles are surrounded by plateaus that slow learning and can look like a minimum. (C-misconceptions-1, -2)
- S3: apparent convergence of loss need not mean arriving at a critical point; it can be large movements through flat regions. Also error surfaces are non-convex even locally. (C-misconceptions-3, -4)
- Counter-caution, so "no bad local minima" is also folklore: S2 constructs counterexamples with finite datasets; S4 shows suboptimal local minima exist (degenerate) yet lie in connected sets escapable by a non-increasing path. (C-misconceptions-5, -6)

## Turn 2
**Asker:** What are the exact step-size / conditioning traps (e.g. "learning rate just needs to be small", "convex => GD always works") and Lagrange multiplier traps?
**Expert:** Not found in opened pages. Search snippets mentioned 1/L vs 2/L step ranges and condition number kappa = L/mu, but lecture-note hosts (cmu.edu, mit.edu) were unreachable, so nothing is claimed. Only S5 opened: classical GD step size 1/L arises from minimizing the quadratic upper bound under L-smoothness (C-misconceptions-7). Lagrange multiplier misconceptions: not found.

## Ledger
- answered: local-minima folklore vs saddles/plateaus; bad minima do exist in constructed cases
- open: exact safe step-size range (1/L vs <2/L) and divergence example; ill-conditioning/condition number effect on rate; convex-but-not-strongly-convex rate; Lagrange multiplier stationarity not implying optimum, constraint qualification, sign/interpretation of multiplier
- contradicted: "no bad local minima" (S2, S4) vs "local minima are not the issue" (S1) - reconcile as: bad minima can exist, but saddles/plateaus are the commonly cited practical obstacle
- Turns run: 2 (turn 2 yielded 1 weak claim)
