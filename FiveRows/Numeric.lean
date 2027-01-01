import Enumeration
import Fast
namespace Grid.Encoding
open Fast StripOptimal

def dp : Nat → Nat → Value
  | 0, _ => (0,0)
  | 1, k => if initial k then (cost (colOf k),1) else (0,0)
  | n+2, k => shift (reduce (dp (n+1)) (incoming k)) (cost (colOf k))

theorem pack_perm {xs ys : List Int} (p : xs.Perm ys) : pack xs = pack ys := by
  by_cases hx : xs = []
  · subst xs
    rw [p.symm.eq_nil]
  have hy : ys ≠ [] := fun e => hx (e ▸ p : xs.Perm []).eq_nil
  have eq : best xs = best ys := Int.le_antisymm
    (best_le (p.mem_iff.mpr (best_mem hy))) (best_le (p.mem_iff.mp (best_mem hx)))
  simp only [pack,ways,eq,p.count_eq]

noncomputable def inv (k : Nat) : State := by
  classical
  exact if h : ∃ s, key s = k then h.choose else st zero zero

@[simp] theorem inv_key (s : State) : inv (key s) = s := by
  have h : ∃ t, key t = key s := ⟨s,rfl⟩
  rw [inv,dif_pos h]
  exact key_injective _ _ h.choose_spec

theorem reindex (f : Nat → Value) (g : State → Value) (ks : List Nat)
    (h : ∀ k ∈ ks, f k = g (inv k)) : reduce f ks = reduce g (ks.map inv) := by
  induction ks with
  | nil => rfl
  | cons a l ih =>
    have e := ih (fun k hk => h k (List.mem_cons_of_mem _ hk))
    change merge (f a) (reduce f l) = merge (g (inv a)) (reduce g (l.map inv))
    rw [e,h a (by simp)]

theorem transfer (n : Nat) (h : ∀ s, dp n (key s) = layer n s)
    {ks : List Nat} {ss : List State} (p : ks.Perm (ss.map key)) :
    reduce (dp n) ks = reduce (layer n) ss := by
  have q : (ks.map inv).Perm ss := by
    simpa [List.map_map,Function.comp_def] using p.map inv
  have eq : reduce (dp n) ks = reduce (layer n) (ks.map inv) := by
    apply reindex
    intro k hk
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp (p.mem_iff.mp hk)
    simp only [inv_key,h]
  rw [eq,show layer n = (fun t => pack ((paths n t).map total)) from funext (layer_spec n),
    reduce_spec,reduce_spec]
  exact pack_perm (q.flatMap_right _)

theorem dp_spec (n : Nat) (s : State) : dp n (key s) = layer n s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero =>
      rw [dp,layer,col_key]
      by_cases h : st zero (lastCol s) = s <;> simp [initial_spec,h]
    | succ n =>
      rw [dp,layer,col_key,transfer _ ih (incoming_perm s)]

theorem answer_spec (n : Nat) :
    reduce (dp n) accepting = pack ((accepted n).map total) := by
  rw [transfer _ (dp_spec n) accepting_perm,read_spec]
#print axioms dp_spec
#print axioms answer_spec
end Grid.Encoding

 
namespace Grid.Encoding
open Fast

abbrev Table := Nat → Nat → Value
def step (prev : Nat → Value) (k : Nat) :=
  shift (reduce prev (incoming k)) (cost (colOf k))

theorem reduce_agree {f g : Nat → Value} {l : List Nat}
    (h : ∀ k ∈ l, f k = g k) : reduce f l = reduce g l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change merge (f a) (reduce f l) = merge (g a) (reduce g l)
    rw [h a (by simp), ih (fun k hk => h k (List.mem_cons_of_mem _ hk))]

structure Rows (t : Table) : Prop where
  first : ∀ k ∈ keys, t 1 k = dp 1 k
  next : ∀ n, 1 ≤ n → n < 118 → ∀ k ∈ keys, t (n+1) k = step (t n) k

theorem Rows.correct {t : Table} (r : Rows t) (n : Nat) (lo : 1 ≤ n) (hi : n ≤ 118) :
    ∀ k ∈ keys, t n k = dp n k := by
  induction lo with
  | refl => exact r.first
  | @step n hn ih =>
    intro k hk
    rw [r.next n hn (by omega) k hk]
    cases n with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hn)
    | succ m =>
      rw [dp,step]
      exact congrArg (fun x => shift x (cost (colOf k)))
        (reduce_agree (fun a ha => ih (by omega) a (List.mem_filter.mp ha).1))

theorem from_table (t : Table) (rows : Rows t)
    (drift : ∀ k ∈ keys, (t 40 k).1 = (t 30 k).1 + 23)
    (delta : ∀ k ∈ keys, (t 118 k).2 - 5*(t 108 k).2 + 10*(t 98 k).2 -
      10*(t 88 k).2 + 5*(t 78 k).2 - (t 68 k).2 = 0)
    (sample : ∀ n, 1 ≤ n → n ≤ 117 →
      (reduce (t n) accepting).2 = StripNewton.sample n) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 := by
  have mem (s : State) : key s ∈ keys := (keys_spec _).mpr ⟨s,rfl⟩
  have eq (n : Nat) (l : 1 ≤ n) (u : n ≤ 118) (s : State) :
      t n (key s) = layer n s := (rows.correct n l u _ (mem s)).trans (dp_spec n s)
  apply Fast.formula
  · intro s
    have d := drift _ (mem s)
    rw [eq 40 (by decide) (by decide),eq 30 (by decide) (by decide)] at d
    exact d
  · intro s
    have d := delta _ (mem s)
    rw [eq 118 (by decide) (by decide),eq 108 (by decide) (by decide),
        eq 98 (by decide) (by decide),eq 88 (by decide) (by decide),
        eq 78 (by decide) (by decide),eq 68 (by decide) (by decide)] at d
    exact d
  · intro n l u
    have e : reduce (t n) accepting = reduce (dp n) accepting :=
      reduce_agree fun k hk => rows.correct n l (by omega) k (List.mem_filter.mp hk).1
    rw [← transfer n (dp_spec n) accepting_perm,← e]
    exact sample n l u
#print axioms from_table
end Grid.Encoding

