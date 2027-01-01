import SmallSwap
import W12Q256
import W12Q512
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepQ256b0 : interval 256 16 Q256 Q512 0 1024 := by apply part; decide +kernel
theorem stepQ256b1 : interval 256 16 Q256 Q512 1024 2048 := by apply part; decide +kernel
theorem stepQ256b2 : interval 256 16 Q256 Q512 2048 3072 := by apply part; decide +kernel
theorem stepQ256b3 : interval 256 16 Q256 Q512 3072 4096 := by apply part; decide +kernel
theorem stepQ256b4 : interval 256 16 Q256 Q512 4096 5120 := by apply part; decide +kernel
theorem stepQ256b5 : interval 256 16 Q256 Q512 5120 6144 := by apply part; decide +kernel
theorem stepQ256b6 : interval 256 16 Q256 Q512 6144 7168 := by apply part; decide +kernel
theorem stepQ256b7 : interval 256 16 Q256 Q512 7168 8192 := by apply part; decide +kernel
theorem stepQ256 : segment 8192 256 512 Q256 Q512 :=
  finish (s:=256) (q:=16) (by decide) (link (link (link (link (link (link (link stepQ256b0 stepQ256b1) stepQ256b2) stepQ256b3) stepQ256b4) stepQ256b5) stepQ256b6) stepQ256b7)
#print axioms stepQ256
end RectangleAudit.Matrix.H12
