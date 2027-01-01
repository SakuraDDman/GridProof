import SmallChunks
import W11U1
import W11U2
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U1b0 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 0 42 := by decide +kernel
theorem scan11U1b42 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 42 84 := by decide +kernel
theorem scan11U1b84 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 84 126 := by decide +kernel
theorem scan11U1b126 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 126 168 := by decide +kernel
theorem scan11U1b168 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 168 210 := by decide +kernel
theorem scan11U1b210 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 210 252 := by decide +kernel
theorem scan11U1b252 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 252 294 := by decide +kernel
theorem scan11U1b294 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 294 336 := by decide +kernel
theorem scan11U1b336 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 336 378 := by decide +kernel
theorem scan11U1b378 : chunk true 5 U1 U2 (all 1 0 2) (all 4 0 2) false 378 389 := by decide +kernel
theorem scan11U1 : Verified true 5 1 4 U1 U2 := chunkFinish (chunkJoin (chunkJoin (chunkJoin scan11U1b0 scan11U1b42 (by decide) (by decide)) (chunkJoin scan11U1b84 (chunkJoin scan11U1b126 scan11U1b168 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11U1b210 scan11U1b252 (by decide) (by decide)) (chunkJoin scan11U1b294 (chunkJoin scan11U1b336 scan11U1b378 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11U1
end RectangleAudit.Half
