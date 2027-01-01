import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part5LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LLLLL Run13_0Part5LLLLR (by decide +kernel)
private theorem Run13_0Part5LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LLLRL Run13_0Part5LLLRR (by decide +kernel)
private theorem Run13_0Part5LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5LLLL Run13_0Part5LLLR (by decide +kernel)
private theorem Run13_0Part5LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LLRLL Run13_0Part5LLRLR (by decide +kernel)
private theorem Run13_0Part5LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LLRRL Run13_0Part5LLRRR (by decide +kernel)
private theorem Run13_0Part5LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5LLRL Run13_0Part5LLRR (by decide +kernel)
private theorem Run13_0Part5LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part5LLL Run13_0Part5LLR (by decide +kernel)
private theorem Run13_0Part5LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LRLLL Run13_0Part5LRLLR (by decide +kernel)
private theorem Run13_0Part5LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LRLRL Run13_0Part5LRLRR (by decide +kernel)
private theorem Run13_0Part5LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5LRLL Run13_0Part5LRLR (by decide +kernel)
private theorem Run13_0Part5LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LRRLL Run13_0Part5LRRLR (by decide +kernel)
private theorem Run13_0Part5LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5LRRRL Run13_0Part5LRRRR (by decide +kernel)
private theorem Run13_0Part5LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5LRRL Run13_0Part5LRRR (by decide +kernel)
private theorem Run13_0Part5LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part5LRL Run13_0Part5LRR (by decide +kernel)
private theorem Run13_0Part5L : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))) Run13_0Part5LL Run13_0Part5LR (by decide +kernel)
private theorem Run13_0Part5RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RLLLL Run13_0Part5RLLLR (by decide +kernel)
private theorem Run13_0Part5RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RLLRL Run13_0Part5RLLRR (by decide +kernel)
private theorem Run13_0Part5RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5RLLL Run13_0Part5RLLR (by decide +kernel)
private theorem Run13_0Part5RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RLRLL Run13_0Part5RLRLR (by decide +kernel)
private theorem Run13_0Part5RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RLRRL Run13_0Part5RLRRR (by decide +kernel)
private theorem Run13_0Part5RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5RLRL Run13_0Part5RLRR (by decide +kernel)
private theorem Run13_0Part5RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part5RLL Run13_0Part5RLR (by decide +kernel)
private theorem Run13_0Part5RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RRLLL Run13_0Part5RRLLR (by decide +kernel)
private theorem Run13_0Part5RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RRLRL Run13_0Part5RRLRR (by decide +kernel)
private theorem Run13_0Part5RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5RRLL Run13_0Part5RRLR (by decide +kernel)
private theorem Run13_0Part5RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RRRLL Run13_0Part5RRRLR (by decide +kernel)
private theorem Run13_0Part5RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part5RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part5RRRRL Run13_0Part5RRRRR (by decide +kernel)
private theorem Run13_0Part5RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part5RRRL Run13_0Part5RRRR (by decide +kernel)
private theorem Run13_0Part5RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part5RRL Run13_0Part5RRR (by decide +kernel)
private theorem Run13_0Part5R : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_0))))) Run13_0Part5RL Run13_0Part5RR (by decide +kernel)
theorem Run13_0Part5 : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_0)))) Run13_0Part5L Run13_0Part5R (by decide +kernel)
#print axioms Run13_0Part5
end
end RectangleAudit.Thirteen
