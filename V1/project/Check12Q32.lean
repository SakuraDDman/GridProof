import SmallSwap
import W12Q32
import W12Q64
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ32b0 : interval 32 128 Q32 Q64 0 1024 := by apply part; decide +kernel
theorem stepQ32b1 : interval 32 128 Q32 Q64 1024 2048 := by apply part; decide +kernel
theorem stepQ32b2 : interval 32 128 Q32 Q64 2048 3072 := by apply part; decide +kernel
theorem stepQ32b3 : interval 32 128 Q32 Q64 3072 4096 := by apply part; decide +kernel
theorem stepQ32b4 : interval 32 128 Q32 Q64 4096 5120 := by apply part; decide +kernel
theorem stepQ32b5 : interval 32 128 Q32 Q64 5120 6144 := by apply part; decide +kernel
theorem stepQ32b6 : interval 32 128 Q32 Q64 6144 7168 := by apply part; decide +kernel
theorem stepQ32b7 : interval 32 128 Q32 Q64 7168 8192 := by apply part; decide +kernel
theorem stepQ32 : segment 8192 32 64 Q32 Q64 :=
  finish (s:=32) (q:=128) (by decide) (link (link (link (link (link (link (link stepQ32b0 stepQ32b1) stepQ32b2) stepQ32b3) stepQ32b4) stepQ32b5) stepQ32b6) stepQ32b7)
#print axioms stepQ32
end RectangleAudit.Matrix.H12
