import SmallPool
import Counting
namespace RectangleAudit.Small
open Filter Topology StripGeneral.Rectangle Entropy
noncomputable section
variable {m n : Nat}

theorem startWalk (xs : Word m) (e : LegalFrom (blank m) xs) : Walk (source m) xs := by
  cases xs with
  | nil => exact ⟨fun _ => Nat.zero_le _,rfl⟩
  | cons b bs =>
    rw [Walk]
    exact ⟨⟨fun _ => Nat.zero_le _,rfl⟩,(walk_iff bs _ _).mpr e⟩

def allowance (j : Nat) := 6162 + 640*j

theorem allCovered {P : Price m} {D : Graph m} (L : Linked P D)
    (hm : m=11 ∨ m=12) (hn : 33 ≤ n) (j : Nat)
    (x : Board m n) (hx : Legal x) (hw : wt x = G m n + j) :
    List.ofFn x ∈ pool D n (allowance j) 0 := by
  have u := board_upper m n hm hn
  have e := startWalk _ hx
  have b := loss_bound P _ _ e
  have f := P.floor (source m)
  have z : token P D (source m) 0 ≤ 2 := by unfold token; split_ifs <;> omega
  have q : total (List.ofFn x) ≤ 20 + 5*(j:Int) := by
    rw [total_eq,List.length_ofFn]
    unfold wt at hw
    unfold smallTarget at u
    rcases hm with rfl|rfl <;> omega
  have a := covered L _ _ e (allowance j) 0 (by unfold allowance; omega)
  rwa [List.length_ofFn] at a

theorem board_bound {P : Price m} {D : Graph m} (L : Linked P D) (h : D.weights)
    {a : Nat} (ha : tax D ≤ fee a) (hm : m=11 ∨ m=12) (hn : 33 ≤ n) (j : Nat) :
    (A m j n:ℝ) ≤ D.mass 0 * ways a n (allowance j) := by
  classical
  apply le_trans _ (pool_bound h ha _ _ _)
  let F := (feasible m n).filter (fun x => wt x = G m n + j)
  have sub : F.image List.ofFn ⊆ (pool D n (allowance j) 0).toFinset := by
    intro w hw
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨p,q⟩ := Finset.mem_filter.mp hx
    exact List.mem_toFinset.mpr (allCovered L hm hn j x (Finset.mem_filter.mp p).2 q)
  have z := (Finset.card_le_card sub).trans (List.toFinset_card_le _)
  rw [Finset.card_image_of_injective _ List.ofFn_injective] at z
  exact_mod_cast z

theorem polynomial {P : Price m} {D : Graph m} (L : Linked P D) (h : D.weights)
    (hm : m=11 ∨ m=12) (j : Nat) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : Nat in atTop,
      (A m j n:ℝ) ≤ C*(n:ℝ)^(allowance j)*Growth.rho^n := by
  obtain ⟨a,ha⟩ := enough D
  have t : 0 < D.mass 0 := zero_lt_one.trans_le (Graph.unit h 0)
  have p := price_nn a
  have q := rho_pos
  refine ⟨D.mass 0*(1+price a)^allowance j,by positivity,?_⟩
  filter_upwards [eventually_ge_atTop 33] with n hn
  apply (board_bound L h ha hm hn j).trans
  have b : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have e : 1+(n:ℝ)*price a ≤ (1+price a)*n := by linarith
  unfold ways
  calc
    _ ≤ D.mass 0 * (((1+price a)*n)^allowance j * Growth.rho^n) := by gcongr
    _ = _ := by rw [mul_pow]; ring

theorem root {P : Price m} {D : Graph m} (L : Linked P D) (h : D.weights)
    (hm : m=11 ∨ m=12) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨C,u,v⟩ := polynomial L h hm 0
  obtain ⟨B,a,b⟩ := polynomial L h hm j
  have p := rho_pos
  apply Counting.root_transfer (by omega) j _ a _ b
  apply root_of_bounds m 0 (by positivity : 0 < 1/(72*Growth.rho^33)) u (allowance 0)
  filter_upwards [v,eventually_ge_atTop 4426] with n g hn
  simpa using And.intro (small_lower m n hm hn P) g
end
#print axioms root
#print axioms board_bound
end RectangleAudit.Small
