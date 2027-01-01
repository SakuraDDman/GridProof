import SmallLink
import SmallGraph12
import W12H
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 300000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem match12 : Match M12.graph 6 H := by unfold Match; decide +kernel
#print axioms match12
theorem stops12 : Stops 6 H := by decide +kernel
#print axioms stops12
end RectangleAudit.Half

