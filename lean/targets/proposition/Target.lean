import Mathlib

open PowerSeries

noncomputable def oeisA338193Primitive (S : PowerSeries ℚ) : PowerSeries ℚ :=
  mk (fun n => if n = 0 then 0 else coeff (n - 1) S / n)

def oeisA338193IntegralEquation (S : PowerSeries ℚ) : Prop :=
  constantCoeff S = 1 ∧
    S = 1 + oeisA338193Primitive
      (PowerSeries.derivative (R := ℚ) (X * S⁻¹) *
        (PowerSeries.derivative (R := ℚ) (X * (S ^ 2)⁻¹))⁻¹)

def oeisA338193Recurrence : ℕ → ℕ → ℕ
  | _, 0 => 1
  | 0, m + 1 => oeisA338193Recurrence 0 m + (m + 1) * oeisA338193Recurrence 1 m
  | j + 1, m + 1 =>
    oeisA338193Recurrence j (m + 1) +
      (m + 1) * (oeisA338193Recurrence (j + 1) m + oeisA338193Recurrence (j + 2) m)
termination_by j m => (m, j)

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℚ, oeisA338193IntegralEquation A →
    ∀ n : ℕ, 1 ≤ n →
      (n.factorial : ℚ) * PowerSeries.coeff n A = (oeisA338193Recurrence 0 (n - 1) : ℚ)
