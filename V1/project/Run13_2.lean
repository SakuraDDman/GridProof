import Blocks13
import Run13_2Part0
import Run13_2Part1
import Run13_2Part2
import Run13_2Part3
import Run13_2Part4
import Run13_2Part5
import Run13_2Part6
import Run13_2Part7
import Run13_2Part8
import Run13_2Part9
import Run13_2Part10
import Run13_2Part11
import Run13_2Part12
import Run13_2Part13
import Run13_2Part14
import Run13_2Part15
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_2LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_2))) stage13_3 = true := glue13 (lhsC (lhsC (lhsC stage13_2))) Run13_2Part0 Run13_2Part1 (by decide +kernel)
private theorem Run13_2LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_2))) stage13_3 = true := glue13 (rhsC (lhsC (lhsC stage13_2))) Run13_2Part2 Run13_2Part3 (by decide +kernel)
private theorem Run13_2LL : passLayer 13 11340 (lhsC (lhsC stage13_2)) stage13_3 = true := glue13 (lhsC (lhsC stage13_2)) Run13_2LLL Run13_2LLR (by decide +kernel)
private theorem Run13_2LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_2))) stage13_3 = true := glue13 (lhsC (rhsC (lhsC stage13_2))) Run13_2Part4 Run13_2Part5 (by decide +kernel)
private theorem Run13_2LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_2))) stage13_3 = true := glue13 (rhsC (rhsC (lhsC stage13_2))) Run13_2Part6 Run13_2Part7 (by decide +kernel)
private theorem Run13_2LR : passLayer 13 11340 (rhsC (lhsC stage13_2)) stage13_3 = true := glue13 (rhsC (lhsC stage13_2)) Run13_2LRL Run13_2LRR (by decide +kernel)
private theorem Run13_2L : passLayer 13 11340 (lhsC stage13_2) stage13_3 = true := glue13 (lhsC stage13_2) Run13_2LL Run13_2LR (by decide +kernel)
private theorem Run13_2RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_2))) stage13_3 = true := glue13 (lhsC (lhsC (rhsC stage13_2))) Run13_2Part8 Run13_2Part9 (by decide +kernel)
private theorem Run13_2RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_2))) stage13_3 = true := glue13 (rhsC (lhsC (rhsC stage13_2))) Run13_2Part10 Run13_2Part11 (by decide +kernel)
private theorem Run13_2RL : passLayer 13 11340 (lhsC (rhsC stage13_2)) stage13_3 = true := glue13 (lhsC (rhsC stage13_2)) Run13_2RLL Run13_2RLR (by decide +kernel)
private theorem Run13_2RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_2))) stage13_3 = true := glue13 (lhsC (rhsC (rhsC stage13_2))) Run13_2Part12 Run13_2Part13 (by decide +kernel)
private theorem Run13_2RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_2))) stage13_3 = true := glue13 (rhsC (rhsC (rhsC stage13_2))) Run13_2Part14 Run13_2Part15 (by decide +kernel)
private theorem Run13_2RR : passLayer 13 11340 (rhsC (rhsC stage13_2)) stage13_3 = true := glue13 (rhsC (rhsC stage13_2)) Run13_2RRL Run13_2RRR (by decide +kernel)
private theorem Run13_2R : passLayer 13 11340 (rhsC stage13_2) stage13_3 = true := glue13 (rhsC stage13_2) Run13_2RL Run13_2RR (by decide +kernel)
theorem Run13_2 : passLayer 13 11340 stage13_2 stage13_3 = true := glue13 stage13_2 Run13_2L Run13_2R (by decide +kernel)
#print axioms Run13_2
end
end RectangleAudit.Thirteen
