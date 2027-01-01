import EditFit
namespace RectangleAudit.Ribbon
open Ledger Pump Finset
variable {m n s : Nat} {x : Plane} {u : Tile} {c : Int}
theorem box_eq {y : Plane} {a b h w : Nat}
    (e : ∀ i j, i<h → j<w → x (a+i) (b+j) = y (a+i) (b+j)) :
    box x a b h w = box y a b h w := by
  unfold box line
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  exact fun j hj => e i j (mem_range.mp hi) (mem_range.mp hj)

theorem equal_mass (hm : 2 ≤ m) (hn : s+5 ≤ n) (d : Input x s u c) :
    box (edit x s u) 0 0 m n = box x 0 0 m n := by
  have localSum : box (edit x s u) 0 s 2 5 = box x 0 s 2 5 := by
    obtain ⟨_,_,_,g0,g1,g2,g3,g4⟩ := d
    simp only [pattern,Prod.mk.injEq] at g0 g1 g2 g3 g4
    norm_num [box,line,sum_range_succ,edit]
    omega
  have L : box (edit x s u) 0 0 m s = box x 0 0 m s :=
    box_eq (by intro i j _ hj; exact outside _ _ (by omega))
  have R : box (edit x s u) 0 (s+5) m (n-(s+5)) = box x 0 (s+5) m (n-(s+5)) :=
    box_eq (by intro i j _ _; exact outside _ _ (by omega))
  have T : box (edit x s u) 2 s (m-2) 5 = box x 2 s (m-2) 5 :=
    box_eq (by intro i j _ _; exact outside _ _ (by omega))
  have M : box (edit x s u) 0 s m 5 = box x 0 s m 5 := by
    rw [show m=2+(m-2) by omega,rows,rows x,Nat.zero_add,localSum,T]
  conv => lhs; arg 5; rw [show n=s+5+(n-(s+5)) by omega]
  conv => rhs; arg 5; rw [show n=s+5+(n-(s+5)) by omega]
  rw [cols,cols x,Nat.zero_add,R,cols,cols x,Nat.zero_add,L,M]
#print axioms equal_mass
end RectangleAudit.Ribbon
