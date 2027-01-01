import GridTheorem

namespace Fast
open StripOptimal Grid

abbrev Value := Int × Int
def pack (xs : List Int) : Value := (best xs, ways xs)
def merge (x y : Value) : Value :=
  if x.2 = 0 then y
  else if y.2 = 0 ∨ x.1 < y.1 then x
  else if x.1 = y.1 then (x.1,x.2+y.2)
  else y

def shift (x : Value) (c : Int) : Value :=
  if x.2 = 0 then (0,0) else (x.1+c,x.2)

theorem empty : pack [] = (0,0) := rfl

theorem shifted (xs : List Int) (c : Int) :
    pack (xs.map (fun x => x+c)) = shift (pack xs) c := by
  by_cases h : xs = []
  · subst xs; rfl
  have hw := ways_pos h
  have hm : best (xs.map (fun x => x+c)) = best xs + c := by
    have hn : xs.map (fun x => x+c) ≠ [] := fun eq => h (List.map_eq_nil_iff.mp eq)
    obtain ⟨a,ha,he⟩ := List.mem_map.mp (best_mem hn)
    have lo := best_le ha
    have hi : best (xs.map (fun x => x+c)) ≤ best xs+c := best_le (List.mem_map.mpr ⟨best xs,best_mem h,rfl⟩)
    omega
  rw [shift, if_neg (show (pack xs).2 ≠ 0 from Int.ne_of_gt hw)]
  simp only [pack]
  rw [ways,hm,translate_count]
  rfl

theorem merged (xs ys : List Int) : pack (xs++ys) = merge (pack xs) (pack ys) := by
  by_cases hx : xs=[]
  · subst xs; rw [List.nil_append,empty]; rfl
  by_cases hy : ys=[]
  · subst ys; rw [List.append_nil,empty]; simp [merge,show (pack xs).2 ≠ 0 from Int.ne_of_gt (ways_pos hx)]
  have px := ways_pos hx
  have py := ways_pos hy
  have hne : xs++ys ≠ [] := by simp [hx]
  have lo := best_le (List.mem_append_left ys (best_mem hx))
  have hi := best_le (List.mem_append_right xs (best_mem hy))
  have ht : best (xs++ys) = best xs ∨ best (xs++ys) = best ys := by
    rcases List.mem_append.mp (best_mem hne) with h|h <;> have := best_le h <;> omega
  simp only [pack,merge,if_neg (show ways xs ≠ 0 by omega),
    show (ways ys = 0) = False by simp [show ways ys ≠ 0 by omega],false_or]
  by_cases h : best xs < best ys
  · have h0 : best xs ∉ ys := fun h' => (by have := best_le h'; omega)
    simp [h,ways,show best (xs++ys)=best xs by omega,List.count_eq_zero_of_not_mem h0]
  by_cases he : best xs = best ys
  · simp [he,ways,show best (xs++ys)=best ys by omega]
  have h0 : best ys ∉ xs := fun h' => (by have := best_le h'; omega)
  simp [h,he,ways,show best (xs++ys)=best ys by omega,List.count_eq_zero_of_not_mem h0]

def reduce {S : Type} (f : S → Value) (l : List S) :=
  l.foldr (fun i y => merge (f i) y) (0,0)

theorem reduce_spec {S : Type} (xs : S → List Int) (l : List S) :
    reduce (fun i => pack (xs i)) l = pack (l.flatMap xs) := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [reduce,List.foldr_cons,List.flatMap_cons,merged] at *; rw [ih]

noncomputable section
open Classical
def layer : Nat → State → Value
  | 0, _ => (0,0)
  | 1, s => if st zero (lastCol s) = s then (cost (lastCol s),1) else (0,0)
  | n+2, s => shift (reduce (layer (n+1)) (sources s)) (cost (lastCol s))

theorem layer_spec (n : Nat) (s : State) : layer n s = pack ((paths n s).map total) := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero =>
      rw [layer,paths]
      split
      · simp [pack,best,ways,total]
      · rfl
    | succ n =>
      rw [layer,paths,← List.map_flatMap, show layer (n+1) =
        (fun t => pack ((paths (n+1) t).map total)) from funext ih,reduce_spec,← shifted]
      simp only [List.map_map, List.map_flatMap,Function.comp_def,total]

theorem read_spec (n : Nat) :
    reduce (layer n) terminals = pack ((accepted n).map total) := by
  rw [show layer n = (fun t => pack ((paths n t).map total)) from funext (layer_spec n),
    reduce_spec,accepted,List.map_flatMap]

#print axioms layer_spec
#print axioms read_spec
end
end Fast

namespace Fast
open Grid
noncomputable section
theorem cost_eq (n : Nat) (i : State) :
    (layer n i).1 = system.tail.V n i := by
  rw [layer_spec]
  simp only [pack,system,StripOptimal.Paths.tail]
theorem ways_eq (n : Nat) (i : State) :
    (layer n i).2 = system.tail.F n i := by
  rw [layer_spec]
  simp only [pack,system,StripOptimal.Paths.tail]
theorem answer_eq (n : Nat) :
    (reduce (layer n) terminals).2 = system.tail.A n := by
  rw [read_spec]
  simp only [pack,system,StripOptimal.Paths.tail]

/-- The remaining checks now mention only dynamic programming layers. -/
theorem formula
    (costCheck : ∀ i, (layer 40 i).1 = (layer 30 i).1 + 23)
    (fifth : ∀ i, (layer 118 i).2 - 5*(layer 108 i).2 + 10*(layer 98 i).2 -
      10*(layer 88 i).2 + 5*(layer 78 i).2 - (layer 68 i).2 = 0)
    (dataCheck : ∀ n, 1 ≤ n → n ≤ 117 →
      (reduce (layer n) terminals).2 = StripNewton.sample n) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 := by
  have c : FiniteChecks := by
    constructor
    · intro i
      simpa only [cost_eq] using costCheck i
    · intro i
      have h := fifth i
      simp only [ways_eq] at h
      unfold StripPropagation.vecDelta
      rw [StripPropagation.delta_five]
      simp only [Nat.reduceAdd]
      omega
    · intro n lo hi
      rw [← answer_eq]
      exact dataCheck n lo hi
  exact ⟨(count_formula c).1,(count_formula c).2.1⟩
#print axioms formula
end
end Fast
