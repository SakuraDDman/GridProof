import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem Run13_22 : passLayer 13 11340 stage13_22 stage13_23 = true := by decide +kernel
#print axioms Run13_22
end
end RectangleAudit.Thirteen
