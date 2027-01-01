import Phase15_18
import Phase15_19
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_18L : passLayer 15 12254 (lhsC Phase15_18) Phase15_19 = true := by decide +kernel
private theorem Edge15_18R : passLayer 15 12254 (rhsC Phase15_18) Phase15_19 = true := by decide +kernel
theorem Edge15_18 : passLayer 15 12254 Phase15_18 Phase15_19 = true := pass3 Phase15_18 Edge15_18L Edge15_18R (by decide +kernel)
#print axioms Edge15_18

end
end RectangleAudit.Double
