import ThirteenTable
import SharedStart
namespace RectangleAudit.Thirteen
open Finset StripGeneral.Rectangle Band Pack Transfer
open Double (Duo matched hop fare readPair alignedCol topCol joins joins_ok
  opposite barrier rounded origin from_origin Catalog seedState accepts Known
  profile same_profile groupBase keyOf recoverPair key_injective atPrice tag_bound
  interval_ok unpack unpack_adj shortFare shortFare_eq beginPair nextPhase)
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 30000
def compactBook (s : State 9) :=
  Weighted13.V s + (1500*(s.last 0).val+1500*(s.last 1).val+1500*(s.last 2).val+
  1481*(s.last 3).val+1393*(s.last 4).val+1181*(s.last 5).val+750*(s.last 6).val+
  319*(s.last 7).val+107*(s.last 8).val-(4200:Int))
theorem book_agrees (s : State 9) : compactBook s = book s := by
  simp [compactBook,book,Weighted13.D,Fin.sum_univ_succ,Band13.w]
  ring
def compact (_m : Nat) (p : Duo) := compactBook p.1 + compactBook p.2
theorem compact_eq (m : Nat) (p : Duo) : compact m p = balance m p := by simp [compact,balance,book_agrees]
abbrev EndPrices := Nat → Duo → Int
def joinCheck (m : Nat) (F : EndPrices) (p q : Duo) :=
  if joins m p q then
    let t := opposite p q
    (List.range 5).all fun a => (List.range 5).all fun b =>
      decide (barrier m ((a+b)%5) < rounded m a (F a q - compact m q) +
        rounded m b (F b t - compact m t))
  else true
def rowCheck (m : Nat) (F : EndPrices) (e : Duo) :=
  CutData.selected.all fun f => joinCheck m F (e.1,f.1) (e.2,f.2)
def allJoins (m : Nat) (F : EndPrices) := CutData.selected.all (rowCheck m F)
theorem finish_ok {m : Nat} {F : EndPrices} (P : PrefixTable m)
    (e : ∀ i p, i<5 → F i p = P.lookup (30+i) p) (pass : allJoins m F = true) :
    Finish P := by
  intro p q h a b ha hb
  have j := List.all_eq_true.mp (List.all_eq_true.mp pass _ h.1.1) _ h.1.2
  change joinCheck m F p q = true at j
  rw [joinCheck,if_pos (joins_ok h)] at j
  have u := List.all_eq_true.mp (List.all_eq_true.mp j a (List.mem_range.mpr ha)) b (List.mem_range.mpr hb)
  simpa only [decide_eq_true_eq,compact_eq,e a _ ha,e b _ hb,priceAt,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] using u
def toll (s t : State 9) := book t + 19*(z s t:Int) - Weighted13.V s
theorem toll_nn {s t : State 9} (h : adjacent s t) : 0 ≤ toll s t := by
  have a := Weighted13.step _ _ h
  unfold Stationary.fine at a
  unfold toll book
  split at a <;> omega

def checkExits (s : State 9) (budget : Nat) (ok : Digits → Bool) :=
  Weighted13.search Band13.layers (Band13.val (Band13.layers 9) (enc s)+4200+budget) ok 9 (enc s) 0

theorem exit_found {s t : State 9} {budget : Nat} {ok : Digits → Bool}
    (h : adjacent s t) (pass : checkExits s budget ok = true)
    (cheap : toll s t ≤ (budget:Int)) : ok (enc t) = true := by
  have e := Weighted13.rest_all s t
  unfold toll book Weighted13.V at cheap
  apply Weighted13.sound Band13.certified h (by decide : 9≤9) 0
    (limit:=Band13.val (Band13.layers 9) (enc s)+4200+budget)
  · rw [Nat.sub_self,at_zero]
    exact pass
  omega

