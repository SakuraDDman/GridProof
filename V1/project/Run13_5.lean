import Blocks13
import Run13_5Part0
import Run13_5Part1
import Run13_5Part2
import Run13_5Part3
import Run13_5Part4
import Run13_5Part5
import Run13_5Part6
import Run13_5Part7
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5LL : passLayer 13 11340 (lhsC (lhsC stage13_5)) stage13_6 = true := glue13 (lhsC (lhsC stage13_5)) Run13_5Part0 Run13_5Part1 (by decide +kernel)
private theorem Run13_5LR : passLayer 13 11340 (rhsC (lhsC stage13_5)) stage13_6 = true := glue13 (rhsC (lhsC stage13_5)) Run13_5Part2 Run13_5Part3 (by decide +kernel)
private theorem Run13_5L : passLayer 13 11340 (lhsC stage13_5) stage13_6 = true := glue13 (lhsC stage13_5) Run13_5LL Run13_5LR (by decide +kernel)
private theorem Run13_5RL : passLayer 13 11340 (lhsC (rhsC stage13_5)) stage13_6 = true := glue13 (lhsC (rhsC stage13_5)) Run13_5Part4 Run13_5Part5 (by decide +kernel)
private theorem Run13_5RR : passLayer 13 11340 (rhsC (rhsC stage13_5)) stage13_6 = true := glue13 (rhsC (rhsC stage13_5)) Run13_5Part6 Run13_5Part7 (by decide +kernel)
private theorem Run13_5R : passLayer 13 11340 (rhsC stage13_5) stage13_6 = true := glue13 (rhsC stage13_5) Run13_5RL Run13_5RR (by decide +kernel)
theorem Run13_5 : passLayer 13 11340 stage13_5 stage13_6 = true := glue13 stage13_5 Run13_5L Run13_5R (by decide +kernel)
#print axioms Run13_5
end
end RectangleAudit.Thirteen
