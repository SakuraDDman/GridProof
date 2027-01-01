import Grid
import Main
import Optimal

namespace Grid
open StripOptimal StripNewton
noncomputable section

def system : Paths State where
  incoming s := (sources s).map (fun t => (t,cost (lastCol s)))
  terminal := terminals.map (fun t => (t,0))
  weights n s := (paths n s).map total
  final n := (accepted n).map total
  step n hn s := by
    cases n with
    | zero => omega
    | succ k =>
      simp only [paths,combine,List.flatMap_map,List.map_flatMap,List.map_map,
        Function.comp_def,total]
      exact List.Perm.refl _
  finish n _ := by
    simp only [accepted,combine,List.flatMap_map,List.map_flatMap,List.map_map,
      Function.comp_def,Int.add_zero]
    exact List.Perm.refl _
  live n hn s := fun h => live n (by omega) s (List.map_eq_nil_iff.mp h)
  accepted n hn := fun h => accepted_nonempty n (by omega) (List.map_eq_nil_iff.mp h)

/-- A formulation independent of states, transitions, and deficit encoding. -/
def Legal (xs : Word) := ∀ (before : Word) (b : Col) (after : Word),
    xs = before ++ b :: after →
    ∀ i, 2 ≤ (after.headD zero i).val + (b i).val +
      (before.reverse.headD zero i).val + up b i + down b i

def Minimizer (n : Nat) (xs : Word) :=
  xs.length = n ∧ Legal xs ∧
  ∀ ys : Word, ys.length = n → Legal ys → total xs ≤ total ys

def IsCount (n : Nat) (a : Int) : Prop :=
  ∃ l : List Word, l.Nodup ∧ (∀ xs, xs ∈ l ↔ Minimizer n xs) ∧ (l.length : Int) = a

theorem accepted_legal (n : Nat) (hn : 1 ≤ n) (xs : Word) :
    xs ∈ accepted n ↔ xs.length = n ∧ Legal xs := by
  rw [accepted_iff _ hn,feasible,cellwise]
  rfl

def winners (n : Nat) :=
  (accepted n).filter (fun xs => total xs == best ((accepted n).map total))

theorem winners_iff (n : Nat) (hn : 1 ≤ n) (xs : Word) :
    xs ∈ winners n ↔ Minimizer n xs := by
  rw [winners,List.mem_filter,beq_iff_eq,accepted_legal n hn]
  constructor
  · rintro ⟨⟨hl,hx⟩,hw⟩
    refine ⟨hl,hx,fun ys hy hy' => ?_⟩
    rw [hw]
    exact best_le (List.mem_map.mpr ⟨ys,(accepted_legal n hn ys).mpr ⟨hy,hy'⟩,rfl⟩)
  · rintro ⟨hl,hx,hm⟩
    refine ⟨⟨hl,hx⟩,Int.le_antisymm ?_ ?_⟩
    · have ne : (accepted n).map total ≠ [] :=
        fun h => accepted_nonempty n hn (List.map_eq_nil_iff.mp h)
      obtain ⟨ys,hy,he⟩ := List.mem_map.mp (best_mem ne)
      obtain ⟨h₁,h₂⟩ := (accepted_legal n hn ys).mp hy
      have hi := hm ys h₁ h₂
      omega
    · exact best_le (List.mem_map.mpr ⟨xs,(accepted_legal n hn xs).mpr ⟨hl,hx⟩,rfl⟩)

theorem list_count (l : List Word) :
    ((l.filter (fun xs => total xs == best (l.map total))).length : Int) = ways (l.map total) := by
  rw [ways,List.count_eq_length_filter,List.filter_map,List.length_map]
  rfl

theorem semantics (n : Nat) (hn : 1 ≤ n) : IsCount n (system.tail.A n) := by
  refine ⟨winners n,List.Nodup.sublist List.filter_sublist (accepted_unique n hn),
    winners_iff n hn,?_⟩
  simp only [system,Paths.tail,winners]
  exact list_count (accepted n)

/-- The remaining obligations are explicit finite evaluations. -/
structure FiniteChecks : Prop where
  cost : system.tail.CostCheck
  fifth : ∀ i, StripPropagation.vecDelta 5 system.tail.F 68 i = 0
  data : Matches system.tail.A

theorem count_formula (checks : FiniteChecks) :
    (∀ n, 49 ≤ n → IsCount n (byWidth n)) ∧
    IsCount 48 154570 ∧
    (row 8).c0-(row 8).c1+(row 8).c2-(row 8).c3+(row 8).c4 = 153416 := by
  obtain ⟨all,ex,bad,_⟩ := FiveRows.exactOnset system.tail checks.cost checks.fifth checks.data
  refine ⟨fun n hn => ?_,?_,bad⟩
  · rw [← all n hn]
    exact semantics n (by omega)
  · rw [← ex]
    exact semantics 48 (by decide)

#print axioms semantics
#print axioms count_formula
end
end Grid
