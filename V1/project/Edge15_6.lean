import Phase15_6
import Phase15_7
import Edge15_6Part0
import Edge15_6Part1
import Edge15_6Part2
import Edge15_6Part3
import Edge15_6Part4
import Edge15_6Part5
import Edge15_6Part6
import Edge15_6Part7
import Edge15_6Part8
import Edge15_6Part9
import Edge15_6Part10
import Edge15_6Part11
import Edge15_6Part12
import Edge15_6Part13
import Edge15_6Part14
import Edge15_6Part15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_6))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC Phase15_6))) Edge15_6Part0 Edge15_6Part1 (by decide +kernel)
private theorem Edge15_6LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_6))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC Phase15_6))) Edge15_6Part2 Edge15_6Part3 (by decide +kernel)
private theorem Edge15_6LL : passLayer 15 12254 (lhsC (lhsC Phase15_6)) Phase15_7 = true := pass3 (lhsC (lhsC Phase15_6)) Edge15_6LLL Edge15_6LLR (by decide +kernel)
private theorem Edge15_6LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_6))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC Phase15_6))) Edge15_6Part4 Edge15_6Part5 (by decide +kernel)
private theorem Edge15_6LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_6))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC Phase15_6))) Edge15_6Part6 Edge15_6Part7 (by decide +kernel)
private theorem Edge15_6LR : passLayer 15 12254 (rhsC (lhsC Phase15_6)) Phase15_7 = true := pass3 (rhsC (lhsC Phase15_6)) Edge15_6LRL Edge15_6LRR (by decide +kernel)
private theorem Edge15_6L : passLayer 15 12254 (lhsC Phase15_6) Phase15_7 = true := pass3 (lhsC Phase15_6) Edge15_6LL Edge15_6LR (by decide +kernel)
private theorem Edge15_6RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_6))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC Phase15_6))) Edge15_6Part8 Edge15_6Part9 (by decide +kernel)
private theorem Edge15_6RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_6))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC Phase15_6))) Edge15_6Part10 Edge15_6Part11 (by decide +kernel)
private theorem Edge15_6RL : passLayer 15 12254 (lhsC (rhsC Phase15_6)) Phase15_7 = true := pass3 (lhsC (rhsC Phase15_6)) Edge15_6RLL Edge15_6RLR (by decide +kernel)
private theorem Edge15_6RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_6))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC Phase15_6))) Edge15_6Part12 Edge15_6Part13 (by decide +kernel)
private theorem Edge15_6RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_6))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC Phase15_6))) Edge15_6Part14 Edge15_6Part15 (by decide +kernel)
private theorem Edge15_6RR : passLayer 15 12254 (rhsC (rhsC Phase15_6)) Phase15_7 = true := pass3 (rhsC (rhsC Phase15_6)) Edge15_6RRL Edge15_6RRR (by decide +kernel)
private theorem Edge15_6R : passLayer 15 12254 (rhsC Phase15_6) Phase15_7 = true := pass3 (rhsC Phase15_6) Edge15_6RL Edge15_6RR (by decide +kernel)
theorem Edge15_6 : passLayer 15 12254 Phase15_6 Phase15_7 = true := pass3 Phase15_6 Edge15_6L Edge15_6R (by decide +kernel)
#print axioms Edge15_6

end
end RectangleAudit.Double
