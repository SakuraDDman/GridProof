import SmallChunks
import W11L2
import W11L3
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11L2b0 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 0 11 := by decide +kernel
theorem scan11L2b11 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 11 22 := by decide +kernel
theorem scan11L2b22 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 22 33 := by decide +kernel
theorem scan11L2b33 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 33 44 := by decide +kernel
theorem scan11L2b44 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 44 55 := by decide +kernel
theorem scan11L2b55 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 55 66 := by decide +kernel
theorem scan11L2b66 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 66 77 := by decide +kernel
theorem scan11L2b77 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 77 88 := by decide +kernel
theorem scan11L2b88 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 88 99 := by decide +kernel
theorem scan11L2b99 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 99 110 := by decide +kernel
theorem scan11L2b110 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 110 121 := by decide +kernel
theorem scan11L2b121 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 121 132 := by decide +kernel
theorem scan11L2b132 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 132 143 := by decide +kernel
theorem scan11L2b143 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 143 154 := by decide +kernel
theorem scan11L2b154 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 154 165 := by decide +kernel
theorem scan11L2b165 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 165 176 := by decide +kernel
theorem scan11L2b176 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 176 187 := by decide +kernel
theorem scan11L2b187 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 187 198 := by decide +kernel
theorem scan11L2b198 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 198 209 := by decide +kernel
theorem scan11L2b209 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 209 220 := by decide +kernel
theorem scan11L2b220 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 220 231 := by decide +kernel
theorem scan11L2b231 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 231 242 := by decide +kernel
theorem scan11L2b242 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 242 253 := by decide +kernel
theorem scan11L2b253 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 253 264 := by decide +kernel
theorem scan11L2b264 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 264 275 := by decide +kernel
theorem scan11L2b275 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 275 286 := by decide +kernel
theorem scan11L2b286 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 286 297 := by decide +kernel
theorem scan11L2b297 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 297 308 := by decide +kernel
theorem scan11L2b308 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 308 319 := by decide +kernel
theorem scan11L2b319 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 319 330 := by decide +kernel
theorem scan11L2b330 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 330 341 := by decide +kernel
theorem scan11L2b341 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 341 352 := by decide +kernel
theorem scan11L2b352 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 352 363 := by decide +kernel
theorem scan11L2b363 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 363 374 := by decide +kernel
theorem scan11L2b374 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 374 385 := by decide +kernel
theorem scan11L2b385 : chunk false 5 L2 L3 (all 2 0 2) (all 4 0 2) false 385 389 := by decide +kernel
theorem scan11L2 : Verified false 5 2 4 L2 L3 := chunkFinish (chunkJoin (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan11L2b0 scan11L2b11 (by decide) (by decide)) (chunkJoin scan11L2b22 scan11L2b33 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11L2b44 scan11L2b55 (by decide) (by decide)) (chunkJoin scan11L2b66 (chunkJoin scan11L2b77 scan11L2b88 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan11L2b99 scan11L2b110 (by decide) (by decide)) (chunkJoin scan11L2b121 scan11L2b132 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11L2b143 scan11L2b154 (by decide) (by decide)) (chunkJoin scan11L2b165 (chunkJoin scan11L2b176 scan11L2b187 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin (chunkJoin scan11L2b198 scan11L2b209 (by decide) (by decide)) (chunkJoin scan11L2b220 scan11L2b231 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11L2b242 scan11L2b253 (by decide) (by decide)) (chunkJoin scan11L2b264 (chunkJoin scan11L2b275 scan11L2b286 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin (chunkJoin scan11L2b297 scan11L2b308 (by decide) (by decide)) (chunkJoin scan11L2b319 scan11L2b330 (by decide) (by decide)) (by decide) (by decide)) (chunkJoin (chunkJoin scan11L2b341 scan11L2b352 (by decide) (by decide)) (chunkJoin scan11L2b363 (chunkJoin scan11L2b374 scan11L2b385 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide +kernel)
#print axioms scan11L2
end RectangleAudit.Half
