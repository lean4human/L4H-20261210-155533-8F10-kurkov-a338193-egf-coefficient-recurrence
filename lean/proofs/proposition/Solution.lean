-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Algebraic.SchroderIntegralEGF

open D5.S1.Recurrence.Algebraic.SchroderIntegralEGF

private theorem oeisA338193Recurrence_eq (j m : ℕ) :
    oeisA338193Recurrence j m = f j m := by
  induction m generalizing j with
  | zero => simp only [oeisA338193Recurrence, f]
  | succ m hm =>
    induction j with
    | zero => simp only [oeisA338193Recurrence, f, hm]
    | succ j hj => simp only [oeisA338193Recurrence, f, hm, hj]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro S hS n hn
  change Original S at hS
  have hA : S = A := original_exists_unique.unique hS A_original
  rw [hA, oeisA338193Recurrence_eq]
  exact egf_coeff_eq_f n hn
