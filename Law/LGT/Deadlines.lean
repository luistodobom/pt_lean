import Law.Common

/-!
# LGT tax limitation periods: caducidade (art. 45–46) and prescrição (art. 48–49)

## 1. What is formalized (sources, all from `data/dre.sqlite3`)
* Period arithmetic of CC art. 279 b)/c) (DL 47344/1966 [anexo], vigor 1900-01-01), made applicable
  by LGT art. 57 n.º 3 (DL 398/1998 [anexo], vigor 2021-02-27): `addYears`, `addMonths` with the
  "last day of the month" rule; a rival *rollover* reading `addYearsRoll`.
* LGT 45 n.º 1, 2, 4, 7 and 48 n.º 1, 4: `diesAQuo` by `TaxKind` (periodic / one-off /
  IVA-withholding), `caducityEnd`, `prescriptionEnd` (4/3/12 and 8/15 years).
* LGT 45 n.º 6: deemed date of registered notification (`deemedNotif`), and three readings of the
  end of the caducity period it must reach (strict / CC 279 e) / CPPT art. 20 n.º 1).
* Suspension (LGT 46, 49 n.º 4–5) as an operator `extend` on a deadline; LGT 46 n.º 1 inspection
  suspension under two readings (`inspSuspR1` literal "desde o seu início", `inspSuspR2` capped).
* LGT 45 n.º 5 (criminal inquiry extension, readings R1/R2) together with LGT 49 n.º 5.
* LGT 49 n.º 1, 3 + CC 326: interruption once only (`presOnce`) vs every act (`presEach`).
* LGT 48 n.º 3: two readings of "após o 5.º ano posterior ao da liquidação".

## 2. FINDINGS
* `iva_vs_periodic_one_day`: under CC 279 b) read literally, the IVA/withholding rule ("a partir do
  início do ano civil seguinte") ends exactly one day after the periodic rule, for every year and
  every count; `iva_inclusive_eq_periodic`: only the inclusive reading makes them coincide.
* `prescription_year_gap`, `prescription_after_caducity`: without suspensions/interruptions every
  debt prescribes ≥ 3·365−3 days after the right to assess lapses; the gap is 4 years ordinarily,
  5 with evident error, and only **3** in the aggravated 12/15-year regime (45 n.º 7 / 48 n.º 4).
* `roll_one_day_late`, `evidentError_from_feb29`, `fifteen_from_feb29`: from 29 Feb, 3- and 15-year
  counts always end on 28 Feb; the rollover reading is always one day late; 4 years from
  29 Feb 2096 ends 28 Feb 2100.
* `addYears_split_le`, `addMonths_not_additive`: CC 279 c) is not additive — splitting a period
  never lengthens it and sometimes shortens it (31 Jan + 1 m + 1 m ≠ 31 Jan + 2 m, every year).
* `deemedNotif_mono`, `meets_iff`, `window_gain`: the 45 n.º 6 fiction is monotone but not
  injective (Wed/Thu/Fri → Monday); exact last registration day is E−3/E−4/E−5 for a weekday /
  Saturday / Sunday deadline; the reading of the deadline's end changes the window by exactly
  3 days, and only on weekends (CPPT 20) or Sundays (CC 279 e)).
* `inspection_cliff`: under the literal reading of 46 n.º 1 the caducity deadline is **not
  monotone** in the length of the inspection: one day past the limit loses the whole (≈6-month)
  suspension. `inspR1_le_R2`, `inspR2_mono`: the capped reading is monotone and dominates.
* `extend_mono`, `le_extend`, `extend_le`, `extend_append`: suspensions only lengthen, by at most
  their total length, and preserve order of deadlines.
* `crimCadR1_extends` + counterexample: reading R2 of 45 n.º 5 can *shorten* the period
  (incoherent with "alargado"). `inquiry_prescription_after_caducity`: with R1, the two criminal-
  inquiry rules (45 n.º 5, 49 n.º 5) never invert the order caducity < prescription.
* `later_interruption_noop`, `presOnce_year_cap` vs `presEach_unbounded`: under 49 n.º 3 later
  interruptive acts are no-ops and prescription is capped at year `end0.y + n`; without it, chains
  of interruptions push prescription arbitrarily far.
* IVA example after `presEach_unbounded`: literal CC 326 ("novo prazo a partir do acto
  interruptivo") can make an interruption *shorten* prescription when the act precedes the dies a
  quo (IVA); `presOnceMax` is the coherent repair.
* `lostByYear_imp_anniv`: of the two readings of 48 n.º 3, the calendar-year reading is uniformly
  more favourable to the AT; they differ by up to almost a year.

## 3. Left out
Public holidays (business days = Mon–Fri); 45 n.º 3 (deductions/credits); the durable effect of
interruption by citação (CC 327) and the 49 n.º 4 a)–f) catalogue beyond the generic `extend`
operator; overlapping suspensions; the 46 n.º 2–3 triggers (modelled only as `extend` intervals);
when 45 n.º 2 and n.º 7 both apply we let n.º 7 prevail (the text does not say). Day numbers are
`Date.toDays`; Date order is the lexicographic `key` of `Law.Common`.
-/

namespace Law.LGT.Deadlines
open Law Law.Date

