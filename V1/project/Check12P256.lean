import SmallSwap
import W12P256
import W12P512
namespace RectangleAudit.Matrix.H12
set_option Elab.async false
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
theorem stepP256b0 : interval 256 16 P256 P512 0 1024 := by apply part; decide +kernel
theorem stepP256b1 : interval 256 16 P256 P512 1024 2048 := by apply part; decide +kernel
theorem stepP256b2 : interval 256 16 P256 P512 2048 3072 := by apply part; decide +kernel
theorem stepP256b3 : interval 256 16 P256 P512 3072 4096 := by apply part; decide +kernel
theorem stepP256b4 : interval 256 16 P256 P512 4096 5120 := by apply part; decide +kernel
theorem stepP256b5 : interval 256 16 P256 P512 5120 6144 := by apply part; decide +kernel
theorem stepP256b6 : interval 256 16 P256 P512 6144 7168 := by apply part; decide +kernel
theorem stepP256b7 : interval 256 16 P256 P512 7168 8192 := by apply part; decide +kernel
theorem stepP256 : segment 8192 256 512 P256 P512 :=
  finish (s:=256) (q:=16) (by decide) (link (link (link (link (link (link (link stepP256b0 stepP256b1) stepP256b2) stepP256b3) stepP256b4) stepP256b5) stepP256b6) stepP256b7)
#print axioms stepP256
end RectangleAudit.Matrix.H12
