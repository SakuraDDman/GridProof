import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem Run13_34 : passLayer 13 11340 stage13_34 stage13_30 = true := by decide +kernel
#print axioms Run13_34
end
end RectangleAudit.Thirteen