theorem isLeap_iff (y : Nat) : isLeap y = true ↔ ((y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0) := by
  simp [isLeap]

theorem dim_bounds (y m : Nat) : 28 ≤ daysInMonth y m ∧ daysInMonth y m ≤ 31 := by
  unfold daysInMonth; split <;> (try split) <;> omega

theorem dim_same_or_feb (y y' m : Nat) : daysInMonth y m = daysInMonth y' m ∨ m = 2 := by
  unfold daysInMonth; split <;> simp_all

def addYears (t : Date) (n : Nat) : Date :=
  ⟨t.y + n, t.m, min t.d (daysInMonth (t.y + n) t.m)⟩

theorem toDays_newYear (y : Nat) : toDays ⟨y + 1, 1, 1⟩ = toDays ⟨y, 12, 31⟩ + 1 := by
  simp [toDays]

theorem toDays_hi (y m d : Nat) (h : 3 ≤ m) :
    toDays ⟨y, m, d⟩ = 365 * y + y / 4 - y / 100 + y / 400 + (153 * (m - 3) + 2) / 5 + (d - 1) := by
  simp only [toDays]; rw [if_neg (by omega), if_neg (by omega)]

theorem toDays_lo (y m d : Nat) (h : m ≤ 2) :
    toDays ⟨y, m, d⟩ = 365 * (y - 1) + (y - 1) / 4 - (y - 1) / 100 + (y - 1) / 400
      + (153 * (m + 9) + 2) / 5 + (d - 1) := by
  simp only [toDays]; rw [if_pos h, if_pos h]

theorem feb28_mar1 (y : Nat) (hy : 1 ≤ y) (h : isLeap y = false) :
    toDays ⟨y, 3, 1⟩ = toDays ⟨y, 2, 28⟩ + 1 := by
  have : ¬ (((y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0)) := by
    rw [← isLeap_iff]; simp [h]
  rw [toDays_hi _ _ _ (by omega), toDays_lo _ _ _ (by omega)]
  simp only [Nat.reduceSub, Nat.reduceMul, Nat.reduceAdd, Nat.reduceDiv]
  obtain ⟨k, rfl⟩ : ∃ k, y = k + 1 := ⟨y - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have a4 : (k + 1) / 4 = k / 4 + (if (k + 1) % 4 = 0 then 1 else 0) := by split <;> omega
  have a100 : (k + 1) / 100 = k / 100 + (if (k + 1) % 100 = 0 then 1 else 0) := by split <;> omega
  have a400 : (k + 1) / 400 = k / 400 + (if (k + 1) % 400 = 0 then 1 else 0) := by split <;> omega
  have : k / 100 ≤ k / 4 := by omega
  rw [a4, a100, a400]
  split <;> split <;> split <;> omega


/-! ### Year-length bookkeeping -/

/-- Number of leap days contributed up to year `Y` in the `toDays` formula. -/
def leapCount (Y : Nat) : Nat := Y / 4 - Y / 100 + Y / 400

theorem yearPart (Y : Nat) : 365 * Y + Y / 4 - Y / 100 + Y / 400 = 365 * Y + leapCount Y := by
  unfold leapCount; have : Y / 100 ≤ Y / 4 := by omega
  omega

theorem leapCount_succ (Y : Nat) : leapCount Y ≤ leapCount (Y + 1) ∧ leapCount (Y + 1) ≤ leapCount Y + 1 := by
  unfold leapCount
  have a4 : (Y + 1) / 4 = Y / 4 + (if (Y + 1) % 4 = 0 then 1 else 0) := by split <;> omega
  have a100 : (Y + 1) / 100 = Y / 100 + (if (Y + 1) % 100 = 0 then 1 else 0) := by split <;> omega
  have a400 : (Y + 1) / 400 = Y / 400 + (if (Y + 1) % 400 = 0 then 1 else 0) := by split <;> omega
  have : Y / 100 ≤ Y / 4 := by omega
  rw [a4, a100, a400]
  split <;> split <;> split <;> omega

theorem leapCount_mono (Y b : Nat) : leapCount Y ≤ leapCount (Y + b) ∧ leapCount (Y + b) ≤ leapCount Y + b := by
  induction b with
  | zero => simp
  | succ b ih =>
    have := leapCount_succ (Y + b)
    rw [← Nat.add_assoc]; omega


/-- `toDays` of a date, with the year part abstracted, for either half of the year. -/
theorem toDays_eq (y m d : Nat) :
    toDays ⟨y, m, d⟩ =
      (if m ≤ 2 then 365 * (y - 1) + leapCount (y - 1) + (153 * (m + 9) + 2) / 5
       else 365 * y + leapCount y + (153 * (m - 3) + 2) / 5) + (d - 1) := by
  by_cases h : m ≤ 2
  · rw [toDays_lo _ _ _ h, if_pos h, yearPart]
  · rw [toDays_hi _ _ _ (by omega), if_neg h, yearPart]

/-- **Stretching a year count by `b` years adds at least `365·b − 3` days** (the `−3` absorbs the
CC 279 c) clamp of the day-of-month). -/
theorem toDays_addYears_gap (t : Date) (a b : Nat) (hy : 1 ≤ t.y) :
    toDays (addYears t a) + 365 * b ≤ toDays (addYears t (a + b)) + 3 := by
  unfold addYears
  rw [toDays_eq, toDays_eq]
  have d1 := dim_bounds (t.y + a) t.m
  have d2 := dim_bounds (t.y + a + b) t.m
  have l1 := leapCount_mono (t.y + a - 1) b
  have l2 := leapCount_mono (t.y + a) b
  have e1 : t.y + (a + b) - 1 = t.y + a - 1 + b := by omega
  have e2 : t.y + (a + b) = t.y + a + b := by omega
  rw [e1, e2]
  split <;> omega

/-- One year (CC 279 c)) never exceeds 366 days. -/
theorem toDays_addYears_one_le (t : Date) (hy : 1 ≤ t.y) :
    toDays (addYears t 1) ≤ toDays t + 366 := by
  unfold addYears
  rw [toDays_eq, toDays_eq]
  have l1 := leapCount_mono (t.y - 1) 1
  have l2 := leapCount_mono t.y 1
  have e1 : t.y + 1 - 1 = t.y - 1 + 1 := by omega
  rw [e1]
  split <;> omega

/-! ## 2. CC art. 279 c): competing readings of "dia correspondente" -/

/-- Rival ("rollover") reading of CC 279 c), as done by naive date libraries: a day that does not
exist in the final month spills over into the next month (29 Feb + 1 year = 1 Mar). -/
def addYearsRoll (t : Date) (n : Nat) : Date :=
  if t.d ≤ daysInMonth (t.y + n) t.m then ⟨t.y + n, t.m, t.d⟩
  else ⟨t.y + n, t.m + 1, t.d - daysInMonth (t.y + n) t.m⟩

