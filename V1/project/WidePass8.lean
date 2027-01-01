import Wide
import WideData8
import WideData9
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass8 : check 8 d8 d9 = true := by decide +kernel
#print axioms pass8
end Pack.Wide
