import Mathlib

noncomputable def CruxProblem2623.cyclicRatioSum {n : ℕ} [NeZero n]
    (x : ZMod n → ℝ) (k : ℕ) : ℝ :=
  ∑ j : ZMod n,
    (∑ i ∈ Finset.range (k + 1), x (j + (i : ZMod n))) /
      (∑ i ∈ Finset.range (k + 1), x (j + ((i + 1 : ℕ) : ZMod n)))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 2 ≤ n),
    letI : NeZero n := ⟨by omega⟩
    ∀ (x : ZMod n → ℝ),
      (∀ j, 0 < x j) →
      ∀ k : ℕ, k + 2 ≤ n →
        CruxProblem2623.cyclicRatioSum x (k + 1) ≤ CruxProblem2623.cyclicRatioSum x k
