import Transition
import DataClosed6
import DataClosed7
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass6 : check 15 6 d6 d7 = true := by decide +kernel
#print axioms pass6
end Pack.Closed
