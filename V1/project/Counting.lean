import BoardCount
import Mathlib.Data.Finset.Powerset
open StripGeneral.Rectangle Finset
namespace RectangleAudit.Counting
variable {m n : ℕ}

def LeCol (x y : Col m) : Prop := ∀ i, (x i).val ≤ (y i).val

theorem leValue {x y : Col m} (h : LeCol x y) (i : ℕ) : value x i ≤ value y i := by
  unfold value
  split
  · exact h _
  · exact le_rfl

theorem cross_mono {a b c x y z : Col m}
    (ha : LeCol a x) (hb : LeCol b y) (hc : LeCol c z) (h : Cross a b c) :
    Cross x y z := by
  intro i
  have h₁ := ha i
  have h₂ := hb i
  have h₃ := hc i
  have h₄ := leValue hb (i.val-1)
  have h₅ := leValue hb (i.val+1)
  have e := h i
  split <;> split at e <;> omega

theorem legal_mono {x y : Board m n} (hx : Legal x) (h : ∀ j, LeCol (x j) (y j)) :
    Legal y := by
  have go {k : ℕ} (x y : Board m k) (a b : Col m) (ha : LeCol a b)
      (hl : LegalFrom a (List.ofFn x)) (hxy : ∀ j, LeCol (x j) (y j)) :
      LegalFrom b (List.ofFn y) := by
    induction k generalizing a b with
    | zero => simp [LegalFrom]
    | succ k ih =>
      rw [List.ofFn_succ,LegalFrom] at hl ⊢
      refine ⟨cross_mono ha (hxy 0) ?_ hl.1,ih _ _ _ _ (hxy 0) hl.2 (fun j => hxy j.succ)⟩
      cases k with
      | zero => simp [LeCol]
      | succ k =>
        rw [List.ofFn_succ,List.ofFn_succ]
        exact hxy _
  exact go x y _ _ (fun _ => le_rfl) hx h

abbrev Site (m n : ℕ) := Fin n × Fin m

def readCell (x : Board m n) (p : Site m n) := (x p.1 p.2).val

theorem total (x : Board m n) : wt x = ∑ p : Site m n, readCell x p := by
  have conv (f : ℕ → ℕ) (l : ℕ) : ((List.range l).map f).sum = ∑ i ∈ range l, f i := by
    induction l with
    | zero => simp
    | succ l ih => simp [List.range_succ, ih, sum_range_succ]
  rw [Fintype.sum_prod_type]
  simp only [wt,List.map_ofFn,List.sum_ofFn,Function.comp_apply,weight,conv]
  apply sum_congr rfl
  intro j _
  rw [Finset.sum_range]
  apply sum_congr rfl
  intro i _
  simp [value,i.isLt,readCell]

def add (x : Board m n) (s : Finset (Site m n)) : Board m n :=
  fun j i => ⟨min 2 ((x j i).val + if (j,i) ∈ s then 1 else 0),by omega⟩

theorem add_legal {x : Board m n} (hx : Legal x) (s : Finset (Site m n)) :
    Legal (add x s) := by
  apply legal_mono hx
  intro j i
  simp only [add]
  have := (x j i).isLt
  omega

def Safe (x : Board m n) (s : Finset (Site m n)) := ∀ p ∈ s, readCell x p ≤ 1

theorem added {x : Board m n} {s : Finset (Site m n)} (h : Safe x s) (p : Site m n) :
    readCell (add x s) p = readCell x p + if p ∈ s then 1 else 0 := by
  have hh := (x p.1 p.2).isLt
  have hs := h p
  simp only [readCell,add,Prod.mk.eta] at hs ⊢
  by_cases hp : p ∈ s
  · have h1 := hs hp
    rw [if_pos hp]
    omega
  · rw [if_neg hp]
    omega

theorem add_weight {x : Board m n} {s : Finset (Site m n)} (h : Safe x s) :
    wt (add x s) = wt x + s.card := by
  rw [total,total]
  simp [added h,sum_add_distrib]

