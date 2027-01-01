import Std

/- A height-independent proof draft. Time 0 denotes width 3 in the grid application.
   No mathlib. The transition assumptions specify the interface to a strip DP. -/
namespace StripGeneral
set_option maxHeartbeats 1500000

-- A direct infinite pigeonhole argument for an explicit finite carrier.
theorem repeat_on_list {X : Type} (xs : List X) (f : Nat → X)
    (cover : ∀ n, f n ∈ xs) : ∃ i j : Nat, i < j ∧ f i = f j := by
  classical
  induction xs generalizing f with
  | nil => exact False.elim (by simpa using cover 0)
  | cons x xs ih =>
    by_cases hit : ∃ t, f t = x
    · obtain ⟨t,ht⟩ := hit
      by_cases again : ∃ j, t < j ∧ f j = x
      · obtain ⟨j,lt,hj⟩ := again
        exact ⟨t,j,lt,ht.trans hj.symm⟩
      · have tail (n : Nat) : f (t+1+n) ∈ xs := by
          rcases List.mem_cons.mp (cover (t+1+n)) with h|h
          · exact False.elim (again ⟨_,by omega,h⟩)
          · exact h
        obtain ⟨i,j,lt,e⟩ := ih (fun n => f (t+1+n)) tail
        exact ⟨t+1+i,t+1+j,by omega,e⟩
    · apply ih f
      intro n
      rcases List.mem_cons.mp (cover n) with h|h
      · exact False.elim (hit ⟨n,h⟩)
      · exact h

-- Finiteness of bounded vectors, without a finite-type library.
def words (b : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (List.range (b+1)).flatMap fun x => (words b k).map (fun l => x::l)

theorem word_mem {S : Type} (xs : List S) (f : S → Nat) (b : Nat)
    (h : ∀ x, f x ≤ b) : xs.map f ∈ words b xs.length := by
  induction xs with
  | nil => simp [words]
  | cons x xs ih =>
    rw [List.length_cons,words,List.map_cons]
    exact List.mem_flatMap.mpr ⟨f x,List.mem_range.mpr (Nat.lt_succ_of_le (h x)),
      List.mem_map.mpr ⟨_,ih,rfl⟩⟩

theorem recover {S : Type} (xs : List S) (f g : S → Nat)
    (eq : xs.map f = xs.map g) (x : S) (hx : x ∈ xs) : f x = g x := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.map_cons,List.cons.injEq] at eq
    rcases List.mem_cons.mp hx with h|h
    · subst x; exact eq.1
    · exact ih eq.2 h

-- Min-plus recurrence. An edge is represented by its two states.
structure DP (S : Type) where
  states : List S
  cover : ∀ v, v ∈ states
  edge : S → S → Prop
  cost : S → S → Int
  V : Nat → S → Int
  lower : ∀ n u v, edge u v → V (n+1) v ≤ V n u + cost u v
  attains : ∀ n v, ∃ u, edge u v ∧ V (n+1) v = V n u + cost u v

namespace DP
variable {S : Type} (G : DP S)

def Shift (a p : Nat) (w : Int) : Prop :=
  ∀ n, a ≤ n → ∀ v, G.V (n+p) v = G.V n v + w

theorem propagate (a p : Nat) (w : Int) (seed : ∀ v, G.V (a+p) v = G.V a v + w) :
    G.Shift a p w := by
  intro n hn
  induction hn with
  | refl => exact seed
  | @step n hn ih =>
    intro v
    rw [show n.succ+p = (n+p)+1 by omega]
    obtain ⟨u,h,e⟩ := G.attains n v
    obtain ⟨t,h',e'⟩ := G.attains (n+p) v
    have := G.lower (n+p) u v h
    have := G.lower n t v h'
    have := ih u
    have := ih t
    change G.V (n+p+1) v = G.V (n+1) v + w
    omega

theorem eventual (z : Nat → Int) (b : Nat)
    (range : ∀ n v, z n ≤ G.V n v ∧ G.V n v ≤ z n + (b : Int)) :
    ∃ a p : Nat, 0 < p ∧ ∃ w : Int, G.Shift a p w := by
  let norm (n : Nat) (v : S) := (G.V n v - z n).toNat
  have bounded (n : Nat) (v : S) : norm n v ≤ b := by
    have := range n v
    unfold norm
    omega
  obtain ⟨i,j,lt,e⟩ := repeat_on_list (words b G.states.length)
    (fun n => G.states.map (norm n)) (fun n => word_mem _ _ b (bounded n))
  refine ⟨i,j-i,by omega,z j-z i,G.propagate _ _ _ ?_⟩
  intro v
  rw [show i+(j-i)=j by omega]
  have t := recover G.states (norm i) (norm j) e v (G.cover v)
  unfold norm at t
  have := range i v
  have := range j v
  omega

