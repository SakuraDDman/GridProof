import Std

/- Lists are stored with the rightmost column first. No horizontal
   or vertical symmetry is factored out. -/
namespace Grid
abbrev Col := Fin 5 → Fin 3
abbrev Word := List Col
def zero : Col := fun _ => 0
def full : Col := fun _ => 2
def cost (b : Col) : Int := ((List.finRange 5).map (fun i => Int.ofNat (b i).val)).sum
def total : Word → Int
  | [] => 0
  | b::xs => total xs + cost b

def up (b : Col) (i : Fin 5) : Nat :=
  if 0 < i.val then (b ⟨i.val-1, by omega⟩).val else 0
def down (b : Col) (i : Fin 5) : Nat :=
  if h : i.val+1 < 5 then (b ⟨i.val+1,h⟩).val else 0

def localOK (a b c : Col) : Prop :=
  ∀ i, 2 ≤ (a i).val + (b i).val + (c i).val + up b i + down b i
def closed : Word → Col → Prop
  | [], _ => True
  | b::xs, c => localOK (xs.headD zero) b c ∧ closed xs b
def feasible (xs : Word) := closed xs zero
def partialOK : Word → Prop
  | [] => True
  | b::xs => closed xs b

def deficit (a b : Col) (i : Fin 5) :=
  2 - ((a i).val + (b i).val + up b i + down b i)
