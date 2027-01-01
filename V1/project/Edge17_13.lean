import MemoTight
import MemoDB17
import Phase17_13
import Phase17_14
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_13LLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_13))) Edge17_13LLLL Edge17_13LLLR (by decide +kernel)
private theorem Edge17_13LLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_13))) Edge17_13LLRL Edge17_13LLRR (by decide +kernel)
private theorem Edge17_13LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_13)) Phase17_14 = true := Rapid.split3 (lhsC (lhsC Phase17_13)) Edge17_13LLL Edge17_13LLR (by decide +kernel)
private theorem Edge17_13LRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_13))) Edge17_13LRLL Edge17_13LRLR (by decide +kernel)
private theorem Edge17_13LRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_13))) Edge17_13LRRL Edge17_13LRRR (by decide +kernel)
private theorem Edge17_13LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_13)) Phase17_14 = true := Rapid.split3 (rhsC (lhsC Phase17_13)) Edge17_13LRL Edge17_13LRR (by decide +kernel)
private theorem Edge17_13L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_13) Phase17_14 = true := Rapid.split3 (lhsC Phase17_13) Edge17_13LL Edge17_13LR (by decide +kernel)
private theorem Edge17_13RLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_13))) Edge17_13RLLL Edge17_13RLLR (by decide +kernel)
private theorem Edge17_13RLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_13))) Edge17_13RLRL Edge17_13RLRR (by decide +kernel)
private theorem Edge17_13RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_13)) Phase17_14 = true := Rapid.split3 (lhsC (rhsC Phase17_13)) Edge17_13RLL Edge17_13RLR (by decide +kernel)
private theorem Edge17_13RRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_13))) Edge17_13RRLL Edge17_13RRLR (by decide +kernel)
private theorem Edge17_13RRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC Phase17_13)))) Phase17_14 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_13RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_13))) Phase17_14 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_13))) Edge17_13RRRL Edge17_13RRRR (by decide +kernel)
private theorem Edge17_13RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_13)) Phase17_14 = true := Rapid.split3 (rhsC (rhsC Phase17_13)) Edge17_13RRL Edge17_13RRR (by decide +kernel)
private theorem Edge17_13R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_13) Phase17_14 = true := Rapid.split3 (rhsC Phase17_13) Edge17_13RL Edge17_13RR (by decide +kernel)
theorem Edge17_13 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_13 Phase17_14 = true := Rapid.split3 Phase17_13 Edge17_13L Edge17_13R (by decide +kernel)
#print axioms Edge17_13

end
end RectangleAudit.Double
