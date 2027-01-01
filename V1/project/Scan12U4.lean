import SmallChunks
import W12U4
import W12U5
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan12U4b0 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 0 11 := by decide +kernel
theorem scan12U4b11 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 11 22 := by decide +kernel
theorem scan12U4b22 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 22 33 := by decide +kernel
theorem scan12U4b33 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 33 44 := by decide +kernel
theorem scan12U4b44 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 44 55 := by decide +kernel
theorem scan12U4b55 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 55 66 := by decide +kernel
theorem scan12U4b66 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 66 77 := by decide +kernel
theorem scan12U4b77 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 77 88 := by decide +kernel
theorem scan12U4b88 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 88 99 := by decide +kernel
theorem scan12U4b99 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 99 110 := by decide +kernel
theorem scan12U4b110 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 110 121 := by decide +kernel
theorem scan12U4b121 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 121 132 := by decide +kernel
theorem scan12U4b132 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 132 143 := by decide +kernel
theorem scan12U4b143 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 143 154 := by decide +kernel
theorem scan12U4b154 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 154 165 := by decide +kernel
theorem scan12U4b165 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 165 176 := by decide +kernel
theorem scan12U4b176 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 176 187 := by decide +kernel
theorem scan12U4b187 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 187 198 := by decide +kernel
theorem scan12U4b198 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 198 209 := by decide +kernel
theorem scan12U4b209 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 209 220 := by decide +kernel
theorem scan12U4b220 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 220 231 := by decide +kernel
theorem scan12U4b231 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 231 242 := by decide +kernel
theorem scan12U4b242 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 242 253 := by decide +kernel
theorem scan12U4b253 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 253 264 := by decide +kernel
theorem scan12U4b264 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 264 275 := by decide +kernel
theorem scan12U4b275 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 275 286 := by decide +kernel
theorem scan12U4b286 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 286 297 := by decide +kernel
theorem scan12U4b297 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 297 308 := by decide +kernel
theorem scan12U4b308 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 308 319 := by decide +kernel
theorem scan12U4b319 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 319 330 := by decide +kernel
theorem scan12U4b330 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 330 341 := by decide +kernel
theorem scan12U4b341 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 341 352 := by decide +kernel
theorem scan12U4b352 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 352 363 := by decide +kernel
theorem scan12U4b363 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 363 374 := by decide +kernel
theorem scan12U4b374 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 374 385 := by decide +kernel
theorem scan12U4b385 : chunk true 6 U4 U5 (all 4 0 2) (all 2 0 2) true 385 389 := by decide +kernel
theorem scan12U4 : Verified true 6 4 2 U4 U5 := chunkFinish (chunkJoin (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12U4b0 scan12U4b11 (by decide) (by decide)) (chunkJoin scan12U4b22 scan12U4b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U4b44 scan12U4b55 (by decide) (by decide)) (chunkJoin scan12U4b66 (chunkJoin scan12U4b77 scan12U4b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12U4b99 scan12U4b110 (by decide) (by decide)) (chunkJoin scan12U4b121 scan12U4b132 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U4b143 scan12U4b154 (by decide) (by decide)) (chunkJoin scan12U4b165 (chunkJoin scan12U4b176 scan12U4b187 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12U4b198 scan12U4b209 (by decide) (by decide)) (chunkJoin scan12U4b220 scan12U4b231 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U4b242 scan12U4b253 (by decide) (by decide)) (chunkJoin scan12U4b264 (chunkJoin scan12U4b275 scan12U4b286 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12U4b297 scan12U4b308 (by decide) (by decide)) (chunkJoin scan12U4b319 scan12U4b330 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12U4b341 scan12U4b352 (by decide) (by decide)) (chunkJoin scan12U4b363 (chunkJoin scan12U4b374 scan12U4b385 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan12U4
end RectangleAudit.Half
