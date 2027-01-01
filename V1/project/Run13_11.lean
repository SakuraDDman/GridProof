import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_11LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11LL : passLayer 13 11340 (lhsC (lhsC stage13_11)) stage13_12 = true := glue13 (lhsC (lhsC stage13_11)) Run13_11LLL Run13_11LLR (by decide +kernel)
private theorem Run13_11LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11LR : passLayer 13 11340 (rhsC (lhsC stage13_11)) stage13_12 = true := glue13 (rhsC (lhsC stage13_11)) Run13_11LRL Run13_11LRR (by decide +kernel)
private theorem Run13_11L : passLayer 13 11340 (lhsC stage13_11) stage13_12 = true := glue13 (lhsC stage13_11) Run13_11LL Run13_11LR (by decide +kernel)
private theorem Run13_11RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11RL : passLayer 13 11340 (lhsC (rhsC stage13_11)) stage13_12 = true := glue13 (lhsC (rhsC stage13_11)) Run13_11RLL Run13_11RLR (by decide +kernel)
private theorem Run13_11RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_11))) stage13_12 = true := by decide +kernel
private theorem Run13_11RR : passLayer 13 11340 (rhsC (rhsC stage13_11)) stage13_12 = true := glue13 (rhsC (rhsC stage13_11)) Run13_11RRL Run13_11RRR (by decide +kernel)
private theorem Run13_11R : passLayer 13 11340 (rhsC stage13_11) stage13_12 = true := glue13 (rhsC stage13_11) Run13_11RL Run13_11RR (by decide +kernel)
theorem Run13_11 : passLayer 13 11340 stage13_11 stage13_12 = true := glue13 stage13_11 Run13_11L Run13_11R (by decide +kernel)
#print axioms Run13_11
end
end RectangleAudit.Thirteen
