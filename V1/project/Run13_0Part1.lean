import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part1LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LLLLL Run13_0Part1LLLLR (by decide +kernel)
private theorem Run13_0Part1LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LLLRL Run13_0Part1LLLRR (by decide +kernel)
private theorem Run13_0Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1LLLL Run13_0Part1LLLR (by decide +kernel)
private theorem Run13_0Part1LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LLRLL Run13_0Part1LLRLR (by decide +kernel)
private theorem Run13_0Part1LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LLRRL Run13_0Part1LLRRR (by decide +kernel)
private theorem Run13_0Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1LLRL Run13_0Part1LLRR (by decide +kernel)
private theorem Run13_0Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part1LLL Run13_0Part1LLR (by decide +kernel)
private theorem Run13_0Part1LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LRLLL Run13_0Part1LRLLR (by decide +kernel)
private theorem Run13_0Part1LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LRLRL Run13_0Part1LRLRR (by decide +kernel)
private theorem Run13_0Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1LRLL Run13_0Part1LRLR (by decide +kernel)
private theorem Run13_0Part1LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LRRLL Run13_0Part1LRRLR (by decide +kernel)
private theorem Run13_0Part1LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1LRRRL Run13_0Part1LRRRR (by decide +kernel)
private theorem Run13_0Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1LRRL Run13_0Part1LRRR (by decide +kernel)
private theorem Run13_0Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part1LRL Run13_0Part1LRR (by decide +kernel)
private theorem Run13_0Part1L : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))) Run13_0Part1LL Run13_0Part1LR (by decide +kernel)
private theorem Run13_0Part1RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RLLLL Run13_0Part1RLLLR (by decide +kernel)
private theorem Run13_0Part1RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RLLRL Run13_0Part1RLLRR (by decide +kernel)
private theorem Run13_0Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1RLLL Run13_0Part1RLLR (by decide +kernel)
private theorem Run13_0Part1RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RLRLL Run13_0Part1RLRLR (by decide +kernel)
private theorem Run13_0Part1RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RLRRL Run13_0Part1RLRRR (by decide +kernel)
private theorem Run13_0Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1RLRL Run13_0Part1RLRR (by decide +kernel)
private theorem Run13_0Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part1RLL Run13_0Part1RLR (by decide +kernel)
private theorem Run13_0Part1RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RRLLL Run13_0Part1RRLLR (by decide +kernel)
private theorem Run13_0Part1RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RRLRL Run13_0Part1RRLRR (by decide +kernel)
private theorem Run13_0Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1RRLL Run13_0Part1RRLR (by decide +kernel)
private theorem Run13_0Part1RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RRRLL Run13_0Part1RRRLR (by decide +kernel)
private theorem Run13_0Part1RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))))) Run13_0Part1RRRRL Run13_0Part1RRRRR (by decide +kernel)
private theorem Run13_0Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))))) Run13_0Part1RRRL Run13_0Part1RRRR (by decide +kernel)
private theorem Run13_0Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0)))))) Run13_0Part1RRL Run13_0Part1RRR (by decide +kernel)
private theorem Run13_0Part1R : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_0))))) Run13_0Part1RL Run13_0Part1RR (by decide +kernel)
theorem Run13_0Part1 : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_0)))) Run13_0Part1L Run13_0Part1R (by decide +kernel)
#print axioms Run13_0Part1
end
end RectangleAudit.Thirteen
