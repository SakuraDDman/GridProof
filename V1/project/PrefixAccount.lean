import PriorRow
import RoundPrice
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m n : Nat} (lo : 14 ≤ m) (x : Board m n)
def reserve (t : Nat) :=
  book (state lo x false t) + book (state lo x true t) +
  loss m (line x t) - loss m (inferred lo x t)
def debit (b : Bool) (t : Nat) :=
  cost (fun i => line x t (rowAt m b i)) + book (state lo x b (t+1)) - book (state lo x b t)
def account (t : Nat) := frontCost x (t-1) + reserve lo x t

theorem debit_nn (hx : Legal x) (b : Bool) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    0 ≤ debit lo x b t := by
  have h := side lo x hx b t l r
  unfold debit
  unfold Stationary.fine at h
  split at h <;> omega

theorem loss_prior (hi : m ≤ 17) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    loss m (inferred lo x t) ≤ loss m (line x (t-1)) := by
  apply sum_le_sum
  intro i _
  exact mul_le_mul_of_nonneg_left (inferred_ok lo x hi hx t l r (5+i.val) (by omega) (by omega)).1
    (Int.natCast_nonneg _)

theorem charge_safe (hi : m ≤ 17) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t < n) :
    account lo x t + debit lo x false t + debit lo x true t ≤ account lo x (t+1) := by
  have h := combine m lo hi (inferred lo x t) (line x t) (line x (t+1))
    (fun i a b => (inferred_ok lo x hi hx t l r.le i a b).2)
  have z := loss_prior lo x hi hx (t+1) (by omega) r
  have e : frontCost x t = frontCost x (t-1) + charge x t := by
    obtain ⟨u,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t≠0)
    unfold frontCost
    rw [sum_range_succ,Nat.succ_sub_one]
  unfold account reserve debit
  simp only [rowAt,Bool.false_eq_true,if_false,if_true,Nat.add_sub_cancel] at z ⊢
  rw [e]
  unfold charge
  linarith

theorem discarded (hi : m ≤ 17) (hx : Legal x) {s t : Nat}
    (l : 1 ≤ s) (h : s ≤ t) (r : t ≤ n) :
    account lo x s ≤ account lo x t := by
  induction t, h using Nat.le_induction with
  | base => exact le_rfl
  | succ k hk ih =>
    have a := charge_safe lo x hi hx k (by omega) r
    have b := debit_nn lo x hx false k (by omega) (by omega)
    have c := debit_nn lo x hx true k (by omega) (by omega)
    have := ih (by omega)
    omega
#print axioms discarded
#print axioms charge_safe
end
end RectangleAudit.Double
