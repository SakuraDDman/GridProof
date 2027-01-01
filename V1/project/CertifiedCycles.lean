import Assemble
import Loop14
import Cycle14_0
import Cycle14_1
import Cycle14_2
import Cycle14_3
import Cycle15_0
import Cycle15_1
import Cycle15_2
import Cycle15_3
import Cycle15_4
import Cycle16_0
import Cycle16_1
import Cycle16_2
import Cycle16_3
import Cycle16_4
import Cycle17_0
import Cycle17_1
import Cycle17_2
import Cycle17_3
import Cycle17_4
namespace RectangleAudit.Double
open Filter Topology
noncomputable section
def budgetOf : Nat → Nat
  | 14 => 11540
  | 15 => 12254
  | 16 => 12482
  | 17 => 12854
  | _ => 0
def loopOf : Nat → Nat → Catalog
  | 14, 0 => last14_0
  | 14, 1 => last14_1
  | 14, 2 => last14_2
  | 14, 3 => last14_3
  | 14, 4 => last14_4
  | 15, 0 => last15_0
  | 15, 1 => last15_1
  | 15, 2 => last15_2
  | 15, 3 => last15_3
  | 15, 4 => last15_4
  | 16, 0 => last16_0
  | 16, 1 => last16_1
  | 16, 2 => last16_2
  | 16, 3 => last16_3
  | 16, 4 => last16_4
  | 17, 0 => last17_0
  | 17, 1 => last17_1
  | 17, 2 => last17_2
  | 17, 3 => last17_3
  | 17, 4 => last17_4
  | _, _ => .nil
theorem periodic {m i : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (h : i<5) :
    passLayer m (budgetOf m) (loopOf m i) (loopOf m ((i+1)%5)) = true := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl|rfl <;> rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 by omega) with rfl|rfl|rfl|rfl|rfl
  · exact cycle14_0
  · exact cycle14_1
  · exact cycle14_2
  · exact cycle14_3
  · exact loop14
  · exact cycle15_0
  · exact cycle15_1
  · exact cycle15_2
  · exact cycle15_3
  · exact cycle15_4
  · exact cycle16_0
  · exact cycle16_1
  · exact cycle16_2
  · exact cycle16_3
  · exact cycle16_4
  · exact cycle17_0
  · exact cycle17_1
  · exact cycle17_2
  · exact cycle17_3
  · exact cycle17_4

theorem period_value {m i : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (h : i<5) (p : Duo) :
    ending m i p = atPrice (budgetOf m) (loopOf m i) p := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl|rfl <;> rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 by omega) with rfl|rfl|rfl|rfl|rfl <;> rfl
def withLoop (m start : Nat) (D : Nat → Catalog) (r : Nat) :=
  if r<start then D r else loopOf m (r%5)
theorem cycle_bridge {m start : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (len : start ≤ 30)
    (D : Nat → Catalog)
    (init : ∀ p, beginPair m p → atPrice (budgetOf m) (withLoop m start D 0) p ≤ (budgetOf m:Int)+1 →
      atPrice (budgetOf m) (withLoop m start D 0) p ≤ balance m p)
    (pre : ∀ r, r<start → passLayer m (budgetOf m) (D r) (withLoop m start D (r+1)) = true) :
    LayersDone m (budgetOf m) (withLoop m start D) := by
  refine ⟨init,?_,?_⟩
  · intro r hr
    by_cases h : r<start
    · rw [show withLoop m start D r = D r by simp [withLoop,h],show nextPhase r=r+1 by unfold nextPhase; split <;> omega]
      exact pre r h
    have z : start ≤ nextPhase r ∧ nextPhase r%5=(r%5+1)%5 := by unfold nextPhase; split <;> omega
    simp only [withLoop,if_neg h,if_neg (Nat.not_lt.mpr z.1),z.2]
    exact periodic lo hi (by omega)
  intro i p h
  rw [withLoop,if_neg (by omega : ¬30+i<start),show (30+i)%5=i by omega]
  exact period_value lo hi h p
#print axioms periodic
#print axioms cycle_bridge
end
end RectangleAudit.Double
