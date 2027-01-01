import SmallChunks
import W11U3
import W11U4
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U3b0 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 0 11 := by decide +kernel
theorem scan11U3b11 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 11 22 := by decide +kernel
theorem scan11U3b22 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 22 33 := by decide +kernel
theorem scan11U3b33 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 33 44 := by decide +kernel
theorem scan11U3b44 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 44 55 := by decide +kernel
theorem scan11U3b55 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 55 66 := by decide +kernel
theorem scan11U3b66 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 66 77 := by decide +kernel
theorem scan11U3b77 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 77 88 := by decide +kernel
theorem scan11U3b88 : chunk true 5 U3 U4 (all 3 0 2) (all 2 0 2) true 88 95 := by decide +kernel
theorem scan11U3 : Verified true 5 3 2 U3 U4 := chunkFinish (chunkJoin (chunkJoin (chunkJoin scan11U3b0 scan11U3b11 (by decide) (by decide)) (chunkJoin scan11U3b22 scan11U3b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11U3b44 scan11U3b55 (by decide) (by decide)) (chunkJoin scan11U3b66 (chunkJoin scan11U3b77 scan11U3b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11U3
end RectangleAudit.Half
