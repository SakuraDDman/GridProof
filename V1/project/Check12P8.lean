import SmallSwap
import W12P8
import W12P16
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP8b0 : interval 8 512 P8 P16 0 1024 := by apply part; decide +kernel
theorem stepP8b1 : interval 8 512 P8 P16 1024 2048 := by apply part; decide +kernel
theorem stepP8b2 : interval 8 512 P8 P16 2048 3072 := by apply part; decide +kernel
theorem stepP8b3 : interval 8 512 P8 P16 3072 4096 := by apply part; decide +kernel
theorem stepP8b4 : interval 8 512 P8 P16 4096 5120 := by apply part; decide +kernel
theorem stepP8b5 : interval 8 512 P8 P16 5120 6144 := by apply part; decide +kernel
theorem stepP8b6 : interval 8 512 P8 P16 6144 7168 := by apply part; decide +kernel
theorem stepP8b7 : interval 8 512 P8 P16 7168 8192 := by apply part; decide +kernel
theorem stepP8 : segment 8192 8 16 P8 P16 :=
  finish (s:=8) (q:=512) (by decide) (link (link (link (link (link (link (link stepP8b0 stepP8b1) stepP8b2) stepP8b3) stepP8b4) stepP8b5) stepP8b6) stepP8b7)
#print axioms stepP8
end RectangleAudit.Matrix.H12