-- The lower estimate for a truncated prefix and the extension estimate
-- from that same prefix are separated from all periodicity arguments.
theorem from_extension (m : Nat) (z base : Nat → Int)
    (trunc : ∀ n, base n ≤ z n)
    (minimum : ∀ n v, z n ≤ G.V n v)
    (extend : ∀ n v, G.V n v ≤ base n + 4*(m : Int)) :
    ∃ a p : Nat, 0 < p ∧ ∃ w : Int, G.Shift a p w := by
  apply G.eventual z (4*m)
  intro n v
  have := extend n v
  have := trunc n
  exact ⟨minimum n v,by omega⟩

def slack (n : Nat) (u v : S) := G.V n u + G.cost u v - G.V (n+1) v

theorem nonneg (n : Nat) (u v : S) (h : G.edge u v) : 0 ≤ G.slack n u v := by
  unfold slack
  have := G.lower n u v h
  omega

theorem periodic_slack {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (n : Nat) (hn : a ≤ n) (u v : S) : G.slack (n+p) u v = G.slack n u v := by
  unfold slack
  rw [show n+p+1=n+1+p by omega,sh n hn u,sh (n+1) (by omega) v]
  omega

-- Untruncated counts are indexed by absolute weight. The recurrence allows
-- unreachable weights below V by forcing their counts to zero.
structure Counts where
  ways : Nat → S → Int → Nat
  below : ∀ n v x, x < G.V n v → ways n v x = 0
  recW : ∀ n v x, ways (n+1) v x =
    (G.states.map (fun u => @ite Nat (G.edge u v) (Classical.propDecidable _)
      (ways n u (x-G.cost u v)) 0)).sum

abbrev Vec (S : Type) (J : Nat) := S → Fin (J+1) → Nat

def lookup {J : Nat} (f : Vec S J) (v : S) (x : Int) : Nat :=
  if h : 0 ≤ x ∧ x ≤ (J : Int) then f v ⟨x.toNat,by omega⟩ else 0

def cut (C : G.Counts) (J n : Nat) : Vec S J :=
  fun v k => C.ways n v (G.V n v + (k.val : Int))

theorem lookup_cut (C : G.Counts) (J n : Nat) (v : S) (x : Int) (hx : x ≤ (J : Int)) :
    lookup (G.cut C J n) v x = C.ways n v (G.V n v+x) := by
  unfold lookup
  split
  · change C.ways n v (G.V n v + (x.toNat : Int)) = _
    rw [show (x.toNat : Int) = x by omega]
  · exact (C.below n v _ (by omega)).symm

noncomputable def transfer (J n : Nat) (f : Vec S J) : Vec S J := by
  classical
  exact fun v k => (G.states.map (fun u =>
    if G.edge u v then lookup f u ((k.val : Int) - G.slack n u v) else 0)).sum

theorem correct (C : G.Counts) (J n : Nat) :
    G.cut C J (n+1) = G.transfer J n (G.cut C J n) := by
  classical
  funext v k
  change C.ways (n+1) v (G.V (n+1) v + (k.val : Int)) = _
  rw [C.recW]
  unfold transfer
  apply congrArg List.sum
  apply congrArg (fun f : S → Nat => G.states.map f)
  funext u
  by_cases h : G.edge u v
  · simp only [if_pos h]
    have pos := G.nonneg n u v h
    have lim := k.isLt
    rw [G.lookup_cut C J n u _ (by omega)]
    unfold slack
    rw [show G.V n u + ((k.val : Int) - (G.V n u + G.cost u v - G.V (n+1) v)) =
      G.V (n+1) v + (k.val : Int) - G.cost u v by omega]
  · simp only [if_neg h]

theorem periodic_transfer {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (J n : Nat) (hn : a ≤ n) : G.transfer J (n+p) = G.transfer J n := by
  have h : G.slack (n+p) = G.slack n := by
    funext u v
    exact G.periodic_slack sh n hn u v
  unfold transfer
  rw [h]

noncomputable def block (J n : Nat) : Nat → Vec S J → Vec S J
  | 0, f => f
  | d+1, f => G.transfer J (n+d) (block J n d f)

theorem block_correct (C : G.Counts) (J n d : Nat) :
    G.cut C J (n+d) = G.block J n d (G.cut C J n) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [Nat.add_succ,G.correct C J (n+d),ih,block]

theorem periodic_block {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (J n d : Nat) (hn : a ≤ n) : G.block J (n+p) d = G.block J n d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    funext f
    rw [block,block,ih,show n+p+d = n+d+p by omega,
      G.periodic_transfer sh J (n+d) (by omega)]

-- Every residue class uses a single fixed operator for all later blocks.
theorem fixed_transfer {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (C : G.Counts) (J n t : Nat) (hn : a ≤ n) :
    G.cut C J (n+p*t+p) = G.block J n p (G.cut C J (n+p*t)) := by
  have same : G.block J (n+p*t) p = G.block J n p := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [Nat.mul_succ,← Nat.add_assoc,G.periodic_block sh J (n+p*t) p (by omega),ih]
  rw [G.block_correct C J (n+p*t) p,same]

structure Boundary where
  finalStates : List S
  best : Nat → Int
  lower : ∀ n v, v ∈ finalStates → best n ≤ G.V n v
  realizes : ∀ n, ∃ v, v ∈ finalStates ∧ G.V n v = best n

theorem terminal_shift {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (B : G.Boundary) (n : Nat) (hn : a ≤ n) : B.best (n+p) = B.best n + w := by
  obtain ⟨u,hu,eu⟩ := B.realizes n
  obtain ⟨v,hv,ev⟩ := B.realizes (n+p)
  have := B.lower n v hv
  have := B.lower (n+p) u hu
  have := sh n hn u
  have := sh n hn v
  omega

def readout (B : G.Boundary) (J n : Nat) (f : Vec S J) : Nat :=
  (B.finalStates.map (fun v => lookup f v (B.best n + (J : Int) - G.V n v))).sum

theorem readout_correct (B : G.Boundary) (C : G.Counts) (J n : Nat) :
    G.readout B J n (G.cut C J n) =
      (B.finalStates.map (fun v => C.ways n v (B.best n + (J : Int)))).sum := by
  unfold readout
  apply congrArg List.sum
  apply List.map_congr_left
  intro v hv
  have := B.lower n v hv
  rw [G.lookup_cut C J n v _ (by omega)]
  rw [show G.V n v + (B.best n + (J : Int) - G.V n v) = B.best n + (J : Int) by omega]

theorem periodic_readout {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (B : G.Boundary) (J n : Nat) (hn : a ≤ n) :
    G.readout B J (n+p) = G.readout B J n := by
  funext f
  unfold readout
  apply congrArg List.sum
  apply List.map_congr_left
  intro v _
  rw [G.terminal_shift sh B n hn,sh n hn v]
  rw [show B.best n + w + (J : Int) - (G.V n v + w) =
    B.best n + (J : Int) - G.V n v by omega]


-- Additivity makes the single block a finite linear counting operator.
def plus {J : Nat} (f g : Vec S J) : Vec S J := fun u k => f u k + g u k

theorem lookup_plus {J : Nat} (f g : Vec S J) (u : S) (x : Int) :
    lookup (plus f g) u x = lookup f u x + lookup g u x := by
  unfold lookup
  split
  · rfl
  · rfl

theorem add_sums (l : List S) (f g h : S → Nat) (e : ∀ u, h u = f u + g u) :
    (l.map h).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons u l ih =>
    simp only [List.map_cons,List.sum_cons,e,ih]
    omega

theorem transfer_plus (J n : Nat) (f g : Vec S J) :
    G.transfer J n (plus f g) = plus (G.transfer J n f) (G.transfer J n g) := by
  classical
  funext v k
  unfold plus transfer
  apply add_sums
  intro u
  by_cases h : G.edge u v
  · simp only [if_pos h]
    exact lookup_plus f g u _
  · simp [h]

theorem block_plus (J n d : Nat) (f g : Vec S J) :
    G.block J n d (plus f g) = plus (G.block J n d f) (G.block J n d g) := by
  induction d with
  | zero => rfl
  | succ d ih => rw [block,block,block,ih,G.transfer_plus]

def orbit {X : Type} (T : X → X) (x : X) : Nat → X
  | 0 => x
  | t+1 => T (orbit T x t)

theorem orbit_count {a p : Nat} {w : Int} (sh : G.Shift a p w)
    (B : G.Boundary) (C : G.Counts) (J n t : Nat) (hn : a ≤ n) :
    (B.finalStates.map (fun v => C.ways (n+p*t) v (B.best (n+p*t) + (J : Int)))).sum =
    G.readout B J n (orbit (G.block J n p) (G.cut C J n) t) := by
  have x : G.cut C J (n+p*t) = orbit (G.block J n p) (G.cut C J n) t := by
    induction t with
    | zero => simp [orbit]
    | succ t ih =>
      rw [Nat.mul_succ,← Nat.add_assoc,G.fixed_transfer sh C J n t hn,ih,orbit]
  have y : G.readout B J (n+p*t) = G.readout B J n := by
    clear x
    induction t with
    | zero => simp
    | succ t ih =>
      rw [Nat.mul_succ,← Nat.add_assoc,G.periodic_readout sh B J (n+p*t) (by omega),ih]
  rw [← G.readout_correct B C J (n+p*t),y,x]

#print axioms eventual
#print axioms from_extension
#print axioms block_plus
#print axioms orbit_count
end DP
end StripGeneral

