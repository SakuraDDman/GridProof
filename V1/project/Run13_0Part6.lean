import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part6LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LLLLL Run13_0Part6LLLLR (by decide +kernel)
private theorem Run13_0Part6LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LLLRL Run13_0Part6LLLRR (by decide +kernel)
private theorem Run13_0Part6LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6LLLL Run13_0Part6LLLR (by decide +kernel)
private theorem Run13_0Part6LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LLRLL Run13_0Part6LLRLR (by decide +kernel)
private theorem Run13_0Part6LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LLRRL Run13_0Part6LLRRR (by decide +kernel)
private theorem Run13_0Part6LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6LLRL Run13_0Part6LLRR (by decide +kernel)
private theorem Run13_0Part6LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part6LLL Run13_0Part6LLR (by decide +kernel)
private theorem Run13_0Part6LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LRLLL Run13_0Part6LRLLR (by decide +kernel)
private theorem Run13_0Part6LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LRLRL Run13_0Part6LRLRR (by decide +kernel)
private theorem Run13_0Part6LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6LRLL Run13_0Part6LRLR (by decide +kernel)
private theorem Run13_0Part6LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LRRLL Run13_0Part6LRRLR (by decide +kernel)
private theorem Run13_0Part6LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6LRRRL Run13_0Part6LRRRR (by decide +kernel)
private theorem Run13_0Part6LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6LRRL Run13_0Part6LRRR (by decide +kernel)
private theorem Run13_0Part6LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part6LRL Run13_0Part6LRR (by decide +kernel)
private theorem Run13_0Part6L : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))) Run13_0Part6LL Run13_0Part6LR (by decide +kernel)
private theorem Run13_0Part6RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RLLLL Run13_0Part6RLLLR (by decide +kernel)
private theorem Run13_0Part6RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RLLRL Run13_0Part6RLLRR (by decide +kernel)
private theorem Run13_0Part6RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6RLLL Run13_0Part6RLLR (by decide +kernel)
private theorem Run13_0Part6RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RLRLL Run13_0Part6RLRLR (by decide +kernel)
private theorem Run13_0Part6RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RLRRL Run13_0Part6RLRRR (by decide +kernel)
private theorem Run13_0Part6RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6RLRL Run13_0Part6RLRR (by decide +kernel)
private theorem Run13_0Part6RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part6RLL Run13_0Part6RLR (by decide +kernel)
private theorem Run13_0Part6RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RRLLL Run13_0Part6RRLLR (by decide +kernel)
private theorem Run13_0Part6RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RRLRL Run13_0Part6RRLRR (by decide +kernel)
private theorem Run13_0Part6RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6RRLL Run13_0Part6RRLR (by decide +kernel)
private theorem Run13_0Part6RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RRRLL Run13_0Part6RRRLR (by decide +kernel)
private theorem Run13_0Part6RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part6RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))))) Run13_0Part6RRRRL Run13_0Part6RRRRR (by decide +kernel)
private theorem Run13_0Part6RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))))) Run13_0Part6RRRL Run13_0Part6RRRR (by decide +kernel)
private theorem Run13_0Part6RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0)))))) Run13_0Part6RRL Run13_0Part6RRR (by decide +kernel)
private theorem Run13_0Part6R : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_0))))) Run13_0Part6RL Run13_0Part6RR (by decide +kernel)
theorem Run13_0Part6 : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_0)))) Run13_0Part6L Run13_0Part6R (by decide +kernel)
#print axioms Run13_0Part6
end
end RectangleAudit.Thirteen
