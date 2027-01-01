import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part10LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LLLLL Run13_0Part10LLLLR (by decide +kernel)
private theorem Run13_0Part10LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LLLRL Run13_0Part10LLLRR (by decide +kernel)
private theorem Run13_0Part10LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10LLLL Run13_0Part10LLLR (by decide +kernel)
private theorem Run13_0Part10LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LLRLL Run13_0Part10LLRLR (by decide +kernel)
private theorem Run13_0Part10LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LLRRL Run13_0Part10LLRRR (by decide +kernel)
private theorem Run13_0Part10LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10LLRL Run13_0Part10LLRR (by decide +kernel)
private theorem Run13_0Part10LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part10LLL Run13_0Part10LLR (by decide +kernel)
private theorem Run13_0Part10LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LRLLL Run13_0Part10LRLLR (by decide +kernel)
private theorem Run13_0Part10LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LRLRL Run13_0Part10LRLRR (by decide +kernel)
private theorem Run13_0Part10LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10LRLL Run13_0Part10LRLR (by decide +kernel)
private theorem Run13_0Part10LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LRRLL Run13_0Part10LRRLR (by decide +kernel)
private theorem Run13_0Part10LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10LRRRL Run13_0Part10LRRRR (by decide +kernel)
private theorem Run13_0Part10LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10LRRL Run13_0Part10LRRR (by decide +kernel)
private theorem Run13_0Part10LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part10LRL Run13_0Part10LRR (by decide +kernel)
private theorem Run13_0Part10L : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))) Run13_0Part10LL Run13_0Part10LR (by decide +kernel)
private theorem Run13_0Part10RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RLLLL Run13_0Part10RLLLR (by decide +kernel)
private theorem Run13_0Part10RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RLLRL Run13_0Part10RLLRR (by decide +kernel)
private theorem Run13_0Part10RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10RLLL Run13_0Part10RLLR (by decide +kernel)
private theorem Run13_0Part10RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RLRLL Run13_0Part10RLRLR (by decide +kernel)
private theorem Run13_0Part10RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RLRRL Run13_0Part10RLRRR (by decide +kernel)
private theorem Run13_0Part10RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10RLRL Run13_0Part10RLRR (by decide +kernel)
private theorem Run13_0Part10RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part10RLL Run13_0Part10RLR (by decide +kernel)
private theorem Run13_0Part10RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RRLLL Run13_0Part10RRLLR (by decide +kernel)
private theorem Run13_0Part10RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RRLRL Run13_0Part10RRLRR (by decide +kernel)
private theorem Run13_0Part10RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10RRLL Run13_0Part10RRLR (by decide +kernel)
private theorem Run13_0Part10RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RRRLL Run13_0Part10RRRLR (by decide +kernel)
private theorem Run13_0Part10RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part10RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part10RRRRL Run13_0Part10RRRRR (by decide +kernel)
private theorem Run13_0Part10RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part10RRRL Run13_0Part10RRRR (by decide +kernel)
private theorem Run13_0Part10RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part10RRL Run13_0Part10RRR (by decide +kernel)
private theorem Run13_0Part10R : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_0))))) Run13_0Part10RL Run13_0Part10RR (by decide +kernel)
theorem Run13_0Part10 : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_0)))) Run13_0Part10L Run13_0Part10R (by decide +kernel)
#print axioms Run13_0Part10
end
end RectangleAudit.Thirteen
