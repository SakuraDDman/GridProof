import Walk
namespace RectangleAudit.Diag
open Pack Finset StripGeneral.Rectangle
noncomputable section
variable {m n : Nat} (b : Board m n) (q : Digits) (I : Inv) (w : Walk I)
include w in
theorem walk_last (s : State 9) (p : Int) (src : I 99 (dual s) p) :
    I 108 (Transfer.enc s) (p+17*(Band.D s+19)) := by
  have H (k : Nat) (hk : k≤9) :
      I (99+k) (swap s k true) (p+∑ j ∈ range k, fee s j) := by
    induction k with
    | zero => simpa [first_swap] using src
    | succ k ih =>
      have e := w.last k hk (swap_ok s k true) (swap_ok s (k+1) true k hk)
        (swap_legal s ⟨k,hk⟩ true) (ih (by omega))
      have eq : (Angle.weight 0 k (swap s (k+1) true k) : Int) = fee s k := by
        simp [Angle.weight,swap_cell,fee]
      rw [swap_change,eq,Nat.add_assoc] at e
      rw [sum_range_succ,←add_assoc p]
      exact e
  simpa [last_swap,fee_total] using H 9 le_rfl

include w in
theorem walk (hb : Legal b) (hm : 9≤m) (hn : 9≤n)
    (hq : Interface b q) (src : I 9 q 0) :
    I 108 (Transfer.enc (Corner.lastSeed b))
      (Corner.total b+17*(Band.D (Corner.lastSeed b)+19)) := by
  have a (d : Nat) (hd : d≤9) :
      I (upAt d) (rise b q d) (Corner.front b (8-(d:Int))) := by
    induction d with
    | zero => simpa [show rise b q 0=q by funext i; simp [rise],upAt,tri,Corner.start] using src
    | succ d ih =>
      rw [show 8-((d+1:Nat):Int)=8-(d:Int)-1 by omega,Corner.advance]
      exact walk_up b q hb hm hn I w hq d hd _ (ih (by omega))
  have c (d : Nat) (hd : d≤9) :
      I (downAt d) (fall b d) (Corner.front b ((d:Int)-10)) →
      I 99 (dual (Corner.lastSeed b)) (Corner.total b) := by
    induction d with
    | zero =>
      have z : Corner.diag b (-9) = 0 := by simpa using minus_diag b 0 (by decide)
      have t := Corner.advance b (-9)
      rw [z,Corner.finish,show (-9:Int)-1 = -10 by decide,add_zero] at t
      rw [show ((0:Nat):Int)-10 = -10 by decide,t,show fall b 0 = dual (Corner.lastSeed b) by
        funext i; simp [fall]]
      exact id
    | succ d ih =>
      intro current
      rw [show ((d+1:Nat):Int)-10=(d:Int)-9 by omega] at current
      apply ih (by omega)
      rw [show (d:Int)-10=(d:Int)-9-1 by omega,Corner.advance]
      exact walk_down b hb hm hn I w d hd _ current
  apply walk_last I w
  apply c 9 le_rfl
  have r := a 9 le_rfl
  rw [middle b q hq,show upAt 9=downAt 9 by decide,
    show 8-((9:Nat):Int)=((9:Nat):Int)-10 by decide] at r
  exact r
#print axioms walk
end
end RectangleAudit.Diag

