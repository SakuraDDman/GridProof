import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part8LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LLLLL Run13_0Part8LLLLR (by decide +kernel)
private theorem Run13_0Part8LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LLLRL Run13_0Part8LLLRR (by decide +kernel)
private theorem Run13_0Part8LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8LLLL Run13_0Part8LLLR (by decide +kernel)
private theorem Run13_0Part8LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LLRLL Run13_0Part8LLRLR (by decide +kernel)
private theorem Run13_0Part8LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LLRRL Run13_0Part8LLRRR (by decide +kernel)
private theorem Run13_0Part8LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8LLRL Run13_0Part8LLRR (by decide +kernel)
private theorem Run13_0Part8LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part8LLL Run13_0Part8LLR (by decide +kernel)
private theorem Run13_0Part8LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LRLLL Run13_0Part8LRLLR (by decide +kernel)
private theorem Run13_0Part8LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LRLRL Run13_0Part8LRLRR (by decide +kernel)
private theorem Run13_0Part8LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8LRLL Run13_0Part8LRLR (by decide +kernel)
private theorem Run13_0Part8LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LRRLL Run13_0Part8LRRLR (by decide +kernel)
private theorem Run13_0Part8LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8LRRRL Run13_0Part8LRRRR (by decide +kernel)
private theorem Run13_0Part8LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8LRRL Run13_0Part8LRRR (by decide +kernel)
private theorem Run13_0Part8LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part8LRL Run13_0Part8LRR (by decide +kernel)
private theorem Run13_0Part8L : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))) Run13_0Part8LL Run13_0Part8LR (by decide +kernel)
private theorem Run13_0Part8RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RLLLL Run13_0Part8RLLLR (by decide +kernel)
private theorem Run13_0Part8RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RLLRL Run13_0Part8RLLRR (by decide +kernel)
private theorem Run13_0Part8RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8RLLL Run13_0Part8RLLR (by decide +kernel)
private theorem Run13_0Part8RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RLRLL Run13_0Part8RLRLR (by decide +kernel)
private theorem Run13_0Part8RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RLRRL Run13_0Part8RLRRR (by decide +kernel)
private theorem Run13_0Part8RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8RLRL Run13_0Part8RLRR (by decide +kernel)
private theorem Run13_0Part8RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part8RLL Run13_0Part8RLR (by decide +kernel)
private theorem Run13_0Part8RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RRLLL Run13_0Part8RRLLR (by decide +kernel)
private theorem Run13_0Part8RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RRLRL Run13_0Part8RRLRR (by decide +kernel)
private theorem Run13_0Part8RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8RRLL Run13_0Part8RRLR (by decide +kernel)
private theorem Run13_0Part8RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RRRLL Run13_0Part8RRRLR (by decide +kernel)
private theorem Run13_0Part8RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part8RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part8RRRRL Run13_0Part8RRRRR (by decide +kernel)
private theorem Run13_0Part8RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part8RRRL Run13_0Part8RRRR (by decide +kernel)
private theorem Run13_0Part8RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part8RRL Run13_0Part8RRR (by decide +kernel)
private theorem Run13_0Part8R : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_0))))) Run13_0Part8RL Run13_0Part8RR (by decide +kernel)
theorem Run13_0Part8 : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_0)))) Run13_0Part8L Run13_0Part8R (by decide +kernel)
#print axioms Run13_0Part8
end
end RectangleAudit.Thirteen
