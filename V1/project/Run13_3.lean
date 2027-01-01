import Blocks13
import Run13_3Part0
import Run13_3Part1
import Run13_3Part2
import Run13_3Part3
import Run13_3Part4
import Run13_3Part5
import Run13_3Part6
import Run13_3Part7
import Run13_3Part8
import Run13_3Part9
import Run13_3Part10
import Run13_3Part11
import Run13_3Part12
import Run13_3Part13
import Run13_3Part14
import Run13_3Part15
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_3LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_3))) stage13_4 = true := glue13 (lhsC (lhsC (lhsC stage13_3))) Run13_3Part0 Run13_3Part1 (by decide +kernel)
private theorem Run13_3LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_3))) stage13_4 = true := glue13 (rhsC (lhsC (lhsC stage13_3))) Run13_3Part2 Run13_3Part3 (by decide +kernel)
private theorem Run13_3LL : passLayer 13 11340 (lhsC (lhsC stage13_3)) stage13_4 = true := glue13 (lhsC (lhsC stage13_3)) Run13_3LLL Run13_3LLR (by decide +kernel)
private theorem Run13_3LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_3))) stage13_4 = true := glue13 (lhsC (rhsC (lhsC stage13_3))) Run13_3Part4 Run13_3Part5 (by decide +kernel)
private theorem Run13_3LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_3))) stage13_4 = true := glue13 (rhsC (rhsC (lhsC stage13_3))) Run13_3Part6 Run13_3Part7 (by decide +kernel)
private theorem Run13_3LR : passLayer 13 11340 (rhsC (lhsC stage13_3)) stage13_4 = true := glue13 (rhsC (lhsC stage13_3)) Run13_3LRL Run13_3LRR (by decide +kernel)
private theorem Run13_3L : passLayer 13 11340 (lhsC stage13_3) stage13_4 = true := glue13 (lhsC stage13_3) Run13_3LL Run13_3LR (by decide +kernel)
private theorem Run13_3RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_3))) stage13_4 = true := glue13 (lhsC (lhsC (rhsC stage13_3))) Run13_3Part8 Run13_3Part9 (by decide +kernel)
private theorem Run13_3RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_3))) stage13_4 = true := glue13 (rhsC (lhsC (rhsC stage13_3))) Run13_3Part10 Run13_3Part11 (by decide +kernel)
private theorem Run13_3RL : passLayer 13 11340 (lhsC (rhsC stage13_3)) stage13_4 = true := glue13 (lhsC (rhsC stage13_3)) Run13_3RLL Run13_3RLR (by decide +kernel)
private theorem Run13_3RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_3))) stage13_4 = true := glue13 (lhsC (rhsC (rhsC stage13_3))) Run13_3Part12 Run13_3Part13 (by decide +kernel)
private theorem Run13_3RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_3))) stage13_4 = true := glue13 (rhsC (rhsC (rhsC stage13_3))) Run13_3Part14 Run13_3Part15 (by decide +kernel)
private theorem Run13_3RR : passLayer 13 11340 (rhsC (rhsC stage13_3)) stage13_4 = true := glue13 (rhsC (rhsC stage13_3)) Run13_3RRL Run13_3RRR (by decide +kernel)
private theorem Run13_3R : passLayer 13 11340 (rhsC stage13_3) stage13_4 = true := glue13 (rhsC stage13_3) Run13_3RL Run13_3RR (by decide +kernel)
theorem Run13_3 : passLayer 13 11340 stage13_3 stage13_4 = true := glue13 stage13_3 Run13_3L Run13_3R (by decide +kernel)
#print axioms Run13_3
end
end RectangleAudit.Thirteen
