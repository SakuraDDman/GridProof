import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part9LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LLLLL Run13_0Part9LLLLR (by decide +kernel)
private theorem Run13_0Part9LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LLLRL Run13_0Part9LLLRR (by decide +kernel)
private theorem Run13_0Part9LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9LLLL Run13_0Part9LLLR (by decide +kernel)
private theorem Run13_0Part9LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LLRLL Run13_0Part9LLRLR (by decide +kernel)
private theorem Run13_0Part9LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LLRRL Run13_0Part9LLRRR (by decide +kernel)
private theorem Run13_0Part9LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9LLRL Run13_0Part9LLRR (by decide +kernel)
private theorem Run13_0Part9LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part9LLL Run13_0Part9LLR (by decide +kernel)
private theorem Run13_0Part9LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LRLLL Run13_0Part9LRLLR (by decide +kernel)
private theorem Run13_0Part9LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LRLRL Run13_0Part9LRLRR (by decide +kernel)
private theorem Run13_0Part9LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9LRLL Run13_0Part9LRLR (by decide +kernel)
private theorem Run13_0Part9LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LRRLL Run13_0Part9LRRLR (by decide +kernel)
private theorem Run13_0Part9LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9LRRRL Run13_0Part9LRRRR (by decide +kernel)
private theorem Run13_0Part9LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9LRRL Run13_0Part9LRRR (by decide +kernel)
private theorem Run13_0Part9LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part9LRL Run13_0Part9LRR (by decide +kernel)
private theorem Run13_0Part9L : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))) Run13_0Part9LL Run13_0Part9LR (by decide +kernel)
private theorem Run13_0Part9RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RLLLL Run13_0Part9RLLLR (by decide +kernel)
private theorem Run13_0Part9RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RLLRL Run13_0Part9RLLRR (by decide +kernel)
private theorem Run13_0Part9RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9RLLL Run13_0Part9RLLR (by decide +kernel)
private theorem Run13_0Part9RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RLRLL Run13_0Part9RLRLR (by decide +kernel)
private theorem Run13_0Part9RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RLRRL Run13_0Part9RLRRR (by decide +kernel)
private theorem Run13_0Part9RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9RLRL Run13_0Part9RLRR (by decide +kernel)
private theorem Run13_0Part9RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part9RLL Run13_0Part9RLR (by decide +kernel)
private theorem Run13_0Part9RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RRLLL Run13_0Part9RRLLR (by decide +kernel)
private theorem Run13_0Part9RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RRLRL Run13_0Part9RRLRR (by decide +kernel)
private theorem Run13_0Part9RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9RRLL Run13_0Part9RRLR (by decide +kernel)
private theorem Run13_0Part9RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RRRLL Run13_0Part9RRRLR (by decide +kernel)
private theorem Run13_0Part9RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part9RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part9RRRRL Run13_0Part9RRRRR (by decide +kernel)
private theorem Run13_0Part9RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))))) Run13_0Part9RRRL Run13_0Part9RRRR (by decide +kernel)
private theorem Run13_0Part9RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0)))))) Run13_0Part9RRL Run13_0Part9RRR (by decide +kernel)
private theorem Run13_0Part9R : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_0))))) Run13_0Part9RL Run13_0Part9RR (by decide +kernel)
theorem Run13_0Part9 : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_0)))) Run13_0Part9L Run13_0Part9R (by decide +kernel)
#print axioms Run13_0Part9
end
end RectangleAudit.Thirteen