/-- Statutory reading: a year count from 29 February ending in a common year ends on 28 Feb. -/
theorem addYears_feb29 (y n : Nat) (h : isLeap (y + n) = false) :
    addYears ⟨y, 2, 29⟩ n = ⟨y + n, 2, 28⟩ := by
  simp [addYears, daysInMonth, h]

/-- **Finding (CC 279 c) vs rollover).** For every 29 February start and every year count landing
on a common year, the rollover reading ends exactly one day *later* than the statute. -/
theorem roll_one_day_late (y n : Nat) (hy : 1 ≤ y + n) (h : isLeap (y + n) = false) :
    toDays (addYearsRoll ⟨y, 2, 29⟩ n) = toDays (addYears ⟨y, 2, 29⟩ n) + 1 := by
  rw [addYears_feb29 _ _ h]
  simp only [addYearsRoll, daysInMonth, h]
  simp only [Bool.false_eq_true, ↓reduceIte, Nat.reduceLeDiff, Nat.reduceAdd, Nat.reduceSub]
  exact feb28_mar1 _ hy h

/-- A three-year count (LGT 45 n.º 2, evident error) from a 29 February **always** ends on 28 Feb:
`y` leap ⇒ `y + 3` is never leap. -/
theorem evidentError_from_feb29 (y : Nat) (h : isLeap y = true) :
    addYears ⟨y, 2, 29⟩ 3 = ⟨y + 3, 2, 28⟩ := by
  apply addYears_feb29
  rw [isLeap_iff] at h
  cases h' : isLeap (y + 3)
  · rfl
  · rw [isLeap_iff] at h'; omega

/-- Same for the 15-year prescription of LGT 48 n.º 4. -/
theorem fifteen_from_feb29 (y : Nat) (h : isLeap y = true) :
    addYears ⟨y, 2, 29⟩ 15 = ⟨y + 15, 2, 28⟩ := by
  apply addYears_feb29
  rw [isLeap_iff] at h
  cases h' : isLeap (y + 15)
  · rfl
  · rw [isLeap_iff] at h'; omega

/-- The 4-year caducity from 29 Feb usually ends on 29 Feb — but not across a non-leap century. -/
example : addYears ⟨2024, 2, 29⟩ 4 = ⟨2028, 2, 29⟩ := by decide
example : addYears ⟨2096, 2, 29⟩ 4 = ⟨2100, 2, 28⟩ := by decide

/-- **Finding (non-additivity of 279 c)).** Counting a period in two pieces never ends later than
counting it at once, for every start date — and it can end strictly earlier (below). This matters
whenever a statute composes periods, e.g. LGT 46 n.º 1 "seis meses … acrescido do período…". -/
theorem addYears_split_le (t : Date) (a b : Nat) :
    (addYears (addYears t a) b).key ≤ (addYears t (a + b)).key := by
  simp only [addYears, key, Nat.add_assoc]
  have := Nat.min_le_left t.d (daysInMonth (t.y + a) t.m)
  omega

example : addYears (addYears ⟨2024, 2, 29⟩ 1) 3 = ⟨2028, 2, 28⟩ := by decide
example : addYears ⟨2024, 2, 29⟩ 4 = ⟨2028, 2, 29⟩ := by decide

/-- Months per CC 279 c). -/
def addMonths (t : Date) (n : Nat) : Date :=
  let k := (t.m - 1) + n
  let y := t.y + k / 12
  let m := k % 12 + 1
  ⟨y, m, min t.d (daysInMonth y m)⟩

/-- **Finding.** For *every* year, one month + one month from 31 January (28/29 March) is not two
months from 31 January (31 March). -/
theorem addMonths_not_additive (y : Nat) :
    addMonths (addMonths ⟨y, 1, 31⟩ 1) 1 ≠ addMonths ⟨y, 1, 31⟩ 2 := by
  cases h : isLeap y <;> simp [addMonths, daysInMonth, h]

/-! ## 3. LGT 45 n.º 1, 2, 4, 7 and 48 n.º 1, 4: dies a quo and dies ad quem -/

/-- Tax classes distinguished by LGT 45 n.º 4 / 48 n.º 1. -/
inductive TaxKind
  | periodic          -- "impostos periódicos"
  | oneOff            -- "impostos de obrigação única"
  | ivaOrWithholding  -- IVA, or income tax withheld "a título definitivo"
  deriving DecidableEq, Repr

structure Fact where
  kind : TaxKind
  /-- date of the facto tributário (for IVA: of the exigibilidade). -/
  date : Date
  /-- facts "conexos" with LGT 45 n.º 7 a) or b) (black-listed territory / undeclared foreign account). -/
  offshore : Bool
  /-- "erro evidenciado na declaração" (45 n.º 2). -/
  evidentError : Bool
  deriving DecidableEq, Repr

