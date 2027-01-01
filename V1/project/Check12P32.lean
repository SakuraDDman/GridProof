import SmallSwap
import W12P32
import W12P64
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP32b0 : interval 32 128 P32 P64 0 1024 := by apply part; decide +kernel
theorem stepP32b1 : interval 32 128 P32 P64 1024 2048 := by apply part; decide +kernel
theorem stepP32b2 : interval 32 128 P32 P64 2048 3072 := by apply part; decide +kernel
theorem stepP32b3 : interval 32 128 P32 P64 3072 4096 := by apply part; decide +kernel
theorem stepP32b4 : interval 32 128 P32 P64 4096 5120 := by apply part; decide +kernel
theorem stepP32b5 : interval 32 128 P32 P64 5120 6144 := by apply part; decide +kernel
theorem stepP32b6 : interval 32 128 P32 P64 6144 7168 := by apply part; decide +kernel
theorem stepP32b7 : interval 32 128 P32 P64 7168 8192 := by apply part; decide +kernel
theorem stepP32 : segment 8192 32 64 P32 P64 :=
  finish (s:=32) (q:=128) (by decide) (link (link (link (link (link (link (link stepP32b0 stepP32b1) stepP32b2) stepP32b3) stepP32b4) stepP32b5) stepP32b6) stepP32b7)
#print axioms stepP32
end RectangleAudit.Matrix.H12
