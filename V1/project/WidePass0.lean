import Wide
import WideData0
import WideData1
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass0 : check 0 d0 d1 = true := by decide +kernel
#print axioms pass0
end Pack.Wide