/-- Source: DL 398/1998 [anexo] art. 45 n.º 4 (vigor 2015-01-01); art. 48 n.º 1 (vigor 2012-01-01):
"conta-se, nos impostos periódicos, a partir do termo do ano em que se verificou o facto tributário
e, nos impostos de obrigação única, a partir da data em que o facto tributário ocorreu, excepto no
imposto sobre o valor acrescentado e nos impostos sobre o rendimento quando a tributação seja
efectuada por retenção na fonte a título definitivo, caso em que aquele prazo se conta a partir do
início do ano civil seguinte àquele em que se verificou, respectivamente, a exigibilidade do
imposto ou o facto tributário."
The returned date is the *event* from which the period runs (excluded from the count, CC 279 b)). -/
def diesAQuo : TaxKind → Date → Date
  | .periodic, t => ⟨t.y, 12, 31⟩
  | .oneOff, t => t
  | .ivaOrWithholding, t => ⟨t.y + 1, 1, 1⟩

/-- Source: DL 398/1998 [anexo] art. 45 n.º 1 "quatro anos", n.º 2 "três anos", n.º 7 "12 anos"
(vigor 2015-01-01). Where n.º 2 and n.º 7 both apply we let n.º 7 prevail (see header). -/
def caducityYears (f : Fact) : Nat :=
  if f.offshore then 12 else if f.evidentError then 3 else 4

/-- Source: DL 398/1998 [anexo] art. 48 n.º 1 "oito anos", n.º 4 "alargado para 15 anos"
(vigor 2012-01-01). -/
def prescriptionYears (f : Fact) : Nat :=
  if f.offshore then 15 else 8

/-- Last day on which the assessment may be validly notified (LGT 45 + CC 279 c)). -/
def caducityEnd (f : Fact) : Date := addYears (diesAQuo f.kind f.date) (caducityYears f)

/-- Day on which the debt prescribes absent interruption/suspension (LGT 48 + CC 279 c)). -/
def prescriptionEnd (f : Fact) : Date := addYears (diesAQuo f.kind f.date) (prescriptionYears f)

/-- Years separating the two deadlines. -/
def gapYears (f : Fact) : Nat := if f.offshore then 3 else if f.evidentError then 5 else 4

theorem prescription_eq_caducity_plus_gap (f : Fact) :
    prescriptionYears f = caducityYears f + gapYears f := by
  unfold prescriptionYears caducityYears gapYears; split <;> (try split) <;> rfl

/-- **Finding.** For every fact (any kind, any date, any flags), the prescription deadline falls in
the calendar year exactly `gapYears f` after the caducity deadline, in the same month. Hence the
aggravated regime (45 n.º 7 + 48 n.º 4: 12/15) leaves the *smallest* collection window (3 years),
narrower than the ordinary 4/8 (4 years) and the evident-error 3/8 (5 years). -/
theorem prescription_year_gap (f : Fact) :
    (prescriptionEnd f).y = (caducityEnd f).y + gapYears f ∧
    (prescriptionEnd f).m = (caducityEnd f).m := by
  unfold prescriptionEnd caducityEnd addYears
  rw [prescription_eq_caducity_plus_gap]; simp; omega

theorem gapYears_ge (f : Fact) : 3 ≤ gapYears f := by
  unfold gapYears; split <;> (try split) <;> omega

/-- **Finding.** Without suspensions or interruptions, for every fact dated in year ≥ 1 the debt
prescribes at least `3·365 − 3` days after the right to assess lapses: the system never lets a
debt prescribe before it can have been assessed. -/
theorem prescription_after_caducity (f : Fact) (hy : 1 ≤ f.date.y) :
    toDays (caducityEnd f) + 3 * 365 ≤ toDays (prescriptionEnd f) + 3 := by
  have hg := gapYears_ge f
  have hy' : 1 ≤ (diesAQuo f.kind f.date).y := by cases f.kind <;> simp [diesAQuo] <;> omega
  have := toDays_addYears_gap (diesAQuo f.kind f.date) (caducityYears f) (gapYears f) hy'
  unfold caducityEnd prescriptionEnd
  rw [prescription_eq_caducity_plus_gap]
  omega

/-- dies a quo order for a fact on the same date: one-off ≤ periodic ≤ IVA. -/
theorem diesAQuo_order (t : Date) (hm : t.m ≤ 12) (hd : t.d ≤ 31) :
    (diesAQuo .oneOff t).key ≤ (diesAQuo .periodic t).key ∧
    (diesAQuo .periodic t).key < (diesAQuo .ivaOrWithholding t).key := by
  simp [diesAQuo, key]; omega

/-! ### IVA/withholding rule vs periodic rule: competing readings of "a partir do início do ano" -/

/-- **Finding (reading A: CC 279 b) applied literally — the 1 January event is excluded).** For
every year `y` and every count of `n` years, the IVA/withholding deadline ends exactly one day
after the deadline of a periodic tax for the same year (1 Jan `y+n+1` vs 31 Dec `y+n`). -/
theorem iva_vs_periodic_one_day (t : Date) (n : Nat) :
    toDays (addYears (diesAQuo .ivaOrWithholding t) n)
      = toDays (addYears (diesAQuo .periodic t) n) + 1 := by
  have h1 : addYears (diesAQuo .ivaOrWithholding t) n = ⟨t.y + n + 1, 1, 1⟩ := by
    simp [diesAQuo, addYears]
    constructor
    · omega
    · have := dim_bounds (t.y + 1 + n) 1; omega
  have h2 : addYears (diesAQuo .periodic t) n = ⟨t.y + n, 12, 31⟩ := by
    simp [diesAQuo, addYears, daysInMonth]
  rw [h1, h2, toDays_newYear]

