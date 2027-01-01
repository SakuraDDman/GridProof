import SmallSwap
import W12Q512
import W12Q1024
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ512b0 : interval 512 8 Q512 Q1024 0 1024 := by apply part; decide +kernel
theorem stepQ512b1 : interval 512 8 Q512 Q1024 1024 2048 := by apply part; decide +kernel
theorem stepQ512b2 : interval 512 8 Q512 Q1024 2048 3072 := by apply part; decide +kernel
theorem stepQ512b3 : interval 512 8 Q512 Q1024 3072 4096 := by apply part; decide +kernel
theorem stepQ512b4 : interval 512 8 Q512 Q1024 4096 5120 := by apply part; decide +kernel
theorem stepQ512b5 : interval 512 8 Q512 Q1024 5120 6144 := by apply part; decide +kernel
theorem stepQ512b6 : interval 512 8 Q512 Q1024 6144 7168 := by apply part; decide +kernel
theorem stepQ512b7 : interval 512 8 Q512 Q1024 7168 8192 := by apply part; decide +kernel
theorem stepQ512 : segment 8192 512 1024 Q512 Q1024 :=
  finish (s:=512) (q:=8) (by decide) (link (link (link (link (link (link (link stepQ512b0 stepQ512b1) stepQ512b2) stepQ512b3) stepQ512b4) stepQ512b5) stepQ512b6) stepQ512b7)
#print axioms stepQ512
end RectangleAudit.Matrix.H12
