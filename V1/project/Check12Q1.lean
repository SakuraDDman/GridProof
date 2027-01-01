import SmallSwap
import W12U6
import W12Q2
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ1b0 : interval 1 4096 U6 Q2 0 1024 := by apply part; decide +kernel
theorem stepQ1b1 : interval 1 4096 U6 Q2 1024 2048 := by apply part; decide +kernel
theorem stepQ1b2 : interval 1 4096 U6 Q2 2048 3072 := by apply part; decide +kernel
theorem stepQ1b3 : interval 1 4096 U6 Q2 3072 4096 := by apply part; decide +kernel
theorem stepQ1b4 : interval 1 4096 U6 Q2 4096 5120 := by apply part; decide +kernel
theorem stepQ1b5 : interval 1 4096 U6 Q2 5120 6144 := by apply part; decide +kernel
theorem stepQ1b6 : interval 1 4096 U6 Q2 6144 7168 := by apply part; decide +kernel
theorem stepQ1b7 : interval 1 4096 U6 Q2 7168 8192 := by apply part; decide +kernel
theorem stepQ1 : segment 8192 1 2 U6 Q2 :=
  finish (s:=1) (q:=4096) (by decide) (link (link (link (link (link (link (link stepQ1b0 stepQ1b1) stepQ1b2) stepQ1b3) stepQ1b4) stepQ1b5) stepQ1b6) stepQ1b7)
#print axioms stepQ1
end RectangleAudit.Matrix.H12
