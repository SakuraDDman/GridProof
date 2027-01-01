import Transition
import DataOrd7
import DataOrd8
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Ord
theorem pass7 : check 17 7 d7 d8 = true := by decide +kernel
#print axioms pass7
end Pack.Ord
