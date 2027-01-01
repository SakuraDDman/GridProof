import MemoTight
import MemoDB17
import Phase17_21
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_21L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_21) last17_2 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_21R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_21) last17_2 = true := Rapid.tight_ok (by decide +kernel)
theorem Edge17_21 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_21 last17_2 = true := Rapid.split3 Phase17_21 Edge17_21L Edge17_21R (by decide +kernel)
#print axioms Edge17_21

end
end RectangleAudit.Double
