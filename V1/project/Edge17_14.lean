import MemoTight
import MemoDB17
import Phase17_14
import Phase17_15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_14LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_14)) Phase17_15 = true := Rapid.split3 (lhsC (lhsC Phase17_14)) Edge17_14LLL Edge17_14LLR (by decide +kernel)
private theorem Edge17_14LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_14)) Phase17_15 = true := Rapid.split3 (rhsC (lhsC Phase17_14)) Edge17_14LRL Edge17_14LRR (by decide +kernel)
private theorem Edge17_14L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_14) Phase17_15 = true := Rapid.split3 (lhsC Phase17_14) Edge17_14LL Edge17_14LR (by decide +kernel)
private theorem Edge17_14RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_14)) Phase17_15 = true := Rapid.split3 (lhsC (rhsC Phase17_14)) Edge17_14RLL Edge17_14RLR (by decide +kernel)
private theorem Edge17_14RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_14))) Phase17_15 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_14RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_14)) Phase17_15 = true := Rapid.split3 (rhsC (rhsC Phase17_14)) Edge17_14RRL Edge17_14RRR (by decide +kernel)
private theorem Edge17_14R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_14) Phase17_15 = true := Rapid.split3 (rhsC Phase17_14) Edge17_14RL Edge17_14RR (by decide +kernel)
theorem Edge17_14 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_14 Phase17_15 = true := Rapid.split3 Phase17_14 Edge17_14L Edge17_14R (by decide +kernel)
#print axioms Edge17_14

end
end RectangleAudit.Double
