import NextUnique
namespace RectangleAudit.Entropy
open Finset Ledger StripGeneral.Rectangle Band Stationary CutData Spectral
noncomputable section
variable {h n t : Nat} {x y : Rect h n}

def unitV := r^4*(Real.sqrt 2-1)
theorem unit_pos : 0 < unitV := by
  have := pos
  have := sub_pos.mpr root
  unfold unitV
  positivity

def W (i : Nat) := V i / unitV
theorem lower (i : Nat) : 1 ≤ W i := (one_le_div unit_pos).mpr (floorV i)
theorem wp (i : Nat) : 0 < W i := lt_of_lt_of_le zero_lt_one (lower i)
def ceiling := ∑ a : Col 9, ∑ b : Col 9, W (tag (stateOf a b))
theorem high (a b : Col 9) : W (tag (stateOf a b)) ≤ ceiling := by
  refine le_trans (single_le_sum (s:=univ) (f:=fun j => W (tag (stateOf a j)))
    (fun _ _ => (wp _).le) (mem_univ b)) ?_
  exact single_le_sum (f:=fun i => ∑ j : Col 9, W (tag (stateOf i j)))
    (fun _ _ => sum_nonneg (fun _ _ => (wp _).le)) (mem_univ a)

def score (p : Nat × Nat) := W p.1 * W p.2
def next (p : Nat × Nat) := out p.1 ×ˢ out p.2
theorem score_one (p : Nat × Nat) : 1 ≤ score p :=
  one_le_mul_of_one_le_of_one_le (lower _) (lower _)
theorem score_max (x : Rect h n) (t : Nat) : score (key x t) ≤ ceiling^2 := by
  rw [pow_two]
  unfold score key seq; dsimp only
  exact mul_le_mul (high _ _) (high _ _) (wp _).le ((wp _).le.trans (high (blank 9) (blank 9)))

theorem eligible (u : flag x t = 0) (b : Bool) :
    (seq x b t,seq x b (t+1)) ∈ selected := by
  have p : penalty x b t = 0 := by
    unfold flag errors at u
    cases b <;> omega
  unfold penalty cost fine at p
  split at p
  · assumption
  omega

theorem successor (u : flag x t = 0) : key x (t+1) ∈ next (key x t) :=
  mem_product.mpr ⟨(cert (eligible u false)).1,(cert (eligible u true)).1⟩

theorem contraction (u : flag x t = 0) :
    ∑ p ∈ next (key x t), score p ≤ Growth.rho * score (key x t) := by
  have side (b : Bool) :
      ∑ i ∈ out (tag (seq x b t)), W i ≤ r * W (tag (seq x b t)) := by
    simp only [W,div_eq_mul_inv,← sum_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (Spectral.step (eligible u b)) (inv_nonneg.mpr unit_pos.le)
  simp only [next,key,score,sum_product,← mul_sum,← sum_mul]
  refine le_trans (mul_le_mul (side false) (side true) (sum_nonneg fun _ _ => (wp _).le)
    (mul_nonneg pos.le (wp _).le)) ?_
  rw [← Spectral.sq]
  exact le_of_eq (by ring)
#print axioms contraction
#print axioms score_max
end
end RectangleAudit.Entropy

