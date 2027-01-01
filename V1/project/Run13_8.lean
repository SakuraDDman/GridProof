import Blocks13
import Run13_8Part0
import Run13_8Part1
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem Run13_8 : passLayer 13 11340 stage13_8 stage13_9 = true := glue13 stage13_8 Run13_8Part0 Run13_8Part1 (by decide +kernel)
#print axioms Run13_8
end
end RectangleAudit.Thirteen
