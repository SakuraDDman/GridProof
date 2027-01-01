import Entrance13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem glue13 {m L : Nat} {t : Catalog} (c : Catalog)
    (a : passLayer m L (lhsC c) t = true) (b : passLayer m L (rhsC c) t = true)
    (d : passLayer m L (rootC c) t = true) : passLayer m L c t = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [lhsC] at a
    simp only [rhsC] at b
    simp only [rootC,Catalog.check,Bool.and_true] at d
    simp only [Catalog.check,d,a,b,Bool.and_true]


end
end RectangleAudit.Thirteen
