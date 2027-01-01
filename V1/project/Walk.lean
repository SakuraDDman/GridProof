import DiagPlan
namespace RectangleAudit.Diag
open Pack Finset
noncomputable section
abbrev Inv := Nat → Digits → Int → Prop
def Move (I : Inv) (a m i : Nat) :=
  ∀ {x : Digits} {v : Nat} {p : Int}, Valid x → v<6 → Angle.legal m i x v →
    I a x p → I (a+1) (Angle.replace x i v) (p+Angle.weight m i v)

structure Walk (I : Inv) : Prop where
  up : ∀ d<9, ∀ j≤d, Move I (upAt d+(d-j)) (if j=d then 1 else 2) j
  down : ∀ d<9, ∀ j≤d, Move I (downAt (d+1)+j) (if j=d then 4 else 3) j
  last : ∀ i<9, Move I (99+i) 0 i

variable {m n : Nat} (b : Board m n) (q : Digits)
    (hb : Legal b) (hm : 9≤m) (hn : 9≤n) (I : Inv) (w : Walk I)

include hb hm hn w in
theorem walk_up (hq : Interface b q) (d : Nat) (hd : d<9) (p : Int)
    (src : I (upAt d) (rise b q d) p) :
    I (upAt (d+1)) (rise b q (d+1)) (p+Corner.diag b (8-(d:Int))) := by
  have go (j : Nat) (hj : j≤d+1) (a : Int)
      (start : I (upAt d+(d+1-j)) (growing b q d j) a) :
      I (upAt (d+1)) (rise b q (d+1))
        (a + ∑ i ∈ range j, Corner.pay b (i,8-d+i)) := by
    induction j generalizing a with
    | zero =>
      simpa [show growing b q d 0 = rise b q (d+1) by funext i; simp [growing],
        upAt_next] using start
    | succ j ih =>
      have jr : j ≤ d := by omega
      rw [show d+1-(j+1)=d-j by omega] at start
      have e := w.up d hd j jr (growing_ok b q hq d (j+1))
        (edge_info b j (8-d+j)).1 (rise_legal b q hq hb hm hn d j hd jr) start
      have eq : (Angle.weight (if j=d then 1 else 2) j (edge b j (8-d+j)):Int) =
          Corner.pay b (j,8-d+j) := by
        split <;> simp [Angle.weight,(edge_info b j (8-d+j)).2.1,Corner.pay]
      rw [growing_move b q d j jr,show upAt d+(d-j)+1=upAt d+(d+1-j) by omega,eq] at e
      rw [sum_range_succ,add_comm (∑ i ∈ range j, Corner.pay b (i,8-d+i)),← add_assoc]
      exact ih (by omega) _ e
  have first : growing b q d (d+1) = rise b q d := by
    funext i
    unfold growing
    split
    · rfl
    simp [rise,show ¬i<d+1 by omega,show ¬i<d by omega]
  rw [plus_diag b d hd]
  apply go _ le_rfl
  simpa only [Nat.sub_self,Nat.add_zero,first] using src

include hb hm hn w in
theorem walk_down (d : Nat) (hd : d<9) (p : Int)
    (src : I (downAt (d+1)) (fall b (d+1)) p) :
    I (downAt d) (fall b d) (p+Corner.diag b ((d:Int)-9)) := by
  let a := downAt (d+1)
  have go (j : Nat) (hj : j≤d) :
      I (a+j) (shrinking b d j) (p+∑ i ∈ range j, Corner.pay b (8-d+i+1,i)) := by
    induction j with
    | zero =>
      simpa [a,show shrinking b d 0 = fall b (d+1) by funext i; simp [shrinking]] using src
    | succ j ih =>
      have e := w.down d hd j (by omega) (shrinking_ok b d j)
        (fall_ok b d j (by omega)) (shrink_legal b hb hm hn d j hd (by omega))
        (ih (by omega))
      have eq : (Angle.weight 3 j (fall b d j):Int) = Corner.pay b (8-d+j+1,j) := by
        unfold fall
        rw [if_pos (show j<d by omega),show 9-d+j=8-d+j+1 by omega]
        simp [Angle.weight,(edge_info b (8-d+j+1) j).2.1,Corner.pay]
      rw [shrink_move,if_neg (show j≠d by omega),eq, Nat.add_assoc] at e
      rw [sum_range_succ,← add_assoc p]
      exact e
  have out : shrinking b d (d+1) = fall b d := by
    funext i
    unfold shrinking
    split
    · rfl
    simp [fall,show ¬i<d+1 by omega,show ¬i<d by omega]
  have e := w.down d hd d le_rfl (shrinking_ok b d d)
    (fall_ok b d d hd) (shrink_legal b hb hm hn d d hd le_rfl) (go d le_rfl)
  rw [shrink_move,out,if_pos rfl,Nat.add_assoc,downAt_next d hd] at e
  rw [minus_diag b d hd]
  simpa [Angle.weight] using e

#print axioms walk_up
#print axioms walk_down
end
end RectangleAudit.Diag

