import Phase15_8
import Phase15_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_8Part3LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LLLLL Edge15_8Part3LLLLR (by decide +kernel)
private theorem Edge15_8Part3LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LLLRL Edge15_8Part3LLLRR (by decide +kernel)
private theorem Edge15_8Part3LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3LLLL Edge15_8Part3LLLR (by decide +kernel)
private theorem Edge15_8Part3LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LLRLL Edge15_8Part3LLRLR (by decide +kernel)
private theorem Edge15_8Part3LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LLRRL Edge15_8Part3LLRRR (by decide +kernel)
private theorem Edge15_8Part3LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3LLRL Edge15_8Part3LLRR (by decide +kernel)
private theorem Edge15_8Part3LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_8)))) Edge15_8Part3LLL Edge15_8Part3LLR (by decide +kernel)
private theorem Edge15_8Part3LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LRLLL Edge15_8Part3LRLLR (by decide +kernel)
private theorem Edge15_8Part3LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LRLRL Edge15_8Part3LRLRR (by decide +kernel)
private theorem Edge15_8Part3LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3LRLL Edge15_8Part3LRLR (by decide +kernel)
private theorem Edge15_8Part3LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LRRLL Edge15_8Part3LRRLR (by decide +kernel)
private theorem Edge15_8Part3LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3LRRRL Edge15_8Part3LRRRR (by decide +kernel)
private theorem Edge15_8Part3LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3LRRL Edge15_8Part3LRRR (by decide +kernel)
private theorem Edge15_8Part3LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_8)))) Edge15_8Part3LRL Edge15_8Part3LRR (by decide +kernel)
private theorem Edge15_8Part3L : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_8))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC Phase15_8))) Edge15_8Part3LL Edge15_8Part3LR (by decide +kernel)
private theorem Edge15_8Part3RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RLLLL Edge15_8Part3RLLLR (by decide +kernel)
private theorem Edge15_8Part3RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RLLRL Edge15_8Part3RLLRR (by decide +kernel)
private theorem Edge15_8Part3RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3RLLL Edge15_8Part3RLLR (by decide +kernel)
private theorem Edge15_8Part3RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RLRLL Edge15_8Part3RLRLR (by decide +kernel)
private theorem Edge15_8Part3RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RLRRL Edge15_8Part3RLRRR (by decide +kernel)
private theorem Edge15_8Part3RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3RLRL Edge15_8Part3RLRR (by decide +kernel)
private theorem Edge15_8Part3RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_8)))) Edge15_8Part3RLL Edge15_8Part3RLR (by decide +kernel)
private theorem Edge15_8Part3RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RRLLL Edge15_8Part3RRLLR (by decide +kernel)
private theorem Edge15_8Part3RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RRLRL Edge15_8Part3RRLRR (by decide +kernel)
private theorem Edge15_8Part3RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3RRLL Edge15_8Part3RRLR (by decide +kernel)
private theorem Edge15_8Part3RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RRRLL Edge15_8Part3RRRLR (by decide +kernel)
private theorem Edge15_8Part3RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))))) Phase15_9 = true := by decide +kernel
private theorem Edge15_8Part3RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8)))))) Edge15_8Part3RRRRL Edge15_8Part3RRRRR (by decide +kernel)
private theorem Edge15_8Part3RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_8))))) Edge15_8Part3RRRL Edge15_8Part3RRRR (by decide +kernel)
private theorem Edge15_8Part3RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_8)))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_8)))) Edge15_8Part3RRL Edge15_8Part3RRR (by decide +kernel)
private theorem Edge15_8Part3R : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_8))) Phase15_9 = true := pass3 (rhsC (rhsC (rhsC Phase15_8))) Edge15_8Part3RL Edge15_8Part3RR (by decide +kernel)
theorem Edge15_8Part3 : passLayer 15 12254 (rhsC (rhsC Phase15_8)) Phase15_9 = true := pass3 (rhsC (rhsC Phase15_8)) Edge15_8Part3L Edge15_8Part3R (by decide +kernel)
#print axioms Edge15_8Part3

end
end RectangleAudit.Double
