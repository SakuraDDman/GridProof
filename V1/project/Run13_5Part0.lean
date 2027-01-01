import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part0LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LLLLL Run13_5Part0LLLLR (by decide +kernel)
private theorem Run13_5Part0LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LLLRL Run13_5Part0LLLRR (by decide +kernel)
private theorem Run13_5Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0LLLL Run13_5Part0LLLR (by decide +kernel)
private theorem Run13_5Part0LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LLRLL Run13_5Part0LLRLR (by decide +kernel)
private theorem Run13_5Part0LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LLRRL Run13_5Part0LLRRR (by decide +kernel)
private theorem Run13_5Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0LLRL Run13_5Part0LLRR (by decide +kernel)
private theorem Run13_5Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))) Run13_5Part0LLL Run13_5Part0LLR (by decide +kernel)
private theorem Run13_5Part0LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LRLLL Run13_5Part0LRLLR (by decide +kernel)
private theorem Run13_5Part0LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LRLRL Run13_5Part0LRLRR (by decide +kernel)
private theorem Run13_5Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0LRLL Run13_5Part0LRLR (by decide +kernel)
private theorem Run13_5Part0LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LRRLL Run13_5Part0LRRLR (by decide +kernel)
private theorem Run13_5Part0LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0LRRRL Run13_5Part0LRRRR (by decide +kernel)
private theorem Run13_5Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0LRRL Run13_5Part0LRRR (by decide +kernel)
private theorem Run13_5Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_5))))) Run13_5Part0LRL Run13_5Part0LRR (by decide +kernel)
private theorem Run13_5Part0L : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_5)))) Run13_5Part0LL Run13_5Part0LR (by decide +kernel)
private theorem Run13_5Part0RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RLLLL Run13_5Part0RLLLR (by decide +kernel)
private theorem Run13_5Part0RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RLLRL Run13_5Part0RLLRR (by decide +kernel)
private theorem Run13_5Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0RLLL Run13_5Part0RLLR (by decide +kernel)
private theorem Run13_5Part0RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RLRLL Run13_5Part0RLRLR (by decide +kernel)
private theorem Run13_5Part0RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RLRRL Run13_5Part0RLRRR (by decide +kernel)
private theorem Run13_5Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0RLRL Run13_5Part0RLRR (by decide +kernel)
private theorem Run13_5Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))) Run13_5Part0RLL Run13_5Part0RLR (by decide +kernel)
private theorem Run13_5Part0RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RRLLL Run13_5Part0RRLLR (by decide +kernel)
private theorem Run13_5Part0RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RRLRL Run13_5Part0RRLRR (by decide +kernel)
private theorem Run13_5Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0RRLL Run13_5Part0RRLR (by decide +kernel)
private theorem Run13_5Part0RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RRRLL Run13_5Part0RRRLR (by decide +kernel)
private theorem Run13_5Part0RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))))) Run13_5Part0RRRRL Run13_5Part0RRRRR (by decide +kernel)
private theorem Run13_5Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5)))))) Run13_5Part0RRRL Run13_5Part0RRRR (by decide +kernel)
private theorem Run13_5Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_5))))) Run13_5Part0RRL Run13_5Part0RRR (by decide +kernel)
private theorem Run13_5Part0R : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_5)))) Run13_5Part0RL Run13_5Part0RR (by decide +kernel)
theorem Run13_5Part0 : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_5))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC stage13_5))) Run13_5Part0L Run13_5Part0R (by decide +kernel)
#print axioms Run13_5Part0
end
end RectangleAudit.Thirteen
