import Phase15_12
import Phase15_13
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_12LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_12))) Phase15_13 = true := pass3 (lhsC (lhsC (lhsC Phase15_12))) Edge15_12LLLL Edge15_12LLLR (by decide +kernel)
private theorem Edge15_12LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_12))) Phase15_13 = true := pass3 (rhsC (lhsC (lhsC Phase15_12))) Edge15_12LLRL Edge15_12LLRR (by decide +kernel)
private theorem Edge15_12LL : passLayer 15 12254 (lhsC (lhsC Phase15_12)) Phase15_13 = true := pass3 (lhsC (lhsC Phase15_12)) Edge15_12LLL Edge15_12LLR (by decide +kernel)
private theorem Edge15_12LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_12))) Phase15_13 = true := pass3 (lhsC (rhsC (lhsC Phase15_12))) Edge15_12LRLL Edge15_12LRLR (by decide +kernel)
private theorem Edge15_12LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_12))) Phase15_13 = true := pass3 (rhsC (rhsC (lhsC Phase15_12))) Edge15_12LRRL Edge15_12LRRR (by decide +kernel)
private theorem Edge15_12LR : passLayer 15 12254 (rhsC (lhsC Phase15_12)) Phase15_13 = true := pass3 (rhsC (lhsC Phase15_12)) Edge15_12LRL Edge15_12LRR (by decide +kernel)
private theorem Edge15_12L : passLayer 15 12254 (lhsC Phase15_12) Phase15_13 = true := pass3 (lhsC Phase15_12) Edge15_12LL Edge15_12LR (by decide +kernel)
private theorem Edge15_12RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_12))) Phase15_13 = true := pass3 (lhsC (lhsC (rhsC Phase15_12))) Edge15_12RLLL Edge15_12RLLR (by decide +kernel)
private theorem Edge15_12RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_12))) Phase15_13 = true := pass3 (rhsC (lhsC (rhsC Phase15_12))) Edge15_12RLRL Edge15_12RLRR (by decide +kernel)
private theorem Edge15_12RL : passLayer 15 12254 (lhsC (rhsC Phase15_12)) Phase15_13 = true := pass3 (lhsC (rhsC Phase15_12)) Edge15_12RLL Edge15_12RLR (by decide +kernel)
private theorem Edge15_12RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_12))) Phase15_13 = true := pass3 (lhsC (rhsC (rhsC Phase15_12))) Edge15_12RRLL Edge15_12RRLR (by decide +kernel)
private theorem Edge15_12RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_12)))) Phase15_13 = true := by decide +kernel
private theorem Edge15_12RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_12))) Phase15_13 = true := pass3 (rhsC (rhsC (rhsC Phase15_12))) Edge15_12RRRL Edge15_12RRRR (by decide +kernel)
private theorem Edge15_12RR : passLayer 15 12254 (rhsC (rhsC Phase15_12)) Phase15_13 = true := pass3 (rhsC (rhsC Phase15_12)) Edge15_12RRL Edge15_12RRR (by decide +kernel)
private theorem Edge15_12R : passLayer 15 12254 (rhsC Phase15_12) Phase15_13 = true := pass3 (rhsC Phase15_12) Edge15_12RL Edge15_12RR (by decide +kernel)
theorem Edge15_12 : passLayer 15 12254 Phase15_12 Phase15_13 = true := pass3 Phase15_12 Edge15_12L Edge15_12R (by decide +kernel)
#print axioms Edge15_12

end
end RectangleAudit.Double
