import Done13
import Audit14
namespace RectangleAudit
open Filter Topology
noncomputable section
theorem exact13 (n : Nat) (hn : 302062 ≤ n) : G 13 n = target 13 n :=
  le_antisymm (upper13 n (by omega))
    (Thirteen.from_table le_rfl le_rfl Thirteen.table13 Thirteen.end13 hn)
theorem optimal13 :
    Tendsto (fun n : Nat => (A 13 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := Thirteen.root13 0
theorem reviewed_roots (m j : Nat) (h : m=13 ∨ m=14 ∨ 18 ≤ m) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  rcases h with rfl|rfl|hm
  · exact Thirteen.root13 j
  · exact Double.root14 j
  exact root_from_18 m hm j
#check Thirteen.root13
#check optimal13
#print axioms exact13
#print axioms optimal13
#print axioms reviewed_roots
end
end RectangleAudit
