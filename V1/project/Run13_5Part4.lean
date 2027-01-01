import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part4LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LLLLL Run13_5Part4LLLLR (by decide +kernel)
private theorem Run13_5Part4LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LLLRL Run13_5Part4LLLRR (by decide +kernel)
private theorem Run13_5Part4LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4LLLL Run13_5Part4LLLR (by decide +kernel)
private theorem Run13_5Part4LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LLRLL Run13_5Part4LLRLR (by decide +kernel)
private theorem Run13_5Part4LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LLRRL Run13_5Part4LLRRR (by decide +kernel)
private theorem Run13_5Part4LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4LLRL Run13_5Part4LLRR (by decide +kernel)
private theorem Run13_5Part4LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))) Run13_5Part4LLL Run13_5Part4LLR (by decide +kernel)
private theorem Run13_5Part4LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LRLLL Run13_5Part4LRLLR (by decide +kernel)
private theorem Run13_5Part4LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LRLRL Run13_5Part4LRLRR (by decide +kernel)
private theorem Run13_5Part4LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4LRLL Run13_5Part4LRLR (by decide +kernel)
private theorem Run13_5Part4LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LRRLL Run13_5Part4LRRLR (by decide +kernel)
private theorem Run13_5Part4LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4LRRRL Run13_5Part4LRRRR (by decide +kernel)
private theorem Run13_5Part4LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4LRRL Run13_5Part4LRRR (by decide +kernel)
private theorem Run13_5Part4LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_5))))) Run13_5Part4LRL Run13_5Part4LRR (by decide +kernel)
private theorem Run13_5Part4L : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_5)))) Run13_5Part4LL Run13_5Part4LR (by decide +kernel)
private theorem Run13_5Part4RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RLLLL Run13_5Part4RLLLR (by decide +kernel)
private theorem Run13_5Part4RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RLLRL Run13_5Part4RLLRR (by decide +kernel)
private theorem Run13_5Part4RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4RLLL Run13_5Part4RLLR (by decide +kernel)
private theorem Run13_5Part4RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RLRLL Run13_5Part4RLRLR (by decide +kernel)
private theorem Run13_5Part4RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RLRRL Run13_5Part4RLRRR (by decide +kernel)
private theorem Run13_5Part4RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4RLRL Run13_5Part4RLRR (by decide +kernel)
private theorem Run13_5Part4RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))) Run13_5Part4RLL Run13_5Part4RLR (by decide +kernel)
private theorem Run13_5Part4RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RRLLL Run13_5Part4RRLLR (by decide +kernel)
private theorem Run13_5Part4RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RRLRL Run13_5Part4RRLRR (by decide +kernel)
private theorem Run13_5Part4RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4RRLL Run13_5Part4RRLR (by decide +kernel)
private theorem Run13_5Part4RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RRRLL Run13_5Part4RRRLR (by decide +kernel)
private theorem Run13_5Part4RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part4RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))))) Run13_5Part4RRRRL Run13_5Part4RRRRR (by decide +kernel)
private theorem Run13_5Part4RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5)))))) Run13_5Part4RRRL Run13_5Part4RRRR (by decide +kernel)
private theorem Run13_5Part4RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_5))))) Run13_5Part4RRL Run13_5Part4RRR (by decide +kernel)
private theorem Run13_5Part4R : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_5)))) Run13_5Part4RL Run13_5Part4RR (by decide +kernel)
theorem Run13_5Part4 : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_5))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC stage13_5))) Run13_5Part4L Run13_5Part4R (by decide +kernel)
#print axioms Run13_5Part4
end
end RectangleAudit.Thirteen
