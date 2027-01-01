import Ledger
namespace RectangleAudit.Ledger
open Finset
def d (x : Plane) (h j : ℕ) : ℤ :=
  5*(line (transpose x j) 0 9 + line (transpose x j) (9+h) 9)
    - x 8 j - x (8+h+1) j - 38

def tenth (x : Plane) (h j : ℕ) := x 9 j + x (8+h) j

def center (x : Plane) (h j : ℕ) := line (transpose (excess x) j) 9 h

def price (x : Plane) (h j : ℕ) := d x h j + tenth x h j + center x h j

def edge (x : Plane) (h a b c : ℕ) :=
  corner x 0 a + corner x (9+h) a +
  5*box x 9 a h 9 - line (transpose x b) 9 h + line (transpose x c) 9 h - 19*h

theorem horizontal (x : Plane) (h w : ℕ) :
    line (price x h) 9 w = sides x h w + box (excess x) 9 9 h w := by
  unfold sides
  rw [swap x 0 9 9 w,swap x (9+h) 9 9 w,swap (excess x)]
  simp only [price,d,tenth,center,box,correction,line,sum_add_distrib,sum_sub_distrib,
    ← mul_sum,sum_const,card_range,nsmul_eq_mul]
  ring

theorem vertical (x : Plane) (h w : ℕ) :
    edge x h 0 8 9 + edge x h (9+w) (8+w+1) (8+w) =
    corner x 0 0 + corner x 0 (9+w) + corner x (9+h) 0 + corner x (9+h) (9+w)
    + sides (transpose x) w h := by
  unfold edge sides correction
  rw [swap x 9 0 h 9, swap x 9 (9+w) h 9]
  ring

variable {h w : ℕ}
theorem account (x : Board (9+h+9) (9+w+9)) :
    edge (cells x) h 0 8 9 + edge (cells x) h (9+w) (8+w+1) (8+w) +
    line (price (cells x) h) 9 w =
    5*(wt x : ℤ) - ↑(2*(9+h+9)*(9+w+9)+2*(9+h+9)+2*(9+w+9) : ℕ) := by
  rw [horizontal,vertical,board_partition]
  ring

theorem single (f : ℕ → ℤ) (a : ℕ) : line f a 1 = f a := by simp [line]

def leftCost (x : Plane) (h l : ℕ) (pot : ℤ) :=
  17*(edge x h 0 8 9 + line (price x h) 9 l + d x h (9+l)) + pot

def rightCost (x : Plane) (h w l r : ℕ) (pot : ℤ) :=
  17*(edge x h (9+w) (8+w+1) (8+w) + line (price x h) (9+l+1) r + d x h (9+l)) + pot

theorem split_price (x : Plane) (h l r : ℕ) :
    line (price x h) 9 (l+1+r) =
      line (price x h) 9 l + price x h (9+l) + line (price x h) (9+l+1) r := by
  rw [split,split _ _ l 1,single,Nat.add_assoc 9 l 1]

theorem budget_identity (x : Board (9+h+9) (9+w+9)) (l r : ℕ) (len : w=l+1+r)
    (u v : ℤ) :
    leftCost (cells x) h l u + rightCost (cells x) h w l r v =
      17*(5*(wt x : ℤ) - ↑(2*(9+h+9)*(9+w+9)+2*(9+h+9)+2*(9+w+9) : ℕ)) +
      (u+v+17*(d (cells x) h (9+l) - tenth (cells x) h (9+l))) -
      17*center (cells x) h (9+l) := by
  subst w
  rw [← account,split_price]
  unfold leftCost rightCost
  rw [price]
  ring

theorem center_ge (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (l : ℕ) (hl : l < w) : 0 ≤ center (cells x) h (9+l) := by
  unfold center line transpose
  apply sum_nonneg
  intro i hi
  have := mem_range.mp hi
  exact nonnegative x hx (9+i) (9+l) (by omega) (by omega) (by omega) (by omega)

theorem budget (x : Board (9+h+9) (9+w+9)) (hx : Legal x) (l r : ℕ)
    (len : w=l+1+r) (u v : ℤ)
    (pot : u+v+17*(d (cells x) h (9+l)-tenth (cells x) h (9+l)) ≤ 0) :
    leftCost (cells x) h l u + rightCost (cells x) h w l r v ≤
      17*(5*(wt x : ℤ) - ↑(2*(9+h+9)*(9+w+9)+2*(9+h+9)+2*(9+w+9) : ℕ)) := by
  rw [budget_identity _ l r len]
  have := center_ge x hx l (by omega)
  omega

#print axioms account
#print axioms budget_identity
#print axioms budget
end RectangleAudit.Ledger

