import Bridge
import Ledger

/-! One-based transition positions t = 1,...,n-1.  A marked transition can
block starts s with s ≤ t ≤ s+12. Only a run's first position needs the whole
interval. At the left endpoint we need just {1}. -/
namespace RectangleAudit.Window
noncomputable section
open Finset Classical

structure Side where
  selected : ℕ → Prop
  inCore : ℕ → Prop
  target : ∀ t, selected t → inCore (t+1)
  extra : ℕ → ℕ

def positions (n : ℕ) := Icc 1 (n-1)
def starts (n : ℕ) := Icc 10 (n-21)
def band (t : ℕ) := Icc (t-12) t

def tariff (good core : Prop) : ℕ :=
  if good then 0 else if core then 13 else 1

def charge (a : Side) (t : ℕ) : ℕ :=
  tariff (a.selected t) (a.inCore t)

def covers (a : Side) (t : ℕ) : Finset ℕ :=
  if a.selected t then ∅ else if a.inCore t then band t else {t}

def score (n : ℕ) (a : Side) := ∑ t ∈ positions n, charge a t
def blocked (n : ℕ) (a : Side) := (positions n).biUnion (covers a)

theorem band_le (t : ℕ) : (band t).card ≤ 13 := by
  rw [band, Nat.card_Icc]
  omega

theorem card_covers (a : Side) (t : ℕ) : (covers a t).card ≤ charge a t := by
  by_cases h : a.selected t
  · simp [covers, charge, tariff, h]
  by_cases e : a.inCore t
  · simpa [covers, charge, tariff, h, e] using band_le t
  simp [covers, charge, tariff, h, e]

theorem blocked_le (n : ℕ) (a : Side) : (blocked n a).card ≤ score n a :=
  (card_biUnion_le).trans (sum_le_sum fun t _ => card_covers a t)

theorem run_coverage (n : ℕ) (a : Side) (s t : ℕ)
    (hs : 1 ≤ s) (hst : s ≤ t) (he : t ≤ s+12)
    (ht : t ≤ n-1) (hb : ¬a.selected t) : s ∈ blocked n a := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hc : a.inCore (t+1)
    · refine mem_biUnion.mpr ⟨t+1, mem_Icc.mpr ⟨by omega, ht⟩, ?_⟩
      rw [covers, if_neg hb, if_pos hc]
      exact mem_Icc.mpr ⟨by omega, hst⟩
    by_cases eq : s = t+1
    · refine mem_biUnion.mpr ⟨t+1, mem_Icc.mpr ⟨by omega, ht⟩, ?_⟩
      simp [covers, hb, hc, eq]
    exact ih (by omega) (by omega) (by omega) (fun h => hc (a.target t h))

def penalty (p : ℕ → ℕ) (t : ℕ) : Finset ℕ :=
  if p t = 0 then ∅ else band t

def total (n : ℕ) (p : ℕ → ℕ) := ∑ t ∈ positions n, p t

def marked (n : ℕ) (p : ℕ → ℕ) := (positions n).biUnion (penalty p)

theorem marked_le (n : ℕ) (p : ℕ → ℕ) : (marked n p).card ≤ 13 * total n p := by
  rw [total, mul_sum]
  apply card_biUnion_le.trans
  apply sum_le_sum
  intro t _
  by_cases h : p t = 0
  · simp [penalty, h]
  rw [penalty, if_neg h]
  have := band_le t
  omega

theorem zero_of_unmarked {n s t : ℕ} {p : ℕ → ℕ}
    (hs : 1 ≤ s) (hst : s ≤ t) (he : t ≤ s + 12)
    (ht : t ≤ n-1) (h : s ∉ marked n p) : p t = 0 := by
  by_contra hp
  apply h
  refine mem_biUnion.mpr ⟨t, mem_Icc.mpr ⟨by omega, ht⟩, ?_⟩
  rw [penalty, if_neg hp]
  exact mem_Icc.mpr ⟨by omega, hst⟩

def bad (n : ℕ) (a b : Side) (e : ℕ → ℕ) :=
  (blocked n a ∪ blocked n b) ∪ (marked n a.extra ∪ marked n b.extra) ∪ marked n e

