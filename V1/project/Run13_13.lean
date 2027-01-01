import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_13LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_13))) stage13_14 = true := by decide +kernel
private theorem Run13_13LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_13))) stage13_14 = true := by decide +kernel
private theorem Run13_13LL : passLayer 13 11340 (lhsC (lhsC stage13_13)) stage13_14 = true := glue13 (lhsC (lhsC stage13_13)) Run13_13LLL Run13_13LLR (by decide +kernel)
private theorem Run13_13LR : passLayer 13 11340 (rhsC (lhsC stage13_13)) stage13_14 = true := by decide +kernel
private theorem Run13_13L : passLayer 13 11340 (lhsC stage13_13) stage13_14 = true := glue13 (lhsC stage13_13) Run13_13LL Run13_13LR (by decide +kernel)
private theorem Run13_13RL : passLayer 13 11340 (lhsC (rhsC stage13_13)) stage13_14 = true := by decide +kernel
private theorem Run13_13RR : passLayer 13 11340 (rhsC (rhsC stage13_13)) stage13_14 = true := by decide +kernel
private theorem Run13_13R : passLayer 13 11340 (rhsC stage13_13) stage13_14 = true := glue13 (rhsC stage13_13) Run13_13RL Run13_13RR (by decide +kernel)
theorem Run13_13 : passLayer 13 11340 stage13_13 stage13_14 = true := glue13 stage13_13 Run13_13L Run13_13R (by decide +kernel)
#print axioms Run13_13
end
end RectangleAudit.Thirteen
