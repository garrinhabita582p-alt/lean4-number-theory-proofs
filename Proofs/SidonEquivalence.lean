import Mathlib.Data.Finset.Basic

/-!
# Equivalence of Sum and Difference Definitions for Sidon Sets (`B₂` Sequences)

For any finite set `A ⊆ ℕ`, unique unordered pairwise sums (`a + b = c + d → {a, b} = {c, d}` as multisets)
is equivalent to unique nonzero pairwise differences (`a - b = c - d → a ≠ b → c ≠ d → a = c ∧ b = d`).
-/

theorem SidonSumDiffEquiv :
    ∀ A : Finset ℕ,
      (∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, ∀ d ∈ A, a + b = c + d →
        Multiset.ofList [a, b] = Multiset.ofList [c, d]) ↔
      (∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, ∀ d ∈ A,
        ((a : ℤ) - (b : ℤ)) = ((c : ℤ) - (d : ℤ)) → a ≠ b → c ≠ d → a = c ∧ b = d) := by
  intro A
  constructor
  · intro h1 a ha b hb c hc d hd hdiff hab _
    have hsum : a + d = c + b := by omega
    have hm := h1 a ha d hd c hc b hb hsum
    have hmem : a ∈ Multiset.ofList [a, d] := by simp
    rw [hm] at hmem
    have hor : a = c ∨ a = b := by simpa using hmem
    rcases hor with rfl | rfl
    · exact ⟨rfl, by omega⟩
    · exact absurd rfl hab
  · intro h2 a ha b hb c hc d hd hsum
    by_cases hac : a = c
    · have hbd : b = d := by omega
      rw [hac, hbd]
    · have hdb : d ≠ b := by omega
      have hdiff : ((a : ℤ) - (c : ℤ)) = ((d : ℤ) - (b : ℤ)) := by omega
      obtain ⟨had, hcb⟩ := h2 a ha c hc d hd b hb hdiff hac hdb
      rw [had, hcb.symm]
      exact Multiset.coe_eq_coe.mpr (List.Perm.swap c d [])
