import Transition
import DataClosed1
import DataClosed2
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass1 : check 15 1 d1 d2 = true := by decide +kernel
#print axioms pass1
end Pack.Closed
