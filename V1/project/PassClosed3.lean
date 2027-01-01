import Transition
import DataClosed3
import DataClosed4
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass3 : check 15 3 d3 d4 = true := by decide +kernel
#print axioms pass3
end Pack.Closed
