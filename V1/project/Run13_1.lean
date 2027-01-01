import Blocks13
import Run13_1Part0
import Run13_1Part1
import Run13_1Part2
import Run13_1Part3
import Run13_1Part4
import Run13_1Part5
import Run13_1Part6
import Run13_1Part7
import Run13_1Part8
import Run13_1Part9
import Run13_1Part10
import Run13_1Part11
import Run13_1Part12
import Run13_1Part13
import Run13_1Part14
import Run13_1Part15
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_1))) stage13_2 = true := glue13 (lhsC (lhsC (lhsC stage13_1))) Run13_1Part0 Run13_1Part1 (by decide +kernel)
private theorem Run13_1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_1))) stage13_2 = true := glue13 (rhsC (lhsC (lhsC stage13_1))) Run13_1Part2 Run13_1Part3 (by decide +kernel)
private theorem Run13_1LL : passLayer 13 11340 (lhsC (lhsC stage13_1)) stage13_2 = true := glue13 (lhsC (lhsC stage13_1)) Run13_1LLL Run13_1LLR (by decide +kernel)
private theorem Run13_1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_1))) stage13_2 = true := glue13 (lhsC (rhsC (lhsC stage13_1))) Run13_1Part4 Run13_1Part5 (by decide +kernel)
private theorem Run13_1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_1))) stage13_2 = true := glue13 (rhsC (rhsC (lhsC stage13_1))) Run13_1Part6 Run13_1Part7 (by decide +kernel)
private theorem Run13_1LR : passLayer 13 11340 (rhsC (lhsC stage13_1)) stage13_2 = true := glue13 (rhsC (lhsC stage13_1)) Run13_1LRL Run13_1LRR (by decide +kernel)
private theorem Run13_1L : passLayer 13 11340 (lhsC stage13_1) stage13_2 = true := glue13 (lhsC stage13_1) Run13_1LL Run13_1LR (by decide +kernel)
private theorem Run13_1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_1))) stage13_2 = true := glue13 (lhsC (lhsC (rhsC stage13_1))) Run13_1Part8 Run13_1Part9 (by decide +kernel)
private theorem Run13_1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_1))) stage13_2 = true := glue13 (rhsC (lhsC (rhsC stage13_1))) Run13_1Part10 Run13_1Part11 (by decide +kernel)
private theorem Run13_1RL : passLayer 13 11340 (lhsC (rhsC stage13_1)) stage13_2 = true := glue13 (lhsC (rhsC stage13_1)) Run13_1RLL Run13_1RLR (by decide +kernel)
private theorem Run13_1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_1))) stage13_2 = true := glue13 (lhsC (rhsC (rhsC stage13_1))) Run13_1Part12 Run13_1Part13 (by decide +kernel)
private theorem Run13_1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_1))) stage13_2 = true := glue13 (rhsC (rhsC (rhsC stage13_1))) Run13_1Part14 Run13_1Part15 (by decide +kernel)
private theorem Run13_1RR : passLayer 13 11340 (rhsC (rhsC stage13_1)) stage13_2 = true := glue13 (rhsC (rhsC stage13_1)) Run13_1RRL Run13_1RRR (by decide +kernel)
private theorem Run13_1R : passLayer 13 11340 (rhsC stage13_1) stage13_2 = true := glue13 (rhsC stage13_1) Run13_1RL Run13_1RR (by decide +kernel)
theorem Run13_1 : passLayer 13 11340 stage13_1 stage13_2 = true := glue13 stage13_1 Run13_1L Run13_1R (by decide +kernel)
#print axioms Run13_1
end
end RectangleAudit.Thirteen
