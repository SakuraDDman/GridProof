import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part4LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LLLLL Run13_0Part4LLLLR (by decide +kernel)
private theorem Run13_0Part4LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LLLRL Run13_0Part4LLLRR (by decide +kernel)
private theorem Run13_0Part4LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4LLLL Run13_0Part4LLLR (by decide +kernel)
private theorem Run13_0Part4LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LLRLL Run13_0Part4LLRLR (by decide +kernel)
private theorem Run13_0Part4LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LLRRL Run13_0Part4LLRRR (by decide +kernel)
private theorem Run13_0Part4LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4LLRL Run13_0Part4LLRR (by decide +kernel)
private theorem Run13_0Part4LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part4LLL Run13_0Part4LLR (by decide +kernel)
private theorem Run13_0Part4LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LRLLL Run13_0Part4LRLLR (by decide +kernel)
private theorem Run13_0Part4LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LRLRL Run13_0Part4LRLRR (by decide +kernel)
private theorem Run13_0Part4LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4LRLL Run13_0Part4LRLR (by decide +kernel)
private theorem Run13_0Part4LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LRRLL Run13_0Part4LRRLR (by decide +kernel)
private theorem Run13_0Part4LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4LRRRL Run13_0Part4LRRRR (by decide +kernel)
private theorem Run13_0Part4LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4LRRL Run13_0Part4LRRR (by decide +kernel)
private theorem Run13_0Part4LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part4LRL Run13_0Part4LRR (by decide +kernel)
private theorem Run13_0Part4L : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))) Run13_0Part4LL Run13_0Part4LR (by decide +kernel)
private theorem Run13_0Part4RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RLLLL Run13_0Part4RLLLR (by decide +kernel)
private theorem Run13_0Part4RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RLLRL Run13_0Part4RLLRR (by decide +kernel)
private theorem Run13_0Part4RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4RLLL Run13_0Part4RLLR (by decide +kernel)
private theorem Run13_0Part4RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RLRLL Run13_0Part4RLRLR (by decide +kernel)
private theorem Run13_0Part4RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RLRRL Run13_0Part4RLRRR (by decide +kernel)
private theorem Run13_0Part4RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4RLRL Run13_0Part4RLRR (by decide +kernel)
private theorem Run13_0Part4RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part4RLL Run13_0Part4RLR (by decide +kernel)
private theorem Run13_0Part4RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RRLLL Run13_0Part4RRLLR (by decide +kernel)
private theorem Run13_0Part4RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RRLRL Run13_0Part4RRLRR (by decide +kernel)
private theorem Run13_0Part4RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4RRLL Run13_0Part4RRLR (by decide +kernel)
private theorem Run13_0Part4RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RRRLL Run13_0Part4RRRLR (by decide +kernel)
private theorem Run13_0Part4RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part4RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part4RRRRL Run13_0Part4RRRRR (by decide +kernel)
private theorem Run13_0Part4RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))))) Run13_0Part4RRRL Run13_0Part4RRRR (by decide +kernel)
private theorem Run13_0Part4RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0)))))) Run13_0Part4RRL Run13_0Part4RRR (by decide +kernel)
private theorem Run13_0Part4R : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_0))))) Run13_0Part4RL Run13_0Part4RR (by decide +kernel)
theorem Run13_0Part4 : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_0)))) Run13_0Part4L Run13_0Part4R (by decide +kernel)
#print axioms Run13_0Part4
end
end RectangleAudit.Thirteen
