import SmallSwap
import W11P16
import W11P32
namespace RectangleAudit.Matrix.H11
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP16b0 : interval 16 256 P16 P32 0 1024 := by apply part; decide +kernel
theorem stepP16b1 : interval 16 256 P16 P32 1024 2048 := by apply part; decide +kernel
theorem stepP16b2 : interval 16 256 P16 P32 2048 3072 := by apply part; decide +kernel
theorem stepP16b3 : interval 16 256 P16 P32 3072 4096 := by apply part; decide +kernel
theorem stepP16b4 : interval 16 256 P16 P32 4096 5120 := by apply part; decide +kernel
theorem stepP16b5 : interval 16 256 P16 P32 5120 6144 := by apply part; decide +kernel
theorem stepP16b6 : interval 16 256 P16 P32 6144 7168 := by apply part; decide +kernel
theorem stepP16b7 : interval 16 256 P16 P32 7168 8192 := by apply part; decide +kernel
theorem stepP16 : segment 8192 16 32 P16 P32 :=
  finish (s:=16) (q:=256) (by decide) (link (link (link (link (link (link (link stepP16b0 stepP16b1) stepP16b2) stepP16b3) stepP16b4) stepP16b5) stepP16b6) stepP16b7)
#print axioms stepP16
end RectangleAudit.Matrix.H11
