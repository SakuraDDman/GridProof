import SmallMany
import BoardCount
open StripGeneral.Rectangle
namespace RectangleAudit.Small
noncomputable section
open Classical
def light (m n : Nat) := (feasible m n).filter fun x => wt x ≤ smallTarget m n

theorem list_board {m n : Nat} {w : Word m} (e : LegalFrom (blank m) w)
    (h : w.length = n) (t : total w ≤ 20) : w ∈ (light m n).image List.ofFn := by
  subst n
  let b : Board m w.length := w.get
  have a : List.ofFn b = w := List.ofFn_get w
  refine Finset.mem_image.mpr ⟨b,?_,a⟩
  rw [light,Finset.mem_filter,feasible,Finset.mem_filter,Legal,wt,a]
  refine ⟨⟨Finset.mem_univ _,e⟩,?_⟩
  rw [total_eq] at t
  unfold smallTarget
  rw [show ((2*(m:Int)+2)*(w.length:Int)) = (((2*m+2)*w.length:Nat):Int) by simp] at t
  omega

theorem many_boards (m n : Nat) (hm : m=11 ∨ m=12) (hn : 33 ≤ n) :
    ∃ k : Nat, n ≤ 5*k+33 ∧ (pell k).1 ≤ 24*(light m n).card := by
  obtain ⟨k,xs,u,v,w,h⟩ := both m n hm hn
  have sub : xs.toFinset ⊆ (light m n).image List.ofFn := by
    intro z hz
    obtain ⟨a,b,c⟩ := h z (List.mem_toFinset.mp hz)
    exact list_board a b c
  have l := (Finset.card_le_card sub).trans Finset.card_image_le
  rw [List.toFinset_card_of_nodup u] at l
  exact ⟨k,v,by omega⟩

theorem positive (k : Nat) : 1 ≤ (pell k).1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [pell]; dsimp; omega

theorem board_upper (m n : Nat) (hm : m=11 ∨ m=12) (hn : 33 ≤ n) :
    G m n ≤ smallTarget m n := by
  obtain ⟨k,_,v⟩ := many_boards m n hm hn
  have p := positive k
  obtain ⟨b,hb⟩ := Finset.card_pos.mp (show 0 < (light m n).card by omega)
  obtain ⟨e,t⟩ := Finset.mem_filter.mp hb
  exact (Finset.inf'_le wt e).trans t

theorem board_exact (m n : Nat) (hm : m=11 ∨ m=12) (hn : 4426 ≤ n) (P : Price m) :
    G m n = smallTarget m n := by
  apply le_antisymm (board_upper m n hm (by omega))
  apply Finset.le_inf'
  intro x hx
  obtain ⟨_,e⟩ := Finset.mem_filter.mp hx
  have t := minimum_bound P hm (List.ofFn x) (by simpa using hn) e
  rw [List.length_ofFn] at t
  exact t

theorem optimal_count (m n : Nat) (hm : m=11 ∨ m=12) (hn : 4426 ≤ n) (P : Price m) :
    (light m n).card = A m 0 n := by
  unfold light A
  rw [board_exact m n hm hn P,Nat.add_zero]
  congr 1
  ext x
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨h,e⟩
    have u : G m n ≤ wt x := Finset.inf'_le wt h
    rw [board_exact m n hm hn P] at u
    exact ⟨h,le_antisymm e u⟩
  exact fun h => ⟨h.1,h.2.le⟩
end
#print axioms many_boards
#print axioms board_upper
#print axioms board_exact
#print axioms optimal_count
end RectangleAudit.Small

