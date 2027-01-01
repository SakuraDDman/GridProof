import MemoTight
import MemoDB17
import Phase17_12
import Phase17_13
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_12LLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_12))) Edge17_12LLLL Edge17_12LLLR (by decide +kernel)
private theorem Edge17_12LLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_12))) Edge17_12LLRL Edge17_12LLRR (by decide +kernel)
private theorem Edge17_12LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_12)) Phase17_13 = true := Rapid.split3 (lhsC (lhsC Phase17_12)) Edge17_12LLL Edge17_12LLR (by decide +kernel)
private theorem Edge17_12LRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_12))) Edge17_12LRLL Edge17_12LRLR (by decide +kernel)
private theorem Edge17_12LRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_12))) Edge17_12LRRL Edge17_12LRRR (by decide +kernel)
private theorem Edge17_12LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_12)) Phase17_13 = true := Rapid.split3 (rhsC (lhsC Phase17_12)) Edge17_12LRL Edge17_12LRR (by decide +kernel)
private theorem Edge17_12L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_12) Phase17_13 = true := Rapid.split3 (lhsC Phase17_12) Edge17_12LL Edge17_12LR (by decide +kernel)
private theorem Edge17_12RLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_12))) Edge17_12RLLL Edge17_12RLLR (by decide +kernel)
private theorem Edge17_12RLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_12))) Edge17_12RLRL Edge17_12RLRR (by decide +kernel)
private theorem Edge17_12RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_12)) Phase17_13 = true := Rapid.split3 (lhsC (rhsC Phase17_12)) Edge17_12RLL Edge17_12RLR (by decide +kernel)
private theorem Edge17_12RRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_12))) Edge17_12RRLL Edge17_12RRLR (by decide +kernel)
private theorem Edge17_12RRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC Phase17_12)))) Phase17_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_12RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_12))) Phase17_13 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_12))) Edge17_12RRRL Edge17_12RRRR (by decide +kernel)
private theorem Edge17_12RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_12)) Phase17_13 = true := Rapid.split3 (rhsC (rhsC Phase17_12)) Edge17_12RRL Edge17_12RRR (by decide +kernel)
private theorem Edge17_12R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_12) Phase17_13 = true := Rapid.split3 (rhsC Phase17_12) Edge17_12RL Edge17_12RR (by decide +kernel)
theorem Edge17_12 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_12 Phase17_13 = true := Rapid.split3 Phase17_12 Edge17_12L Edge17_12R (by decide +kernel)
#print axioms Edge17_12

end
end RectangleAudit.Double
