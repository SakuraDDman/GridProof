import Pump
namespace RectangleAudit.Pump
open Ledger Finset StripGeneral.Rectangle
variable {m n : Nat} {x : Plane}

theorem extra (x : Plane) (a h : Nat) (hn : 15 ≤ n) :
    box (extend x) a 0 h (n+5) = box x a 0 h n + box x a 5 h 5 := by
  unfold box
  conv => lhs; unfold line
  conv => rhs; unfold line
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  exact more (x (a+i)) hn

theorem stable (x : Plane) (a h : Nat) : box (extend x) a 5 h 5 = box x a 5 h 5 := by
  unfold box line
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j hj
  have := mem_range.mp hj
  simp [extend,idx,show 5+j<10 by omega]

theorem target_add (m n : Nat) (hm : 15 ≤ m) (hn : 15 ≤ n) :
    target m (n+5) = target m n + (2*m+2) := by
  unfold target
  have p : 1 ≤ 2*m*n := by have := Nat.mul_le_mul (show 1 ≤ 2*m by omega) (show 1 ≤ n by omega); omega
  rw [show 2*m*(n+5)+2*m+2*(n+5) = 2*m*n+2*m+2*n + 5*(2*m+2) by ring]
  rw [show (n+5)%5=n%5 by omega]
  split <;> omega

theorem grow (s : Seed m n x) : Seed m (n+5) (extend x) := by
  have hn := s.hn
  refine ⟨s.hm,by omega,?_,?_,?_,?_,?_,?_,?_⟩
  · intro i j hi hj
    obtain ⟨a,b,c⟩ := s.ok i (idx j) hi (shrink hn hj)
    refine ⟨a,b,?_⟩
    change 2 ≤ x i (idx j) + along (transpose x (idx j)) m i +
      along (fun t => x i (idx t)) (n+5) j
    rw [along_extend _ (s.hor i hi) hn j hj]
    exact c
  · intro i hi
    exact ⟨(s.hor i hi).1,rfl⟩
  · intro j hj
    exact s.ver (idx j) (shrink hn hj)
  · rw [extra x _ _ hn,s.weight,s.bandH,target_add m n s.hm hn]
    push_cast; ring
  · rw [stable,s.bandH]
  · rw [extra x _ _ hn,s.bandV,s.middle]; push_cast; ring
  rw [stable,s.middle]

theorem grow_both (s : Seed m n x) : ∃ y, Seed (m+5) n y :=
  ⟨_,flip (grow (flip s))⟩
#print axioms grow_both
end RectangleAudit.Pump
