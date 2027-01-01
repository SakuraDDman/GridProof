import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_8Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_8)))) Run13_8Part0LLLL Run13_8Part0LLLR (by decide +kernel)
private theorem Run13_8Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_8)))) Run13_8Part0LLRL Run13_8Part0LLRR (by decide +kernel)
private theorem Run13_8Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_8))) stage13_9 = true := glue13 (lhsC (lhsC (lhsC stage13_8))) Run13_8Part0LLL Run13_8Part0LLR (by decide +kernel)
private theorem Run13_8Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_8)))) Run13_8Part0LRLL Run13_8Part0LRLR (by decide +kernel)
private theorem Run13_8Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_8)))) Run13_8Part0LRRL Run13_8Part0LRRR (by decide +kernel)
private theorem Run13_8Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_8))) stage13_9 = true := glue13 (rhsC (lhsC (lhsC stage13_8))) Run13_8Part0LRL Run13_8Part0LRR (by decide +kernel)
private theorem Run13_8Part0L : passLayer 13 11340 (lhsC (lhsC stage13_8)) stage13_9 = true := glue13 (lhsC (lhsC stage13_8)) Run13_8Part0LL Run13_8Part0LR (by decide +kernel)
private theorem Run13_8Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_8)))) Run13_8Part0RLLL Run13_8Part0RLLR (by decide +kernel)
private theorem Run13_8Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_8)))) Run13_8Part0RLRL Run13_8Part0RLRR (by decide +kernel)
private theorem Run13_8Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_8))) stage13_9 = true := glue13 (lhsC (rhsC (lhsC stage13_8))) Run13_8Part0RLL Run13_8Part0RLR (by decide +kernel)
private theorem Run13_8Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_8)))) Run13_8Part0RRLL Run13_8Part0RRLR (by decide +kernel)
private theorem Run13_8Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_8)))) Run13_8Part0RRRL Run13_8Part0RRRR (by decide +kernel)
private theorem Run13_8Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_8))) stage13_9 = true := glue13 (rhsC (rhsC (lhsC stage13_8))) Run13_8Part0RRL Run13_8Part0RRR (by decide +kernel)
private theorem Run13_8Part0R : passLayer 13 11340 (rhsC (lhsC stage13_8)) stage13_9 = true := glue13 (rhsC (lhsC stage13_8)) Run13_8Part0RL Run13_8Part0RR (by decide +kernel)
theorem Run13_8Part0 : passLayer 13 11340 (lhsC stage13_8) stage13_9 = true := glue13 (lhsC stage13_8) Run13_8Part0L Run13_8Part0R (by decide +kernel)
#print axioms Run13_8Part0
end
end RectangleAudit.Thirteen
