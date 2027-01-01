import Wide
import WideData3
import WideData4
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass3 : check 3 d3 d4 = true := by decide +kernel
#print axioms pass3
end Pack.Wide
