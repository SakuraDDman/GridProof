import ThirteenBack
import JoinedAll
namespace RectangleAudit.Thirteen
open Finset StripGeneral.Rectangle Band
open Double (Duo matched readPair hop fare opposite meetable beginPair phaseAt nextPhase phase_inc phase_lt
  rounded round_sound frontCost)
noncomputable section
def balance (_m : Nat) (p : Duo) := book p.1 + book p.2
def account {m n : Nat} (lo : 13 ≤ m) (x : Board m n) (r : Nat) :=
  frontCost x (r-1) + credit lo x r
variable {m n : Nat} (lo : 13 ≤ m) (hi : m ≤ 13) (x : Board m n)
def pairAt (t : Nat) : Duo := (state lo x false t,state lo x true t)
theorem paired (t : Nat) : matched m (pairAt lo x t) := by
  intro i h
  change (lane lo x false t i).val = value (lane lo x true t) (m-1-i.val)
  have a := vec_value lo x false t i.val i.isLt
  have b := vec_value lo x true t (m-1-i.val) (by omega)
  rw [show rowAt m true (m-1-i.val)=i.val by simp [rowAt]; omega] at b
  rw [show rowAt m false i.val=i.val by rfl] at a
  exact (by simpa [lane,value,i.isLt] using a.trans b.symm)
include hi
theorem pair_line (t i : Nat) (h : i<m) : readPair m (pairAt lo x t) i = line x t i := by
  unfold readPair line
  split
  next a => exact congrArg Nat.cast (vec_value lo x false t i a)
  next a =>
    have s := vec_value lo x true t (m-1-i) (by omega)
    rw [show rowAt m true (m-1-i)=i by simp [rowAt]; omega] at s
    exact congrArg Nat.cast s
theorem pair_balance (t : Nat) : balance m (pairAt lo x t) = credit lo x t := rfl
theorem pair_fare (t : Nat) : fare m (pairAt lo x t) = Double.charge x t := by
  have e := sum_congr (s₁:=range m) rfl (fun i hi' => pair_line lo hi x t i (mem_range.mp hi'))
  unfold fare Double.charge
  rw [e] <;> rfl
theorem pair_move (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    hop m (pairAt lo x t) (pairAt lo x (t+1)) := by
  obtain ⟨a,b⟩ := move lo x hx false t l r
  obtain ⟨c,d⟩ := move lo x hx true t l r
  refine ⟨paired lo x _,a,c,b.trans ?_,d.trans ?_⟩
  · have e := vec_value lo x true t (m-10) (by omega)
    rw [show rowAt m true (m-10)=9 by simp [rowAt]; omega] at e
    exact e.ge
  have e := vec_value lo x false t (m-10) (by omega)
  erw [show rowAt m false (m-10)=rowAt m true 9 by simp [rowAt]; omega] at e
  exact e.ge
omit hi in
theorem back_lane (t : Nat) (h : t ≤ n+1) (b : Bool) :
    lane lo (back x) b t = lane lo x b (n+1-t) := by
  funext i
  change col (h:=0) (stretch lo (back x)) t (idx 0 b i) =
    col (h:=0) (stretch lo x) (n+1-t) (idx 0 b i)
  rw [column,column,back_col x t h]
omit hi in
theorem opposite_pair (r : Nat) (h : r<n) :
    pairAt lo (back x) (n-r+1) = opposite (pairAt lo x r) (pairAt lo x (r+1)) := by
  have e (b : Bool) : state lo (back x) b (n-r+1) =
      stateOf (lane lo x b (r+1)) (lane lo x b r) := by
    change stateOf (lane lo (back x) b (n-r)) (lane lo (back x) b (n-r+1)) = _
    rw [back_lane lo x _ (by omega),back_lane lo x _ (by omega),
      show n+1-(n-r)=r+1 by omega,show n+1-(n-r+1)=r by omega]
  exact Prod.ext (e false) (e true)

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
end RectangleAudit.Thirteen

