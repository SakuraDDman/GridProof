import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_12LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12LL : passLayer 13 11340 (lhsC (lhsC stage13_12)) stage13_13 = true := glue13 (lhsC (lhsC stage13_12)) Run13_12LLL Run13_12LLR (by decide +kernel)
private theorem Run13_12LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12LR : passLayer 13 11340 (rhsC (lhsC stage13_12)) stage13_13 = true := glue13 (rhsC (lhsC stage13_12)) Run13_12LRL Run13_12LRR (by decide +kernel)
private theorem Run13_12L : passLayer 13 11340 (lhsC stage13_12) stage13_13 = true := glue13 (lhsC stage13_12) Run13_12LL Run13_12LR (by decide +kernel)
private theorem Run13_12RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12RL : passLayer 13 11340 (lhsC (rhsC stage13_12)) stage13_13 = true := glue13 (lhsC (rhsC stage13_12)) Run13_12RLL Run13_12RLR (by decide +kernel)
private theorem Run13_12RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_12))) stage13_13 = true := by decide +kernel
private theorem Run13_12RR : passLayer 13 11340 (rhsC (rhsC stage13_12)) stage13_13 = true := glue13 (rhsC (rhsC stage13_12)) Run13_12RRL Run13_12RRR (by decide +kernel)
private theorem Run13_12R : passLayer 13 11340 (rhsC stage13_12) stage13_13 = true := glue13 (rhsC stage13_12) Run13_12RL Run13_12RR (by decide +kernel)
theorem Run13_12 : passLayer 13 11340 stage13_12 stage13_13 = true := glue13 stage13_12 Run13_12L Run13_12R (by decide +kernel)
#print axioms Run13_12
end
end RectangleAudit.Thirteen
