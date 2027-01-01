import MemoPolynomial
namespace RectangleAudit
open Filter Topology
noncomputable section
set_option maxHeartbeats 1800000

theorem quantitative_lower {m n : ℕ} (j : ℕ) (hm : 14 ≤ m) (hn : 15 ≤ n)
    (hj : 2*j+2 ≤ n) (e : G m n = target m n) :
    (1/(4*Growth.rho^19) / ((2:ℝ)^j * j.factorial)) * (n:ℝ)^j * Growth.rho^n ≤
    (A m j n:ℝ) := by
  let k := (n-15)/5
  let H := (Ribbon.words k false).card^2
  have he : H * n^j ≤ 2^j * j.factorial * A m j n := by
    have h := (Counting.binomial_bound n j hj).trans
      (Nat.mul_le_mul_left _ (Nat.choose_le_choose j (show n-2 ≤ n by omega)))
    calc
      _ ≤ H * (2^j * j.factorial * n.choose j) := Nat.mul_le_mul_left _ h
      _ = 2^j * j.factorial * (H * n.choose j) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ (Ribbon.binomial_variants hm hn e j)
  have g : ((Ribbon.words k false).card:ℝ)^2 ≤ (H:ℝ) := by
    unfold H
    exact_mod_cast le_rfl
  have d := (Ribbon.many k).1
  have b : Growth.rho^(5*k) ≤ 4*(H:ℝ) := by
    rw [rho_five]
    have u := pow_le_pow_left₀ (by positivity : 0 ≤ (1+Real.sqrt 2)^k) d 2
    nlinarith
  have q := Entropy.rho_pos
  have hf : (1/(4*Growth.rho^19))*Growth.rho^n ≤ (H:ℝ) := by
    rw [div_mul_eq_mul_div,one_mul,div_le_iff₀ (by positivity)]
    calc
      _ ≤ Growth.rho^(5*k+19) := pow_le_pow_right₀ rho_ge (by unfold k; omega)
      _ ≤ _ := by
        rw [pow_add]
        exact (mul_le_mul_of_nonneg_right b (by positivity : 0 ≤ Growth.rho^19)).trans
          (le_of_eq (by ring))
  have hpos : (0:ℝ) < j.factorial := by exact_mod_cast Nat.factorial_pos j
  have hl : (H:ℝ) * (n:ℝ)^j ≤ (2:ℝ)^j * j.factorial * A m j n := by exact_mod_cast he
  rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity),mul_right_comm,
    mul_comm (A m j n:ℝ)]
  exact (mul_le_mul_of_nonneg_right hf (by positivity)).trans hl

theorem growth_bounds_of_weight (m j : Nat) (hm : 14 ≤ m)
    (hw : ∀ᶠ n : Nat in atTop, G m n = target m n) :
    ∃ c C : ℝ, ∃ k : Nat, 0 < c ∧ 0 < C ∧ ∀ᶠ n : Nat in atTop,
      c*(n:ℝ)^j*Growth.rho^n ≤ (A m j n:ℝ) ∧ (A m j n:ℝ) ≤ C*(n:ℝ)^k*Growth.rho^n := by
  obtain ⟨k,C,hC,h⟩ := countUpper14 m j hm
  have q := Entropy.rho_pos
  have hpos : (0:ℝ) < j.factorial := by exact_mod_cast Nat.factorial_pos j
  refine ⟨1/(4*Growth.rho^19) / ((2:ℝ)^j * j.factorial), C,k,by positivity,hC,?_⟩
  filter_upwards [hw,h,eventually_ge_atTop 15,eventually_ge_atTop (2*j+2)] with n e u hn hj
  exact ⟨quantitative_lower j hm hn hj e,u⟩
#print axioms growth_bounds_of_weight
end
end RectangleAudit
