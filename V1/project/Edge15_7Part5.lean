import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part5LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LLLLL Edge15_7Part5LLLLR (by decide +kernel)
private theorem Edge15_7Part5LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LLLRL Edge15_7Part5LLLRR (by decide +kernel)
private theorem Edge15_7Part5LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5LLLL Edge15_7Part5LLLR (by decide +kernel)
private theorem Edge15_7Part5LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LLRLL Edge15_7Part5LLRLR (by decide +kernel)
private theorem Edge15_7Part5LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LLRRL Edge15_7Part5LLRRR (by decide +kernel)
private theorem Edge15_7Part5LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5LLRL Edge15_7Part5LLRR (by decide +kernel)
private theorem Edge15_7Part5LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part5LLL Edge15_7Part5LLR (by decide +kernel)
private theorem Edge15_7Part5LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LRLLL Edge15_7Part5LRLLR (by decide +kernel)
private theorem Edge15_7Part5LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LRLRL Edge15_7Part5LRLRR (by decide +kernel)
private theorem Edge15_7Part5LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5LRLL Edge15_7Part5LRLR (by decide +kernel)
private theorem Edge15_7Part5LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LRRLL Edge15_7Part5LRRLR (by decide +kernel)
private theorem Edge15_7Part5LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5LRRRL Edge15_7Part5LRRRR (by decide +kernel)
private theorem Edge15_7Part5LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5LRRL Edge15_7Part5LRRR (by decide +kernel)
private theorem Edge15_7Part5LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part5LRL Edge15_7Part5LRR (by decide +kernel)
private theorem Edge15_7Part5L : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_7)))) Edge15_7Part5LL Edge15_7Part5LR (by decide +kernel)
private theorem Edge15_7Part5RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RLLLL Edge15_7Part5RLLLR (by decide +kernel)
private theorem Edge15_7Part5RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RLLRL Edge15_7Part5RLLRR (by decide +kernel)
private theorem Edge15_7Part5RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5RLLL Edge15_7Part5RLLR (by decide +kernel)
private theorem Edge15_7Part5RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RLRLL Edge15_7Part5RLRLR (by decide +kernel)
private theorem Edge15_7Part5RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RLRRL Edge15_7Part5RLRRR (by decide +kernel)
private theorem Edge15_7Part5RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5RLRL Edge15_7Part5RLRR (by decide +kernel)
private theorem Edge15_7Part5RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part5RLL Edge15_7Part5RLR (by decide +kernel)
private theorem Edge15_7Part5RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RRLLL Edge15_7Part5RRLLR (by decide +kernel)
private theorem Edge15_7Part5RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RRLRL Edge15_7Part5RRLRR (by decide +kernel)
private theorem Edge15_7Part5RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5RRLL Edge15_7Part5RRLR (by decide +kernel)
private theorem Edge15_7Part5RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RRRLL Edge15_7Part5RRRLR (by decide +kernel)
private theorem Edge15_7Part5RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part5RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part5RRRRL Edge15_7Part5RRRRR (by decide +kernel)
private theorem Edge15_7Part5RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part5RRRL Edge15_7Part5RRRR (by decide +kernel)
private theorem Edge15_7Part5RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part5RRL Edge15_7Part5RRR (by decide +kernel)
private theorem Edge15_7Part5R : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_7)))) Edge15_7Part5RL Edge15_7Part5RR (by decide +kernel)
theorem Edge15_7Part5 : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_7))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC Phase15_7))) Edge15_7Part5L Edge15_7Part5R (by decide +kernel)
#print axioms Edge15_7Part5

end
end RectangleAudit.Double
