import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_19L : passLayer 13 11340 (lhsC stage13_19) stage13_20 = true := by decide +kernel
private theorem Run13_19R : passLayer 13 11340 (rhsC stage13_19) stage13_20 = true := by decide +kernel
theorem Run13_19 : passLayer 13 11340 stage13_19 stage13_20 = true := glue13 stage13_19 Run13_19L Run13_19R (by decide +kernel)
#print axioms Run13_19
end
end RectangleAudit.Thirteen
