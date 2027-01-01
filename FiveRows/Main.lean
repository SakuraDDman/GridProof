import Newton
import Propagation

namespace FiveRows
open StripNewton

theorem bridge (r : Nat) (f : Nat → Int) (n : Nat) :
    StripPropagation.delta r f n = StripNewton.delta r f n := by
  induction r generalizing n with
  | zero => rfl
  | succ r ih => rw [StripPropagation.delta, StripNewton.delta, ih, ih]

/-- Given the tail recursion and three finite checks, derive every row
    at every valid argument and rule out the preceding argument. -/
theorem tenRows {S : Type} (G : StripPropagation.Tail S)
    (cost : G.CostCheck)
    (vec : ∀ i, StripPropagation.vecDelta 5 G.F 68 i = 0)
    (samples : Matches G.A) (r : Fin 10) :
    (∀ t : Nat, G.A ((row r).b+10*t) = (row r).eval t) ∧
    G.A ((row r).b-10) ≠ (row r).c0 - (row r).c1 + (row r).c2 -
      (row r).c3 + (row r).c4 := by
  have tail := G.five_row_propagation cost vec
    (fun n hn hu => by rw [bridge]; exact samples.early n hn hu)
  exact ⟨samples.formula (fun n hn => by rw [← bridge]; exact tail n hn) r,
    samples.sharp r⟩

#print axioms tenRows
end FiveRows
namespace FiveRows
open StripNewton
theorem exactOnset {S : Type} (G : StripPropagation.Tail S)
    (cost : G.CostCheck)
    (vec : ∀ i, StripPropagation.vecDelta 5 G.F 68 i = 0)
    (samples : Matches G.A) :
    (∀ n, 49 ≤ n → G.A n = byWidth n) ∧
    G.A 48 = 154570 ∧
    (row 8).c0-(row 8).c1+(row 8).c2-(row 8).c3+(row 8).c4 = 153416 ∧
    G.A 48 ≠ 153416 := by
  have tail := G.five_row_propagation cost vec
    (fun n hn hu => by rw [bridge]; exact samples.early n hn hu)
  exact ⟨samples.allWidths (fun n hn => by rw [← bridge]; exact tail n hn),
         samples.width48.1, samples.width48.2.2⟩
#print axioms exactOnset
end FiveRows
