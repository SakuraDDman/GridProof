import MeetPair
import Transfer14
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Filter Topology
noncomputable section
variable {m n : Nat}
def priceAt (P : PrefixTable m) (i : Nat) (p : Duo) :=
  rounded m i (P.lookup (30+i%5) p - balance m p)
def barrier (m r : Nat) : Int :=
  300*(2*(m:Int)-((2*m+(2*m+2)*r)%5:Nat)-(if m%5=4 ∧ r=4 then 5 else 0)-5)
def Finish (P : PrefixTable m) :=
  ∀ p q, meetable m p q → ∀ a b : Nat, a<5 → b<5 →
    barrier m ((a+b)%5) < priceAt P a q + priceAt P b (opposite p q)
theorem threshold (x : Board m n) (bad : wt x < target m n) :
    frontCost x n ≤ barrier m (n%5) := by
  rw [prefix_total]
  unfold target at bad
  unfold barrier
  have e : (2*m+(2*m+2)*(n%5))%5=(2*m*n+2*m+2*n)%5 := by
    rw [show 2*m*n+2*m+2*n=2*m+(2*m+2)*n by ring]
    simp only [Nat.add_mod,Nat.mul_mod,Nat.mod_mod]
  rw [e]
  have u : 5*wt x+5+(if m%5=4 ∧ n%5=4 then 5 else 0)+(2*m*n+2*m+2*n)%5 ≤
      2*m*n+2*m+2*n := by split_ifs at * <;> omega
  have v := Int.ofNat_le.mpr u
  generalize (2*m*n+2*m+2*n)%5=k at *
  split_ifs at * <;> push_cast at v <;> linarith

theorem price_bound (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n) (P : PrefixTable m)
    (hx : Legal x) (r : Nat) (l : 30 ≤ r) (h : r<n) :
    priceAt P (r%5) (pairAt lo x (r+1)) ≤ frontCost x r := by
  have u := front_lower lo hi x P hx r h
  simpa only [phaseAt,if_neg (Nat.not_lt.mpr l),priceAt,rounded,Nat.mod_mod] using u

theorem from_table (lo : 14 ≤ m) (hi : m ≤ 17) (P : PrefixTable m) (done : Finish P)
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
  rw [split_at x r (by omega)] at e
  exact (not_lt.mpr (threshold x bad)) (c.trans_le e)

theorem root_table (lo : 14 ≤ m) (hi : m ≤ 17) (P : PrefixTable m) (done : Finish P)
    (j : Nat) : Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  apply transfer14 m lo _ j
  filter_upwards [eventually_ge_atTop 302062] with n hn
  exact from_table lo hi P done hn
#print axioms root_table
end
end RectangleAudit.Double
