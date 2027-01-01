import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part7LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LLLLL Run13_0Part7LLLLR (by decide +kernel)
private theorem Run13_0Part7LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LLLRL Run13_0Part7LLLRR (by decide +kernel)
private theorem Run13_0Part7LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7LLLL Run13_0Part7LLLR (by decide +kernel)
private theorem Run13_0Part7LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LLRLL Run13_0Part7LLRLR (by decide +kernel)
private theorem Run13_0Part7LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LLRRL Run13_0Part7LLRRR (by decide +kernel)
private theorem Run13_0Part7LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7LLRL Run13_0Part7LLRR (by decide +kernel)
private theorem Run13_0Part7LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part7LLL Run13_0Part7LLR (by decide +kernel)
private theorem Run13_0Part7LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LRLLL Run13_0Part7LRLLR (by decide +kernel)
private theorem Run13_0Part7LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LRLRL Run13_0Part7LRLRR (by decide +kernel)
private theorem Run13_0Part7LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7LRLL Run13_0Part7LRLR (by decide +kernel)
private theorem Run13_0Part7LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LRRLL Run13_0Part7LRRLR (by decide +kernel)
private theorem Run13_0Part7LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7LRRRL Run13_0Part7LRRRR (by decide +kernel)
private theorem Run13_0Part7LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7LRRL Run13_0Part7LRRR (by decide +kernel)
private theorem Run13_0Part7LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part7LRL Run13_0Part7LRR (by decide +kernel)
private theorem Run13_0Part7L : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))) Run13_0Part7LL Run13_0Part7LR (by decide +kernel)
private theorem Run13_0Part7RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RLLLL Run13_0Part7RLLLR (by decide +kernel)
private theorem Run13_0Part7RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RLLRL Run13_0Part7RLLRR (by decide +kernel)
private theorem Run13_0Part7RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7RLLL Run13_0Part7RLLR (by decide +kernel)
private theorem Run13_0Part7RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RLRLL Run13_0Part7RLRLR (by decide +kernel)
private theorem Run13_0Part7RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RLRRL Run13_0Part7RLRRR (by decide +kernel)
private theorem Run13_0Part7RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7RLRL Run13_0Part7RLRR (by decide +kernel)
private theorem Run13_0Part7RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part7RLL Run13_0Part7RLR (by decide +kernel)
private theorem Run13_0Part7RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RRLLL Run13_0Part7RRLLR (by decide +kernel)
private theorem Run13_0Part7RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RRLRL Run13_0Part7RRLRR (by decide +kernel)
private theorem Run13_0Part7RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7RRLL Run13_0Part7RRLR (by decide +kernel)
private theorem Run13_0Part7RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RRRLL Run13_0Part7RRRLR (by decide +kernel)
private theorem Run13_0Part7RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part7RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part7RRRRL Run13_0Part7RRRRR (by decide +kernel)
private theorem Run13_0Part7RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part7RRRL Run13_0Part7RRRR (by decide +kernel)
private theorem Run13_0Part7RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part7RRL Run13_0Part7RRR (by decide +kernel)
private theorem Run13_0Part7R : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_0))))) Run13_0Part7RL Run13_0Part7RR (by decide +kernel)
theorem Run13_0Part7 : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_0)))) Run13_0Part7L Run13_0Part7R (by decide +kernel)
#print axioms Run13_0Part7
end
end RectangleAudit.Thirteen
