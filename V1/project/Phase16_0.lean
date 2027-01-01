import SharedStart
import Phase16_0B0
import Phase16_0B1
import Phase16_0B2
import Phase16_0B3
import Phase16_0B4
import Phase16_0B5
import Phase16_0B6
import Phase16_0B7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase16_0_t0 : Catalog := (.node 23604768889286482 12134 Phase16_0B0 Phase16_0B1)
def Phase16_0_t1 : Catalog := (.node 24951067262376324 12193 Phase16_0B2 Phase16_0B3)
def Phase16_0_t2 : Catalog := (.node 23623219343728215 12031 Phase16_0_t0 Phase16_0_t1)
def Phase16_0_t3 : Catalog := (.node 57482277859009437 12293 Phase16_0B4 Phase16_0B5)
def Phase16_0_t4 : Catalog := (.node 69752481662749515 12156 Phase16_0B6 Phase16_0B7)
def Phase16_0_t5 : Catalog := (.node 63214899259016530 12241 Phase16_0_t3 Phase16_0_t4)
def Phase16_0_t6 : Catalog := (.node 35716640974380935 12209 Phase16_0_t2 Phase16_0_t5)
def Phase16_0 : Catalog := Phase16_0_t6

end
end RectangleAudit.Double
