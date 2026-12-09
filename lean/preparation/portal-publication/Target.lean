import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.NumberTheory.Real.GoldenRatio

open scoped Pointwise

/-- O’Bryant’s Conjecture 2 in arXiv:2411.08139v2, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ A : Finset ℕ, (∀ a ∈ A, 0 < a) → 2 ≤ A.card →
    (A.card : ℝ) ^ Real.goldenRatio ≤ ((A + A).card : ℝ) + ((A * A).card : ℝ)
