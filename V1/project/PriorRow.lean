import Prior
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m n : Nat} (lo : 14 ≤ m) (x : Board m n)
def assumed (m : Nat) (s t : State 9) (i : Nat) : Int :=
  if h : i<9 then prior s ⟨i,h⟩ else
  if k : m-1-i<9 then prior t ⟨m-1-i,k⟩ else 0
def inferred (t : Nat) := assumed m (state lo x false t) (state lo x true t)

theorem local_prior (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n)
    (b : Bool) (i : Fin 9) (a : 5 ≤ rowAt m b i.val) :
    let j := rowAt m b i.val
    let u : Int := prior (state lo x b t) i
    u ≤ line x (t-1) j ∧ 2 ≤ u + line x t j + line x (t+1) j + line x t (j-1) + line x t (j+1) := by
  have e := prior_cover lo x hx b t l r i
  have q := adjacent_cells lo x b t i
  dsimp only at q
  rw [if_neg (by omega : rowAt m b i.val ≠ 0)] at q
  have y (s : Nat) : value (raw x s) (rowAt m b i.val) = (lane lo x b s i).val := by
    rw [← vec_value lo x b s i.val i.isLt]
    simp [value,i.isLt,lane]
  dsimp only [line]
  rw [y (t-1),y t,y (t+1)]
  constructor
  · rw [prior_exact]; omega
  omega

theorem inferred_ok (hi : m ≤ 17) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n)
    (i : Nat) (a : 5 ≤ i) (b : i < 12) :
    inferred lo x t i ≤ line x (t-1) i ∧
    2 ≤ inferred lo x t i + line x t i + line x (t+1) i + line x t (i-1) + line x t (i+1) := by
  unfold inferred assumed
  split
  next h => exact local_prior lo x hx t l r false ⟨i,h⟩ a
  next h =>
    rw [dif_pos (by omega : m-1-i<9)]
    let k : Fin 9 := ⟨m-1-i,by omega⟩
    have e : rowAt m true k.val = i := by simp [rowAt,k]; omega
    have u := local_prior lo x hx t l r true k (by rw [e]; exact a)
    rw [e] at u
    exact u
#print axioms inferred_ok
end
end RectangleAudit.Double
