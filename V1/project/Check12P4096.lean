import SmallSwap
import W12P4096
import W12L6
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP4096b0 : interval 4096 1 P4096 L6 0 1024 := by apply part; decide +kernel
theorem stepP4096b1 : interval 4096 1 P4096 L6 1024 2048 := by apply part; decide +kernel
theorem stepP4096b2 : interval 4096 1 P4096 L6 2048 3072 := by apply part; decide +kernel
theorem stepP4096b3 : interval 4096 1 P4096 L6 3072 4096 := by apply part; decide +kernel
theorem stepP4096b4 : interval 4096 1 P4096 L6 4096 5120 := by apply part; decide +kernel
theorem stepP4096b5 : interval 4096 1 P4096 L6 5120 6144 := by apply part; decide +kernel
theorem stepP4096b6 : interval 4096 1 P4096 L6 6144 7168 := by apply part; decide +kernel
theorem stepP4096b7 : interval 4096 1 P4096 L6 7168 8192 := by apply part; decide +kernel
theorem stepP4096 : segment 8192 4096 8192 P4096 L6 :=
  finish (s:=4096) (q:=1) (by decide) (link (link (link (link (link (link (link stepP4096b0 stepP4096b1) stepP4096b2) stepP4096b3) stepP4096b4) stepP4096b5) stepP4096b6) stepP4096b7)
#print axioms stepP4096
end RectangleAudit.Matrix.H12
