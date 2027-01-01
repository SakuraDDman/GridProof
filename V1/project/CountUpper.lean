import Budget
namespace RectangleAudit.Entropy
open Finset StripGeneral.Rectangle Band Stationary Window
noncomputable section
variable {h w n : Nat}
theorem first (x : Rect h n) : errors x 0 ≤ 2 := by
  have a (b : Bool) : penalty x b 0 ≤ 1 := by
    have e : inner x b 0 = 0 := by simp [inner,col,value,blank]
    rw [Stationary.penalty,e,Nat.zero_sub]
    simp [cost,fine]
    split <;> omega
  have u : column x 0 = 0 := by simp [column]
  rw [errors,u]
  have := a true
  have := a false
  omega

theorem total_flag (x : Rect h n) (hn : 1 ≤ n) : pay x 0 n ≤ total n (errors x) + 21 := by
  have e : range n = insert 0 (positions n) := by
    ext i; simp [positions]; omega
  have c : (∑ i ∈ range n, errors x i) ≤ total n (errors x) + 2 := by
    rw [e,sum_insert (by simp [positions]),total]
    have := first x
    omega
  have a : (∑ i ∈ range n, if i<10 then 1 else 0 : Nat) ≤ 10 := by
    rw [← sum_filter,sum_const,smul_eq_mul,mul_one]
    have b : (range n).filter (fun i => i<10) ⊆ range 10 := fun i hi =>
      mem_range.mpr (mem_filter.mp hi).2
    simpa using card_le_card b
  have b : (∑ i ∈ range n, if n < i+9 then 1 else 0 : Nat) ≤ 9 := by
    rw [← sum_filter,sum_const,smul_eq_mul,mul_one]
    have e : (range n).filter (fun i => n < i+9) ⊆ Ico (n-9) n := by
      intro i hi
      obtain ⟨p,q⟩ := mem_filter.mp hi
      exact mem_Ico.mpr ⟨by omega,mem_range.mp p⟩
    have u := card_le_card e
    rw [Nat.card_Ico] at u
    omega
  simp only [pay,Nat.zero_add,flag,sum_add_distrib]
  omega

def degree (h j : Nat) := allowance h j + 21
theorem bound_A (h w j : Nat) :
    (A (9+h+9) j (9+w+9):ℝ) ≤ ceiling^2 * ways h (9+w+9) (degree h j) := by
  classical
  let x : Rect h (9+w+9) := fun _ => blank _
  unfold A
  refine le_trans (familyBound h (9+w+9) (9+w+9) 0 (degree h j) (by omega) _ x ?_)
    (mul_le_mul_of_nonneg_right (score_max x _) (ways_pos _ _ _).le)
  intro y hy
  obtain ⟨a,b⟩ := mem_filter.mp hy
  have l := (mem_filter.mp a).2
  have u : wt y = G (9+h+9) (9+w+9)+j := b
  refine ⟨l,?_,(total_flag y (by omega)).trans (Nat.add_le_add_right (few_errors y l j u.le) _)⟩
  intro i hi
  rw [show i=0 by omega]
  rfl
#print axioms bound_A
end
end RectangleAudit.Entropy

