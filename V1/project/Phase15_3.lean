import SharedStart
import Phase15_3B0
import Phase15_3B1
import Phase15_3B2
import Phase15_3B3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase15_3_t0 : Catalog := (.node 7678220448400510 11817 Phase15_3B0 Phase15_3B1)
def Phase15_3_t1 : Catalog := (.node 53807209244819677 12145 Phase15_3B2 Phase15_3B3)
def Phase15_3_t2 : Catalog := (.node 23037113773807617 12189 Phase15_3_t0 Phase15_3_t1)
def Phase15_3 : Catalog := Phase15_3_t2

end
end RectangleAudit.Double
