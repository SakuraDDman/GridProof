import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part0LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLLLLL Run13_4Part0LLLLLR (by decide +kernel)
private theorem Run13_4Part0LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLLLRL Run13_4Part0LLLLRR (by decide +kernel)
private theorem Run13_4Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LLLLL Run13_4Part0LLLLR (by decide +kernel)
private theorem Run13_4Part0LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLLRLL Run13_4Part0LLLRLR (by decide +kernel)
private theorem Run13_4Part0LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLLRRL Run13_4Part0LLLRRR (by decide +kernel)
private theorem Run13_4Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LLLRL Run13_4Part0LLLRR (by decide +kernel)
private theorem Run13_4Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0LLLL Run13_4Part0LLLR (by decide +kernel)
private theorem Run13_4Part0LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLRLLL Run13_4Part0LLRLLR (by decide +kernel)
private theorem Run13_4Part0LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLRLRL Run13_4Part0LLRLRR (by decide +kernel)
private theorem Run13_4Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LLRLL Run13_4Part0LLRLR (by decide +kernel)
private theorem Run13_4Part0LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLRRLL Run13_4Part0LLRRLR (by decide +kernel)
private theorem Run13_4Part0LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LLRRRL Run13_4Part0LLRRRR (by decide +kernel)
private theorem Run13_4Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LLRRL Run13_4Part0LLRRR (by decide +kernel)
private theorem Run13_4Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0LLRL Run13_4Part0LLRR (by decide +kernel)
private theorem Run13_4Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))) Run13_4Part0LLL Run13_4Part0LLR (by decide +kernel)
private theorem Run13_4Part0LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRLLLL Run13_4Part0LRLLLR (by decide +kernel)
private theorem Run13_4Part0LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRLLRL Run13_4Part0LRLLRR (by decide +kernel)
private theorem Run13_4Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LRLLL Run13_4Part0LRLLR (by decide +kernel)
private theorem Run13_4Part0LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRLRLL Run13_4Part0LRLRLR (by decide +kernel)
private theorem Run13_4Part0LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRLRRL Run13_4Part0LRLRRR (by decide +kernel)
private theorem Run13_4Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LRLRL Run13_4Part0LRLRR (by decide +kernel)
private theorem Run13_4Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0LRLL Run13_4Part0LRLR (by decide +kernel)
private theorem Run13_4Part0LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRRLLL Run13_4Part0LRRLLR (by decide +kernel)
private theorem Run13_4Part0LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRRLRL Run13_4Part0LRRLRR (by decide +kernel)
private theorem Run13_4Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LRRLL Run13_4Part0LRRLR (by decide +kernel)
private theorem Run13_4Part0LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRRRLL Run13_4Part0LRRRLR (by decide +kernel)
private theorem Run13_4Part0LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0LRRRRL Run13_4Part0LRRRRR (by decide +kernel)
private theorem Run13_4Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0LRRRL Run13_4Part0LRRRR (by decide +kernel)
private theorem Run13_4Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0LRRL Run13_4Part0LRRR (by decide +kernel)
private theorem Run13_4Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_4))))) Run13_4Part0LRL Run13_4Part0LRR (by decide +kernel)
private theorem Run13_4Part0L : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_4)))) Run13_4Part0LL Run13_4Part0LR (by decide +kernel)
private theorem Run13_4Part0RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLLLLL Run13_4Part0RLLLLR (by decide +kernel)
private theorem Run13_4Part0RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLLLRL Run13_4Part0RLLLRR (by decide +kernel)
private theorem Run13_4Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RLLLL Run13_4Part0RLLLR (by decide +kernel)
private theorem Run13_4Part0RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLLRLL Run13_4Part0RLLRLR (by decide +kernel)
private theorem Run13_4Part0RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLLRRL Run13_4Part0RLLRRR (by decide +kernel)
private theorem Run13_4Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RLLRL Run13_4Part0RLLRR (by decide +kernel)
private theorem Run13_4Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0RLLL Run13_4Part0RLLR (by decide +kernel)
private theorem Run13_4Part0RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLRLLL Run13_4Part0RLRLLR (by decide +kernel)
private theorem Run13_4Part0RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLRLRL Run13_4Part0RLRLRR (by decide +kernel)
private theorem Run13_4Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RLRLL Run13_4Part0RLRLR (by decide +kernel)
private theorem Run13_4Part0RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLRRLL Run13_4Part0RLRRLR (by decide +kernel)
private theorem Run13_4Part0RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RLRRRL Run13_4Part0RLRRRR (by decide +kernel)
private theorem Run13_4Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RLRRL Run13_4Part0RLRRR (by decide +kernel)
private theorem Run13_4Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0RLRL Run13_4Part0RLRR (by decide +kernel)
private theorem Run13_4Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))) Run13_4Part0RLL Run13_4Part0RLR (by decide +kernel)
private theorem Run13_4Part0RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRLLLL Run13_4Part0RRLLLR (by decide +kernel)
private theorem Run13_4Part0RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRLLRL Run13_4Part0RRLLRR (by decide +kernel)
private theorem Run13_4Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RRLLL Run13_4Part0RRLLR (by decide +kernel)
private theorem Run13_4Part0RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRLRLL Run13_4Part0RRLRLR (by decide +kernel)
private theorem Run13_4Part0RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRLRRL Run13_4Part0RRLRRR (by decide +kernel)
private theorem Run13_4Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RRLRL Run13_4Part0RRLRR (by decide +kernel)
private theorem Run13_4Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0RRLL Run13_4Part0RRLR (by decide +kernel)
private theorem Run13_4Part0RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRRLLL Run13_4Part0RRRLLR (by decide +kernel)
private theorem Run13_4Part0RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRRLRL Run13_4Part0RRRLRR (by decide +kernel)
private theorem Run13_4Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RRRLL Run13_4Part0RRRLR (by decide +kernel)
private theorem Run13_4Part0RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRRRLL Run13_4Part0RRRRLR (by decide +kernel)
private theorem Run13_4Part0RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part0RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part0RRRRRL Run13_4Part0RRRRRR (by decide +kernel)
private theorem Run13_4Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))))) Run13_4Part0RRRRL Run13_4Part0RRRRR (by decide +kernel)
private theorem Run13_4Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4)))))) Run13_4Part0RRRL Run13_4Part0RRRR (by decide +kernel)
private theorem Run13_4Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_4))))) Run13_4Part0RRL Run13_4Part0RRR (by decide +kernel)
private theorem Run13_4Part0R : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_4)))) Run13_4Part0RL Run13_4Part0RR (by decide +kernel)
theorem Run13_4Part0 : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_4))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC stage13_4))) Run13_4Part0L Run13_4Part0R (by decide +kernel)
#print axioms Run13_4Part0
end
end RectangleAudit.Thirteen
