import SmallSwap
import W12Q16
import W12Q32
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ16b0 : interval 16 256 Q16 Q32 0 1024 := by apply part; decide +kernel
theorem stepQ16b1 : interval 16 256 Q16 Q32 1024 2048 := by apply part; decide +kernel
theorem stepQ16b2 : interval 16 256 Q16 Q32 2048 3072 := by apply part; decide +kernel
theorem stepQ16b3 : interval 16 256 Q16 Q32 3072 4096 := by apply part; decide +kernel
theorem stepQ16b4 : interval 16 256 Q16 Q32 4096 5120 := by apply part; decide +kernel
theorem stepQ16b5 : interval 16 256 Q16 Q32 5120 6144 := by apply part; decide +kernel
theorem stepQ16b6 : interval 16 256 Q16 Q32 6144 7168 := by apply part; decide +kernel
theorem stepQ16b7 : interval 16 256 Q16 Q32 7168 8192 := by apply part; decide +kernel
theorem stepQ16 : segment 8192 16 32 Q16 Q32 :=
  finish (s:=16) (q:=256) (by decide) (link (link (link (link (link (link (link stepQ16b0 stepQ16b1) stepQ16b2) stepQ16b3) stepQ16b4) stepQ16b5) stepQ16b6) stepQ16b7)
#print axioms stepQ16
end RectangleAudit.Matrix.H12
