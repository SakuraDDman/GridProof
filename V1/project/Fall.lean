import Rise
namespace RectangleAudit.Diag
open StripGeneral.Rectangle Pack
variable {m n : Nat} (b : Board m n)
def fall (d j : Nat) :=
  if j < d then edge b (9-d+j) j else dual (Corner.lastSeed b) j
def shrinking (d j i : Nat) :=
  if i < j then fall b d i else fall b (d+1) i

theorem fall_ok (d : Nat) : Valid (fall b d) := by
  intro i hi
  unfold fall; split
  · exact (edge_info _ _ _).1
  exact (dual_ok _ ⟨i,hi⟩).1

theorem shrinking_ok (d j : Nat) : Valid (shrinking b d j) := by
  intro i hi
  unfold shrinking; split <;> exact fall_ok _ _ _ hi

theorem shrink_move (d j : Nat) :
    Angle.replace (shrinking b d j) j (fall b d j) = shrinking b d (j+1) := by
  funext i
  by_cases e : i=j
  · subst i; simp [Angle.replace,shrinking]
  simp [Angle.replace,shrinking,e,show (i < j+1)=(i < j) by apply propext; omega]

theorem external (j : Nat) (hj : j<9) :
    Pack.cell (dual (Corner.lastSeed b) j) = Corner.cell b 10 (j+1) ∧
    need (dual (Corner.lastSeed b) j) ≤ Corner.cell b 9 (j+1) := by
  obtain ⟨_,e,t⟩ := dual_ok (Corner.lastSeed b) ⟨j,hj⟩
  refine ⟨e,?_⟩
  exact t.trans_le (((Corner.expand_seed b).2 ⟨j,hj⟩).trans (min_le_left _ _))

theorem shrink_legal (hb : Legal b) (hm : 9≤m) (hn : 9≤n)
    (d j : Nat) (hd : d<9) (hj : j≤d) :
    Angle.legal (if j=d then 4 else 3) j (shrinking b d j) (fall b d j) := by
  have now : shrinking b d j j = edge b (8-d+j) j := by
    simp [shrinking,fall,show j < d+1 by omega,show 9-(d+1)=8-d by omega]
  have prev : Pack.cell (old j (shrinking b d j)) = Corner.cell b (8-d+j+1) j := by
    cases j with
    | zero =>
      simp [old,Corner.cell,Corner.col,blank,value,Pack.cell]
    | succ j =>
      simp only [old,Nat.succ_ne_zero,if_false,Nat.succ_sub_one,shrinking,
        if_pos (Nat.lt_succ_self _),fall,if_pos (show j<d by omega)]
      rw [(edge_info _ _ _).2.1,show 9-d+j+1=8-d+(j+1)+1 by omega]
  obtain ⟨_,u,v⟩ := edge_info b (8-d+j) j
  have t := (Corner.carry b hb (8-d+j) j (by omega) (by omega)).1
  by_cases e : j=d
  · have out : fall b d j = dual (Corner.lastSeed b) j := by simp [fall,e]
    obtain ⟨p,q⟩ := external b j (by omega)
    simp only [Angle.legal,if_pos e,Angle.permitted,prev,now,u,v,out,p,decide_eq_true_eq]
    rw [show 8-d+j+1=9 by omega, show 8-d+j+2=10 by omega] at t
    rw [show 8-d+j+1=9 by omega]
    omega
  have next : Pack.cell (Angle.right (shrinking b d j) j) =
      Corner.cell b (8-d+j+2) (j+2) := by
    simp only [Angle.right,if_neg (by omega : j≠8),shrinking,if_neg (by omega : ¬ j+1<j),
      fall,if_pos (show j+1<d+1 by omega)]
    rw [(edge_info _ _ _).2.1,show 9-(d+1)+(j+1)+1=8-d+j+2 by omega]
  have out : fall b d j = edge b (8-d+j+1) j := by
    simp [fall,show j<d by omega,show 9-d+j=8-d+j+1 by omega]
  obtain ⟨_,x,y⟩ := edge_info b (8-d+j+1) j
  simp only [Angle.legal,if_neg e,Angle.permitted,prev,now,u,v,out,x,y,next,decide_eq_true_eq,
    show 8-d+j+1+1=8-d+j+2 by omega]
  unfold Corner.R
  rw [show 8-d+j+1+1=8-d+j+2 by omega]
  unfold Corner.R at t
  omega

theorem middle (q : Digits) (hq : Interface b q) : rise b q 9 = fall b 9 := by
  funext i
  by_cases h : i<9
  · simp [rise,fall,h]
  simp [rise,fall,h,dual,hq.outside i (by omega)]

#print axioms shrink_legal
#print axioms middle
end RectangleAudit.Diag
