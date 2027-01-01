import SmallSwap
import W11Q128
import W11Q256
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ128b0 : interval 128 32 Q128 Q256 0 1024 := by apply part; decide +kernel
theorem stepQ128b1 : interval 128 32 Q128 Q256 1024 2048 := by apply part; decide +kernel
theorem stepQ128b2 : interval 128 32 Q128 Q256 2048 3072 := by apply part; decide +kernel
theorem stepQ128b3 : interval 128 32 Q128 Q256 3072 4096 := by apply part; decide +kernel
theorem stepQ128b4 : interval 128 32 Q128 Q256 4096 5120 := by apply part; decide +kernel
theorem stepQ128b5 : interval 128 32 Q128 Q256 5120 6144 := by apply part; decide +kernel
theorem stepQ128b6 : interval 128 32 Q128 Q256 6144 7168 := by apply part; decide +kernel
theorem stepQ128b7 : interval 128 32 Q128 Q256 7168 8192 := by apply part; decide +kernel
theorem stepQ128 : segment 8192 128 256 Q128 Q256 :=
  finish (s:=128) (q:=32) (by decide) (link (link (link (link (link (link (link stepQ128b0 stepQ128b1) stepQ128b2) stepQ128b3) stepQ128b4) stepQ128b5) stepQ128b6) stepQ128b7)
#print axioms stepQ128
end RectangleAudit.Matrix.H11
