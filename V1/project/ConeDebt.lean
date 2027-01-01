import ConeWindow
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Pruning Pruning.ReplayStep
noncomputable section
def Pays (s : Nat → Word) (p : Nat → Int) (k : Nat) :=
  ∃ d a e, Center d a (s k) (s (k+1)) e ∧ p k + 17*(e:Int) ≤ p (k+1)

theorem conflict_cost (s : Nat → Word) (p : Nat → Int) (k n : Nat)
    (steps : ∀ i, k ≤ i → i < k+n → Pays s p i)
    (w : Word) (sub : w <:+: s k) (bad : blocked n w = true) :
    p k + 17 ≤ p (k+n) := by
  induction n generalizing k w with
  | zero => contradiction
  | succ n ih =>
    obtain ⟨d,a,e,z,fee⟩ := steps k le_rfl (by omega)
    by_cases h : e = 0
    · obtain ⟨b,t⟩ := slide_window w z h sub
      simp only [blocked,b,Bool.false_or] at bad
      have r := ih (k+1) (fun i l u => steps i (by omega) (by omega)) _ t bad
      rw [show k+1+n=k+(n+1) by omega] at r
      omega
    · have mono : ∀ j, k+1 ≤ j → j ≤ k+(n+1) → p (k+1) ≤ p j := by
        intro j l
        induction j,l using Nat.le_induction with
        | base => intro; exact le_rfl
        | succ j l ih =>
          intro u
          obtain ⟨_,_,_,_,v⟩ := steps j (by omega) (by omega)
          have := ih (by omega)
          omega
      have := mono _ (by omega) (le_refl (k+(n+1)))
      omega

theorem paid {h w : Nat} (x : B h w) (hx : Legal x) (rev : Bool)
    (k : Nat) (hk : k+1 < w) :
    let t := track x rev Label.id (Label.adjusted Transfer.H)
    Pays (fun j => (t.key j).2.2) t.cost k := by
  let t := track x rev Label.id (Label.adjusted Transfer.H)
  let f := triple x rev k
  have hf : ok f := cross3 x hx rev k hk
  have l : pair Label.id f 1 = t.key k := mapped_key _ _ _ _ k hk 0 (by decide)
  have r : pair Label.id f 2 = t.key (k+1) := mapped_key _ _ _ _ k hk 1 (by decide)
  have hit := center_step Label.id f hf
  rw [l,r] at hit
  refine ⟨_,_,_,hit,?_⟩
  have a := (real_move Transfer.ordinary f hf false).1
  have b := (real_move Transfer.ordinary f hf true).1
  have c := center3 f hf
  have delta : charge (Label.adjusted Transfer.H) f = t.delta k := charge_eq _ _ _ _ _ hk
  change t.cost k + _ ≤ t.cost (k+1)
  rw [Physical.Track.advance t k hk,← delta,account3]
  omega
#print axioms conflict_cost
#print axioms paid
end
end RectangleAudit.Cone

