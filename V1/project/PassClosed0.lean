import Transition
import DataClosed0
import DataClosed1
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass0 : check 15 0 d0 d1 = true := by decide +kernel
#print axioms pass0
end Pack.Closed
