import OrderedPair
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band
noncomputable section
def phaseAt (r : Nat) := if r<30 then r else 30+r%5
def nextPhase (r : Nat) := if r=34 then 30 else r+1
theorem phase_inc (r : Nat) : phaseAt (r+1) = nextPhase (phaseAt r) := by
  unfold phaseAt nextPhase
  split_ifs <;> omega
theorem phase_lt (r : Nat) : phaseAt r < 35 := by unfold phaseAt; split <;> omega
def beginPair (m : Nat) (p : Duo) := matched m p ∧ initial p.1 ∧ initial p.2
def delta (m : Nat) (p q : Duo) := fare m p - balance m p + balance m q
structure PrefixTable (m : Nat) where
  limit : Int
  lookup : Nat → Duo → Int
  bounded : ∀ r p, r<35 → lookup r p ≤ limit+1
  init : ∀ p, beginPair m p → lookup 0 p ≤ balance m p
  cover : ∀ r p q, r<35 → lookup r p ≤ limit → hop m p q →
    lookup (nextPhase r) q ≤ lookup r p + delta m p q
variable {m n : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n)
theorem firstPair : beginPair m (pairAt lo x 1) := by
  refine ⟨paired lo x 1,?_,?_⟩ <;> intro i <;>
    change cap _ i - 0 = cap _ i <;> rfl
include hi
theorem account_step (r : Nat) :
    account lo x (r+2) = account lo x (r+1) +
      delta m (pairAt lo x (r+1)) (pairAt lo x (r+2)) := by
  unfold delta account
  rw [pair_fare lo hi,pair_balance lo hi,pair_balance lo hi]
  simp only [Nat.add_sub_cancel,show r+2-1=r+1 by omega,frontCost]
  rw [sum_range_succ]
  ring
theorem covered (P : PrefixTable m) (hx : Legal x) (r : Nat) (hr : r<n) :
    P.lookup (phaseAt r) (pairAt lo x (r+1)) ≤ account lo x (r+1) := by
  induction r with
  | zero =>
    have e := P.init _ (firstPair lo x)
    rw [pair_balance lo hi] at e
    simpa [account,frontCost,phaseAt] using e
  | succ r ih =>
    have prev := ih (by omega)
    have inc := discarded lo x hi hx (s:=r+1) (t:=r+2) (by omega) (by omega) hr
    by_cases h : P.lookup (phaseAt r) (pairAt lo x (r+1)) ≤ P.limit
    · have u := P.cover _ _ _ (phase_lt r) h (pair_move lo hi x hx (r+1) (by omega) hr.le)
      rw [phase_inc,account_step lo hi x r]
      exact u.trans (add_le_add_left prev _)
    apply le_trans (P.bounded _ _ (phase_lt _))
    exact le_trans (by omega : P.limit+1 ≤ account lo x (r+1)) inc
theorem front_lower (P : PrefixTable m) (hx : Legal x) (r : Nat) (hr : r<n) :
    rounded m r (P.lookup (phaseAt r) (pairAt lo x (r+1)) - balance m (pairAt lo x (r+1))) ≤
      frontCost x r := by
  apply round_sound
  rw [pair_balance lo hi]
  have h := covered lo hi x P hx r hr
  unfold account at h
  rw [Nat.add_sub_cancel] at h
  omega
#print axioms front_lower
end
end RectangleAudit.Double