theorem union_le (n : ℕ) (a b : Side) (e : ℕ → ℕ) :
    (bad n a b e).card ≤ score n a + score n b +
      13 * (total n a.extra + total n b.extra + total n e) := by
  unfold bad
  have h₁ := card_union_le (blocked n a) (blocked n b)
  have h₂ := card_union_le (marked n a.extra) (marked n b.extra)
  have h₃ := card_union_le (blocked n a ∪ blocked n b)
      (marked n a.extra ∪ marked n b.extra)
  apply (card_union_le _ _).trans
  have h₄ := blocked_le n a
  have h₅ := blocked_le n b
  have h₆ := marked_le n a.extra
  have h₇ := marked_le n b.extra
  have h₈ := marked_le n e
  omega

def Clean (a b : Side) (e : ℕ → ℕ) (s : ℕ) : Prop :=
  ∀ t, s ≤ t → t ≤ s+12 →
    a.selected t ∧ b.selected t ∧ a.extra t = 0 ∧ b.extra t = 0 ∧ e t = 0

theorem clean_of_outside {n s : ℕ} {a b : Side} {e : ℕ → ℕ}
    (hs : s ∈ starts n) (h : s ∉ bad n a b e) : Clean a b e s := by
  obtain ⟨lo,hi⟩ := mem_Icc.mp hs
  intro t hst he
  have ht : t ≤ n-1 := by omega
  simp only [bad, mem_union, not_or] at h
  exact ⟨Classical.byContradiction fun u => h.1.1.1 (run_coverage n a s t (by omega) hst he ht u),
    Classical.byContradiction fun u => h.1.1.2 (run_coverage n b s t (by omega) hst he ht u),
    zero_of_unmarked (by omega) hst he ht h.1.2.1,
    zero_of_unmarked (by omega) hst he ht h.1.2.2,
    zero_of_unmarked (by omega) hst he ht h.2⟩

theorem common_of_budget (n : ℕ) (a b : Side) (e : ℕ → ℕ) (F : ℤ)
    (hn : 470 ≤ n) (hf : F ≤ -5)
    (hb : (score n a : ℤ) + score n b +
      17 * ((total n a.extra : ℤ) + total n b.extra + total n e)
        ≤ 17 * (44 + F) - 224) :
    ∃ s, 10 ≤ s ∧ s+12 ≤ n-9 ∧ 16 ≤ s+6 ∧ 16 ≤ n+1-(s+6) ∧ Clean a b e s := by
  have ub := union_le n a b e
  have cnt : (starts n).card = n - 30 := by
    rw [starts, Nat.card_Icc]
    omega
  have few : (bad n a b e).card ≤ 439 := by omega
  have miss : ¬ starts n ⊆ bad n a b e := by
    intro h
    have := card_le_card h
    omega
  obtain ⟨s,hs,hout⟩ := Finset.not_subset.mp miss
  obtain ⟨h₁,h₂⟩ := mem_Icc.mp hs
  exact ⟨s,h₁,by omega,by omega,by omega,clean_of_outside hs hout⟩

/-- A full closed band pays its score plus 17 for each excess unit. -/
def FullBound (n : ℕ) (a : Side) (B : ℤ) : Prop :=
  112 + (score n a : ℤ) + 17 * total n a.extra ≤ 17 * B

/-- The four strip discrepancies sum to F+36 after adding central excess.
The central excess profile is zero outside the central columns. -/
def Accounting (n : ℕ) (e : ℕ → ℕ) (F top bottom left right : ℤ) : Prop :=
  top + bottom + left + right + total n e = F + 36

theorem common_of_lighter {m n : ℕ} (x : Board m n)
    (a b : Side) (e : ℕ → ℕ) (top bottom left right : ℤ)
    (hn : 470 ≤ n) (hw : wt x < RectangleAudit.target m n)
    (ha : FullBound n a top) (hb : FullBound n b bottom)
    (hl : -4 ≤ left) (hr : -4 ≤ right)
    (haudit : Accounting n e (5 * (wt x : ℤ) - ↑(2*m*n+2*m+2*n : ℕ))
      top bottom left right) :
    ∃ s, 10 ≤ s ∧ s+12 ≤ n-9 ∧ 16 ≤ s+6 ∧ 16 ≤ n+1-(s+6) ∧ Clean a b e s := by
  apply common_of_budget n a b e (5 * (wt x : ℤ) - ↑(2*m*n+2*m+2*n : ℕ)) hn
  · unfold RectangleAudit.target at hw
    omega
  · unfold FullBound at ha hb
    unfold Accounting at haudit
    omega

