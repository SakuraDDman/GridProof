import PumpGrow
namespace RectangleAudit.Pump
open Ledger Finset StripGeneral.Rectangle
variable {m n : Nat} {x : Plane}
def fill (s : Seed m n x) : Board m n := fun j i =>
  ⟨(x i j).toNat,by have h := (s.ok i j i.isLt j.isLt).2.1; omega⟩

theorem read_fill (s : Seed m n x) (i j : Nat) (hi : i<m) (hj : j<n) :
    (Corner.cell (fill s) (i+1) (j+1):Int) = x i j := by
  rw [Cut.cell_in _ _ _ hi hj]
  exact Int.toNat_of_nonneg (s.ok i j hi hj).1

theorem along_cells (b : Board m n) (i j : Nat) (hi : i<m) (hj : j<n)
    (f : Nat → Int) (read : ∀ k<n, (Corner.cell b (i+1) (k+1) : Int) = f k) :
    along f n j = (Corner.cell b (i+1) j : Int) + Corner.cell b (i+1) (j+2) := by
  unfold along
  congr 1
  · split
    · subst j; rw [Cut.cell_out _ _ _ (by omega)];rfl
    have e := read (j-1) (by omega)
    rw [show j-1+1=j by omega] at e; exact e.symm
  · split
    · rw [Cut.cell_out _ _ _ (by omega)];rfl
    exact (read (j+1) (by omega)).symm

theorem legal (s : Seed m n x) : Legal (fill s) := by
  apply Cut.legal_of_cells
  intro i j hi hj
  have v : along (transpose x j) m i =
      (Corner.cell (fill s) i (j+1) : Int) + Corner.cell (fill s) (i+2) (j+1) := by
    unfold along
    congr 1
    · split
      · subst i; rw [Cut.cell_out _ _ _ (by omega)];rfl
      have e := read_fill s (i-1) j (by omega) hj
      rw [show i-1+1=i by omega] at e; exact e.symm
    · split
      · rw [Cut.cell_out _ _ _ (by omega)];rfl
      exact (read_fill s (i+1) j (by omega) hj).symm
  have p := (s.ok i j hi hj).2.2
  rw [v,along_cells (fill s) i j hi hj (x i) (fun k hk => read_fill s i k hi hk),
    ← read_fill s i j hi hj] at p
  omega

theorem weight (s : Seed m n x) : wt (fill s) = target m n := by
  apply Int.ofNat_inj.mp
  rw [← mass,← s.weight]
  unfold box line
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  have h := (s.ok i j (mem_range.mp hi) (mem_range.mp hj)).1
  simp [cells,value,fill,mem_range.mp hi,mem_range.mp hj,Int.toNat_of_nonneg h,
    List.getD_eq_getElem?_getD]
#print axioms legal
#print axioms weight
end RectangleAudit.Pump
