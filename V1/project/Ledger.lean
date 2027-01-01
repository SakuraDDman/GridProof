import Bridge
namespace RectangleAudit
namespace Ledger
open Finset
abbrev Plane := ℕ → ℕ → ℤ

def line (f : ℕ → ℤ) (a l : ℕ) := ∑ i ∈ range l, f (a+i)
def box (x : Plane) (a b h w : ℕ) :=
  line (fun i => line (x i) b w) a h

theorem split (f : ℕ → ℤ) (a h k : ℕ) :
    line f a (h+k) = line f a h + line f (a+h) k := by
  simp only [line,sum_range_add,Nat.add_assoc]

theorem flux (f : ℕ → ℤ) (a h : ℕ) :
    line f a h + line f (a+2) h = 2*line f (a+1) h +
      f a - f (a+1) + f (a+h+1) - f (a+h) := by
  have shift (r : ℕ) : line f r h - line f (r+1) h = f r - f (r+h) := by
    have e := split f r h 1
    rw [Nat.add_comm h 1, split f r 1 h] at e
    simp only [show ∀ i, line f i 1 = f i by intro i; simp [line]] at e
    omega
  have := shift a
  have q := shift (a+1)
  rw [show a+1+h=a+h+1 by omega, show a+1+1=a+2 by omega] at q
  omega

theorem rows (x : Plane) (a b h k w : ℕ) :
    box x a b (h+k) w = box x a b h w + box x (a+h) b k w :=
  split _ _ _ _

theorem cols (x : Plane) (a b h w k : ℕ) :
    box x a b h (w+k) = box x a b h w + box x a (b+w) h k := by
  simp only [box, split]
  simp only [line,sum_add_distrib]

def transpose (x : Plane) : Plane := fun i j => x j i
theorem swap (x : Plane) (a b h w : ℕ) :
    box x a b h w = box (transpose x) b a w h := by
  unfold box line transpose
  exact sum_comm

def excess (x : Plane) (i j : ℕ) :=
  x i j + x (i-1) j + x (i+1) j + x i (j-1) + x i (j+1) - 2

def correction (x : Plane) (h w : ℕ) :=
  line (x 8) 9 w - line (x 9) 9 w + line (x (8+h+1)) 9 w - line (x (8+h)) 9 w

theorem interior (x : Plane) (h w : ℕ) :
    box (excess x) 9 9 h w = 5*box x 9 9 h w + correction x h w +
      correction (transpose x) w h - 2*h*w := by
  have v : box x 8 9 h w + box x 10 9 h w =
      2*box x 9 9 h w + correction x h w := by
    unfold box correction
    have t := flux (fun i => line (x i) 9 w) 8 h
    dsimp at t
    omega
  have u : box x 9 8 h w + box x 9 10 h w =
      2*box x 9 9 h w + correction (transpose x) w h := by
    rw [swap x 9 8, swap x 9 10, swap x 9 9]
    unfold box correction
    have t := flux (fun i => line (transpose x i) 9 h) 8 w
    dsimp at t
    omega
  have d : box (excess x) 9 9 h w =
      box x 9 9 h w + box x 8 9 h w + box x 10 9 h w +
      box x 9 8 h w + box x 9 10 h w - 2*h*w := by
    have minus (i : ℕ) : 9+i-1=8+i := by omega
    have plus (i : ℕ) : 9+i+1=10+i := by omega
    simp only [box,line,excess,minus,plus,sum_add_distrib,sum_sub_distrib,
      sum_const,card_range,nsmul_eq_mul]
    ring
  omega

def corner (x : Plane) (a b : ℕ) := 5 * box x a b 9 9 - 180
def sides (x : Plane) (h w : ℕ) :=
  5*(box x 0 9 9 w + box x (9+h) 9 9 w) - 38*w - correction x h w

theorem partition (x : Plane) (h w : ℕ) :
    5*box x 0 0 (9+h+9) (9+w+9) -
      (2*((9:ℤ)+h+9)*(9+w+9)+2*(9+h+9)+2*(9+w+9)) =
    corner x 0 0 + corner x 0 (9+w) + corner x (9+h) 0 + corner x (9+h) (9+w) +
    sides x h w + sides (transpose x) w h + box (excess x) 9 9 h w := by
  rw [interior,rows,rows x 0 0 9 h,cols x 0 0 9 (9+w) 9,
      cols x 0 0 9 9 w,cols x (0+9) 0 h (9+w) 9,cols x (0+9) 0 h 9 w,
      cols x (0+(9+h)) 0 9 (9+w) 9,cols x (0+(9+h)) 0 9 9 w]
  simp only [Nat.zero_add,corner,sides,← swap x 9 0 h 9,← swap x 9 (9+w) h 9]
  ring

open StripGeneral.Rectangle
variable {m n : ℕ}
def cells (x : Board m n) : Plane := fun i j =>
  value ((List.ofFn x).getD j (blank m)) i

theorem mass (x : Board m n) : box (cells x) 0 0 m n = (wt x : ℤ) := by
  have conv (f : ℕ → ℕ) (l : ℕ) : ((List.range l).map f).sum = ∑ i ∈ range l, f i := by
    induction l with
    | zero => simp
    | succ l ih => simp [List.range_succ, ih, sum_range_succ]
  rw [swap]
  simp only [box,line,transpose,cells,Nat.zero_add,wt,List.map_ofFn,List.sum_ofFn,
    Function.comp_apply,weight,conv,Nat.cast_sum]
  rw [Finset.sum_range]
  apply sum_congr rfl
  intro j _
  simp [List.getD_eq_getElem?_getD, j.isLt]

theorem crossAt (l : List (Col m)) (a : Col m) (hl : LegalFrom a l)
    (j : ℕ) (hj : j < l.length) :
    Cross ((a::l).getD j (blank m)) (l.getD j (blank m)) (l.getD (j+1) (blank m)) := by
  induction l generalizing a j with
  | nil => simp at hj
  | cons b bs ih =>
    rw [LegalFrom] at hl
    cases j with
    | zero =>
      cases bs with
      | nil => exact hl.1
      | cons c cs => exact hl.1
    | succ j =>
      simp only [List.getD_cons_succ]
      exact ih b hl.2 j (by simpa using hj)

theorem nonnegative (x : Board m n) (hx : Legal x)
    (i j : ℕ) (hi : 0 < i) (hj : 0 < j) (im : i < m) (jn : j < n) :
    0 ≤ excess (cells x) i j := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj.ne'
  have e := crossAt (List.ofFn x) (blank m) hx (t+1) (by simpa using jn) ⟨i,im⟩
  simp only [List.getD_cons_succ,if_neg hi.ne'] at e
  simp only [excess,cells,Nat.succ_eq_add_one,Nat.add_sub_cancel, value, dif_pos im]
  unfold value at e
  omega

theorem board_partition (x : Board (9+m+9) (9+n+9)) :
    5*(wt x : ℤ) - ↑(2*(9+m+9)*(9+n+9)+2*(9+m+9)+2*(9+n+9) : ℕ) =
    corner (cells x) 0 0 + corner (cells x) 0 (9+n) +
    corner (cells x) (9+m) 0 + corner (cells x) (9+m) (9+n) +
    sides (cells x) m n + sides (transpose (cells x)) n m +
    box (excess (cells x)) 9 9 m n := by
  rw [← mass x]
  push_cast
  exact partition _ _ _

#print axioms board_partition
#print axioms nonnegative
end Ledger
end RectangleAudit

