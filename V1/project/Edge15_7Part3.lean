import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part3LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LLLLL Edge15_7Part3LLLLR (by decide +kernel)
private theorem Edge15_7Part3LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LLLRL Edge15_7Part3LLLRR (by decide +kernel)
private theorem Edge15_7Part3LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3LLLL Edge15_7Part3LLLR (by decide +kernel)
private theorem Edge15_7Part3LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LLRLL Edge15_7Part3LLRLR (by decide +kernel)
private theorem Edge15_7Part3LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LLRRL Edge15_7Part3LLRRR (by decide +kernel)
private theorem Edge15_7Part3LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3LLRL Edge15_7Part3LLRR (by decide +kernel)
private theorem Edge15_7Part3LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part3LLL Edge15_7Part3LLR (by decide +kernel)
private theorem Edge15_7Part3LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LRLLL Edge15_7Part3LRLLR (by decide +kernel)
private theorem Edge15_7Part3LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LRLRL Edge15_7Part3LRLRR (by decide +kernel)
private theorem Edge15_7Part3LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3LRLL Edge15_7Part3LRLR (by decide +kernel)
private theorem Edge15_7Part3LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LRRLL Edge15_7Part3LRRLR (by decide +kernel)
private theorem Edge15_7Part3LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3LRRRL Edge15_7Part3LRRRR (by decide +kernel)
private theorem Edge15_7Part3LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3LRRL Edge15_7Part3LRRR (by decide +kernel)
private theorem Edge15_7Part3LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part3LRL Edge15_7Part3LRR (by decide +kernel)
private theorem Edge15_7Part3L : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_7)))) Edge15_7Part3LL Edge15_7Part3LR (by decide +kernel)
private theorem Edge15_7Part3RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RLLLL Edge15_7Part3RLLLR (by decide +kernel)
private theorem Edge15_7Part3RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RLLRL Edge15_7Part3RLLRR (by decide +kernel)
private theorem Edge15_7Part3RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3RLLL Edge15_7Part3RLLR (by decide +kernel)
private theorem Edge15_7Part3RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RLRLL Edge15_7Part3RLRLR (by decide +kernel)
private theorem Edge15_7Part3RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RLRRL Edge15_7Part3RLRRR (by decide +kernel)
private theorem Edge15_7Part3RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3RLRL Edge15_7Part3RLRR (by decide +kernel)
private theorem Edge15_7Part3RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part3RLL Edge15_7Part3RLR (by decide +kernel)
private theorem Edge15_7Part3RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RRLLL Edge15_7Part3RRLLR (by decide +kernel)
private theorem Edge15_7Part3RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RRLRL Edge15_7Part3RRLRR (by decide +kernel)
private theorem Edge15_7Part3RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3RRLL Edge15_7Part3RRLR (by decide +kernel)
private theorem Edge15_7Part3RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RRRLL Edge15_7Part3RRRLR (by decide +kernel)
private theorem Edge15_7Part3RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part3RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part3RRRRL Edge15_7Part3RRRRR (by decide +kernel)
private theorem Edge15_7Part3RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part3RRRL Edge15_7Part3RRRR (by decide +kernel)
private theorem Edge15_7Part3RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part3RRL Edge15_7Part3RRR (by decide +kernel)
private theorem Edge15_7Part3R : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_7)))) Edge15_7Part3RL Edge15_7Part3RR (by decide +kernel)
theorem Edge15_7Part3 : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_7))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC Phase15_7))) Edge15_7Part3L Edge15_7Part3R (by decide +kernel)
#print axioms Edge15_7Part3

end
end RectangleAudit.Double