/-- Reading B: "a partir do início do ano civil seguinte" makes 1 January the *first day counted*
(inclusive), so the deadline is the eve of the anniversary. -/
def endInclusiveDays (start : Date) (n : Nat) : Nat := toDays (addYears start n) - 1

/-- **Finding (reading B).** Under the inclusive reading the IVA/withholding and the periodic rules
coincide exactly (31 Dec of year `y+n`), for every year and count. Reading A gives IVA/withholding
one extra day; only reading B makes the "excepto" clause a pure clarification of what "termo do
ano" already yields — which is the coherent reading given that both rules aim at the same year-end. -/
theorem iva_inclusive_eq_periodic (t : Date) (n : Nat) :
    endInclusiveDays (diesAQuo .ivaOrWithholding t) n = toDays (addYears (diesAQuo .periodic t) n) := by
  unfold endInclusiveDays; rw [iva_vs_periodic_one_day]; rfl

example : caducityEnd ⟨.periodic, ⟨2021, 5, 10⟩, false, false⟩ = ⟨2025, 12, 31⟩ := by decide
example : caducityEnd ⟨.ivaOrWithholding, ⟨2021, 5, 10⟩, false, false⟩ = ⟨2026, 1, 1⟩ := by decide
example : prescriptionEnd ⟨.oneOff, ⟨2020, 2, 29⟩, true, false⟩ = ⟨2035, 2, 28⟩ := by decide


/-! ## 4. LGT 45 n.º 6: registered notifications, and which "termo" they must meet -/

/-- Weekday of a day number (`Date.weekday` convention: 0 = Monday … 5 = Saturday, 6 = Sunday). -/
def wd (n : Nat) : Nat := (n + 2) % 7

theorem wd_toDays (t : Date) : wd t.toDays = t.weekday := rfl

/-- Source: DL 398/1998 [anexo] art. 45 n.º 6 (vigor 2015-01-01): "as notificações sob registo
consideram-se validamente efectuadas no 3.º dia posterior ao do registo ou no 1.º dia útil seguinte
a esse, quando esse dia não seja útil."
Simplification: "dia útil" = Monday–Friday (public holidays ignored). Day numbers as in `toDays`. -/
def deemedNotif (r : Nat) : Nat :=
  if wd (r + 3) = 5 then r + 5 else if wd (r + 3) = 6 then r + 4 else r + 3

def deemedNotifDate (r : Date) : Date := ofDays (deemedNotif r.toDays)

theorem deemedNotif_business_day (r : Nat) : wd (deemedNotif r) < 5 := by
  unfold deemedNotif wd; split <;> (try split) <;> omega

theorem deemedNotif_bounds (r : Nat) : r + 3 ≤ deemedNotif r ∧ deemedNotif r ≤ r + 5 := by
  unfold deemedNotif; split <;> (try split) <;> omega

/-- **Finding.** The fiction is monotone (a later registration is never deemed notified earlier),
but not injective: registrations on Wednesday, Thursday and Friday are all deemed made on the same
Monday (below). -/
theorem deemedNotif_mono (r r' : Nat) (h : r ≤ r') : deemedNotif r ≤ deemedNotif r' := by
  unfold deemedNotif wd; (repeat' split) <;> omega

-- 2026-12-09 is a Wednesday; registrations Wed/Thu/Fri are all deemed made on Mon 2026-12-14.
example : deemedNotifDate ⟨2026, 12, 9⟩ = ⟨2026, 12, 14⟩ := by decide
example : deemedNotifDate ⟨2026, 12, 10⟩ = ⟨2026, 12, 14⟩ := by decide
example : deemedNotifDate ⟨2026, 12, 11⟩ = ⟨2026, 12, 14⟩ := by decide

/-- Latest registration day that is still deemed notified on or before day `E`. -/
def lastRegistration (E : Nat) : Nat :=
  if wd E = 5 then E - 4 else if wd E = 6 then E - 5 else E - 3

/-- **Galois connection (finding).** For every deadline `E` (≥ 5) and registration day `r`, the
registered notification meets the deadline iff the letter is registered no later than
`lastRegistration E`: 3 days before a weekday deadline, 4 before a Saturday, 5 before a Sunday. -/
theorem meets_iff (E r : Nat) (hE : 5 ≤ E) : deemedNotif r ≤ E ↔ r ≤ lastRegistration E := by
  unfold deemedNotif lastRegistration wd
  (repeat' split) <;> omega

/-- Competing readings of the *end* of the caducity period that the notification must reach.
* `strict`: caducity is a substantive period, no transfer (CC 328 — caducity is not suspended or
  interrupted save where the law says so; CC 279 e) is only a rule "em caso de dúvida").
* `cc279e`: Source: DL 47344/1966 [anexo] art. 279 e) (vigor 1900-01-01) via LGT 57 n.º 3: "O prazo
  que termine em domingo ou dia feriado transfere-se para o primeiro dia útil" — Sunday only.
* `cppt20`: Source: DL 433/1999 [anexo] art. 20 n.º 1 (vigor 2021-02-27): "transferindo-se o seu
  termo, quando os prazos terminarem em dia em que os serviços … estiverem encerrados, para o
  primeiro dia útil seguinte" — Saturday and Sunday (services closed). -/
inductive EndReading | strict | cc279e | cppt20
  deriving DecidableEq, Repr

def shiftEnd : EndReading → Nat → Nat
  | .strict, E => E
  | .cc279e, E => if wd E = 6 then E + 1 else E
  | .cppt20, E => if wd E = 5 then E + 2 else if wd E = 6 then E + 1 else E

