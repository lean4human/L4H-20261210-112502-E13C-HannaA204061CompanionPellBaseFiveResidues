import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.NumberTheory.Padics.MahlerBasis

open scoped Classical

abbrev a204061Q5 := @Padic 5 ⟨Nat.prime_five⟩
abbrev a204061Z5 := @PadicInt 5 ⟨Nat.prime_five⟩

/-- OEIS A001333, the companion Pell numbers divided by two. -/
def a204061Pell : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * a204061Pell (n + 1) + a204061Pell n

/-- Coefficients of the formal exponential defining OEIS A204061. -/
noncomputable def a204061Coeff (n : ℕ) : a204061Q5 :=
  PowerSeries.coeff n ((PowerSeries.exp a204061Q5).subst
    (PowerSeries.mk fun k => if k = 0 then 0 else ((a204061Pell k : a204061Q5) ^ 2) / k))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ z : a204061Z5, (z : a204061Q5) = a204061Coeff n ∧
    (@PadicInt.toZMod 5 ⟨Nat.prime_five⟩ z) =
      (if 2 ∈ Nat.digits 5 n then (0 : ZMod 5) else 1)
