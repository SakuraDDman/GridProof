import Transition
import DataOrd6
import DataOrd7
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass6 : check 17 6 d6 d7 = true := by decide +kernel
#print axioms pass6
end Pack.Ord
