import MemoTight
import MemoDB17
import Phase17_10
import Phase17_11
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_10Part0LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_10))) Edge17_10Part0LLL Edge17_10Part0LLR (by decide +kernel)
private theorem Edge17_10Part0LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_10))) Edge17_10Part0LRL Edge17_10Part0LRR (by decide +kernel)
private theorem Edge17_10Part0L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_10)) Phase17_11 = true := Rapid.split3 (lhsC (lhsC Phase17_10)) Edge17_10Part0LL Edge17_10Part0LR (by decide +kernel)
private theorem Edge17_10Part0RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_10))) Edge17_10Part0RLL Edge17_10Part0RLR (by decide +kernel)
private theorem Edge17_10Part0RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part0RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_10))) Edge17_10Part0RRL Edge17_10Part0RRR (by decide +kernel)
private theorem Edge17_10Part0R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_10)) Phase17_11 = true := Rapid.split3 (rhsC (lhsC Phase17_10)) Edge17_10Part0RL Edge17_10Part0RR (by decide +kernel)
theorem Edge17_10Part0 : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_10) Phase17_11 = true := Rapid.split3 (lhsC Phase17_10) Edge17_10Part0L Edge17_10Part0R (by decide +kernel)
#print axioms Edge17_10Part0

private theorem Edge17_10Part1LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_10))) Edge17_10Part1LLL Edge17_10Part1LLR (by decide +kernel)
private theorem Edge17_10Part1LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_10))) Edge17_10Part1LRL Edge17_10Part1LRR (by decide +kernel)
private theorem Edge17_10Part1L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_10)) Phase17_11 = true := Rapid.split3 (lhsC (rhsC Phase17_10)) Edge17_10Part1LL Edge17_10Part1LR (by decide +kernel)
private theorem Edge17_10Part1RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_10))) Edge17_10Part1RLL Edge17_10Part1RLR (by decide +kernel)
private theorem Edge17_10Part1RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC Phase17_10)))) Phase17_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_10Part1RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_10))) Phase17_11 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_10))) Edge17_10Part1RRL Edge17_10Part1RRR (by decide +kernel)
private theorem Edge17_10Part1R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_10)) Phase17_11 = true := Rapid.split3 (rhsC (rhsC Phase17_10)) Edge17_10Part1RL Edge17_10Part1RR (by decide +kernel)
theorem Edge17_10Part1 : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_10) Phase17_11 = true := Rapid.split3 (rhsC Phase17_10) Edge17_10Part1L Edge17_10Part1R (by decide +kernel)
#print axioms Edge17_10Part1

end
end RectangleAudit.Double
