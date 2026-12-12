import Mathlib

def wishpool_target_prop : Prop :=
  let K (n : ℕ) : ℚ :=
    let m : ℕ := 2 ^ n + 1
    Finset.sum (Nat.divisors m) (fun d : ℕ => (d : ℚ)) / (m : ℚ)
  ∀ n : ℕ, 0 < n →
    (∀ i : ℕ, 0 < i → i < n → K i < K n) →
    Odd n
