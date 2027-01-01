import Blocks13
import Run13_4Part0
import Run13_4Part1
import Run13_4Part2
import Run13_4Part3
import Run13_4Part4
import Run13_4Part5
import Run13_4Part6
import Run13_4Part7
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4LL : passLayer 13 11340 (lhsC (lhsC stage13_4)) stage13_5 = true := glue13 (lhsC (lhsC stage13_4)) Run13_4Part0 Run13_4Part1 (by decide +kernel)
private theorem Run13_4LR : passLayer 13 11340 (rhsC (lhsC stage13_4)) stage13_5 = true := glue13 (rhsC (lhsC stage13_4)) Run13_4Part2 Run13_4Part3 (by decide +kernel)
private theorem Run13_4L : passLayer 13 11340 (lhsC stage13_4) stage13_5 = true := glue13 (lhsC stage13_4) Run13_4LL Run13_4LR (by decide +kernel)
private theorem Run13_4RL : passLayer 13 11340 (lhsC (rhsC stage13_4)) stage13_5 = true := glue13 (lhsC (rhsC stage13_4)) Run13_4Part4 Run13_4Part5 (by decide +kernel)
private theorem Run13_4RR : passLayer 13 11340 (rhsC (rhsC stage13_4)) stage13_5 = true := glue13 (rhsC (rhsC stage13_4)) Run13_4Part6 Run13_4Part7 (by decide +kernel)
private theorem Run13_4R : passLayer 13 11340 (rhsC stage13_4) stage13_5 = true := glue13 (rhsC stage13_4) Run13_4RL Run13_4RR (by decide +kernel)
theorem Run13_4 : passLayer 13 11340 stage13_4 stage13_5 = true := glue13 stage13_4 Run13_4L Run13_4R (by decide +kernel)
#print axioms Run13_4
end
end RectangleAudit.Thirteen
