import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part4LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLLLLL Run13_4Part4LLLLLR (by decide +kernel)
private theorem Run13_4Part4LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLLLRL Run13_4Part4LLLLRR (by decide +kernel)
private theorem Run13_4Part4LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LLLLL Run13_4Part4LLLLR (by decide +kernel)
private theorem Run13_4Part4LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLLRLL Run13_4Part4LLLRLR (by decide +kernel)
private theorem Run13_4Part4LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLLRRL Run13_4Part4LLLRRR (by decide +kernel)
private theorem Run13_4Part4LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LLLRL Run13_4Part4LLLRR (by decide +kernel)
private theorem Run13_4Part4LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4LLLL Run13_4Part4LLLR (by decide +kernel)
private theorem Run13_4Part4LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLRLLL Run13_4Part4LLRLLR (by decide +kernel)
private theorem Run13_4Part4LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLRLRL Run13_4Part4LLRLRR (by decide +kernel)
private theorem Run13_4Part4LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LLRLL Run13_4Part4LLRLR (by decide +kernel)
private theorem Run13_4Part4LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLRRLL Run13_4Part4LLRRLR (by decide +kernel)
private theorem Run13_4Part4LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LLRRRL Run13_4Part4LLRRRR (by decide +kernel)
private theorem Run13_4Part4LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LLRRL Run13_4Part4LLRRR (by decide +kernel)
private theorem Run13_4Part4LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4LLRL Run13_4Part4LLRR (by decide +kernel)
private theorem Run13_4Part4LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))) Run13_4Part4LLL Run13_4Part4LLR (by decide +kernel)
private theorem Run13_4Part4LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRLLLL Run13_4Part4LRLLLR (by decide +kernel)
private theorem Run13_4Part4LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRLLRL Run13_4Part4LRLLRR (by decide +kernel)
private theorem Run13_4Part4LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LRLLL Run13_4Part4LRLLR (by decide +kernel)
private theorem Run13_4Part4LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRLRLL Run13_4Part4LRLRLR (by decide +kernel)
private theorem Run13_4Part4LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRLRRL Run13_4Part4LRLRRR (by decide +kernel)
private theorem Run13_4Part4LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LRLRL Run13_4Part4LRLRR (by decide +kernel)
private theorem Run13_4Part4LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4LRLL Run13_4Part4LRLR (by decide +kernel)
private theorem Run13_4Part4LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRRLLL Run13_4Part4LRRLLR (by decide +kernel)
private theorem Run13_4Part4LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRRLRL Run13_4Part4LRRLRR (by decide +kernel)
private theorem Run13_4Part4LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LRRLL Run13_4Part4LRRLR (by decide +kernel)
private theorem Run13_4Part4LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRRRLL Run13_4Part4LRRRLR (by decide +kernel)
private theorem Run13_4Part4LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4LRRRRL Run13_4Part4LRRRRR (by decide +kernel)
private theorem Run13_4Part4LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4LRRRL Run13_4Part4LRRRR (by decide +kernel)
private theorem Run13_4Part4LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4LRRL Run13_4Part4LRRR (by decide +kernel)
private theorem Run13_4Part4LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_4))))) Run13_4Part4LRL Run13_4Part4LRR (by decide +kernel)
private theorem Run13_4Part4L : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_4)))) Run13_4Part4LL Run13_4Part4LR (by decide +kernel)
private theorem Run13_4Part4RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLLLLL Run13_4Part4RLLLLR (by decide +kernel)
private theorem Run13_4Part4RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLLLRL Run13_4Part4RLLLRR (by decide +kernel)
private theorem Run13_4Part4RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RLLLL Run13_4Part4RLLLR (by decide +kernel)
private theorem Run13_4Part4RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLLRLL Run13_4Part4RLLRLR (by decide +kernel)
private theorem Run13_4Part4RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLLRRL Run13_4Part4RLLRRR (by decide +kernel)
private theorem Run13_4Part4RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RLLRL Run13_4Part4RLLRR (by decide +kernel)
private theorem Run13_4Part4RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4RLLL Run13_4Part4RLLR (by decide +kernel)
private theorem Run13_4Part4RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLRLLL Run13_4Part4RLRLLR (by decide +kernel)
private theorem Run13_4Part4RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLRLRL Run13_4Part4RLRLRR (by decide +kernel)
private theorem Run13_4Part4RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RLRLL Run13_4Part4RLRLR (by decide +kernel)
private theorem Run13_4Part4RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLRRLL Run13_4Part4RLRRLR (by decide +kernel)
private theorem Run13_4Part4RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RLRRRL Run13_4Part4RLRRRR (by decide +kernel)
private theorem Run13_4Part4RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RLRRL Run13_4Part4RLRRR (by decide +kernel)
private theorem Run13_4Part4RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4RLRL Run13_4Part4RLRR (by decide +kernel)
private theorem Run13_4Part4RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))) Run13_4Part4RLL Run13_4Part4RLR (by decide +kernel)
private theorem Run13_4Part4RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRLLLL Run13_4Part4RRLLLR (by decide +kernel)
private theorem Run13_4Part4RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRLLRL Run13_4Part4RRLLRR (by decide +kernel)
private theorem Run13_4Part4RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RRLLL Run13_4Part4RRLLR (by decide +kernel)
private theorem Run13_4Part4RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRLRLL Run13_4Part4RRLRLR (by decide +kernel)
private theorem Run13_4Part4RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRLRRL Run13_4Part4RRLRRR (by decide +kernel)
private theorem Run13_4Part4RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RRLRL Run13_4Part4RRLRR (by decide +kernel)
private theorem Run13_4Part4RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4RRLL Run13_4Part4RRLR (by decide +kernel)
private theorem Run13_4Part4RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRRLLL Run13_4Part4RRRLLR (by decide +kernel)
private theorem Run13_4Part4RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRRLRL Run13_4Part4RRRLRR (by decide +kernel)
private theorem Run13_4Part4RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RRRLL Run13_4Part4RRRLR (by decide +kernel)
private theorem Run13_4Part4RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRRRLL Run13_4Part4RRRRLR (by decide +kernel)
private theorem Run13_4Part4RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part4RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))))) Run13_4Part4RRRRRL Run13_4Part4RRRRRR (by decide +kernel)
private theorem Run13_4Part4RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))))) Run13_4Part4RRRRL Run13_4Part4RRRRR (by decide +kernel)
private theorem Run13_4Part4RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4)))))) Run13_4Part4RRRL Run13_4Part4RRRR (by decide +kernel)
private theorem Run13_4Part4RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_4))))) Run13_4Part4RRL Run13_4Part4RRR (by decide +kernel)
private theorem Run13_4Part4R : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_4)))) Run13_4Part4RL Run13_4Part4RR (by decide +kernel)
theorem Run13_4Part4 : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_4))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC stage13_4))) Run13_4Part4L Run13_4Part4R (by decide +kernel)
#print axioms Run13_4Part4
end
end RectangleAudit.Thirteen
