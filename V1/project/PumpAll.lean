import PumpBoard
import PumpData
namespace RectangleAudit.Pump
open Ledger Finset
theorem all_seeds (m n : Nat) (hm : 15 ≤ m) (hn : 15 ≤ n) : ∃ x, Seed m n x := by
  induction m using Nat.strong_induction_on generalizing n with
  | h m im =>
    by_cases cm : 20 ≤ m
    · obtain ⟨x,s⟩ := im (m-5) (by omega) n (by omega) hn
      have e := grow_both s
      rwa [show m-5+5=m by omega] at e
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases cn : 20 ≤ n
      · obtain ⟨x,s⟩ := ih (n-5) (by omega) (by omega)
        have e : ∃ y, Seed m (n-5+5) y := ⟨_,grow s⟩
        rwa [show n-5+5=n by omega] at e
      exact ⟨_,finite hm (by omega) hn (by omega)⟩

theorem construction (m n : Nat) (hm : 15 ≤ m) (hn : 15 ≤ n) :
    ∃ b : Board m n, Legal b ∧ wt b = target m n := by
  obtain ⟨x,s⟩ := all_seeds m n hm hn
  exact ⟨fill s,legal s,weight s⟩

theorem upper (m n : Nat) (hm : 15 ≤ m) (hn : 15 ≤ n) : G m n ≤ target m n := by
  classical
  obtain ⟨b,u,e⟩ := construction m n hm hn
  rw [← e]
  exact Finset.inf'_le wt (show b ∈ feasible m n from mem_filter.mpr ⟨mem_univ _,u⟩)
#print axioms construction
#print axioms upper
end RectangleAudit.Pump
