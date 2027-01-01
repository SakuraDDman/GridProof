import Done15
namespace RectangleAudit
open Filter Topology
noncomputable section
theorem exact15 (n : Nat) (hn : 302062 ≤ n) : G 15 n = target 15 n := by
  let P := Double.Memo.table (m:=15) Double.verified15
  have h : Double.Finish P := Double.finish_ok P Double.verified15.terminal (Double.joined_all (by decide) (by decide))
  exact le_antisymm (upper14 15 n (by decide) (by omega)) (Double.from_table (by decide) (by decide) P h hn)
theorem optimal15 :
    Tendsto (fun n : Nat => (A 15 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  Double.root15 0
#check Double.root15
#check optimal15
#print axioms exact15
#print axioms Double.root15
#print axioms optimal15
end
end RectangleAudit

