import WalkAll
namespace RectangleAudit.Diag
open Pack
abbrev Schedule := Nat → Nat × Nat
abbrev EndTest := Digits → Int → Bool
def scan (M : Run) (op : Schedule) (cap : Int) (test : EndTest) :
    Nat → Digits → Int → Bool
  | 0,r,p =>
    if cap < p + price (M 108) r then true else test r (p + price (M 108) r)
  | k+1,r,p =>
    let a := 107-k
    let m := (op a).1
    let i := (op a).2
    if cap < p + price (M a) r then true else
      (List.range 6).all fun v =>
        if Angle.permitted m (cell (old i r)) (r i) (cell (Angle.right r i)) v then
          scan M op cap test k (Angle.replace r i v) (p+Angle.weight m i v)
        else true

def Passed (M : Run) (op : Schedule) (cap : Int) (test : EndTest) : Inv :=
  fun a r p => scan M op cap test (108-a) r p = true

variable {M : Run} {op : Schedule} {cap : Int} {test : EndTest}
theorem too_high {a : Nat} {r : Digits} {p : Int} (ha : a ≤ 108)
    (h : cap < p + price (M a) r) : Passed M op cap test a r p := by
  unfold Passed
  cases he : 108-a with
  | zero =>
    have : a=108 := by omega
    subst a
    rw [scan,if_pos h]
  | succ k =>
    simp only [scan,show 107-k=a by omega,if_pos h]

theorem follow {a m i : Nat} (ha : a < 108) (hi : i < 9)
    (he : op a = (m,i)) (ok : Test M a m i) : Move (Passed M op cap test) a m i := by
  intro r v p hr hv use src
  by_cases z : cap < p + price (M a) r
  · have t := Angle.sound ok hr hi hv use
    apply too_high (by omega)
    omega
  unfold Passed at src ⊢
  rw [show 108-a=107-a+1 by omega,scan] at src
  simp only [show 107-(107-a)=a by omega,he,if_neg z] at src
  have u := List.all_eq_true.mp src v (List.mem_range.mpr hv)
  unfold Angle.legal at use
  simpa only [use,if_true,show 108-(a+1)=107-a by omega] using u

structure Order (op : Schedule) : Prop where
  up : ∀ d<9, ∀ j≤d, op (upAt d+(d-j)) = (if j=d then 1 else 2,j)
  down : ∀ d<9, ∀ j≤d, op (downAt (d+1)+j) = (if j=d then 4 else 3,j)
  last : ∀ i<9, op (99+i) = (0,i)

theorem follows (plan : Plan M) (order : Order op) : Walk (Passed M op cap test) := by
  constructor
  · intro d hd j hj
    have small : upAt d ≤ 54 := by
      rcases nine hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
    exact @follow M op cap test _ _ _ (by omega) (by omega) (order.up d hd j hj) (plan.up d hd j hj)
  · intro d hd j hj
    have small : downAt (d+1) ≤ 99 := Nat.sub_le _ _
    exact @follow M op cap test _ _ _ (by omega) (by omega) (order.down d hd j hj) (plan.down d hd j hj)
  · intro i hi
    exact @follow M op cap test _ _ _ (by omega) hi (order.last i hi) (plan.last i hi)

def finalCost {m n : Nat} (M : Run) (b : Board m n) :=
  Corner.total b + 17*(Band.D (Corner.lastSeed b)+19) +
    (price (M 108) (Transfer.enc (Corner.lastSeed b)):Int)

theorem complete {m n : Nat} (b : Board m n) (q : Digits)
    (hb : Legal b) (hm : 9≤m) (hn : 9≤n) (hq : Interface b q)
    (plan : Plan M) (order : Order op)
    (entry : scan M op cap test 99 q 0 = true) (under : finalCost M b ≤ cap) :
    test (Transfer.enc (Corner.lastSeed b)) (finalCost M b) = true := by
  have a := walk b q _ (follows (cap:=cap) (test:=test) plan order) hb hm hn hq entry
  unfold finalCost at under ⊢
  unfold Passed at a
  rw [Nat.sub_self,scan,if_neg (not_lt_of_ge under)] at a
  exact a

#print axioms complete
end RectangleAudit.Diag