variable {m : Nat} {p q : Duo}
theorem bottomCol (lo : 13 ≤ m) (hp : matched m p) :
    alignedCol p.2 (fun i => readPair m p (m-1-i)) := by
  intro i hi
  have eq : m-1-(m-1-i)=i := by omega
  dsimp only [readPair]
  split
  next h =>
    have a := hp ⟨m-1-i,h⟩ (by simp; omega)
    change (p.1.last ⟨m-1-i,h⟩).val = value p.2.last (m-1-(m-1-i)) at a
    rw [eq] at a
    simp only [value,dif_pos h] at *
    exact_mod_cast a
  rw [eq]

theorem cost_col {s : State 9} {f : Nat → Int} (h : alignedCol s f) :
    cost f = Weighted13.D s + 19*f 9 := by
  have u (i : Fin 9) : f i.val = (s.last i).val := by rw [h i i.isLt]; simp [value]
  unfold Weighted13.D
  simp_rw [← u]
  simp [cost,Fin.sum_univ_succ,Pack.Band13.w]
  ring

theorem delta_toll (lo : 13 ≤ m) (hi : m ≤ 13) (hp : matched m p) (h : hop m p q) :
    toll p.1 q.1 + toll p.2 q.2 ≤ delta m p q := by
  have a : cost (readPair m p) + cost (fun i => readPair m p (m-1-i)) = fare m p := by
    obtain rfl : m=13 := by omega
    exact exact_cost _
  rw [cost_col (topCol m p),cost_col (bottomCol lo hp)] at a
  have x : (z p.1 q.1 : Int) ≤ readPair m p 9 := by
    simpa [readPair,show m-1-9=m-10 by omega] using Int.ofNat_le.mpr h.2.2.2.1
  have y : (z p.2 q.2 : Int) ≤ readPair m p (m-1-9) := by
    rw [show m-1-9=m-10 by omega,topCol m p _ (by omega)]
    exact Int.ofNat_le.mpr h.2.2.2.2
  unfold delta balance toll book
  omega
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

