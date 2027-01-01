import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part14LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14LLLL Edge15_6Part14LLLR (by decide +kernel)
private theorem Edge15_6Part14LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14LLRL Edge15_6Part14LLRR (by decide +kernel)
private theorem Edge15_6Part14LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part14LLL Edge15_6Part14LLR (by decide +kernel)
private theorem Edge15_6Part14LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14LRLL Edge15_6Part14LRLR (by decide +kernel)
private theorem Edge15_6Part14LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14LRRL Edge15_6Part14LRRR (by decide +kernel)
private theorem Edge15_6Part14LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part14LRL Edge15_6Part14LRR (by decide +kernel)
private theorem Edge15_6Part14L : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part14LL Edge15_6Part14LR (by decide +kernel)
private theorem Edge15_6Part14RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14RLLL Edge15_6Part14RLLR (by decide +kernel)
private theorem Edge15_6Part14RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14RLRL Edge15_6Part14RLRR (by decide +kernel)
private theorem Edge15_6Part14RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part14RLL Edge15_6Part14RLR (by decide +kernel)
private theorem Edge15_6Part14RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14RRLL Edge15_6Part14RRLR (by decide +kernel)
private theorem Edge15_6Part14RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part14RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part14RRRL Edge15_6Part14RRRR (by decide +kernel)
private theorem Edge15_6Part14RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part14RRL Edge15_6Part14RRR (by decide +kernel)
private theorem Edge15_6Part14R : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part14RL Edge15_6Part14RR (by decide +kernel)
theorem Edge15_6Part14 : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_6)))) Edge15_6Part14L Edge15_6Part14R (by decide +kernel)
#print axioms Edge15_6Part14

end
end RectangleAudit.Double
