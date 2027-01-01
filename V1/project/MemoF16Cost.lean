import MemoFinePiece
import MemoF16Spec
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

theorem toll : Split P 16 := by
  intro f
  norm_num [cost,P,Fin.sum_univ_succ,Finset.sum_range_succ,List.getD]
  ring
theorem surplus : Enough P 16 := by
  intro i h
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 by omega) with rfl|rfl|rfl|rfl|rfl <;> decide
#print axioms toll
#print axioms surplus
end
end RectangleAudit.Fine.H16