theorem recover {x y : Board m n} {s t E : Finset (Site m n)}
    (hx : Safe x E) (hy : Safe y E) (hs : s ⊆ E) (ht : t ⊆ E)
    (agree : ∀ p ∈ E, readCell x p = readCell y p) (he : add x s = add y t) :
    x = y ∧ s = t := by
  have both (p : Site m n) : readCell x p = readCell y p ∧ (p ∈ s ↔ p ∈ t) := by
    have eq := congrArg (fun z => readCell z p) he

    rw [added (fun i hi => hx i (hs hi)),added (fun i hi => hy i (ht hi))] at eq
    by_cases hp : p ∈ E
    · have hh := agree p hp
      split at eq <;> split at eq <;> simp_all
    · have hn : p ∉ s := fun h => hp (hs h)
      have hm : p ∉ t := fun h => hp (ht h)
      simp [hn,hm] at eq ⊢
      exact eq
  exact ⟨funext fun j => funext fun i => Fin.ext (both (j,i)).1,Finset.ext fun p => (both p).2⟩


noncomputable section
open Classical

theorem many (F : Finset (Board m n)) (E : Finset (Site m n)) (j : ℕ)
    (opt : ∀ x ∈ F, Legal x ∧ wt x = G m n ∧ Safe x E)
    (agree : ∀ x ∈ F, ∀ y ∈ F, ∀ p ∈ E, readCell x p = readCell y p) :
    F.card * E.card.choose j ≤ A m j n := by
  rw [← card_powersetCard, ← card_product]
  unfold A
  apply card_le_card_of_injOn (fun a => add a.1 a.2)
  · intro a ha
    obtain ⟨hx,hs⟩ := mem_product.mp ha
    obtain ⟨hl,hw,he⟩ := opt _ hx
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.mp hs
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _,add_legal hl _⟩,?_⟩
    rw [add_weight (fun i hi => he i (hsub hi)),hw,hcard]
  · intro a ha b hb e
    obtain ⟨hx,hs⟩ := mem_product.mp ha
    obtain ⟨hy,ht⟩ := mem_product.mp hb
    obtain ⟨h1,h2⟩ := recover (opt _ hx).2.2 (opt _ hy).2.2
      (mem_powersetCard.mp hs).1 (mem_powersetCard.mp ht).1 (agree _ hx _ hy) e
    exact Prod.ext h1 h2

def fifth (hm : 5 ≤ m) (n : ℕ) : Finset (Site m n) :=
  Finset.univ.image (fun i : Fin (n-2) => (⟨i.val+1,by omega⟩,⟨4,by omega⟩))

theorem fifth_card (hm : 5 ≤ m) (n : ℕ) : (fifth hm n).card = n-2 := by
  unfold fifth
  rw [card_image_of_injective]
  · simp
  · intro i j he
    have hh := congrArg (fun p : Site m n => p.1.val) he
    exact Fin.ext (Nat.succ.inj hh)

theorem fifth_bound (hm : 5 ≤ m) (F : Finset (Board m n)) (j : ℕ)
    (opt : ∀ x ∈ F, Legal x ∧ wt x = G m n ∧ Safe x (fifth hm n))
    (agree : ∀ x ∈ F, ∀ y ∈ F, ∀ p ∈ fifth hm n, readCell x p = readCell y p) :
    F.card * (n-2).choose j ≤ A m j n := by
  simpa only [fifth_card] using many F (fifth hm n) j opt agree


def ones (m n : ℕ) : Board m n := fun _ _ => 1

theorem ones_legal (hm : 2 ≤ m) : Legal (ones m n) := by
  have hh (l : List (Col m)) (a : Col m) (h : ∀ b ∈ l, ∀ i, (b i).val = 1) :
      LegalFrom a l := by
    induction l generalizing a with
    | nil => trivial
    | cons b bs ih =>
      rw [LegalFrom]
      refine ⟨?_,ih b (fun c hc => h c (by simp [hc]))⟩
      intro i
      have h1 := h b (by simp)
      have hu := h1 i
      by_cases hz : i.val = 0
      · have hv : value b (i.val+1) = 1 := by
          rw [value,dif_pos (by omega)]
          exact h1 _
        omega
      · have hv : value b (i.val-1) = 1 := by
          rw [value,dif_pos (by omega)]
          exact h1 _
        rw [if_neg hz]
        omega
  apply hh
  simp [ones]

