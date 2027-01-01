import AllInitial
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Pack Overlap
noncomputable section
def compactBook (s : State 9) :=
  Weighted.V s + (1500*(s.last 0).val+1500*(s.last 1).val+1500*(s.last 2).val+
  1500*(s.last 3).val+1422*(s.last 4).val+1128*(s.last 5).val+840*(s.last 6).val+
  630*(s.last 7).val+348*(s.last 8).val-(4476:Int))
def compactLoss (m : Nat) (x : Nat → Int) :=
  gap m 0*x 5+gap m 1*x 6+gap m 2*x 7+gap m 3*x 8+gap m 4*x 9+gap m 5*x 10+gap m 6*x 11
def compact (m : Nat) (p : Duo) :=
  compactBook p.1 + compactBook p.2 + compactLoss m (readPair m p) -
    compactLoss m (assumed m p.1 p.2)
theorem compact_eq (m : Nat) (p : Duo) : compact m p = balance m p := by
  have e (s : State 9) : compactBook s = book s := by
    simp [compactBook,book,Weighted.D,Fin.sum_univ_succ,Wide.w]
    ring
  have h (x : Nat → Int) : compactLoss m x = loss m x := by
    simp [compactLoss,loss,Fin.sum_univ_succ]
    ring
  simp only [compact,balance,e,h]
def aligned (m : Nat) (p : Duo) :=
  (List.finRange 9).all fun i => decide (m ≤ 9+i.val →
    (p.1.last i).val = value p.2.last (m-1-i.val))
def joins (m : Nat) (p q : Duo) :=
  aligned m p && aligned m q &&
    decide (z p.1 q.1 ≤ value p.2.last (m-10) ∧ z p.2 q.2 ≤ value p.1.last (m-10))
theorem joins_ok {m : Nat} {p q : Duo} (h : meetable m p q) : joins m p q = true := by
  simp only [joins,aligned,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
  exact ⟨⟨fun i _ => h.2.1 i,fun i _ => h.2.2.1.1 i⟩,h.2.2.1.2.2.2⟩

abbrev EndPrices := Nat → Duo → Int
def joinCheck (m : Nat) (F : EndPrices) (p q : Duo) :=
  if joins m p q then
    let t := opposite p q
    (List.range 5).all fun a => (List.range 5).all fun b =>
      decide (barrier m ((a+b)%5) < rounded m a (F a q - compact m q) +
        rounded m b (F b t - compact m t))
  else true
def rowCheck (m : Nat) (F : EndPrices) (e : Duo) :=
  CutData.selected.all fun f => joinCheck m F (e.1,f.1) (e.2,f.2)
def allJoins (m : Nat) (F : EndPrices) := CutData.selected.all (rowCheck m F)
theorem finish_ok {m : Nat} {F : EndPrices} (P : PrefixTable m)
    (e : ∀ i p, i<5 → F i p = P.lookup (30+i) p) (pass : allJoins m F = true) :
    Finish P := by
  intro p q h a b ha hb
  have j := List.all_eq_true.mp (List.all_eq_true.mp pass _ h.1.1) _ h.1.2
  change joinCheck m F p q = true at j
  rw [joinCheck,if_pos (joins_ok h)] at j
  have u := List.all_eq_true.mp (List.all_eq_true.mp j a (List.mem_range.mpr ha)) b (List.mem_range.mpr hb)
  simpa only [decide_eq_true_eq,compact_eq,e a _ ha,e b _ hb,priceAt,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] using u
#print axioms finish_ok
end
end RectangleAudit.Double
