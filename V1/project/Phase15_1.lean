import SharedStart
import Phase15_1B0
import Phase15_1B1
import Phase15_1B2
import Phase15_1B3
import Phase15_1B4
import Phase15_1B5
import Phase15_1B6
import Phase15_1B7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase15_1_t0 : Catalog := (.node 18069977372429752 11888 Phase15_1B0 Phase15_1B1)
def Phase15_1_t1 : Catalog := (.node 53600844143568048 11936 Phase15_1B2 Phase15_1B3)
def Phase15_1_t2 : Catalog := (.node 34681547372744662 11631 Phase15_1_t0 Phase15_1_t1)
def Phase15_1_t3 : Catalog := (.node 68953497772757961 11961 Phase15_1B4 Phase15_1B5)
def Phase15_1_t4 : Catalog := (.node 69166163330743246 12168 Phase15_1B6 Phase15_1B7)
def Phase15_1_t5 : Catalog := (.node 69096272972383801 11677 Phase15_1_t3 Phase15_1_t4)
def Phase15_1_t6 : Catalog := (.node 57474397334002117 11848 Phase15_1_t2 Phase15_1_t5)
def Phase15_1 : Catalog := Phase15_1_t6

end
end RectangleAudit.Double
