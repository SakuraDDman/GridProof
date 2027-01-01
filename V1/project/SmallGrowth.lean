import RootFromWeight
import SmallBoard
namespace RectangleAudit.Small
theorem pell_eval (k : Nat) :
    Growth.rho^(5*k) = ((pell k).1:ℝ) + Real.sqrt 2 * ((pell k).2:ℝ) := by
  have sq := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  induction k with
  | zero => simp [pell]
  | succ k ih =>
    have base : Growth.rho^5 = 3+2*Real.sqrt 2 := by
      have h := rho_five 1
      rw [Nat.mul_one,pow_one] at h
      rw [h]
      nlinarith
    rw [Nat.mul_succ,pow_add,ih,base,pell]
    dsimp
    push_cast
    linear_combination 2*((pell k).2:ℝ)*sq

theorem pell_order (k : Nat) : (pell k).2 ≤ (pell k).1 := by
  cases k with
  | zero => decide
  | succ k => rw [pell]; dsimp; omega

theorem light_lower (m n : Nat) (hm : m=11 ∨ m=12) (hn : 33 ≤ n) :
    (1/(72*Growth.rho^33))*Growth.rho^n ≤ ((light m n).card:ℝ) := by
  obtain ⟨k,u,v⟩ := many_boards m n hm hn
  have p := Entropy.rho_pos
  have a : ((pell k).1:ℝ) ≤ 24*((light m n).card:ℝ) := by exact_mod_cast v
  have b : ((pell k).2:ℝ) ≤ ((pell k).1:ℝ) := by exact_mod_cast pell_order k
  have c : Real.sqrt 2 ≤ 2 := by norm_num [Real.sqrt_le_iff]
  have d : Growth.rho^(5*k) ≤ 72*((light m n).card:ℝ) := by
    rw [pell_eval]
    linarith [mul_le_mul_of_nonneg_right c (Nat.cast_nonneg (α:=ℝ) (pell k).2)]
  rw [div_mul_eq_mul_div,one_mul,div_le_iff₀ (by positivity)]
  calc
    _ ≤ Growth.rho^(5*k+33) := pow_le_pow_right₀ rho_ge u
    _ ≤ _ := by
      rw [pow_add]
      exact (mul_le_mul_of_nonneg_right d (by positivity : 0 ≤ Growth.rho^33)).trans
        (le_of_eq (by ring))

theorem small_lower (m n : Nat) (hm : m=11 ∨ m=12) (hn : 4426 ≤ n) (P : Price m) :
    (1/(72*Growth.rho^33))*Growth.rho^n ≤ (A m 0 n:ℝ) := by
  rw [← optimal_count m n hm hn P]
  exact light_lower m n hm (by omega)
#print axioms light_lower
#print axioms small_lower
end RectangleAudit.Small

