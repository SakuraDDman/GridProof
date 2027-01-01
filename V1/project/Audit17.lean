import Done17
namespace RectangleAudit
open Filter Topology
noncomputable section
theorem exact17 (n : Nat) (hn : 302062 ≤ n) : G 17 n = target 17 n := by
  let P := Double.Memo.table (m:=17) Double.verified17
  have h : Double.Finish P := Double.finish_ok P Double.verified17.terminal (Double.joined_all (by decide) (by decide))
  exact le_antisymm (upper14 17 n (by decide) (by omega)) (Double.from_table (by decide) (by decide) P h hn)
theorem optimal17 :
    Tendsto (fun n : Nat => (A 17 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  Double.root17 0
#check Double.root17
#check optimal17
#print axioms exact17
#print axioms Double.root17
#print axioms optimal17
end
end RectangleAudit