/-- **Finding.** The reading matters by up to three days of registration window, and only for
weekend deadlines: under `cppt20` the AT gains exactly 3 extra days whenever the caducity deadline
falls on a weekend; under `cc279e` exactly 3 when it falls on a Sunday and none on a Saturday. -/
theorem window_gain (E : Nat) (hE : 5 ≤ E) :
    lastRegistration (shiftEnd .cppt20 E) =
      lastRegistration E + (if wd E = 5 ∨ wd E = 6 then 3 else 0) ∧
    lastRegistration (shiftEnd .cc279e E) =
      lastRegistration E + (if wd E = 6 then 3 else 0) := by
  simp only [shiftEnd, lastRegistration, wd]
  constructor <;> (repeat' split) <;> omega

/-! ## 5. Suspension (LGT 46, 49 n.º 4–5) as an operator on the deadline -/

/-- A suspension: `(start, length)` in days. Applied in chronological order; a suspension that
starts after the (running) deadline has already expired has no effect. -/
def extend : Nat → List (Nat × Nat) → Nat
  | e, [] => e
  | e, (s, l) :: rest => extend (if s ≤ e then e + l else e) rest

def totalLen : List (Nat × Nat) → Nat
  | [] => 0
  | (_, l) :: rest => l + totalLen rest

theorem le_extend (e : Nat) (L : List (Nat × Nat)) : e ≤ extend e L := by
  induction L generalizing e with
  | nil => exact Nat.le_refl _
  | cons p rest ih =>
    obtain ⟨s, l⟩ := p
    simp only [extend]; split <;> (have := ih (e + l); have := ih e; omega)

/-- A suspension can at most add its own length. -/
theorem extend_le (e : Nat) (L : List (Nat × Nat)) : extend e L ≤ e + totalLen L := by
  induction L generalizing e with
  | nil => simp [extend, totalLen]
  | cons p rest ih =>
    obtain ⟨s, l⟩ := p
    simp only [extend, totalLen]; split <;> (have := ih (e + l); have := ih e; omega)

/-- Monotone: a later unsuspended deadline stays later after any suspensions. -/
theorem extend_mono (e e' : Nat) (L : List (Nat × Nat)) (h : e ≤ e') : extend e L ≤ extend e' L := by
  induction L generalizing e e' with
  | nil => exact h
  | cons p rest ih =>
    obtain ⟨s, l⟩ := p
    simp only [extend]
    split <;> split <;> apply ih <;> omega

/-- Further suspensions never shorten the deadline. -/
theorem extend_append (e : Nat) (L M : List (Nat × Nat)) : extend e L ≤ extend e (L ++ M) := by
  induction L generalizing e with
  | nil => exact le_extend e M
  | cons p rest ih => obtain ⟨s, l⟩ := p; exact ih _

/-! ### LGT 46 n.º 1: the inspection suspension and its cliff -/

/-- Source: DL 398/1998 [anexo] art. 46 n.º 1 (vigor 2017-01-01): "O prazo de caducidade
suspende-se com a notificação … da ordem de serviço … no início da ação de inspeção externa,
cessando, no entanto, esse efeito, contando-se o prazo desde o seu início, caso a duração da
inspeção externa tenha ultrapassado o prazo de seis meses após a notificação, acrescido do período
em que esteja suspenso o prazo para a conclusão do procedimento de inspeção."
Reading R1 (literal, "contando-se o prazo desde o seu início"): overrunning the limit voids the
whole suspension. `n` = notification day, `c` = conclusion day, `lim` = `n` + 6 months + suspended
inspection time. -/
def inspSuspR1 (n c lim : Nat) : Nat := if c ≤ lim then c - n else 0

/-- Reading R2: the suspension merely stops at the limit (capped at six months + extra). -/
def inspSuspR2 (n c lim : Nat) : Nat := min c lim - n

/-- The 6-month limit itself, computed with CC 279 c). -/
def inspLimit (notif : Date) (extraDays : Nat) : Nat := toDays (addMonths notif 6) + extraDays

/-- **Finding (cliff under R1).** For every caducity deadline `e` and inspection notified on day
`n ≤ e` with limit `lim > n`: an inspection that ends *on* the limit day buys `lim − n` days, one
that ends a day later buys nothing. The caducity deadline is therefore **not monotone** in the
inspection's length — prolonging the inspection by one day shortens the AT's assessment window by
about six months. -/
theorem inspection_cliff (e n lim : Nat) (hn : n ≤ e) (hl : n < lim) :
    extend e [(n, inspSuspR1 n lim lim)] = e + (lim - n) ∧
    extend e [(n, inspSuspR1 n (lim + 1) lim)] = e ∧ e < e + (lim - n) := by
  simp [extend, inspSuspR1, hn]; omega

/-- R2 is monotone in the conclusion date and dominates R1 everywhere; R1 and R2 agree on every
inspection that respects the limit. -/
theorem inspR2_mono (n c c' lim : Nat) (h : c ≤ c') : inspSuspR2 n c lim ≤ inspSuspR2 n c' lim := by
  unfold inspSuspR2; omega

theorem inspR1_le_R2 (n c lim : Nat) : inspSuspR1 n c lim ≤ inspSuspR2 n c lim := by
  unfold inspSuspR1 inspSuspR2; split <;> omega

theorem inspR1_eq_R2_within (n c lim : Nat) (h : c ≤ lim) : inspSuspR1 n c lim = inspSuspR2 n c lim := by
  unfold inspSuspR1 inspSuspR2; split <;> omega

-- An inspection notified 31 Aug 2026: six months end on 28 Feb 2027 (CC 279 c)), not 3 March.
example : addMonths ⟨2026, 8, 31⟩ 6 = ⟨2027, 2, 28⟩ := by decide


