import Propagation

/-!
A shortest-path DP derived from lists of all prefix weights.
One list element represents one path. Equal weights retain their multiplicities.
The assembly law is invariant under a permutation of the output list.
-/
namespace StripOptimal
open StripPropagation

variable {S : Type}

/-- The dummy value in the empty case is never used for a transition on the live tail. -/
def best (xs : List Int) : Int :=
  if h : xs ≠ [] then xs.min h else 0

def ways (xs : List Int) : Int := (xs.count (best xs) : Int)

theorem best_mem {xs : List Int} (h : xs ≠ []) : best xs ∈ xs := by
  rw [best, dif_pos h]
  exact List.min_mem h

theorem best_le {xs : List Int} {x : Int} (h : x ∈ xs) : best xs ≤ x := by
  have ne : xs ≠ [] := by intro e; simp [e] at h
  rw [best, dif_pos ne]
  exact List.min_le_of_mem h

theorem ways_pos {xs : List Int} (h : xs ≠ []) : 0 < ways xs := by
  have hp := List.count_pos_iff.mpr (best_mem h)
  unfold ways
  omega

/-- Translate all predecessor weights by their edge costs and concatenate.
    This keeps the multiplicity of repeated incoming edges. -/
def combine (xs : S → List Int) (edges : Edges S) : List Int :=
  edges.flatMap (fun e => (xs e.1).map (fun x => x + e.2))

theorem combine_min {xs : S → List Int} {edges : Edges S} {ys : List Int}
    (live : ∀ i, xs i ≠ []) (hne : ys ≠ [])
    (assemble : ys.Perm (combine xs edges)) :
    Minimum edges (fun i => best (xs i)) (best ys) := by
  have lower : ∀ e ∈ edges, best ys ≤ best (xs e.1) + e.2 := by
    intro e he
    apply best_le
    apply assemble.mem_iff.mpr
    exact List.mem_flatMap.mpr ⟨e, he, List.mem_map.mpr
      ⟨best (xs e.1), best_mem (live e.1), rfl⟩⟩
  refine ⟨lower, ?_⟩
  have hy := assemble.mem_iff.mp (best_mem hne)
  obtain ⟨e, he, hx⟩ := List.mem_flatMap.mp hy
  obtain ⟨x, hx, hxe⟩ := List.mem_map.mp hx
  refine ⟨e, he, ?_⟩
  change best (xs e.1) + e.2 = best ys
  have lo := lower e he
  have hi := best_le hx
  omega

theorem translate_count (xs : List Int) (x c : Int) :
    (xs.map (fun a => a+c)).count (x+c) = xs.count x := by
  induction xs with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons, List.count_cons, ih, beq_iff_eq, show a+c=x+c ↔ a=x by omega]

theorem edge_contribution (xs : List Int) (c b : Int) (h : b ≤ best xs + c) :
    (((xs.map (fun a => a+c)).count b : Nat) : Int) =
      if best xs + c = b then ways xs else 0 := by
  by_cases he : best xs + c = b
  · rw [if_pos he, ← he, translate_count]
    rfl
  · rw [if_neg he, List.count_eq_zero_of_not_mem]
    · rfl
    intro hb
    obtain ⟨x, hx, hxe⟩ := List.mem_map.mp hb
    have := best_le hx
    omega

theorem count_at_lower {xs : S → List Int} {edges : Edges S} {b : Int}
    (lower : ∀ e ∈ edges, b ≤ best (xs e.1) + e.2) :
    ((combine xs edges).count b : Int) =
      StripPropagation.select (fun i => best (xs i)) b (fun i => ways (xs i)) edges := by
  induction edges with
  | nil => rfl
  | cons e es ih =>
    have head := lower e (by simp)
    have tail := ih (fun a ha => lower a (List.mem_cons_of_mem _ ha))
    rw [show combine xs (e::es) =
          (xs e.1).map (fun a => a+e.2) ++ combine xs es from rfl,
        List.count_append, Int.natCast_add, edge_contribution _ _ _ head,
        tail, StripPropagation.select]

theorem combine_count {xs : S → List Int} {edges : Edges S} {ys : List Int}
    (live : ∀ i, xs i ≠ []) (hne : ys ≠ [])
    (assemble : ys.Perm (combine xs edges)) :
    ways ys = StripPropagation.select (fun i => best (xs i)) (best ys)
      (fun i => ways (xs i)) edges := by
  unfold ways
  rw [assemble.count_eq]
  exact count_at_lower (combine_min live hne assemble).1

/-- Combinatorial hypotheses only. No minimum or count recurrence is assumed. -/
structure Paths (S : Type) where
  incoming : S → Edges S
  terminal : Edges S
  weights : Nat → S → List Int
  final : Nat → List Int
  step : ∀ n, 30 ≤ n → ∀ i, (weights (n+1) i).Perm (combine (weights n) (incoming i))
  finish : ∀ n, 30 ≤ n → (final n).Perm (combine (weights n) terminal)
  live : ∀ n, 30 ≤ n → ∀ i, weights n i ≠ []
  accepted : ∀ n, 30 ≤ n → final n ≠ []

def Paths.tail (P : Paths S) : Tail S where
  incoming := P.incoming
  terminal := P.terminal
  V n i := best (P.weights n i)
  F n i := ways (P.weights n i)
  W n := best (P.final n)
  A n := ways (P.final n)
  stepMin n hn i :=
    combine_min (P.live n hn) (P.live (n+1) (by omega) i) (P.step n hn i)
  stepCount n hn i :=
    combine_count (P.live n hn) (P.live (n+1) (by omega) i) (P.step n hn i)
  endMin n hn := combine_min (P.live n hn) (P.accepted n hn) (P.finish n hn)
  endCount n hn := combine_count (P.live n hn) (P.accepted n hn) (P.finish n hn)

#print axioms combine_min
#print axioms combine_count
#print axioms Paths.tail
end StripOptimal
