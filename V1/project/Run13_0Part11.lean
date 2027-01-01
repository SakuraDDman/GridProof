import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part11LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LLLLL Run13_0Part11LLLLR (by decide +kernel)
private theorem Run13_0Part11LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LLLRL Run13_0Part11LLLRR (by decide +kernel)
private theorem Run13_0Part11LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11LLLL Run13_0Part11LLLR (by decide +kernel)
private theorem Run13_0Part11LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LLRLL Run13_0Part11LLRLR (by decide +kernel)
private theorem Run13_0Part11LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LLRRL Run13_0Part11LLRRR (by decide +kernel)
private theorem Run13_0Part11LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11LLRL Run13_0Part11LLRR (by decide +kernel)
private theorem Run13_0Part11LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part11LLL Run13_0Part11LLR (by decide +kernel)
private theorem Run13_0Part11LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LRLLL Run13_0Part11LRLLR (by decide +kernel)
private theorem Run13_0Part11LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LRLRL Run13_0Part11LRLRR (by decide +kernel)
private theorem Run13_0Part11LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11LRLL Run13_0Part11LRLR (by decide +kernel)
private theorem Run13_0Part11LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LRRLL Run13_0Part11LRRLR (by decide +kernel)
private theorem Run13_0Part11LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11LRRRL Run13_0Part11LRRRR (by decide +kernel)
private theorem Run13_0Part11LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11LRRL Run13_0Part11LRRR (by decide +kernel)
private theorem Run13_0Part11LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part11LRL Run13_0Part11LRR (by decide +kernel)
private theorem Run13_0Part11L : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))) Run13_0Part11LL Run13_0Part11LR (by decide +kernel)
private theorem Run13_0Part11RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RLLLL Run13_0Part11RLLLR (by decide +kernel)
private theorem Run13_0Part11RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RLLRL Run13_0Part11RLLRR (by decide +kernel)
private theorem Run13_0Part11RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11RLLL Run13_0Part11RLLR (by decide +kernel)
private theorem Run13_0Part11RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RLRLL Run13_0Part11RLRLR (by decide +kernel)
private theorem Run13_0Part11RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RLRRL Run13_0Part11RLRRR (by decide +kernel)
private theorem Run13_0Part11RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11RLRL Run13_0Part11RLRR (by decide +kernel)
private theorem Run13_0Part11RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part11RLL Run13_0Part11RLR (by decide +kernel)
private theorem Run13_0Part11RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RRLLL Run13_0Part11RRLLR (by decide +kernel)
private theorem Run13_0Part11RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RRLRL Run13_0Part11RRLRR (by decide +kernel)
private theorem Run13_0Part11RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11RRLL Run13_0Part11RRLR (by decide +kernel)
private theorem Run13_0Part11RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RRRLL Run13_0Part11RRRLR (by decide +kernel)
private theorem Run13_0Part11RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part11RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))))) Run13_0Part11RRRRL Run13_0Part11RRRRR (by decide +kernel)
private theorem Run13_0Part11RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))))) Run13_0Part11RRRL Run13_0Part11RRRR (by decide +kernel)
private theorem Run13_0Part11RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0)))))) Run13_0Part11RRL Run13_0Part11RRR (by decide +kernel)
private theorem Run13_0Part11R : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_0))))) Run13_0Part11RL Run13_0Part11RR (by decide +kernel)
theorem Run13_0Part11 : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_0)))) Run13_0Part11L Run13_0Part11R (by decide +kernel)
#print axioms Run13_0Part11
end
end RectangleAudit.Thirteen
