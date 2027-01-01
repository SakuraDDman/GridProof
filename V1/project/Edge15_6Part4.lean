import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part4LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4LLLL Edge15_6Part4LLLR (by decide +kernel)
private theorem Edge15_6Part4LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4LLRL Edge15_6Part4LLRR (by decide +kernel)
private theorem Edge15_6Part4LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part4LLL Edge15_6Part4LLR (by decide +kernel)
private theorem Edge15_6Part4LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4LRLL Edge15_6Part4LRLR (by decide +kernel)
private theorem Edge15_6Part4LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4LRRL Edge15_6Part4LRRR (by decide +kernel)
private theorem Edge15_6Part4LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part4LRL Edge15_6Part4LRR (by decide +kernel)
private theorem Edge15_6Part4L : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part4LL Edge15_6Part4LR (by decide +kernel)
private theorem Edge15_6Part4RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4RLLL Edge15_6Part4RLLR (by decide +kernel)
private theorem Edge15_6Part4RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4RLRL Edge15_6Part4RLRR (by decide +kernel)
private theorem Edge15_6Part4RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part4RLL Edge15_6Part4RLR (by decide +kernel)
private theorem Edge15_6Part4RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4RRLL Edge15_6Part4RRLR (by decide +kernel)
private theorem Edge15_6Part4RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part4RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part4RRRL Edge15_6Part4RRRR (by decide +kernel)
private theorem Edge15_6Part4RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part4RRL Edge15_6Part4RRR (by decide +kernel)
private theorem Edge15_6Part4R : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part4RL Edge15_6Part4RR (by decide +kernel)
theorem Edge15_6Part4 : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_6)))) Edge15_6Part4L Edge15_6Part4R (by decide +kernel)
#print axioms Edge15_6Part4

end
end RectangleAudit.Double
