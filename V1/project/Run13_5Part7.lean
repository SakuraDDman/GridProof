import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part7LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LLLLL Run13_5Part7LLLLR (by decide +kernel)
private theorem Run13_5Part7LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LLLRL Run13_5Part7LLLRR (by decide +kernel)
private theorem Run13_5Part7LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7LLLL Run13_5Part7LLLR (by decide +kernel)
private theorem Run13_5Part7LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LLRLL Run13_5Part7LLRLR (by decide +kernel)
private theorem Run13_5Part7LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LLRRL Run13_5Part7LLRRR (by decide +kernel)
private theorem Run13_5Part7LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7LLRL Run13_5Part7LLRR (by decide +kernel)
private theorem Run13_5Part7LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))) Run13_5Part7LLL Run13_5Part7LLR (by decide +kernel)
private theorem Run13_5Part7LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LRLLL Run13_5Part7LRLLR (by decide +kernel)
private theorem Run13_5Part7LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LRLRL Run13_5Part7LRLRR (by decide +kernel)
private theorem Run13_5Part7LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7LRLL Run13_5Part7LRLR (by decide +kernel)
private theorem Run13_5Part7LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LRRLL Run13_5Part7LRRLR (by decide +kernel)
private theorem Run13_5Part7LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7LRRRL Run13_5Part7LRRRR (by decide +kernel)
private theorem Run13_5Part7LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7LRRL Run13_5Part7LRRR (by decide +kernel)
private theorem Run13_5Part7LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_5))))) Run13_5Part7LRL Run13_5Part7LRR (by decide +kernel)
private theorem Run13_5Part7L : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_5)))) Run13_5Part7LL Run13_5Part7LR (by decide +kernel)
private theorem Run13_5Part7RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RLLLL Run13_5Part7RLLLR (by decide +kernel)
private theorem Run13_5Part7RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RLLRL Run13_5Part7RLLRR (by decide +kernel)
private theorem Run13_5Part7RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7RLLL Run13_5Part7RLLR (by decide +kernel)
private theorem Run13_5Part7RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RLRLL Run13_5Part7RLRLR (by decide +kernel)
private theorem Run13_5Part7RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RLRRL Run13_5Part7RLRRR (by decide +kernel)
private theorem Run13_5Part7RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7RLRL Run13_5Part7RLRR (by decide +kernel)
private theorem Run13_5Part7RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))) Run13_5Part7RLL Run13_5Part7RLR (by decide +kernel)
private theorem Run13_5Part7RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RRLLL Run13_5Part7RRLLR (by decide +kernel)
private theorem Run13_5Part7RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RRLRL Run13_5Part7RRLRR (by decide +kernel)
private theorem Run13_5Part7RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7RRLL Run13_5Part7RRLR (by decide +kernel)
private theorem Run13_5Part7RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RRRLL Run13_5Part7RRRLR (by decide +kernel)
private theorem Run13_5Part7RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part7RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))))) Run13_5Part7RRRRL Run13_5Part7RRRRR (by decide +kernel)
private theorem Run13_5Part7RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5)))))) Run13_5Part7RRRL Run13_5Part7RRRR (by decide +kernel)
private theorem Run13_5Part7RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_5))))) Run13_5Part7RRL Run13_5Part7RRR (by decide +kernel)
private theorem Run13_5Part7R : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_5)))) Run13_5Part7RL Run13_5Part7RR (by decide +kernel)
theorem Run13_5Part7 : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_5))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC stage13_5))) Run13_5Part7L Run13_5Part7R (by decide +kernel)
#print axioms Run13_5Part7
end
end RectangleAudit.Thirteen
