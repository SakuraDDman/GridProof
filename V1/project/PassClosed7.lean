import Transition
import DataClosed7
import DataClosed8
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass7 : check 15 7 d7 d8 = true := by decide +kernel
#print axioms pass7
end Pack.Closed
