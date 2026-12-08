import Mathlib.Data.Multiset.Interval

/-- Two copies of each positive integer below n, and one copy of n. -/
def ChuSchreierMultisetItemThree.ground (n : ℕ) : Multiset ℕ :=
  ((Finset.Icc 1 (n - 1)).val.bind fun i => Multiset.replicate 2 i) + {n}

/-- Distinct submultisets containing n whose size is at most four times their minimum. -/
def ChuSchreierMultisetItemThree.family (n : ℕ) : Finset (Multiset ℕ) :=
  (ground n).powerset.toFinset.filter fun F =>
    ∃ h : n ∈ F, F.card ≤ 4 * F.toFinset.min' ⟨n, Multiset.mem_toFinset.2 h⟩

/-- The counts at positive indices, cast to integers for the signed recurrence. -/
def ChuSchreierMultisetItemThree.a (n : ℕ) : ℤ := (family n).card

open ChuSchreierMultisetItemThree in
def wishpool_target_prop : Prop :=
  a 1 = 1 ∧ a 2 = 3 ∧ a 3 = 8 ∧ a 4 = 18 ∧ a 5 = 41 ∧
  ∀ n : ℕ, 6 ≤ n →
    a n = 3 * a (n - 1) - 3 * a (n - 2) + 3 * a (n - 3) + 2 * a (n - 4) + a (n - 5)
