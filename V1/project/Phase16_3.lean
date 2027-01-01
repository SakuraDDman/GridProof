import SharedStart
import Phase16_3B0
import Phase16_3B1
import Phase16_3B2
import Phase16_3B3
import Phase16_3B4
import Phase16_3B5
import Phase16_3B6
import Phase16_3B7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase16_3_t0 : Catalog := (.node 7660754019153765 12003 Phase16_3B0 Phase16_3B1)
def Phase16_3_t1 : Catalog := (.node 19778354819195335 11192 Phase16_3B2 Phase16_3B3)
def Phase16_3_t2 : Catalog := (.node 7678228134120055 12325 Phase16_3_t0 Phase16_3_t1)
def Phase16_3_t3 : Catalog := (.node 35291196062246641 12298 Phase16_3B4 Phase16_3B5)
def Phase16_3_t4 : Catalog := (.node 68969653657634255 12272 Phase16_3B6 Phase16_3B7)
def Phase16_3_t5 : Catalog := (.node 53807296857463696 12472 Phase16_3_t3 Phase16_3_t4)
def Phase16_3_t6 : Catalog := (.node 23053122557904561 12391 Phase16_3_t2 Phase16_3_t5)
def Phase16_3 : Catalog := Phase16_3_t6

end
end RectangleAudit.Double
