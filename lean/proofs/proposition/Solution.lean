-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.CompanionPellExpBaseFiveResidue

open D5.S1.Recurrence.PellCompanionGcd (Q)
open D5.S1.Recurrence.Invariants.CompanionPellExpBaseFiveResidue (a result)

/-- The target recurrence agrees with the pinned companion Pell sequence. -/
private theorem a204061_pell_eq : ∀ n : ℕ, a204061Pell n = Q n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
      simp only [a204061Pell, Q, a204061_pell_eq (n + 1), a204061_pell_eq n]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have hpell : a204061Pell = Q := funext a204061_pell_eq
  simpa only [a204061Coeff, a, hpell] using result n
