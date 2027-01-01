import SmallSwap
import W11P2
import W11P4
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP2b0 : interval 2 2048 P2 P4 0 1024 := by apply part; decide +kernel
theorem stepP2b1 : interval 2 2048 P2 P4 1024 2048 := by apply part; decide +kernel
theorem stepP2b2 : interval 2 2048 P2 P4 2048 3072 := by apply part; decide +kernel
theorem stepP2b3 : interval 2 2048 P2 P4 3072 4096 := by apply part; decide +kernel
theorem stepP2b4 : interval 2 2048 P2 P4 4096 5120 := by apply part; decide +kernel
theorem stepP2b5 : interval 2 2048 P2 P4 5120 6144 := by apply part; decide +kernel
theorem stepP2b6 : interval 2 2048 P2 P4 6144 7168 := by apply part; decide +kernel
theorem stepP2b7 : interval 2 2048 P2 P4 7168 8192 := by apply part; decide +kernel
theorem stepP2 : segment 8192 2 4 P2 P4 :=
  finish (s:=2) (q:=2048) (by decide) (link (link (link (link (link (link (link stepP2b0 stepP2b1) stepP2b2) stepP2b3) stepP2b4) stepP2b5) stepP2b6) stepP2b7)
#print axioms stepP2
end RectangleAudit.Matrix.H11
