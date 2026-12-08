import Mathlib

open scoped Matrix

/-- The matrix of one letter T^h S over ZMod p. Both alternating coefficients are 1. -/
def pascadiPrimeTwelveStep (p : ℕ) (h : ℤ) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod p) :=
  ⟨!![(h : ZMod p), -1; 1, 0], by simp [Matrix.det_fin_two]⟩

/-- The ordered product in increasing position, with equality tested in SL₂. -/
def pascadiPrimeTwelveWord (p : ℕ) (h : Fin 12 → ℤ) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod p) :=
  (List.ofFn fun i => pascadiPrimeTwelveStep p (h i)).prod

/-- The count uses integer tuples in the common closed interval. -/
noncomputable def pascadiPrimeTwelveCount (p : ℕ) (H : ℝ) : ℕ := by
  classical
  let box := Fintype.piFinset (fun _ : Fin 12 => Finset.Icc (-⌊H⌋ : ℤ) ⌊H⌋)
  exact (box.filter fun h => pascadiPrimeTwelveWord p h = 1).card

/-- The conjectural scale of (6.2) for the twelve-letter count in §2.5. -/
def wishpool_target_prop : Prop :=
  ∀ (B ε : ℝ), 1 ≤ B → 0 < ε →
    ∃ C : ℝ, 0 < C ∧
      ∀ (p : ℕ), p.Prime → ∀ H : ℝ, 1 ≤ H → H ≤ B * (p : ℝ) →
        (pascadiPrimeTwelveCount p H : ℝ) ≤
          C * (p : ℝ) ^ ε * (H ^ (5 : ℕ) + H ^ (12 : ℕ) / (p : ℝ) ^ (3 : ℕ))
