import Transition
import DataOrd1
import DataOrd2
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass1 : check 17 1 d1 d2 = true := by decide +kernel
#print axioms pass1
end Pack.Ord
