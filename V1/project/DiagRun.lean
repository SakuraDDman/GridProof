import DiagSum
namespace RectangleAudit.Diag
open Pack Finset
variable {m n : Nat} (b : Board m n) (q : Digits)
    (hb : Legal b) (hm : 9≤m) (hn : 9≤n)
    (M : Run)
noncomputable section
def P (M : Run) (a : Nat) (x : Digits) : Int := price (M a) x

include hb hm hn in
theorem up_run (hq : Interface b q) (a d : Nat) (hd : d<9)
    (ok : ∀ j≤d, Test M (a+(d-j)) (if j=d then 1 else 2) j) :
    P M a (rise b q d) ≤ P M (a+(d+1)) (rise b q (d+1)) + Corner.diag b (8-(d:Int)) := by
  have H (j : Nat) (hj : j≤d+1) :
      P M (a+(d+1-j)) (growing b q d j) ≤
        P M (a+(d+1)) (rise b q (d+1)) + ∑ i ∈ range j, Corner.pay b (i,8-d+i) := by
    induction j with
    | zero => simp [show growing b q d 0 = rise b q (d+1) by funext i; simp [growing]]
    | succ j ih =>
      have jr : j ≤ d := by omega
      have v := (edge_info b j (8-d+j)).1
      have e := Angle.sound (ok j jr) (growing_ok b q hq d (j+1)) (by omega) v
        (rise_legal b q hq hb hm hn d j hd jr)
      rw [growing_move b q d j jr,show a+(d-j)+1=a+(d+1-j) by omega] at e
      have w : Angle.weight (if j=d then 1 else 2) j (edge b j (8-d+j)) =
          85*Corner.cell b (j+1) (8-d+j+1) := by
        split <;> simp [Angle.weight,(edge_info b j (8-d+j)).2.1]
      rw [w] at e
      have t := ih (by omega)
      rw [sum_range_succ,show d+1-(j+1)=d-j by omega]
      unfold P at *
      simp only [Corner.pay] at t ⊢
      omega
  have first : growing b q d (d+1) = rise b q d := by
    funext i
    unfold growing
    split
    · rfl
    simp [rise,show ¬i<d+1 by omega,show ¬i<d by omega]
  have h := H (d+1) le_rfl
  rw [first,Nat.sub_self,Nat.add_zero] at h
  rwa [plus_diag b d hd]

include hb hm hn in
theorem down_run (a d : Nat) (hd : d<9)
    (ok : ∀ j≤d, Test M (a+j) (if j=d then 4 else 3) j) :
    P M a (fall b (d+1)) ≤ P M (a+(d+1)) (fall b d) + Corner.diag b ((d:Int)-9) := by
  have step (j : Nat) (hj : j≤d) :
      P M (a+j) (shrinking b d j) ≤ P M (a+(j+1)) (shrinking b d (j+1)) +
      (if j=d then 0 else Corner.pay b (8-d+j+1,j)) := by
    have e := Angle.sound (ok j hj) (shrinking_ok b d j) (by omega)
      (fall_ok b d j (by omega)) (shrink_legal b hb hm hn d j hd hj)
    rw [shrink_move, Nat.add_assoc] at e
    unfold P
    by_cases eq : j=d
    · simp [eq,Angle.weight] at e ⊢
      omega
    have w : Angle.weight 3 j (fall b d j) =
        85*Corner.cell b (8-d+j+1+1) (j+1) := by
      unfold fall
      rw [if_pos (show j<d by omega),show 9-d+j=8-d+j+1 by omega]
      simp [Angle.weight,(edge_info b (8-d+j+1) j).2.1]
    rw [if_neg eq,w] at e
    rw [if_neg eq]
    simp only [Corner.pay]
    omega
  have H (j : Nat) (hj : j≤d) :
      P M a (fall b (d+1)) ≤ P M (a+j) (shrinking b d j) +
        ∑ i ∈ range j, Corner.pay b (8-d+i+1,i) := by
    induction j with
    | zero => simp [show shrinking b d 0 = fall b (d+1) by funext i; simp [shrinking]]
    | succ j ih =>
      have e := step j (by omega)
      rw [if_neg (by omega : j ≠ d)] at e
      have p := ih (by omega)
      rw [sum_range_succ]
      omega
  have out : shrinking b d (d+1) = fall b d := by
    funext i
    unfold shrinking
    split
    · rfl
    simp [fall,show ¬i<d+1 by omega,show ¬i<d by omega]
  have u := H d le_rfl
  have v := step d le_rfl
  rw [if_pos rfl,out] at v
  rw [minus_diag b d hd]
  omega

#print axioms up_run
#print axioms down_run
end
end RectangleAudit.Diag