/-! ## 6. LGT 45 n.º 5 and 49 n.º 5: criminal inquiry -/

/-- Source: DL 398/1998 [anexo] art. 45 n.º 5 (vigor 2015-01-01): "o prazo a que se refere o n.º 1 é
alargado até ao arquivamento ou trânsito em julgado da sentença, acrescido de um ano."
Reading R1: the period becomes the later of its normal end and closure + 1 year. -/
def crimCadR1 (c0 closure : Date) : Nat := max (toDays c0) (toDays (addYears closure 1))

/-- Reading R2: the period simply *becomes* closure + 1 year. -/
def crimCadR2 (_c0 closure : Date) : Nat := toDays (addYears closure 1)

/-- **Finding.** R2 can end *before* the ordinary period — an inquiry archived early would shorten
the AT's window, contradicting the word "alargado"; R1 never does. -/
example : crimCadR2 ⟨2025, 12, 31⟩ ⟨2022, 3, 1⟩ < toDays ⟨2025, 12, 31⟩ := by decide

theorem crimCadR1_extends (c0 closure : Date) : toDays c0 ≤ crimCadR1 c0 closure := by
  unfold crimCadR1; omega

theorem crimCadR2_coherent_iff (c0 closure : Date) :
    toDays c0 ≤ crimCadR2 c0 closure ↔ crimCadR1 c0 closure = crimCadR2 c0 closure := by
  unfold crimCadR1 crimCadR2; omega

/-- Abstract core: an inquiry opened at day `q` (before the caducity end `c0`) and closed at `k`
extends caducity to at most `max c0 (k + 366)` (45 n.º 5, R1) and suspends prescription by `k − q`
(49 n.º 5). If prescription ends at least 366 days after caducity, it stays after it. -/
theorem inquiry_keeps_order (c0 p0 q k A : Nat) (hq : q ≤ c0) (hqk : q ≤ k) (hA : A ≤ k + 366)
    (hgap : c0 + 366 ≤ p0) : max c0 A ≤ extend p0 [(q, k - q)] := by
  simp only [extend]; split <;> omega

/-- **Finding.** For every fact (year ≥ 1) and every criminal inquiry opened before the caducity
deadline and closed on `closure`, the prescription deadline suspended under 49 n.º 5 is still no
earlier than the caducity deadline extended under 45 n.º 5 (reading R1). The two criminal-inquiry
rules, enacted separately, are mutually consistent. -/
theorem inquiry_prescription_after_caducity (f : Fact) (hy : 1 ≤ f.date.y) (q : Nat)
    (closure : Date) (hcy : 1 ≤ closure.y)
    (hq : q ≤ toDays (caducityEnd f)) (hqk : q ≤ toDays closure) :
    crimCadR1 (caducityEnd f) closure ≤ extend (toDays (prescriptionEnd f)) [(q, toDays closure - q)] := by
  have h1 := prescription_after_caducity f hy
  have h2 := toDays_addYears_one_le closure hcy
  exact inquiry_keeps_order (toDays (caducityEnd f)) (toDays (prescriptionEnd f)) q (toDays closure)
    (toDays (addYears closure 1)) hq hqk h2 (by omega)

/-! ## 7. LGT 49 n.º 1, 3: interruption happens only once -/

theorem le_def (a b : Date) : a ≤ b ↔ a.key ≤ b.key := Iff.rfl
theorem lt_def (a b : Date) : a < b ↔ a.key < b.key := Iff.rfl

/-- Earliest event (by date). -/
def firstEvent : List Date → Option Date
  | [] => none
  | t :: ts => match firstEvent ts with
    | none => some t
    | some u => some (if t < u then t else u)

theorem firstEvent_le (evs : List Date) (i : Date) (h : firstEvent evs = some i) :
    ∀ j ∈ evs, i.key ≤ j.key := by
  induction evs generalizing i with
  | nil => simp [firstEvent] at h
  | cons t ts ih =>
    intro j hj
    simp only [firstEvent] at h
    split at h
    · rename_i hn
      cases h
      cases hj with
      | head => exact Nat.le_refl _
      | tail _ hm =>
        -- `ts` has no first event, so it is empty
        cases ts with
        | nil => cases hm
        | cons x xs => simp only [firstEvent] at hn; split at hn <;> cases hn
    · rename_i u hu
      cases h
      have := ih u hu
      cases hj with
      | head => split <;> rename_i hh <;> simp only [lt_def] at hh <;> omega
      | tail _ hm =>
        have := this j hm
        split <;> rename_i hh <;> simp only [lt_def] at hh <;> omega

/-- Source: DL 398/1998 [anexo] art. 49 n.º 1 and n.º 3 (vigor 2021-02-27): "A citação, a
reclamação, o recurso hierárquico, a impugnação e o pedido de revisão oficiosa da liquidação do
tributo interrompem a prescrição." / "a interrupção tem lugar uma única vez, com o facto que se
verificar em primeiro lugar." With DL 47344/1966 [anexo] art. 326 n.º 1 (vigor 1900-01-01): "A
interrupção inutiliza para a prescrição todo o tempo decorrido anteriormente, começando a correr
novo prazo a partir do acto interruptivo" (n.º 2: same length). `end0` = uninterrupted deadline,
`n` = length in years, `evs` = interruptive events (any order). Durable effect (CC 327) left out. -/
def presOnce (end0 : Date) (n : Nat) (evs : List Date) : Date :=
  match firstEvent evs with
  | some i => if i ≤ end0 then addYears i n else end0
  | none => end0

