import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part2LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LLLLL Edge15_7Part2LLLLR (by decide +kernel)
private theorem Edge15_7Part2LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LLLRL Edge15_7Part2LLLRR (by decide +kernel)
private theorem Edge15_7Part2LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2LLLL Edge15_7Part2LLLR (by decide +kernel)
private theorem Edge15_7Part2LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LLRLL Edge15_7Part2LLRLR (by decide +kernel)
private theorem Edge15_7Part2LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LLRRL Edge15_7Part2LLRRR (by decide +kernel)
private theorem Edge15_7Part2LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2LLRL Edge15_7Part2LLRR (by decide +kernel)
private theorem Edge15_7Part2LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part2LLL Edge15_7Part2LLR (by decide +kernel)
private theorem Edge15_7Part2LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LRLLL Edge15_7Part2LRLLR (by decide +kernel)
private theorem Edge15_7Part2LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LRLRL Edge15_7Part2LRLRR (by decide +kernel)
private theorem Edge15_7Part2LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2LRLL Edge15_7Part2LRLR (by decide +kernel)
private theorem Edge15_7Part2LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LRRLL Edge15_7Part2LRRLR (by decide +kernel)
private theorem Edge15_7Part2LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2LRRRL Edge15_7Part2LRRRR (by decide +kernel)
private theorem Edge15_7Part2LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2LRRL Edge15_7Part2LRRR (by decide +kernel)
private theorem Edge15_7Part2LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part2LRL Edge15_7Part2LRR (by decide +kernel)
private theorem Edge15_7Part2L : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_7)))) Edge15_7Part2LL Edge15_7Part2LR (by decide +kernel)
private theorem Edge15_7Part2RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RLLLL Edge15_7Part2RLLLR (by decide +kernel)
private theorem Edge15_7Part2RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RLLRL Edge15_7Part2RLLRR (by decide +kernel)
private theorem Edge15_7Part2RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2RLLL Edge15_7Part2RLLR (by decide +kernel)
private theorem Edge15_7Part2RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RLRLL Edge15_7Part2RLRLR (by decide +kernel)
private theorem Edge15_7Part2RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RLRRL Edge15_7Part2RLRRR (by decide +kernel)
private theorem Edge15_7Part2RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2RLRL Edge15_7Part2RLRR (by decide +kernel)
private theorem Edge15_7Part2RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part2RLL Edge15_7Part2RLR (by decide +kernel)
private theorem Edge15_7Part2RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RRLLL Edge15_7Part2RRLLR (by decide +kernel)
private theorem Edge15_7Part2RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RRLRL Edge15_7Part2RRLRR (by decide +kernel)
private theorem Edge15_7Part2RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2RRLL Edge15_7Part2RRLR (by decide +kernel)
private theorem Edge15_7Part2RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RRRLL Edge15_7Part2RRRLR (by decide +kernel)
private theorem Edge15_7Part2RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part2RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))))) Edge15_7Part2RRRRL Edge15_7Part2RRRRR (by decide +kernel)
private theorem Edge15_7Part2RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7)))))) Edge15_7Part2RRRL Edge15_7Part2RRRR (by decide +kernel)
private theorem Edge15_7Part2RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_7))))) Edge15_7Part2RRL Edge15_7Part2RRR (by decide +kernel)
private theorem Edge15_7Part2R : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_7)))) Edge15_7Part2RL Edge15_7Part2RR (by decide +kernel)
theorem Edge15_7Part2 : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_7))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC Phase15_7))) Edge15_7Part2L Edge15_7Part2R (by decide +kernel)
#print axioms Edge15_7Part2

end
end RectangleAudit.Double
