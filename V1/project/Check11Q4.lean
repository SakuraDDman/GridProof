import SmallSwap
import W11Q4
import W11Q8
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ4b0 : interval 4 1024 Q4 Q8 0 1024 := by apply part; decide +kernel
theorem stepQ4b1 : interval 4 1024 Q4 Q8 1024 2048 := by apply part; decide +kernel
theorem stepQ4b2 : interval 4 1024 Q4 Q8 2048 3072 := by apply part; decide +kernel
theorem stepQ4b3 : interval 4 1024 Q4 Q8 3072 4096 := by apply part; decide +kernel
theorem stepQ4b4 : interval 4 1024 Q4 Q8 4096 5120 := by apply part; decide +kernel
theorem stepQ4b5 : interval 4 1024 Q4 Q8 5120 6144 := by apply part; decide +kernel
theorem stepQ4b6 : interval 4 1024 Q4 Q8 6144 7168 := by apply part; decide +kernel
theorem stepQ4b7 : interval 4 1024 Q4 Q8 7168 8192 := by apply part; decide +kernel
theorem stepQ4 : segment 8192 4 8 Q4 Q8 :=
  finish (s:=4) (q:=1024) (by decide) (link (link (link (link (link (link (link stepQ4b0 stepQ4b1) stepQ4b2) stepQ4b3) stepQ4b4) stepQ4b5) stepQ4b6) stepQ4b7)
#print axioms stepQ4
end RectangleAudit.Matrix.H11
