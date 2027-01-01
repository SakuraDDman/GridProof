import SmallSwap
import W12Q64
import W12Q128
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ64b0 : interval 64 64 Q64 Q128 0 1024 := by apply part; decide +kernel
theorem stepQ64b1 : interval 64 64 Q64 Q128 1024 2048 := by apply part; decide +kernel
theorem stepQ64b2 : interval 64 64 Q64 Q128 2048 3072 := by apply part; decide +kernel
theorem stepQ64b3 : interval 64 64 Q64 Q128 3072 4096 := by apply part; decide +kernel
theorem stepQ64b4 : interval 64 64 Q64 Q128 4096 5120 := by apply part; decide +kernel
theorem stepQ64b5 : interval 64 64 Q64 Q128 5120 6144 := by apply part; decide +kernel
theorem stepQ64b6 : interval 64 64 Q64 Q128 6144 7168 := by apply part; decide +kernel
theorem stepQ64b7 : interval 64 64 Q64 Q128 7168 8192 := by apply part; decide +kernel
theorem stepQ64 : segment 8192 64 128 Q64 Q128 :=
  finish (s:=64) (q:=64) (by decide) (link (link (link (link (link (link (link stepQ64b0 stepQ64b1) stepQ64b2) stepQ64b3) stepQ64b4) stepQ64b5) stepQ64b6) stepQ64b7)
#print axioms stepQ64
end RectangleAudit.Matrix.H12
