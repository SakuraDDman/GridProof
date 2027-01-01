import ExactMiddle
import RootFromWeight
namespace RectangleAudit
open Filter Topology
theorem middle_root (m : Nat) (lo : 21 ≤ m) (hi : m ≤ 63) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  apply root_from_weight m (by omega) _ j
  filter_upwards [eventually_ge_atTop 470] with n hn
  exact exact_middle m n lo hi hn

theorem optimal_middle (m : Nat) (lo : 21 ≤ m) (hi : m ≤ 63) :
    Tendsto (fun n : Nat => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := middle_root m lo hi 0
#print axioms exact_middle
#print axioms middle_root
#print axioms optimal_middle
end RectangleAudit
