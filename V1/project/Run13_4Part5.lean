import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part5LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLLLLL Run13_4Part5LLLLLR (by decide +kernel)
private theorem Run13_4Part5LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLLLRL Run13_4Part5LLLLRR (by decide +kernel)
private theorem Run13_4Part5LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LLLLL Run13_4Part5LLLLR (by decide +kernel)
private theorem Run13_4Part5LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLLRLL Run13_4Part5LLLRLR (by decide +kernel)
private theorem Run13_4Part5LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLLRRL Run13_4Part5LLLRRR (by decide +kernel)
private theorem Run13_4Part5LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LLLRL Run13_4Part5LLLRR (by decide +kernel)
private theorem Run13_4Part5LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5LLLL Run13_4Part5LLLR (by decide +kernel)
private theorem Run13_4Part5LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLRLLL Run13_4Part5LLRLLR (by decide +kernel)
private theorem Run13_4Part5LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLRLRL Run13_4Part5LLRLRR (by decide +kernel)
private theorem Run13_4Part5LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LLRLL Run13_4Part5LLRLR (by decide +kernel)
private theorem Run13_4Part5LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLRRLL Run13_4Part5LLRRLR (by decide +kernel)
private theorem Run13_4Part5LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LLRRRL Run13_4Part5LLRRRR (by decide +kernel)
private theorem Run13_4Part5LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LLRRL Run13_4Part5LLRRR (by decide +kernel)
private theorem Run13_4Part5LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5LLRL Run13_4Part5LLRR (by decide +kernel)
private theorem Run13_4Part5LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))) Run13_4Part5LLL Run13_4Part5LLR (by decide +kernel)
private theorem Run13_4Part5LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRLLLL Run13_4Part5LRLLLR (by decide +kernel)
private theorem Run13_4Part5LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRLLRL Run13_4Part5LRLLRR (by decide +kernel)
private theorem Run13_4Part5LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LRLLL Run13_4Part5LRLLR (by decide +kernel)
private theorem Run13_4Part5LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRLRLL Run13_4Part5LRLRLR (by decide +kernel)
private theorem Run13_4Part5LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRLRRL Run13_4Part5LRLRRR (by decide +kernel)
private theorem Run13_4Part5LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LRLRL Run13_4Part5LRLRR (by decide +kernel)
private theorem Run13_4Part5LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5LRLL Run13_4Part5LRLR (by decide +kernel)
private theorem Run13_4Part5LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRRLLL Run13_4Part5LRRLLR (by decide +kernel)
private theorem Run13_4Part5LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRRLRL Run13_4Part5LRRLRR (by decide +kernel)
private theorem Run13_4Part5LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LRRLL Run13_4Part5LRRLR (by decide +kernel)
private theorem Run13_4Part5LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRRRLL Run13_4Part5LRRRLR (by decide +kernel)
private theorem Run13_4Part5LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5LRRRRL Run13_4Part5LRRRRR (by decide +kernel)
private theorem Run13_4Part5LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5LRRRL Run13_4Part5LRRRR (by decide +kernel)
private theorem Run13_4Part5LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5LRRL Run13_4Part5LRRR (by decide +kernel)
private theorem Run13_4Part5LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_4))))) Run13_4Part5LRL Run13_4Part5LRR (by decide +kernel)
private theorem Run13_4Part5L : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_4)))) Run13_4Part5LL Run13_4Part5LR (by decide +kernel)
private theorem Run13_4Part5RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLLLLL Run13_4Part5RLLLLR (by decide +kernel)
private theorem Run13_4Part5RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLLLRL Run13_4Part5RLLLRR (by decide +kernel)
private theorem Run13_4Part5RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RLLLL Run13_4Part5RLLLR (by decide +kernel)
private theorem Run13_4Part5RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLLRLL Run13_4Part5RLLRLR (by decide +kernel)
private theorem Run13_4Part5RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLLRRL Run13_4Part5RLLRRR (by decide +kernel)
private theorem Run13_4Part5RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RLLRL Run13_4Part5RLLRR (by decide +kernel)
private theorem Run13_4Part5RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5RLLL Run13_4Part5RLLR (by decide +kernel)
private theorem Run13_4Part5RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLRLLL Run13_4Part5RLRLLR (by decide +kernel)
private theorem Run13_4Part5RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLRLRL Run13_4Part5RLRLRR (by decide +kernel)
private theorem Run13_4Part5RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RLRLL Run13_4Part5RLRLR (by decide +kernel)
private theorem Run13_4Part5RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLRRLL Run13_4Part5RLRRLR (by decide +kernel)
private theorem Run13_4Part5RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RLRRRL Run13_4Part5RLRRRR (by decide +kernel)
private theorem Run13_4Part5RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RLRRL Run13_4Part5RLRRR (by decide +kernel)
private theorem Run13_4Part5RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5RLRL Run13_4Part5RLRR (by decide +kernel)
private theorem Run13_4Part5RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))) Run13_4Part5RLL Run13_4Part5RLR (by decide +kernel)
private theorem Run13_4Part5RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRLLLL Run13_4Part5RRLLLR (by decide +kernel)
private theorem Run13_4Part5RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRLLRL Run13_4Part5RRLLRR (by decide +kernel)
private theorem Run13_4Part5RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RRLLL Run13_4Part5RRLLR (by decide +kernel)
private theorem Run13_4Part5RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRLRLL Run13_4Part5RRLRLR (by decide +kernel)
private theorem Run13_4Part5RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRLRRL Run13_4Part5RRLRRR (by decide +kernel)
private theorem Run13_4Part5RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RRLRL Run13_4Part5RRLRR (by decide +kernel)
private theorem Run13_4Part5RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5RRLL Run13_4Part5RRLR (by decide +kernel)
private theorem Run13_4Part5RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRRLLL Run13_4Part5RRRLLR (by decide +kernel)
private theorem Run13_4Part5RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRRLRL Run13_4Part5RRRLRR (by decide +kernel)
private theorem Run13_4Part5RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RRRLL Run13_4Part5RRRLR (by decide +kernel)
private theorem Run13_4Part5RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRRRLL Run13_4Part5RRRRLR (by decide +kernel)
private theorem Run13_4Part5RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part5RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part5RRRRRL Run13_4Part5RRRRRR (by decide +kernel)
private theorem Run13_4Part5RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))))) Run13_4Part5RRRRL Run13_4Part5RRRRR (by decide +kernel)
private theorem Run13_4Part5RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4)))))) Run13_4Part5RRRL Run13_4Part5RRRR (by decide +kernel)
private theorem Run13_4Part5RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_4))))) Run13_4Part5RRL Run13_4Part5RRR (by decide +kernel)
private theorem Run13_4Part5R : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_4)))) Run13_4Part5RL Run13_4Part5RR (by decide +kernel)
theorem Run13_4Part5 : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_4))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC stage13_4))) Run13_4Part5L Run13_4Part5R (by decide +kernel)
#print axioms Run13_4Part5
end
end RectangleAudit.Thirteen
