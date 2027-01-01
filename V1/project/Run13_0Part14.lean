import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_0Part14LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LLLLL Run13_0Part14LLLLR (by decide +kernel)
private theorem Run13_0Part14LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LLLRL Run13_0Part14LLLRR (by decide +kernel)
private theorem Run13_0Part14LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14LLLL Run13_0Part14LLLR (by decide +kernel)
private theorem Run13_0Part14LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LLRLL Run13_0Part14LLRLR (by decide +kernel)
private theorem Run13_0Part14LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LLRRL Run13_0Part14LLRRR (by decide +kernel)
private theorem Run13_0Part14LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14LLRL Run13_0Part14LLRR (by decide +kernel)
private theorem Run13_0Part14LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part14LLL Run13_0Part14LLR (by decide +kernel)
private theorem Run13_0Part14LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LRLLL Run13_0Part14LRLLR (by decide +kernel)
private theorem Run13_0Part14LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LRLRL Run13_0Part14LRLRR (by decide +kernel)
private theorem Run13_0Part14LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14LRLL Run13_0Part14LRLR (by decide +kernel)
private theorem Run13_0Part14LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LRRLL Run13_0Part14LRRLR (by decide +kernel)
private theorem Run13_0Part14LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14LRRRL Run13_0Part14LRRRR (by decide +kernel)
private theorem Run13_0Part14LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14LRRL Run13_0Part14LRRR (by decide +kernel)
private theorem Run13_0Part14LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part14LRL Run13_0Part14LRR (by decide +kernel)
private theorem Run13_0Part14L : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))) Run13_0Part14LL Run13_0Part14LR (by decide +kernel)
private theorem Run13_0Part14RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RLLLL Run13_0Part14RLLLR (by decide +kernel)
private theorem Run13_0Part14RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RLLRL Run13_0Part14RLLRR (by decide +kernel)
private theorem Run13_0Part14RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14RLLL Run13_0Part14RLLR (by decide +kernel)
private theorem Run13_0Part14RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RLRLL Run13_0Part14RLRLR (by decide +kernel)
private theorem Run13_0Part14RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RLRRL Run13_0Part14RLRRR (by decide +kernel)
private theorem Run13_0Part14RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14RLRL Run13_0Part14RLRR (by decide +kernel)
private theorem Run13_0Part14RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part14RLL Run13_0Part14RLR (by decide +kernel)
private theorem Run13_0Part14RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RRLLL Run13_0Part14RRLLR (by decide +kernel)
private theorem Run13_0Part14RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RRLRL Run13_0Part14RRLRR (by decide +kernel)
private theorem Run13_0Part14RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14RRLL Run13_0Part14RRLR (by decide +kernel)
private theorem Run13_0Part14RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RRRLL Run13_0Part14RRRLR (by decide +kernel)
private theorem Run13_0Part14RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))))) stage13_1 = true := by decide +kernel
private theorem Run13_0Part14RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))))) Run13_0Part14RRRRL Run13_0Part14RRRRR (by decide +kernel)
private theorem Run13_0Part14RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) stage13_1 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))))) Run13_0Part14RRRL Run13_0Part14RRRR (by decide +kernel)
private theorem Run13_0Part14RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) stage13_1 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0)))))) Run13_0Part14RRL Run13_0Part14RRR (by decide +kernel)
private theorem Run13_0Part14R : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))) stage13_1 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_0))))) Run13_0Part14RL Run13_0Part14RR (by decide +kernel)
theorem Run13_0Part14 : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_0)))) stage13_1 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_0)))) Run13_0Part14L Run13_0Part14R (by decide +kernel)
#print axioms Run13_0Part14
end
end RectangleAudit.Thirteen