theorem optimal_weight (hm : 2 ≤ m) : G m n ≤ n*m := by
  have ha := ((weight_iff (m:=m) (n:=n) _).mp rfl).1 _ (ones_legal (n:=n) hm)
  rw [total] at ha
  simpa [Site,readCell,ones] using ha

def room (x : Board m n) := univ.filter (fun p => readCell x p ≤ 1)

theorem room_safe (x : Board m n) : Safe x (room x) :=
  fun _ hp => (mem_filter.mp hp).2

theorem room_size (hm : 2 ≤ m) (x : Board m n) (hw : wt x = G m n) :
    (n*m+1)/2 ≤ (room x).card := by
  have h : ∑ _p : Site m n, 2 ≤
      ∑ p : Site m n, (readCell x p + 2 * (if readCell x p ≤ 1 then 1 else 0)) := by
    apply sum_le_sum
    intro i _
    split <;> omega
  rw [sum_add_distrib,← Finset.mul_sum,← total,← card_filter] at h
  change _ ≤ wt x + 2 * (room x).card at h
  have e : (∑ _p : Site m n, 2) = n*m*2 := by simp [Site]
  rw [e,hw] at h
  have hh := optimal_weight (n:=n) hm
  omega

theorem lower (hm : 2 ≤ m) (n j : ℕ) :
    ((n*m+1)/2).choose j ≤ A m j n := by
  obtain ⟨x,hx,hw⟩ := ((weight_iff (m:=m) (n:=n) _).mp rfl).2
  apply le_trans (Nat.choose_le_choose j (room_size hm x hw))
  have h := many {x} (room x) j (by simpa using And.intro hx (And.intro hw (room_safe x)))
    (by simp)
  simpa using h

theorem binomial_bound (n j : ℕ) (h : 2*j+2 ≤ n) :
    n^j ≤ 2^j * j.factorial * (n-2).choose j := by
  have hl : n ≤ 2 * (n-2+1-j) := by omega
  have hh := Nat.pow_le_pow_left hl j
  rw [Nat.mul_pow] at hh
  have hn := Nat.pow_sub_le_descFactorial (n-2) j
  rw [Nat.descFactorial_eq_factorial_mul_choose] at hn
  rw [Nat.mul_assoc]
  exact le_trans hh (Nat.mul_le_mul_left _ hn)


def layer (m n j : ℕ) := (feasible m n).filter (fun x => wt x = G m n + j)

theorem layer_mem {x : Board m n} {j : ℕ} :
    x ∈ layer m n j ↔ Legal x ∧ wt x = G m n + j := by simp [layer,feasible]

