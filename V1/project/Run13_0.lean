import Blocks13
import Run13_0Part0
import Run13_0Part1
import Run13_0Part2
import Run13_0Part3
import Run13_0Part4
import Run13_0Part5
import Run13_0Part6
import Run13_0Part7
import Run13_0Part8
import Run13_0Part9
import Run13_0Part10
import Run13_0Part11
import Run13_0Part12
import Run13_0Part13
import Run13_0Part14
import Run13_0Part15
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_0))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC stage13_0))) Run13_0Part0 Run13_0Part1 (by decide +kernel)
private theorem Run13_0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_0))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC stage13_0))) Run13_0Part2 Run13_0Part3 (by decide +kernel)
private theorem Run13_0LL : passLayer 13 11340 (lhsC (lhsC stage13_0)) stage13_1 = true := glue13 (lhsC (lhsC stage13_0)) Run13_0LLL Run13_0LLR (by decide +kernel)
private theorem Run13_0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_0))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC stage13_0))) Run13_0Part4 Run13_0Part5 (by decide +kernel)
private theorem Run13_0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_0))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC stage13_0))) Run13_0Part6 Run13_0Part7 (by decide +kernel)
private theorem Run13_0LR : passLayer 13 11340 (rhsC (lhsC stage13_0)) stage13_1 = true := glue13 (rhsC (lhsC stage13_0)) Run13_0LRL Run13_0LRR (by decide +kernel)
private theorem Run13_0L : passLayer 13 11340 (lhsC stage13_0) stage13_1 = true := glue13 (lhsC stage13_0) Run13_0LL Run13_0LR (by decide +kernel)
private theorem Run13_0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_0))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC stage13_0))) Run13_0Part8 Run13_0Part9 (by decide +kernel)
private theorem Run13_0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_0))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC stage13_0))) Run13_0Part10 Run13_0Part11 (by decide +kernel)
private theorem Run13_0RL : passLayer 13 11340 (lhsC (rhsC stage13_0)) stage13_1 = true := glue13 (lhsC (rhsC stage13_0)) Run13_0RLL Run13_0RLR (by decide +kernel)
private theorem Run13_0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_0))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC stage13_0))) Run13_0Part12 Run13_0Part13 (by decide +kernel)
private theorem Run13_0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_0))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC stage13_0))) Run13_0Part14 Run13_0Part15 (by decide +kernel)
private theorem Run13_0RR : passLayer 13 11340 (rhsC (rhsC stage13_0)) stage13_1 = true := glue13 (rhsC (rhsC stage13_0)) Run13_0RRL Run13_0RRR (by decide +kernel)
private theorem Run13_0R : passLayer 13 11340 (rhsC stage13_0) stage13_1 = true := glue13 (rhsC stage13_0) Run13_0RL Run13_0RR (by decide +kernel)
theorem Run13_0 : passLayer 13 11340 stage13_0 stage13_1 = true := glue13 stage13_0 Run13_0L Run13_0R (by decide +kernel)
#print axioms Run13_0
end
end RectangleAudit.Thirteen
