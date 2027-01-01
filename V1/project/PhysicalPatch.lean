import Phases
import BoardLines
namespace RectangleAudit.Phases
open Ledger Band Rigidity StripGeneral.Rectangle CutData Torus
variable {h w n a : Nat}
def Tight (b : Board (9+h+9) n) (bot : Bool) (j : Nat) :=
  (seq b bot (j+1),seq b bot (j+1+1)) ∈ selected ∧
    inner b bot (j+1) = z (seq b bot (j+1)) (seq b bot (j+1+1))

theorem tight_period (b : Board (9+h+9) n) (bot : Bool)
    (p : ∀ j, a ≤ j → j ≤ a+12 → Tight b bot j) :
    Period (cells b) a (row h bot 8) 0 ∧ Period (cells b) a (row h bot 9) 0 := by
  have localEq (j : Nat) (lo : a ≤ j) (hi : j+5 ≤ a+12) :
      cells b (row h bot 8) j = cells b (row h bot 8) (j+5) ∧
      cells b (row h bot 9) j = cells b (row h bot 9) (j+5) := by
    have c := period (fun k => seq b bot (j+k+1)) (by
      intro k hk
      rw [show j+(k+1)+1=j+k+1+1 by omega]
      exact (p _ (by omega) (by omega)).1)
    have t := p j lo (by omega)
    have u := p (j+5) (by omega) hi
    have e : 3*(vec b bot (j+1) 8).val + inner b bot (j+1) =
        3*(vec b bot (j+5+1) 8).val + inner b bot (j+5+1) := by
      rw [t.2,u.2]
      exact (edge t.1).1.symm.trans (c.trans (edge u.1).1)
    have d : ∀ k, inner b bot k < 3 := fun k => by
      unfold Band.inner value; split
      · exact (col b k _).isLt
      omega
    have := d (j+1)
    have := d (j+5+1)
    have v (k : Nat) : ((vec b bot (k+1) 8).val : Int) = cells b (row h bot 8) k :=
      vec_cell b bot k 8
    rw [← v,← v,← inner_cell,← inner_cell]
    omega
  exact ⟨fun j l r => (localEq j l r).1,fun j l r => (localEq j l r).2⟩

theorem borders (b : Board (9+h+9) n)
    (p : ∀ bot j, a ≤ j → j ≤ a+12 → Tight b bot j) : Borders (cells b) (9+h+9) a := by
  intro i r
  have t := tight_period b false (p false)
  have u := tight_period b true (p true)
  simp only [Band.row,Bool.false_eq_true,if_false,if_true] at t u
  rcases r with e|e|e|e
  · subst i; exact t.1
  · subst i; exact t.2
  · rw [show i=9+h+8-8 by omega]; exact u.1
  · rw [show i=9+h+8-9 by omega]; exact u.2

theorem physical (b : Board (9+h+9) (9+w+9)) (hb : Legal b)
    (hh : 9 ≤ h) (lo : 9 ≤ a) (hi : a+12 < 9+w)
    (p : ∀ bot j, a ≤ j → j ≤ a+12 → Tight b bot j)
    (c : ∀ j, a ≤ j → j ≤ a+12 → center (cells b) h j = 0) :
    ∃ l r : Line, ∀ i j : Nat, 8+i+8 < 9+h+9 → j ≤ 8 →
      cells b (8+i) (a+2+j) =
        diagram l r (plus (phase i) (phase j)) (minus (phase i) (phase j)) := by
  apply board_lines b _ (by omega) (borders b p) (by omega)
  intro i j il ir jl jr
  have e := c j jl jr
  rw [show j=9+(j-9) by omega] at e ⊢
  rw [show i=9+(i-9) by omega]
  exact zeroRow b hb (by omega) e _ (by omega)
#print axioms borders
#print axioms physical
end RectangleAudit.Phases

