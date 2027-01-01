import RibbonRun
import Mathlib.Algebra.BigOperators.Intervals
namespace RectangleAudit.Ribbon
open Ledger Pump Finset
variable {m n s k : Nat} {x y : Plane} {b d : Bool}
theorem distinguish {l r : List Tile} (u : l ∈ words k b) (v : r ∈ words k d)
    (h : s+5*k ≤ n) (e : ∀ i j, i<2 → j<n → run l x s i j = run r y s i j) :
    l=r := by
  induction k generalizing x y l r b d s with
  | zero =>
    simp only [words,mem_singleton] at u v
    exact u.trans v.symm
  | succ k ih =>
    obtain ⟨a,L,rfl,_,g⟩ := cases_word u
    obtain ⟨c,R,rfl,_,f⟩ := cases_word v
    have z := e 1 s (by decide) (by omega)
    have w := e 0 (s+2) (by decide) (by omega)
    rw [run,run,fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega)] at z w
    simp [edit] at z w
    have ac : a=c := by cases a <;> cases c <;> simp_all only [p,q] <;> omega
    exact congrArg₂ List.cons ac (ih (s:=s+5) (x:=edit x s a) (y:=edit y s c)
      g f (by omega) e)

theorem reverse_along (f : Nat → Int) {j : Nat} (hj : j<n) :
    along (fun i => f (n-1-i)) n j = along f n (n-1-j) := by
  unfold along; dsimp only
  rw [add_comm]
  congr 1 <;> split_ifs <;> first | rfl | omega | (congr 1; omega)

theorem rotate_fit (f : Fit x m n) : Fit (rot m n x) m n := by
  intro i j hi hj
  obtain ⟨a,b,c⟩ := f (m-1-i) (n-1-j) (by omega) (by omega)
  refine ⟨a,b,?_⟩
  change 2 ≤ x (m-1-i) (n-1-j) + along (fun k => transpose x (n-1-j) (m-1-k)) m i +
    along (fun k => x (m-1-i) (n-1-k)) n j
  rw [reverse_along _ hi,reverse_along _ hj]
  exact c

theorem rotate_sum (m n : Nat) (x : Plane) : box (rot m n x) 0 0 m n = box x 0 0 m n := by
  simp only [box,line,Nat.zero_add,rot]
  have q (i : Nat) := sum_range_reflect (x i) n
  simp only [q]
  exact sum_range_reflect (fun i => ∑ j ∈ range n, x i j) m

theorem rotate_twice (x : Plane) {i j : Nat} (hi : i<m) (hj : j<n) :
    rot m n (rot m n x) i j = x i j := by
  unfold rot
  rw [show m-1-(m-1-i)=i by omega,show n-1-(n-1-j)=j by omega]
#print axioms distinguish
#print axioms rotate_sum
end RectangleAudit.Ribbon

