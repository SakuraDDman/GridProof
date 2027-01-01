import Band13
import Band13Data0
import Band13Data1
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass0 : check 0 d0 d1 = true := by decide +kernel
#print axioms pass0
end Pack.Band13
