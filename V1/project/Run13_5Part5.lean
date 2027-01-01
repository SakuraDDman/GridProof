import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part5LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LLLLL Run13_5Part5LLLLR (by decide +kernel)
private theorem Run13_5Part5LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LLLRL Run13_5Part5LLLRR (by decide +kernel)
private theorem Run13_5Part5LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5LLLL Run13_5Part5LLLR (by decide +kernel)
private theorem Run13_5Part5LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LLRLL Run13_5Part5LLRLR (by decide +kernel)
private theorem Run13_5Part5LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LLRRL Run13_5Part5LLRRR (by decide +kernel)
private theorem Run13_5Part5LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5LLRL Run13_5Part5LLRR (by decide +kernel)
private theorem Run13_5Part5LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))) Run13_5Part5LLL Run13_5Part5LLR (by decide +kernel)
private theorem Run13_5Part5LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LRLLL Run13_5Part5LRLLR (by decide +kernel)
private theorem Run13_5Part5LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LRLRL Run13_5Part5LRLRR (by decide +kernel)
private theorem Run13_5Part5LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5LRLL Run13_5Part5LRLR (by decide +kernel)
private theorem Run13_5Part5LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LRRLL Run13_5Part5LRRLR (by decide +kernel)
private theorem Run13_5Part5LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5LRRRL Run13_5Part5LRRRR (by decide +kernel)
private theorem Run13_5Part5LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5LRRL Run13_5Part5LRRR (by decide +kernel)
private theorem Run13_5Part5LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_5))))) Run13_5Part5LRL Run13_5Part5LRR (by decide +kernel)
private theorem Run13_5Part5L : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_5)))) Run13_5Part5LL Run13_5Part5LR (by decide +kernel)
private theorem Run13_5Part5RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RLLLL Run13_5Part5RLLLR (by decide +kernel)
private theorem Run13_5Part5RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RLLRL Run13_5Part5RLLRR (by decide +kernel)
private theorem Run13_5Part5RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5RLLL Run13_5Part5RLLR (by decide +kernel)
private theorem Run13_5Part5RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RLRLL Run13_5Part5RLRLR (by decide +kernel)
private theorem Run13_5Part5RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RLRRL Run13_5Part5RLRRR (by decide +kernel)
private theorem Run13_5Part5RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5RLRL Run13_5Part5RLRR (by decide +kernel)
private theorem Run13_5Part5RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))) Run13_5Part5RLL Run13_5Part5RLR (by decide +kernel)
private theorem Run13_5Part5RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RRLLL Run13_5Part5RRLLR (by decide +kernel)
private theorem Run13_5Part5RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RRLRL Run13_5Part5RRLRR (by decide +kernel)
private theorem Run13_5Part5RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5RRLL Run13_5Part5RRLR (by decide +kernel)
private theorem Run13_5Part5RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RRRLL Run13_5Part5RRRLR (by decide +kernel)
private theorem Run13_5Part5RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part5RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))))) Run13_5Part5RRRRL Run13_5Part5RRRRR (by decide +kernel)
private theorem Run13_5Part5RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5)))))) Run13_5Part5RRRL Run13_5Part5RRRR (by decide +kernel)
private theorem Run13_5Part5RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_5))))) Run13_5Part5RRL Run13_5Part5RRR (by decide +kernel)
private theorem Run13_5Part5R : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_5)))) Run13_5Part5RL Run13_5Part5RR (by decide +kernel)
theorem Run13_5Part5 : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_5))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC stage13_5))) Run13_5Part5L Run13_5Part5R (by decide +kernel)
#print axioms Run13_5Part5
end
end RectangleAudit.Thirteen
