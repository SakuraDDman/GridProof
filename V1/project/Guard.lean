import Moves

/- Only the 103 states in the dictionary can appear as successful inexpensive
successors. For any proposed potential on the other states, raise insufficient
values past all queries from recorded states. The resulting function still has
to satisfy the global Bellman inequalities; no feasibility is inferred from
this adjustment. -/
namespace RectangleAudit.Label
open StripGeneral.Rectangle Band CutData
open Classical
noncomputable section

def Protect (t : State 9) (v : ℤ) : Prop :=
  ∀ e ∈ dictionary, adjacent e.s t → ∀ x : ℕ, x ≤ 2 → z e.s t ≤ x →
    ((EarlyScan.lookup e.id).info x).1 < 17*(D t + x) + v - e.p

def adjusted (r : Cut.H) : Cut.H := fun t =>
  match fetch (tag t) with
  | some e => e.p
  | none => if Protect t (r t) then r t else 2000

theorem data {e : Entry} (he : e ∈ dictionary) :
    tag e.s = e.key ∧ (fixed e.key).getD e.p = e.p ∧ e.p ≤ 1000 ∧
    (EarlyScan.b9 e.id < 3 → EarlyScan.b9 e.id = (e.s.last 8).val) ∧
      ∀ x : ℕ, x ≤ 2 → ((EarlyScan.lookup e.id).info x).1 ≤ 100 := by
  have a := List.all_eq_true.mp dictionary_ok e he
  simp only [entryOK, Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at a
  exact ⟨a.1.1,a.1.2.1,a.1.2.2.1,a.1.2.2.2,fun x hx =>
    a.2 x (List.mem_range.mpr (by omega))⟩

theorem hit {s : State 9} {e : Entry} (a : fetch (tag s) = some e) :
    e ∈ dictionary ∧ e.s = s ∧ id s = e.id ∧ ∀ r : Cut.H, potential (adjusted r) s = e.p := by
  have he : e ∈ dictionary := List.mem_of_find?_eq_some a
  unfold fetch at a
  have w := List.find?_some a
  have tagEq : e.key = tag s := eq_of_beq w
  change fetch (tag s) = some e at a
  obtain ⟨key,price,_⟩ := data he
  refine ⟨he, tag_unique (key.trans tagEq), ?_, ?_⟩
  · simp [id,a]
  · intro r
    simp only [potential,adjusted,a]
    rwa [tagEq] at price

theorem outside_bound (r : Cut.H) {t : State 9} (e : fetch (tag t) = none) :
    Protect t (potential (adjusted r) t) := by
  simp only [potential,fetch_fixed _ e,Option.getD_none,adjusted,e]
  split
  · assumption
  intro u hu _ x hx _
  have price := (data hu).2.2.1
  have bound := (data hu).2.2.2.2 x hx
  have h : -21 ≤ D t := by
    have s : 0 ≤ ∑ i : Fin 9, ((t.last i).val : ℤ) := by
      apply Finset.sum_nonneg
      intro i _
      omega
    have := (t.last 8).isLt
    unfold D
    omega
  omega

theorem inner_of_id (s : State 9) (h : id s ∈ EarlyScan.ids) :
    EarlyScan.b9 (id s) = (s.last 8).val := by
  change EarlyScan.b9 (id s) < 3 at h
  cases ha : fetch (tag s) with
  | none =>
    have a : id s = 0 := by simp [id,ha]
    rw [a] at h
    exact absurd h (by decide +kernel)
  | some e =>
    obtain ⟨he,hs,hi,_⟩ := hit ha
    rw [hi] at h ⊢
    rw [← hs]
    exact (data he).2.2.2.1 h

def arc (r : Cut.H) : Pruning.ReplayStep.ArcRel := fun i x j w =>
  ∃ s t : State 9, id s = i ∧ id t = j ∧ adjacent s t ∧ x ≤ 2 ∧ z s t ≤ x ∧
    17*(D t + x) + potential (adjusted r) t - potential (adjusted r) s = (w : ℤ)

theorem complete (r : Cut.H) : EarlyScan.Complete (arc r) := by
  rintro i x j w ⟨s,t,rfl,rfl,a,hx,hz,p⟩ low
  cases hs : fetch (tag s) with
  | none =>
    have a0 : id s = 0 := by simp [id,hs]
    rw [a0] at low
    have bad : ∀ x : ℕ, ((EarlyScan.lookup 0).info x).1 = -1 := by intro; rfl
    rw [bad] at low
    omega
  | some u =>
    obtain ⟨hu,es,iu,pu⟩ := hit hs
    rw [pu] at p
    rw [iu] at low ⊢
    cases ht : fetch (tag t) with
    | none =>
      have wrong := outside_bound r ht u hu (es.symm ▸ a) x hx (es.symm ▸ hz)
      omega
    | some v =>
      obtain ⟨hv,et,iv,pv⟩ := hit ht
      rw [iv]
      rw [pv] at p
      exact known_move hu hv (by rwa [es,et]) x hx (by rwa [es,et]) w (by rwa [et]) low

#print axioms complete
#print axioms inner_of_id
end
end RectangleAudit.Label

