/-!
# Shared conventions for the substantive formalization (`Law.*`)

Every module under `Law/` formalizes the *content* of a legal rule (rates, formulas, deadlines,
conditions) taken verbatim from the DRE consolidated text in `data/dre.sqlite3`, and proves
properties of that rule that are not visible by reading it: consistency of tables, monotonicity,
continuity, cliffs, interactions between articles, and which readings of ambiguous text are coherent.

Units (exact integer arithmetic, so `omega` / `decide` are complete for the linear facts we need):
* money: integer **cents** (`Cents := Int`); 8 342 € = `834200`.
* rates: integer **milli-percent** (`Rate := Int`, 1 % = 1000), so the CIRS column-B rate 13,212 % is
  `13212`, 12,20 % is `12200`, 7,5 % is `7500`.
* `Cents × Rate` is therefore money in units of 10⁻⁵ cent; divide by `100000` only when the statute
  itself rounds (it almost never says how, so we keep exact values and say so).

Provenance: each definition carries a `@[source]`-style docstring line
`Source: <act key> [ctx] art. N n.º k (vigor YYYY-MM-DD)` matching the `acts.key`, `frags.ctx`,
`frags.label`, `frags.vigor` of the DB row it was transcribed from.
-/

namespace Law

abbrev Cents := Int
abbrev Rate := Int

/-- `r` milli-percent of `x` cents, exact, in units of 10⁻⁵ cent. -/
def scaled (x : Cents) (r : Rate) : Int := x * r

/-- A calendar date. Order is lexicographic. -/
structure Date where
  y : Nat
  m : Nat
  d : Nat
  deriving DecidableEq, Repr, Inhabited

namespace Date

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def daysInMonth (y m : Nat) : Nat :=
  match m with
  | 2 => if isLeap y then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

def valid (t : Date) : Bool := 1 ≤ t.m && t.m ≤ 12 && 1 ≤ t.d && t.d ≤ daysInMonth t.y t.m

/-- Sortable key: `y*10000 + m*100 + d`. -/
def key (t : Date) : Nat := t.y * 10000 + t.m * 100 + t.d

instance : LE Date := ⟨fun a b => a.key ≤ b.key⟩
instance : LT Date := ⟨fun a b => a.key < b.key⟩
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.key ≤ b.key))
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.key < b.key))

/-- Days since 0000-03-01 (proleptic Gregorian), for day arithmetic. -/
def toDays (t : Date) : Nat :=
  let y := if t.m ≤ 2 then t.y - 1 else t.y
  let m := if t.m ≤ 2 then t.m + 9 else t.m - 3
  365 * y + y / 4 - y / 100 + y / 400 + (153 * m + 2) / 5 + (t.d - 1)

/-- Inverse of `toDays` (Hinnant's civil_from_days, restricted to ℕ). -/
def ofDays (n : Nat) : Date :=
  let era := n / 146097
  let doe := n - era * 146097
  let yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp := (5 * doy + 2) / 153
  let d := doy - (153 * mp + 2) / 5 + 1
  let m := if mp < 10 then mp + 3 else mp - 9
  let y := yoe + era * 400 + (if m ≤ 2 then 1 else 0)
  ⟨y, m, d⟩

def addDays (t : Date) (k : Nat) : Date := ofDays (t.toDays + k)

/-- Day of week, 0 = Monday … 6 = Sunday. -/
def weekday (t : Date) : Nat := (t.toDays + 2) % 7

end Date

/-- The DRE snapshot date of `data/dre.sqlite3`. -/
def snapshot : Date := ⟨2026, 12, 9⟩

example : Date.ofDays (Date.toDays ⟨2024, 2, 29⟩) = ⟨2024, 2, 29⟩ := by decide
example : (Date.addDays ⟨2026, 12, 9⟩ 23) = ⟨2027, 1, 1⟩ := by decide
example : Date.weekday ⟨2026, 12, 9⟩ = 2 := by decide  -- a Wednesday

end Law
