import Wide
import WideData5
import WideData6
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass5 : check 5 d5 d6 = true := by decide +kernel
#print axioms pass5
end Pack.Wide
