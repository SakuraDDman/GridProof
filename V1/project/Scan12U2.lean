import SmallChunks
import W12U2
import W12U3
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan12U2b0 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 0 11 := by decide +kernel
theorem scan12U2b11 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 11 22 := by decide +kernel
theorem scan12U2b22 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 22 33 := by decide +kernel
theorem scan12U2b33 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 33 44 := by decide +kernel
theorem scan12U2b44 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 44 55 := by decide +kernel
theorem scan12U2b55 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 55 66 := by decide +kernel
theorem scan12U2b66 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 66 77 := by decide +kernel
theorem scan12U2b77 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 77 88 := by decide +kernel
theorem scan12U2b88 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 88 99 := by decide +kernel
theorem scan12U2b99 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 99 110 := by decide +kernel
theorem scan12U2b110 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 110 121 := by decide +kernel
theorem scan12U2b121 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 121 132 := by decide +kernel
theorem scan12U2b132 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 132 143 := by decide +kernel
theorem scan12U2b143 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 143 154 := by decide +kernel
theorem scan12U2b154 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 154 165 := by decide +kernel
theorem scan12U2b165 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 165 176 := by decide +kernel
theorem scan12U2b176 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 176 187 := by decide +kernel
theorem scan12U2b187 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 187 198 := by decide +kernel
theorem scan12U2b198 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 198 209 := by decide +kernel
theorem scan12U2b209 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 209 220 := by decide +kernel
theorem scan12U2b220 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 220 231 := by decide +kernel
theorem scan12U2b231 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 231 242 := by decide +kernel
theorem scan12U2b242 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 242 253 := by decide +kernel
theorem scan12U2b253 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 253 264 := by decide +kernel
theorem scan12U2b264 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 264 275 := by decide +kernel
theorem scan12U2b275 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 275 286 := by decide +kernel
theorem scan12U2b286 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 286 297 := by decide +kernel
theorem scan12U2b297 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 297 308 := by decide +kernel
theorem scan12U2b308 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 308 319 := by decide +kernel
theorem scan12U2b319 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 319 330 := by decide +kernel
theorem scan12U2b330 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 330 341 := by decide +kernel
theorem scan12U2b341 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 341 352 := by decide +kernel
theorem scan12U2b352 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 352 363 := by decide +kernel
theorem scan12U2b363 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 363 374 := by decide +kernel
theorem scan12U2b374 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 374 385 := by decide +kernel
theorem scan12U2b385 : chunk true 6 U2 U3 (all 2 0 2) (all 4 0 2) false 385 389 := by decide +kernel
theorem scan12U2 : Verified true 6 2 4 U2 U3 := chunkFinish (chunkJoin (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12U2b0 scan12U2b11 (by decide) (by decide)) (chunkJoin scan12U2b22 scan12U2b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U2b44 scan12U2b55 (by decide) (by decide)) (chunkJoin scan12U2b66 (chunkJoin scan12U2b77 scan12U2b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12U2b99 scan12U2b110 (by decide) (by decide)) (chunkJoin scan12U2b121 scan12U2b132 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U2b143 scan12U2b154 (by decide) (by decide)) (chunkJoin scan12U2b165 (chunkJoin scan12U2b176 scan12U2b187 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12U2b198 scan12U2b209 (by decide) (by decide)) (chunkJoin scan12U2b220 scan12U2b231 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U2b242 scan12U2b253 (by decide) (by decide)) (chunkJoin scan12U2b264 (chunkJoin scan12U2b275 scan12U2b286 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12U2b297 scan12U2b308 (by decide) (by decide)) (chunkJoin scan12U2b319 scan12U2b330 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U2b341 scan12U2b352 (by decide) (by decide)) (chunkJoin scan12U2b363 (chunkJoin scan12U2b374 scan12U2b385 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan12U2
end RectangleAudit.Half
