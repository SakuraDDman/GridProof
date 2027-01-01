import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part1LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LLLLL Edge15_7Part1LLLLR (by decide +kernel)
private theorem Edge15_7Part1LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LLLRL Edge15_7Part1LLLRR (by decide +kernel)
private theorem Edge15_7Part1LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1LLLL Edge15_7Part1LLLR (by decide +kernel)
private theorem Edge15_7Part1LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LLRLL Edge15_7Part1LLRLR (by decide +kernel)
private theorem Edge15_7Part1LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LLRRL Edge15_7Part1LLRRR (by decide +kernel)
private theorem Edge15_7Part1LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1LLRL Edge15_7Part1LLRR (by decide +kernel)
private theorem Edge15_7Part1LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part1LLL Edge15_7Part1LLR (by decide +kernel)
private theorem Edge15_7Part1LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LRLLL Edge15_7Part1LRLLR (by decide +kernel)
private theorem Edge15_7Part1LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LRLRL Edge15_7Part1LRLRR (by decide +kernel)
private theorem Edge15_7Part1LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1LRLL Edge15_7Part1LRLR (by decide +kernel)
private theorem Edge15_7Part1LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LRRLL Edge15_7Part1LRRLR (by decide +kernel)
private theorem Edge15_7Part1LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1LRRRL Edge15_7Part1LRRRR (by decide +kernel)
private theorem Edge15_7Part1LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1LRRL Edge15_7Part1LRRR (by decide +kernel)
private theorem Edge15_7Part1LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part1LRL Edge15_7Part1LRR (by decide +kernel)
private theorem Edge15_7Part1L : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_7)))) Edge15_7Part1LL Edge15_7Part1LR (by decide +kernel)
private theorem Edge15_7Part1RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RLLLL Edge15_7Part1RLLLR (by decide +kernel)
private theorem Edge15_7Part1RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RLLRL Edge15_7Part1RLLRR (by decide +kernel)
private theorem Edge15_7Part1RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1RLLL Edge15_7Part1RLLR (by decide +kernel)
private theorem Edge15_7Part1RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RLRLL Edge15_7Part1RLRLR (by decide +kernel)
private theorem Edge15_7Part1RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RLRRL Edge15_7Part1RLRRR (by decide +kernel)
private theorem Edge15_7Part1RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1RLRL Edge15_7Part1RLRR (by decide +kernel)
private theorem Edge15_7Part1RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part1RLL Edge15_7Part1RLR (by decide +kernel)
private theorem Edge15_7Part1RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RRLLL Edge15_7Part1RRLLR (by decide +kernel)
private theorem Edge15_7Part1RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RRLRL Edge15_7Part1RRLRR (by decide +kernel)
private theorem Edge15_7Part1RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1RRLL Edge15_7Part1RRLR (by decide +kernel)
private theorem Edge15_7Part1RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RRRLL Edge15_7Part1RRRLR (by decide +kernel)
private theorem Edge15_7Part1RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part1RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))))) Edge15_7Part1RRRRL Edge15_7Part1RRRRR (by decide +kernel)
private theorem Edge15_7Part1RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7)))))) Edge15_7Part1RRRL Edge15_7Part1RRRR (by decide +kernel)
private theorem Edge15_7Part1RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_7))))) Edge15_7Part1RRL Edge15_7Part1RRR (by decide +kernel)
private theorem Edge15_7Part1R : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_7)))) Edge15_7Part1RL Edge15_7Part1RR (by decide +kernel)
theorem Edge15_7Part1 : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_7))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC Phase15_7))) Edge15_7Part1L Edge15_7Part1R (by decide +kernel)
#print axioms Edge15_7Part1

end
end RectangleAudit.Double
