import SmallSwap
import W11H
import W11P2
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP1b0 : interval 1 4096 H P2 0 1024 := by apply part; decide +kernel
theorem stepP1b1 : interval 1 4096 H P2 1024 2048 := by apply part; decide +kernel
theorem stepP1b2 : interval 1 4096 H P2 2048 3072 := by apply part; decide +kernel
theorem stepP1b3 : interval 1 4096 H P2 3072 4096 := by apply part; decide +kernel
theorem stepP1b4 : interval 1 4096 H P2 4096 5120 := by apply part; decide +kernel
theorem stepP1b5 : interval 1 4096 H P2 5120 6144 := by apply part; decide +kernel
theorem stepP1b6 : interval 1 4096 H P2 6144 7168 := by apply part; decide +kernel
theorem stepP1b7 : interval 1 4096 H P2 7168 8192 := by apply part; decide +kernel
theorem stepP1 : segment 8192 1 2 H P2 :=
  finish (s:=1) (q:=4096) (by decide) (link (link (link (link (link (link (link stepP1b0 stepP1b1) stepP1b2) stepP1b3) stepP1b4) stepP1b5) stepP1b6) stepP1b7)
#print axioms stepP1
end RectangleAudit.Matrix.H11
