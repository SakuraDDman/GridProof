import SmallPrice
open StripGeneral.Rectangle
namespace RectangleAudit.Small
abbrev Idx := Fin 90
structure Graph (m : Nat) where
  st : Idx → State m
  score : Idx → Int
  revScore : Idx → Int
  out : Idx → List Idx
  x : Idx → Nat
  y : Idx → Nat

variable {m : Nat}
def Graph.edgeTest (D : Graph m) (i j : Idx) : Bool :=
  decide (D.score i = 64 * charge (D.st j).last + D.score j) &&
    decide (∀ a, (D.st i).need a ≤ ((D.st j).last a).val) &&
    decide (∀ a, (D.st j).need a = (appendCol (D.st i) (D.st j).last).need a)
def Graph.edges (D : Graph m) : Prop :=
  ∀ i j, D.edgeTest i j = true → j ∈ D.out i
def Graph.seams (D : Graph m) : Prop :=
  ∀ i, 960 < D.revScore i + 64*charge (D.st i).last + D.score i
def Graph.iter (D : Graph m) (f : Idx → Nat) : Nat → Idx → Nat
  | 0, i => f i
  | k+1, i => ((D.out i).map (D.iter f k)).sum
def Graph.weights (D : Graph m) : Prop :=
  ∀ i, 1 ≤ D.x i ∧ D.iter D.x 5 i ≤ 3*D.x i + 4*D.y i ∧
    D.iter D.y 5 i ≤ 2*D.x i + 3*D.y i

structure Linked (P : Price m) (D : Graph m) : Prop where
  core : ∀ s, P.core s = true → ∃ i, D.st i = s
  price : ∀ i, P.v (D.st i) = D.score i
  edges : D.edges

theorem linked_step {P : Price m} {D : Graph m} (h : Linked P D)
    {i j : Idx} {b : Col m} (e : Edge (D.st i) (appendCol (D.st i) b))
    (q : bad P (D.st i) b = 0) (u : D.st j = appendCol (D.st i) b) :
    j ∈ D.out i := by
  apply h.edges i j

  have z : P.v (D.st i) = 64 * charge b + P.v (appendCol (D.st i) b) := by
    unfold bad at q
    split at q
    · exact ‹_ ∧ _›.2
    contradiction
  unfold Graph.edgeTest
  simp only [Bool.and_eq_true,decide_eq_true_eq,← h.price,u]
  exact ⟨⟨z,e.1⟩,fun _ => rfl⟩
#print axioms linked_step
end RectangleAudit.Small

