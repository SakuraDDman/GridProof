import MemoSound
namespace RectangleAudit.Double.Memo
open Filter Topology
noncomputable section
set_option Elab.async false

structure Rule (m L : Nat) (src dst : Catalog) : Prop where
  bound : ∀ p, atPrice L src p ≤ (L:Int)+1
  move : ∀ {p q}, atPrice L dst q ≤ (L:Int)+1 → atPrice L src p ≤ L → hop m p q →
    atPrice L dst q ≤ atPrice L src p + delta m p q

theorem fromPass {m L : Nat} {src dst : Catalog} (lo : 14 ≤ m) (hi : m ≤ 17)
    (h : passLayer m L src dst = true) : Rule m L src dst :=
  ⟨passBound h,fun b u s => passCover lo hi h b u s⟩

theorem fromMemo {I : Index} {m L : Nat} {src dst : Catalog} (lo : 14 ≤ m) (hi : m ≤ 17)
    (hv : valid I = true) (h : pass I m L src dst = true) : Rule m L src dst := by
  refine ⟨?_,fun b u s => cover lo hi hv h b u s⟩
  intro p
  unfold atPrice
  cases e : src.lookup (keyOf p) with
  | none => simp
  | some v =>
    have a := Catalog.check_get h e
    simp only [node,Bool.and_eq_true,decide_eq_true_eq] at a
    simp only [Option.getD_some]
    omega

structure Checked (m L : Nat) (D : Nat → Catalog) : Prop where
  initial : ∀ p, beginPair m p → atPrice L (D 0) p ≤ (L:Int)+1 → atPrice L (D 0) p ≤ balance m p
  transitions : ∀ r, r<35 → Rule m L (D r) (D (nextPhase r))
  terminal : ∀ i p, i<5 → ending m i p = atPrice L (D (30+i)) p

variable {m L : Nat} {D : Nat → Catalog}
def table (a : Checked m L D) : PrefixTable m where
  limit := L
  lookup r := atPrice L (D r)
  bounded r p h := (a.transitions r h).bound p
  init p h := a.initial p h ((a.transitions 0 (by decide)).bound p)
  cover r p q h u v := (a.transitions r h).move
    ((a.transitions (nextPhase r) (by unfold nextPhase; split <;> omega)).bound q) u v

theorem finish (lo : 14 ≤ m) (hi : m ≤ 17) (a : Checked m L D) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  after_prefix lo hi (table a) a.terminal j
theorem bridge {m start : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (len : start ≤ 30)
    (D : Nat → Catalog)
    (init : ∀ p, beginPair m p → atPrice (budgetOf m) (withLoop m start D 0) p ≤ (budgetOf m:Int)+1 →
      atPrice (budgetOf m) (withLoop m start D 0) p ≤ balance m p)
    (pre : ∀ r, r<start → Rule m (budgetOf m) (D r) (withLoop m start D (r+1))) :
    Checked m (budgetOf m) (withLoop m start D) := by
  refine ⟨init,?_,?_⟩
  · intro r hr
    by_cases h : r<start
    · rw [show withLoop m start D r = D r by simp [withLoop,h],show nextPhase r=r+1 by unfold nextPhase; split <;> omega]
      exact pre r h
    have z : start ≤ nextPhase r ∧ nextPhase r%5=(r%5+1)%5 := by unfold nextPhase; split <;> omega
    simp only [withLoop,if_neg h,if_neg (Nat.not_lt.mpr z.1),z.2]
    exact fromPass lo hi (periodic lo hi (by omega))
  intro i p h
  rw [withLoop,if_neg (by omega : ¬30+i<start),show (30+i)%5=i by omega]
  exact period_value lo hi h p

#print axioms bridge
#print axioms finish
#print axioms fromMemo
end
end RectangleAudit.Double.Memo
