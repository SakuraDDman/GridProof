import SmallSwap
import W11P512
import W11P1024
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP512b0 : interval 512 8 P512 P1024 0 1024 := by apply part; decide +kernel
theorem stepP512b1 : interval 512 8 P512 P1024 1024 2048 := by apply part; decide +kernel
theorem stepP512b2 : interval 512 8 P512 P1024 2048 3072 := by apply part; decide +kernel
theorem stepP512b3 : interval 512 8 P512 P1024 3072 4096 := by apply part; decide +kernel
theorem stepP512b4 : interval 512 8 P512 P1024 4096 5120 := by apply part; decide +kernel
theorem stepP512b5 : interval 512 8 P512 P1024 5120 6144 := by apply part; decide +kernel
theorem stepP512b6 : interval 512 8 P512 P1024 6144 7168 := by apply part; decide +kernel
theorem stepP512b7 : interval 512 8 P512 P1024 7168 8192 := by apply part; decide +kernel
theorem stepP512 : segment 8192 512 1024 P512 P1024 :=
  finish (s:=512) (q:=8) (by decide) (link (link (link (link (link (link (link stepP512b0 stepP512b1) stepP512b2) stepP512b3) stepP512b4) stepP512b5) stepP512b6) stepP512b7)
#print axioms stepP512
end RectangleAudit.Matrix.H11
