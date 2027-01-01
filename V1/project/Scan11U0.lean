import Test11U0
import SmallChunks
import W11U0
import W11U1
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U0b128 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 128 384 := by decide +kernel
theorem scan11U0b384 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 384 640 := by decide +kernel
theorem scan11U0b640 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 640 896 := by decide +kernel
theorem scan11U0b896 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 896 1152 := by decide +kernel
theorem scan11U0b1152 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 1152 1408 := by decide +kernel
theorem scan11U0b1408 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 1408 1595 := by decide +kernel
theorem scan11U0 : Verified true 5 0 5 U0 U1 := chunkFinish (chunkJoin (chunkJoin scan11U0b0 (chunkJoin scan11U0b128 scan11U0b384 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11U0b640 scan11U0b896 (by decide) (by decide)) (chunkJoin scan11U0b1152 scan11U0b1408 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11U0
end RectangleAudit.Half
