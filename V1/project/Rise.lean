import SwapRun
namespace RectangleAudit.Diag
open StripGeneral.Rectangle Pack
variable {m n : Nat} (b : Board m n) (q : Digits)

def edge (i j : Nat) := Pack.base (Corner.cell b (i+1) (j+1)) + Corner.R b i j
theorem edge_info (i j : Nat) :
    edge b i j < 6 ∧ Pack.cell (edge b i j) = Corner.cell b (i+1) (j+1) ∧
      need (edge b i j) = Corner.R b i j :=
  Transfer.pair (by have := (Corner.digits b i j).1; omega)

structure Interface : Prop where
  valid : Valid q
  outside : ∀ i, 9 ≤ i → q i = 0
  value : ∀ i, i<9 → Pack.cell (q i) = Corner.cell b (i+1) 10
  demand : ∀ i, i<9 → need (q i) ≤ Corner.cell b (i+1) 9

def rise (d i : Nat) := if i<d then edge b i (9-d+i) else q i
def growing (d j i : Nat) :=
  if i < j then rise b q d i else rise b q (d+1) i

theorem rise_ok (hq : Interface b q) (d : Nat) : Valid (rise b q d) := by
  intro i hi
  unfold rise
  split
  · exact (edge_info b _ _).1
  exact hq.valid i hi

theorem growing_ok (hq : Interface b q) (d j : Nat) : Valid (growing b q d j) := by
  intro i hi
  unfold growing
  split <;> exact rise_ok b q hq _ _ hi

theorem growing_move (d j : Nat) (hj : j≤d) :
    Angle.replace (growing b q d (j+1)) j (edge b j (8-d+j)) = growing b q d j := by
  funext i
  by_cases e : i=j
  · subst i
    simp [Angle.replace,growing,rise,show j<d+1 by omega,show 9-(d+1)=8-d by omega]
  simp [Angle.replace,growing,e,show (i < j+1)=(i < j) by apply propext; omega]

theorem prior (hq : Interface b q) (d j : Nat) (hd : d<9) (hj : j≤d) :
    Pack.cell (growing b q d (j+1) j) = Corner.cell b (j+1) (8-d+j+2) ∧
    Pack.cell (old j (growing b q d (j+1))) = Corner.cell b j (8-d+j+1) := by
  constructor
  · simp only [growing,Nat.lt_succ_self,if_true,rise]
    split
    · rw [(edge_info _ _ _).2.1,show 9-d+j+1=8-d+j+2 by omega]
    rw [hq.value j (by omega),show 8-d+j+2=10 by omega]
  cases j with
  | zero => rfl
  | succ j =>
    simp only [old,Nat.succ_ne_zero,if_false,Nat.succ_sub_one,growing,
      if_pos (show j<j+1+1 by omega),rise,if_pos (show j<d by omega)]
    rw [(edge_info _ _ _).2.1,show 9-d+j+1=8-d+(j+1)+1 by omega]

theorem rise_legal (hq : Interface b q) (hb : Legal b) (hm : 9≤m) (hn : 9≤n)
    (d j : Nat) (hd : d<9) (hj : j≤d) :
    Angle.legal (if j=d then 1 else 2) j (growing b q d (j+1)) (edge b j (8-d+j)) := by
  obtain ⟨a,c⟩ := prior b q hq d j hd hj
  obtain ⟨_,x,y⟩ := edge_info b j (8-d+j)
  by_cases e : j=d
  · have t : need (growing b q d (j+1) j) ≤ Corner.cell b (j+1) (8-d+j+1) := by
      simp only [growing,Nat.lt_succ_self,if_true,rise,if_neg (by omega : ¬ j<d),
        show 8-d+j+1=9 by omega]
      exact hq.demand _ (by omega)
    simp only [Angle.legal,if_pos e,Angle.permitted,x,y,a,c,decide_eq_true_eq]
    unfold Corner.R
    omega
  have r : Pack.cell (Angle.right (growing b q d (j+1)) j) =
      Corner.cell b (j+2) (8-d+j+2) := by
    simp only [Angle.right,if_neg (by omega : j ≠ 8),growing,Nat.lt_irrefl,if_false,
      rise,if_pos (show j+1<d+1 by omega)]
    rw [(edge_info _ _ _).2.1,show 9-(d+1)+(j+1)+1=8-d+j+2 by omega]
  have g : need (growing b q d (j+1) j) = Corner.R b j (8-d+j+1) := by
    simp only [growing,Nat.lt_succ_self,if_true,rise,if_pos (show j<d by omega)]
    rw [(edge_info _ _ _).2.2,show 9-d+j=8-d+j+1 by omega]
  have t := (Corner.carry b hb j (8-d+j+1) (by omega) (by omega)).1
  simp only [Angle.legal,if_neg e,Angle.permitted,x,y,a,c,r,g,decide_eq_true_eq]
  rw [show 8-d+j+1+1=8-d+j+2 by omega] at t
  unfold Corner.R at *
  omega

#print axioms growing_move
#print axioms rise_legal
end RectangleAudit.Diag

