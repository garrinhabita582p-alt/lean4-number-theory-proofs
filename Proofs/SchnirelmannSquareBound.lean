import Mathlib.Combinatorics.Schnirelmann
import Mathlib.Data.Nat.Sqrt

/-!
# Schnirelmann Density Upper Bound for Squares

For every `n ≥ 1`, the Schnirelmann density of the set of natural squares is bounded above
by `(⌊√n⌋ + 1) / n`.
-/

theorem SchnirelmannDensitySquaresLe : (by
    classical
    exact ∀ n : ℕ, 1 ≤ n →
      schnirelmannDensity {k : ℕ | IsSquare k} ≤ ((Nat.sqrt n + 1 : ℕ) : ℝ) / (n : ℝ)) := by
  intro n hn
  refine (schnirelmannDensity_le_div (n := n) (by omega)).trans ?_
  refine div_le_div_of_nonneg_right (Nat.cast_le.mpr ?_) (Nat.cast_nonneg n)
  have hS : ((Finset.range (Nat.sqrt n + 1)).image (fun r => r * r)).card ≤ Nat.sqrt n + 1 :=
    Finset.card_image_le.trans_eq (Finset.card_range (Nat.sqrt n + 1))
  refine (Finset.card_le_card ?_).trans hS
  intro a ha
  rw [Finset.mem_filter] at ha
  rcases ha with ⟨ha_ioc, ha_sq⟩
  rcases ha_sq with ⟨r, rfl⟩
  have hle : r * r ≤ n := (Finset.mem_Ioc.mp ha_ioc).2
  have hr : r ≤ Nat.sqrt n := Nat.le_sqrt.mpr hle
  exact Finset.mem_image.mpr ⟨r, Finset.mem_range.mpr (by omega), rfl⟩
