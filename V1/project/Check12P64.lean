import SmallSwap
import W12P64
import W12P128
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP64b0 : interval 64 64 P64 P128 0 1024 := by apply part; decide +kernel
theorem stepP64b1 : interval 64 64 P64 P128 1024 2048 := by apply part; decide +kernel
theorem stepP64b2 : interval 64 64 P64 P128 2048 3072 := by apply part; decide +kernel
theorem stepP64b3 : interval 64 64 P64 P128 3072 4096 := by apply part; decide +kernel
theorem stepP64b4 : interval 64 64 P64 P128 4096 5120 := by apply part; decide +kernel
theorem stepP64b5 : interval 64 64 P64 P128 5120 6144 := by apply part; decide +kernel
theorem stepP64b6 : interval 64 64 P64 P128 6144 7168 := by apply part; decide +kernel
theorem stepP64b7 : interval 64 64 P64 P128 7168 8192 := by apply part; decide +kernel
theorem stepP64 : segment 8192 64 128 P64 P128 :=
  finish (s:=64) (q:=64) (by decide) (link (link (link (link (link (link (link stepP64b0 stepP64b1) stepP64b2) stepP64b3) stepP64b4) stepP64b5) stepP64b6) stepP64b7)
#print axioms stepP64
end RectangleAudit.Matrix.H12
