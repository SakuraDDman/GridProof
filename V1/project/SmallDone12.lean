import SmallEnds12
import SmallFees12
import Scan12U0
import Scan12U1
import Scan12U2
import Scan12U3
import Scan12U4
import Scan12U5
import Scan12L0
import Scan12L1
import Scan12L2
import Scan12L3
import Scan12L4
import Scan12L5
import Swap12P
import Swap12Q
import SmallRoot
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
open Filter Topology
noncomputable def cert12 : Transfer 6 where
  H := H
  U := fun a => [U0,U1,U2,U3,U4,U5,U6].getD a U0
  L := fun a => [L0,L1,L2,L3,L4,L5,L6].getD a L0
  firstSwap := swapP
  midSwap := swapQ
  upper := by
    intro a h
    rcases (show a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
    · exact scan12U0
    · exact scan12U1
    · exact scan12U2
    · exact scan12U3
    · exact scan12U4
    · exact scan12U5
  lower := by
    intro a h
    rcases (show a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
    · exact scan12L0
    · exact scan12L1
    · exact scan12L2
    · exact scan12L3
    · exact scan12L4
    · exact scan12L5
theorem linked12 : ∃ P : Price 12, Linked P M12.graph :=
  realize M12.graph cert12 (by decide) rfl M12.seams M12.edges stops12 match12 fees12
theorem exact12 (n : Nat) (h : 4426 ≤ n) : G 12 n = smallTarget 12 n := by
  obtain ⟨P,_⟩ := linked12
  exact board_exact _ _ (by decide) h P
theorem root12 (j : Nat) : Tendsto (fun n : Nat => (A 12 j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨P,e⟩ := linked12
  exact RectangleAudit.Small.root e M12.weights (by decide) j
#print axioms linked12
#print axioms exact12
#print axioms root12
end RectangleAudit.Half
