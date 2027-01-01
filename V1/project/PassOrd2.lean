import Transition
import DataOrd2
import DataOrd3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass2 : check 17 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Ord
