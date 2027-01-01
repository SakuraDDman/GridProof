import SmallChunks
import W11U0
import W11U1
open RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 300000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem scan11U0b0 : chunk true 5 U0 U1 (all 0 0 2) (all 5 0 2) false 0 128 := by decide +kernel
#print axioms scan11U0b0
end RectangleAudit.Half
