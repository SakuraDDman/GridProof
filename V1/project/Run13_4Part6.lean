import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part6LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLLLLL Run13_4Part6LLLLLR (by decide +kernel)
private theorem Run13_4Part6LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLLLRL Run13_4Part6LLLLRR (by decide +kernel)
private theorem Run13_4Part6LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LLLLL Run13_4Part6LLLLR (by decide +kernel)
private theorem Run13_4Part6LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLLRLL Run13_4Part6LLLRLR (by decide +kernel)
private theorem Run13_4Part6LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLLRRL Run13_4Part6LLLRRR (by decide +kernel)
private theorem Run13_4Part6LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LLLRL Run13_4Part6LLLRR (by decide +kernel)
private theorem Run13_4Part6LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6LLLL Run13_4Part6LLLR (by decide +kernel)
private theorem Run13_4Part6LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLRLLL Run13_4Part6LLRLLR (by decide +kernel)
private theorem Run13_4Part6LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLRLRL Run13_4Part6LLRLRR (by decide +kernel)
private theorem Run13_4Part6LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LLRLL Run13_4Part6LLRLR (by decide +kernel)
private theorem Run13_4Part6LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLRRLL Run13_4Part6LLRRLR (by decide +kernel)
private theorem Run13_4Part6LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LLRRRL Run13_4Part6LLRRRR (by decide +kernel)
private theorem Run13_4Part6LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LLRRL Run13_4Part6LLRRR (by decide +kernel)
private theorem Run13_4Part6LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6LLRL Run13_4Part6LLRR (by decide +kernel)
private theorem Run13_4Part6LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))) Run13_4Part6LLL Run13_4Part6LLR (by decide +kernel)
private theorem Run13_4Part6LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRLLLL Run13_4Part6LRLLLR (by decide +kernel)
private theorem Run13_4Part6LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRLLRL Run13_4Part6LRLLRR (by decide +kernel)
private theorem Run13_4Part6LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LRLLL Run13_4Part6LRLLR (by decide +kernel)
private theorem Run13_4Part6LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRLRLL Run13_4Part6LRLRLR (by decide +kernel)
private theorem Run13_4Part6LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRLRRL Run13_4Part6LRLRRR (by decide +kernel)
private theorem Run13_4Part6LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LRLRL Run13_4Part6LRLRR (by decide +kernel)
private theorem Run13_4Part6LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6LRLL Run13_4Part6LRLR (by decide +kernel)
private theorem Run13_4Part6LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRRLLL Run13_4Part6LRRLLR (by decide +kernel)
private theorem Run13_4Part6LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRRLRL Run13_4Part6LRRLRR (by decide +kernel)
private theorem Run13_4Part6LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LRRLL Run13_4Part6LRRLR (by decide +kernel)
private theorem Run13_4Part6LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRRRLL Run13_4Part6LRRRLR (by decide +kernel)
private theorem Run13_4Part6LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6LRRRRL Run13_4Part6LRRRRR (by decide +kernel)
private theorem Run13_4Part6LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6LRRRL Run13_4Part6LRRRR (by decide +kernel)
private theorem Run13_4Part6LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6LRRL Run13_4Part6LRRR (by decide +kernel)
private theorem Run13_4Part6LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_4))))) Run13_4Part6LRL Run13_4Part6LRR (by decide +kernel)
private theorem Run13_4Part6L : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_4)))) Run13_4Part6LL Run13_4Part6LR (by decide +kernel)
private theorem Run13_4Part6RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLLLLL Run13_4Part6RLLLLR (by decide +kernel)
private theorem Run13_4Part6RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLLLRL Run13_4Part6RLLLRR (by decide +kernel)
private theorem Run13_4Part6RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RLLLL Run13_4Part6RLLLR (by decide +kernel)
private theorem Run13_4Part6RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLLRLL Run13_4Part6RLLRLR (by decide +kernel)
private theorem Run13_4Part6RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLLRRL Run13_4Part6RLLRRR (by decide +kernel)
private theorem Run13_4Part6RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RLLRL Run13_4Part6RLLRR (by decide +kernel)
private theorem Run13_4Part6RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6RLLL Run13_4Part6RLLR (by decide +kernel)
private theorem Run13_4Part6RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLRLLL Run13_4Part6RLRLLR (by decide +kernel)
private theorem Run13_4Part6RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLRLRL Run13_4Part6RLRLRR (by decide +kernel)
private theorem Run13_4Part6RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RLRLL Run13_4Part6RLRLR (by decide +kernel)
private theorem Run13_4Part6RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLRRLL Run13_4Part6RLRRLR (by decide +kernel)
private theorem Run13_4Part6RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RLRRRL Run13_4Part6RLRRRR (by decide +kernel)
private theorem Run13_4Part6RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RLRRL Run13_4Part6RLRRR (by decide +kernel)
private theorem Run13_4Part6RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6RLRL Run13_4Part6RLRR (by decide +kernel)
private theorem Run13_4Part6RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))) Run13_4Part6RLL Run13_4Part6RLR (by decide +kernel)
private theorem Run13_4Part6RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRLLLL Run13_4Part6RRLLLR (by decide +kernel)
private theorem Run13_4Part6RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRLLRL Run13_4Part6RRLLRR (by decide +kernel)
private theorem Run13_4Part6RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RRLLL Run13_4Part6RRLLR (by decide +kernel)
private theorem Run13_4Part6RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRLRLL Run13_4Part6RRLRLR (by decide +kernel)
private theorem Run13_4Part6RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRLRRL Run13_4Part6RRLRRR (by decide +kernel)
private theorem Run13_4Part6RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RRLRL Run13_4Part6RRLRR (by decide +kernel)
private theorem Run13_4Part6RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6RRLL Run13_4Part6RRLR (by decide +kernel)
private theorem Run13_4Part6RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRRLLL Run13_4Part6RRRLLR (by decide +kernel)
private theorem Run13_4Part6RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRRLRL Run13_4Part6RRRLRR (by decide +kernel)
private theorem Run13_4Part6RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RRRLL Run13_4Part6RRRLR (by decide +kernel)
private theorem Run13_4Part6RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRRRLL Run13_4Part6RRRRLR (by decide +kernel)
private theorem Run13_4Part6RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part6RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part6RRRRRL Run13_4Part6RRRRRR (by decide +kernel)
private theorem Run13_4Part6RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))))) Run13_4Part6RRRRL Run13_4Part6RRRRR (by decide +kernel)
private theorem Run13_4Part6RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4)))))) Run13_4Part6RRRL Run13_4Part6RRRR (by decide +kernel)
private theorem Run13_4Part6RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_4))))) Run13_4Part6RRL Run13_4Part6RRR (by decide +kernel)
private theorem Run13_4Part6R : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_4)))) Run13_4Part6RL Run13_4Part6RR (by decide +kernel)
theorem Run13_4Part6 : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_4))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC stage13_4))) Run13_4Part6L Run13_4Part6R (by decide +kernel)
#print axioms Run13_4Part6
end
end RectangleAudit.Thirteen
