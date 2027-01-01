import DiagRun
namespace RectangleAudit.Diag
open Pack Finset
noncomputable section

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)
def upAt (d : Nat) := 9 + tri d
def downAt (d : Nat) := 99 - tri d

structure Plan (M : Run) : Prop where
  first : ∀ i<9, Test M (0+i) 0 i
  up : ∀ d<9, ∀ j≤d, Test M (upAt d+(d-j)) (if j=d then 1 else 2) j
  down : ∀ d<9, ∀ j≤d, Test M (downAt (d+1)+j) (if j=d then 4 else 3) j
  last : ∀ i<9, Test M (99+i) 0 i

theorem upAt_next (d : Nat) : upAt d + (d+1) = upAt (d+1) := by
  unfold upAt; rw [tri]; omega

theorem downAt_next (d : Nat) (h : d<9) : downAt (d+1) + (d+1) = downAt d := by
  rcases nine h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

variable {m n : Nat} (b : Board m n) (q : Digits)
    (hb : Legal b) (hm : 9≤m) (hn : 9≤n)
    (M : Run) (c : Plan M)

include hb hm hn c in
theorem up_all (hq : Interface b q) (d : Nat) (hd : d≤9) :
    P M 9 q ≤ P M (upAt d) (rise b q d) + Corner.front b (8-(d:Int)) := by
  induction d with
  | zero =>
    simp [show rise b q 0=q by funext i; simp [rise],upAt,tri,Corner.start]
  | succ d ih =>
    have t := up_run b q hb hm hn M hq _ _ hd (c.up d hd)
    rw [upAt_next] at t
    have a := ih (by omega)
    rw [show 8-((d+1:Nat):Int)=8-(d:Int)-1 by omega,Corner.advance]
    omega

include hb hm hn c in
theorem down_all (d : Nat) (hd : d≤9) :
    P M (downAt d) (fall b d) + Corner.front b ((d:Int)-10) ≤
      P M 99 (dual (Corner.lastSeed b)) + Corner.total b := by
  have zero : Corner.diag b (-9) = 0 := by
    simpa using minus_diag b 0 (by decide)
  induction d with
  | zero =>
    have t := Corner.advance b (-9)
    rw [zero,Corner.finish,show (-9:Int)-1 = -10 by decide] at t
    have q0 : Corner.front b ((0:Nat)-10 : Int) = Corner.total b := by
      simpa using t
    rw [q0,show fall b 0 = dual (Corner.lastSeed b) by funext i; simp [fall]]
    exact le_rfl
  | succ d ih =>
    have t := down_run b hb hm hn M _ _ hd (c.down d hd)
    rw [downAt_next _ hd] at t
    have a := ih (by omega)
    rw [show (d:Int)-10=(d:Int)-9-1 by omega,Corner.advance] at a
    rw [show ((d+1:Nat):Int)-10=(d:Int)-9 by omega]
    omega

include hb hm hn c in
theorem corner (hq : Interface b q) :
    P M 9 q ≤ P M 108 (Transfer.enc (Corner.lastSeed b)) +
      17*(Band.D (Corner.lastSeed b)+19) + Corner.total b := by
  have u := up_all b q hb hm hn M c hq 9 le_rfl
  have v := down_all b hb hm hn M c 9 le_rfl
  have w := swaps M 99 (Corner.lastSeed b) true c.last
  rw [middle b q hq,show upAt 9=downAt 9 by decide] at u
  simp only [if_true,show 99+9=108 by rfl] at w
  unfold P at *
  norm_num at u v
  omega

#print axioms up_all
#print axioms down_all
#print axioms corner
end
end RectangleAudit.Diag
