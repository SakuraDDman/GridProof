import MemoTight
import MemoDB17
import Phase17_18
import Phase17_19
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_18L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_18) Phase17_19 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_18R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_18) Phase17_19 = true := Rapid.tight_ok (by decide +kernel)
theorem Edge17_18 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_18 Phase17_19 = true := Rapid.split3 Phase17_18 Edge17_18L Edge17_18R (by decide +kernel)
#print axioms Edge17_18

end
end RectangleAudit.Double
