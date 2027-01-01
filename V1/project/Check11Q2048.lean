import SmallSwap
import W11Q2048
import W11Q4096
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ2048b0 : interval 2048 2 Q2048 Q4096 0 1024 := by apply part; decide +kernel
theorem stepQ2048b1 : interval 2048 2 Q2048 Q4096 1024 2048 := by apply part; decide +kernel
theorem stepQ2048b2 : interval 2048 2 Q2048 Q4096 2048 3072 := by apply part; decide +kernel
theorem stepQ2048b3 : interval 2048 2 Q2048 Q4096 3072 4096 := by apply part; decide +kernel
theorem stepQ2048b4 : interval 2048 2 Q2048 Q4096 4096 5120 := by apply part; decide +kernel
theorem stepQ2048b5 : interval 2048 2 Q2048 Q4096 5120 6144 := by apply part; decide +kernel
theorem stepQ2048b6 : interval 2048 2 Q2048 Q4096 6144 7168 := by apply part; decide +kernel
theorem stepQ2048b7 : interval 2048 2 Q2048 Q4096 7168 8192 := by apply part; decide +kernel
theorem stepQ2048 : segment 8192 2048 4096 Q2048 Q4096 :=
  finish (s:=2048) (q:=2) (by decide) (link (link (link (link (link (link (link stepQ2048b0 stepQ2048b1) stepQ2048b2) stepQ2048b3) stepQ2048b4) stepQ2048b5) stepQ2048b6) stepQ2048b7)
#print axioms stepQ2048
end RectangleAudit.Matrix.H11
