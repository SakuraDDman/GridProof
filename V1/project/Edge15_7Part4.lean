import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part4LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LLLLL Edge15_7Part4LLLLR (by decide +kernel)
private theorem Edge15_7Part4LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LLLRL Edge15_7Part4LLLRR (by decide +kernel)
private theorem Edge15_7Part4LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4LLLL Edge15_7Part4LLLR (by decide +kernel)
private theorem Edge15_7Part4LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LLRLL Edge15_7Part4LLRLR (by decide +kernel)
private theorem Edge15_7Part4LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LLRRL Edge15_7Part4LLRRR (by decide +kernel)
private theorem Edge15_7Part4LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4LLRL Edge15_7Part4LLRR (by decide +kernel)
private theorem Edge15_7Part4LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part4LLL Edge15_7Part4LLR (by decide +kernel)
private theorem Edge15_7Part4LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LRLLL Edge15_7Part4LRLLR (by decide +kernel)
private theorem Edge15_7Part4LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LRLRL Edge15_7Part4LRLRR (by decide +kernel)
private theorem Edge15_7Part4LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4LRLL Edge15_7Part4LRLR (by decide +kernel)
private theorem Edge15_7Part4LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LRRLL Edge15_7Part4LRRLR (by decide +kernel)
private theorem Edge15_7Part4LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4LRRRL Edge15_7Part4LRRRR (by decide +kernel)
private theorem Edge15_7Part4LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4LRRL Edge15_7Part4LRRR (by decide +kernel)
private theorem Edge15_7Part4LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part4LRL Edge15_7Part4LRR (by decide +kernel)
private theorem Edge15_7Part4L : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_7)))) Edge15_7Part4LL Edge15_7Part4LR (by decide +kernel)
private theorem Edge15_7Part4RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RLLLL Edge15_7Part4RLLLR (by decide +kernel)
private theorem Edge15_7Part4RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RLLRL Edge15_7Part4RLLRR (by decide +kernel)
private theorem Edge15_7Part4RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4RLLL Edge15_7Part4RLLR (by decide +kernel)
private theorem Edge15_7Part4RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RLRLL Edge15_7Part4RLRLR (by decide +kernel)
private theorem Edge15_7Part4RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RLRRL Edge15_7Part4RLRRR (by decide +kernel)
private theorem Edge15_7Part4RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4RLRL Edge15_7Part4RLRR (by decide +kernel)
private theorem Edge15_7Part4RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part4RLL Edge15_7Part4RLR (by decide +kernel)
private theorem Edge15_7Part4RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RRLLL Edge15_7Part4RRLLR (by decide +kernel)
private theorem Edge15_7Part4RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RRLRL Edge15_7Part4RRLRR (by decide +kernel)
private theorem Edge15_7Part4RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4RRLL Edge15_7Part4RRLR (by decide +kernel)
private theorem Edge15_7Part4RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RRRLL Edge15_7Part4RRRLR (by decide +kernel)
private theorem Edge15_7Part4RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part4RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))))) Edge15_7Part4RRRRL Edge15_7Part4RRRRR (by decide +kernel)
private theorem Edge15_7Part4RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7)))))) Edge15_7Part4RRRL Edge15_7Part4RRRR (by decide +kernel)
private theorem Edge15_7Part4RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_7))))) Edge15_7Part4RRL Edge15_7Part4RRR (by decide +kernel)
private theorem Edge15_7Part4R : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_7)))) Edge15_7Part4RL Edge15_7Part4RR (by decide +kernel)
theorem Edge15_7Part4 : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_7))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC Phase15_7))) Edge15_7Part4L Edge15_7Part4R (by decide +kernel)
#print axioms Edge15_7Part4

end
end RectangleAudit.Double
