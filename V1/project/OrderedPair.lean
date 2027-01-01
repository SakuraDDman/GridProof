import PrefixAccount
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
abbrev Duo := State 9 × State 9
def readPair (m : Nat) (p : Duo) (i : Nat) : Int :=
  if i<9 then value p.1.last i else value p.2.last (m-1-i)
def balance (m : Nat) (p : Duo) :=
  book p.1 + book p.2 + loss m (readPair m p) - loss m (assumed m p.1 p.2)
def fare (m : Nat) (p : Duo) :=
  300*(5*(∑ i ∈ range m, readPair m p i)-2*(m:Int)-2)
def matched (m : Nat) (p : Duo) :=
  ∀ i : Fin 9, m ≤ 9+i.val → (p.1.last i).val = value p.2.last (m-1-i.val)
def hop (m : Nat) (p q : Duo) :=
  matched m q ∧ adjacent p.1 q.1 ∧ adjacent p.2 q.2 ∧
  z p.1 q.1 ≤ value p.2.last (m-10) ∧ z p.2 q.2 ≤ value p.1.last (m-10)
variable {m n : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n)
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
theorem pair_balance (t : Nat) : balance m (pairAt lo x t) = reserve lo x t := by
  have e : loss m (readPair m (pairAt lo x t)) = loss m (line x t) := by
    apply sum_congr rfl
    intro i _
    rw [pair_line lo hi x _ _ (by omega)]
  unfold balance
  rw [e]
  rfl
theorem pair_fare (t : Nat) : fare m (pairAt lo x t) = charge x t := by
  have e := sum_congr (s₁:=range m) rfl (fun i hi' => pair_line lo hi x t i (mem_range.mp hi'))
  unfold fare charge
  rw [e]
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
#print axioms pair_move
#print axioms pair_balance
end
end RectangleAudit.Double
