import Wide
import WideData2
import WideData3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass2 : check 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Wide
