import Std

/- Arithmetic layer of the fixed-excess theorem. All finite graph bounds
   are explicit hypotheses. Width and excess are signed to permit
   evaluation of the counting polynomials before their first support. -/
namespace StripCost

structure Pieces (e d p x r g : Int) : Prop where
  returns : 0 ≤ d
  budget : 17 + 2*d ≤ e
  gap : g ≤ 9*(d+1)
  slack : p+x+r ≤ 5*e - 79 - 7*d
  noReturns : d = 0 → r = 0
  longEnd : d = 0 → (25 ≤ p ∨ 24 ≤ x) → p+x ≤ 5*e - 85

variable {e d p x r g n : Int}

theorem degreeBound (h : Pieces e d p x r g) :
    d ≤ (e - 17) / 2 := by
  have := h.budget
  omega

theorem lastPossible (h : Pieces e d p x r g) :
    p+x+r+g-10*(d+1) ≤ max 46 (5*e-86) := by
  have := h.returns
  have := h.gap
  have := h.slack
  by_cases hd : d = 0
  · have := h.noReturns hd
    by_cases hl : 25 ≤ p ∨ 24 ≤ x
    · have := h.longEnd hd hl
      omega
    · omega
  · omega

theorem stable (h : Pieces e d p x r g)
    (hn : max 48 (5*e - 84) ≤ n) (t : Int)
    (ht : n = p+x+r+g+10*t) : -d ≤ t := by
  have := lastPossible h
  omega

theorem noAvoid (h : 49 ≤ n → 84 ≤ 5*e-n)
    (hn : max 48 (5*e-84) < n) : False := by
  have := h (by omega)
  omega

theorem uniformBound {j : Int} (he : e ≤ 26 + 10*j)
    (hn : max 48 (46+50*j) < n) : max 48 (5*e-84) < n := by
  omega

theorem maxDegree {j : Int} (he : e ≤ 26 + 10*j)
    (h : Pieces e d p x r g) : d ≤ 4 + 5*j := by
  have := degreeBound h
  omega

theorem sharpFamily (t : Int) (ht : 1 ≤ t) :
    let m := 26 + 50*t
    let a := 22 + 10*t
    m = 5*a - 84 ∧ m > 48 ∧ m % 10 = (3*a) % 10 := by
  dsimp
  omega

end StripCost
