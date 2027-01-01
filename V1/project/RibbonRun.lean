import TileWords
import RibbonData
namespace RectangleAudit.Ribbon
open Ledger Pump
variable {m n s k : Nat} {x : Plane} {c : Int} {b : Bool} {u : Tile}
structure Future (x : Plane) (n s : Nat) (b : Bool) (c : Int) : Prop where
  left : x 0 (s-1) = 1
  guard : b=true → x 0 (s-2) = 1
  raw : ∀ j, s+j+4<n →
    (x 0 (s+j),x 1 (s+j),x 2 (s+j)) = pattern c (j%5)

theorem begin (p : Stripe x n s c) (hs : 6 ≤ s) (a : s+4 < n) :
    Future x n s false c := by
  refine ⟨?_,by simp,?_⟩
  · have e := p (s-1) (by omega) (by omega)
    rw [show phase s (s-1)=4 by unfold phase; omega] at e
    exact (Prod.mk.inj e).1
  intro j hj
  rw [p _ (by omega) hj,show phase s (s+j)=j%5 by unfold phase; omega]

theorem input (v : Future x n s b c) (a : s+9 < n) (g : u=.C → b=true) :
    Input x s u c := by
  refine ⟨v.left,fun e => v.guard (g e),?_,v.raw 0 (by omega),v.raw 1 (by omega),
    v.raw 2 (by omega),v.raw 3 (by omega),v.raw 4 (by omega)⟩
  exact (Prod.mk.inj (v.raw 5 (by omega))).1

theorem after (v : Future x n s b c) (a : s+9 < n) (u : Tile) :
    Future (edit x s u) n (s+5) (decide (u=.A)) c := by
  constructor
  · rw [show s+5-1=s+4 by omega,outside _ _ (by omega)]
    exact (Prod.mk.inj (v.raw 4 (by omega))).1
  · intro g
    have e := of_decide_eq_true g
    rw [show s+5-2=s+3 by omega,e]
    simp [edit,q]
  intro j hj
  rw [outside _ _ (by omega),outside _ _ (by omega),outside _ _ (by omega)]
  have e := v.raw (5+j) (by omega)
  rw [show (5+j)%5=j%5 by omega,← Nat.add_assoc] at e
  exact e

def run : List Tile → Plane → Nat → Plane
  | [],x,_ => x
  | u::l,x,s => run l (edit x s u) (s+5)

theorem valid {l : List Tile} (memb : l ∈ words k b) (v : Future x n s b c)
    (a : 6 ≤ s) (r : s+5*k+4<n) (h : 15 ≤ m) (f : Fit x m n) :
    Fit (run l x s) m n ∧ box (run l x s) 0 0 m n = box x 0 0 m n := by
  induction k generalizing x s b l with
  | zero =>
    simp only [words,Finset.mem_singleton] at memb
    subst l; exact ⟨f,rfl⟩
  | succ k ih =>
    obtain ⟨u,t,rfl,g,w⟩ := cases_word memb
    have d := input v (by omega) g
    have e := ih w (after v (by omega) u) (by omega) (by omega)
      (fit_edit f a (by omega) h d)
    exact ⟨e.1,e.2.trans (equal_mass (by omega) (by omega) d)⟩

theorem fixed (l : List Tile) (x : Plane) (s i j : Nat) (a : 2 ≤ i ∨ j < s) :
    run l x s i j = x i j := by
  induction l generalizing x s with
  | nil => rfl
  | cons u t ih => rw [run,ih _ _ (by omega),outside _ _ (by omega)]
#print axioms valid
end RectangleAudit.Ribbon
