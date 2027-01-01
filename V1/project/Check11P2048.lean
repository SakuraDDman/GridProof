import SmallSwap
import W11P2048
import W11P4096
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP2048b0 : interval 2048 2 P2048 P4096 0 1024 := by apply part; decide +kernel
theorem stepP2048b1 : interval 2048 2 P2048 P4096 1024 2048 := by apply part; decide +kernel
theorem stepP2048b2 : interval 2048 2 P2048 P4096 2048 3072 := by apply part; decide +kernel
theorem stepP2048b3 : interval 2048 2 P2048 P4096 3072 4096 := by apply part; decide +kernel
theorem stepP2048b4 : interval 2048 2 P2048 P4096 4096 5120 := by apply part; decide +kernel
theorem stepP2048b5 : interval 2048 2 P2048 P4096 5120 6144 := by apply part; decide +kernel
theorem stepP2048b6 : interval 2048 2 P2048 P4096 6144 7168 := by apply part; decide +kernel
theorem stepP2048b7 : interval 2048 2 P2048 P4096 7168 8192 := by apply part; decide +kernel
theorem stepP2048 : segment 8192 2048 4096 P2048 P4096 :=
  finish (s:=2048) (q:=2) (by decide) (link (link (link (link (link (link (link stepP2048b0 stepP2048b1) stepP2048b2) stepP2048b3) stepP2048b4) stepP2048b5) stepP2048b6) stepP2048b7)
#print axioms stepP2048
end RectangleAudit.Matrix.H11
