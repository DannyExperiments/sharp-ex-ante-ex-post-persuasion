# Discounted binary pooling

For any finite binary tree with rational branch weights in [0,1], the utility at the recursively pooled root dominates the recursively depth-discounted leaf score under the two-point utility inequality.

The type of posteriors and its mixing operation are arbitrary. Averaging over leaf assignments, the sharp factor, extremizers and the optimal signaling argument remain in the manuscript.

[Lean source](Q489Discount.lean) · [Mathematical source](../paper/manuscript.tex) · [Expected axiom report](expected-axioms.txt)

Replay from this directory with Lean 4.30.0 and its standard library.

```sh
lean -DwarningAsError=true Q489Discount.lean > axioms.actual
diff -u expected-axioms.txt axioms.actual
```
