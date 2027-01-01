import Backward
import Words6
import Digits6
import Reduced
namespace Grid.Encoding.W6
set_option maxRecDepth 16384
set_option maxHeartbeats 64000000

def counts (k : Nat) := (packed k >>> 9) &&& (unit * 8388607)
def dataOK (k i : Nat) : Prop :=
  let a := cert (i+1) k
  let b := cert (i+2) k
  let s := lane (src k) i
  let p := lane (dst k) i
  let c := lane (counts k) i
  let w := cost (colOf k)
  512 ≤ s ∧ s ≤ 1023 ∧ p ≤ 511 ∧ c ≤ 2097151 ∧
  (c : Int) = a.2 ∧
  (if a.2 = 0 then s = 1023 else s < 1022 ∧ (s : Int) = 512 + a.1) ∧
  (if b.2 = 0 then p = 1 ∧ b.1 = 0 else (p : Int) + (b.1 - w) = 511)
instance (k i : Nat) : Decidable (dataOK k i) := by unfold dataOK; dsimp only; infer_instance

def flags (x : Nat) := (x >>> 10) &&& unit
def hits (u k : Nat) := flags (src u + dst k) ^^^ unit
def term (u k : Nat) := counts u &&& (hits u k * 2097151)
def bound (k u : Nat) := flags (src u + dst k + unit) == unit
def total (k : Nat) (l : List Nat) := (l.map (fun u => term u k)).sum
def expected (k : Nat) := (packed k >>> 41) &&& (unit * 8388607)
def check (k : Nat) :=
  let l := backwards k
  decide (l.length ≤ 1595) && l.all (bound k) && (total k l == expected k)
def metaOK (k : Nat) := (List.range 117).all (fun i => decide (dataOK k i))
theorem ones (i : Nat) (hi : i < 117) : lane unit i = 1 := by
  have h : (List.range 117).all (fun j => decide (lane unit j = 1)) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp h i (List.mem_range.mpr hi))
end Grid.Encoding.W6
