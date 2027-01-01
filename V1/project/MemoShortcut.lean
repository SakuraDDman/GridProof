import MemoFastProof
import MemoInflate
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Label CutData Pack Transfer
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def slot (params code k : Nat) :=
  let p := params / 65536
  let q := params % 65536
  let off := (code >>> (16*(k%p))) % 65536
  (code >>> (16*p + 11*((k/p + off)%q)))%2048
def atWord (data j : Nat) := (data >>> (80*j))%1208925819614629174706176
def indexed (f : Nat → Nat) : Nat → Nat → List Nat → Bool
 | _,_,[] => true
 | i,low,w::ws =>
   decide (low ≤ price w) && (f (key w) == i) && indexed f (i+1) (price w) ws

def matchesWord (m b k : Nat) (t : State 9) (w : Nat) :=
  (key w == k) && decide (price w ≤ b) &&
    decide ((winA w:Int) ≤ creditA m t + 32768) &&
    decide ((winB w:Int) ≤ creditB m t + 32768)

theorem word_succ (data j : Nat) : atWord data (j+1) = atWord (data >>> 80) j := by
  unfold atWord
  rw [show 80*(j+1) = 80 + 80*j by omega]
  simp only [Nat.shiftRight_eq_div_pow,pow_add,Nat.div_div_eq_div_mul]

theorem listed_index {f : Nat → Nat} {i low n data m b k j : Nat} {t : State 9}
    (ord : indexed f i low (inflate n data) = true)
    (hj : j < n) (eq : f k = i+j)
    (ok : matchesWord m b k t (atWord data j) = true) :
    low ≤ b ∧ listed m b k t (inflate n data) = true := by
  induction n generalizing i low data j with
  | zero => omega
  | succ n ih =>
    simp only [inflate,indexed,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ord
    cases j with
    | zero =>
      simp only [matchesWord,atWord,Nat.mul_zero,Nat.shiftRight_zero,Bool.and_eq_true,
        beq_iff_eq] at ok
      have pa := of_decide_eq_true ok.1.1.2
      refine ⟨ord.1.1.trans pa,?_⟩
      rw [inflate,listed,if_neg (Nat.not_lt.mpr pa),if_pos ok.1.1.1]
      simp only [Bool.and_eq_true]
      exact ⟨ok.1.2,ok.2⟩
    | succ j =>
      rw [word_succ] at ok
      have r := ih (j:=j) ord.2 (by omega) (by omega) ok
      have ne : key (data%1208925819614629174706176) ≠ k := by
        intro e
        rw [← e,ord.1.2] at eq
        omega
      rw [inflate,listed,if_neg (Nat.not_lt.mpr r.1),if_neg ne]
      exact ⟨ord.1.1.trans r.1,r.2⟩

theorem mono {f g : Digits → Bool} (imp : ∀ t, f t = true → g t = true)
    {limit n spent : Nat} {r : Digits}
    (ok : Weighted.search Wide.layers limit f n r spent = true) :
    Weighted.search Wide.layers limit g n r spent = true := by
  induction n generalizing r spent with
  | zero =>
    simp only [Weighted.search] at ok ⊢
    split
    · rfl
    next h =>
      rw [if_neg h] at ok
      exact imp _ ok
  | succ n ih =>
    simp only [Weighted.search] at ok ⊢
    split
    · rfl
    next h =>
      rw [if_neg h] at ok
      apply List.all_eq_true.mpr
      intro c hc
      have v := List.all_eq_true.mp ok c hc
      split
      · rename_i u
        rw [if_pos u] at v
        exact ih v
      rfl

def fastSafe (p code m k lim a d n packed : Nat) :=
  let s := recover k
  let f := slot p code
  (tag s == k) && decide ((a:Int) ≤ feeA m s + 32768) &&
    decide ((d:Int) ≤ feeB m s + 32768) && indexed f 0 0 (inflate n packed) &&
    checkExits s lim (fun u =>
      let t := unpack s u
      let j := f (tag t)
      decide (j < n) &&
        matchesWord m (compactBook t + 72*(z s t:Int) - Weighted.V s).toNat
          (tag t) t (atWord packed j))

theorem shortcut (p code : Nat) {m k lim a d n packed : Nat}
    (ok : fastSafe p code m k lim a d n packed = true) :
    safe m k lim a d (inflate n packed) = true := by
  simp only [fastSafe,Bool.and_eq_true] at ok
  simp only [safe,Bool.and_eq_true]
  refine ⟨ok.1.1,?_⟩
  unfold checkExits at *
  refine mono ?_ ok.2
  intro u h
  simp only [Bool.and_eq_true,decide_eq_true_eq] at h
  exact (listed_index ok.1.2 h.1 (Nat.zero_add _).symm h.2).2
#print axioms shortcut
end
end RectangleAudit.Double.Rapid



