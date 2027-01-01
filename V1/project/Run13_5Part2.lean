import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part2LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LLLLL Run13_5Part2LLLLR (by decide +kernel)
private theorem Run13_5Part2LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LLLRL Run13_5Part2LLLRR (by decide +kernel)
private theorem Run13_5Part2LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2LLLL Run13_5Part2LLLR (by decide +kernel)
private theorem Run13_5Part2LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LLRLL Run13_5Part2LLRLR (by decide +kernel)
private theorem Run13_5Part2LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LLRRL Run13_5Part2LLRRR (by decide +kernel)
private theorem Run13_5Part2LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2LLRL Run13_5Part2LLRR (by decide +kernel)
private theorem Run13_5Part2LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))) Run13_5Part2LLL Run13_5Part2LLR (by decide +kernel)
private theorem Run13_5Part2LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LRLLL Run13_5Part2LRLLR (by decide +kernel)
private theorem Run13_5Part2LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LRLRL Run13_5Part2LRLRR (by decide +kernel)
private theorem Run13_5Part2LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2LRLL Run13_5Part2LRLR (by decide +kernel)
private theorem Run13_5Part2LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LRRLL Run13_5Part2LRRLR (by decide +kernel)
private theorem Run13_5Part2LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2LRRRL Run13_5Part2LRRRR (by decide +kernel)
private theorem Run13_5Part2LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2LRRL Run13_5Part2LRRR (by decide +kernel)
private theorem Run13_5Part2LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_5))))) Run13_5Part2LRL Run13_5Part2LRR (by decide +kernel)
private theorem Run13_5Part2L : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_5)))) Run13_5Part2LL Run13_5Part2LR (by decide +kernel)
private theorem Run13_5Part2RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RLLLL Run13_5Part2RLLLR (by decide +kernel)
private theorem Run13_5Part2RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RLLRL Run13_5Part2RLLRR (by decide +kernel)
private theorem Run13_5Part2RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2RLLL Run13_5Part2RLLR (by decide +kernel)
private theorem Run13_5Part2RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RLRLL Run13_5Part2RLRLR (by decide +kernel)
private theorem Run13_5Part2RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RLRRL Run13_5Part2RLRRR (by decide +kernel)
private theorem Run13_5Part2RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2RLRL Run13_5Part2RLRR (by decide +kernel)
private theorem Run13_5Part2RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))) Run13_5Part2RLL Run13_5Part2RLR (by decide +kernel)
private theorem Run13_5Part2RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RRLLL Run13_5Part2RRLLR (by decide +kernel)
private theorem Run13_5Part2RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RRLRL Run13_5Part2RRLRR (by decide +kernel)
private theorem Run13_5Part2RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2RRLL Run13_5Part2RRLR (by decide +kernel)
private theorem Run13_5Part2RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RRRLL Run13_5Part2RRRLR (by decide +kernel)
private theorem Run13_5Part2RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part2RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))))) Run13_5Part2RRRRL Run13_5Part2RRRRR (by decide +kernel)
private theorem Run13_5Part2RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5)))))) Run13_5Part2RRRL Run13_5Part2RRRR (by decide +kernel)
private theorem Run13_5Part2RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_5))))) Run13_5Part2RRL Run13_5Part2RRR (by decide +kernel)
private theorem Run13_5Part2R : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_5)))) Run13_5Part2RL Run13_5Part2RR (by decide +kernel)
theorem Run13_5Part2 : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_5))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC stage13_5))) Run13_5Part2L Run13_5Part2R (by decide +kernel)
#print axioms Run13_5Part2
end
end RectangleAudit.Thirteen
