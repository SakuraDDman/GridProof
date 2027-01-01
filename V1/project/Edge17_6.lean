import MemoTight
import Edge17_6Batch0
import Edge17_6Batch1
import Edge17_6Batch2
import Edge17_6Batch3
import MemoDB17
import Phase17_6
import Phase17_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_6LLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC Phase17_6)))) Edge17_6Part0 Edge17_6Part1 (by decide +kernel)
private theorem Edge17_6LLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC Phase17_6)))) Edge17_6Part2 Edge17_6Part3 (by decide +kernel)
private theorem Edge17_6LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_6))) Edge17_6LLLL Edge17_6LLLR (by decide +kernel)
private theorem Edge17_6LLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC Phase17_6)))) Edge17_6Part4 Edge17_6Part5 (by decide +kernel)
private theorem Edge17_6LLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC Phase17_6)))) Edge17_6Part6 Edge17_6Part7 (by decide +kernel)
private theorem Edge17_6LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_6))) Edge17_6LLRL Edge17_6LLRR (by decide +kernel)
private theorem Edge17_6LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_6)) Phase17_7 = true := Rapid.split3 (lhsC (lhsC Phase17_6)) Edge17_6LLL Edge17_6LLR (by decide +kernel)
private theorem Edge17_6LRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC Phase17_6)))) Edge17_6Part8 Edge17_6Part9 (by decide +kernel)
private theorem Edge17_6LRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC Phase17_6)))) Edge17_6Part10 Edge17_6Part11 (by decide +kernel)
private theorem Edge17_6LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_6))) Edge17_6LRLL Edge17_6LRLR (by decide +kernel)
private theorem Edge17_6LRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC Phase17_6)))) Edge17_6Part12 Edge17_6Part13 (by decide +kernel)
private theorem Edge17_6LRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC Phase17_6)))) Edge17_6Part14 Edge17_6Part15 (by decide +kernel)
private theorem Edge17_6LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_6))) Edge17_6LRRL Edge17_6LRRR (by decide +kernel)
private theorem Edge17_6LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_6)) Phase17_7 = true := Rapid.split3 (rhsC (lhsC Phase17_6)) Edge17_6LRL Edge17_6LRR (by decide +kernel)
private theorem Edge17_6L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_6) Phase17_7 = true := Rapid.split3 (lhsC Phase17_6) Edge17_6LL Edge17_6LR (by decide +kernel)
private theorem Edge17_6RLLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC Phase17_6)))) Edge17_6Part16 Edge17_6Part17 (by decide +kernel)
private theorem Edge17_6RLLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC Phase17_6)))) Edge17_6Part18 Edge17_6Part19 (by decide +kernel)
private theorem Edge17_6RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_6))) Edge17_6RLLL Edge17_6RLLR (by decide +kernel)
private theorem Edge17_6RLRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC Phase17_6)))) Edge17_6Part20 Edge17_6Part21 (by decide +kernel)
private theorem Edge17_6RLRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC Phase17_6)))) Edge17_6Part22 Edge17_6Part23 (by decide +kernel)
private theorem Edge17_6RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_6))) Edge17_6RLRL Edge17_6RLRR (by decide +kernel)
private theorem Edge17_6RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_6)) Phase17_7 = true := Rapid.split3 (lhsC (rhsC Phase17_6)) Edge17_6RLL Edge17_6RLR (by decide +kernel)
private theorem Edge17_6RRLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC Phase17_6)))) Edge17_6Part24 Edge17_6Part25 (by decide +kernel)
private theorem Edge17_6RRLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC Phase17_6)))) Edge17_6Part26 Edge17_6Part27 (by decide +kernel)
private theorem Edge17_6RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_6))) Edge17_6RRLL Edge17_6RRLR (by decide +kernel)
private theorem Edge17_6RRRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC Phase17_6)))) Edge17_6Part28 Edge17_6Part29 (by decide +kernel)
private theorem Edge17_6RRRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC Phase17_6)))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC Phase17_6)))) Edge17_6Part30 Edge17_6Part31 (by decide +kernel)
private theorem Edge17_6RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_6))) Phase17_7 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_6))) Edge17_6RRRL Edge17_6RRRR (by decide +kernel)
private theorem Edge17_6RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_6)) Phase17_7 = true := Rapid.split3 (rhsC (rhsC Phase17_6)) Edge17_6RRL Edge17_6RRR (by decide +kernel)
private theorem Edge17_6R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_6) Phase17_7 = true := Rapid.split3 (rhsC Phase17_6) Edge17_6RL Edge17_6RR (by decide +kernel)
theorem Edge17_6 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_6 Phase17_7 = true := Rapid.split3 Phase17_6 Edge17_6L Edge17_6R (by decide +kernel)
#print axioms Edge17_6

end
end RectangleAudit.Double