abbrev State := {s : Col × (Fin 5 → Nat) // ∃ a, deficit a s.1 = s.2}
def st (a b : Col) : State := ⟨(b,deficit a b),a,rfl⟩
def lastCol (s : State) := s.val.1
def allows (s : State) (c : Col) := ∀ i, s.val.2 i ≤ (c i).val
def boundary (xs : Word) := st (xs.tail.headD zero) (xs.headD zero)
def leads (s t : State) := allows s (lastCol t) ∧ st (lastCol s) (lastCol t) = t

theorem local_iff (a b c : Col) : localOK a b c ↔ allows (st a b) c := by
  simp only [localOK,allows,st,deficit]
  exact forall_congr' (fun i => by omega)

theorem extend (c : Col) (xs : Word) (h : xs ≠ []) :
    partialOK (c::xs) ↔ partialOK xs ∧ allows (boundary xs) c := by
  cases xs with
  | nil => contradiction
  | cons b ys => simp only [partialOK, closed,boundary,List.tail_cons,List.headD_cons,local_iff,and_comm]

theorem finish (xs : Word) (h : xs ≠ []) :
    feasible xs ↔ partialOK xs ∧ allows (boundary xs) zero := by
  exact extend zero xs h

def columns : (n : Nat) → List (Fin n → Fin 3)
  | 0 => [fun i => Fin.elim0 i]
  | n+1 => (List.finRange 3).flatMap fun c =>
      (columns n).map fun f => fun i => Fin.cases (motive := fun _ => Fin 3) c f i
theorem columns_all {n : Nat} (f : Fin n → Fin 3) : f ∈ columns n := by
  induction n with
  | zero =>
    rw [columns,List.mem_singleton]
    exact funext fun i => Fin.elim0 i
  | succ n ih =>
    rw [columns,List.mem_flatMap]
    refine ⟨f 0,List.mem_finRange _,List.mem_map.mpr ⟨fun i => f i.succ,ih _,?_⟩⟩
    funext i
    cases i using Fin.cases <;> simp

open Classical in
noncomputable def uniqueList {α : Type} : List α → List α
  | [] => []
  | a::l => if a ∈ uniqueList l then uniqueList l else a :: uniqueList l
theorem unique_props {α : Type} (l : List α) :
    (uniqueList l).Nodup ∧ ∀ x, x ∈ uniqueList l ↔ x ∈ l := by
  induction l with
  | nil => simp [uniqueList]
  | cons a l ih =>
    rw [uniqueList]
    split
    next h =>
      refine ⟨ih.1,fun x => ?_⟩
      rw [List.mem_cons,ih.2]
      have := (ih.2 a).mp h
      grind
    next h => simp only [List.nodup_cons,h,not_false_eq_true,ih.1,true_and,List.mem_cons,ih.2,implies_true]

noncomputable def states : List State :=
  uniqueList ((columns 5).flatMap fun a => (columns 5).map (st a))

theorem states_all (s : State) : s ∈ states := by
  obtain ⟨⟨b,d⟩,a,ha⟩ := s
  change deficit a b = d at ha
  subst d
  rw [states,(unique_props _).2]
  exact List.mem_flatMap.mpr ⟨a,columns_all _,List.mem_map.mpr ⟨b,columns_all _,rfl⟩⟩

open Classical in
noncomputable def sources (t : State) := states.filter fun s => decide (leads s t)
open Classical in
noncomputable def terminals := states.filter fun s => decide (allows s zero)
theorem sources_iff (s t : State) : s ∈ sources t ↔ leads s t := by
  simp [sources,states_all]
theorem terminals_iff (s : State) : s ∈ terminals ↔ allows s zero := by
  simp [terminals,states_all]

open Classical in
noncomputable def paths : Nat → State → List Word
  | 0, _ => []
  | 1, t => if st zero (lastCol t) = t then [[lastCol t]] else []
  | n+2, t => (sources t).flatMap fun s => (paths (n+1) s).map (List.cons (lastCol t))
noncomputable def accepted (n : Nat) := terminals.flatMap (paths n)

theorem paths_iff (n : Nat) (hn : 1 ≤ n) (s : State) (xs : Word) :
    xs ∈ paths n s ↔ xs.length = n ∧ partialOK xs ∧ boundary xs = s := by
  induction hn generalizing xs s with
  | refl =>
    rw [paths]
    cases xs with
    | nil => split <;> simp
    | cons b xs =>
      cases xs with
      | cons c ys => split <;> simp
      | nil =>
        simp only [List.length_cons,List.length_nil,partialOK,closed,boundary,
          List.tail_cons,List.headD_nil,List.headD_cons,true_and]
        split
        next he =>
          simp only [List.mem_singleton,List.cons.injEq,and_true]
          constructor
          · intro h; rw [h]; exact he
          · intro h; exact congrArg lastCol h
        next he =>
          simp only [List.not_mem_nil,false_iff]
          intro h
          have hb : b = lastCol s := congrArg lastCol h
          exact he (hb ▸ h)
  | @step n hn ih =>
    cases n with
    | zero => exact absurd hn (Nat.not_succ_le_zero 0)
    | succ k =>
      rw [paths,List.mem_flatMap]
      constructor
      · rintro ⟨u,hu,hx⟩
        obtain ⟨ys,hy,rfl⟩ := List.mem_map.mp hx
        obtain ⟨hl,hp,hb⟩ := (ih u ys).mp hy
        obtain ⟨ha,hs⟩ := (sources_iff u s).mp hu
        rw [← hb] at ha hs
        exact ⟨by simp [hl],(extend _ _ (by intro h; simp [h] at hl)).mpr ⟨hp,ha⟩,hs⟩
      · cases xs with
        | nil => simp
        | cons b ys =>
          rintro ⟨hl,hp,hb⟩
          have hh : b = lastCol s := congrArg lastCol hb
          subst b
          obtain ⟨h₁,h₂⟩ := (extend _ _ (by intro h; simp [h] at hl)).mp hp
          exact ⟨boundary ys,(sources_iff _ _).mpr ⟨h₂,hb⟩,
            List.mem_map.mpr ⟨ys,(ih _ _).mpr ⟨by simpa using hl,h₁,rfl⟩,rfl⟩⟩
end Grid

namespace Grid

-- The split quantifies over every possible horizontal position.
-- 'before' lies to the right because we store the last column first.
theorem cellwise (xs : Word) (c : Col) :
    closed xs c ↔ ∀ (before : Word) (b : Col) (after : Word),
      xs = before ++ b :: after →
      localOK (after.headD zero) b (before.reverse.headD c) := by
  induction xs generalizing c with
  | nil => simp [closed]
  | cons x xs ih =>
    rw [closed, ih]
    constructor
    · rintro ⟨hx,ht⟩ before b after h
      cases before with
      | nil =>
        simp only [List.nil_append,List.cons.injEq] at h
        obtain ⟨rfl,rfl⟩ := h
        exact hx
      | cons y ys =>
        simp only [List.cons_append,List.cons.injEq] at h
        obtain ⟨rfl,h⟩ := h
        have h' := ht ys b after h
        rw [List.reverse_cons]
        cases he : ys.reverse <;> rw [he] at h' <;> exact h'
    · intro h
      refine ⟨h [] x xs rfl, ?_⟩
      intro pre b post he
      have h' := h (x::pre) b post (by rw [he]; rfl)
      rw [List.reverse_cons] at h'
      cases hf : pre.reverse <;> rw [hf] at h' <;> exact h'

theorem accepted_iff (n : Nat) (hn : 1 ≤ n) (xs : Word) :
    xs ∈ accepted n ↔ xs.length = n ∧ feasible xs := by
  rw [accepted,List.mem_flatMap]
  constructor
  · rintro ⟨s,hs,hx⟩
    obtain ⟨hl,hp,rfl⟩ := (paths_iff n hn s xs).mp hx
    exact ⟨hl,(finish xs (by intro h; simp [h] at hl; omega)).mpr ⟨hp,(terminals_iff _).mp hs⟩⟩
  · rintro ⟨hl,hx⟩
    obtain ⟨hp,ha⟩ := (finish xs (by intro h; simp [h] at hl; omega)).mp hx
    exact ⟨boundary xs,(terminals_iff _).mpr ha,(paths_iff _ hn _ _).mpr ⟨hl,hp,rfl⟩⟩

theorem union_unique (n : Nat) (hn : 1 ≤ n) (ss : List State) (hs : ss.Nodup)
    (hh : ∀ s, (paths n s).Nodup) : (ss.flatMap (paths n)).Nodup := by
  refine List.pairwise_flatMap.mpr ⟨fun s _ => hh s, ?_⟩
  apply List.Pairwise.imp _ hs
  intro a b hab x hx y hy h
  subst y
  exact hab (((paths_iff n hn a x).mp hx).2.2.symm.trans ((paths_iff n hn b x).mp hy).2.2)

theorem paths_unique (n : Nat) (hn : 1 ≤ n) (s : State) : (paths n s).Nodup := by
  induction hn generalizing s with
  | refl => rw [paths]; split <;> simp
  | @step n hn ih =>
    cases n with
    | zero => exact absurd hn (Nat.not_succ_le_zero 0)
    | succ k =>
      have hs : (sources s).Nodup :=
        List.Nodup.sublist List.filter_sublist (unique_props _).1
      have h := union_unique (k+1) hn _ hs ih
      rw [paths, ← List.map_flatMap]
      exact List.pairwise_map.mpr (List.Pairwise.imp (fun hne he => hne (List.cons.inj he).2) h)

theorem accepted_unique (n : Nat) (hn : 1 ≤ n) : (accepted n).Nodup :=
  union_unique n hn terminals (List.Nodup.sublist List.filter_sublist (unique_props _).1)
    (paths_unique n hn)

theorem full_closed (k : Nat) (c : Col) : closed (List.replicate k full) c := by
  induction k generalizing c with
  | zero => trivial
  | succ k ih =>
    rw [List.replicate_succ, closed]
    refine ⟨fun i => ?_, ih _⟩
    change 2 ≤ _ + 2 + _ + _ + _
    omega

theorem live (n : Nat) (hn : 3 ≤ n) (s : State) : paths n s ≠ [] := by
  obtain ⟨⟨b,d⟩,a,ha⟩ := s
  change deficit a b = d at ha
  subst d
  have hx : b :: a :: full :: List.replicate (n-3) full ∈ paths n (st a b) := by
    rw [paths_iff _ (by omega)]
    refine ⟨by simp; omega, ?_,rfl⟩
    rw [partialOK,closed]
    refine ⟨fun i => ?_, ?_⟩
    · change 2 ≤ 2 + _ + _ + _ + _
      omega
    · rw [← List.replicate_succ]
      exact full_closed _ _
  intro h
  change paths n (st a b) = [] at h
  rw [h] at hx
  contradiction

theorem accepted_nonempty (n : Nat) (hn : 1 ≤ n) : accepted n ≠ [] := by
  have hx := (accepted_iff n hn (List.replicate n full)).mpr ⟨List.length_replicate,full_closed _ _⟩
  intro h
  rw [h] at hx
  contradiction

#print axioms cellwise
#print axioms accepted_iff
#print axioms accepted_unique
#print axioms live
end Grid
