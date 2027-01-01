import PairToll
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Pack Transfer
noncomputable section
def unpack (s : State 9) (d : Digits) :=
  appendCol s (fun i => ⟨cell (d i)%3,Nat.mod_lt _ (by decide)⟩)
theorem unpack_adj {s t : State 9} (h : adjacent s t) : unpack s (enc t) = t := by
  refine Eq.trans ?_ h.2.symm
  apply congrArg (appendCol s)
  funext i
  apply Fin.ext
  simp [cell_enc,value,Nat.mod_eq_of_lt (t.last i).isLt]

def shortFare (m : Nat) (p : Duo) :=
  300*(5*((List.range m).map (readPair m p)).sum-2*(m:Int)-2)
theorem shortFare_eq (m : Nat) (p : Duo) : shortFare m p = fare m p := by
  simp [shortFare,fare,← List.sum_toFinset _ List.nodup_range]
  congr 1
  ext i
  simp

def testHop (m : Nat) (dst : Duo → Int) (p : Duo) (v : Int) (left : State 9) (b : Digits) :=
  let q := (left,unpack p.2 b)
  if joins m p q then decide (dst q ≤ v + (shortFare m p - compact m p + compact m q))
  else true

def tryLeft (m : Nat) (dst : Duo → Int) (p : Duo) (v L : Int) (a : Digits) :=
  let s := unpack p.1 a
  let rem := L-v-toll p.1 s
  if rem<0 then true else checkExits p.2 rem.toNat (testHop m dst p v s)

def scanHop (m : Nat) (dst : Duo → Int) (p : Duo) (v L : Int) :=
  checkExits p.1 (L-v).toNat (tryLeft m dst p v L)

theorem scanHop_sound {m : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) {p q : Duo}
    (hp : matched m p) (h : hop m p q) {dst : Duo → Int} {v L : Int}
    (bd : dst q ≤ L+1) (pass : scanHop m dst p v L = true) :
    dst q ≤ v + delta m p q := by
  by_cases expensive : L < v + delta m p q
  · omega
  have a := delta_toll lo hi hp h
  have u := toll_nn h.2.1
  have w := toll_nn h.2.2.1
  unfold scanHop at pass
  have l := exit_found h.2.1 pass (by omega)
  simp only [tryLeft,unpack_adj h.2.1,if_neg (by omega : ¬ L-v-toll p.1 q.1<0)] at l
  have e := exit_found h.2.2.1 l (by omega)
  have j : joins m p q = true := by
    simp only [joins,aligned,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
    exact ⟨⟨fun i _ => hp i,fun i _ => h.1 i⟩,h.2.2.2⟩
  simpa only [testHop,unpack_adj h.2.2.1,Prod.mk.eta,j,if_true,decide_eq_true_eq,shortFare_eq,
    compact_eq,delta] using e
#print axioms scanHop_sound
end
end RectangleAudit.Double

