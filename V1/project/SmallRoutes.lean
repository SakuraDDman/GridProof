import SmallPrice
open StripGeneral.Rectangle
namespace RectangleAudit.Small
noncomputable section
variable {m : Nat}
abbrev Word (m : Nat) := List (Col m)
abbrev Block (m : Nat) := Word m × Fin 4

def source (m : Nat) : State m := ⟨blank m,fun _ => 0,fun _ => Nat.zero_le _⟩

def Fits (s t : State m) : Prop :=
  (∀ i, s.last i = t.last i) ∧ ∀ i, s.need i ≤ t.need i

def Trip (s : State m) : Word m → State m → Prop
  | [], t => Fits s t
  | c::cs, t => (∀ i, s.need i ≤ (c i).val) ∧ Trip (appendCol s c) cs t

@[instance_reducible] def tripDec (s : State m) (xs : Word m) (t : State m) : Decidable (Trip s xs t) := by
  induction xs generalizing s with
  | nil => rw [Trip,Fits]; infer_instance
  | cons c cs ih =>
    rw [Trip]
    letI := ih (appendCol s c)
    infer_instance
attribute [local instance] tripDec

@[instance_reducible] def walkDec (s : State m) (xs : Word m) : Decidable (Walk s xs) := by
  induction xs generalizing s with
  | nil =>
    rw [Walk]
    exact decidable_of_iff (∀ i, s.need i ≤ (blank m i).val)
      ⟨fun h => ⟨h,rfl⟩,fun h => h.1⟩
  | cons c cs ih =>
    rw [Walk]
    letI := ih (appendCol s c)
    letI : Decidable (Edge s (appendCol s c)) :=
      decidable_of_iff (∀ i, s.need i ≤ (c i).val) ⟨fun h => ⟨h,rfl⟩,fun h => h.1⟩
    infer_instance
attribute [local instance] walkDec

@[instance_reducible] def colDec : DecidableEq (Col m) := fun a b =>
  decidable_of_iff (∀ i, a i = b i) ⟨funext,fun h => congrFun h⟩
attribute [local instance] colDec

theorem follow {s t : State m} {xs ys : Word m} (e : Trip s xs t) (h : Walk t ys) :
    Walk s (xs ++ ys) := by
  induction xs generalizing s with
  | nil =>
    rw [List.nil_append]
    change Fits s t at e
    have eq : s.last = t.last := funext e.1
    cases ys with
    | nil => exact ⟨fun i => Nat.le_trans (e.2 i) (h.1 i), rfl⟩
    | cons b bs =>
      rw [Walk] at h ⊢
      refine ⟨⟨fun i => Nat.le_trans (e.2 i) (h.1.1 i),rfl⟩,?_⟩
      have u : appendCol s b = appendCol t b := by
        cases s; cases t; simp only at eq; cases eq; rfl
      rw [u]
      exact h.2
  | cons c cs ih =>
    rw [Trip] at e
    rw [List.cons_append,Walk]
    exact ⟨⟨e.1,rfl⟩,ih e.2⟩

theorem legal_source {xs : Word m} (e : Walk (source m) xs) :
    LegalFrom (blank m) xs := by
  cases xs with
  | nil => trivial
  | cons c cs => exact (walk_iff cs _ _).mp e.2

structure Routes (m : Nat) where
  node : Fin 4 → State m
  offset : Fin 4 → Int
  row : Fin 4 → List (Block m)
  back : Fin 4 → Word m
  lead : Fin 5 → Word m
  tail : Fin 5 → Word m

def BlockOK (D : Routes m) (i : Fin 4) (p : Block m) : Prop :=
  p.1.length = 5 ∧ total p.1 = D.offset i - D.offset p.2 ∧
    Trip (D.node i) p.1 (D.node p.2)
instance (D : Routes m) (i : Fin 4) (p : Block m) : Decidable (BlockOK D i p) := by
  unfold BlockOK
  infer_instance

def RowsOK (D : Routes m) (i : Fin 4) : Prop :=
  ((D.row i).map Prod.fst).Nodup ∧ BlockOK D i (D.back i,0) ∧
    (D.row i).all (fun p => decide (BlockOK D i p)) = true
instance (D : Routes m) (i : Fin 4) : Decidable (RowsOK D i) := by
  unfold RowsOK
  infer_instance

def EndsOK (D : Routes m) (r : Fin 5) : Prop :=
  Trip (source m) (D.lead r) (D.node 0) ∧ Walk (D.node 0) (D.tail r) ∧
  ((D.lead r).length + (D.tail r).length) % 5 = r.val ∧
  (D.lead r).length + (D.tail r).length ≤ 28 ∧
  total (D.lead r) + total (D.tail r) ≤ 20
instance (D : Routes m) (r : Fin 5) : Decidable (EndsOK D r) := by
  unfold EndsOK
  infer_instance
#print axioms follow
#print axioms legal_source
end
end RectangleAudit.Small

