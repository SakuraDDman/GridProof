import MemoFastBase
import Phase17_0
import MemoSeed17
import BaseRows17Part0
import BaseRows17Part1
import BaseRows17Part2
import BaseRows17Part3
import BaseRows17Part4
import BaseRows17Part5
import BaseRows17Part6
import BaseRows17Part7
import BaseRows17Part8
import BaseRows17Part9
import BaseRows17Part10
import BaseRows17Part11
import BaseRows17Part12
import BaseRows17Part13
import BaseRows17Part14
import BaseRows17Part15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem BaseRows17LLL : (lhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (lhsC (lhsC catalog17))) BaseRows17Part0 BaseRows17Part1 (by decide +kernel)
private theorem BaseRows17LLR : (rhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (lhsC (lhsC catalog17))) BaseRows17Part2 BaseRows17Part3 (by decide +kernel)
private theorem BaseRows17LL : (lhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (lhsC catalog17)) BaseRows17LLL BaseRows17LLR (by decide +kernel)
private theorem BaseRows17LRL : (lhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (rhsC (lhsC catalog17))) BaseRows17Part4 BaseRows17Part5 (by decide +kernel)
private theorem BaseRows17LRR : (rhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (rhsC (lhsC catalog17))) BaseRows17Part6 BaseRows17Part7 (by decide +kernel)
private theorem BaseRows17LR : (rhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (lhsC catalog17)) BaseRows17LRL BaseRows17LRR (by decide +kernel)
private theorem BaseRows17L : (lhsC catalog17).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC catalog17) BaseRows17LL BaseRows17LR (by decide +kernel)
private theorem BaseRows17RLL : (lhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (lhsC (rhsC catalog17))) BaseRows17Part8 BaseRows17Part9 (by decide +kernel)
private theorem BaseRows17RLR : (rhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (lhsC (rhsC catalog17))) BaseRows17Part10 BaseRows17Part11 (by decide +kernel)
private theorem BaseRows17RL : (lhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (rhsC catalog17)) BaseRows17RLL BaseRows17RLR (by decide +kernel)
private theorem BaseRows17RRL : (lhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (lhsC (rhsC (rhsC catalog17))) BaseRows17Part12 BaseRows17Part13 (by decide +kernel)
private theorem BaseRows17RRR : (rhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (rhsC (rhsC catalog17))) BaseRows17Part14 BaseRows17Part15 (by decide +kernel)
private theorem BaseRows17RR : (rhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC (rhsC catalog17)) BaseRows17RRL BaseRows17RRR (by decide +kernel)
private theorem BaseRows17R : (rhsC catalog17).all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 (rhsC catalog17) BaseRows17RL BaseRows17RR (by decide +kernel)
theorem BaseRows17 : catalog17.all (fun w => Rapid.cheapRow 17 12854 SeedBank17 Phase17_0 (seedState w)) = true := all3 catalog17 BaseRows17L BaseRows17R (by decide +kernel)
#print axioms BaseRows17

end
end RectangleAudit.Double
