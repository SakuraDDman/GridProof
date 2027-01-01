import Projection
import Window
namespace RectangleAudit.Ledger
open Finset Window

def fullSide (x : Plane) (n a b c : ℕ) :=
  5*box x a 0 9 n - 19*n - line (x b) 0 n + line (x c) 0 n

def freeSide (x : Plane) (h a b c : ℕ) :=
  5*box x 9 a h 9 - 19*h - line (transpose x b) 9 h + line (transpose x c) 9 h +
    line (x 8) a 9 - line (x 9) a 9 + line (x (8+h+1)) a 9 - line (x (8+h)) a 9

variable {h w : ℕ}
theorem reconcile (x : Plane) (h w : ℕ) :
    fullSide x (9+w+9) 0 8 9 + fullSide x (9+w+9) (9+h) (8+h+1) (8+h) +
    freeSide x h 0 8 9 + freeSide x h (9+w) (8+w+1) (8+w) =
    edge x h 0 8 9 + edge x h (9+w) (8+w+1) (8+w) + sides x h w + 36 := by
  unfold fullSide freeSide edge sides correction corner
  simp only [cols x _ 0 9 (9+w) 9, cols x _ 0 9 9 w, split _ 0 (9+w) 9,
    split _ 0 9 w, Nat.zero_add]
  push_cast
  ring

theorem real_accounting (x : Board (9+h+9) (9+w+9)) (hx : Legal x) :
    Accounting (9+w+9) (column x)
      (5*(wt x : ℤ) - ↑(2*(9+h+9)*(9+w+9)+2*(9+h+9)+2*(9+w+9) : ℕ))
      (fullSide (cells x) (9+w+9) 0 8 9) (fullSide (cells x) (9+w+9) (9+h) (8+h+1) (8+h))
      (freeSide (cells x) h 0 8 9) (freeSide (cells x) h (9+w) (8+w+1) (8+w)) := by
  unfold Accounting
  rw [column_sum x hx, show 9+h+9-18=h by omega,show 9+w+9-18=w by omega,
    ← account x, horizontal, reconcile]
  ring

theorem locate (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (hn : 470 ≤ 9+w+9) (hw : wt x < target (9+h+9) (9+w+9))
    (a b : Window.Side)
    (ha : FullBound (9+w+9) a (fullSide (cells x) (9+w+9) 0 8 9))
    (hb : FullBound (9+w+9) b (fullSide (cells x) (9+w+9) (9+h) (8+h+1) (8+h)))
    (hl : -4 ≤ freeSide (cells x) h 0 8 9)
    (hr : -4 ≤ freeSide (cells x) h (9+w) (8+w+1) (8+w)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧
      Clean a b (column x) (l+4) ∧ center (cells x) h (9+l) = 0 := by
  obtain ⟨s,hs,he,_,_,good⟩ := common_of_lighter x a b _ _ _ _ _ hn hw ha hb hl hr
    (real_accounting x hx)
  refine ⟨s-4,w-(s-4)-1,by omega,by omega,by omega,by rwa [show s-4+4=s by omega],?_⟩
  have z := (good (s+6) (by omega) (by omega)).2.2.2.2
  have eq := column_zero x hx (s+6) (by omega) (by omega) z
  unfold center line transpose
  apply sum_eq_zero
  intro i hi
  rw [show 9+(s-4)=s+6-1 by omega]
  exact eq i (by have := mem_range.mp hi; omega)

#print axioms real_accounting
#print axioms locate
end RectangleAudit.Ledger
