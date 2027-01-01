import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part2LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLLLLL Run13_4Part2LLLLLR (by decide +kernel)
private theorem Run13_4Part2LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLLLRL Run13_4Part2LLLLRR (by decide +kernel)
private theorem Run13_4Part2LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LLLLL Run13_4Part2LLLLR (by decide +kernel)
private theorem Run13_4Part2LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLLRLL Run13_4Part2LLLRLR (by decide +kernel)
private theorem Run13_4Part2LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLLRRL Run13_4Part2LLLRRR (by decide +kernel)
private theorem Run13_4Part2LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LLLRL Run13_4Part2LLLRR (by decide +kernel)
private theorem Run13_4Part2LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2LLLL Run13_4Part2LLLR (by decide +kernel)
private theorem Run13_4Part2LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLRLLL Run13_4Part2LLRLLR (by decide +kernel)
private theorem Run13_4Part2LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLRLRL Run13_4Part2LLRLRR (by decide +kernel)
private theorem Run13_4Part2LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LLRLL Run13_4Part2LLRLR (by decide +kernel)
private theorem Run13_4Part2LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLRRLL Run13_4Part2LLRRLR (by decide +kernel)
private theorem Run13_4Part2LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LLRRRL Run13_4Part2LLRRRR (by decide +kernel)
private theorem Run13_4Part2LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LLRRL Run13_4Part2LLRRR (by decide +kernel)
private theorem Run13_4Part2LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2LLRL Run13_4Part2LLRR (by decide +kernel)
private theorem Run13_4Part2LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))) Run13_4Part2LLL Run13_4Part2LLR (by decide +kernel)
private theorem Run13_4Part2LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRLLLL Run13_4Part2LRLLLR (by decide +kernel)
private theorem Run13_4Part2LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRLLRL Run13_4Part2LRLLRR (by decide +kernel)
private theorem Run13_4Part2LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LRLLL Run13_4Part2LRLLR (by decide +kernel)
private theorem Run13_4Part2LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRLRLL Run13_4Part2LRLRLR (by decide +kernel)
private theorem Run13_4Part2LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRLRRL Run13_4Part2LRLRRR (by decide +kernel)
private theorem Run13_4Part2LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LRLRL Run13_4Part2LRLRR (by decide +kernel)
private theorem Run13_4Part2LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2LRLL Run13_4Part2LRLR (by decide +kernel)
private theorem Run13_4Part2LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRRLLL Run13_4Part2LRRLLR (by decide +kernel)
private theorem Run13_4Part2LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRRLRL Run13_4Part2LRRLRR (by decide +kernel)
private theorem Run13_4Part2LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LRRLL Run13_4Part2LRRLR (by decide +kernel)
private theorem Run13_4Part2LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRRRLL Run13_4Part2LRRRLR (by decide +kernel)
private theorem Run13_4Part2LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2LRRRRL Run13_4Part2LRRRRR (by decide +kernel)
private theorem Run13_4Part2LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2LRRRL Run13_4Part2LRRRR (by decide +kernel)
private theorem Run13_4Part2LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2LRRL Run13_4Part2LRRR (by decide +kernel)
private theorem Run13_4Part2LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_4))))) Run13_4Part2LRL Run13_4Part2LRR (by decide +kernel)
private theorem Run13_4Part2L : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_4)))) Run13_4Part2LL Run13_4Part2LR (by decide +kernel)
private theorem Run13_4Part2RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLLLLL Run13_4Part2RLLLLR (by decide +kernel)
private theorem Run13_4Part2RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLLLRL Run13_4Part2RLLLRR (by decide +kernel)
private theorem Run13_4Part2RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RLLLL Run13_4Part2RLLLR (by decide +kernel)
private theorem Run13_4Part2RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLLRLL Run13_4Part2RLLRLR (by decide +kernel)
private theorem Run13_4Part2RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLLRRL Run13_4Part2RLLRRR (by decide +kernel)
private theorem Run13_4Part2RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RLLRL Run13_4Part2RLLRR (by decide +kernel)
private theorem Run13_4Part2RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2RLLL Run13_4Part2RLLR (by decide +kernel)
private theorem Run13_4Part2RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLRLLL Run13_4Part2RLRLLR (by decide +kernel)
private theorem Run13_4Part2RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLRLRL Run13_4Part2RLRLRR (by decide +kernel)
private theorem Run13_4Part2RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RLRLL Run13_4Part2RLRLR (by decide +kernel)
private theorem Run13_4Part2RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLRRLL Run13_4Part2RLRRLR (by decide +kernel)
private theorem Run13_4Part2RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RLRRRL Run13_4Part2RLRRRR (by decide +kernel)
private theorem Run13_4Part2RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RLRRL Run13_4Part2RLRRR (by decide +kernel)
private theorem Run13_4Part2RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2RLRL Run13_4Part2RLRR (by decide +kernel)
private theorem Run13_4Part2RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))) Run13_4Part2RLL Run13_4Part2RLR (by decide +kernel)
private theorem Run13_4Part2RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRLLLL Run13_4Part2RRLLLR (by decide +kernel)
private theorem Run13_4Part2RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRLLRL Run13_4Part2RRLLRR (by decide +kernel)
private theorem Run13_4Part2RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RRLLL Run13_4Part2RRLLR (by decide +kernel)
private theorem Run13_4Part2RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRLRLL Run13_4Part2RRLRLR (by decide +kernel)
private theorem Run13_4Part2RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRLRRL Run13_4Part2RRLRRR (by decide +kernel)
private theorem Run13_4Part2RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RRLRL Run13_4Part2RRLRR (by decide +kernel)
private theorem Run13_4Part2RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2RRLL Run13_4Part2RRLR (by decide +kernel)
private theorem Run13_4Part2RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRRLLL Run13_4Part2RRRLLR (by decide +kernel)
private theorem Run13_4Part2RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRRLRL Run13_4Part2RRRLRR (by decide +kernel)
private theorem Run13_4Part2RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RRRLL Run13_4Part2RRRLR (by decide +kernel)
private theorem Run13_4Part2RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRRRLL Run13_4Part2RRRRLR (by decide +kernel)
private theorem Run13_4Part2RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part2RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part2RRRRRL Run13_4Part2RRRRRR (by decide +kernel)
private theorem Run13_4Part2RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))))) Run13_4Part2RRRRL Run13_4Part2RRRRR (by decide +kernel)
private theorem Run13_4Part2RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4)))))) Run13_4Part2RRRL Run13_4Part2RRRR (by decide +kernel)
private theorem Run13_4Part2RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_4))))) Run13_4Part2RRL Run13_4Part2RRR (by decide +kernel)
private theorem Run13_4Part2R : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_4)))) Run13_4Part2RL Run13_4Part2RR (by decide +kernel)
theorem Run13_4Part2 : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_4))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC stage13_4))) Run13_4Part2L Run13_4Part2R (by decide +kernel)
#print axioms Run13_4Part2
end
end RectangleAudit.Thirteen
