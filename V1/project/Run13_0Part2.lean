import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part2LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LLLLL Run13_0Part2LLLLR (by decide +kernel)
private theorem Run13_0Part2LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LLLRL Run13_0Part2LLLRR (by decide +kernel)
private theorem Run13_0Part2LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2LLLL Run13_0Part2LLLR (by decide +kernel)
private theorem Run13_0Part2LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LLRLL Run13_0Part2LLRLR (by decide +kernel)
private theorem Run13_0Part2LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LLRRL Run13_0Part2LLRRR (by decide +kernel)
private theorem Run13_0Part2LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2LLRL Run13_0Part2LLRR (by decide +kernel)
private theorem Run13_0Part2LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part2LLL Run13_0Part2LLR (by decide +kernel)
private theorem Run13_0Part2LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LRLLL Run13_0Part2LRLLR (by decide +kernel)
private theorem Run13_0Part2LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LRLRL Run13_0Part2LRLRR (by decide +kernel)
private theorem Run13_0Part2LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2LRLL Run13_0Part2LRLR (by decide +kernel)
private theorem Run13_0Part2LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LRRLL Run13_0Part2LRRLR (by decide +kernel)
private theorem Run13_0Part2LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2LRRRL Run13_0Part2LRRRR (by decide +kernel)
private theorem Run13_0Part2LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2LRRL Run13_0Part2LRRR (by decide +kernel)
private theorem Run13_0Part2LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part2LRL Run13_0Part2LRR (by decide +kernel)
private theorem Run13_0Part2L : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))) Run13_0Part2LL Run13_0Part2LR (by decide +kernel)
private theorem Run13_0Part2RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RLLLL Run13_0Part2RLLLR (by decide +kernel)
private theorem Run13_0Part2RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RLLRL Run13_0Part2RLLRR (by decide +kernel)
private theorem Run13_0Part2RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2RLLL Run13_0Part2RLLR (by decide +kernel)
private theorem Run13_0Part2RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RLRLL Run13_0Part2RLRLR (by decide +kernel)
private theorem Run13_0Part2RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RLRRL Run13_0Part2RLRRR (by decide +kernel)
private theorem Run13_0Part2RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2RLRL Run13_0Part2RLRR (by decide +kernel)
private theorem Run13_0Part2RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part2RLL Run13_0Part2RLR (by decide +kernel)
private theorem Run13_0Part2RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RRLLL Run13_0Part2RRLLR (by decide +kernel)
private theorem Run13_0Part2RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RRLRL Run13_0Part2RRLRR (by decide +kernel)
private theorem Run13_0Part2RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2RRLL Run13_0Part2RRLR (by decide +kernel)
private theorem Run13_0Part2RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RRRLL Run13_0Part2RRRLR (by decide +kernel)
private theorem Run13_0Part2RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part2RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part2RRRRL Run13_0Part2RRRRR (by decide +kernel)
private theorem Run13_0Part2RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))))) Run13_0Part2RRRL Run13_0Part2RRRR (by decide +kernel)
private theorem Run13_0Part2RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0)))))) Run13_0Part2RRL Run13_0Part2RRR (by decide +kernel)
private theorem Run13_0Part2R : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_0))))) Run13_0Part2RL Run13_0Part2RR (by decide +kernel)
theorem Run13_0Part2 : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_0)))) Run13_0Part2L Run13_0Part2R (by decide +kernel)
#print axioms Run13_0Part2
end
end RectangleAudit.Thirteen
