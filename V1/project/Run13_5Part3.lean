import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part3LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LLLLL Run13_5Part3LLLLR (by decide +kernel)
private theorem Run13_5Part3LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LLLRL Run13_5Part3LLLRR (by decide +kernel)
private theorem Run13_5Part3LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3LLLL Run13_5Part3LLLR (by decide +kernel)
private theorem Run13_5Part3LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LLRLL Run13_5Part3LLRLR (by decide +kernel)
private theorem Run13_5Part3LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LLRRL Run13_5Part3LLRRR (by decide +kernel)
private theorem Run13_5Part3LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3LLRL Run13_5Part3LLRR (by decide +kernel)
private theorem Run13_5Part3LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))) Run13_5Part3LLL Run13_5Part3LLR (by decide +kernel)
private theorem Run13_5Part3LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LRLLL Run13_5Part3LRLLR (by decide +kernel)
private theorem Run13_5Part3LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LRLRL Run13_5Part3LRLRR (by decide +kernel)
private theorem Run13_5Part3LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3LRLL Run13_5Part3LRLR (by decide +kernel)
private theorem Run13_5Part3LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LRRLL Run13_5Part3LRRLR (by decide +kernel)
private theorem Run13_5Part3LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3LRRRL Run13_5Part3LRRRR (by decide +kernel)
private theorem Run13_5Part3LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3LRRL Run13_5Part3LRRR (by decide +kernel)
private theorem Run13_5Part3LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_5))))) Run13_5Part3LRL Run13_5Part3LRR (by decide +kernel)
private theorem Run13_5Part3L : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_5)))) Run13_5Part3LL Run13_5Part3LR (by decide +kernel)
private theorem Run13_5Part3RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RLLLL Run13_5Part3RLLLR (by decide +kernel)
private theorem Run13_5Part3RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RLLRL Run13_5Part3RLLRR (by decide +kernel)
private theorem Run13_5Part3RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3RLLL Run13_5Part3RLLR (by decide +kernel)
private theorem Run13_5Part3RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RLRLL Run13_5Part3RLRLR (by decide +kernel)
private theorem Run13_5Part3RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RLRRL Run13_5Part3RLRRR (by decide +kernel)
private theorem Run13_5Part3RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3RLRL Run13_5Part3RLRR (by decide +kernel)
private theorem Run13_5Part3RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))) Run13_5Part3RLL Run13_5Part3RLR (by decide +kernel)
private theorem Run13_5Part3RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RRLLL Run13_5Part3RRLLR (by decide +kernel)
private theorem Run13_5Part3RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RRLRL Run13_5Part3RRLRR (by decide +kernel)
private theorem Run13_5Part3RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3RRLL Run13_5Part3RRLR (by decide +kernel)
private theorem Run13_5Part3RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RRRLL Run13_5Part3RRRLR (by decide +kernel)
private theorem Run13_5Part3RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part3RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))))) Run13_5Part3RRRRL Run13_5Part3RRRRR (by decide +kernel)
private theorem Run13_5Part3RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5)))))) Run13_5Part3RRRL Run13_5Part3RRRR (by decide +kernel)
private theorem Run13_5Part3RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_5))))) Run13_5Part3RRL Run13_5Part3RRR (by decide +kernel)
private theorem Run13_5Part3R : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_5)))) Run13_5Part3RL Run13_5Part3RR (by decide +kernel)
theorem Run13_5Part3 : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_5))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC stage13_5))) Run13_5Part3L Run13_5Part3R (by decide +kernel)
#print axioms Run13_5Part3
end
end RectangleAudit.Thirteen
