import EdgeRule


namespace Grid.Encoding

def choices (a r : Nat) : List Nat :=
  if r = 0 then (List.range 3).filter (fun b => decide (a ≤ b))
  else if r ≤ a then [a-r] else []

theorem choices_spec (a r b : Nat) (ha : a ≤ 2) :
    b ∈ choices a r ↔ b < 3 ∧ a - b = r := by
  unfold choices
  split
  · simp only [List.mem_filter,List.mem_range,decide_eq_true_eq]
    omega
  · split
    · rw [List.mem_singleton]
      omega
    · rw [iff_false_intro (List.not_mem_nil), false_iff]
      omega

def tuples (f : Fin 5 → List Nat) : List Nat :=
  (f 0).flatMap fun a => (f 1).flatMap fun b => (f 2).flatMap fun c =>
    (f 3).flatMap fun d => (f 4).map fun e => 81*a+27*b+9*c+3*d+e

def leftDigits (v : Nat) (i : Fin 5) :=
  choices (cap (colOf v) i) (reqOf v i).val

def deficitDigits (v b : Nat) (i : Fin 5) :=
  List.range (min (cap (decode b) i) (colOf v i).val + 1)

def backwards (v : Nat) :=
  (tuples (leftDigits v)).flatMap fun b =>
    (tuples (deficitDigits v b)).map fun d => 243*b+d

private def allDigits (_ : Fin 5) := List.range 3

private theorem allTuples : tuples allDigits = List.range 243 := by
  decide +kernel

private theorem embedFlat {α β : Type} {l r : List α} (h : l.Sublist r)
    {f g : α → List β} (e : ∀ a, (f a).Sublist (g a)) :
    (l.flatMap f).Sublist (r.flatMap g) := by
  induction h with
  | slnil => exact List.Sublist.refl _
  | cons a _ ih =>
    rw [List.flatMap_cons]
    exact ih.trans (List.sublist_append_right _ _)
  | cons_cons a _ ih =>
    rw [List.flatMap_cons,List.flatMap_cons]
    exact (e a).append ih

private theorem embedTuples (f : Fin 5 → List Nat)
    (h : ∀ i, (f i).Sublist (List.range 3)) :
    (tuples f).Sublist (List.range 243) := by
  rw [← allTuples]
  unfold tuples allDigits
  refine embedFlat (h 0) (fun a => embedFlat (h 1) (fun b =>
    embedFlat (h 2) (fun c => embedFlat (h 3) (fun d => ?_))))
  exact (h 4).map _

private theorem tuples_spec (f : Fin 5 → List Nat)
    (h : ∀ i, (f i).Sublist (List.range 3)) (x : Nat) :
    x ∈ tuples f ↔ x < 243 ∧ ∀ i, (decode x i).val ∈ f i := by
  constructor
  · intro hx
    have lt := List.mem_range.mp ((embedTuples f h).subset hx)
    unfold tuples at hx
    simp only [List.mem_flatMap,List.mem_map] at hx
    obtain ⟨a,ha,b,hb,c,hc,d,hd,e,he,rfl⟩ := hx
    refine ⟨lt,?_⟩
    intro i
    have aa := List.mem_range.mp ((h 0).subset ha)
    have bb := List.mem_range.mp ((h 1).subset hb)
    have cc := List.mem_range.mp ((h 2).subset hc)
    have dd := List.mem_range.mp ((h 3).subset hd)
    have ee := List.mem_range.mp ((h 4).subset he)
    have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
    let n := 81*a+27*b+9*c+3*d+e
    rcases hi with h0|h1|h2|h3|h4 <;> subst i
    · change n / 81 % 3 ∈ f 0
      rw [show n / 81 % 3 = a by unfold n; omega]
      exact ha
    · change n / 27 % 3 ∈ f 1
      rw [show n / 27 % 3 = b by unfold n; omega]
      exact hb
    · change n / 9 % 3 ∈ f 2
      rw [show n / 9 % 3 = c by unfold n; omega]
      exact hc
    · change n / 3 % 3 ∈ f 3
      rw [show n / 3 % 3 = d by unfold n; omega]
      exact hd
    · change n / 1 % 3 ∈ f 4
      rw [show n / 1 % 3 = e by unfold n; omega]
      exact he
  · rintro ⟨lt,a⟩
    unfold tuples
    exact List.mem_flatMap.mpr ⟨_,a 0,List.mem_flatMap.mpr ⟨_,a 1,
      List.mem_flatMap.mpr ⟨_,a 2,List.mem_flatMap.mpr ⟨_,a 3,
        List.mem_map.mpr ⟨_,a 4,code_round_trip ⟨x,lt⟩⟩⟩⟩⟩⟩

