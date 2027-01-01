import Order6
import Meta6
import Edges6

namespace Grid.Encoding
open W6 StripNewton

theorem dataVerified : Meta := by
  intro k hk i hi
  have h : metaOK k = true := Meta6.verifiedAll k hk
  exact of_decide_eq_true (List.all_eq_true.mp h i (List.mem_range.mpr hi))

theorem certifiedRows : Rows cert := by
  refine ⟨fun k h => (checked k h).1,?_⟩
  intro n lo hi k hk
  by_cases small : k < 243
  · exact zeroStep n k lo hi small
  · have a := Edges6.verifiedAll k hk
    rw [Edges6.test,if_neg small] at a
    exact checkedStep dataVerified k hk a n lo hi

theorem allChecks : FiniteChecks := W6.finite certifiedRows

/-- The cardinality is for labelled grids, with no symmetry quotient. -/
theorem unconditional_count :
    (∀ n, 49 ≤ n → IsCount n (byWidth n)) ∧ IsCount 48 154570 :=
  ⟨(count_formula allChecks).1,(count_formula allChecks).2.1⟩

theorem unique_count {n : Nat} {a b : Int} (ha : IsCount n a) (hb : IsCount n b) : a = b := by
  obtain ⟨l,hl,pl,rfl⟩ := ha
  obtain ⟨r,hr,pr,rfl⟩ := hb
  have e := (List.perm_ext_iff_of_nodup hl hr).mpr (fun x => (pl x).trans (pr x).symm)
  rw [e.length_eq]

theorem sharp_rows (r : Fin 10) :
    (∀ t : Nat, IsCount ((row r).b+10*t) ((row r).eval t)) ∧
    ¬ IsCount ((row r).b-10) ((row r).c0 - (row r).c1 + (row r).c2 -
      (row r).c3 + (row r).c4) := by
  obtain ⟨p,q⟩ := FiveRows.tenRows system.tail allChecks.cost allChecks.fifth allChecks.data r
  have h := (checkedRows r).1
  constructor
  · intro t
    rw [← p t]
    exact semantics _ (by omega)
  · intro g
    exact q (unique_count (semantics _ (by omega)) g)

theorem exact_start (N : Nat) :
    (∀ n, N ≤ n → delta 5 system.tail.A n = 0) ↔ 49 ≤ N := onset allChecks N

theorem fourth_difference (n : Nat) (hn : 49 ≤ n) :
    delta 4 system.tail.A n = if n%10 = 8 then 16 else if n%10 = 5 then 2 else 0 :=
  fourth allChecks n hn

theorem minimal_step (p d N : Nat)
    (h : ∀ n, N ≤ n → iter p d system.tail.A n = 0) : 10 ∣ p :=
  periodRequired allChecks p d N h

theorem step_and_onset (p N : Nat) (hp : 0 < p) :
    (∃ d, ∀ n, N ≤ n → iter p d system.tail.A n = 0) ↔ 10 ∣ p ∧ 49 ≤ N :=
  allSteps allChecks p N hp

theorem exact_difference_criterion (p d N : Nat) (hp : 0 < p) :
    (∀ n, N ≤ n → iter p d system.tail.A n = 0) ↔
    10 ∣ p ∧ 49 ≤ N ∧ 5 ≤ d := criterion allChecks p d N hp

#print axioms exact_difference_criterion
#print axioms step_and_onset
#print axioms certifiedRows
#print axioms unconditional_count
#print axioms sharp_rows
#print axioms exact_start
#print axioms fourth_difference
#print axioms minimal_step
end Grid.Encoding
