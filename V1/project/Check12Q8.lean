import SmallSwap
import W12Q8
import W12Q16
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ8b0 : interval 8 512 Q8 Q16 0 1024 := by apply part; decide +kernel
theorem stepQ8b1 : interval 8 512 Q8 Q16 1024 2048 := by apply part; decide +kernel
theorem stepQ8b2 : interval 8 512 Q8 Q16 2048 3072 := by apply part; decide +kernel
theorem stepQ8b3 : interval 8 512 Q8 Q16 3072 4096 := by apply part; decide +kernel
theorem stepQ8b4 : interval 8 512 Q8 Q16 4096 5120 := by apply part; decide +kernel
theorem stepQ8b5 : interval 8 512 Q8 Q16 5120 6144 := by apply part; decide +kernel
theorem stepQ8b6 : interval 8 512 Q8 Q16 6144 7168 := by apply part; decide +kernel
theorem stepQ8b7 : interval 8 512 Q8 Q16 7168 8192 := by apply part; decide +kernel
theorem stepQ8 : segment 8192 8 16 Q8 Q16 :=
  finish (s:=8) (q:=512) (by decide) (link (link (link (link (link (link (link stepQ8b0 stepQ8b1) stepQ8b2) stepQ8b3) stepQ8b4) stepQ8b5) stepQ8b6) stepQ8b7)
#print axioms stepQ8
end RectangleAudit.Matrix.H12
