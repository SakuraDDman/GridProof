import Phase15_8
import Phase15_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_8Part1LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LLLLL Edge15_8Part1LLLLR (by decide +kernel)
private theorem Edge15_8Part1LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LLLRL Edge15_8Part1LLLRR (by decide +kernel)
private theorem Edge15_8Part1LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1LLLL Edge15_8Part1LLLR (by decide +kernel)
private theorem Edge15_8Part1LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LLRLL Edge15_8Part1LLRLR (by decide +kernel)
private theorem Edge15_8Part1LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LLRRL Edge15_8Part1LLRRR (by decide +kernel)
private theorem Edge15_8Part1LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1LLRL Edge15_8Part1LLRR (by decide +kernel)
private theorem Edge15_8Part1LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_8)))) Edge15_8Part1LLL Edge15_8Part1LLR (by decide +kernel)
private theorem Edge15_8Part1LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LRLLL Edge15_8Part1LRLLR (by decide +kernel)
private theorem Edge15_8Part1LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LRLRL Edge15_8Part1LRLRR (by decide +kernel)
private theorem Edge15_8Part1LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1LRLL Edge15_8Part1LRLR (by decide +kernel)
private theorem Edge15_8Part1LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LRRLL Edge15_8Part1LRRLR (by decide +kernel)
private theorem Edge15_8Part1LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1LRRRL Edge15_8Part1LRRRR (by decide +kernel)
private theorem Edge15_8Part1LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1LRRL Edge15_8Part1LRRR (by decide +kernel)
private theorem Edge15_8Part1LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_8)))) Edge15_8Part1LRL Edge15_8Part1LRR (by decide +kernel)
private theorem Edge15_8Part1L : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_8))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC Phase15_8))) Edge15_8Part1LL Edge15_8Part1LR (by decide +kernel)
private theorem Edge15_8Part1RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RLLLL Edge15_8Part1RLLLR (by decide +kernel)
private theorem Edge15_8Part1RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RLLRL Edge15_8Part1RLLRR (by decide +kernel)
private theorem Edge15_8Part1RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1RLLL Edge15_8Part1RLLR (by decide +kernel)
private theorem Edge15_8Part1RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RLRLL Edge15_8Part1RLRLR (by decide +kernel)
private theorem Edge15_8Part1RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RLRRL Edge15_8Part1RLRRR (by decide +kernel)
private theorem Edge15_8Part1RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1RLRL Edge15_8Part1RLRR (by decide +kernel)
private theorem Edge15_8Part1RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_8)))) Edge15_8Part1RLL Edge15_8Part1RLR (by decide +kernel)
private theorem Edge15_8Part1RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RRLLL Edge15_8Part1RRLLR (by decide +kernel)
private theorem Edge15_8Part1RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RRLRL Edge15_8Part1RRLRR (by decide +kernel)
private theorem Edge15_8Part1RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1RRLL Edge15_8Part1RRLR (by decide +kernel)
private theorem Edge15_8Part1RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RRRLL Edge15_8Part1RRRLR (by decide +kernel)
private theorem Edge15_8Part1RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part1RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8)))))) Edge15_8Part1RRRRL Edge15_8Part1RRRRR (by decide +kernel)
private theorem Edge15_8Part1RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_8))))) Edge15_8Part1RRRL Edge15_8Part1RRRR (by decide +kernel)
private theorem Edge15_8Part1RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_8)))) Edge15_8Part1RRL Edge15_8Part1RRR (by decide +kernel)
private theorem Edge15_8Part1R : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_8))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC Phase15_8))) Edge15_8Part1RL Edge15_8Part1RR (by decide +kernel)
theorem Edge15_8Part1 : passLayer 15 12254 (rhsC (lhsC Phase15_8)) Phase15_9 = true := pass3 (rhsC (lhsC Phase15_8)) Edge15_8Part1L Edge15_8Part1R (by decide +kernel)
#print axioms Edge15_8Part1

end
end RectangleAudit.Double
