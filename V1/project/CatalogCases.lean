import ExitPair
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section

def Catalog.all (ok : Nat → Bool) : Catalog → Bool
  | .nil => true
  | .node _ w a b => ok w && a.all ok && b.all ok

theorem Catalog.all_get {d : Catalog} {ok : Nat → Bool} {k w : Nat}
    (h : d.all ok = true) (e : d.lookup k = some w) : ok w = true := by
  induction d with
  | nil => simp [lookup] at e
  | node j v a b ia ib =>
    simp only [all,Bool.and_eq_true] at h
    rw [lookup] at e
    split at e
    · exact (Option.some.inj e) ▸ h.1.1
    split at e
    · exact ia h.1.2 e
    · exact ib h.2 e

theorem start_cases {d : Catalog} {s : State 9} (h : Known d s)
    {ok : State 9 → Bool} (pass : d.all (fun w => ok (seedState w)) = true) : ok s = true := by
  obtain ⟨w,e,rfl⟩ := h
  exact Catalog.all_get pass e

theorem both_cases {d : Catalog} (cert : checkStarts d 8376 = true)
    {m : Nat} {p : Duo} (h : beginPair m p) (cheap : balance m p ≤ 12854)
    {P : State 9 → State 9 → Prop}
    (checked : ∀ s t, Known d s → Known d t → P s t) : P p.1 p.2 := by
  obtain ⟨a,b⟩ := initial_pair h cert cheap
  exact checked _ _ a b
end
end RectangleAudit.Double
