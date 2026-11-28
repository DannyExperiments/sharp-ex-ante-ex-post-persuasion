# Claims and evidence

| Claim | Evidence |
| --- | --- |
| The universal factor is (m+1)/A₍ₘ₊₁₎ | [Theorem 1 and pooling argument](paper/manuscript.pdf) |
| Coordinate caps and discounted tree utility attain the factor | [Sharpness construction](paper/manuscript.pdf) |
| Balanced trees or combs give the exact Aₙ | [Closed forms and coding attribution](paper/manuscript.pdf) |
| The same constant is the Lipschitz supremum | [Smoothing proof](proof/lipschitz-supremum.md) |
| Finite exact tests reproduce the formulas and worked example | [Recorded replay](verification/results/replay.txt) |

## Partial Lean verification

For any finite binary tree with rational branch weights in [0,1], the utility at the recursively pooled root dominates the recursively depth-discounted leaf score under the two-point utility inequality. [Scope, source and replay](formalization/README.md)
