import Mathlib

open Filter

noncomputable def triangleFreeMaxChromatic (n : ℕ) : ℕ :=
  sSup {k | ∃ G : SimpleGraph (Fin n), G.CliqueFree 3 ∧ G.chromaticNumber = k}

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ᶠ n : ℕ in atTop, c * Real.sqrt (n : ℝ) < (triangleFreeMaxChromatic n : ℝ)
