import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_8Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_8)))) Run13_8Part1LLLL Run13_8Part1LLLR (by decide +kernel)
private theorem Run13_8Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_8)))) Run13_8Part1LLRL Run13_8Part1LLRR (by decide +kernel)
private theorem Run13_8Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_8))) stage13_9 = true := glue13 (lhsC (lhsC (rhsC stage13_8))) Run13_8Part1LLL Run13_8Part1LLR (by decide +kernel)
private theorem Run13_8Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_8)))) Run13_8Part1LRLL Run13_8Part1LRLR (by decide +kernel)
private theorem Run13_8Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_8)))) Run13_8Part1LRRL Run13_8Part1LRRR (by decide +kernel)
private theorem Run13_8Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_8))) stage13_9 = true := glue13 (rhsC (lhsC (rhsC stage13_8))) Run13_8Part1LRL Run13_8Part1LRR (by decide +kernel)
private theorem Run13_8Part1L : passLayer 13 11340 (lhsC (rhsC stage13_8)) stage13_9 = true := glue13 (lhsC (rhsC stage13_8)) Run13_8Part1LL Run13_8Part1LR (by decide +kernel)
private theorem Run13_8Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_8)))) Run13_8Part1RLLL Run13_8Part1RLLR (by decide +kernel)
private theorem Run13_8Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_8)))) Run13_8Part1RLRL Run13_8Part1RLRR (by decide +kernel)
private theorem Run13_8Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_8))) stage13_9 = true := glue13 (lhsC (rhsC (rhsC stage13_8))) Run13_8Part1RLL Run13_8Part1RLR (by decide +kernel)
private theorem Run13_8Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_8)))) Run13_8Part1RRLL Run13_8Part1RRLR (by decide +kernel)
private theorem Run13_8Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_8))))) stage13_9 = true := by decide +kernel
private theorem Run13_8Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_8)))) stage13_9 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_8)))) Run13_8Part1RRRL Run13_8Part1RRRR (by decide +kernel)
private theorem Run13_8Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_8))) stage13_9 = true := glue13 (rhsC (rhsC (rhsC stage13_8))) Run13_8Part1RRL Run13_8Part1RRR (by decide +kernel)
private theorem Run13_8Part1R : passLayer 13 11340 (rhsC (rhsC stage13_8)) stage13_9 = true := glue13 (rhsC (rhsC stage13_8)) Run13_8Part1RL Run13_8Part1RR (by decide +kernel)
theorem Run13_8Part1 : passLayer 13 11340 (rhsC stage13_8) stage13_9 = true := glue13 (rhsC stage13_8) Run13_8Part1L Run13_8Part1R (by decide +kernel)
#print axioms Run13_8Part1
end
end RectangleAudit.Thirteen
