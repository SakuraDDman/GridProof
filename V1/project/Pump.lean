import SeedLedger
namespace RectangleAudit.Pump
open Ledger Finset StripGeneral.Rectangle Cut
variable {m n : Nat} {x : Plane}

def along (f : Nat → Int) (n j : Nat) :=
  (if j=0 then 0 else f (j-1)) + (if j+1=n then 0 else f (j+1))

def good (m n : Nat) (x : Plane) (i j : Nat) :=
  0 ≤ x i j ∧ x i j ≤ 2 ∧
    2 ≤ x i j + along (transpose x j) m i + along (x i) n j

def seam (f : Nat → Int) := f 4 = f 9 ∧ f 5 = f 10

structure Seed (m n : Nat) (x : Plane) : Prop where
  hm : 15 ≤ m
  hn : 15 ≤ n
  ok : ∀ i j, i<m → j<n → good m n x i j
  hor : ∀ i, i<m → seam (x i)
  ver : ∀ j, j<n → seam (transpose x j)
  weight : box x 0 0 m n = target m n
  bandH : box x 0 5 m 5 = 2*(m:Int)+2
  bandV : box x 5 0 5 n = 2*(n:Int)+2
  middle : box x 5 5 5 5 = 10

theorem flip (s : Seed m n x) : Seed n m (transpose x) := by
  refine ⟨s.hn,s.hm,?_,s.ver,s.hor,?_,?_,?_,?_⟩
  · intro i j hi hj
    obtain ⟨a,b,c⟩ := s.ok j i hj hi
    exact ⟨a,b,by rw [add_right_comm]; exact c⟩
  · rw [← swap,s.weight]; unfold target
    rw [show 2*n*m+2*n+2*m=2*m*n+2*m+2*n by ring]
    split_ifs <;> simp_all
  · rw [← swap]; exact s.bandV
  · rw [← swap]; exact s.bandH
  rw [← swap]; exact s.middle

def idx (j : Nat) := if j<10 then j else j-5
def extend (x : Plane) : Plane := fun i j => x i (idx j)
theorem shrink {j : Nat} (hn : 15 ≤ n) (hj : j<n+5) : idx j < n := by
  unfold idx; split <;> omega
theorem along_extend (f : Nat → Int) (s : seam f) (hn : 15 ≤ n) (j : Nat) (hj : j<n+5) :
    along (fun t => f (idx t)) (n+5) j = along f n (idx j) := by
  obtain ⟨a,b⟩ := s
  by_cases lo : j<9
  · simp only [along,idx,if_pos (show j<10 by omega),if_pos (show j-1<10 by omega),
      if_pos (show j+1<10 by omega),if_neg (show j+1≠n+5 by omega),if_neg (show j+1≠n by omega)]
  by_cases edge : j=9 ∨ j=10
  · rcases edge with rfl|rfl <;> norm_num [along,idx,show 10≠n by omega,
      show 6≠n by omega,show 10≠n+5 by omega,show 11≠n+5 by omega,a,b]
  simp only [along,idx,if_neg (show ¬j<10 by omega),if_neg (show ¬ j-1<10 by omega),
    if_neg (show ¬ j+1<10 by omega),if_neg (show j≠0 by omega),if_neg (show j-5≠0 by omega),
    show j-1-5=j-5-1 by omega,show j+1-5=j-5+1 by omega,show (j+1=n+5) ↔ j-5+1=n by omega]

theorem more (f : Nat → Int) (hn : 15 ≤ n) :
    line (fun j => f (idx j)) 0 (n+5) = line f 0 n + line f 5 5 := by
  have a : line (fun j => f (idx j)) 0 10 = line f 0 10 := by
    apply sum_congr rfl
    intro j hj
    simp [idx,mem_range.mp hj]
  have b : line (fun j => f (idx j)) 10 (n-5) = line f 5 (n-5) := by
    apply sum_congr rfl
    intro j _
    simp [idx,show 10+j-5=5+j by omega]
  conv => lhs; arg 3; rw [show n+5=10+(n-5) by omega]
  rw [Ledger.split,Nat.zero_add,a,b]
  have e := Ledger.split f 0 5 (n-5)
  rw [Nat.zero_add,show 5+(n-5)=n by omega] at e
  rw [show (10:Nat)=5+5 by decide,Ledger.split f 0 5 5,Nat.zero_add,e]
  ring
#print axioms more
end RectangleAudit.Pump

