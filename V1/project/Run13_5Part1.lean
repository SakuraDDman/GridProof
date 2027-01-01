import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part1LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LLLLL Run13_5Part1LLLLR (by decide +kernel)
private theorem Run13_5Part1LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LLLRL Run13_5Part1LLLRR (by decide +kernel)
private theorem Run13_5Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1LLLL Run13_5Part1LLLR (by decide +kernel)
private theorem Run13_5Part1LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LLRLL Run13_5Part1LLRLR (by decide +kernel)
private theorem Run13_5Part1LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LLRRL Run13_5Part1LLRRR (by decide +kernel)
private theorem Run13_5Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1LLRL Run13_5Part1LLRR (by decide +kernel)
private theorem Run13_5Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))) Run13_5Part1LLL Run13_5Part1LLR (by decide +kernel)
private theorem Run13_5Part1LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LRLLL Run13_5Part1LRLLR (by decide +kernel)
private theorem Run13_5Part1LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LRLRL Run13_5Part1LRLRR (by decide +kernel)
private theorem Run13_5Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1LRLL Run13_5Part1LRLR (by decide +kernel)
private theorem Run13_5Part1LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LRRLL Run13_5Part1LRRLR (by decide +kernel)
private theorem Run13_5Part1LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1LRRRL Run13_5Part1LRRRR (by decide +kernel)
private theorem Run13_5Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1LRRL Run13_5Part1LRRR (by decide +kernel)
private theorem Run13_5Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_5))))) Run13_5Part1LRL Run13_5Part1LRR (by decide +kernel)
private theorem Run13_5Part1L : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_5)))) Run13_5Part1LL Run13_5Part1LR (by decide +kernel)
private theorem Run13_5Part1RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RLLLL Run13_5Part1RLLLR (by decide +kernel)
private theorem Run13_5Part1RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RLLRL Run13_5Part1RLLRR (by decide +kernel)
private theorem Run13_5Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1RLLL Run13_5Part1RLLR (by decide +kernel)
private theorem Run13_5Part1RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RLRLL Run13_5Part1RLRLR (by decide +kernel)
private theorem Run13_5Part1RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RLRRL Run13_5Part1RLRRR (by decide +kernel)
private theorem Run13_5Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1RLRL Run13_5Part1RLRR (by decide +kernel)
private theorem Run13_5Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))) Run13_5Part1RLL Run13_5Part1RLR (by decide +kernel)
private theorem Run13_5Part1RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RRLLL Run13_5Part1RRLLR (by decide +kernel)
private theorem Run13_5Part1RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RRLRL Run13_5Part1RRLRR (by decide +kernel)
private theorem Run13_5Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1RRLL Run13_5Part1RRLR (by decide +kernel)
private theorem Run13_5Part1RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RRRLL Run13_5Part1RRRLR (by decide +kernel)
private theorem Run13_5Part1RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))))) Run13_5Part1RRRRL Run13_5Part1RRRRR (by decide +kernel)
private theorem Run13_5Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5)))))) Run13_5Part1RRRL Run13_5Part1RRRR (by decide +kernel)
private theorem Run13_5Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_5))))) Run13_5Part1RRL Run13_5Part1RRR (by decide +kernel)
private theorem Run13_5Part1R : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_5)))) Run13_5Part1RL Run13_5Part1RR (by decide +kernel)
theorem Run13_5Part1 : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_5))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC stage13_5))) Run13_5Part1L Run13_5Part1R (by decide +kernel)
#print axioms Run13_5Part1
end
end RectangleAudit.Thirteen
