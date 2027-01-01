import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem Run13_17 : passLayer 13 11340 stage13_17 stage13_18 = true := by decide +kernel
#print axioms Run13_17
end
end RectangleAudit.Thirteen
