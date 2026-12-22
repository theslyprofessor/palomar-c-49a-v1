module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Lower bound `1571689857342118635 / 10^18` for the Erdos-Szemeredi 3-sunflower-free capacity (`C_49a`)

Constant `49a` of the optimization constants collection (`teorth/optimizationproblems`) is the
3-sunflower-free capacity

  C_49 = limsup_{n -> infinity} (maxSunflowerFree n)^(1/n),

where `maxSunflowerFree n` is the maximum cardinality of a family `F` of subsets of `Fin n`
containing no three distinct sets `A, B, C` with `A ∩ B = A ∩ C = B ∩ C`.

This challenge defines `IsThreeSunflower`, `IsThreeSunflowerFree`, `maxSunflowerFree`,
`sunflowerCapacity`, and `recordBound = 1571689857342118635 / 10^18 = 1.571689857342118635`,
and states the single compared theorem `C49aSunflower.c49a_sunflower_lower_bound` asserting
both `recordBound < sunflowerCapacity` and the eventual exponential lower bound
`∀ᶠ n in Filter.atTop, recordBound ^ n < (maxSunflowerFree n : ℝ)`.
-/

@[expose] public section

namespace C49aSunflower

def IsThreeSunflower {n : ℕ} (A B C : Finset (Fin n)) : Prop :=
  A ≠ B ∧ A ≠ C ∧ B ≠ C ∧ A ∩ B = A ∩ C ∧ A ∩ B = B ∩ C

def IsThreeSunflowerFree {n : ℕ} (F : Finset (Finset (Fin n))) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, ∀ C ∈ F, ¬ IsThreeSunflower A B C

noncomputable def maxSunflowerFree (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ F : Finset (Finset (Fin n)), IsThreeSunflowerFree F ∧ F.card = k}

noncomputable def sunflowerCapacity : ℝ :=
  Filter.limsup (fun n : ℕ => (maxSunflowerFree n : ℝ) ^ ((n : ℝ)⁻¹)) Filter.atTop

noncomputable def recordBound : ℝ :=
  (1571689857342118635 : ℝ) / (10 ^ 18 : ℝ)

theorem c49a_sunflower_lower_bound :
    recordBound < sunflowerCapacity ∧
    ∀ᶠ n : ℕ in Filter.atTop, recordBound ^ n < (maxSunflowerFree n : ℝ) := by
  sorry

end C49aSunflower
