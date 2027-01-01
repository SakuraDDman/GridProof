import CleanStrip
namespace RectangleAudit.Rigidity
open Ledger
set_option maxHeartbeats 3000000

def Agree (x : Plane) (a i : Nat) :=
  ∀ j, a+2 ≤ j → j ≤ a+10 → x i j = x (i+5) j

structure Patch (x : Plane) (m a : Nat) : Prop where
  nn : ∀ i j, 0 ≤ x i j
  s : Strip x m a
  ha : 1 ≤ a
  b : Borders x m a
  tall : 27 ≤ m

variable {x : Plane} {m a i : Nat}
theorem extend (p : Patch x m a) (l : 8 ≤ i) (r : i+13 < m)
    (core : ∀ j, a+3 ≤ j → j ≤ a+9 → x i j = x (i+5) j) : Agree x a i := by
  have f := horizontal p.nn p.s p.ha p.b l (by omega)
  have g := horizontal (i:=i+5) p.nn p.s p.ha p.b (by omega) (by omega)
  intro j u v
  by_cases left : j=a+2
  · rw [f j u (by omega),g j u (by omega)]
    exact core _ (by omega) (by omega)
  by_cases right : j=a+10
  · have c := core (a+5) (by omega) (by omega)
    rw [f _ (by omega) (by omega),g _ (by omega) (by omega),show a+5+5=j by omega] at c
    exact c
  exact core j (by omega) (by omega)

theorem deep (p : Patch x m a) (l : 10 ≤ i) (r : i+15 < m) : Agree x a i := by
  apply extend p (by omega) (by omega)
  intro j u v
  have tr : ∀ s t, excess (transpose x) s t = excess x t s := by
    intro s t; unfold excess transpose; ring
  have := p.ha
  have z := repeat_five (x:=transpose x) (i:=j) (j:=i+2) (fun u v => p.nn v u)
    (by omega) (by omega)
    (by intro k t h; rw [tr]; exact p.s t k (by omega) (by omega) (by omega) (by omega))
    (by intro k t h; rw [tr]; exact p.s t k (by omega) (by omega) (by omega) (by omega))
  simpa only [transpose,Nat.add_sub_cancel,Nat.add_assoc] using z

theorem propagate (p : Patch x m a) (l : 9 ≤ i) (r : i+14 < m) (cur : Agree x a i) :
    Agree x a (i-1) ↔ Agree x a (i+1) := by
  have eq (j : Nat) (u : a+3 ≤ j) (v : j ≤ a+9) :
      x (i-1) j + x (i+1) j = x (i-1+5) j + x (i+1+5) j := by
    have f := p.s i j l (by omega) (by omega) (by omega)
    have g := p.s (i+5) j (by omega) (by omega) (by omega) (by omega)
    unfold excess at f g
    rw [cur j (by omega) (by omega),cur (j-1) (by omega) (by omega),
        cur (j+1) (by omega) (by omega)] at f
    rw [show i+5-1=i-1+5 by omega,show i+5+1=i+1+5 by omega] at g
    omega
  constructor <;> intro h <;> apply extend p (by omega) (by omega) <;> intro j u v
  · have e := eq j u v
    rw [h j (by omega) (by omega)] at e
    omega
  · have e := eq j u v
    rw [h j (by omega) (by omega)] at e
    omega

theorem vertical (p : Patch x m a) (l : 8 ≤ i) (r : i+13 < m) : Agree x a i := by
  have := p.tall
  by_cases lo : i < 10
  · have e := deep (i:=10) p (by decide) (by omega)
    have f := (propagate p (by decide) (by omega) e).mpr (deep p (by decide) (by omega))
    rcases (show i=8 ∨ i=9 by omega) with rfl|rfl
    · exact (propagate (i:=9) p (by decide) (by omega) f).mpr e
    exact f
  by_cases hi : i+15 < m
  · exact deep p (by omega) hi
  have e := deep (i:=m-16) p (by omega) (by omega)
  have f := (propagate p (by omega) (by omega) e).mp (deep p (by omega) (by omega))
  by_cases u : i=m-16+1
  · rw [u]; exact f
  rw [show i=m-16+1+1 by omega]
  apply (propagate p (by omega) (by omega) f).mp
  simpa only [Nat.add_sub_cancel] using e

#print axioms vertical
end RectangleAudit.Rigidity
