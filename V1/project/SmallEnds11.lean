import SmallLink
import SmallGraph11
import W11H
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 300000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem match11 : Match M11.graph 5 H := by unfold Match; decide +kernel
#print axioms match11
theorem stops11 : Stops 5 H := by decide +kernel
#print axioms stops11
end RectangleAudit.Half
