import Closure
import Growth
import Mathlib.Data.Fintype.Pi
open StripGeneral.Rectangle Filter Topology
namespace RectangleAudit
noncomputable section
open Classical

abbrev Board (m n : ℕ) := Fin n → Col m

def Legal {m n : ℕ} (x : Board m n) : Prop :=
  LegalFrom (blank m) (List.ofFn x)

def wt {m n : ℕ} (x : Board m n) := ((List.ofFn x).map weight).sum

def feasible (m n : ℕ) : Finset (Board m n) :=
  Finset.univ.filter Legal

theorem legalFull (m : ℕ) (l : List (Col m)) (a : Col m)
    (h : ∀ b ∈ l, b = full m) : LegalFrom a l := by
  induction l generalizing a with
  | nil => trivial
  | cons b bs ih =>
    rw [LegalFrom,h b (by simp)]
    constructor
    · intro i
      simp only [full]
      omega
    · exact ih _ (fun c hc => h c (by simp [hc]))

theorem nonempty (m n : ℕ) : (feasible m n).Nonempty := by
  refine ⟨fun _ => full m, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩⟩
  apply legalFull
  simp

def G (m n : ℕ) := (feasible m n).inf' (nonempty m n) wt

def A (m j n : ℕ) :=
  ((feasible m n).filter (fun x => wt x = G m n + j)).card

theorem weight_iff {m n : ℕ} (w : ℕ) :
    G m n = w ↔ (∀ x : Board m n, Legal x → w ≤ wt x) ∧
      ∃ x : Board m n, Legal x ∧ wt x = w := by
  have e : ∀ x : Board m n, x ∈ feasible m n ↔ Legal x := by simp [feasible]
  obtain ⟨x,hx,h⟩ := Finset.exists_mem_eq_inf' (nonempty m n) wt
  change G m n = wt x at h
  constructor
  · intro he
    subst w
    exact ⟨fun y hy => Finset.inf'_le wt ((e y).mpr hy), x, (e x).mp hx,h.symm⟩
  · rintro ⟨lb,y,hy,eq⟩
    exact le_antisymm (eq ▸ (show G m n ≤ wt y from Finset.inf'_le wt ((e y).mpr hy)))
      (h.symm ▸ lb x ((e x).mp hx))

theorem root_of_bounds (m j : ℕ) {c C : ℝ} (hc : 0 < c) (hC : 0 < C) (k : ℕ)
    (bounds : ∀ᶠ (n : ℕ) in atTop, c * (n:ℝ)^j * Growth.rho^n ≤ (A m j n:ℝ) ∧
      (A m j n:ℝ) ≤ C * (n:ℝ)^k * Growth.rho^n) :
    Tendsto (fun n : ℕ => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) :=
  Growth.squeeze (A m j) hc hC j k bounds

#print axioms weight_iff
#print axioms root_of_bounds
end
end RectangleAudit

