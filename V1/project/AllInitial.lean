import CatalogCases
import Chunks17
namespace RectangleAudit.Double
noncomputable section
theorem all_initial {m : Nat} {p : Duo} (h : beginPair m p)
    (cheap : balance m p ≤ 12854) :
    Known catalog17 p.1 ∧ Known catalog17 p.2 := initial_pair h starts17 cheap

theorem first_layer {m : Nat} (limit : Int) (cap : limit ≤ 12854)
    (lookup : Duo → Int) (bounded : ∀ p, lookup p ≤ limit+1)
    (ok : ∀ s t, Known catalog17 s → Known catalog17 t → matched m (s,t) →
      balance m (s,t) ≤ limit → lookup (s,t) ≤ balance m (s,t)) :
    ∀ p, beginPair m p → lookup p ≤ balance m p := by
  intro p h
  by_cases e : balance m p ≤ limit
  · obtain ⟨a,b⟩ := all_initial h (e.trans cap)
    exact ok _ _ a b h.1 e
  exact (bounded p).trans (by omega)
#print axioms all_initial
#print axioms first_layer
end
end RectangleAudit.Double