/-- Finite Bellman obligations. Index 40 holds the *closed* lower bound h.
The short inequality with k=39 also holds because h ≤ T^40 h₀.
No obligation refers to a path length greater than forty. -/
structure Certificate (α : Type) where
  D : α → ℤ
  first : α → Prop
  last : α → ℕ → Prop
  edge : α → α → Prop
  core : α → Prop
  good : α → α → Prop
  enters : ∀ u v, good u v → core v
  z : α → α → ℕ
  V : ℕ → α → ℤ
  startBound : ∀ u, first u → 112 ≤ 17 * D u + V 40 u
  endBound : ∀ u x, last u x → V 0 u ≤ 17 * (x : ℤ)
  step : ∀ u v, edge u v → ∀ k : ℕ, k ≤ 40 →
    V (min 40 (k+1)) u ≤
      17 * (D v + z u v) -
      (tariff (good u v) (core u) : ℤ) + V k v

variable {α : Type}

def along (C : Certificate α) (u : ℕ → α) (x : ℕ → ℕ) : Side where
  selected t := C.good (u t) (u (t+1))
  inCore t := C.core (u t)
  target _ := C.enters _ _
  extra t := x t - C.z (u t) (u (t+1))

structure Path (C : Certificate α) (u : ℕ → α) (x : ℕ → ℕ) (n : ℕ) : Prop where
  start : C.first (u 1)
  finish : C.last (u n) (x n)
  edge : ∀ t ∈ positions n, C.edge (u t) (u (t+1))
  paid : ∀ t ∈ positions n, C.z (u t) (u (t+1)) ≤ x t

def discrepancy (C : Certificate α) (u : ℕ → α) (x : ℕ → ℕ) (n : ℕ) : ℤ :=
  C.D (u 1) + (∑ t ∈ positions n, (C.D (u (t+1)) + (x t : ℤ))) + x n

theorem telescope {C : Certificate α} {n : ℕ} {u : ℕ → α} {x : ℕ → ℕ}
    (p : Path C u x n) (hn : 41 ≤ n) :
    FullBound n (along C u x) (discrepancy C u x n) := by
  let f := fun t => C.V (min 40 (n-t)) (u t)
  have first : 112 ≤ 17 * C.D (u 1) + f 1 := by
    dsimp [f]
    rw [show min 40 (n-1) = 40 by omega]
    exact C.startBound _ p.start
  have last : f n ≤ 17 * (x n : ℤ) := by
    simpa [f] using C.endBound _ _ p.finish
  have localBound (t : ℕ) (ht : t ∈ positions n) :
      (charge (along C u x) t : ℤ) + 17 * (along C u x).extra t ≤
      17 * (C.D (u (t+1)) + x t) + (f (t+1) - f t) := by
    have h := C.step _ _ (p.edge t ht) (min 40 (n-(t+1))) (by omega)
    have hz := p.paid t ht
    have := mem_Icc.mp ht
    rw [show min 40 (min 40 (n-(t+1))+1) = min 40 (n-t) by omega] at h
    unfold charge
    dsimp [along, f]
    omega
  have hsum := sum_le_sum localBound
  have telescoped : ∑ t ∈ positions n, (f (t+1) - f t) = f n - f 1 := by
    rw [positions, sum_Icc_sub (by omega : 1 ≤ n-1), show n-1+1 = n by omega]
  rw [sum_add_distrib, sum_add_distrib, telescoped, ← mul_sum, ← mul_sum,
      ← Nat.cast_sum, ← Nat.cast_sum] at hsum
  unfold FullBound discrepancy score total
  omega

open Ledger
variable {m n : ℕ}

def column (x : Board m n) (t : ℕ) : ℕ :=
  if t ∈ Ico 10 (n-8) then
    ∑ i ∈ range (m-18), (excess (cells x) (9+i) (t-1)).toNat
  else 0

theorem column_sum (x : Board m n) (hx : Legal x) :
    (total n (column x) : ℤ) = box (excess (cells x)) 9 9 (m-18) (n-18) := by
  have sub : Ico 10 (n-8) ⊆ positions n := by
    intro t ht
    obtain ⟨l,r⟩ := mem_Ico.mp ht
    exact mem_Icc.mpr ⟨by omega,by omega⟩
  have eq : total n (column x) = ∑ t ∈ Ico 10 (n-8), column x t := by
    symm
    exact sum_subset sub (fun t _ h => by simp [column,h])
  rw [eq, sum_Ico_eq_sum_range, show n-8-10 = n-18 by omega, Nat.cast_sum, swap]
  unfold box line transpose
  apply sum_congr rfl
  intro j hj
  have hj' := mem_range.mp hj
  rw [column, if_pos (mem_Ico.mpr ⟨by omega,by omega⟩), Nat.cast_sum]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  rw [show 10+j-1 = 9+j by omega, Int.toNat_of_nonneg
    (Ledger.nonnegative x hx _ _ (by omega) (by omega) (by omega) (by omega))]

