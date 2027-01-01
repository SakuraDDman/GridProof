import Ordinary
import ReplayStepProof
namespace RectangleAudit.Cut
open Finset Ledger Pruning Pruning.ReplayStep
noncomputable section
variable {h : ℕ}

def slice (f : Triple h) (a b i k : ℕ) :=
  (List.range k).map (fun j => pack (cells f) a b (i+j))

def portion (f : Triple h) (i k : ℕ) :=
  ∑ j ∈ range k, excess (cells f) (9+(i+j)) 1

def mid (f : Triple h) (r : ℕ) := (cells f r 1).toNat

theorem slice_step (f : Triple h) (a b i k : ℕ) :
    slice f a b i (k+1) = pack (cells f) a b i :: slice f a b (i+1) k := by
  simp only [slice,List.range_succ_eq_map,List.map_cons,Nat.add_zero,List.map_map,
    Function.comp_def,Nat.succ_eq_add_one]
  congr 2
  funext j
  rw [show i+(j+1)=i+1+j by omega]

theorem slice_pair (id : Ids) (f : Triple h) (j : ℕ) :
    (pair id f (j+1)).2.2 = slice f j (j+1) 0 h := by
  simp only [pair,Physical.word,slice,Nat.add_sub_cancel,Nat.zero_add]

theorem inner_ends (id : Ids) (f : Triple h) (lo : 3 ≤ h) :
    ReplayStep.left (pair id f 1).2.2 0 = Band.inner f false 2 ∧
    ((pair id f 1).2.2.getLastD 0)%3 = Band.inner f true 2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : h ≠ 0)
  constructor
  · rw [slice_pair id f 0,slice_step]
    simp only [ReplayStep.left,List.headD_cons,mod3]
    have e := Band.inner_cell f false 1
    simp only [Band.row,Bool.false_eq_true,if_false] at e
    change (cells f 9 1).toNat = Band.inner f false (1+1)
    rw [← e, Int.toNat_natCast]
  · simp only [pair,Physical.word,List.range_succ,List.map_append,List.map_cons,
      List.map_nil,List.getLastD_concat,mod3]
    have e := Band.inner_cell f true 1
    simp only [Band.row,if_true] at e
    rw [show 9+k.succ+8-9 = 9+k by omega] at e
    change (cells f (9+k) 1).toNat = Band.inner f true (1+1)
    rw [← e,Int.toNat_natCast]

theorem portion_cell (f : Triple h) (hf : ok f) (i : ℕ) (hi : i < h) :
    0 ≤ excess (cells f) (9+i) 1 := by
  have him : 9+i < 9+h+9 := by omega
  have him' : 9+i+1 < 9+h+9 := by omega
  have e := hf ⟨9+i,him⟩
  simp [excess,cells,List.getD_eq_getElem?_getD,StripGeneral.Rectangle.value,
    him,him'] at e ⊢
  omega

theorem portion_nonneg (f : Triple h) (hf : ok f) (i k : ℕ) (len : i+k ≤ h) :
    0 ≤ portion f i k := by
  apply sum_nonneg
  intro j hj
  exact portion_cell f hf _ (by have := mem_range.mp hj; omega)

theorem portion_step (f : Triple h) (hf : ok f) (i k : ℕ) (len : i+(k+1) ≤ h) :
    (portion f i (k+1)).toNat =
      (excess (cells f) (9+i) 1).toNat + (portion f (i+1) k).toNat := by
  have e : portion f i (k+1) = portion f (i+1) k + excess (cells f) (9+i) 1 := by
    unfold portion
    rw [sum_range_succ']
    simp only [Nat.add_zero]
    congr 1
    apply sum_congr rfl
    intro j _
    rw [show i+(j+1) = i+1+j by omega]
  have := portion_cell f hf i (by omega)
  have := portion_nonneg f hf (i+1) k (by omega)
  omega

theorem lower_neighbor (f : Triple h) (i k : ℕ) (eq : i+k=h) :
    ReplayStep.left (slice f 0 1 i k) (mid f (9+h)) = mid f (9+i) := by
  cases k with
  | zero =>
    rw [Nat.add_zero] at eq
    subst i
    have := digit f (9+h) 1
    simp [ReplayStep.left,slice,mid]
    omega
  | succ k =>
    rw [slice_step]
    simp only [ReplayStep.left,List.headD_cons,mod3,mid]

theorem center_slice (f : Triple h) (hf : ok f) (i k : ℕ) (len : i+k=h) :
    Center (mid f (9+h)) (mid f (8+i)) (slice f 0 1 i k) (slice f 1 2 i k)
      (portion f i k).toNat := by
  induction k generalizing i with
  | zero =>
    simp only [slice,portion,List.range_zero,List.map_nil,range_zero,sum_empty,
      Int.toNat_zero]
    exact Center.nil
  | succ k ih =>
    rw [slice_step,slice_step,portion_step f hf i k (by omega)]
    have enc : pack (cells f) 1 2 i =
        3 * (pack (cells f) 0 1 i % 3) + (cells f (9+i) 2).toNat := by
      rw [mod3]
      rfl
    rw [enc]
    apply Center.cons
    · have := digit f (9+i) 2
      omega
    · rw [ReplayStep.cross,lower_neighbor f (i+1) k (by omega),mod3,div3]
      have e := portion_cell f hf i (by omega)
      unfold mid
      have := digit f (8+i) 1
      have := digit f (9+i) 0
      have := digit f (9+i) 1
      have := digit f (9+i) 2
      have := digit f (9+(i+1)) 1
      unfold excess at e ⊢
      rw [show 9+i-1 = 8+i by omega,show 9+i+1=9+(i+1) by omega,
        show 1-1=0 by decide, show 1+1=2 by decide] at e ⊢
      omega
    · rw [mod3]
      have a := ih (i+1) (by omega)
      rw [show 8+(i+1)=9+i by omega] at a
      exact a

theorem center_step (id : Ids) (f : Triple h) (hf : ok f) :
    Center ((Band.seq f true 2).last 8).val ((Band.seq f false 2).last 8).val
      (pair id f 1).2.2 (pair id f 2).2.2 ((center (cells f) h 1).toNat) := by
  have e := center_slice f hf 0 h (by omega)
  have a := Band.vec_cell f false 1 8
  have b := Band.vec_cell f true 1 8
  change (((Band.seq f false 2).last 8).val : ℤ) = cells f 8 1 at a
  change (((Band.seq f true 2).last 8).val : ℤ) = cells f (9+h+8-8) 1 at b
  rw [show 9+h+8-8 = 9+h by omega] at b
  rw [slice_pair id f 0, slice_pair id f 1]
  simp only [portion,mid,Nat.zero_add,Nat.add_zero] at e
  unfold center line transpose
  rw [← a,← b,Int.toNat_natCast,Int.toNat_natCast] at e
  exact e

#print axioms inner_ends
#print axioms center_slice
#print axioms center_step
end
end RectangleAudit.Cut
