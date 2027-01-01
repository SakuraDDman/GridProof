import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_15L : passLayer 13 11340 (lhsC stage13_15) stage13_16 = true := by decide +kernel
private theorem Run13_15R : passLayer 13 11340 (rhsC stage13_15) stage13_16 = true := by decide +kernel
theorem Run13_15 : passLayer 13 11340 stage13_15 stage13_16 = true := glue13 stage13_15 Run13_15L Run13_15R (by decide +kernel)
#print axioms Run13_15
end
end RectangleAudit.Thirteen
