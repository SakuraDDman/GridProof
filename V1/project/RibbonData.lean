import Ribbon
namespace RectangleAudit.Ribbon
open Pump Ledger
def HasStripes (m n : Nat) := ∃ x s t, Ready m n x s t
theorem finite {m n : Nat} (hm : 15 ≤ m) (lm : m < 20) (hn : 15 ≤ n) (ln : n < 20) :
    HasStripes m n := by
  have e := Pump.finite hm lm hn ln
  have ms : m=15 ∨ m=16 ∨ m=17 ∨ m=18 ∨ m=19 := by omega
  have ns : n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
  rcases ms with rfl|rfl|rfl|rfl|rfl <;> rcases ns with rfl|rfl|rfl|rfl|rfl
  · exact ⟨_, 6, 6,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 7,checked e (by decide +kernel)⟩
  · exact ⟨_, 7, 7,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 7, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 10,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 6,checked e (by decide +kernel)⟩
  · exact ⟨_, 9, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 9, 10,checked e (by decide +kernel)⟩
  · exact ⟨_, 9, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 8,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 7, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 8, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 10,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 6,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 7,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 8,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 9, 10,checked e (by decide +kernel)⟩
  · exact ⟨_, 6, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 7, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 8, 9,checked e (by decide +kernel)⟩
  · exact ⟨_, 9, 9,checked e (by decide +kernel)⟩

theorem starting (m n : Nat) (hm : 15 ≤ m) (hn : 15 ≤ n) : HasStripes m n := by
  induction m using Nat.strong_induction_on generalizing n with
  | h m im =>
    by_cases cm : 20 ≤ m
    · obtain ⟨x,s,t,u⟩ := im (m-5) (by omega) n (by omega) hn
      have e : HasStripes (m-5+5) n := ⟨_,s,t,taller u⟩
      rwa [show m-5+5=m by omega] at e
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases cn : 20 ≤ n
      · obtain ⟨x,s,t,u⟩ := ih (n-5) (by omega) (by omega)
        have e : HasStripes m (n-5+5) := ⟨_,s,t,wider u⟩
        rwa [show n-5+5=n by omega] at e
      exact finite hm (by omega) hn (by omega)
#print axioms starting
end RectangleAudit.Ribbon
