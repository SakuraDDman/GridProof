import MemoOK17
import MemoSeed17
import BaseRows17
import Edge17_21
import Edge17_20
import Edge17_19
import Edge17_18
import Edge17_17
import Edge17_16
import Edge17_15
import Edge17_14
import Edge17_13
import Edge17_12
import Edge17_11
import Edge17_10
import Edge17_9
import Edge17_8
import Edge17_7
import Edge17_6
import Edge17_5
import Edge17_4
import Edge17_3
import Edge17_2
import Edge17_1
import Edge17_0
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def data17 : Nat → Catalog
  | 0 => Phase17_0
  | 1 => Phase17_1
  | 2 => Phase17_2
  | 3 => Phase17_3
  | 4 => Phase17_4
  | 5 => Phase17_5
  | 6 => Phase17_6
  | 7 => Phase17_7
  | 8 => Phase17_8
  | 9 => Phase17_9
  | 10 => Phase17_10
  | 11 => Phase17_11
  | 12 => Phase17_12
  | 13 => Phase17_13
  | 14 => Phase17_14
  | 15 => Phase17_15
  | 16 => Phase17_16
  | 17 => Phase17_17
  | 18 => Phase17_18
  | 19 => Phase17_19
  | 20 => Phase17_20
  | 21 => Phase17_21
  | _ => .nil
open Filter Topology
theorem verified17 : Memo.Checked 17 (budgetOf 17) (withLoop 17 22 data17) := by
  apply Memo.bridge (by decide) (by decide) (by decide)
  · exact Rapid.cheapInit (L:=12854) (by decide) SeedIndexed17 BaseRows17
  intro r hr
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 ∨ r=15 ∨ r=16 ∨ r=17 ∨ r=18 ∨ r=19 ∨ r=20 ∨ r=21 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_0
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_1
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_2
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_3
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_4
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_5
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_6
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_7
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_8
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_9
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_10
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_11
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_12
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_13
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_14
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_15
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_16
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_17
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_18
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_19
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_20
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB17.certified Edge17_21
theorem root17 (j : Nat) : Tendsto (fun n : Nat => (A 17 j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) :=
  Memo.finish (by decide) (by decide) verified17 j
#print axioms root17

end
end RectangleAudit.Double
