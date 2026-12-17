import Mathlib

open MeasureTheory

def wishpool_target_prop : Prop :=
  ∀ (A : ℝ → Set ℝ),
    (∀ x, IsClosed (A x)) →
    (∀ x, volume (A x) < 1) →
    ∃ T : Finset ℝ, T.card = 3 ∧
      ∀ x ∈ T, ∀ y ∈ T, x ≠ y → x ∉ A y
