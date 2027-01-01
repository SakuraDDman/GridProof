import Halves
namespace RectangleAudit.Ledger
open Finset StripGeneral.Rectangle Meeting
variable {h w : ℕ}
theorem digit (x : Board h w) (i j : ℕ) :
    0 ≤ cells x i j ∧ cells x i j ≤ 2 := by
  unfold cells value
  split
  · rename_i hi
    have := (((List.ofFn x).getD j (blank h)) ⟨i,hi⟩).isLt
    omega
  · simp

theorem zeroRow (x : Board (9+h+9) (9+w+9)) (hx : Legal x) {l : ℕ} (hl : l<w)
    (e : center (cells x) h (9+l) = 0) (i : ℕ) (hi : i<h) :
    excess (cells x) (9+i) (9+l) = 0 := by
  unfold center line transpose at e
  exact (sum_eq_zero_iff_of_nonneg (fun j hj => nonnegative x hx (9+j) (9+l)
    (by omega) (by omega) (by have := mem_range.mp hj; omega) (by omega))).mp e i
      (mem_range.mpr hi)

def pack (x : Plane) (a b i : ℕ) :=
  3*(x (9+i) a).toNat + (x (9+i) b).toNat

def six (x : Plane) (a b : ℕ) : Row :=
  [pack x a b 0,pack x a b 1,pack x a b 2,pack x a b 3,pack x a b 4,pack x a b 5]

theorem mod3 (x : Board h w) (a b i : ℕ) :
    pack (cells x) a b i % 3 = (cells x (9+i) b).toNat := by
  have := digit x (9+i) b
  unfold pack
  omega

theorem div3 (x : Board h w) (a b i : ℕ) :
    pack (cells x) a b i / 3 = (cells x (9+i) a).toNat := by
  have := digit x (9+i) b
  unfold pack
  omega

theorem match_board (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (hh : 6 ≤ h) {l : ℕ} (hl : l<w) (e : center (cells x) h (9+l) = 0) :
    match6 (six (cells x) (8+l) (9+l)) (six (cells x) (10+l) (9+l)) = true := by
  have row (k : ℕ) (hk : k < 4) :
      (cells x (9+k) (9+l)).toNat + (cells x (9+(k+1)) (9+l)).toNat +
      (cells x (9+(k+2)) (9+l)).toNat + (cells x (9+(k+1)) (8+l)).toNat +
      (cells x (9+(k+1)) (10+l)).toNat = 2 := by
    have a := zeroRow x hx hl e (k+1) (by omega)
    unfold excess at a
    rw [show 9+(k+1)-1=9+k by omega,show 9+(k+1)+1=9+(k+2) by omega,
        show 9+l-1=8+l by omega, show 9+l+1=10+l by omega] at a
    have := (digit x (9+k) (9+l)).1
    have := (digit x (9+(k+1)) (9+l)).1
    have := (digit x (9+(k+2)) (9+l)).1
    have := (digit x (9+(k+1)) (8+l)).1
    have := (digit x (9+(k+1)) (10+l)).1
    omega
  have values : (six (cells x) (8+l) (9+l)).map (· % 3) =
      (six (cells x) (10+l) (9+l)).map (· % 3) := by simp only [six,List.map_cons,List.map_nil,mod3]
  unfold match6
  rw [values,beq_self_eq_true,Bool.true_and]
  simp only [List.all_cons,List.all_nil,Bool.and_eq_true,beq_iff_eq]
  simp [six, getElem!_pos,mod3,div3]
  exact ⟨row 0 (by decide),row 1 (by decide),row 2 (by decide),row 3 (by decide)⟩

#print axioms match_board
end RectangleAudit.Ledger
