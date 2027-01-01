import Bridge

/-! A priced table stores witnesses for lower bounds on attainable costs.
    The initial table may be a relaxation. All the soundness statements
    below are one-sided: feasible paths may never disappear. -/
namespace RectangleAudit.Pruning
open Meeting

variable {S : Type} [DecidableEq S]
abbrev Table (S : Type) := List (S × ℤ)

def Has (t : Table S) (s : S) (p : ℤ) : Prop :=
  ∃ q ≤ p, (s,q) ∈ t

def insertMin (s : S) (p : ℤ) : Table S → Table S
  | [] => [(s,p)]
  | (a,q) :: xs =>
    if s = a then (a,min p q) :: xs else (a,q) :: insertMin s p xs

def merge : Table S → Table S
  | [] => []
  | (s,p) :: xs => insertMin s p (merge xs)

omit [DecidableEq S] in
theorem has_cons (a s : S) (q p : ℤ) (t : Table S) :
    Has ((a,q)::t) s p ↔ (s = a ∧ q ≤ p) ∨ Has t s p := by
  simp only [Has, List.mem_cons, Prod.mk.injEq]
  constructor
  · rintro ⟨v,le,(⟨e,rfl⟩ | h)⟩
    · exact .inl ⟨e,le⟩
    · exact .inr ⟨v,le,h⟩
  · rintro (⟨e,le⟩ | ⟨v,le,h⟩)
    · exact ⟨q,le,.inl ⟨e,rfl⟩⟩
    · exact ⟨v,le,.inr h⟩

theorem insertMin_iff (a s : S) (q p : ℤ) (t : Table S) :
    Has (insertMin a q t) s p ↔ Has ((a,q)::t) s p := by
  induction t with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨b,c⟩ := x
    rw [insertMin]
    split
    · subst b
      simp only [has_cons, min_le_iff]
      tauto
    · rw [has_cons, ih, has_cons, has_cons, has_cons]
      tauto

theorem merge_iff (s : S) (p : ℤ) (t : Table S) :
    Has (merge t) s p ↔ Has t s p := by
  induction t with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨a,q⟩ := x
    rw [merge, insertMin_iff, has_cons, has_cons, ih]

/-- Each pair (a,b) is a partial cost and a lower bound for its suffix.
    Neither of them separately has to be nonnegative. -/
structure Arc (S : Type) where
  dst : S
  delta : ℤ
  tests : List (ℤ × ℤ)

def Safe (a : Arc S) : Prop :=
  0 ≤ a.delta ∧ ∀ z ∈ a.tests, z.1 + z.2 ≤ a.delta

def keep (cap p : ℤ) (a : Arc S) : Bool :=
  decide (p + a.delta ≤ cap) &&
    a.tests.all (fun z => decide (p + z.1 + z.2 ≤ cap))

omit [DecidableEq S] in
theorem keep_of_safe (cap p : ℤ) (a : Arc S) (ha : Safe a)
    (h : p + a.delta ≤ cap) : keep cap p a = true := by
  simp only [keep, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq]
  exact ⟨h,fun z hz => by have := ha.2 z hz; omega⟩

structure System (S : Type) where
  init : Table S
  edges : S → List (Arc S)
  project : S → Row

def step (d : System S) (cap : ℤ) (t : Table S) : Table S :=
  merge (t.flatMap fun u =>
    ((d.edges u.1).filter (keep cap u.2)).map fun a => (a.dst,u.2+a.delta))

theorem advance {d : System S} {cap p : ℤ} {t : Table S} {s : S} {a : Arc S}
    (h : Has t s p) (he : a ∈ d.edges s) (ha : Safe a) (hc : p+a.delta ≤ cap) :
    Has (step d cap t) a.dst (p+a.delta) := by
  obtain ⟨q,hq,ht⟩ := h
  unfold step
  apply (merge_iff _ _ _).mpr
  refine ⟨q+a.delta, by omega, List.mem_flatMap.mpr ⟨(s,q),ht,?_⟩⟩
  exact List.mem_map.mpr ⟨a,List.mem_filter.mpr ⟨he,keep_of_safe cap q a ha (by omega)⟩,rfl⟩

/-- The actual first state may be more expensive than its representative.
    Every physical move supplies one safe candidate from the same key. -/
inductive Run (d : System S) : ℕ → S → ℤ → Prop
  | start {s p} : Has d.init s p → Run d 0 s p
  | move {k s p a} : Run d k s p → a ∈ d.edges s → Safe a →
      Run d (k+1) a.dst (p+a.delta)

