import Phase15_11
import Phase15_12
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_11LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_11)))) Edge15_11LLLLL Edge15_11LLLLR (by decide +kernel)
private theorem Edge15_11LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_11)))) Edge15_11LLLRL Edge15_11LLLRR (by decide +kernel)
private theorem Edge15_11LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_11))) Phase15_12 = true := pass3 (lhsC (lhsC (lhsC Phase15_11))) Edge15_11LLLL Edge15_11LLLR (by decide +kernel)
private theorem Edge15_11LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_11)))) Edge15_11LLRLL Edge15_11LLRLR (by decide +kernel)
private theorem Edge15_11LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_11)))) Edge15_11LLRRL Edge15_11LLRRR (by decide +kernel)
private theorem Edge15_11LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_11))) Phase15_12 = true := pass3 (rhsC (lhsC (lhsC Phase15_11))) Edge15_11LLRL Edge15_11LLRR (by decide +kernel)
private theorem Edge15_11LL : passLayer 15 12254 (lhsC (lhsC Phase15_11)) Phase15_12 = true := pass3 (lhsC (lhsC Phase15_11)) Edge15_11LLL Edge15_11LLR (by decide +kernel)
private theorem Edge15_11LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_11)))) Edge15_11LRLLL Edge15_11LRLLR (by decide +kernel)
private theorem Edge15_11LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_11)))) Edge15_11LRLRL Edge15_11LRLRR (by decide +kernel)
private theorem Edge15_11LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_11))) Phase15_12 = true := pass3 (lhsC (rhsC (lhsC Phase15_11))) Edge15_11LRLL Edge15_11LRLR (by decide +kernel)
private theorem Edge15_11LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_11)))) Edge15_11LRRLL Edge15_11LRRLR (by decide +kernel)
private theorem Edge15_11LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_11)))) Edge15_11LRRRL Edge15_11LRRRR (by decide +kernel)
private theorem Edge15_11LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_11))) Phase15_12 = true := pass3 (rhsC (rhsC (lhsC Phase15_11))) Edge15_11LRRL Edge15_11LRRR (by decide +kernel)
private theorem Edge15_11LR : passLayer 15 12254 (rhsC (lhsC Phase15_11)) Phase15_12 = true := pass3 (rhsC (lhsC Phase15_11)) Edge15_11LRL Edge15_11LRR (by decide +kernel)
private theorem Edge15_11L : passLayer 15 12254 (lhsC Phase15_11) Phase15_12 = true := pass3 (lhsC Phase15_11) Edge15_11LL Edge15_11LR (by decide +kernel)
private theorem Edge15_11RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_11)))) Edge15_11RLLLL Edge15_11RLLLR (by decide +kernel)
private theorem Edge15_11RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_11)))) Edge15_11RLLRL Edge15_11RLLRR (by decide +kernel)
private theorem Edge15_11RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_11))) Phase15_12 = true := pass3 (lhsC (lhsC (rhsC Phase15_11))) Edge15_11RLLL Edge15_11RLLR (by decide +kernel)
private theorem Edge15_11RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_11)))) Edge15_11RLRLL Edge15_11RLRLR (by decide +kernel)
private theorem Edge15_11RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_11)))) Edge15_11RLRRL Edge15_11RLRRR (by decide +kernel)
private theorem Edge15_11RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_11))) Phase15_12 = true := pass3 (rhsC (lhsC (rhsC Phase15_11))) Edge15_11RLRL Edge15_11RLRR (by decide +kernel)
private theorem Edge15_11RL : passLayer 15 12254 (lhsC (rhsC Phase15_11)) Phase15_12 = true := pass3 (lhsC (rhsC Phase15_11)) Edge15_11RLL Edge15_11RLR (by decide +kernel)
private theorem Edge15_11RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_11)))) Edge15_11RRLLL Edge15_11RRLLR (by decide +kernel)
private theorem Edge15_11RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_11)))) Edge15_11RRLRL Edge15_11RRLRR (by decide +kernel)
private theorem Edge15_11RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_11))) Phase15_12 = true := pass3 (lhsC (rhsC (rhsC Phase15_11))) Edge15_11RRLL Edge15_11RRLR (by decide +kernel)
private theorem Edge15_11RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_11)))) Edge15_11RRRLL Edge15_11RRRLR (by decide +kernel)
private theorem Edge15_11RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_11))))) Phase15_12 = true := by decide +kernel
private theorem Edge15_11RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_11)))) Phase15_12 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_11)))) Edge15_11RRRRL Edge15_11RRRRR (by decide +kernel)
private theorem Edge15_11RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_11))) Phase15_12 = true := pass3 (rhsC (rhsC (rhsC Phase15_11))) Edge15_11RRRL Edge15_11RRRR (by decide +kernel)
private theorem Edge15_11RR : passLayer 15 12254 (rhsC (rhsC Phase15_11)) Phase15_12 = true := pass3 (rhsC (rhsC Phase15_11)) Edge15_11RRL Edge15_11RRR (by decide +kernel)
private theorem Edge15_11R : passLayer 15 12254 (rhsC Phase15_11) Phase15_12 = true := pass3 (rhsC Phase15_11) Edge15_11RL Edge15_11RR (by decide +kernel)
theorem Edge15_11 : passLayer 15 12254 Phase15_11 Phase15_12 = true := pass3 Phase15_11 Edge15_11L Edge15_11R (by decide +kernel)
#print axioms Edge15_11

end
end RectangleAudit.Double
