import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_5Part6LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LLLLL Run13_5Part6LLLLR (by decide +kernel)
private theorem Run13_5Part6LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LLLRL Run13_5Part6LLLRR (by decide +kernel)
private theorem Run13_5Part6LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6LLLL Run13_5Part6LLLR (by decide +kernel)
private theorem Run13_5Part6LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LLRLL Run13_5Part6LLRLR (by decide +kernel)
private theorem Run13_5Part6LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LLRRL Run13_5Part6LLRRR (by decide +kernel)
private theorem Run13_5Part6LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6LLRL Run13_5Part6LLRR (by decide +kernel)
private theorem Run13_5Part6LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))) Run13_5Part6LLL Run13_5Part6LLR (by decide +kernel)
private theorem Run13_5Part6LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LRLLL Run13_5Part6LRLLR (by decide +kernel)
private theorem Run13_5Part6LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LRLRL Run13_5Part6LRLRR (by decide +kernel)
private theorem Run13_5Part6LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6LRLL Run13_5Part6LRLR (by decide +kernel)
private theorem Run13_5Part6LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LRRLL Run13_5Part6LRRLR (by decide +kernel)
private theorem Run13_5Part6LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6LRRRL Run13_5Part6LRRRR (by decide +kernel)
private theorem Run13_5Part6LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6LRRL Run13_5Part6LRRR (by decide +kernel)
private theorem Run13_5Part6LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_5))))) Run13_5Part6LRL Run13_5Part6LRR (by decide +kernel)
private theorem Run13_5Part6L : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_5)))) Run13_5Part6LL Run13_5Part6LR (by decide +kernel)
private theorem Run13_5Part6RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RLLLL Run13_5Part6RLLLR (by decide +kernel)
private theorem Run13_5Part6RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RLLRL Run13_5Part6RLLRR (by decide +kernel)
private theorem Run13_5Part6RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6RLLL Run13_5Part6RLLR (by decide +kernel)
private theorem Run13_5Part6RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RLRLL Run13_5Part6RLRLR (by decide +kernel)
private theorem Run13_5Part6RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RLRRL Run13_5Part6RLRRR (by decide +kernel)
private theorem Run13_5Part6RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6RLRL Run13_5Part6RLRR (by decide +kernel)
private theorem Run13_5Part6RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))) Run13_5Part6RLL Run13_5Part6RLR (by decide +kernel)
private theorem Run13_5Part6RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RRLLL Run13_5Part6RRLLR (by decide +kernel)
private theorem Run13_5Part6RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RRLRL Run13_5Part6RRLRR (by decide +kernel)
private theorem Run13_5Part6RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6RRLL Run13_5Part6RRLR (by decide +kernel)
private theorem Run13_5Part6RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RRRLL Run13_5Part6RRRLR (by decide +kernel)
private theorem Run13_5Part6RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))))) stage13_6 = true := by decide +kernel
private theorem Run13_5Part6RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))))) Run13_5Part6RRRRL Run13_5Part6RRRRR (by decide +kernel)
private theorem Run13_5Part6RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) stage13_6 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5)))))) Run13_5Part6RRRL Run13_5Part6RRRR (by decide +kernel)
private theorem Run13_5Part6RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))) stage13_6 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_5))))) Run13_5Part6RRL Run13_5Part6RRR (by decide +kernel)
private theorem Run13_5Part6R : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_5)))) stage13_6 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_5)))) Run13_5Part6RL Run13_5Part6RR (by decide +kernel)
theorem Run13_5Part6 : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_5))) stage13_6 = true := glue13 (lhsC (rhsC (rhsC stage13_5))) Run13_5Part6L Run13_5Part6R (by decide +kernel)
#print axioms Run13_5Part6
end
end RectangleAudit.Thirteen
