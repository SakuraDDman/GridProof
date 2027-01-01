import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part12LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12LLLL Edge15_6Part12LLLR (by decide +kernel)
private theorem Edge15_6Part12LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12LLRL Edge15_6Part12LLRR (by decide +kernel)
private theorem Edge15_6Part12LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part12LLL Edge15_6Part12LLR (by decide +kernel)
private theorem Edge15_6Part12LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12LRLL Edge15_6Part12LRLR (by decide +kernel)
private theorem Edge15_6Part12LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12LRRL Edge15_6Part12LRRR (by decide +kernel)
private theorem Edge15_6Part12LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part12LRL Edge15_6Part12LRR (by decide +kernel)
private theorem Edge15_6Part12L : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part12LL Edge15_6Part12LR (by decide +kernel)
private theorem Edge15_6Part12RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12RLLL Edge15_6Part12RLLR (by decide +kernel)
private theorem Edge15_6Part12RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12RLRL Edge15_6Part12RLRR (by decide +kernel)
private theorem Edge15_6Part12RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part12RLL Edge15_6Part12RLR (by decide +kernel)
private theorem Edge15_6Part12RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12RRLL Edge15_6Part12RRLR (by decide +kernel)
private theorem Edge15_6Part12RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part12RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part12RRRL Edge15_6Part12RRRR (by decide +kernel)
private theorem Edge15_6Part12RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part12RRL Edge15_6Part12RRR (by decide +kernel)
private theorem Edge15_6Part12R : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part12RL Edge15_6Part12RR (by decide +kernel)
theorem Edge15_6Part12 : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_6)))) Edge15_6Part12L Edge15_6Part12R (by decide +kernel)
#print axioms Edge15_6Part12

end
end RectangleAudit.Double
