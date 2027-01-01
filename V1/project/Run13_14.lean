import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_14LL : passLayer 13 11340 (lhsC (lhsC stage13_14)) stage13_15 = true := by decide +kernel
private theorem Run13_14LR : passLayer 13 11340 (rhsC (lhsC stage13_14)) stage13_15 = true := by decide +kernel
private theorem Run13_14L : passLayer 13 11340 (lhsC stage13_14) stage13_15 = true := glue13 (lhsC stage13_14) Run13_14LL Run13_14LR (by decide +kernel)
private theorem Run13_14RL : passLayer 13 11340 (lhsC (rhsC stage13_14)) stage13_15 = true := by decide +kernel
private theorem Run13_14RR : passLayer 13 11340 (rhsC (rhsC stage13_14)) stage13_15 = true := by decide +kernel
private theorem Run13_14R : passLayer 13 11340 (rhsC stage13_14) stage13_15 = true := glue13 (rhsC stage13_14) Run13_14RL Run13_14RR (by decide +kernel)
theorem Run13_14 : passLayer 13 11340 stage13_14 stage13_15 = true := glue13 stage13_14 Run13_14L Run13_14R (by decide +kernel)
#print axioms Run13_14
end
end RectangleAudit.Thirteen
