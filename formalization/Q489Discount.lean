import Std
namespace Discount
/-- Branches retain their left conditional probability. -/
inductive Tree (X : Type) where
  | leaf (posterior : X)
  | fork (weight : Rat) (lo : 0 ≤ weight) (hi : weight ≤ 1) (left right : Tree X)
def prior (mix : Rat → X → X → X) : Tree X → X
  | .leaf p => p
  | .fork w _ _ l r => mix w (prior mix l) (prior mix r)
def score (β : Rat) (u : X → Rat) : Tree X → Rat
  | .leaf p => u p
  | .fork w _ _ l r => β * (w * score β u l + (1-w) * score β u r)

theorem discounted_tree (mix : Rat → X → X → X) (u : X → Rat) (β : Rat) (hb : 0 ≤ β)
    (step : ∀ w a b, 0 ≤ w → w ≤ 1 → β * (w * u a + (1-w) * u b) ≤ u (mix w a b))
    (tree : Tree X) : score β u tree ≤ u (prior mix tree) := by
  induction tree with
  | leaf p => simp [score, prior]
  | fork w lo hi l r hl hr =>
    have a := Rat.mul_nonneg lo (show 0 ≤ u (prior mix l) - score β u l by grind)
    have b := Rat.mul_nonneg (show 0 ≤ 1-w by grind) (show 0 ≤ u (prior mix r) - score β u r by grind)
    have c := Rat.mul_nonneg hb (show 0 ≤ (w * u (prior mix l) + (1-w) * u (prior mix r)) -
        (w * score β u l + (1-w) * score β u r) by grind)
    have h := step w (prior mix l) (prior mix r) lo hi
    simp only [score, prior]; grind
#print axioms discounted_tree
end Discount
