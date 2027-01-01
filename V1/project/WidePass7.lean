import Wide
import WideData7
import WideData8
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Wide
theorem pass7 : check 7 d7 d8 = true := by decide +kernel
#print axioms pass7
end Pack.Wide
