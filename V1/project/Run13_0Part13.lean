import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part13LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LLLLL Run13_0Part13LLLLR (by decide +kernel)
private theorem Run13_0Part13LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LLLRL Run13_0Part13LLLRR (by decide +kernel)
private theorem Run13_0Part13LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13LLLL Run13_0Part13LLLR (by decide +kernel)
private theorem Run13_0Part13LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LLRLL Run13_0Part13LLRLR (by decide +kernel)
private theorem Run13_0Part13LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LLRRL Run13_0Part13LLRRR (by decide +kernel)
private theorem Run13_0Part13LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13LLRL Run13_0Part13LLRR (by decide +kernel)
private theorem Run13_0Part13LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) Run13_0Part13LLL Run13_0Part13LLR (by decide +kernel)
private theorem Run13_0Part13LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LRLLL Run13_0Part13LRLLR (by decide +kernel)
private theorem Run13_0Part13LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LRLRL Run13_0Part13LRLRR (by decide +kernel)
private theorem Run13_0Part13LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13LRLL Run13_0Part13LRLR (by decide +kernel)
private theorem Run13_0Part13LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LRRLL Run13_0Part13LRRLR (by decide +kernel)
private theorem Run13_0Part13LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13LRRRL Run13_0Part13LRRRR (by decide +kernel)
private theorem Run13_0Part13LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13LRRL Run13_0Part13LRRR (by decide +kernel)
private theorem Run13_0Part13LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) Run13_0Part13LRL Run13_0Part13LRR (by decide +kernel)
private theorem Run13_0Part13L : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))) Run13_0Part13LL Run13_0Part13LR (by decide +kernel)
private theorem Run13_0Part13RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RLLLL Run13_0Part13RLLLR (by decide +kernel)
private theorem Run13_0Part13RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RLLRL Run13_0Part13RLLRR (by decide +kernel)
private theorem Run13_0Part13RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13RLLL Run13_0Part13RLLR (by decide +kernel)
private theorem Run13_0Part13RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RLRLL Run13_0Part13RLRLR (by decide +kernel)
private theorem Run13_0Part13RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RLRRL Run13_0Part13RLRRR (by decide +kernel)
private theorem Run13_0Part13RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13RLRL Run13_0Part13RLRR (by decide +kernel)
private theorem Run13_0Part13RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) Run13_0Part13RLL Run13_0Part13RLR (by decide +kernel)
private theorem Run13_0Part13RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RRLLL Run13_0Part13RRLLR (by decide +kernel)
private theorem Run13_0Part13RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RRLRL Run13_0Part13RRLRR (by decide +kernel)
private theorem Run13_0Part13RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13RRLL Run13_0Part13RRLR (by decide +kernel)
private theorem Run13_0Part13RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RRRLL Run13_0Part13RRRLR (by decide +kernel)
private theorem Run13_0Part13RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part13RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part13RRRRL Run13_0Part13RRRRR (by decide +kernel)
private theorem Run13_0Part13RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))))) Run13_0Part13RRRL Run13_0Part13RRRR (by decide +kernel)
private theorem Run13_0Part13RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0)))))) Run13_0Part13RRL Run13_0Part13RRR (by decide +kernel)
private theorem Run13_0Part13R : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_0))))) Run13_0Part13RL Run13_0Part13RR (by decide +kernel)
theorem Run13_0Part13 : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_0)))) Run13_0Part13L Run13_0Part13R (by decide +kernel)
#print axioms Run13_0Part13
end
end RectangleAudit.Thirteen
