import Done14
namespace RectangleAudit
open Filter Topology
noncomputable section
theorem exact14 (n : Nat) (hn : 302062 ≤ n) : G 14 n = target 14 n := by
  let P := Double.assemble (m:=14) le_rfl (by decide) Double.done14
  have h : Double.Finish P := Double.finish_ok P Double.done14.terminal (Double.joined_all le_rfl (by decide))
  exact le_antisymm (upper14 14 n le_rfl (by omega)) (Double.from_table le_rfl (by decide) P h hn)
theorem optimal14 :
    Tendsto (fun n : Nat => (A 14 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  Double.root14 0
#check Double.root14
#check optimal14
#print axioms exact14
#print axioms Double.root14
#print axioms optimal14
end
end RectangleAudit
