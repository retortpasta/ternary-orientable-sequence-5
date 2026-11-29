import Std

/-! Finite certificates for ternary orientable sequences of order five.
    All five-letter words have fixed width and are encoded in base three. -/

namespace Orientable

set_option maxRecDepth 32768
set_option maxHeartbeats 0

/-- Digits in circular order starting at position zero. -/
def witness : Array Nat := #[
  0, 0, 0, 0, 1, 2, 2, 2, 2, 0, 1, 2, 2, 1, 2, 0,
  1, 1, 1, 2, 0, 1, 0, 1, 2, 2, 0, 1, 1, 0, 0, 1,
  2, 1, 1, 0, 2, 0, 2, 2, 1, 1, 1, 1, 0, 1, 2, 0,
  0, 1, 1, 2, 2, 2, 0, 0, 1, 0, 2, 2, 0, 2, 1, 0,
  2, 0, 0, 2, 1, 2, 1, 0, 2, 1, 0, 0, 2, 0, 2, 1,
  1, 2, 1, 2, 2, 0, 0, 0, 1, 0, 1, 1, 2]

-- Keep the proof's numerals synchronized with the public certificate.
#guard (String.ofList (witness.toList.map (fun x => Char.ofNat (48 + x))) ++ "\n") ==
  (include_str "../witness.txt")

def window (digits : Array Nat) (start : Nat) (forward : Bool) : Nat :=
  (List.range 5).foldl (fun code k =>
    let n := digits.size
    let position := if forward then (start + k) % n else (start + n - k % n) % n
    3 * code + digits[position]!) 0

def readings (digits : Array Nat) : List Nat :=
  (List.range digits.size).flatMap (fun i => [window digits i true, window digits i false])

theorem witness_size : witness.size = 93 := by decide
theorem witness_ternary : witness.toList.all (fun d => d < 3) = true := by decide
theorem witness_readings_count : (readings witness).length = 186 := by decide
theorem witness_readings_distinct : (readings witness).Nodup := by decide

/-- Reverse exactly n ternary digits, keeping leading zeroes significant. -/
def reverseCode : Nat → Nat → Nat
  | 0, _ => 0
  | n + 1, w => (w % 3) * 3^n + reverseCode n (w / 3)

def rep (w : Nat) : Nat := min w (reverseCode 5 w)

def eligible : List Nat := (List.range 243).filter (fun w => w < reverseCode 5 w)

theorem eligible_count : eligible.length = 108 := by decide

def four (a b c d : Nat) : Nat := 27*a + 9*b + 3*c + d

def differentPairs (f : Nat → Nat → Nat) : List Nat :=
  (List.range 3).flatMap (fun a =>
    ((List.range 3).filter (fun b => a != b)).map (f a))

def balancePrefixes : List Nat :=
  differentPairs (fun a b => four a a a b) ++ [four 0 1 0 2, four 1 2 1 0, four 2 0 2 1]

def parityPrefixes : List Nat := differentPairs (fun a b => four a b b a)

def block (u : Nat) : List Nat := (List.range 3).map (fun x => rep (3*u + x))

def reserved : List Nat := (balancePrefixes ++ parityPrefixes).flatMap block

theorem prefix_counts : balancePrefixes.length = 9 ∧ parityPrefixes.length = 6 := by decide

theorem incoming_cap :
    balancePrefixes.all (fun u => ((List.range 3).filter (fun x =>
      let w := 81*x + u
      w != reverseCode 5 w)).length == 2) = true := by decide

theorem parity_prefixes_palindromic :
    parityPrefixes.all (fun u => u == reverseCode 4 u) = true := by decide

theorem reserved_count : reserved.length = 45 := by decide
theorem reserved_distinct : reserved.Nodup := by decide
theorem reserved_eligible : reserved.all (fun k => eligible.contains k) = true := by decide

private theorem sum_le_twice_length (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 2) :
    xs.sum ≤ 2 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 2 := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 2 := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

/-- Arithmetic conclusion once an actual cycle is partitioned into the 15
    reserved blocks (at most two used in each) and the 63 other classes.
    The balance and parity arguments linking cycles to these caps are in PROOF.md. -/
theorem upper_of_block_caps (blocks : List Nat) (outside period : Nat)
    (count : blocks.length = 15) (caps : ∀ x ∈ blocks, x ≤ 2)
    (outsideCap : outside ≤ 108 - 45) (partition : period = outside + blocks.sum) :
    period ≤ 93 := by
  have h := sum_le_twice_length blocks caps
  omega

end Orientable
