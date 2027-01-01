import TableStep
namespace RectangleAudit.Double
open Filter Topology
noncomputable section
structure LayersDone (m L : Nat) (D : Nat → Catalog) : Prop where
  initial : ∀ p, beginPair m p → atPrice L (D 0) p ≤ (L:Int)+1 →
    atPrice L (D 0) p ≤ balance m p
  transitions : ∀ r, r<35 → passLayer m L (D r) (D (nextPhase r)) = true
  terminal : ∀ i p, i<5 → ending m i p = atPrice L (D (30+i)) p

variable {m L : Nat} {D : Nat → Catalog}
def assemble (lo : 14 ≤ m) (hi : m ≤ 17) (a : LayersDone m L D) : PrefixTable m where
  limit := L
  lookup r := atPrice L (D r)
  bounded r p h := passBound (a.transitions r h) p
  init p h := a.initial p h (passBound (a.transitions 0 (by decide)) p)
  cover r p q h u v := passCover lo hi (a.transitions r h)
    (passBound (a.transitions (nextPhase r) (by unfold nextPhase; split <;> omega)) q) u v
theorem discharge (lo : 14 ≤ m) (hi : m ≤ 17) (a : LayersDone m L D) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  after_prefix lo hi (assemble lo hi a) a.terminal j
#print axioms discharge
end
end RectangleAudit.Double
