import SmallDone11
import SmallDone12
import Audit13
namespace RectangleAudit
open Filter Topology
theorem audited_roots (m j : Nat) (h : 11 ≤ m ∧ m ≤ 14 ∨ 18 ≤ m) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  rcases (show m=11 ∨ m=12 ∨ m=13 ∨ m=14 ∨ 18≤m by omega) with rfl|rfl|h'
  · exact Half.root11 j
  · exact Half.root12 j
  exact reviewed_roots m j h'
theorem audited_optimum (m : Nat) (h : 11 ≤ m ∧ m ≤ 14 ∨ 18 ≤ m) :
    Tendsto (fun n : Nat => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := audited_roots m 0 h
#check Half.exact11
#check Half.exact12
#check audited_optimum
#print axioms Half.exact11
#print axioms Half.exact12
#print axioms audited_roots
#print axioms audited_optimum
end RectangleAudit
