import Mathlib.Data.ZMod.Basic

/-!
# Twofold Sumset Covering Modulo `2^k` by Units and Prime Divisors

Let `Q(n) ⊆ ℤ/nℤ` denote the union of `(ℤ/nℤ)ˣ` with the residue classes of primes dividing `n`.
For every `k ≥ 1`, `Q(2^k) + Q(2^k) = ℤ/2^kℤ`.
-/

theorem ModTwoPowerUnitPrimeCover :
    let Q : (n : ℕ) → ZMod n → Prop := fun n x =>
      IsUnit x ∨ ∃ p : ℕ, p.Prime ∧ p ∣ n ∧ (p : ZMod n) = x
    ∀ (k : ℕ), 1 ≤ k → ∀ c : ZMod (2 ^ k),
      ∃ x y : ZMod (2 ^ k), Q (2 ^ k) x ∧ Q (2 ^ k) y ∧ x + y = c := by
  dsimp only
  intro k hk c
  have hpos : 0 < k := by omega
  have hk2 : 2 ≤ 2 ^ k := by simpa using Nat.pow_le_pow_right (by omega) hk
  have hdvd2 : 2 ∣ 2 ^ k := dvd_pow_self 2 (by omega)
  haveI : NeZero (2 ^ k) := ⟨by omega⟩
  by_cases h2 : 2 ∣ c.val
  · refine ⟨((c.val + 1 : ℕ) : ZMod (2 ^ k)), -1, ?_, ?_, ?_⟩
    · left
      refine (ZMod.isUnit_natCast_iff_not_dvd_pow Nat.prime_two hpos).mpr ?_
      rcases h2 with ⟨t, ht⟩
      rintro ⟨u, hu⟩
      omega
    · left
      exact isUnit_one.neg
    · rw [Nat.cast_add, ZMod.natCast_zmod_val, Nat.cast_one, add_neg_cancel_right]
  · refine ⟨((c.val + 2 ^ k - 2 : ℕ) : ZMod (2 ^ k)), ((2 : ℕ) : ZMod (2 ^ k)), ?_, ?_, ?_⟩
    · left
      refine (ZMod.isUnit_natCast_iff_not_dvd_pow Nat.prime_two hpos).mpr ?_
      rcases hdvd2 with ⟨t, ht⟩
      rintro ⟨u, hu⟩
      exact h2 ⟨u + 1 - t, by omega⟩
    · right
      exact ⟨2, Nat.prime_two, hdvd2, rfl⟩
    · have hm : c.val + 2 ^ k - 2 + 2 = c.val + 2 ^ k := by omega
      rw [← Nat.cast_add, hm, Nat.cast_add, ZMod.natCast_zmod_val, ZMod.natCast_self, add_zero]
