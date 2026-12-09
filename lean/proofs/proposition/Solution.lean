-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

open ChuSchreierMultisetItemThree

private theorem itemThree_count_eq (n : ℕ) :
    a n =
      ((D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo.family 2 1 4 n).card : ℤ) := by
  simp only [a, family, ground,
    D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo.family,
    D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo.ground, one_mul]

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  intro n hn
  simpa only [itemThree_count_eq] using
    D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo.item3_positive n hn
