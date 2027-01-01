import Transition
import DataOrd4
import DataOrd5
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass4 : check 17 4 d4 d5 = true := by decide +kernel
#print axioms pass4
end Pack.Ord
