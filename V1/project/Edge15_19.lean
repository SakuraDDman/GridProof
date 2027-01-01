import Phase15_19
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_19LL : passLayer 15 12254 (lhsC (lhsC Phase15_19)) last15_0 = true := by decide +kernel
private theorem Edge15_19LR : passLayer 15 12254 (rhsC (lhsC Phase15_19)) last15_0 = true := by decide +kernel
private theorem Edge15_19L : passLayer 15 12254 (lhsC Phase15_19) last15_0 = true := pass3 (lhsC Phase15_19) Edge15_19LL Edge15_19LR (by decide +kernel)
private theorem Edge15_19R : passLayer 15 12254 (rhsC Phase15_19) last15_0 = true := by decide +kernel
theorem Edge15_19 : passLayer 15 12254 Phase15_19 last15_0 = true := pass3 Phase15_19 Edge15_19L Edge15_19R (by decide +kernel)
#print axioms Edge15_19

end
end RectangleAudit.Double
