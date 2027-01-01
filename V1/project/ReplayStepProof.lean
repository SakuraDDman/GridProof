import ReplayStep
namespace RectangleAudit.Pruning.ReplayStep
open Meeting ReplayData

/-- All local central-cell choices, with the sum of closed-cross excesses. -/
inductive Center (down : ℕ) : ℕ → Row → Row → ℕ → Prop
  | nil {up : ℕ} : Center down up [] [] 0
  | cons {up b c e t : ℕ} {xs ys : Row} :
      c ≤ 2 → cross up b xs down + c = 2 + e →
      Center down (b%3) xs ys t →
      Center down up (b::xs) ((3*(b%3)+c)::ys) (e+t)

theorem Center.unique {a d e : ℕ} {xs ys : Row}
    (r : Center d a xs ys e) (h : e = 0) : ys = advanceWord d a xs := by
  induction r with
  | nil => rfl
  | @cons up b c e t xs ys hc eq r ih =>
    rw [advanceWord,ih (by omega),show c = 2 - cross up b xs d by omega]

abbrev ArcRel := ℕ → ℕ → ℕ → ℕ → Prop

/-- Only low-priced arcs from these thirty IDs with a particular inner
    neighbor are needed. Cost is natural by the strip potential inequality. -/
def SmallOnly (rel : ArcRel) := ∀ i ∈ keys, ∀ j w,
  rel i (lookup i).x j w → w ≤ 2 → j ∈ (lookup i).next

inductive Move (rel : ArcRel) : Key → Key → ℕ → Prop
  | make {s : Key} {l r u v e : ℕ} {out : Row} :
    rel s.1 (left s.2.2 0) l u →
    rel s.2.1 ((s.2.2.getLastD 0)%3) r v →
    Center (inner s.2.1) (inner s.1) s.2.2 out e →
    Move rel s (l,r,out) (u+v+17*e)

variable {rel : ArcRel} {m i : ℕ} {s t : Key} {p : ℤ} {w : ℕ}

theorem table_step (lo : 21 ≤ m) (hi : m ≤ 63) (h : m%5 = 4)
    (phase : i < 5) (src : (s,p) ∈ terminal m i) :
    rowCheck (s,p) (terminal m (i+1)) = true := by
  have ht := List.all_eq_true.mp checked ((m-24)/5) (List.mem_range.mpr (by omega))
  change check (24+5*((m-24)/5)) = true at ht
  rw [show 24+5*((m-24)/5) = m by omega] at ht
  exact List.all_eq_true.mp (List.all_eq_true.mp ht i (List.mem_range.mpr phase)) (s,p) src

theorem one_step (small : SmallOnly rel) (lo : 21 ≤ m) (hi : m ≤ 63) (h : m%5 = 4)
    (phase : i < 5) (src : (s,p) ∈ terminal m i)
    (a : Move rel s t w) (afford : p + w ≤ -67) :
    (t,p) ∈ terminal m (i+1) := by
  have ok := table_step lo hi h phase src
  simp only [rowCheck, Bool.and_eq_true, decide_eq_true_eq] at ok
  obtain ⟨⟨cost,ml,mr,el,er⟩,next⟩ := ok
  cases a with
  | @make l r u v e out hl hr hc =>
    rw [← el] at hl
    rw [← er] at hr
    have lmem := small _ ml l u hl (by omega)
    have rmem := small _ mr r v hr (by omega)
    rw [hc.unique (by omega)]
    exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp next l lmem) r rmem)

/-- The source of a tail walk must already be covered by the column-16
    certificate. No reverse coverage or attainment hypothesis is needed. -/
inductive Tail (rel : ArcRel) (m : ℕ) : ℕ → Key → ℤ → Prop
  | first {s : Key} {p : ℤ} : Has (terminal m 0) s p → Tail rel m 0 s p
  | step {k : ℕ} {s : Key} {p : ℤ} {t : Key} {w : ℕ} : Tail rel m k s p → Move rel s t w →
      Tail rel m (k+1) t (p+w)

theorem invariant (small : SmallOnly rel) (lo : 21 ≤ m) (hi : m ≤ 63)
    (h : m%5 = 4) {k : ℕ} (r : Tail rel m k s p) (cap : p ≤ -67) :
    Has (terminal m (k%5)) s p := by
  induction r with
  | first hs => exact hs
  | @step k s p t w before edge ih =>
    obtain ⟨q,hq,mem⟩ := ih (by omega)
    have next := one_step small lo hi h (by omega) mem edge (by omega)
    refine ⟨q,by omega,?_⟩
    by_cases last : k%5 = 4
    · rw [show (k+1)%5=0 by omega, (special lo hi h).1]
      rwa [last] at next
    · rwa [show (k+1)%5=k%5+1 by omega]

theorem phase_and_price (small : SmallOnly rel) (lo : 21 ≤ m) (hi : m ≤ 63)
    (h : m%5 = 4) {k : ℕ} (r : Tail rel m k s p) (cap : p ≤ -67) :
    -69 ≤ p ∧ ∃ u ∈ phases, u.1=k%5 ∧ project s ∈ u.2 := by
  obtain ⟨q,hq,mem⟩ := invariant small lo hi h r cap
  obtain ⟨floor,proj⟩ := (special lo hi h).2 (k%5) (by omega) (s,q) mem
  exact ⟨floor.trans hq,proj⟩

#print axioms one_step
#print axioms invariant
#print axioms phase_and_price
end RectangleAudit.Pruning.ReplayStep

