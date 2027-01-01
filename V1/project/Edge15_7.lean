import Phase15_7
import Phase15_8
import Edge15_7Part0
import Edge15_7Part1
import Edge15_7Part2
import Edge15_7Part3
import Edge15_7Part4
import Edge15_7Part5
import Edge15_7Part6
import Edge15_7Part7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7LL : passLayer 15 12254 (lhsC (lhsC Phase15_7)) Phase15_8 = true := pass3 (lhsC (lhsC Phase15_7)) Edge15_7Part0 Edge15_7Part1 (by decide +kernel)
private theorem Edge15_7LR : passLayer 15 12254 (rhsC (lhsC Phase15_7)) Phase15_8 = true := pass3 (rhsC (lhsC Phase15_7)) Edge15_7Part2 Edge15_7Part3 (by decide +kernel)
private theorem Edge15_7L : passLayer 15 12254 (lhsC Phase15_7) Phase15_8 = true := pass3 (lhsC Phase15_7) Edge15_7LL Edge15_7LR (by decide +kernel)
private theorem Edge15_7RL : passLayer 15 12254 (lhsC (rhsC Phase15_7)) Phase15_8 = true := pass3 (lhsC (rhsC Phase15_7)) Edge15_7Part4 Edge15_7Part5 (by decide +kernel)
private theorem Edge15_7RR : passLayer 15 12254 (rhsC (rhsC Phase15_7)) Phase15_8 = true := pass3 (rhsC (rhsC Phase15_7)) Edge15_7Part6 Edge15_7Part7 (by decide +kernel)
private theorem Edge15_7R : passLayer 15 12254 (rhsC Phase15_7) Phase15_8 = true := pass3 (rhsC Phase15_7) Edge15_7RL Edge15_7RR (by decide +kernel)
theorem Edge15_7 : passLayer 15 12254 Phase15_7 Phase15_8 = true := pass3 Phase15_7 Edge15_7L Edge15_7R (by decide +kernel)
#print axioms Edge15_7

end
end RectangleAudit.Double
