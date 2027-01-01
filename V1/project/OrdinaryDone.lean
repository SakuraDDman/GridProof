import GuardChecks

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack
noncomputable section

def H : Cut.H := potential Ord.layers

theorem dictionary {e : Label.Entry} (he : e ∈ Label.dictionary) :
    H e.s = e.p ∧ ∀ x : Nat, x ≤ 2 → ask e x = true := by
  have b := List.all_eq_true.mp checked e he
  simp only [ensure,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at b
  exact ⟨b.1,fun x hx => b.2 _ (List.mem_range.mpr (by omega))⟩

theorem protected_outside (t : State 9) (h : Label.fetch (CutData.tag t) = none) :
    Label.Protect t (H t) := by
  intro e he a x hx hz
  obtain ⟨p,asks⟩ := dictionary he
  let b := ((EarlyScan.lookup e.id).info x).1
  have ordinary : H e.s ≤ 17*(D t + z e.s t) + H t := Ord.monotone a
  change b < 17*(D t + x) + H t - e.p
  by_cases neg : b < 0
  · omega
  by_contra! low
  let limit := (e.p + 323 + b + 1024).toNat
  have q : search 17 Ord.layers x limit known 9 (enc e.s) 0 = true := by
    have hit := asks x hx
    unfold ask at hit
    change (if b < 0 then true else search 17 Ord.layers x limit known 9 (enc e.s) 0) = true at hit
    rwa [if_neg neg] at hit
  have budget : price (Ord.layers 9) (enc t) + 17 * (rest e.s t 9 + extra x (z e.s t)) ≤ limit := by
    have cost := rest_full e.s t
    unfold H potential at low
    unfold limit extra
    rw [if_neg (by omega : x ≠ 3)]
    omega
  have found := covered (by decide) Ord.certified a hz q budget
  simp [known,tagOf_enc,h] at found

theorem actual (s : State 9) : CutData.potential (Label.adjusted H) s = H s := by
  cases q : Label.fetch (CutData.tag s) with
  | none =>
    simp only [CutData.potential,Label.fetch_fixed _ q,Option.getD_none,
      Label.adjusted,q,if_pos (protected_outside _ q)]
  | some e =>
    obtain ⟨he,eq,_,p⟩ := Label.hit q
    rw [p,← eq,(dictionary he).1]

theorem ordinary : Cut.OrdinaryPotential (Label.adjusted H) := by
  intro s t a
  rw [actual,actual]
  have e : H s ≤ 17*(D t + z s t) + H t := Ord.monotone a
  omega

#print axioms dictionary
#print axioms protected_outside
#print axioms actual
#print axioms ordinary
end
end RectangleAudit.Transfer

