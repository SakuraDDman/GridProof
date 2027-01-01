import SmallChunks
import W12U0
import W12U1
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan12U0b0 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 0 256 := by decide +kernel
theorem scan12U0b256 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 256 512 := by decide +kernel
theorem scan12U0b512 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 512 768 := by decide +kernel
theorem scan12U0b768 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 768 1024 := by decide +kernel
theorem scan12U0b1024 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 1024 1280 := by decide +kernel
theorem scan12U0b1280 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 1280 1536 := by decide +kernel
theorem scan12U0b1536 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 1536 1792 := by decide +kernel
theorem scan12U0b1792 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 1792 2048 := by decide +kernel
theorem scan12U0b2048 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 2048 2304 := by decide +kernel
theorem scan12U0b2304 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 2304 2560 := by decide +kernel
theorem scan12U0b2560 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 2560 2816 := by decide +kernel
theorem scan12U0b2816 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 2816 3072 := by decide +kernel
theorem scan12U0b3072 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 3072 3328 := by decide +kernel
theorem scan12U0b3328 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 3328 3584 := by decide +kernel
theorem scan12U0b3584 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 3584 3840 := by decide +kernel
theorem scan12U0b3840 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 3840 4096 := by decide +kernel
theorem scan12U0b4096 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 4096 4352 := by decide +kernel
theorem scan12U0b4352 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 4352 4608 := by decide +kernel
theorem scan12U0b4608 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 4608 4864 := by decide +kernel
theorem scan12U0b4864 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 4864 5120 := by decide +kernel
theorem scan12U0b5120 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 5120 5376 := by decide +kernel
theorem scan12U0b5376 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 5376 5632 := by decide +kernel
theorem scan12U0b5632 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 5632 5888 := by decide +kernel
theorem scan12U0b5888 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 5888 6144 := by decide +kernel
theorem scan12U0b6144 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 6144 6400 := by decide +kernel
theorem scan12U0b6400 : chunk true 6 U0 U1 (all 0 0 2) (all 6 0 2) false 6400 6538 := by decide +kernel
theorem scan12U0 : Verified true 6 0 6 U0 U1 := chunkFinish (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12U0b0 (chunkJoin scan12U0b256 scan12U0b512 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin scan12U0b768 (chunkJoin scan12U0b1024 scan12U0b1280 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U0b1536 (chunkJoin scan12U0b1792 scan12U0b2048 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U0b2304 scan12U0b2560 (by decide) (by decide)) (chunkJoin scan12U0b2816 scan12U0b3072 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12U0b3328 (chunkJoin scan12U0b3584 scan12U0b3840 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin scan12U0b4096 (chunkJoin scan12U0b4352 scan12U0b4608 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U0b4864 (chunkJoin scan12U0b5120 scan12U0b5376 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U0b5632 scan12U0b5888 (by decide) (by decide)) (chunkJoin scan12U0b6144 scan12U0b6400 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan12U0
end RectangleAudit.Half
