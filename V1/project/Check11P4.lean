import SmallSwap
import W11P4
import W11P8
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP4b0 : interval 4 1024 P4 P8 0 1024 := by apply part; decide +kernel
theorem stepP4b1 : interval 4 1024 P4 P8 1024 2048 := by apply part; decide +kernel
theorem stepP4b2 : interval 4 1024 P4 P8 2048 3072 := by apply part; decide +kernel
theorem stepP4b3 : interval 4 1024 P4 P8 3072 4096 := by apply part; decide +kernel
theorem stepP4b4 : interval 4 1024 P4 P8 4096 5120 := by apply part; decide +kernel
theorem stepP4b5 : interval 4 1024 P4 P8 5120 6144 := by apply part; decide +kernel
theorem stepP4b6 : interval 4 1024 P4 P8 6144 7168 := by apply part; decide +kernel
theorem stepP4b7 : interval 4 1024 P4 P8 7168 8192 := by apply part; decide +kernel
theorem stepP4 : segment 8192 4 8 P4 P8 :=
  finish (s:=4) (q:=1024) (by decide) (link (link (link (link (link (link (link stepP4b0 stepP4b1) stepP4b2) stepP4b3) stepP4b4) stepP4b5) stepP4b6) stepP4b7)
#print axioms stepP4
end RectangleAudit.Matrix.H11
