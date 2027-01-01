import SmallSwap
import W12P128
import W12P256
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP128b0 : interval 128 32 P128 P256 0 1024 := by apply part; decide +kernel
theorem stepP128b1 : interval 128 32 P128 P256 1024 2048 := by apply part; decide +kernel
theorem stepP128b2 : interval 128 32 P128 P256 2048 3072 := by apply part; decide +kernel
theorem stepP128b3 : interval 128 32 P128 P256 3072 4096 := by apply part; decide +kernel
theorem stepP128b4 : interval 128 32 P128 P256 4096 5120 := by apply part; decide +kernel
theorem stepP128b5 : interval 128 32 P128 P256 5120 6144 := by apply part; decide +kernel
theorem stepP128b6 : interval 128 32 P128 P256 6144 7168 := by apply part; decide +kernel
theorem stepP128b7 : interval 128 32 P128 P256 7168 8192 := by apply part; decide +kernel
theorem stepP128 : segment 8192 128 256 P128 P256 :=
  finish (s:=128) (q:=32) (by decide) (link (link (link (link (link (link (link stepP128b0 stepP128b1) stepP128b2) stepP128b3) stepP128b4) stepP128b5) stepP128b6) stepP128b7)
#print axioms stepP128
end RectangleAudit.Matrix.H12
