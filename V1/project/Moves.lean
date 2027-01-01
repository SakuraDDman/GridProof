import Dictionary
namespace RectangleAudit.Label
open CutData StripGeneral.Rectangle EarlyScan Band
set_option maxRecDepth 30000
def possible (s t : State 9) :=
  (List.finRange 9).all (fun i =>
    decide ((i.val < 8 → s.need i ≤ (t.last i).val) ∧
      t.need i = cap t.last i - (s.last i).val))

theorem possible_of_adj {s t : State 9} (a : adjacent s t) : possible s t = true := by
  apply List.all_eq_true.mpr
  intro i _
  exact decide_eq_true_eq.mpr ⟨a.1 i,congrArg (fun r => r.need i) a.2⟩

def difference (s t : Entry) (x : ℕ) :=
  17*(fee t.s + x) + t.p - s.p

def validate (s t : Entry) (x : ℕ) : Bool :=
  let info := (EarlyScan.lookup s.id).info x
  let p := difference s t x
  decide (needed s.s t.s ≤ x → 0 ≤ p → p ≤ info.1 → (t.id, p.toNat) ∈ info.2)

def arcsOK (s t : Entry) : Bool :=
  !possible s.s t.s || (List.range 3).all (validate s t)

set_option maxHeartbeats 60000000 in
theorem scan : (dictionary.all (fun s => dictionary.all (arcsOK s))) = true := by
  decide +kernel

theorem known_move {s t : Entry} (hs : s ∈ dictionary) (ht : t ∈ dictionary)
    (a : adjacent s.s t.s) (x : ℕ) (hx : x ≤ 2) (zle : z s.s t.s ≤ x)
    (w : ℕ) (eq : 17*(D t.s + x) + t.p - s.p = (w : ℤ))
    (low : (w:ℤ) ≤ ((EarlyScan.lookup s.id).info x).1) :
    (t.id,w) ∈ ((EarlyScan.lookup s.id).info x).2 := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp scan s hs) t ht
  rw [arcsOK,possible_of_adj a] at h
  have v := List.all_eq_true.mp (show (List.range 3).all (validate s t) = true from h)
    x (List.mem_range.mpr (by omega))
  have he : difference s t x = (w:ℤ) := by
    simpa only [difference,fee,List.sum_ofFn,D] using eq
  simp only [validate,he,decide_eq_true_eq,Int.toNat_natCast] at v
  exact v zle (by omega) low

#print axioms known_move
end RectangleAudit.Label
