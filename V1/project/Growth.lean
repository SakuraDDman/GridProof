import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
open Filter Topology Real
namespace Growth

noncomputable def rho : ℝ := (3 + 2 * Real.sqrt 2 : ℝ) ^ (1/5 : ℝ)

theorem factor {c r : ℝ} (hc : 0 < c) (hr : 0 < r) (k : ℕ) :
    Tendsto (fun n : ℕ => (c * (n : ℝ)^k * r^n) ^ (1/(n : ℝ))) atTop (𝓝 r) := by
  have a : Tendsto (fun n : ℕ => c ^ (1/(n:ℝ))) atTop (𝓝 1) := by
    simp_rw [Real.rpow_def_of_pos hc]
    simpa using (tendsto_const_nhds (x := Real.log c) |>.mul
      (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ))).rexp
  have b : Tendsto (fun n : ℕ => (n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 1) :=
    tendsto_rpow_div.comp tendsto_natCast_atTop_atTop
  have d : Tendsto (fun n : ℕ => c ^ (1/(n:ℝ)) * ((n:ℝ) ^ (1/(n:ℝ)))^k * r)
      atTop (𝓝 r) := by
    simpa using (a.mul (b.pow k)).mul (tendsto_const_nhds (x := r))
  apply d.congr'
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  have hn' : (0:ℝ) < n := by exact_mod_cast hn
  rw [Real.mul_rpow (by positivity) (by positivity), Real.mul_rpow hc.le (by positivity),
      ← Real.rpow_natCast_mul hr.le, mul_one_div_cancel hn'.ne', Real.rpow_one,
      ← Real.rpow_natCast_mul hn'.le, mul_comm (k:ℝ), Real.rpow_mul_natCast hn'.le]

theorem squeeze (A : ℕ → ℕ) {c C : ℝ} (hc : 0 < c) (hC : 0 < C) (j k : ℕ)
    (bounds : ∀ᶠ (n : ℕ) in atTop, c * (n:ℝ)^j * rho^n ≤ (A n:ℝ) ∧
      (A n:ℝ) ≤ C * (n:ℝ)^k * rho^n) :
    Tendsto (fun n : ℕ => (A n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 rho) := by
  have pos : 0 < rho := by unfold rho; positivity
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' (factor hc pos j) (factor hC pos k)
  · filter_upwards [bounds] with n h
    exact Real.rpow_le_rpow (by positivity) h.1 (by positivity)
  · filter_upwards [bounds] with n h
    exact Real.rpow_le_rpow (by positivity) h.2 (by positivity)
#print axioms factor
#print axioms squeeze
end Growth

