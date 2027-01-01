import Transition
import DataClosed2
import DataClosed3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass2 : check 15 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Closed
