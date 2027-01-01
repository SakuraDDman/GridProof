import StartCatalog
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Overlap Finset
noncomputable section
theorem start_pair_price {m : Nat} {p : Duo} (h : beginPair m p) :
    book p.1 + book p.2 ≤ balance m p := by
  have z (i : Nat) : assumed m p.1 p.2 i = 0 := by
    unfold assumed
    split_ifs <;> simp [prior,h.2.1 _,h.2.2 _]
  have e : loss m (assumed m p.1 p.2) = 0 := by simp [loss,z]
  have u : 0 ≤ loss m (readPair m p) := by
    apply sum_nonneg
    intro i _
    unfold readPair
    split <;> positivity
  unfold balance
  omega
def Known (d : Catalog) (s : State 9) :=
  ∃ w, d.lookup (CutData.tag s) = some w ∧ seedState w = s
theorem initial_pair {m : Nat} {p : Duo} (h : beginPair m p) {d : Catalog}
    (pass : checkStarts d 8376 = true) (cheap : balance m p ≤ 12854) :
    Known d p.1 ∧ Known d p.2 := by
  have a := initial_book h.2.1
  have b := initial_book h.2.2
  have v := start_pair_price h
  exact ⟨start_found pass h.2.1 (by omega),start_found pass h.2.2 (by omega)⟩
#print axioms initial_pair
end
end RectangleAudit.Double
