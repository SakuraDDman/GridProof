import MemoTight
import MemoDB17
import Phase17_15
import Phase17_16
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_15LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_15)) Phase17_16 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_15LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_15)) Phase17_16 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_15L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_15) Phase17_16 = true := Rapid.split3 (lhsC Phase17_15) Edge17_15LL Edge17_15LR (by decide +kernel)
private theorem Edge17_15RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_15)) Phase17_16 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_15RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_15)) Phase17_16 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_15R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_15) Phase17_16 = true := Rapid.split3 (rhsC Phase17_15) Edge17_15RL Edge17_15RR (by decide +kernel)
theorem Edge17_15 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_15 Phase17_16 = true := Rapid.split3 Phase17_15 Edge17_15L Edge17_15R (by decide +kernel)
#print axioms Edge17_15

end
end RectangleAudit.Double
