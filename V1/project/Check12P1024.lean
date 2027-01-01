import SmallSwap
import W12P1024
import W12P2048
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP1024b0 : interval 1024 4 P1024 P2048 0 1024 := by apply part; decide +kernel
theorem stepP1024b1 : interval 1024 4 P1024 P2048 1024 2048 := by apply part; decide +kernel
theorem stepP1024b2 : interval 1024 4 P1024 P2048 2048 3072 := by apply part; decide +kernel
theorem stepP1024b3 : interval 1024 4 P1024 P2048 3072 4096 := by apply part; decide +kernel
theorem stepP1024b4 : interval 1024 4 P1024 P2048 4096 5120 := by apply part; decide +kernel
theorem stepP1024b5 : interval 1024 4 P1024 P2048 5120 6144 := by apply part; decide +kernel
theorem stepP1024b6 : interval 1024 4 P1024 P2048 6144 7168 := by apply part; decide +kernel
theorem stepP1024b7 : interval 1024 4 P1024 P2048 7168 8192 := by apply part; decide +kernel
theorem stepP1024 : segment 8192 1024 2048 P1024 P2048 :=
  finish (s:=1024) (q:=4) (by decide) (link (link (link (link (link (link (link stepP1024b0 stepP1024b1) stepP1024b2) stepP1024b3) stepP1024b4) stepP1024b5) stepP1024b6) stepP1024b7)
#print axioms stepP1024
end RectangleAudit.Matrix.H12
