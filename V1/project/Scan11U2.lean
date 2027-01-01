import SmallChunks
import W11U2
import W11U3
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U2b0 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 0 11 := by decide +kernel
theorem scan11U2b11 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 11 22 := by decide +kernel
theorem scan11U2b22 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 22 33 := by decide +kernel
theorem scan11U2b33 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 33 44 := by decide +kernel
theorem scan11U2b44 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 44 55 := by decide +kernel
theorem scan11U2b55 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 55 66 := by decide +kernel
theorem scan11U2b66 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 66 77 := by decide +kernel
theorem scan11U2b77 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 77 88 := by decide +kernel
theorem scan11U2b88 : chunk true 5 U2 U3 (all 2 0 2) (all 3 0 2) false 88 95 := by decide +kernel
theorem scan11U2 : Verified true 5 2 3 U2 U3 := chunkFinish (chunkJoin (chunkJoin (chunkJoin scan11U2b0 scan11U2b11 (by decide) (by decide)) (chunkJoin scan11U2b22 scan11U2b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11U2b44 scan11U2b55 (by decide) (by decide)) (chunkJoin scan11U2b66 (chunkJoin scan11U2b77 scan11U2b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11U2
end RectangleAudit.Half