private theorem leftSub (v : Nat) (i : Fin 5) :
    (leftDigits v i).Sublist (List.range 3) := by
  unfold leftDigits choices
  have ha : cap (colOf v) i ≤ 2 := Nat.sub_le _ _
  split
  · exact List.filter_sublist
  · split
    · exact List.singleton_sublist.mpr (List.mem_range.mpr (by omega))
    · exact List.nil_sublist _

private theorem rangeSub {m n : Nat} (h : m ≤ n) :
    (List.range m).Sublist (List.range n) := by
  induction h with
  | refl => exact List.Sublist.refl _
  | step _ ih =>
    rw [List.range_succ]
    exact ih.trans (List.sublist_append_left _ _)

private theorem deficitSub (v b : Nat) (i : Fin 5) :
    (deficitDigits v b i).Sublist (List.range 3) := by
  unfold deficitDigits
  have h : min (cap (decode b) i) (colOf v i).val + 1 ≤ 3 :=
    Nat.succ_le_succ (Nat.le_trans (Nat.min_le_right _ _) (Nat.le_of_lt_succ (colOf v i).isLt))
  exact rangeSub h

theorem backwards_mem (u v : Nat) (hv : v ∈ keys) :
    u ∈ backwards v ↔ u ∈ incoming v := by
  rw [source_rule u v hv,backwards,List.mem_flatMap]
  constructor
  · rintro ⟨b,hb,hm⟩
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hm
    obtain ⟨bl,bc⟩ := (tuples_spec _ (leftSub v) b).mp hb
    obtain ⟨dl,dc⟩ := (tuples_spec _ (deficitSub v b) d).mp hd
    refine ⟨by omega,?_⟩
    have cb : colOf (243*b+d) = decode b := by
      unfold colOf
      rw [show (243*b+d)/243 = b by omega]
    have rd : reqOf (243*b+d) = decode d := by
      unfold reqOf
      rw [show (243*b+d)%243 = d by omega]
    rw [cb,rd]
    intro i
    exact ⟨Nat.le_of_lt_succ (List.mem_range.mp (dc i)),
      ((choices_spec _ _ _ (show cap (colOf v) i ≤ 2 from Nat.sub_le _ _)).mp (bc i)).2⟩
  · rintro ⟨bound,h⟩
    refine ⟨u/243,(tuples_spec _ (leftSub v) _).mpr ⟨by omega,?_⟩,
      List.mem_map.mpr ⟨u%243,(tuples_spec _ (deficitSub v (u/243)) _).mpr
        ⟨by omega,?_⟩,by omega⟩⟩
    · intro i
      exact (choices_spec _ _ _ (show cap (colOf v) i ≤ 2 from Nat.sub_le _ _)).mpr
        ⟨(colOf u i).isLt,(h i).2⟩
    · intro i
      exact List.mem_range.mpr (Nat.lt_succ_of_le (h i).1)

private theorem blocks_sorted (l : List Nat) (h : l.Pairwise (· < ·)) :
    (l.flatMap (fun b => (List.range 243).map (fun d => 243*b+d))).Pairwise (· < ·) := by
  induction l with
  | nil => exact List.Pairwise.nil
  | cons a l ih =>
    obtain ⟨ha,hl⟩ := List.pairwise_cons.mp h
    rw [List.flatMap_cons,List.pairwise_append]
    refine ⟨List.pairwise_map.mpr (List.Pairwise.imp (fun {x y} hxy =>
      show 243*a+x < 243*a+y by omega) List.pairwise_lt_range),ih hl,?_⟩
    intro x hx y hy
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,hy⟩ := List.mem_flatMap.mp hy
    obtain ⟨e,_,rfl⟩ := List.mem_map.mp hy
    have hab := ha b hb
    have := List.mem_range.mp hd
    omega

theorem backwards_eq (v : Nat) (hv : v ∈ keys) : backwards v = incoming v := by
  have sub : (backwards v).Sublist
      ((List.range 243).flatMap (fun b => (List.range 243).map (fun d => 243*b+d))) :=
    embedFlat (embedTuples _ (leftSub v)) (fun b => (embedTuples _ (deficitSub v b)).map _)
  have lhs : (backwards v).Pairwise (· < ·) :=
    (blocks_sorted _ List.pairwise_lt_range).sublist sub
  have rhs : (incoming v).Pairwise (· < ·) :=
    List.Pairwise.filter (fun u => edge u v)
      (List.Pairwise.filter valid List.pairwise_lt_range)
  have p : (backwards v).Perm (incoming v) :=
    (List.perm_ext_iff_of_nodup (lhs.imp (fun h => Nat.ne_of_lt h))
      (rhs.imp (fun h => Nat.ne_of_lt h))).mpr (fun u => backwards_mem u v hv)
  exact List.Perm.eq_of_pairwise (fun _ _ _ _ h g => by omega) lhs rhs p

#print axioms backwards_eq

end Grid.Encoding