-- Collision control for arbitrary optimal boards. Retain the chosen mask
-- in the codomain, which lets us subtract pointwise even if base boards
-- need not agree anywhere.
theorem transfer (hm : 2 ≤ m) (n j : ℕ) :
    A m 0 n * ((n*m+1)/2).choose j ≤ A m j n * (n*m).choose j := by
  let V := (layer m n 0).sigma (fun x => powersetCard j (room x))
  let W := layer m n j ×ˢ powersetCard j (univ : Finset (Site m n))
  have h₁ : A m 0 n * ((n*m+1)/2).choose j ≤ V.card := by
    unfold V
    rw [card_sigma]
    have he : A m 0 n * ((n*m+1)/2).choose j =
        ∑ _x ∈ layer m n 0, ((n*m+1)/2).choose j := by
      simp [layer,A]
    rw [he]
    apply sum_le_sum
    intro x hx
    rw [card_powersetCard]
    exact Nat.choose_le_choose _ (room_size hm x (layer_mem.mp hx).2)
  have h₂ : W.card = A m j n * (n*m).choose j := by
    simp [W,Site,A,layer]
  rw [← h₂]
  apply le_trans h₁
  apply card_le_card_of_injOn (fun a => (add a.1 a.2,a.2))
  · intro a ha
    obtain ⟨hx,hs⟩ := mem_sigma.mp ha
    obtain ⟨hl,hw⟩ := layer_mem.mp hx
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.mp hs
    refine mem_product.mpr ⟨layer_mem.mpr ⟨add_legal hl _,?_⟩,
      mem_powersetCard.mpr ⟨subset_univ _,hcard⟩⟩
    rw [add_weight (fun i hi => room_safe _ i (hsub hi)),hw,hcard,Nat.add_zero]
  · rintro ⟨x,s⟩ ha ⟨y,t⟩ hb he
    change (add x s,s) = (add y t,t) at he
    obtain ⟨ee,rfl⟩ := Prod.mk.inj he
    have hs : s ⊆ room x := (mem_powersetCard.mp (mem_sigma.mp ha).2).1
    have ht : s ⊆ room y := (mem_powersetCard.mp (mem_sigma.mp hb).2).1
    have eq : x = y := by
      funext a b
      apply Fin.ext
      have h := congrArg (fun z => readCell z (a,b)) ee
      change readCell (add x s) (a,b) = readCell (add y s) (a,b) at h
      rw [added (fun i hi => room_safe x i (hs hi)),added (fun i hi => room_safe y i (ht hi))] at h
      exact Nat.add_right_cancel h
    rw [eq]

theorem polynomial_lower (hm : 5 ≤ m) (F : Finset (Board m n)) (j : ℕ)
    (hn : 2*j+2 ≤ n)
    (opt : ∀ x ∈ F, Legal x ∧ wt x = G m n ∧ Safe x (fifth hm n))
    (agree : ∀ x ∈ F, ∀ y ∈ F, ∀ p ∈ fifth hm n, readCell x p = readCell y p) :
    F.card * n^j ≤ 2^j * j.factorial * A m j n := by
  calc
    _ ≤ F.card * (2^j * j.factorial * (n-2).choose j) :=
        Nat.mul_le_mul_left _ (binomial_bound n j hn)
    _ = 2^j * j.factorial * (F.card * (n-2).choose j) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_left _ (fifth_bound hm F j opt agree)


theorem choose_ratio (M j : ℕ) (h : 4*j ≤ M) :
    M.choose j ≤ 4^j * ((M+1)/2).choose j := by
  apply Nat.le_of_mul_le_mul_left _ (Nat.factorial_pos j)
  rw [Nat.mul_left_comm j.factorial, ← Nat.descFactorial_eq_factorial_mul_choose,
    ← Nat.descFactorial_eq_factorial_mul_choose]
  calc
    _ ≤ M^j := Nat.descFactorial_le_pow M j
    _ ≤ (4 * ((M+1)/2+1-j))^j := Nat.pow_le_pow_left (by omega) j
    _ ≤ _ := by
      rw [Nat.mul_pow]
      exact Nat.mul_le_mul_left _ (Nat.pow_sub_le_descFactorial _ _)

