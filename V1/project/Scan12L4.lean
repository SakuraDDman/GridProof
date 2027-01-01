import SmallChunks
import W12L4
import W12L5
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan12L4b0 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 0 11 := by decide +kernel
theorem scan12L4b11 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 11 22 := by decide +kernel
theorem scan12L4b22 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 22 33 := by decide +kernel
theorem scan12L4b33 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 33 44 := by decide +kernel
theorem scan12L4b44 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 44 55 := by decide +kernel
theorem scan12L4b55 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 55 66 := by decide +kernel
theorem scan12L4b66 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 66 77 := by decide +kernel
theorem scan12L4b77 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 77 88 := by decide +kernel
theorem scan12L4b88 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 88 99 := by decide +kernel
theorem scan12L4b99 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 99 110 := by decide +kernel
theorem scan12L4b110 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 110 121 := by decide +kernel
theorem scan12L4b121 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 121 132 := by decide +kernel
theorem scan12L4b132 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 132 143 := by decide +kernel
theorem scan12L4b143 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 143 154 := by decide +kernel
theorem scan12L4b154 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 154 165 := by decide +kernel
theorem scan12L4b165 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 165 176 := by decide +kernel
theorem scan12L4b176 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 176 187 := by decide +kernel
theorem scan12L4b187 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 187 198 := by decide +kernel
theorem scan12L4b198 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 198 209 := by decide +kernel
theorem scan12L4b209 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 209 220 := by decide +kernel
theorem scan12L4b220 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 220 231 := by decide +kernel
theorem scan12L4b231 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 231 242 := by decide +kernel
theorem scan12L4b242 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 242 253 := by decide +kernel
theorem scan12L4b253 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 253 264 := by decide +kernel
theorem scan12L4b264 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 264 275 := by decide +kernel
theorem scan12L4b275 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 275 286 := by decide +kernel
theorem scan12L4b286 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 286 297 := by decide +kernel
theorem scan12L4b297 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 297 308 := by decide +kernel
theorem scan12L4b308 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 308 319 := by decide +kernel
theorem scan12L4b319 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 319 330 := by decide +kernel
theorem scan12L4b330 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 330 341 := by decide +kernel
theorem scan12L4b341 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 341 352 := by decide +kernel
theorem scan12L4b352 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 352 363 := by decide +kernel
theorem scan12L4b363 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 363 374 := by decide +kernel
theorem scan12L4b374 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 374 385 := by decide +kernel
theorem scan12L4b385 : chunk false 6 L4 L5 (all 4 0 2) (all 2 0 2) true 385 389 := by decide +kernel
theorem scan12L4 : Verified false 6 4 2 L4 L5 := chunkFinish (chunkJoin (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12L4b0 scan12L4b11 (by decide) (by decide)) (chunkJoin scan12L4b22 scan12L4b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12L4b44 scan12L4b55 (by decide) (by decide)) (chunkJoin scan12L4b66 (chunkJoin scan12L4b77 scan12L4b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12L4b99 scan12L4b110 (by decide) (by decide)) (chunkJoin scan12L4b121 scan12L4b132 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12L4b143 scan12L4b154 (by decide) (by decide)) (chunkJoin scan12L4b165 (chunkJoin scan12L4b176 scan12L4b187 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan12L4b198 scan12L4b209 (by decide) (by decide)) (chunkJoin scan12L4b220 scan12L4b231 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12L4b242 scan12L4b253 (by decide) (by decide)) (chunkJoin scan12L4b264 (chunkJoin scan12L4b275 scan12L4b286 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan12L4b297 scan12L4b308 (by decide) (by decide)) (chunkJoin scan12L4b319 scan12L4b330 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan12L4b341 scan12L4b352 (by decide) (by decide)) (chunkJoin scan12L4b363 (chunkJoin scan12L4b374 scan12L4b385 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan12L4
end RectangleAudit.Half
