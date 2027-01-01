import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part0LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LLLLL Run13_0Part0LLLLR (by decide +kernel)
private theorem Run13_0Part0LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LLLRL Run13_0Part0LLLRR (by decide +kernel)
private theorem Run13_0Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0LLLL Run13_0Part0LLLR (by decide +kernel)
private theorem Run13_0Part0LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LLRLL Run13_0Part0LLRLR (by decide +kernel)
private theorem Run13_0Part0LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LLRRL Run13_0Part0LLRRR (by decide +kernel)
private theorem Run13_0Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0LLRL Run13_0Part0LLRR (by decide +kernel)
private theorem Run13_0Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part0LLL Run13_0Part0LLR (by decide +kernel)
private theorem Run13_0Part0LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LRLLL Run13_0Part0LRLLR (by decide +kernel)
private theorem Run13_0Part0LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LRLRL Run13_0Part0LRLRR (by decide +kernel)
private theorem Run13_0Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0LRLL Run13_0Part0LRLR (by decide +kernel)
private theorem Run13_0Part0LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LRRLL Run13_0Part0LRRLR (by decide +kernel)
private theorem Run13_0Part0LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0LRRRL Run13_0Part0LRRRR (by decide +kernel)
private theorem Run13_0Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0LRRL Run13_0Part0LRRR (by decide +kernel)
private theorem Run13_0Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part0LRL Run13_0Part0LRR (by decide +kernel)
private theorem Run13_0Part0L : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))) Run13_0Part0LL Run13_0Part0LR (by decide +kernel)
private theorem Run13_0Part0RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RLLLL Run13_0Part0RLLLR (by decide +kernel)
private theorem Run13_0Part0RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RLLRL Run13_0Part0RLLRR (by decide +kernel)
private theorem Run13_0Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0RLLL Run13_0Part0RLLR (by decide +kernel)
private theorem Run13_0Part0RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RLRLL Run13_0Part0RLRLR (by decide +kernel)
private theorem Run13_0Part0RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RLRRL Run13_0Part0RLRRR (by decide +kernel)
private theorem Run13_0Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0RLRL Run13_0Part0RLRR (by decide +kernel)
private theorem Run13_0Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part0RLL Run13_0Part0RLR (by decide +kernel)
private theorem Run13_0Part0RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RRLLL Run13_0Part0RRLLR (by decide +kernel)
private theorem Run13_0Part0RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RRLRL Run13_0Part0RRLRR (by decide +kernel)
private theorem Run13_0Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0RRLL Run13_0Part0RRLR (by decide +kernel)
private theorem Run13_0Part0RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RRRLL Run13_0Part0RRRLR (by decide +kernel)
private theorem Run13_0Part0RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part0RRRRL Run13_0Part0RRRRR (by decide +kernel)
private theorem Run13_0Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part0RRRL Run13_0Part0RRRR (by decide +kernel)
private theorem Run13_0Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part0RRL Run13_0Part0RRR (by decide +kernel)
private theorem Run13_0Part0R : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_0))))) Run13_0Part0RL Run13_0Part0RR (by decide +kernel)
theorem Run13_0Part0 : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_0)))) Run13_0Part0L Run13_0Part0R (by decide +kernel)
#print axioms Run13_0Part0
end
end RectangleAudit.Thirteen
