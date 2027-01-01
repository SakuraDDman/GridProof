import SharedStart
import Phase17_5B0
import Phase17_5B1
import Phase17_5B2
import Phase17_5B3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase17_5_t0 : Catalog := (.node 19273919219672312 12721 Phase17_5B0 Phase17_5B1)
def Phase17_5_t1 : Catalog := (.node 69161149257463672 12678 Phase17_5B2 Phase17_5B3)
def Phase17_5_t2 : Catalog := (.node 52365248457461754 12811 Phase17_5_t0 Phase17_5_t1)
def Phase17_5 : Catalog := Phase17_5_t2

end
end RectangleAudit.Double