def scan (d : System S) (cap : ℤ) (k : ℕ) : Table S :=
  Closure.periodic (step d cap) d.init k

theorem covered {d : System S} {cap p : ℤ} {k : ℕ} {s : S}
    (r : Run d k s p) (hc : p ≤ cap) : Has (scan d cap k) s p := by
  induction r with
  | start h => exact h
  | move r he ha ih =>
    exact advance (ih (by have := ha.1; omega)) he ha hc


/-- A table may contain extra states and cheaper representatives. -/
def Dominates (t u : Table S) := ∀ x ∈ u, Has t x.1 x.2

omit [DecidableEq S] in
theorem Dominates.transfer {t u : Table S} {s : S} {p : ℤ}
    (h : Dominates t u) (hu : Has u s p) : Has t s p := by
  obtain ⟨q,le,m⟩ := hu
  obtain ⟨v,le',m'⟩ := h (s,q) m
  exact ⟨v,le'.trans le,m'⟩

omit [DecidableEq S] in
theorem keep_mono {cap p q : ℤ} {a : Arc S} (h : q ≤ p)
    (h' : keep cap p a = true) : keep cap q a = true := by
  simp only [keep, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega,fun z hz => by have := h'.2 z hz; omega⟩

/-- The implication is valid even if some artificial edges do not correspond
    to physical moves, because all cost tests are monotone in the paid price. -/
theorem Dominates.step {t u : Table S} (h : Dominates t u) (d : System S) (cap : ℤ) :
    Dominates (step d cap t) (step d cap u) := by
  rintro ⟨s,p⟩ hp
  change Has _ s p
  have hz : Has (Pruning.step d cap u) s p := ⟨p,le_rfl,hp⟩
  unfold Pruning.step at hz ⊢
  rw [merge_iff] at hz ⊢
  obtain ⟨v,hv,m⟩ := hz
  obtain ⟨⟨b,w⟩,hb,ha⟩ := List.mem_flatMap.mp m
  obtain ⟨a,ha,e⟩ := List.mem_map.mp ha
  obtain ⟨he,hk⟩ := List.mem_filter.mp ha
  obtain ⟨q,hq,hm⟩ := h (b,w) hb
  change q ≤ w at hq
  change (a.dst,w+a.delta) = (s,v) at e
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj e
  refine ⟨q+a.delta,by omega,List.mem_flatMap.mpr ⟨(b,q),hm,?_⟩⟩
  exact List.mem_map.mpr ⟨a,List.mem_filter.mpr ⟨he,keep_mono hq hk⟩,rfl⟩

/-- Even the one-sided check at columns 16 and 21 suffices. -/
theorem pump {d : System S} {cap : ℤ}
    (h : Dominates (scan d cap 6) (scan d cap 11)) (k : ℕ) :
    Dominates (scan d cap (6+k%5)) (scan d cap (6+k)) := by
  induction k with
  | zero => exact fun x hx => ⟨x.2,le_rfl,hx⟩
  | succ k ih =>
    have hs : Dominates (scan d cap (6+k%5+1)) (scan d cap (6+(k+1))) :=
      ih.step d cap
    by_cases endPhase : k%5 = 4
    · rw [endPhase] at hs
      rw [show (k+1)%5=0 by omega]
      exact fun x hx => h.transfer (hs x hx)
    · rw [show 6+(k+1)%5=6+k%5+1 by omega]
      exact hs

theorem step_empty (d : System S) (cap : ℤ) : step d cap [] = [] := rfl

theorem empty_tail (d : System S) (cap : ℤ) (j k : ℕ) (h : scan d cap j = []) :
    scan d cap (j+k) = [] := by
  induction k with
  | zero => exact h
  | succ k ih => exact (congrArg (step d cap) ih).trans (step_empty d cap)

omit [DecidableEq S] in
theorem empty_impossible {t : Table S} {s : S} {p : ℤ}
    (h : t = []) (m : Has t s p) : False := by
  subst t
  obtain ⟨_,_,e⟩ := m
  contradiction

theorem empty_bound {d : System S} {k : ℕ} {s : S} {p : ℤ}
    (h : scan d (-43) 6 = []) (r : Run d (6+k) s p) : -43 < p := by
  exact lt_of_not_ge fun hc => empty_impossible (empty_tail d (-43) 6 k h) (covered r hc)

def Projected (d : System S) (i : ℕ) (s : S) : Prop :=
  ∃ p ∈ phases, p.1 = i ∧ d.project s ∈ p.2

structure Five (d : System S) : Prop where
  wrap : Dominates (scan d (-67) 6) (scan d (-67) 11)
  check : ∀ i : ℕ, i < 5 → ∀ x ∈ scan d (-67) (6+i),
    -69 ≤ x.2 ∧ Projected d i x.1

theorem Five.sound {d : System S} {k : ℕ} {s : S} {p : ℤ}
    (cert : Five d) (r : Run d (6+k) s p) :
    -69 ≤ p ∧ (p ≤ -67 → Projected d (k%5) s) := by
  by_cases hc : p ≤ -67
  · obtain ⟨v,le,m⟩ := (pump cert.wrap k).transfer (covered r hc)
    obtain ⟨hf,hp⟩ := cert.check (k%5) (by omega) (s,v) m
    exact ⟨hf.trans le,fun _ => hp⟩
  · exact ⟨by omega,fun h => (hc h).elim⟩



def dominatesB (t u : Table S) : Bool :=
  u.all fun x => t.any fun y => decide (y.1 = x.1 ∧ y.2 ≤ x.2)

theorem dominates_of_check {t u : Table S}
    (h : dominatesB t u = true) : Dominates t u := by
  intro x hx
  obtain ⟨⟨s,q⟩,m,e⟩ := List.any_eq_true.mp (List.all_eq_true.mp h x hx)
  obtain ⟨hs,hq⟩ := of_decide_eq_true e
  change s = x.1 at hs
  subst s
  exact ⟨q,hq,m⟩

def projectionB (d : System S) (i : ℕ) (x : S × ℤ) : Bool :=
  decide (-69 ≤ x.2) && phases.any fun p =>
    decide (p.1 = i ∧ d.project x.1 ∈ p.2)

def fiveB (d : System S) : Bool :=
  dominatesB (scan d (-67) 6) (scan d (-67) 11) &&
  (List.range 5).all fun i => (scan d (-67) (6+i)).all (projectionB d i)

theorem five_of_check {d : System S} (h : fiveB d = true) : Five d := by
  unfold fiveB at h
  rw [Bool.and_eq_true] at h
  obtain ⟨wrap,rows⟩ := h
  refine ⟨dominates_of_check wrap,?_⟩
  intro i hi x hx
  have he := List.all_eq_true.mp (List.all_eq_true.mp rows i (List.mem_range.mpr hi)) x hx
  change projectionB d i x = true at he
  unfold projectionB at he
  rw [Bool.and_eq_true] at he
  obtain ⟨le,m⟩ := he
  obtain ⟨p,hp,e⟩ := List.any_eq_true.mp m
  exact ⟨of_decide_eq_true le,p,hp,of_decide_eq_true e⟩

def limit (m : ℕ) : ℤ := if m%5 = 4 then -67 else -43

def Checked (d : System S) (m : ℕ) : Prop :=
  (m%5 ≠ 4 → scan d (-43) 6 = []) ∧ (m%5 = 4 → Five d)

/-- A physical cut may occur k columns after column 16. The replay graph
    only needs to represent this half when its cost meets the cap. -/
structure Side (d : System S) (m : ℕ) where
  k : ℕ
  state : S
  cost : ℤ
  low : cost ≤ limit m → Run d (6+k) state cost

structure Cut (d : System S) (m n w : ℕ) where
  l : Side d m
  r : Side d m
  width : n+1 = (16+l.k)+(16+r.k)
  budget : l.cost+r.cost ≤ 17*(5*(w:ℤ)-↑(2*m*n+2*m+2*n : ℕ))
  meet : m%5 = 4 → l.cost ≤ -67 → r.cost ≤ -67 →
    match6 (d.project l.state) (d.project r.state) = true

variable {d : System S} {m n w : ℕ}

theorem Side.ordinary (x : Side d m) (c : Checked d m) (h : m%5 ≠ 4) :
    -43 < x.cost := by
  refine lt_of_not_ge fun e => ?_
  exact (not_lt_of_ge e) (empty_bound (c.1 h) (x.low (by simpa [limit,h] using e)))

theorem Side.special (x : Side d m) (c : Checked d m) (h : m%5 = 4) :
    -69 ≤ x.cost ∧ (x.cost ≤ -67 → Projected d (x.k%5) x.state) := by
  by_cases e : x.cost ≤ -67
  · exact (c.2 h).sound (x.low (by simpa [limit,h] using e))
  · exact ⟨by omega,fun e' => (e e').elim⟩

def Cut.toHalfCertificate (a : Cut d m n w) (c : Checked d m) :
    HalfCertificate m n w where
  left := a.l.cost
  right := a.r.cost
  budget := a.budget
  empty h := ⟨a.l.ordinary c h, a.r.ordinary c h⟩
  floor4 h := ⟨(a.l.special c h).1, (a.r.special c h).1⟩
  cover h hl hr := by
    obtain ⟨p,hp,ep,mp⟩ := (a.l.special c h).2 hl
    obtain ⟨q,hq,eq,mq⟩ := (a.r.special c h).2 hr
    refine ⟨p,hp,q,hq,_,mp,_,mq,a.meet h hl hr,?_⟩
    rw [ep,eq]
    have := a.width
    omega

theorem exact_of_replay (c : Checked d m)
    (upper : ∃ x : Board m n, Legal x ∧ wt x = target m n)
    (cuts : ∀ x : Board m n, Legal x → wt x < target m n →
      Nonempty (Cut d m n (wt x))) : G m n = target m n := by
  apply exact_of_certificate m n upper
  intro x hx h
  obtain ⟨a⟩ := cuts x hx h
  exact ⟨a.toHalfCertificate c⟩

/-- A sequence of intermediate mixed-layer states. The integer p includes
    the initial potential adjustment (possibly negative). The terminal bound
    may include a final potential. Each link only asks for a Bellman inequality
    on the chosen continuation, not attainment of a minimum. -/
inductive Chain {Y : Type} (b : Y → ℤ) :
    Y → ℤ → ℤ → List (ℤ × ℤ) → Prop
  | stop {y p d} : p + b y ≤ d → Chain b y p d [(p,b y)]
  | link {y z p d tests} (w : ℤ) : b y ≤ w + b z →
      Chain b z (p+w) d tests → Chain b y p d ((p,b y)::tests)

theorem Chain.bounds {Y : Type} {b : Y → ℤ} {y : Y} {p d : ℤ}
    {tests : List (ℤ × ℤ)} (r : Chain b y p d tests) :
    p+b y ≤ d ∧ ∀ t ∈ tests, t.1+t.2 ≤ d := by
  induction r with
  | stop h =>
    refine ⟨h,?_⟩
    intro t ht
    rw [List.mem_singleton.mp ht]
    exact h
  | link w h _ ih =>
    refine ⟨by omega,?_⟩
    intro t ht
    rcases List.mem_cons.mp ht with e|m
    · rw [e]
      dsimp
      omega
    · exact ih.2 t m

/- Top and bottom are tested independently at the full remaining cap,
    so a coarse bound for either is a lower bound for the total.
    Central increments form a nonnegative sum. -/
omit [DecidableEq S] in
theorem safe_two_bands {Y : Type} {b : Y → ℤ} {y z : Y}
    {p q u v : ℤ} {a c : List (ℤ × ℤ)} {dst : S} {center : List ℤ}
    (top : Chain b y p u a) (bottom : Chain b z q v c)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hc : ∀ e ∈ center, 0 ≤ e) :
    Safe (⟨dst,u+v+center.sum,a++c⟩ : Arc S) := by
  have hs : 0 ≤ center.sum := List.sum_nonneg hc
  simp only [Safe,List.mem_append]
  refine ⟨by omega,?_⟩
  intro t ht
  rcases ht with h | h
  · have := top.bounds.2 t h
    omega
  · have := bottom.bounds.2 t h
    omega

theorem horizontal_nonneg (D z x old next : ℤ)
    (potential : 0 ≤ 17*(D+z)+next-old) (hx : z ≤ x) :
    0 ≤ 17*(D+x)+next-old := by omega

/-- Fully boolean finite conditions, without converting the board-side
    assumptions into booleans. -/
def checkedB (sys : System S) (height : ℕ) : Bool :=
  if height%5 = 4 then fiveB sys else (scan sys (-43) 6).isEmpty

theorem checked_of_check (h : checkedB d m = true) : Checked d m := by
  constructor
  · intro e
    simpa [checkedB,e] using h
  · intro e
    apply five_of_check
    simpa [checkedB,e] using h

#print axioms safe_two_bands
#print axioms checked_of_check
#print axioms merge_iff
#print axioms keep_of_safe
#print axioms covered
#print axioms pump
#print axioms five_of_check
#print axioms exact_of_replay
end RectangleAudit.Pruning



