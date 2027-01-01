import Phase15_8
import Phase15_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_8Part2LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LLLLL Edge15_8Part2LLLLR (by decide +kernel)
private theorem Edge15_8Part2LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LLLRL Edge15_8Part2LLLRR (by decide +kernel)
private theorem Edge15_8Part2LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2LLLL Edge15_8Part2LLLR (by decide +kernel)
private theorem Edge15_8Part2LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LLRLL Edge15_8Part2LLRLR (by decide +kernel)
private theorem Edge15_8Part2LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LLRRL Edge15_8Part2LLRRR (by decide +kernel)
private theorem Edge15_8Part2LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2LLRL Edge15_8Part2LLRR (by decide +kernel)
private theorem Edge15_8Part2LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_8)))) Edge15_8Part2LLL Edge15_8Part2LLR (by decide +kernel)
private theorem Edge15_8Part2LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LRLLL Edge15_8Part2LRLLR (by decide +kernel)
private theorem Edge15_8Part2LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LRLRL Edge15_8Part2LRLRR (by decide +kernel)
private theorem Edge15_8Part2LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2LRLL Edge15_8Part2LRLR (by decide +kernel)
private theorem Edge15_8Part2LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LRRLL Edge15_8Part2LRRLR (by decide +kernel)
private theorem Edge15_8Part2LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2LRRRL Edge15_8Part2LRRRR (by decide +kernel)
private theorem Edge15_8Part2LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2LRRL Edge15_8Part2LRRR (by decide +kernel)
private theorem Edge15_8Part2LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_8)))) Edge15_8Part2LRL Edge15_8Part2LRR (by decide +kernel)
private theorem Edge15_8Part2L : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_8))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC Phase15_8))) Edge15_8Part2LL Edge15_8Part2LR (by decide +kernel)
private theorem Edge15_8Part2RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RLLLL Edge15_8Part2RLLLR (by decide +kernel)
private theorem Edge15_8Part2RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RLLRL Edge15_8Part2RLLRR (by decide +kernel)
private theorem Edge15_8Part2RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2RLLL Edge15_8Part2RLLR (by decide +kernel)
private theorem Edge15_8Part2RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RLRLL Edge15_8Part2RLRLR (by decide +kernel)
private theorem Edge15_8Part2RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RLRRL Edge15_8Part2RLRRR (by decide +kernel)
private theorem Edge15_8Part2RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2RLRL Edge15_8Part2RLRR (by decide +kernel)
private theorem Edge15_8Part2RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_8)))) Edge15_8Part2RLL Edge15_8Part2RLR (by decide +kernel)
private theorem Edge15_8Part2RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RRLLL Edge15_8Part2RRLLR (by decide +kernel)
private theorem Edge15_8Part2RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RRLRL Edge15_8Part2RRLRR (by decide +kernel)
private theorem Edge15_8Part2RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2RRLL Edge15_8Part2RRLR (by decide +kernel)
private theorem Edge15_8Part2RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RRRLL Edge15_8Part2RRRLR (by decide +kernel)
private theorem Edge15_8Part2RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part2RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8)))))) Edge15_8Part2RRRRL Edge15_8Part2RRRRR (by decide +kernel)
private theorem Edge15_8Part2RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_8))))) Edge15_8Part2RRRL Edge15_8Part2RRRR (by decide +kernel)
private theorem Edge15_8Part2RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_8)))) Edge15_8Part2RRL Edge15_8Part2RRR (by decide +kernel)
private theorem Edge15_8Part2R : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_8))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC Phase15_8))) Edge15_8Part2RL Edge15_8Part2RR (by decide +kernel)
theorem Edge15_8Part2 : passLayer 15 12254 (lhsC (rhsC Phase15_8)) Phase15_9 = true := pass3 (lhsC (rhsC Phase15_8)) Edge15_8Part2L Edge15_8Part2R (by decide +kernel)
#print axioms Edge15_8Part2

end
end RectangleAudit.Double
