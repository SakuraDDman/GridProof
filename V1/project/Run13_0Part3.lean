import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part3LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LLLLL Run13_0Part3LLLLR (by decide +kernel)
private theorem Run13_0Part3LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LLLRL Run13_0Part3LLLRR (by decide +kernel)
private theorem Run13_0Part3LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3LLLL Run13_0Part3LLLR (by decide +kernel)
private theorem Run13_0Part3LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LLRLL Run13_0Part3LLRLR (by decide +kernel)
private theorem Run13_0Part3LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LLRRL Run13_0Part3LLRRR (by decide +kernel)
private theorem Run13_0Part3LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3LLRL Run13_0Part3LLRR (by decide +kernel)
private theorem Run13_0Part3LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part3LLL Run13_0Part3LLR (by decide +kernel)
private theorem Run13_0Part3LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LRLLL Run13_0Part3LRLLR (by decide +kernel)
private theorem Run13_0Part3LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LRLRL Run13_0Part3LRLRR (by decide +kernel)
private theorem Run13_0Part3LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3LRLL Run13_0Part3LRLR (by decide +kernel)
private theorem Run13_0Part3LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LRRLL Run13_0Part3LRRLR (by decide +kernel)
private theorem Run13_0Part3LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3LRRRL Run13_0Part3LRRRR (by decide +kernel)
private theorem Run13_0Part3LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3LRRL Run13_0Part3LRRR (by decide +kernel)
private theorem Run13_0Part3LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part3LRL Run13_0Part3LRR (by decide +kernel)
private theorem Run13_0Part3L : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))) Run13_0Part3LL Run13_0Part3LR (by decide +kernel)
private theorem Run13_0Part3RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RLLLL Run13_0Part3RLLLR (by decide +kernel)
private theorem Run13_0Part3RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RLLRL Run13_0Part3RLLRR (by decide +kernel)
private theorem Run13_0Part3RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3RLLL Run13_0Part3RLLR (by decide +kernel)
private theorem Run13_0Part3RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RLRLL Run13_0Part3RLRLR (by decide +kernel)
private theorem Run13_0Part3RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RLRRL Run13_0Part3RLRRR (by decide +kernel)
private theorem Run13_0Part3RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3RLRL Run13_0Part3RLRR (by decide +kernel)
private theorem Run13_0Part3RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part3RLL Run13_0Part3RLR (by decide +kernel)
private theorem Run13_0Part3RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RRLLL Run13_0Part3RRLLR (by decide +kernel)
private theorem Run13_0Part3RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RRLRL Run13_0Part3RRLRR (by decide +kernel)
private theorem Run13_0Part3RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3RRLL Run13_0Part3RRLR (by decide +kernel)
private theorem Run13_0Part3RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RRRLL Run13_0Part3RRRLR (by decide +kernel)
private theorem Run13_0Part3RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part3RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part3RRRRL Run13_0Part3RRRRR (by decide +kernel)
private theorem Run13_0Part3RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part3RRRL Run13_0Part3RRRR (by decide +kernel)
private theorem Run13_0Part3RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part3RRL Run13_0Part3RRR (by decide +kernel)
private theorem Run13_0Part3R : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_0))))) Run13_0Part3RL Run13_0Part3RR (by decide +kernel)
theorem Run13_0Part3 : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_0)))) Run13_0Part3L Run13_0Part3R (by decide +kernel)
#print axioms Run13_0Part3
end
end RectangleAudit.Thirteen
