import SmallSwap
import W12Q2
import W12Q4
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ2b0 : interval 2 2048 Q2 Q4 0 1024 := by apply part; decide +kernel
theorem stepQ2b1 : interval 2 2048 Q2 Q4 1024 2048 := by apply part; decide +kernel
theorem stepQ2b2 : interval 2 2048 Q2 Q4 2048 3072 := by apply part; decide +kernel
theorem stepQ2b3 : interval 2 2048 Q2 Q4 3072 4096 := by apply part; decide +kernel
theorem stepQ2b4 : interval 2 2048 Q2 Q4 4096 5120 := by apply part; decide +kernel
theorem stepQ2b5 : interval 2 2048 Q2 Q4 5120 6144 := by apply part; decide +kernel
theorem stepQ2b6 : interval 2 2048 Q2 Q4 6144 7168 := by apply part; decide +kernel
theorem stepQ2b7 : interval 2 2048 Q2 Q4 7168 8192 := by apply part; decide +kernel
theorem stepQ2 : segment 8192 2 4 Q2 Q4 :=
  finish (s:=2) (q:=2048) (by decide) (link (link (link (link (link (link (link stepQ2b0 stepQ2b1) stepQ2b2) stepQ2b3) stepQ2b4) stepQ2b5) stepQ2b6) stepQ2b7)
#print axioms stepQ2
end RectangleAudit.Matrix.H12
