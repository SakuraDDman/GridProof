import SmallEnds11
import SmallFees11
import Scan11U0
import Scan11U1
import Scan11U2
import Scan11U3
import Scan11U4
import Scan11L0
import Scan11L1
import Scan11L2
import Scan11L3
import Scan11L4
import Scan11L5
import Swap11P
import Swap11Q
import SmallRoot
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
open Filter Topology
noncomputable def cert11 : Transfer 5 where
  H := H
  U := fun a => [U0,U1,U2,U3,U4,U5].getD a U0
  L := fun a => [L0,L1,L2,L3,L4,L5,L6].getD a L0
  firstSwap := swapP
  midSwap := swapQ
  upper := by
    intro a h
    rcases (show a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 by omega) with rfl|rfl|rfl|rfl|rfl
    · exact scan11U0
    · exact scan11U1
    · exact scan11U2
    · exact scan11U3
    · exact scan11U4
  lower := by
    intro a h
    rcases (show a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
    · exact scan11L0
    · exact scan11L1
    · exact scan11L2
    · exact scan11L3
    · exact scan11L4
    · exact scan11L5
theorem linked11 : ∃ P : Price 11, Linked P M11.graph :=
  realize M11.graph cert11 (by decide) rfl M11.seams M11.edges stops11 match11 fees11
theorem exact11 (n : Nat) (h : 4426 ≤ n) : G 11 n = smallTarget 11 n := by
  obtain ⟨P,_⟩ := linked11
  exact board_exact _ _ (by decide) h P
theorem root11 (j : Nat) : Tendsto (fun n : Nat => (A 11 j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨P,e⟩ := linked11
  exact RectangleAudit.Small.root e M11.weights (by decide) j
#print axioms linked11
#print axioms exact11
#print axioms root11
end RectangleAudit.Half
