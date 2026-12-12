import Mathlib

def wishpool_target_prop : Prop :=
  let prime : ℕ → ℕ := fun n => Nat.nth Nat.Prime (n - 1)
  let initialProduct : ℕ → ℕ → ℚ := fun n k =>
    (Finset.range k).prod fun i =>
      (prime (n + i) : ℚ) / ((prime (n + i) : ℚ) - 1)
  let crossesTwo : ℕ → ℕ → Prop := fun n k =>
    0 < k ∧ initialProduct n (k - 1) < 2 ∧ 2 < initialProduct n k
  let previousGap : ℕ → ℤ := fun n => (prime n : ℤ) - (prime (n - 1) : ℤ)
  ∀ bound : ℕ, ∃ n : ℕ,
    3 ≤ n ∧ bound ≤ n ∧
    (∀ j : ℕ, 2 ≤ j → j < n → previousGap j < previousGap n) ∧
    ∃ aPrev aCurr aNext : ℕ,
      crossesTwo (n - 1) aPrev ∧ crossesTwo n aCurr ∧ crossesTwo (n + 1) aNext ∧
      0 < (aNext : ℤ) + (aPrev : ℤ) - 2 * (aCurr : ℤ)
