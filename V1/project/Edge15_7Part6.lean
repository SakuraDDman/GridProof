import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part6LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LLLLL Edge15_7Part6LLLLR (by decide +kernel)
private theorem Edge15_7Part6LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LLLRL Edge15_7Part6LLLRR (by decide +kernel)
private theorem Edge15_7Part6LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6LLLL Edge15_7Part6LLLR (by decide +kernel)
private theorem Edge15_7Part6LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LLRLL Edge15_7Part6LLRLR (by decide +kernel)
private theorem Edge15_7Part6LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LLRRL Edge15_7Part6LLRRR (by decide +kernel)
private theorem Edge15_7Part6LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6LLRL Edge15_7Part6LLRR (by decide +kernel)
private theorem Edge15_7Part6LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part6LLL Edge15_7Part6LLR (by decide +kernel)
private theorem Edge15_7Part6LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LRLLL Edge15_7Part6LRLLR (by decide +kernel)
private theorem Edge15_7Part6LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LRLRL Edge15_7Part6LRLRR (by decide +kernel)
private theorem Edge15_7Part6LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6LRLL Edge15_7Part6LRLR (by decide +kernel)
private theorem Edge15_7Part6LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LRRLL Edge15_7Part6LRRLR (by decide +kernel)
private theorem Edge15_7Part6LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6LRRRL Edge15_7Part6LRRRR (by decide +kernel)
private theorem Edge15_7Part6LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6LRRL Edge15_7Part6LRRR (by decide +kernel)
private theorem Edge15_7Part6LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part6LRL Edge15_7Part6LRR (by decide +kernel)
private theorem Edge15_7Part6L : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_7)))) Edge15_7Part6LL Edge15_7Part6LR (by decide +kernel)
private theorem Edge15_7Part6RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RLLLL Edge15_7Part6RLLLR (by decide +kernel)
private theorem Edge15_7Part6RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RLLRL Edge15_7Part6RLLRR (by decide +kernel)
private theorem Edge15_7Part6RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6RLLL Edge15_7Part6RLLR (by decide +kernel)
private theorem Edge15_7Part6RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RLRLL Edge15_7Part6RLRLR (by decide +kernel)
private theorem Edge15_7Part6RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RLRRL Edge15_7Part6RLRRR (by decide +kernel)
private theorem Edge15_7Part6RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6RLRL Edge15_7Part6RLRR (by decide +kernel)
private theorem Edge15_7Part6RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part6RLL Edge15_7Part6RLR (by decide +kernel)
private theorem Edge15_7Part6RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RRLLL Edge15_7Part6RRLLR (by decide +kernel)
private theorem Edge15_7Part6RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RRLRL Edge15_7Part6RRLRR (by decide +kernel)
private theorem Edge15_7Part6RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6RRLL Edge15_7Part6RRLR (by decide +kernel)
private theorem Edge15_7Part6RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RRRLL Edge15_7Part6RRRLR (by decide +kernel)
private theorem Edge15_7Part6RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part6RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part6RRRRL Edge15_7Part6RRRRR (by decide +kernel)
private theorem Edge15_7Part6RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part6RRRL Edge15_7Part6RRRR (by decide +kernel)
private theorem Edge15_7Part6RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part6RRL Edge15_7Part6RRR (by decide +kernel)
private theorem Edge15_7Part6R : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_7)))) Edge15_7Part6RL Edge15_7Part6RR (by decide +kernel)
theorem Edge15_7Part6 : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_7))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC Phase15_7))) Edge15_7Part6L Edge15_7Part6R (by decide +kernel)
#print axioms Edge15_7Part6

end
end RectangleAudit.Double
