import Ribbon
namespace RectangleAudit.Ribbon
open Ledger Pump
set_option maxHeartbeats 3500000

inductive Tile | A | B | C deriving DecidableEq
def p : Tile → Int | .C => 1 | _ => 0
def q : Tile → Int | .A => 0 | _ => 1
def edit (x : Plane) (s : Nat) (u : Tile) : Plane := fun i j =>
  if i=0 then
    if j=s then 1-p u else if j=s+2 then q u else if j=s+3 then 1-q u else x i j
  else if i=1 ∧ j=s then p u else x i j

def Fit (x : Plane) (m n : Nat) := ∀ i j, i<m → j<n → good m n x i j
structure Input (x : Plane) (s : Nat) (u : Tile) (c : Int) : Prop where
  left : x 0 (s-1) = 1
  guard : u = .C → x 0 (s-2) = 1
  right : x 0 (s+5) = 1
  l0 : (x 0 s,x 1 s,x 2 s) = pattern c 0
  l1 : (x 0 (s+1),x 1 (s+1),x 2 (s+1)) = pattern c 1
  l2 : (x 0 (s+2),x 1 (s+2),x 2 (s+2)) = pattern c 2
  l3 : (x 0 (s+3),x 1 (s+3),x 2 (s+3)) = pattern c 3
  l4 : (x 0 (s+4),x 1 (s+4),x 2 (s+4)) = pattern c 4

variable {m n s : Nat} {x : Plane} {u : Tile} {c : Int}

theorem on_block (f : Fit x m n) (a : 6 ≤ s) (b : s+5<n) (h : 15 ≤ m)
    (d : Input x s u c) (i j : Nat) (hi : i≤1) (l : s ≤ j) (r : j ≤ s+4) :
    good m n (edit x s u) i j := by
  obtain ⟨L,_,R,g0,g1,g2,g3,g4⟩ := d
  simp only [pattern,Prod.mk.injEq] at g0 g1 g2 g3 g4
  have ll := (f 1 (s-1) (by omega) (by omega)).1
  have rr := (f 1 (s+5) (by omega) (by omega)).1
  have e : 0 ≤ p u ∧ p u ≤ q u ∧ q u ≤ 1 := by cases u <;> decide
  have nn : j ≠ 0 := by omega
  have ne : j+1 ≠ n := by omega
  unfold good along transpose
  simp only [if_neg nn,if_neg ne]
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
    rcases (show j=s ∨ j=s+1 ∨ j=s+2 ∨ j=s+3 ∨ j=s+4 by omega) with q0|q0|q0|q0|q0 <;> subst j <;>
    simp [edit,show s+1+1=s+2 by omega,show s+2+1=s+3 by omega,show s+3+1=s+4 by omega,show s+4+1=s+5 by omega,show 1≠m by omega,show 2≠m by omega,
      show s-1≠s by omega,show s-1≠s+2 by omega,show s-1≠s+3 by omega] <;> omega
#print axioms on_block
end RectangleAudit.Ribbon