theorem constant_transfer (hm : 2 ≤ m) (n j : ℕ) (h : 4*j ≤ n*m) :
    A m 0 n ≤ 4^j * A m j n := by
  have hp : 0 < ((n*m+1)/2).choose j := Nat.choose_pos (by omega)
  apply Nat.le_of_mul_le_mul_right _ hp
  apply le_trans (transfer hm n j)
  rw [Nat.mul_comm (4^j),Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ (choose_ratio _ _ h)

open Filter Topology

theorem eventual_lower (hm : 5 ≤ m) (j : ℕ) {c : ℝ} (hc : 0 < c)
    (family : ∀ᶠ (n : ℕ) in atTop, ∃ F : Finset (Board m n),
      c * Growth.rho^n ≤ (F.card : ℝ) ∧
      (∀ x ∈ F, Legal x ∧ wt x = G m n ∧ Safe x (fifth hm n)) ∧
      (∀ x ∈ F, ∀ y ∈ F, ∀ p ∈ fifth hm n, readCell x p = readCell y p)) :
    ∃ d : ℝ, 0 < d ∧ ∀ᶠ (n : ℕ) in atTop,
      d * (n:ℝ)^j * Growth.rho^n ≤ (A m j n : ℝ) := by
  let K := 2^j * j.factorial
  have hk : 0 < K := Nat.mul_pos (by positivity) (Nat.factorial_pos _)
  have hkr : (0:ℝ) < K := by exact_mod_cast hk
  refine ⟨c / K,div_pos hc hkr,?_⟩
  filter_upwards [family,eventually_ge_atTop (2*j+2)] with n hf hn
  obtain ⟨F,hF,opt,agree⟩ := hf
  have hl : (F.card:ℝ) * (n:ℝ)^j ≤ (K:ℝ) * (A m j n:ℝ) := by
    exact_mod_cast (show F.card * n^j ≤ K * A m j n from polynomial_lower hm F j hn opt agree)
  rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ hkr,mul_right_comm,mul_comm (A m j n:ℝ)]
  exact le_trans (mul_le_mul_of_nonneg_right hF (by positivity)) hl

theorem family_root (hm : 5 ≤ m) (j k : ℕ) {c C : ℝ} (hc : 0 < c) (hC : 0 < C)
    (family : ∀ᶠ (n : ℕ) in atTop, ∃ F : Finset (Board m n),
      c * Growth.rho^n ≤ (F.card : ℝ) ∧
      (∀ x ∈ F, Legal x ∧ wt x = G m n ∧ Safe x (fifth hm n)) ∧
      (∀ x ∈ F, ∀ y ∈ F, ∀ p ∈ fifth hm n, readCell x p = readCell y p))
    (upper : ∀ᶠ (n : ℕ) in atTop, (A m j n : ℝ) ≤ C*(n:ℝ)^k * Growth.rho^n) :
    Tendsto (fun n : ℕ => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨d,hd,hl⟩ := eventual_lower hm j hc family
  exact root_of_bounds m j hd hC k (hl.and upper)


-- This alternative transfer needs no uniform row in the optimal family.
theorem root_transfer (hm : 2 ≤ m) (j k : ℕ) {C : ℝ} (hC : 0 < C)
    (optimal : Tendsto (fun n : ℕ => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho))
    (upper : ∀ᶠ (n : ℕ) in atTop, (A m j n : ℝ) ≤ C*(n:ℝ)^k * Growth.rho^n) :
    Tendsto (fun n : ℕ => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  have d : 0 < (1:ℝ)/4^j := by positivity
  have fac : Tendsto (fun n : ℕ => ((1:ℝ)/4^j) ^ (1/(n:ℝ))) atTop (𝓝 1) := by
    simpa using Growth.factor d (show (0:ℝ) < 1 by norm_num) 0
  have hr : 0 < Growth.rho := by unfold Growth.rho; positivity
  have low := fac.mul optimal
  rw [one_mul] at low
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' low (Growth.factor hC hr k)
  · filter_upwards [eventually_ge_atTop (4*j)] with n hn
    have hnm : 4*j ≤ n*m := hn.trans (Nat.le_mul_of_pos_right n (by omega))
    have h₁ : (A m 0 n:ℝ) ≤ (4:ℝ)^j * A m j n := by exact_mod_cast constant_transfer hm n j hnm

    rw [← Real.mul_rpow d.le (by positivity)]
    apply Real.rpow_le_rpow (by positivity) _ (by positivity)
    rw [div_mul_eq_mul_div,one_mul,div_le_iff₀ (by positivity),mul_comm]
    exact h₁
  · filter_upwards [upper] with n hn
    exact Real.rpow_le_rpow (by positivity) hn (by positivity)

#print axioms recover
#print axioms many
#print axioms fifth_bound
#print axioms lower
#print axioms transfer
#print axioms constant_transfer
#print axioms polynomial_lower
#print axioms eventual_lower
#print axioms family_root
#print axioms root_transfer
end
end RectangleAudit.Counting

