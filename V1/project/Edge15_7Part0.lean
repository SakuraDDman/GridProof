import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part0LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LLLLL Edge15_7Part0LLLLR (by decide +kernel)
private theorem Edge15_7Part0LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LLLRL Edge15_7Part0LLLRR (by decide +kernel)
private theorem Edge15_7Part0LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0LLLL Edge15_7Part0LLLR (by decide +kernel)
private theorem Edge15_7Part0LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LLRLL Edge15_7Part0LLRLR (by decide +kernel)
private theorem Edge15_7Part0LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LLRRL Edge15_7Part0LLRRR (by decide +kernel)
private theorem Edge15_7Part0LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0LLRL Edge15_7Part0LLRR (by decide +kernel)
private theorem Edge15_7Part0LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part0LLL Edge15_7Part0LLR (by decide +kernel)
private theorem Edge15_7Part0LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LRLLL Edge15_7Part0LRLLR (by decide +kernel)
private theorem Edge15_7Part0LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LRLRL Edge15_7Part0LRLRR (by decide +kernel)
private theorem Edge15_7Part0LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0LRLL Edge15_7Part0LRLR (by decide +kernel)
private theorem Edge15_7Part0LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LRRLL Edge15_7Part0LRRLR (by decide +kernel)
private theorem Edge15_7Part0LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0LRRRL Edge15_7Part0LRRRR (by decide +kernel)
private theorem Edge15_7Part0LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0LRRL Edge15_7Part0LRRR (by decide +kernel)
private theorem Edge15_7Part0LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part0LRL Edge15_7Part0LRR (by decide +kernel)
private theorem Edge15_7Part0L : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_7)))) Edge15_7Part0LL Edge15_7Part0LR (by decide +kernel)
private theorem Edge15_7Part0RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RLLLL Edge15_7Part0RLLLR (by decide +kernel)
private theorem Edge15_7Part0RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RLLRL Edge15_7Part0RLLRR (by decide +kernel)
private theorem Edge15_7Part0RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0RLLL Edge15_7Part0RLLR (by decide +kernel)
private theorem Edge15_7Part0RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RLRLL Edge15_7Part0RLRLR (by decide +kernel)
private theorem Edge15_7Part0RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RLRRL Edge15_7Part0RLRRR (by decide +kernel)
private theorem Edge15_7Part0RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0RLRL Edge15_7Part0RLRR (by decide +kernel)
private theorem Edge15_7Part0RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part0RLL Edge15_7Part0RLR (by decide +kernel)
private theorem Edge15_7Part0RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RRLLL Edge15_7Part0RRLLR (by decide +kernel)
private theorem Edge15_7Part0RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RRLRL Edge15_7Part0RRLRR (by decide +kernel)
private theorem Edge15_7Part0RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0RRLL Edge15_7Part0RRLR (by decide +kernel)
private theorem Edge15_7Part0RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RRRLL Edge15_7Part0RRRLR (by decide +kernel)
private theorem Edge15_7Part0RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part0RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part0RRRRL Edge15_7Part0RRRRR (by decide +kernel)
private theorem Edge15_7Part0RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part0RRRL Edge15_7Part0RRRR (by decide +kernel)
private theorem Edge15_7Part0RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part0RRL Edge15_7Part0RRR (by decide +kernel)
private theorem Edge15_7Part0R : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_7)))) Edge15_7Part0RL Edge15_7Part0RR (by decide +kernel)
theorem Edge15_7Part0 : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_7))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC Phase15_7))) Edge15_7Part0L Edge15_7Part0R (by decide +kernel)
#print axioms Edge15_7Part0

end
end RectangleAudit.Double
