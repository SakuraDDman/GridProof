import Wide
import WideData6
import WideData7
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass6 : check 6 d6 d7 = true := by decide +kernel
#print axioms pass6
end Pack.Wide
