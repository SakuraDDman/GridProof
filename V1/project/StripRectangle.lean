import StripGeneralDP
/- Draft application to arbitrary heights. Index i=0 is the top.
   All coordinates outside the column are zero. -/
namespace StripGeneral
namespace Rectangle
set_option maxHeartbeats 1500000

abbrev Col (m : Nat) := Fin m → Fin 3

def value {m : Nat} (b : Col m) (i : Nat) : Nat :=
  if h : i < m then (b ⟨i,h⟩).val else 0

def cap {m : Nat} (b : Col m) (i : Fin m) : Nat :=
  2 - ((b i).val + (if i.val = 0 then 0 else value b (i.val-1)) + value b (i.val+1))

theorem cap_le {m : Nat} (b : Col m) (i : Fin m) : cap b i + (b i).val ≤ 2 := by
  unfold cap
  have := (b i).isLt
  omega

structure State (m : Nat) where
  last : Col m
  need : Fin m → Nat
  valid : ∀ i, need i ≤ cap last i

variable {m : Nat}

def full (m : Nat) : Col m := fun _ => ⟨2, by decide⟩

def appendCol (s : State m) (c : Col m) : State m where
  last := c
  need := fun i => cap c i - (s.last i).val
  valid := fun i => Nat.sub_le _ _

def Edge (s t : State m) : Prop :=
  (∀ i, s.need i ≤ (t.last i).val) ∧ t.need = (appendCol s t.last).need

def repair (t : State m) : Col m :=
  fun i => ⟨cap t.last i - t.need i,by have := cap_le t.last i; omega⟩

theorem three_edges (s t : State m) :
    let x := appendCol s (full m)
    let y := appendCol x (repair t)
    Edge s x ∧ Edge x y ∧ Edge y t := by
  dsimp only
  refine ⟨⟨?_,rfl⟩,⟨?_,rfl⟩,⟨?_,?_⟩⟩
  · intro i
    change s.need i ≤ 2
    have := s.valid i
    have := cap_le s.last i
    omega
  · intro i
    change cap (full m) i - (s.last i).val ≤ (repair t i).val
    have z := cap_le (full m) i
    change cap (full m) i + 2 ≤ 2 at z
    omega
  · intro i
    change cap (repair t) i - 2 ≤ (t.last i).val
    have := cap_le (repair t) i
    omega
  · funext i
    change t.need i = cap t.last i - (cap t.last i - t.need i)
    have := t.valid i
    omega

def weight (c : Col m) : Nat := ((List.range m).map (value c)).sum

theorem repair_weight (t : State m) :
    weight (full m) + weight (repair t) + weight t.last ≤ 4*m := by
  have one (i : Nat) : value (full m) i + value (repair t) i + value t.last i ≤ 4 := by
    by_cases h : i < m
    · simp only [value,dif_pos h]
      change 2 + (cap t.last ⟨i,h⟩ - t.need ⟨i,h⟩) + (t.last ⟨i,h⟩).val ≤ 4
      have := cap_le t.last ⟨i,h⟩
      omega
    · simp [value,h]
  have aux (l : List Nat) : (l.map (value (full m))).sum +
      (l.map (value (repair t))).sum + (l.map (value t.last)).sum ≤ 4*l.length := by
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons]
      have := one i
      omega
  simpa only [List.length_range,weight] using aux (List.range m)

-- D is the min-plus DP with the grid transition. No period, certificate,
-- terminal information, or a priori bound on the normalized costs is assumed.
structure Model (m : Nat) where
  D : DP (State m)
  edges : ∀ s t, D.edge s t ↔ Edge s t
  costs : ∀ s t, D.cost s t = (weight t.last : Int)

namespace Model
variable (M : Model m)

theorem reach (n : Nat) (s t : State m) :
    M.D.V (n+3) t ≤ M.D.V n s + 4*(m : Int) := by
  let x := appendCol s (full m)
  let y := appendCol x (repair t)
  have g : Edge s x ∧ Edge x y ∧ Edge y t := three_edges s t
  have a := M.D.lower n s x ((M.edges _ _).mpr g.1)
  have b := M.D.lower (n+1) x y ((M.edges _ _).mpr g.2.1)
  have c := M.D.lower (n+2) y t ((M.edges _ _).mpr g.2.2)
  rw [M.costs] at a b c
  simp only [Nat.add_assoc, Nat.reduceAdd] at a b c
  have w : weight x.last + weight y.last + weight t.last ≤ 4*m := repair_weight t
  omega

theorem back (n : Nat) (t : State m) :
    ∃ s, M.D.V n s ≤ M.D.V (n+3) t := by
  obtain ⟨x,_,a⟩ := M.D.attains (n+2) t
  obtain ⟨y,_,b⟩ := M.D.attains (n+1) x
  obtain ⟨s,_,c⟩ := M.D.attains n y
  rw [M.costs] at a b c
  simp only [Nat.add_assoc, Nat.reduceAdd] at a b c
  exact ⟨s,by omega⟩

theorem span (n : Nat) (s t : State m) :
    M.D.V (n+3) t ≤ M.D.V (n+3) s + 4*(m : Int) := by
  obtain ⟨u,hu⟩ := M.back n s
  have := M.reach n u t
  omega

def anchor (m : Nat) : State m := ⟨full m,fun _ => 0,fun _ => Nat.zero_le _⟩

theorem drift : ∃ a p : Nat, 0 < p ∧ ∃ w : Int, M.D.Shift a p w := by
  let z (n : Nat) := M.D.V (n+3) (anchor m) - 4*(m : Int)
  let f (n : Nat) (s : State m) := (M.D.V (n+3) s - z n).toNat
  have bounds (n : Nat) (s : State m) : z n ≤ M.D.V (n+3) s ∧ f n s ≤ 8*m := by
    have := M.span n (anchor m) s
    have := M.span n s (anchor m)
    unfold f z
    omega
  obtain ⟨i,j,lt,e⟩ := repeat_on_list (words (8*m) M.D.states.length)
    (fun n => M.D.states.map (f n))
    (fun n => word_mem _ _ _ (fun s => (bounds n s).2))
  refine ⟨i+3,j-i,by omega,z j - z i,M.D.propagate _ _ _ ?_⟩
  intro s
  rw [show i+3+(j-i)=j+3 by omega]
  have eq := recover M.D.states (f i) (f j) e s (M.D.cover s)
  unfold f at eq
  have := (bounds i s).1
  have := (bounds j s).1
  omega

theorem all_layers (B : M.D.Boundary) (C : M.D.Counts) :
    ∃ a p : Nat, 0 < p ∧ ∀ J n : Nat, a ≤ n →
      ∀ t : Nat, (B.finalStates.map (fun v =>
        C.ways (n+p*t) v (B.best (n+p*t) + (J : Int)))).sum =
        M.D.readout B J n (DP.orbit (M.D.block J n p) (M.D.cut C J n) t) := by
  obtain ⟨a,p,hp,w,sh⟩ := M.drift
  exact ⟨a,p,hp,fun J n hn t => M.D.orbit_count sh B C J n t hn⟩

#print axioms three_edges
#print axioms repair_weight
#print axioms drift
#print axioms all_layers
end Model
end Rectangle
end StripGeneral


