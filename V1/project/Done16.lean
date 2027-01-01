import MemoOK16
import MemoSeed16
import BaseRows16
import Edge16_14
import Edge16_13
import Edge16_12
import Edge16_11
import Edge16_10
import Edge16_9
import Edge16_8
import Edge16_7
import Edge16_6
import Edge16_5
import Edge16_4
import Edge16_3
import Edge16_2
import Edge16_1
import Edge16_0
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def data16 : Nat → Catalog
  | 0 => Phase16_0
  | 1 => Phase16_1
  | 2 => Phase16_2
  | 3 => Phase16_3
  | 4 => Phase16_4
  | 5 => Phase16_5
  | 6 => Phase16_6
  | 7 => Phase16_7
  | 8 => Phase16_8
  | 9 => Phase16_9
  | 10 => Phase16_10
  | 11 => Phase16_11
  | 12 => Phase16_12
  | 13 => Phase16_13
  | 14 => Phase16_14
  | _ => .nil
open Filter Topology
theorem verified16 : Memo.Checked 16 (budgetOf 16) (withLoop 16 15 data16) := by
  apply Memo.bridge (by decide) (by decide) (by decide)
  · exact Rapid.cheapInit (L:=12482) (by decide) SeedIndexed16 BaseRows16
  intro r hr
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_0
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_1
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_2
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_3
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_4
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_5
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_6
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_7
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_8
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_9
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_10
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_11
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_12
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_13
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB16.certified Edge16_14
theorem root16 (j : Nat) : Tendsto (fun n : Nat => (A 16 j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) :=
  Memo.finish (by decide) (by decide) verified16 j
#print axioms root16

end
end RectangleAudit.Double
