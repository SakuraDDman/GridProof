import SpectralData
namespace RectangleAudit.Spectral
open CutData StripGeneral.Rectangle Finset
noncomputable section
set_option maxHeartbeats 2500000

def r := (1+Real.sqrt 2 : ℝ) ^ (1/5 : ℝ)
theorem pos : 0 < r := by unfold r; positivity
theorem sq : r*r = Growth.rho := by
  unfold r Growth.rho
  rw [← Real.mul_rpow (by positivity) (by positivity)]
  have h := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  rw [show (1+Real.sqrt 2)*(1+Real.sqrt 2)=3+2*Real.sqrt 2 by nlinarith]
theorem fifth : r^5 = 1+Real.sqrt 2 := by
  unfold r
  rw [← Real.rpow_mul_natCast (by positivity)]
  norm_num

def b (i k : Nat) := (d i (k+5):ℝ) + (Real.sqrt 2-1)*(d i k:ℝ)

def V (i : Nat) := r^4*b i 0 + r^3*b i 1 + r^2*b i 2 + r*b i 3 + b i 4
theorem root : 1 < Real.sqrt 2 := by
  have := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  have := Real.sqrt_nonneg 2
  nlinarith
theorem bnonneg (i k : Nat) : 0 ≤ b i k := by
  have h := sub_pos.mpr root
  unfold b
  positivity

theorem floorV (i : Nat) : r^4*(Real.sqrt 2-1) ≤ V i := by
  have l : Real.sqrt 2-1 ≤ b i 0 := by
    unfold b
    rw [show d i 0=1 by rfl]
    simp
  have p := pos
  have h := mul_le_mul_of_nonneg_left l (by positivity : 0 ≤ r^4)
  unfold V
  have := bnonneg i 1
  have := bnonneg i 2
  have := bnonneg i 3
  have := bnonneg i 4
  linarith [mul_nonneg (pow_nonneg p.le 3) (bnonneg i 1),mul_nonneg (pow_nonneg p.le 2) (bnonneg i 2),mul_nonneg p.le (bnonneg i 3)]

theorem Vpos (i : Nat) : 0 < V i := by
  have p := pos
  have h := sub_pos.mpr root
  exact lt_of_lt_of_le (by positivity) (floorV i)

theorem step {s t : State 9} (h : (s,t) ∈ selected) :
    ∑ j ∈ out (tag s), V j ≤ r*V (tag s) := by
  obtain ⟨_,z,e,c⟩ := cert h
  let i := tag s
  have one (k : Nat) (hk : k < 5) : ∑ j ∈ out i, b j k = b i (k+1) := by
    simp only [b,sum_add_distrib,← mul_sum,← Nat.cast_sum,c (k+5) (by omega),c k (by omega),i]

  have u : b i 5 ≤ r^5*b i 0 := by
    have le : (d i 10:ℝ) ≤ 2*(d i 5:ℝ)+1 := by exact_mod_cast e
    have z' : d i 0 = 1 := z
    rw [fifth,b,b,z']
    push_cast
    nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  change ∑ j ∈ out i, V j ≤ r*V i
  simp only [V,sum_add_distrib,← mul_sum,one 0 (by decide),one 1 (by decide),
      one 2 (by decide),one 3 (by decide),one 4 (by decide)]
  linarith
#print axioms step
#print axioms sq
#print axioms Vpos
end
end RectangleAudit.Spectral

