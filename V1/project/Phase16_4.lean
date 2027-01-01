import SharedStart
import Phase16_4B0
import Phase16_4B1
import Phase16_4B2
import Phase16_4B3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase16_4_t0 : Catalog := (.node 22992469772744661 12285 Phase16_4B0 Phase16_4B1)
def Phase16_4_t1 : Catalog := (.node 58057399257638413 12411 Phase16_4B2 Phase16_4B3)
def Phase16_4_t2 : Catalog := (.node 52091823657638551 12481 Phase16_4_t0 Phase16_4_t1)
def Phase16_4 : Catalog := Phase16_4_t2

end
end RectangleAudit.Double
