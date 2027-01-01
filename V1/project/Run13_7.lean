import Blocks13
import Run13_7Part0
import Run13_7Part1
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem Run13_7 : passLayer 13 11340 stage13_7 stage13_8 = true := glue13 stage13_7 Run13_7Part0 Run13_7Part1 (by decide +kernel)
#print axioms Run13_7
end
end RectangleAudit.Thirteen
