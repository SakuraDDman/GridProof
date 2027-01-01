import SeedLedger
import Counting
namespace RectangleAudit.Grid
open Finset Classical
noncomputable section
abbrev Filling (m n : ℕ) := Fin n → Fin m → Fin 3
variable {m n : ℕ}

-- Physical coordinates are 1 through m and 1 through n.
def pad (x : Filling m n) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | _, 0 => 0
  | i+1,j+1 => if hi : i<m then if hj : j<n then (x ⟨j,hj⟩ ⟨i,hi⟩).val else 0 else 0

def dominates (x : Filling m n) : Prop :=
  ∀ i j : ℕ, i<m → j<n →
    2 ≤ pad x (i+1) (j+1) + pad x i (j+1) + pad x (i+2) (j+1)
      + pad x (i+1) j + pad x (i+1) (j+2)

def mass (x : Filling m n) := ∑ j : Fin n, ∑ i : Fin m, (x j i).val
def best (x : Filling m n) : Prop :=
  dominates x ∧ ∀ y : Filling m n, dominates y → mass x ≤ mass y

def number (m n j : ℕ) :=
  (univ.filter (fun x : Filling m n =>
    dominates x ∧ ∃ y : Filling m n, best y ∧ mass x = mass y + j)).card

theorem outside (x : Filling m n) (i j : ℕ) : pad x i j = Corner.cell x i j := by
  cases i with
  | zero => exact (Cut.cell_out x _ _ (by omega)).symm
  | succ i =>
    cases j with
    | zero => exact (Cut.cell_out x _ _ (by omega)).symm
    | succ j =>
      rw [pad]
      by_cases hi : i<m
      · rw [dif_pos hi]
        by_cases hj : j<n
        · rw [dif_pos hj,Cut.cell_in x _ _ hi hj]
        rw [dif_neg hj,Cut.cell_out x _ _ (by omega)]
      rw [dif_neg hi,Cut.cell_out x _ _ (by omega)]

theorem admissible (x : Filling m n) : dominates x ↔ Legal x := by
  simp only [dominates,outside]
  exact ⟨Cut.legal_of_cells x,Corner.cross x⟩

theorem sum_eq (x : Filling m n) : mass x = wt x := by
  rw [Counting.total,Fintype.sum_prod_type]
  rfl

theorem best_iff (x : Filling m n) : best x ↔ Legal x ∧ wt x = G m n := by
  have g := (weight_iff (m:=m) (n:=n) _).mp rfl
  simp only [best,admissible,sum_eq]
  constructor
  · rintro ⟨a,b⟩
    obtain ⟨y,u,v⟩ := g.2
    exact ⟨a,le_antisymm ((b y u).trans v.le) (g.1 x a)⟩
  rintro ⟨a,e⟩
  exact ⟨a,fun y hy => e.le.trans (g.1 _ hy)⟩

theorem count_eq (m n j : ℕ) : number m n j = A m j n := by
  unfold number A
  apply congrArg Finset.card
  ext x
  simp only [mem_filter,mem_univ,true_and,admissible,best_iff,sum_eq,feasible]
  constructor
  · rintro ⟨h,y,⟨_,v⟩,u⟩
    exact ⟨h,by rw [u,v]⟩
  rintro ⟨h,u⟩
  obtain ⟨y,a,v⟩ := ((weight_iff (m:=m) (n:=n) _).mp rfl).2
  exact ⟨h,y,⟨a,v⟩,by rw [u,v]⟩

theorem optimal_count (m n : ℕ) :
    (univ.filter (fun x : Filling m n => best x)).card = A m 0 n := by
  unfold A
  apply congrArg Finset.card
  ext x
  simp only [feasible,mem_filter,mem_univ,true_and,best_iff,Nat.add_zero]

#print axioms best_iff
#print axioms count_eq
#print axioms optimal_count
end
end RectangleAudit.Grid
