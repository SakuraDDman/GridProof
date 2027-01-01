import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part15LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LLLLL Run13_0Part15LLLLR (by decide +kernel)
private theorem Run13_0Part15LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LLLRL Run13_0Part15LLLRR (by decide +kernel)
private theorem Run13_0Part15LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15LLLL Run13_0Part15LLLR (by decide +kernel)
private theorem Run13_0Part15LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LLRLL Run13_0Part15LLRLR (by decide +kernel)
private theorem Run13_0Part15LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LLRRL Run13_0Part15LLRRR (by decide +kernel)
private theorem Run13_0Part15LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15LLRL Run13_0Part15LLRR (by decide +kernel)
private theorem Run13_0Part15LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part15LLL Run13_0Part15LLR (by decide +kernel)
private theorem Run13_0Part15LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LRLLL Run13_0Part15LRLLR (by decide +kernel)
private theorem Run13_0Part15LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LRLRL Run13_0Part15LRLRR (by decide +kernel)
private theorem Run13_0Part15LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15LRLL Run13_0Part15LRLR (by decide +kernel)
private theorem Run13_0Part15LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LRRLL Run13_0Part15LRRLR (by decide +kernel)
private theorem Run13_0Part15LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15LRRRL Run13_0Part15LRRRR (by decide +kernel)
private theorem Run13_0Part15LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15LRRL Run13_0Part15LRRR (by decide +kernel)
private theorem Run13_0Part15LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part15LRL Run13_0Part15LRR (by decide +kernel)
private theorem Run13_0Part15L : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))) Run13_0Part15LL Run13_0Part15LR (by decide +kernel)
private theorem Run13_0Part15RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RLLLL Run13_0Part15RLLLR (by decide +kernel)
private theorem Run13_0Part15RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RLLRL Run13_0Part15RLLRR (by decide +kernel)
private theorem Run13_0Part15RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15RLLL Run13_0Part15RLLR (by decide +kernel)
private theorem Run13_0Part15RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RLRLL Run13_0Part15RLRLR (by decide +kernel)
private theorem Run13_0Part15RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RLRRL Run13_0Part15RLRRR (by decide +kernel)
private theorem Run13_0Part15RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15RLRL Run13_0Part15RLRR (by decide +kernel)
private theorem Run13_0Part15RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part15RLL Run13_0Part15RLR (by decide +kernel)
private theorem Run13_0Part15RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RRLLL Run13_0Part15RRLLR (by decide +kernel)
private theorem Run13_0Part15RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RRLRL Run13_0Part15RRLRR (by decide +kernel)
private theorem Run13_0Part15RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15RRLL Run13_0Part15RRLR (by decide +kernel)
private theorem Run13_0Part15RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RRRLL Run13_0Part15RRRLR (by decide +kernel)
private theorem Run13_0Part15RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part15RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part15RRRRL Run13_0Part15RRRRR (by decide +kernel)
private theorem Run13_0Part15RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part15RRRL Run13_0Part15RRRR (by decide +kernel)
private theorem Run13_0Part15RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part15RRL Run13_0Part15RRR (by decide +kernel)
private theorem Run13_0Part15R : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_0))))) Run13_0Part15RL Run13_0Part15RR (by decide +kernel)
theorem Run13_0Part15 : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_0)))) Run13_0Part15L Run13_0Part15R (by decide +kernel)
#print axioms Run13_0Part15
end
end RectangleAudit.Thirteen
