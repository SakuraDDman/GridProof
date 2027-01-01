import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_9LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_9)))) Run13_9LLLLL Run13_9LLLLR (by decide +kernel)
private theorem Run13_9LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_9)))) Run13_9LLLRL Run13_9LLLRR (by decide +kernel)
private theorem Run13_9LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_9))) stage13_10 = true := glue13 (lhsC (lhsC (lhsC stage13_9))) Run13_9LLLL Run13_9LLLR (by decide +kernel)
private theorem Run13_9LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_9)))) Run13_9LLRLL Run13_9LLRLR (by decide +kernel)
private theorem Run13_9LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_9)))) Run13_9LLRRL Run13_9LLRRR (by decide +kernel)
private theorem Run13_9LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_9))) stage13_10 = true := glue13 (rhsC (lhsC (lhsC stage13_9))) Run13_9LLRL Run13_9LLRR (by decide +kernel)
private theorem Run13_9LL : passLayer 13 11340 (lhsC (lhsC stage13_9)) stage13_10 = true := glue13 (lhsC (lhsC stage13_9)) Run13_9LLL Run13_9LLR (by decide +kernel)
private theorem Run13_9LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_9)))) Run13_9LRLLL Run13_9LRLLR (by decide +kernel)
private theorem Run13_9LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_9)))) Run13_9LRLRL Run13_9LRLRR (by decide +kernel)
private theorem Run13_9LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_9))) stage13_10 = true := glue13 (lhsC (rhsC (lhsC stage13_9))) Run13_9LRLL Run13_9LRLR (by decide +kernel)
private theorem Run13_9LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_9)))) Run13_9LRRLL Run13_9LRRLR (by decide +kernel)
private theorem Run13_9LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_9)))) stage13_10 = true := by decide +kernel
private theorem Run13_9LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_9))) stage13_10 = true := glue13 (rhsC (rhsC (lhsC stage13_9))) Run13_9LRRL Run13_9LRRR (by decide +kernel)
private theorem Run13_9LR : passLayer 13 11340 (rhsC (lhsC stage13_9)) stage13_10 = true := glue13 (rhsC (lhsC stage13_9)) Run13_9LRL Run13_9LRR (by decide +kernel)
private theorem Run13_9L : passLayer 13 11340 (lhsC stage13_9) stage13_10 = true := glue13 (lhsC stage13_9) Run13_9LL Run13_9LR (by decide +kernel)
private theorem Run13_9RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_9)))) Run13_9RLLLL Run13_9RLLLR (by decide +kernel)
private theorem Run13_9RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_9)))) Run13_9RLLRL Run13_9RLLRR (by decide +kernel)
private theorem Run13_9RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_9))) stage13_10 = true := glue13 (lhsC (lhsC (rhsC stage13_9))) Run13_9RLLL Run13_9RLLR (by decide +kernel)
private theorem Run13_9RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_9)))) Run13_9RLRLL Run13_9RLRLR (by decide +kernel)
private theorem Run13_9RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_9)))) stage13_10 = true := by decide +kernel
private theorem Run13_9RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_9))) stage13_10 = true := glue13 (rhsC (lhsC (rhsC stage13_9))) Run13_9RLRL Run13_9RLRR (by decide +kernel)
private theorem Run13_9RL : passLayer 13 11340 (lhsC (rhsC stage13_9)) stage13_10 = true := glue13 (lhsC (rhsC stage13_9)) Run13_9RLL Run13_9RLR (by decide +kernel)
private theorem Run13_9RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_9)))) Run13_9RRLLL Run13_9RRLLR (by decide +kernel)
private theorem Run13_9RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_9)))) Run13_9RRLRL Run13_9RRLRR (by decide +kernel)
private theorem Run13_9RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_9))) stage13_10 = true := glue13 (lhsC (rhsC (rhsC stage13_9))) Run13_9RRLL Run13_9RRLR (by decide +kernel)
private theorem Run13_9RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_9))))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_9)))) stage13_10 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_9)))) Run13_9RRRLL Run13_9RRRLR (by decide +kernel)
private theorem Run13_9RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_9)))) stage13_10 = true := by decide +kernel
private theorem Run13_9RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_9))) stage13_10 = true := glue13 (rhsC (rhsC (rhsC stage13_9))) Run13_9RRRL Run13_9RRRR (by decide +kernel)
private theorem Run13_9RR : passLayer 13 11340 (rhsC (rhsC stage13_9)) stage13_10 = true := glue13 (rhsC (rhsC stage13_9)) Run13_9RRL Run13_9RRR (by decide +kernel)
private theorem Run13_9R : passLayer 13 11340 (rhsC stage13_9) stage13_10 = true := glue13 (rhsC stage13_9) Run13_9RL Run13_9RR (by decide +kernel)
theorem Run13_9 : passLayer 13 11340 stage13_9 stage13_10 = true := glue13 stage13_9 Run13_9L Run13_9R (by decide +kernel)
#print axioms Run13_9
end
end RectangleAudit.Thirteen
