import MemoOK15
import MemoSeed15
import BaseRows15
import Edge15_19
import Edge15_18
import Edge15_17
import Edge15_16
import Edge15_15
import Edge15_14
import Edge15_13
import Edge15_12
import Edge15_11
import Edge15_10
import Edge15_9
import Edge15_8
import Edge15_7
import Edge15_6
import Edge15_5
import Edge15_4
import Edge15_3
import Edge15_2
import Edge15_1
import Edge15_0
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def data15 : Nat → Catalog
  | 0 => Phase15_0
  | 1 => Phase15_1
  | 2 => Phase15_2
  | 3 => Phase15_3
  | 4 => Phase15_4
  | 5 => Phase15_5
  | 6 => Phase15_6
  | 7 => Phase15_7
  | 8 => Phase15_8
  | 9 => Phase15_9
  | 10 => Phase15_10
  | 11 => Phase15_11
  | 12 => Phase15_12
  | 13 => Phase15_13
  | 14 => Phase15_14
  | 15 => Phase15_15
  | 16 => Phase15_16
  | 17 => Phase15_17
  | 18 => Phase15_18
  | 19 => Phase15_19
  | _ => .nil
open Filter Topology
theorem verified15 : Memo.Checked 15 (budgetOf 15) (withLoop 15 20 data15) := by
  apply Memo.bridge (by decide) (by decide) (by decide)
  · exact Rapid.cheapInit (L:=12254) (by decide) SeedIndexed15 BaseRows15
  intro r hr
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 ∨ r=15 ∨ r=16 ∨ r=17 ∨ r=18 ∨ r=19 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB15.certified Edge15_0
  · exact Rapid.fromComplete (by decide) (by decide) Rapid.DB15.certified Edge15_1
  · exact Memo.fromPass (by decide) (by decide) Edge15_2
  · exact Memo.fromPass (by decide) (by decide) Edge15_3
  · exact Memo.fromPass (by decide) (by decide) Edge15_4
  · exact Memo.fromPass (by decide) (by decide) Edge15_5
  · exact Memo.fromPass (by decide) (by decide) Edge15_6
  · exact Memo.fromPass (by decide) (by decide) Edge15_7
  · exact Memo.fromPass (by decide) (by decide) Edge15_8
  · exact Memo.fromPass (by decide) (by decide) Edge15_9
  · exact Memo.fromPass (by decide) (by decide) Edge15_10
  · exact Memo.fromPass (by decide) (by decide) Edge15_11
  · exact Memo.fromPass (by decide) (by decide) Edge15_12
  · exact Memo.fromPass (by decide) (by decide) Edge15_13
  · exact Memo.fromPass (by decide) (by decide) Edge15_14
  · exact Memo.fromPass (by decide) (by decide) Edge15_15
  · exact Memo.fromPass (by decide) (by decide) Edge15_16
  · exact Memo.fromPass (by decide) (by decide) Edge15_17
  · exact Memo.fromPass (by decide) (by decide) Edge15_18
  · exact Memo.fromPass (by decide) (by decide) Edge15_19
theorem root15 (j : Nat) : Tendsto (fun n : Nat => (A 15 j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) :=
  Memo.finish (by decide) (by decide) verified15 j
#print axioms root15

end
end RectangleAudit.Double
