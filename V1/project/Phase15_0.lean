import SharedStart
import Phase15_0B0
import Phase15_0B1
import Phase15_0B2
import Phase15_0B3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase15_0_t0 : Catalog := (.node 23623294492669838 11813 Phase15_0B0 Phase15_0B1)
def Phase15_0_t1 : Catalog := (.node 63230873262375762 12159 Phase15_0B2 Phase15_0B3)
def Phase15_0_t2 : Catalog := (.node 35716640977700348 12120 Phase15_0_t0 Phase15_0_t1)
def Phase15_0 : Catalog := Phase15_0_t2

end
end RectangleAudit.Double
