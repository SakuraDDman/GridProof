import Transition
import DataOrd9
import DataOrd0
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass9 : checkCycle 17 d0 d9 = true := by decide +kernel
#print axioms pass9
end Pack.Ord
