import SharedStart
import Phase16_2B0
import Phase16_2B1
import Phase16_2B2
import Phase16_2B3
import Phase16_2B4
import Phase16_2B5
import Phase16_2B6
import Phase16_2B7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase16_2_t0 : Catalog := (.node 6385234934278264 11996 Phase16_2B0 Phase16_2B1)
def Phase16_2_t1 : Catalog := (.node 19418066405511349 12140 Phase16_2B2 Phase16_2B3)
def Phase16_2_t2 : Catalog := (.node 17927871614941614 12030 Phase16_2_t0 Phase16_2_t1)
def Phase16_2_t3 : Catalog := (.node 52372855214416975 12261 Phase16_2B4 Phase16_2B5)
def Phase16_2_t4 : Catalog := (.node 63138798005511406 12431 Phase16_2B6 Phase16_2B7)
def Phase16_2_t5 : Catalog := (.node 53853087605340982 11969 Phase16_2_t3 Phase16_2_t4)
def Phase16_2_t6 : Catalog := (.node 52364956859057778 12400 Phase16_2_t2 Phase16_2_t5)
def Phase16_2 : Catalog := Phase16_2_t6

end
end RectangleAudit.Double
