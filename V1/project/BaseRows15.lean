import MemoFastBase
import Phase15_0
import MemoSeed15
import BaseRows15Part0
import BaseRows15Part1
import BaseRows15Part2
import BaseRows15Part3
import BaseRows15Part4
import BaseRows15Part5
import BaseRows15Part6
import BaseRows15Part7
import BaseRows15Part8
import BaseRows15Part9
import BaseRows15Part10
import BaseRows15Part11
import BaseRows15Part12
import BaseRows15Part13
import BaseRows15Part14
import BaseRows15Part15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem BaseRows15LLL : (lhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (lhsC (lhsC catalog17))) BaseRows15Part0 BaseRows15Part1 (by decide +kernel)
private theorem BaseRows15LLR : (rhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (lhsC (lhsC catalog17))) BaseRows15Part2 BaseRows15Part3 (by decide +kernel)
private theorem BaseRows15LL : (lhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (lhsC catalog17)) BaseRows15LLL BaseRows15LLR (by decide +kernel)
private theorem BaseRows15LRL : (lhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (rhsC (lhsC catalog17))) BaseRows15Part4 BaseRows15Part5 (by decide +kernel)
private theorem BaseRows15LRR : (rhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (rhsC (lhsC catalog17))) BaseRows15Part6 BaseRows15Part7 (by decide +kernel)
private theorem BaseRows15LR : (rhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (lhsC catalog17)) BaseRows15LRL BaseRows15LRR (by decide +kernel)
private theorem BaseRows15L : (lhsC catalog17).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC catalog17) BaseRows15LL BaseRows15LR (by decide +kernel)
private theorem BaseRows15RLL : (lhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (lhsC (rhsC catalog17))) BaseRows15Part8 BaseRows15Part9 (by decide +kernel)
private theorem BaseRows15RLR : (rhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (lhsC (rhsC catalog17))) BaseRows15Part10 BaseRows15Part11 (by decide +kernel)
private theorem BaseRows15RL : (lhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (rhsC catalog17)) BaseRows15RLL BaseRows15RLR (by decide +kernel)
private theorem BaseRows15RRL : (lhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (lhsC (rhsC (rhsC catalog17))) BaseRows15Part12 BaseRows15Part13 (by decide +kernel)
private theorem BaseRows15RRR : (rhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (rhsC (rhsC catalog17))) BaseRows15Part14 BaseRows15Part15 (by decide +kernel)
private theorem BaseRows15RR : (rhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC (rhsC catalog17)) BaseRows15RRL BaseRows15RRR (by decide +kernel)
private theorem BaseRows15R : (rhsC catalog17).all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 (rhsC catalog17) BaseRows15RL BaseRows15RR (by decide +kernel)
theorem BaseRows15 : catalog17.all (fun w => Rapid.cheapRow 15 12254 SeedBank15 Phase15_0 (seedState w)) = true := all3 catalog17 BaseRows15L BaseRows15R (by decide +kernel)
#print axioms BaseRows15

end
end RectangleAudit.Double
