import Nineteen
import TwentyRoot
namespace RectangleAudit
open Filter Topology

theorem exact_from_19 (m n : Nat) (lo : 19 ≤ m) (hn : 470 ≤ n) :
    G m n = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) := by
  by_cases hi : 21 ≤ m
  · exact exact_from_21 m n hi hn
  apply le_antisymm (Pump.upper m n (by omega) (by omega))
  change target m n ≤ G m n
  rcases (show m=19 ∨ m=20 by omega) with rfl|rfl
  · simpa only [show 9+(n-18)+9=n by omega] using Narrow.lower19 (w:=n-18) (by omega)
  · simpa only [show 9+(n-18)+9=n by omega] using Twenty.lower20 (w:=n-18) (by omega)

theorem root_from_19 (m : Nat) (lo : 19 ≤ m) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  apply root_from_weight m (by omega) _ j
  filter_upwards [eventually_ge_atTop 470] with n hn
  exact exact_from_19 m n lo hn

theorem optimal_from_19 (m : Nat) (lo : 19 ≤ m) :
    Tendsto (fun n : Nat => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := root_from_19 m lo 0
#print axioms exact_from_19
#print axioms root_from_19
#print axioms optimal_from_19
end RectangleAudit
