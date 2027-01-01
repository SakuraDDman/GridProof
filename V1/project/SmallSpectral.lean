import SmallGraph11
import SmallGraph12
import RootFromWeight
namespace RectangleAudit.Small
noncomputable section
open StripGeneral.Rectangle
variable {m : Nat}

def Graph.base (D : Graph m) (k : Nat) (i : Idx) :=
  (D.iter D.x k i : ℝ) + Real.sqrt 2 * D.iter D.y k i

def Graph.mass (D : Graph m) (i : Idx) :=
  Growth.rho^4*D.base 0 i + Growth.rho^3*D.base 1 i +
  Growth.rho^2*D.base 2 i + Growth.rho*D.base 3 i + D.base 4 i

theorem Graph.base_pos (D : Graph m) (k : Nat) (i : Idx) : 0 ≤ D.base k i := by
  unfold Graph.base
  positivity
theorem Graph.unit {D : Graph m} (h : D.weights) (i : Idx) : 1 ≤ D.mass i := by
  have a : 1 ≤ (D.x i : ℝ) := by exact_mod_cast (h i).1
  have b : 1 ≤ D.base 0 i := by
    simp only [base,iter]
    exact le_add_of_le_of_nonneg a (by positivity)
  have p := Entropy.rho_pos
  have q := one_le_mul_of_one_le_of_one_le (one_le_pow₀ rho_ge (n:=4)) b
  unfold mass
  linarith [mul_nonneg (pow_nonneg p.le 3) (D.base_pos 1 i),
    mul_nonneg (pow_nonneg p.le 2) (D.base_pos 2 i),mul_nonneg p.le (D.base_pos 3 i),D.base_pos 4 i]

theorem Graph.five {D : Graph m} (h : D.weights) (i : Idx) :
    D.base 5 i ≤ Growth.rho^5 * D.base 0 i := by
  have r := rho_five 1
  rw [Nat.mul_one,pow_one] at r
  have sq := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  have r5 : Growth.rho^5 = 3 + 2*Real.sqrt 2 := by rw [r]; nlinarith
  obtain ⟨_,a,b⟩ := h i
  have u : (D.iter D.x 5 i:ℝ) ≤ 3*(D.x i:ℝ)+4*(D.y i:ℝ) := by exact_mod_cast a
  have v : (D.iter D.y 5 i:ℝ) ≤ 2*(D.x i:ℝ)+3*(D.y i:ℝ) := by exact_mod_cast b
  rw [r5]
  apply le_trans (add_le_add u (mul_le_mul_of_nonneg_left v (Real.sqrt_nonneg 2)))
  simp only [base,iter]
  apply le_of_eq
  linear_combination -2*(D.y i:ℝ)*sq

theorem Graph.mass_sum (D : Graph m) (l : List Idx) :
    (l.map D.mass).sum =
      Growth.rho^4 * (l.map (D.base 0)).sum + Growth.rho^3 * (l.map (D.base 1)).sum +
      Growth.rho^2 * (l.map (D.base 2)).sum + Growth.rho * (l.map (D.base 3)).sum +
      (l.map (D.base 4)).sum := by
  induction l with
  | nil => simp
  | cons j l ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    unfold mass
    ring

theorem Graph.step {D : Graph m} (h : D.weights) (i : Idx) :
    ((D.out i).map D.mass).sum ≤ Growth.rho * D.mass i := by
  have sum (k : Nat) : ((D.out i).map (D.base k)).sum = D.base (k+1) i := by
    unfold base
    rw [iter,iter]
    generalize D.out i = l
    induction l with
    | nil => simp
    | cons j l ih =>
      simp only [List.map_cons,List.sum_cons,ih,Nat.cast_add]
      ring
  rw [mass_sum,sum,sum,sum,sum,sum]
  unfold mass
  linarith [Graph.five h i]

#print axioms Graph.step
#print axioms Graph.unit
end
end RectangleAudit.Small
