import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_18L : passLayer 13 11340 (lhsC stage13_18) stage13_19 = true := by decide +kernel
private theorem Run13_18R : passLayer 13 11340 (rhsC stage13_18) stage13_19 = true := by decide +kernel
theorem Run13_18 : passLayer 13 11340 stage13_18 stage13_19 = true := glue13 stage13_18 Run13_18L Run13_18R (by decide +kernel)
#print axioms Run13_18
end
end RectangleAudit.Thirteen
