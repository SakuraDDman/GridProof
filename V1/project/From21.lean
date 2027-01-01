import ConeAll
namespace RectangleAudit
open Filter Topology
theorem exact_from_21 (m n : Nat) (lo : 21 ≤ m) (hn : 470 ≤ n) :
    G m n = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) := by
  by_cases hi : m ≤ 63
  · exact exact_middle m n lo hi hn
  simpa only [show 9+(m-18)+9=m by omega,show 9+(n-18)+9=n by omega,target] using
    Cone.exact_bound (h:=m-18) (w:=n-18) (by omega) (Cone.bound_all (by omega)) (by omega)

theorem root_from_21 (m : Nat) (lo : 21 ≤ m) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  apply root_from_weight m (by omega) _ j
  filter_upwards [eventually_ge_atTop 470] with n hn
  exact exact_from_21 m n lo hn

theorem optimal_from_21 (m : Nat) (lo : 21 ≤ m) :
    Tendsto (fun n : Nat => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := root_from_21 m lo 0
#print axioms exact_from_21
#print axioms root_from_21
#print axioms optimal_from_21
end RectangleAudit
