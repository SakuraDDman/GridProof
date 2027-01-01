import ChoiceData
namespace RectangleAudit.Diag
open Pack Cut StripGeneral.Rectangle
noncomputable section
variable {h : Nat}
def AllChoices (w : Witness) :=
  ∀ k ∈ queries, validQuery w.M k = true

theorem real_cost (w : Witness) (f : Front h) (bot : Bool) :
    finalCost w.M (oriented f bot) = leftCorner f bot + 4407 := by
  rw [finalCost,w.finish,leftCorner,cornerCost,seedPrice_eq,Transfer.actual]
  unfold Transfer.H Transfer.potential
  change _ = Corner.total (oriented f bot) +
    (17*Band.D (Corner.lastSeed (oriented f bot)) +
    ((price Pack.Ord.d9 (Transfer.enc (Corner.lastSeed (oriented f bot))) : Int)-1024)) -3060 +4407
  omega

theorem real_choice (w : Witness) (checked : AllChoices w) (f : Front h) (hf : viable f)
    (bot : Bool) (k : Nat) (hk : k ∈ queries) (hq : Interface (oriented f bot) (query k))
    (cheap : leftCorner f bot + 4407 - rate k ≤ slack k) :
    covered k (Label.id (Corner.lastSeed (oriented f bot))) (leftCorner f bot + 4407 - rate k) := by
  have a := complete (oriented f bot) (query k) (oriented_legal f hf bot)
    (by omega) (by omega) hq w.plan ordered (cap:=rate k + slack k)
    (test:=terminal k (rate k)) (checked k hk) (by rw [real_cost]; omega)
  rw [real_cost] at a
  unfold terminal endpoint at a
  rw [Transfer.tagOf_enc] at a
  simpa [covered,Label.id] using a
#print axioms real_choice
end
end RectangleAudit.Diag
