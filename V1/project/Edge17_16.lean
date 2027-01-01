import MemoTight
import MemoDB17
import Phase17_16
import Phase17_17
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_16LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_16)) Phase17_17 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_16LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_16)) Phase17_17 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_16L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_16) Phase17_17 = true := Rapid.split3 (lhsC Phase17_16) Edge17_16LL Edge17_16LR (by decide +kernel)
private theorem Edge17_16RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_16)) Phase17_17 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_16RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_16)) Phase17_17 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_16R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_16) Phase17_17 = true := Rapid.split3 (rhsC Phase17_16) Edge17_16RL Edge17_16RR (by decide +kernel)
theorem Edge17_16 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_16 Phase17_17 = true := Rapid.split3 Phase17_16 Edge17_16L Edge17_16R (by decide +kernel)
#print axioms Edge17_16

end
end RectangleAudit.Double
