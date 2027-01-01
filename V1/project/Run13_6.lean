import Blocks13
import Run13_6Part0
import Run13_6Part1
import Run13_6Part2
import Run13_6Part3
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_6L : passLayer 13 11340 (lhsC stage13_6) stage13_7 = true := glue13 (lhsC stage13_6) Run13_6Part0 Run13_6Part1 (by decide +kernel)
private theorem Run13_6R : passLayer 13 11340 (rhsC stage13_6) stage13_7 = true := glue13 (rhsC stage13_6) Run13_6Part2 Run13_6Part3 (by decide +kernel)
theorem Run13_6 : passLayer 13 11340 stage13_6 stage13_7 = true := glue13 stage13_6 Run13_6L Run13_6R (by decide +kernel)
#print axioms Run13_6
end
end RectangleAudit.Thirteen
