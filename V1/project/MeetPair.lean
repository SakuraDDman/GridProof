import PrefixTable
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band
noncomputable section
def opposite (p q : Duo) : Duo :=
  (stateOf q.1.last p.1.last,stateOf q.2.last p.2.last)
def picked (p q : Duo) :=
  (p.1,q.1) ∈ CutData.selected ∧ (p.2,q.2) ∈ CutData.selected
def source (s : State 9) := ∃ t, (t,s) ∈ CutData.selected
def meetable (m : Nat) (p q : Duo) :=
  picked p q ∧ matched m p ∧ hop m p q ∧
  source (opposite p q).1 ∧ source (opposite p q).2
variable {m n : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n)
theorem back_lane (t : Nat) (h : t ≤ n+1) (b : Bool) :
    lane lo (back x) b t = lane lo x b (n+1-t) := by
  funext i
  change col (h:=0) (stretch lo (back x)) t (idx 0 b i) =
    col (h:=0) (stretch lo x) (n+1-t) (idx 0 b i)
  rw [column,column,back_col x t h]
theorem opposite_pair (r : Nat) (h : r<n) :
    pairAt lo (back x) (n-r+1) = opposite (pairAt lo x r) (pairAt lo x (r+1)) := by
  have e (b : Bool) : state lo (back x) b (n-r+1) =
      stateOf (lane lo x b (r+1)) (lane lo x b r) := by
    change stateOf (lane lo (back x) b (n-r)) (lane lo (back x) b (n-r+1)) = _
    rw [back_lane lo x _ (by omega),back_lane lo x _ (by omega),
      show n+1-(n-r)=r+1 by omega,show n+1-(n-r+1)=r by omega]
  exact Prod.ext (e false) (e true)
include hi
theorem middle_cut (hx : Legal x) (hw : wt x ≤ target m n) (hn : 302062 ≤ n) :
    ∃ r, 30 ≤ r ∧ r+30 ≤ n ∧ meetable m (pairAt lo x r) (pairAt lo x (r+1)) := by
  obtain ⟨r,l,h,v⟩ := cut_window lo hi x hx hw 1 30 hn
  refine ⟨r,by omega,by omega,⟨(v 0 (by decide) false).1,(v 0 (by decide) true).1⟩,
    paired lo x r,pair_move lo hi x hx r (by omega) (by omega),?_⟩
  rw [← opposite_pair lo x r (by omega)]
  -- The reverse edge ends at the state used by the right half.
  have rev (b : Bool) := (v 0 (by decide) b).2
  exact ⟨⟨_,rev false⟩,⟨_,rev true⟩⟩
#print axioms middle_cut
end
end RectangleAudit.Double

