import SmallData11
import SmallData12
open StripGeneral.Rectangle
namespace RectangleAudit.Small
variable {m : Nat}

def paths (D : Routes m) (r : Fin 5) : Nat → Fin 4 → List (Word m)
  | 0, i => [D.back i ++ D.tail r]
  | k+1, i => (D.row i).flatMap fun p => (paths D r k p.2).map (p.1 ++ ·)

theorem prepend (w : Word m) {xs : List (Word m)} (h : xs.Nodup) :
    (xs.map (w ++ ·)).Nodup := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro q
    obtain ⟨b,hb,e⟩ := List.mem_map.mp q
    exact h.1 (List.append_cancel_left e ▸ hb)

theorem separate (row : List (Block m)) (f : Fin 4 → List (Word m))
    (u : (row.map Prod.fst).Nodup) (v : ∀ p ∈ row, p.1.length = 5)
    (w : ∀ i, (f i).Nodup) :
    (row.flatMap fun p => (f p.2).map (p.1 ++ ·)).Nodup := by
  induction row with
  | nil => simp
  | cons a as ih =>
    rw [List.map_cons,List.nodup_cons] at u
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨prepend _ (w _),ih u.2 (fun p h => v p (by simp [h])),?_⟩
    intro x hx y hy e
    obtain ⟨t,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨p,hp,hq⟩ := List.mem_flatMap.mp hy
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hq
    have eq := List.append_inj_left e ((v a (by simp)).trans (v p (by simp [hp])).symm)
    exact u.1 (List.mem_map.mpr ⟨p,hp,eq.symm⟩)

theorem row_ok {D : Routes m} (rows : ∀ i, RowsOK D i) {i : Fin 4}
    {p : Block m} (hp : p ∈ D.row i) : BlockOK D i p :=
  of_decide_eq_true (List.all_eq_true.mp (rows i).2.2 p hp)

theorem distinct {D : Routes m} (rows : ∀ i, RowsOK D i) (r : Fin 5)
    (k : Nat) (i : Fin 4) : (paths D r k i).Nodup := by
  induction k generalizing i with
  | zero => simp [paths]
  | succ k ih =>
    rw [paths]
    exact separate _ _ (rows i).1 (fun _ h => (row_ok rows h).1) ih

theorem total_append (x y : Word m) : total (x++y) = total x + total y := by
  simp [total,List.sum_append]

theorem sound {D : Routes m} (rows : ∀ i, RowsOK D i) {r : Fin 5}
    (ends : EndsOK D r) {k : Nat} {i : Fin 4} {w : Word m} (h : w ∈ paths D r k i) :
    Walk (D.node i) w ∧ w.length = 5*k+5+(D.tail r).length ∧
    total w = D.offset i - D.offset 0 + total (D.tail r) := by
  induction k generalizing i w with
  | zero =>
    simp only [paths,List.mem_singleton] at h
    subst w
    obtain ⟨a,b,c⟩ := (rows i).2.1
    simp only at a b c
    exact ⟨follow c ends.2.1,by simp [a],by rw [total_append,b]⟩
  | succ k ih =>
    rw [paths] at h
    obtain ⟨p,hp,q⟩ := List.mem_flatMap.mp h
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp q
    obtain ⟨a,b,c⟩ := row_ok rows hp
    obtain ⟨e,f,g⟩ := ih hu
    exact ⟨follow c e,by rw [List.length_append]; omega,by rw [total_append]; omega⟩

def family (D : Routes m) (r : Fin 5) (k : Nat) :=
  (paths D r k 0).map (D.lead r ++ ·)

theorem family_ok {D : Routes m} (rows : ∀ i, RowsOK D i) (ends : ∀ r, EndsOK D r)
    (n : Nat) (hn : 33 ≤ n) :
    ∃ r k, (family D r k).Nodup ∧ n ≤ 5*k+33 ∧
    ∀ w ∈ family D r k, LegalFrom (blank m) w ∧ w.length = n ∧ total w ≤ 20 := by
  let r : Fin 5 := ⟨n%5,by omega⟩
  obtain ⟨a,b,c,d,e⟩ := ends r
  change _ = n%5 at c
  let k := (n-((D.lead r).length+(D.tail r).length+5))/5
  refine ⟨r,k,prepend _ (distinct rows _ _ _),by unfold k; omega,?_⟩
  intro w h
  obtain ⟨u,hu,rfl⟩ := List.mem_map.mp h
  obtain ⟨p,q,s⟩ := sound rows (ends r) hu
  exact ⟨legal_source (follow a p),by rw [List.length_append]; unfold k at *; omega,
    by rw [total_append]; omega⟩

#print axioms family_ok
end RectangleAudit.Small
