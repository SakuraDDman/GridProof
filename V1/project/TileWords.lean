import EditMass
namespace RectangleAudit.Ribbon
open Finset Tile

def put (u : Tile) : List Tile ↪ List Tile := ⟨List.cons u,by intro a b e; simpa using e⟩
def words : Nat → Bool → Finset (List Tile)
  | 0, _ => {[]}
  | k+1, b =>
    (words k true).map (put Tile.A) ∪ (words k false).map (put B) ∪
    (if b then (words k false).map (put C) else ∅)

theorem cases_word {k : Nat} {b : Bool} {l : List Tile}
    (e : l ∈ words (k+1) b) :
    ∃ u t, l=u::t ∧ (u=C → b=true) ∧ t ∈ words k (decide (u=Tile.A)) := by
  rw [words] at e
  rcases mem_union.mp e with z|z
  · rcases mem_union.mp z with z|z
    · obtain ⟨t,m,rfl⟩ := mem_map.mp z
      exact ⟨Tile.A,t,rfl,by simp,m⟩
    obtain ⟨t,m,rfl⟩ := mem_map.mp z
    exact ⟨B,t,rfl,by simp,m⟩
  split at z
  · obtain ⟨t,m,rfl⟩ := mem_map.mp z
    exact ⟨C,t,rfl,fun _ => by assumption,m⟩
  simp at z

theorem separate {a b : Tile} (h : a ≠ b) (s t : Finset (List Tile)) :
    Disjoint (s.map (put a)) (t.map (put b)) := by
  rw [disjoint_left]
  intro x u v
  obtain ⟨i,_,rfl⟩ := mem_map.mp u
  obtain ⟨j,_,e⟩ := mem_map.mp v
  exact h (List.cons.inj e.symm).1

theorem cards (k : Nat) :
    (words (k+1) false).card = (words k true).card + (words k false).card ∧
    (words (k+1) true).card = (words k true).card + (words k false).card + (words k false).card := by
  have e := separate (by decide : Tile.A ≠ B) (words k true) (words k false)
  have d := disjoint_union_left.mpr
    ⟨separate (by decide : Tile.A ≠ C) (words k true) (words k false),
     separate (by decide : B ≠ C) (words k false) (words k false)⟩
  simp only [words,if_true,Bool.false_eq_true,if_false,union_empty,card_union_of_disjoint d,
    card_union_of_disjoint e,card_map,and_self]

theorem many (k : Nat) :
    (1+Real.sqrt 2)^k ≤ 2*((words k false).card:ℝ) ∧
    Real.sqrt 2*(1+Real.sqrt 2)^k ≤ 2*((words k true).card:ℝ) := by
  have z := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  induction k with
  | zero =>
    simp only [words,card_singleton,Nat.cast_one,pow_zero]
    constructor <;> nlinarith
  | succ k ih =>
    rw [(cards k).1,(cards k).2,pow_succ]
    push_cast
    constructor
    · linarith [ih.1,ih.2]
    linarith [ih.1,ih.2,congrArg (fun u => u*(1+Real.sqrt 2)^k) z]
#print axioms many
end RectangleAudit.Ribbon