/-- **Finding ("uma única vez").** For every event list whose first interruptive fact is `i`, any
further fact on or after `i` is a no-op. -/
theorem later_interruption_noop (end0 : Date) (n : Nat) (evs : List Date) (i j : Date)
    (h : firstEvent evs = some i) (hij : i ≤ j) :
    presOnce end0 n (j :: evs) = presOnce end0 n evs := by
  have : ¬ j < i := by rw [lt_def]; rw [le_def] at hij; omega
  simp only [presOnce, firstEvent, h, this, if_false]

/-- **Finding (hard cap).** Under the once-only rule, for every list of events the debt prescribes
at the latest in year `end0.y + n` (one full new period after the original deadline). -/
theorem presOnce_year_cap (end0 : Date) (n : Nat) (evs : List Date)
    (hm : end0.m ≤ 12) (hd : end0.d ≤ 31) : (presOnce end0 n evs).y ≤ end0.y + n := by
  unfold presOnce
  split
  · split
    · rename_i i _ hi
      rw [le_def] at hi; simp only [addYears, key] at hi ⊢; omega
    · omega
  · omega

/-- Rival reading (general civil regime, CC 326 without LGT 49 n.º 3): every event inside the
running period interrupts it again. Events processed chronologically. -/
def presEach (end0 : Date) (n : Nat) (evs : List Date) : Date :=
  evs.foldl (fun e i => if i ≤ e then addYears i n else e) end0

/-- **Finding.** Under the rival reading there is no cap: for every `k` there is a chain of `k`
interruptions pushing prescription `k·n` years out. LGT 49 n.º 3 is exactly what turns this
unbounded quantity into the bounded one of `presOnce_year_cap`. -/
theorem presEach_unbounded (end0 : Date) (n k : Nat) :
    ∃ evs : List Date, (presEach end0 n evs).y = end0.y + k * n := by
  induction k with
  | zero => exact ⟨[], by simp [presEach]⟩
  | succ k ih =>
    obtain ⟨evs, h⟩ := ih
    refine ⟨evs ++ [presEach end0 n evs], ?_⟩
    simp only [presEach, List.foldl_append, List.foldl_cons, List.foldl_nil] at h ⊢
    split
    · show (addYears _ n).y = _
      rw [show ∀ x : Date, (addYears x n).y = x.y + n from fun _ => rfl, h, Nat.succ_mul]; omega
    · rename_i hh; exact absurd (Nat.le_refl _) hh

/-- **Finding (literal CC 326 can shorten).** When the interruptive act precedes the dies a quo —
possible for IVA, whose period runs from 1 January of the following year while the assessment and
its reclamação may happen in the same year — "novo prazo a partir do acto interruptivo" ends
*before* the uninterrupted period. IVA exigible 15 Feb 2020: prescription 1 Jan 2029; a
reclamação on 10 Dec 2020 would move it back to 10 Dec 2028. -/
example :
    let f : Fact := ⟨.ivaOrWithholding, ⟨2020, 2, 15⟩, false, false⟩
    prescriptionEnd f = ⟨2029, 1, 1⟩ ∧
    presOnce (prescriptionEnd f) 8 [⟨2020, 12, 10⟩] = ⟨2028, 12, 10⟩ := by decide

/-- Coherent reading: an interruption never shortens (new period runs from the later of the act
and the dies a quo; equivalently, take the later end). -/
def presOnceMax (end0 : Date) (n : Nat) (evs : List Date) : Date :=
  let e := presOnce end0 n evs
  if end0 ≤ e then e else end0

theorem presOnceMax_ge (end0 : Date) (n : Nat) (evs : List Date) :
    end0 ≤ presOnceMax end0 n evs := by
  unfold presOnceMax; dsimp only; split
  · assumption
  · exact Nat.le_refl _

/-! ## 8. LGT 48 n.º 3: subsidiary liability cited "após o 5.º ano posterior ao da liquidação" -/

/-- Source: DL 398/1998 [anexo] art. 48 n.º 3 (vigor 2012-01-01): "A interrupção da prescrição
relativamente ao devedor principal não produz efeitos quanto ao responsável subsidiário se a
citação deste, em processo de execução fiscal, for efectuada após o 5.º ano posterior ao da
liquidação."
Reading Y ("ao [ano] da liquidação"): the citation falls in a calendar year after year L+5. -/
def lostByYear (liq cite : Date) : Prop := liq.y + 5 < cite.y

/-- Reading A (anniversary): the citation is after liquidação + 5 years (CC 279 c)). -/
def lostByAnniv (liq cite : Date) : Prop := (addYears liq 5).key < cite.key

instance (liq cite : Date) : Decidable (lostByYear liq cite) := inferInstanceAs (Decidable (_ < _))
instance (liq cite : Date) : Decidable (lostByAnniv liq cite) := inferInstanceAs (Decidable (_ < _))

/-- **Finding.** Reading Y is uniformly more favourable to the AT: whenever the subsidiary debtor
escapes the interruption under reading Y he also escapes under reading A; the converse fails, by
up to almost a whole year (below). -/
theorem lostByYear_imp_anniv (liq cite : Date) (hm : liq.m ≤ 12) (hd : liq.d ≤ 31) :
    lostByYear liq cite → lostByAnniv liq cite := by
  unfold lostByYear lostByAnniv
  intro h
  have := Nat.min_le_left liq.d (daysInMonth (liq.y + 5) liq.m)
  simp only [addYears, key]; omega

example : lostByAnniv ⟨2015, 1, 2⟩ ⟨2020, 12, 30⟩ ∧ ¬ lostByYear ⟨2015, 1, 2⟩ ⟨2020, 12, 30⟩ := by
  decide

end Law.LGT.Deadlines
