import Paint
import Counting
namespace RectangleAudit.Paint
open Counting Finset
variable {m n : Nat}
def sides {n : Nat} (i : Fin n) := (if i.val=0 then 1 else 0) + (if i.val+1=n then 1 else 0)

theorem sum_sides (hn : 2 ≤ n) : ∑ i : Fin n, sides i = 2 := by
  let z : Fin n := ⟨0,by omega⟩
  let u : Fin n := ⟨n-1,by omega⟩
  have a (i : Fin n) : i.val=0 ↔ i=z := by simp [Fin.ext_iff,z]
  have b (i : Fin n) : i.val+1=n ↔ i=u := by rw [Fin.ext_iff]; unfold u; dsimp; omega
  simp [sides,a,b,sum_add_distrib]

def addOn (t b : Bool) := (if t then 1 else 0) + (if b then 1 else 0)
set_option maxHeartbeats 3000000
theorem local_sum : ∀ r : Fin 5, ∀ t b l e : Bool,
    (∑ a : Fin 5, val ((r.val+a.val)%5) t b l e) ≤
    2 + addOn t b + addOn l e + 10*addOn t b*addOn l e := by decide +kernel

theorem per_site (i : Fin m) (j : Fin n) :
    (∑ a : Fin 5, readCell (board m n a) (j,i)) ≤
    2 + sides i + sides j + 10*sides i*sides j := by
  have u := local_sum ⟨(j.val+3*i.val)%5,by omega⟩
    (i.val==0) (i.val+1==m) (j.val==0) (j.val+1==n)
  simpa only [readCell,board,residue,Nat.mod_add_mod,addOn,beq_iff_eq,sides] using u

theorem upper (hm : 2 ≤ m) (hn : 2 ≤ n) :
    G m n ≤ target m n + 9 := by
  classical
  have c (a : Fin 5) : G m n ≤ wt (board m n a) :=
    Finset.inf'_le wt (show board m n a ∈ feasible m n from
      mem_filter.mpr ⟨mem_univ _,legal hm hn _⟩)
  have q := sum_le_sum (s:=univ) (fun a _ => c a)
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul,total] at q
  rw [sum_comm] at q
  have p := q.trans (sum_le_sum (fun s _ => per_site s.2 s.1))
  rw [Fintype.sum_prod_type] at p
  simp only [sum_add_distrib,sum_const,card_univ,Fintype.card_fin,smul_eq_mul,
    ← sum_mul,← mul_sum,sum_sides hm,sum_sides hn] at p
  have z : 5*G m n ≤ 2*m*n+2*m+2*n+40 := by
    apply p.trans; apply le_of_eq; ring
  unfold target
  split <;> omega
#print axioms upper
end RectangleAudit.Paint