theorem scanHop_sound {m : Nat} (lo : 13 ≤ m) (hi : m ≤ 13) {p q : Duo}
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
    simp only [joins,Double.aligned,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
    exact ⟨⟨fun i _ => hp i,fun i _ => h.1 i⟩,h.2.2.2⟩
  simpa only [testHop,unpack_adj h.2.2.1,Prod.mk.eta,j,if_true,decide_eq_true_eq,shortFare_eq,
    compact_eq,delta] using e
def checkNode (m L : Nat) (dst : Catalog) (k v : Nat) :=
  let p := recoverPair k
  decide (v ≤ L) && (keyOf p == k) && Double.aligned m p && scanHop m (atPrice L dst) p v L
def passLayer (m L : Nat) (src dst : Catalog) := src.check (checkNode m L dst)

theorem passBound {m L : Nat} {src dst : Catalog} (h : passLayer m L src dst = true)
    (p : Duo) : atPrice L src p ≤ (L:Int)+1 := by
  unfold atPrice
  cases e : src.lookup (keyOf p) with
  | none => simp
  | some v =>
    have a := Double.Catalog.check_get h e
    simp only [checkNode,Bool.and_eq_true,decide_eq_true_eq] at a
    simp only [Option.getD_some]
    omega

theorem passCover {m L : Nat} {src dst : Catalog} (lo : 13 ≤ m) (hi : m ≤ 13)
    (h : passLayer m L src dst = true) {p q : Duo} (b : atPrice L dst q ≤ (L:Int)+1)
    (u : atPrice L src p ≤ L) (step : hop m p q) :
    atPrice L dst q ≤ atPrice L src p + delta m p q := by
  unfold atPrice at u ⊢
  cases e : src.lookup (keyOf p) with
  | none => simp [e] at u
  | some v =>
    have a := Double.Catalog.check_get h e
    simp only [checkNode,Bool.and_eq_true,beq_iff_eq] at a
    rw [key_injective a.1.1.2] at a
    have ok := a.1.2
    simp only [Double.aligned,List.all_eq_true,decide_eq_true_eq] at ok
    exact scanHop_sound lo hi (fun i => ok i (by simp)) step b a.2
theorem origin_price : 8542 ≤ Band13.val (Band13.layers 0) (enc origin) := by decide +kernel
theorem initial_book {s : State 9} (h : initial s) : 4342 ≤ book s := by
  have e := Weighted13.suffix Band13.certified (from_origin h) (by decide : 9 ≤ 9)
  rw [Nat.sub_self,at_zero] at e
  have p := origin_price
  have u := Weighted13.rest_all origin s
  rw [show z origin s = 0 by simp [z,origin]] at u
  unfold book Weighted13.V
  omega
def checkStarts (d : Catalog) (c : Nat) :=
  Weighted13.search Band13.layers (c+4200) (accepts d) 9 (enc origin) 0

theorem start_found {d : Catalog} {c : Nat} (pass : checkStarts d c = true)
    {s : State 9} (h : initial s) (u : book s ≤ (c:Int)) :
    ∃ w, d.lookup (CutData.tag s) = some w ∧ seedState w = s := by
  have e := Weighted13.rest_all origin s
  rw [show z origin s = 0 by simp [z,origin]] at e
  unfold book Weighted13.V at u
  have a := Weighted13.sound Band13.certified (from_origin h) (by decide : 9≤9) 0
    (by rw [Nat.sub_self,at_zero]; exact pass :
      Weighted13.search Band13.layers (c+4200) (accepts d) 9 (mixed origin s (9-9)) 0 = true)
    (by omega)
  simp only [accepts,tagOf_enc] at a
  split at a
  · exact Bool.noConfusion a
  next w hw =>
    exact ⟨w,hw,Label.tag_unique (beq_iff_eq.mp a)⟩
def bucketKey (m : Nat) (s : State 9) :=
  groupBase m true s + (compactBook s).toNat * 400000000 + CutData.tag s
def stored (m : Nat) (d : Catalog) (s : State 9) :=
  match d.lookup (bucketKey m s) with
  | some w => CutData.tag (seedState w) == CutData.tag s
  | none => false

def startRow (m L : Nat) (d F : Catalog) (s : State 9) :=
  let l := groupBase m false s
  let rem := (L:Int) - compactBook s
  if rem<4342 then true else
    d.interval l (l+rem.toNat*400000000+399999999) (fun w =>
      let p := (s,seedState w)
      decide (atPrice L F p ≤ compact m p))
theorem row_sound {m L : Nat} {d F : Catalog} {p : Duo} (h : beginPair m p)
    (cheap : balance m p ≤ (L:Int)) (saved : stored m d p.2 = true)
    (pass : startRow m L d F p.1 = true) : atPrice L F p ≤ balance m p := by
  have a := initial_book h.2.2
  have b : book p.1 + book p.2 ≤ balance m p := le_rfl
  have c := tag_bound p.2
  have eq : groupBase m true p.2 = groupBase m false p.1 := by
    unfold groupBase
    rw [same_profile h.1]
  simp only [startRow,book_agrees,if_neg (by omega : ¬(L:Int)-book p.1<4342)] at pass
  unfold stored at saved
  split at saved
  next w e =>
    have t := interval_ok (k:=bucketKey m p.2)
      (by unfold bucketKey; rw [eq]; omega)
      (by unfold bucketKey; rw [eq,book_agrees]; omega) pass e
    have r := Label.tag_unique (beq_iff_eq.mp saved)
    simpa only [r,Prod.mk.eta,decide_eq_true_eq,compact_eq] using t
  exact Bool.noConfusion saved

#print axioms passCover
#print axioms initial_book
#print axioms finish_ok
#print axioms row_sound
end
end RectangleAudit.Thirteen

