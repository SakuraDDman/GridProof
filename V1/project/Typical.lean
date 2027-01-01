import PaintWeight
import Penalty
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Finset Band Window CutData Torus Rigidity
noncomputable section
variable {h w : Nat}

def allowance (h j : Nat) := 1438 + 630*h + 75*(9+j)
theorem few_errors (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (j : Nat) (hw : wt x ≤ G (9+h+9) (9+w+9) + j) :
    total (9+w+9) (errors x) ≤ allowance h j := by
  apply errors_bound x hx (9+j)
  have t := Paint.upper (m:=9+h+9) (n:=9+w+9) (by omega) (by omega)
  omega

theorem typical (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (hh : 9 ≤ h) (j : Nat) (hw : wt x ≤ G (9+h+9) (9+w+9) + j) :
    ∃ bad : Finset Nat, bad.card ≤ 13*allowance h j ∧
    ∀ s ∈ starts (9+w+9), s ∉ bad →
    ∃ l r : Line, ∀ i k : Nat, 8+i+8 < 9+h+9 → k ≤ 8 →
      cells x (8+i) (s-1+2+k) =
        diagram l r (plus (phase i) (phase k)) (minus (phase i) (phase k)) := by
  refine ⟨marked (9+w+9) (errors x),(marked_le _ _).trans (Nat.mul_le_mul_left 13
    (few_errors x hx j hw)),?_⟩
  intro s hs ok
  obtain ⟨lo,hi⟩ := mem_Icc.mp hs
  have no (t : Nat) (a : s-1 ≤ t) (b : t ≤ s-1+12) : errors x (t+1) = 0 :=
    zero_of_unmarked (by omega) (by omega) (by omega) (by omega) ok
  apply Phases.physical x hx hh (by omega) (by omega)
  · exact fun bot i a b => exact_edge x hx bot i (by omega) (no i a b)
  intro t a b
  have e := no t a b
  unfold errors at e
  have z := column_zero x hx (t+1) (by omega) (by omega) (by omega)
  unfold center line transpose
  apply sum_eq_zero
  intro i hi
  exact z i (by have := mem_range.mp hi; omega)
#print axioms few_errors
#print axioms typical
end
end RectangleAudit.Stationary
