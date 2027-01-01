import SmallChunks
import W11U4
import W11U5
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U4b0 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 0 42 := by decide +kernel
theorem scan11U4b42 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 42 84 := by decide +kernel
theorem scan11U4b84 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 84 126 := by decide +kernel
theorem scan11U4b126 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 126 168 := by decide +kernel
theorem scan11U4b168 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 168 210 := by decide +kernel
theorem scan11U4b210 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 210 252 := by decide +kernel
theorem scan11U4b252 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 252 294 := by decide +kernel
theorem scan11U4b294 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 294 336 := by decide +kernel
theorem scan11U4b336 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 336 378 := by decide +kernel
theorem scan11U4b378 : chunk true 5 U4 U5 (all 4 0 2) (all 1 0 2) true 378 389 := by decide +kernel
theorem scan11U4 : Verified true 5 4 1 U4 U5 := chunkFinish (chunkJoin (chunkJoin (chunkJoin scan11U4b0 scan11U4b42 (by decide) (by decide)) (chunkJoin scan11U4b84 (chunkJoin scan11U4b126 scan11U4b168 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11U4b210 scan11U4b252 (by decide) (by decide)) (chunkJoin scan11U4b294 (chunkJoin scan11U4b336 scan11U4b378 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11U4
end RectangleAudit.Half
