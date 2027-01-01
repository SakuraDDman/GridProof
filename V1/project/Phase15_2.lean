import SharedStart
import Phase15_2B0
import Phase15_2B1
import Phase15_2B2
import Phase15_2B3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase15_2_t0 : Catalog := (.node 7875932845194385 12128 Phase15_2B0 Phase15_2B1)
def Phase15_2_t1 : Catalog := (.node 53853087731292201 11410 Phase15_2B2 Phase15_2B3)
def Phase15_2_t2 : Catalog := (.node 52090002443775813 12233 Phase15_2_t0 Phase15_2_t1)
def Phase15_2 : Catalog := Phase15_2_t2

end
end RectangleAudit.Double
