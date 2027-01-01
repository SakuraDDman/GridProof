import SmallSwap
import W12Q4096
import W12L0
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ4096b0 : interval 4096 1 Q4096 L0 0 1024 := by apply part; decide +kernel
theorem stepQ4096b1 : interval 4096 1 Q4096 L0 1024 2048 := by apply part; decide +kernel
theorem stepQ4096b2 : interval 4096 1 Q4096 L0 2048 3072 := by apply part; decide +kernel
theorem stepQ4096b3 : interval 4096 1 Q4096 L0 3072 4096 := by apply part; decide +kernel
theorem stepQ4096b4 : interval 4096 1 Q4096 L0 4096 5120 := by apply part; decide +kernel
theorem stepQ4096b5 : interval 4096 1 Q4096 L0 5120 6144 := by apply part; decide +kernel
theorem stepQ4096b6 : interval 4096 1 Q4096 L0 6144 7168 := by apply part; decide +kernel
theorem stepQ4096b7 : interval 4096 1 Q4096 L0 7168 8192 := by apply part; decide +kernel
theorem stepQ4096 : segment 8192 4096 8192 Q4096 L0 :=
  finish (s:=4096) (q:=1) (by decide) (link (link (link (link (link (link (link stepQ4096b0 stepQ4096b1) stepQ4096b2) stepQ4096b3) stepQ4096b4) stepQ4096b5) stepQ4096b6) stepQ4096b7)
#print axioms stepQ4096
end RectangleAudit.Matrix.H12
