import Done16
namespace RectangleAudit
open Filter Topology
noncomputable section
theorem exact16 (n : Nat) (hn : 302062 ≤ n) : G 16 n = target 16 n := by
  let P := Double.Memo.table (m:=16) Double.verified16
  have h : Double.Finish P := Double.finish_ok P Double.verified16.terminal (Double.joined_all (by decide) (by decide))
  exact le_antisymm (upper14 16 n (by decide) (by omega)) (Double.from_table (by decide) (by decide) P h hn)
theorem optimal16 :
    Tendsto (fun n : Nat => (A 16 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  Double.root16 0
#check Double.root16
#check optimal16
#print axioms exact16
#print axioms Double.root16
#print axioms optimal16
end
end RectangleAudit

