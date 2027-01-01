import ThirteenPhysical
import ThirteenTransfer
namespace RectangleAudit.Thirteen
open Finset StripGeneral.Rectangle Band Filter Topology
open Double (Duo matched readPair hop fare opposite meetable beginPair phaseAt nextPhase phase_inc phase_lt
  rounded round_sound frontCost barrier split_at threshold)
noncomputable section
def delta (m : Nat) (p q : Duo) := fare m p - balance m p + balance m q
structure PrefixTable (m : Nat) where
  limit : Int
  lookup : Nat → Duo → Int
  bounded : ∀ r p, r<35 → lookup r p ≤ limit+1
  init : ∀ p, beginPair m p → lookup 0 p ≤ balance m p
  cover : ∀ r p q, r<35 → lookup r p ≤ limit → hop m p q →
    lookup (nextPhase r) q ≤ lookup r p + delta m p q
variable {m n : Nat} (lo : 13 ≤ m) (hi : m ≤ 13) (x : Board m n)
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
    have inc : account lo x (r+1) ≤ account lo x (r+2) := by
      have z := step lo x hi hx (r+1) (by omega) hr.le
      have f : 0 ≤ (Double.flag (stretch lo x) (r+1):Int) := by positivity
      simp only [account,Nat.add_sub_cancel,show r+2-1=r+1 by omega,frontCost,sum_range_succ]
      change credit lo x (r+1) + _ ≤ Double.charge x (r+1) + credit lo x (r+2) at z
      omega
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
omit hi
def priceAt (P : PrefixTable m) (i : Nat) (p : Duo) :=
  rounded m i (P.lookup (30+i%5) p - balance m p)
def Finish (P : PrefixTable m) :=
  ∀ p q, meetable m p q → ∀ a b : Nat, a<5 → b<5 →
    barrier m ((a+b)%5) < priceAt P a q + priceAt P b (opposite p q)
theorem price_bound (lo : 13 ≤ m) (hi : m ≤ 13) (x : Board m n) (P : PrefixTable m)
    (hx : Legal x) (r : Nat) (l : 30 ≤ r) (h : r<n) :
    priceAt P (r%5) (pairAt lo x (r+1)) ≤ frontCost x r := by
  have u := front_lower lo hi x P hx r h
  simpa only [phaseAt,if_neg (Nat.not_lt.mpr l),priceAt,rounded,Nat.mod_mod] using u

theorem from_table (lo : 13 ≤ m) (hi : m ≤ 13) (P : PrefixTable m) (done : Finish P)
    (hn : 302062 ≤ n) : target m n ≤ G m n := by
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=m) (n:=n) _).mp rfl).2
  rw [← eq]
  by_contra! bad
  obtain ⟨r,l,h,u⟩ := middle_cut lo hi x hx bad.le hn
  have a := price_bound lo hi x P hx r l (by omega)
  have b := price_bound lo hi (back x) P (back_legal x hx) (n-r) (by omega) (by omega)
  rw [opposite_pair lo x r (by omega)] at b
  have c := done _ _ u (r%5) ((n-r)%5) (by omega) (by omega)
  rw [show (r%5+(n-r)%5)%5=n%5 by omega] at c
  have e := add_le_add a b
  rw [show back x=Double.back x by rfl,split_at x r (by omega)] at e
  exact (not_lt.mpr (threshold x bad)) (c.trans_le e)

theorem root_table (lo : 13 ≤ m) (hi : m ≤ 13) (P : PrefixTable m) (done : Finish P)
    (j : Nat) : Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  apply transfer13 m (by omega) _ j
  filter_upwards [eventually_ge_atTop 302062] with n hn
  exact from_table lo hi P done hn
#print axioms root_table
end
end RectangleAudit.Thirteen