theorem column_zero (x : Board m n) (hx : Legal x) (t : ℕ)
    (lo : 10 ≤ t) (hi : t ≤ n-9) (hz : column x t = 0) :
    ∀ i < m-18, excess (cells x) (9+i) (t-1) = 0 := by
  intro i h
  rw [column, if_pos (mem_Ico.mpr ⟨lo,by omega⟩)] at hz
  have z := (sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp hz i (mem_range.mpr h)
  have nn := Ledger.nonnegative x hx (9+i) (t-1) (by omega) (by omega) (by omega) (by omega)
  omega

/-- The board is zero-based, but t is a one-based transition start. The
remaining inputs are the finite strip certificate, two realizing paths,
two free-end bounds and the full-strip accounting equation. -/
theorem common_on_board (x : Board m n) (hx : Legal x)
    (hn : 470 ≤ n) (hw : wt x < RectangleAudit.target m n)
    {C : Certificate α} {u v : ℕ → α} {r q : ℕ → ℕ}
    (top : Path C u r n) (bottom : Path C v q n)
    (left right : ℤ) (hl : -4 ≤ left) (hr : -4 ≤ right)
    (account : discrepancy C u r n + discrepancy C v q n + left + right +
      box (excess (cells x)) 9 9 (m-18) (n-18) =
      5 * (wt x : ℤ) - ↑(2*m*n+2*m+2*n : ℕ) + 36) :
    ∃ s, 10 ≤ s ∧ s+12 ≤ n-9 ∧ 16 ≤ s+6 ∧ 16 ≤ n+1-(s+6) ∧
      ∀ t, s ≤ t → t ≤ s+12 →
        C.good (u t) (u (t+1)) ∧ C.good (v t) (v (t+1)) ∧
        r t = C.z (u t) (u (t+1)) ∧ q t = C.z (v t) (v (t+1)) ∧
        ∀ i < m-18, excess (cells x) (9+i) (t-1) = 0 := by
  rw [← column_sum x hx] at account
  obtain ⟨s,h₁,h₂,h₃,h₄,clean⟩ :=
    common_of_lighter x _ _ (column x) _ _ left right hn hw
      (telescope top (by omega)) (telescope bottom (by omega)) hl hr account
  refine ⟨s,h₁,h₂,h₃,h₄,?_⟩
  intro t hst he
  obtain ⟨ua,vb,uz,vz,cz⟩ := clean t hst he
  have ht : t ∈ positions n := mem_Icc.mpr ⟨by omega,by omega⟩
  have a := top.paid t ht
  have b := bottom.paid t ht
  dsimp [along] at uz vz
  exact ⟨ua,vb,by omega,by omega,column_zero x hx t (by omega) (by omega) cz⟩

#print axioms column_sum
#print axioms common_on_board

/-- Flux through the two horizontal bands over a column interval. -/
def fluxAt (f : Plane) (h a l : ℕ) : ℤ :=
  line (f 8) a l - line (f 9) a l +
  line (f (8+h+1)) a l - line (f (8+h)) a l

def closedPair (f : Plane) (h w : ℕ) : ℤ :=
  5 * (box f 0 0 9 (9+w+9) + box f (9+h) 0 9 (9+w+9)) -
  38 * ((9:ℤ)+w+9) - fluxAt f h 0 (9+w+9)

def freePair (f : Plane) (h w : ℕ) : ℤ :=
  sides (transpose f) w h + fluxAt f h 0 9 + fluxAt f h (9+w) 9

theorem full_account (x : Board (9+m+9) (9+n+9)) :
    closedPair (cells x) m n + freePair (cells x) m n +
      box (excess (cells x)) 9 9 m n =
    5*(wt x : ℤ) - ↑(2*(9+m+9)*(9+n+9)+2*(9+m+9)+2*(9+n+9) : ℕ) + 36 := by
  rw [board_partition]
  unfold closedPair freePair corner sides correction fluxAt
  rw [cols (cells x) 0 0 9 (9+n) 9, cols (cells x) 0 0 9 9 n,
      cols (cells x) (9+m) 0 9 (9+n) 9, cols (cells x) (9+m) 0 9 9 n]
  simp only [split, Nat.zero_add]
  ring

#print axioms full_account

#print axioms run_coverage
#print axioms union_le
#print axioms common_of_lighter
#print axioms telescope
end
end RectangleAudit.Window
