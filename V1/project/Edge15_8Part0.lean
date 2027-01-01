import Phase15_8
import Phase15_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_8Part0LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LLLLL Edge15_8Part0LLLLR (by decide +kernel)
private theorem Edge15_8Part0LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LLLRL Edge15_8Part0LLLRR (by decide +kernel)
private theorem Edge15_8Part0LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0LLLL Edge15_8Part0LLLR (by decide +kernel)
private theorem Edge15_8Part0LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LLRLL Edge15_8Part0LLRLR (by decide +kernel)
private theorem Edge15_8Part0LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LLRRL Edge15_8Part0LLRRR (by decide +kernel)
private theorem Edge15_8Part0LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0LLRL Edge15_8Part0LLRR (by decide +kernel)
private theorem Edge15_8Part0LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_8)))) Edge15_8Part0LLL Edge15_8Part0LLR (by decide +kernel)
private theorem Edge15_8Part0LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LRLLL Edge15_8Part0LRLLR (by decide +kernel)
private theorem Edge15_8Part0LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LRLRL Edge15_8Part0LRLRR (by decide +kernel)
private theorem Edge15_8Part0LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0LRLL Edge15_8Part0LRLR (by decide +kernel)
private theorem Edge15_8Part0LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LRRLL Edge15_8Part0LRRLR (by decide +kernel)
private theorem Edge15_8Part0LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0LRRRL Edge15_8Part0LRRRR (by decide +kernel)
private theorem Edge15_8Part0LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0LRRL Edge15_8Part0LRRR (by decide +kernel)
private theorem Edge15_8Part0LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_8)))) Edge15_8Part0LRL Edge15_8Part0LRR (by decide +kernel)
private theorem Edge15_8Part0L : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_8))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC Phase15_8))) Edge15_8Part0LL Edge15_8Part0LR (by decide +kernel)
private theorem Edge15_8Part0RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RLLLL Edge15_8Part0RLLLR (by decide +kernel)
private theorem Edge15_8Part0RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RLLRL Edge15_8Part0RLLRR (by decide +kernel)
private theorem Edge15_8Part0RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0RLLL Edge15_8Part0RLLR (by decide +kernel)
private theorem Edge15_8Part0RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RLRLL Edge15_8Part0RLRLR (by decide +kernel)
private theorem Edge15_8Part0RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RLRRL Edge15_8Part0RLRRR (by decide +kernel)
private theorem Edge15_8Part0RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0RLRL Edge15_8Part0RLRR (by decide +kernel)
private theorem Edge15_8Part0RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_8)))) Edge15_8Part0RLL Edge15_8Part0RLR (by decide +kernel)
private theorem Edge15_8Part0RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RRLLL Edge15_8Part0RRLLR (by decide +kernel)
private theorem Edge15_8Part0RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RRLRL Edge15_8Part0RRLRR (by decide +kernel)
private theorem Edge15_8Part0RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0RRLL Edge15_8Part0RRLR (by decide +kernel)
private theorem Edge15_8Part0RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RRRLL Edge15_8Part0RRRLR (by decide +kernel)
private theorem Edge15_8Part0RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part0RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8)))))) Edge15_8Part0RRRRL Edge15_8Part0RRRRR (by decide +kernel)
private theorem Edge15_8Part0RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_8))))) Edge15_8Part0RRRL Edge15_8Part0RRRR (by decide +kernel)
private theorem Edge15_8Part0RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_8)))) Edge15_8Part0RRL Edge15_8Part0RRR (by decide +kernel)
private theorem Edge15_8Part0R : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_8))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC Phase15_8))) Edge15_8Part0RL Edge15_8Part0RR (by decide +kernel)
theorem Edge15_8Part0 : passLayer 15 12254 (lhsC (lhsC Phase15_8)) Phase15_9 = true := pass3 (lhsC (lhsC Phase15_8)) Edge15_8Part0L Edge15_8Part0R (by decide +kernel)
#print axioms Edge15_8Part0

end
end RectangleAudit.Double
