import Law.Common

/-!
# Unemployment protection — subsídio de desemprego (DL 220/2006, consolidated)

## (1) What is formalized

All text from `data/dre.sqlite3`, act key `DL 220/2006`, ctx `corpo`, latest consolidated vigor.
NB: the DB text of arts. 3, 7, 8, 22, 26, 28.º-A, 32, 34, 34.º-A, 36, 37, 57, 64, 65, 76, 78, 80 is the
wording given by `DL 166/2026` art. 49 (vigor 2026-08-14, **effects from 2026-12-31**, art. 63), which
also revokes (art. 62) the *subsídio social de desemprego* (SSD: arts. 24, 25, 30, 31, 38, 59, 59.º-A).
The SSD rules are formalized in §8 as the regime still producing effects until 2026-12-30.

* §1 art. 37 n.ºs 1–2: period of concession by age band × months of contribution record, plus the
  +30/45/60 days per 5 years of record in the last 20 years.
* §2 art. 22 n.º 1 (360 days in 24 months), art. 23 n.º 4 (≤ 120 equivalence days for agricultural and
  domestic workers), the link between the guarantee period and the months column of art. 37.
* §3 arts. 28 n.ºs 1, 4; 29 n.ºs 1–5; 28.º-A n.ºs 1, 4: amount, IAS floor and 2,5 IAS ceiling, 75 % and
  100 % of the net reference pay, the 1,15 IAS floor; the 10 % family increase. Worker contribution
  rate 11 % re-stated from `Lei 110/2009 [anexo] art. 53`.
* §4 arts. 27, 33 n.ºs 1, 4, 5: subsídio de desemprego parcial.
* §5 art. 13 n.ºs 1 c), 3: wage condition of *emprego conveniente*.
* §6 art. 10 n.ºs 4–5: quotas of agreed terminations that still count as involuntary unemployment.
* §7 arts. 57, 58 (+ `DL 187/2007 [decreto]` arts. 19, 36 n.ºs 2–3, re-stated): early old-age
  pension after long-term unemployment; art. 18 n.º 3 / 55 n.º 1 c).
* §8 SSD (revoked with effects 2026-12-31): arts. 24 n.º 2, 30 n.ºs 1, 2, 4, 5, 38, 59.º-A n.ºs 1–3.
* §9 procedural deadlines and day-counting rules: arts. 36 n.º 5, 40 n.º 3, 41 n.º 2, 49 n.ºs 5–6,
  55 n.º 5, 72 n.ºs 1–2, 78 n.º 2, 80 n.ºs 1, 4; coimas of art. 64 against `DL 433/1982` art. 17.

Units: money in cents; rates in milli-percent (1 % = 1000). In §3 all monthly amounts are expressed
in the exact unit `U = 1/(12·10⁷)` cent, so that 65 % · R/12 (art. 28 n.ºs 1 and 4: daily R/360 × 30
days) is the integer `R · 6 500 000`. IAS, RMMG and the IRS withholding rate are parameters.

## (2) FINDINGS

* `concession_mono_age`, `concession_mono_months`, `concession_mono_years`: the art. 37 period
  (base + increment) is monotone in each of age, months of record, and years in the last 20 — no
  perverse band. `concession_range`: always in [150, 780] days.
* `months_cliff_max` / `months_cliff_attained`: the largest jump from one extra month of record is
  210 days (age ≥ 50, 14 → 15 months: 270 → 480 — the 15-month cliff is larger than the whole
  < 15-month period); at 40–49 the 24-month cliff is 180 days (`months_cliff_24_40s`). `age_cliff_max` / `age_cliff_attained`: the
  largest jump from one extra year of age, increments included, is 180 days, attained at 39 → 40 with
  ≥ 24 months and 20 years (540 → 720) and also at 49 → 50 with 15–23 months and 20 years (540 → 720,
  `age_cliff_attained_50`).
* `guarantee_forces_twelve_months` (pure arithmetic, stated on day/month counts, not on `guaranteeMet`):
  whoever meets the 360-day guarantee of art. 22 has ≥ 12 months of record (any monthly crediting ≤ 31 days), so the "< 15 months" column only serves 12–14 months and
  the shortest real concession is 150 days (`min_concession_attained`).
  `agri_dom_real_days`: agricultural/domestic workers need ≥ 240 days of real contributions (art. 23 n.º 4).
* `amount_le_net`, `amount_le_cap`, `amount_ge_floor`: under the coherent reading of art. 29 the
  monthly amount is ≤ net reference pay, ≤ 2,5 IAS and ≥ min(IAS, net) for all IAS ≥ 0;
  `amount_mono`: monotone in the reference pay.
* `cap75_binds_iff`: the 75 %-of-net ceiling (n.º 2) is below 65 % of gross exactly when the net
  rate is ≤ 86,666 %, i.e. with the 11 % worker contribution whenever IRS withholding ≥ 2,334 %
  (`cap75_binds_withholding`) — so for most beneficiaries 65 % is not the operative rate.
* `full_net_replacement`: whenever net reference pay ≤ IAS the subsidy equals 100 % of net pay.
* `reading_floor_vs_75`: the reading where n.º 2 overrides the IAS floor gives a weakly lower
  amount always, strictly lower for some inputs (`readings_differ`: 700 €/month, no IRS); the text's
  "sem prejuízo da parte final do n.º 1" selects the floor-prevails reading.
* MODELLING CHOICE (n.º 5): `amount` lets the 1,15 IAS floor override the n.º 2 75 %-net ceiling and
  keeps only the n.º 1 (2,5 IAS) and n.º 3 (100 % net) limits. The literal words "sem prejuízo dos limites
  … previstos no presente decreto-lei" can also be read as including n.º 2 (reading A, `amountA`); the
  next finding shows what that reading entails rather than refuting it.
* `n5_reading_A_fails` / `n5_reading_A_iff`: if the 1,15 IAS floor of n.º 5 is also subject to the
  75 %-net ceiling, a beneficiary with R = 12·RMMG and no IRS gets < 1,15 IAS exactly when
  RMMG · 801 < IAS · 1380 (under the side condition IAS ≤ 75 % net, so the plain IAS floor does not
  rescue); with the illustrative 2026 values (IAS 537,13 €, RMMG 920 €) it fails.
  `rmmg_threshold_readings`: art. 29 n.º 5 compared with R/12 admits workers paid only 6/7 of RMMG.
* `rmmg_cliff`: the n.º 5 floor creates an upward jump at R = 12·RMMG (≈ 19,70 € per month with the
  illustrative 2026 values).
* `majoracao_swallowed`: the 10 % increase of art. 28.º-A applied, as written, to the art. 28 amount
  before the limits has no effect when 110 % of 65 % gross stays below the IAS floor, and the result never
  exceeds 2,5 IAS (`majoracao_le_cap`); applied after the limits it can breach art. 29 n.º 1's 2,5 IAS cap (`majoracao_after_breaches_cap`).
* `parcial_pos`, `parcial_total_mono`: art. 27's condition (wage < subsidy) makes the art. 33 amount
  positive, and total income (wage + parcial) is non-decreasing in the wage.
  `parcial_n4b_redundant`: condition b) of art. 33 n.º 4 is implied by condition a) (both readings).
  `parcial_n4_gain` / `parcial_n4_cliff`: n.º 4 pays the full subsidy (more than n.º 1) while 135 % s <
  RMMG, so total income drops when s rises past RMMG/1,35 (example: wage 300 €, s 680 € → 682 €: total
  980 € → 920,70 €).
* `conveniente_below_benefit`: by art. 13 n.º 3 a job paying the previous wage is always "conveniente",
  yet for low earners (net ref ≤ IAS) the benefit exceeds the previous monthly wage (R includes 14
  monthly payments), so a job paying *less than the benefit* must be accepted.
* `quota_mono`: the art. 10 n.º 4 quota (floor reading, "critério mais favorável" = max) is monotone in
  company size, with no cliff at 250/251 (62 = ⌊25 % · 250⌋ = the 62 floor of b)).
  `quota_ceil_not_mono` / `quota_min_cliff`: the ceiling reading of "25 %" drops at 250 → 251, and the
  "min" reading of the more-favourable criterion jumps from 3 to 50.
* `art57_n4_redundant`: art. 57 n.º 4 is redundant — every beneficiary of n.º 2 with 22 years already
  satisfies n.º 3. `art57_n3_guarantee`: n.º 3's 22-year career implies the 15-year pension guarantee.
* `antecip_zero_iff`, `antecip_ge_two`: under art. 58 n.º 3 the anticipation vanishes only with ≥ 47
  years of career at 57, impossible when work started at ≥ 16 (CT art. 68 n.º 2): then ≥ 2 years
  (≥ 12 % reduction) always remain. (CT art. 68 n.º 3 allows light work below 16, and the career may
  include equivalence periods; both are outside the hypothesis.)
* `pension_gap` (arithmetic: the 5-year distance enters as the hypothesis `d ≥ 1826`): the subsidy
  (≤ 780 days) never bridges to the early pension for someone unemployed at exactly 57 (art. 57 n.º 2)
  or 52 (n.º 3): ≥ 1046 days remain without subsídio de desemprego, and the SSD prolongation of art. 59
  is revoked from 2026-12-31. Whether the means-tested prestação social única of DL 166/2026 covers the
  gap is not modelled.
* `ssd_age40_cliff`: under (revoked) art. 38, for a fixed initial award (unemployed at ≤ 39), the
  subsequent SSD period jumps by up to 330 days when the age at cessation crosses 40 (210 → 540,
  `ssd_age40_cliff_attained`).
* `art80_literal_negative`: read literally ("remuneração − referência"), the equivalence registration of
  art. 80 n.º 4 is always negative under art. 27's condition; only the reversed difference is coherent.
* `art40_reduction_le_days`: art. 40 n.º 3 never reduces by more days than partial payments made.

## (3) Left out
* Qualitative conditions (arts. 9, 11–17, 19–21, 41–54 except deadlines), procedure, competences.
* Escala de equivalência of the *lei da condição de recursos* (art. 24 n.º 2), the net-rate of IRS
  withholding tables, the DL 187/2007 *idade normal* formula (rendered "(ver documento original)").
* DL 166/2026 (prestação social única) itself.
-/

namespace Law.SegSocial.Desemprego

/-! ## §1 Art. 37 — período de concessão -/

/-- Source: DL 220/2006 [corpo] art. 37 n.º 1 a)–d) (vigor 2026-08-14). Base period in days by age
(years at the date of unemployment) and months with contribution record. -/
def baseDays (age months : Nat) : Nat :=
  if age < 30 then (if months < 15 then 150 else if months < 24 then 210 else 330)
  else if age < 40 then (if months < 15 then 180 else if months < 24 then 330 else 420)
  else if age < 50 then (if months < 15 then 210 else if months < 24 then 360 else 540)
  else (if months < 15 then 270 else if months < 24 then 480 else 540)

/-- Source: DL 220/2006 [corpo] art. 37 n.º 2 a)–c) (vigor 2026-08-14): days added per five years. -/
def incPer5 (age : Nat) : Nat :=
  if age < 40 then 30 else if age < 50 then 45 else 60

/-- Source: DL 220/2006 [corpo] art. 37 n.º 2 (vigor 2026-08-14): "por cada cinco anos com registo de
remunerações nos últimos 20 anos" (`years` = years with record in the last 20, capped at 20). -/
def increment (age years : Nat) : Nat := incPer5 age * (min years 20 / 5)

/-- Source: DL 220/2006 [corpo] art. 37 n.ºs 1–2 (vigor 2026-08-14). -/
def concession (age months years : Nat) : Nat := baseDays age months + increment age years

theorem baseDays_mono_age (a b m : Nat) (h : a ≤ b) : baseDays a m ≤ baseDays b m := by
  unfold baseDays; split <;> split <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> omega

theorem baseDays_mono_months (a m n : Nat) (h : m ≤ n) : baseDays a m ≤ baseDays a n := by
  unfold baseDays; split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> omega

private theorem blocks_le (y : Nat) : min y 20 / 5 ≤ 4 := by omega

theorem increment_mono_years (a y z : Nat) (h : y ≤ z) : increment a y ≤ increment a z := by
  unfold increment
  exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (by omega))

theorem increment_mono_age (a b y : Nat) (h : a ≤ b) : increment a y ≤ increment b y := by
  unfold increment
  apply Nat.mul_le_mul_right
  unfold incPer5; split <;> split <;> (try split) <;> (try split) <;> omega

theorem concession_mono_age (a b m y : Nat) (h : a ≤ b) :
    concession a m y ≤ concession b m y := by
  unfold concession
  have := baseDays_mono_age a b m h
  have := increment_mono_age a b y h
  omega

theorem concession_mono_months (a m n y : Nat) (h : m ≤ n) :
    concession a m y ≤ concession a n y := by
  unfold concession; have := baseDays_mono_months a m n h; omega

theorem concession_mono_years (a m y z : Nat) (h : y ≤ z) :
    concession a m y ≤ concession a m z := by
  unfold concession; have := increment_mono_years a y z h; omega

private theorem incPer5_cases (a : Nat) :
    (a < 40 ∧ incPer5 a = 30) ∨ (40 ≤ a ∧ a < 50 ∧ incPer5 a = 45) ∨ (50 ≤ a ∧ incPer5 a = 60) := by
  unfold incPer5; split <;> (try split) <;> omega

theorem concession_range (a m y : Nat) : 150 ≤ concession a m y ∧ concession a m y ≤ 780 := by
  unfold concession
  have hb : 150 ≤ baseDays a m ∧ baseDays a m ≤ 540 ∧ (a < 40 → baseDays a m ≤ 420) ∧
      (a < 50 → baseDays a m ≤ 540) := by
    unfold baseDays; split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
      (try split) <;> (try split) <;> omega
  unfold increment
  have := blocks_le y
  generalize min y 20 / 5 = k at *
  rcases incPer5_cases a with ⟨_, h'⟩ | ⟨_, _, h'⟩ | ⟨_, h'⟩ <;> rw [h'] <;> omega

theorem concession_max_attained : concession 50 24 20 = 780 := by decide

/-- One more month of record never adds more than 210 days. -/
theorem months_cliff_max (a m y : Nat) : concession a (m + 1) y ≤ concession a m y + 210 := by
  unfold concession
  have : baseDays a (m + 1) ≤ baseDays a m + 210 := by
    unfold baseDays; (repeat' split) <;> omega
  omega

theorem months_cliff_attained : concession 50 15 0 = concession 50 14 0 + 210 := by decide

/-- The 24-month cliff at 40–49 (360 → 540) is larger than the 15-month cliff there (210 → 360). -/
theorem months_cliff_24_40s : concession 45 24 0 = concession 45 23 0 + 180 := by decide

/-- One more year of age never adds more than 180 days (increments included). -/
theorem age_cliff_max (a m y : Nat) : concession (a + 1) m y ≤ concession a m y + 180 := by
  unfold concession
  have hb : baseDays (a + 1) m ≤ baseDays a m + 120 := by
    unfold baseDays
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
      (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
      (try split) <;> (try split) <;> omega
  unfold increment
  have := blocks_le y
  generalize min y 20 / 5 = k at *
  rcases incPer5_cases a with ⟨h1, e1⟩ | ⟨h1, h2, e1⟩ | ⟨h1, e1⟩ <;>
    rcases incPer5_cases (a + 1) with ⟨g1, f1⟩ | ⟨g1, g2, f1⟩ | ⟨g1, f1⟩ <;> rw [e1, f1] <;>
    omega

theorem age_cliff_attained : concession 40 24 20 = concession 39 24 20 + 180 := by decide

/-- The 180-day age cliff is also attained at 49 → 50 (15–23 months, 20 years: 540 → 720). -/
theorem age_cliff_attained_50 : concession 50 15 20 = concession 49 15 20 + 180 := by decide

/-! ## §2 Arts. 22–23 — prazo de garantia -/

/-- Source: DL 220/2006 [corpo] art. 22 n.º 1 (vigor 2026-08-14): "360 dias de trabalho por conta de
outrem, com o correspondente registo de remunerações, num período de 24 meses imediatamente anterior
à data do desemprego". Art. 23 n.º 4 (vigor 2010-07-01): for agricultural and domestic workers
"só podem ser considerados registos de remunerações por equivalência … até ao máximo de 120 dias". -/
def guaranteeMet (agriDom : Bool) (realDays equivDays : Nat) : Prop :=
  (if agriDom then realDays + min equivDays 120 else realDays + equivDays) ≥ 360

theorem agri_dom_real_days (r e : Nat) (h : guaranteeMet true r e) : 240 ≤ r := by
  unfold guaranteeMet at h; simp at h; omega

/-- If each month credits at most `c ≤ 31` days, meeting 360 days requires at least 12 months
of record — the "< 15 months" column of art. 37 n.º 1 thus covers only 12–14 months. -/
theorem guarantee_forces_twelve_months (c months days : Nat) (hc : c ≤ 31)
    (hd : days ≤ c * months) (h : 360 ≤ days) : 12 ≤ months := by
  rcases Nat.lt_or_ge months 12 with hm | hm
  · have : c * months ≤ 31 * 11 := Nat.mul_le_mul hc (by omega)
    omega
  · exact hm

theorem min_concession_attained : concession 25 12 0 = 150 := by decide

/-! ## §3 Arts. 28, 28.º-A, 29 — montante (unit U = 1/(12·10⁷) cent per month) -/

/-- Source: DL 220/2006 [corpo] art. 28 n.ºs 1 e 4 (vigor 2018-01-01): daily amount "65 % da
remuneração de referência", reference "R/360", "na base de 30 dias por mês". Monthly 65 %·R/12, in U. -/
def gross65 (R : Int) : Int := R * 6500000

/-- Source: Lei 110/2009 [anexo] art. 53 (vigor 1900-01-01): "11 % ao trabalhador". -/
def workerRate : Int := 11000

/-- Source: DL 220/2006 [corpo] art. 29 n.º 4 (vigor 2021-12-17): net value = gross minus the worker
contribution rate and the IRS withholding rate; `nr` is the resulting net rate (milli-percent). Monthly
net reference pay R/12 · nr, in U. -/
def netRef (R nr : Int) : Int := R * nr * 100

/-- Source: DL 220/2006 [corpo] art. 29 n.º 2 (vigor 2021-12-17): "75 % do valor líquido". -/
def cap75 (R nr : Int) : Int := R * nr * 75

/-- IAS (cents/month) in U. -/
def iasU (ias : Int) : Int := ias * 120000000

/-- Source: DL 220/2006 [corpo] art. 29 n.º 1 (vigor 2021-12-17): "duas vezes e meia o valor do IAS". -/
def cap25 (ias : Int) : Int := ias * 300000000

/-- Source: DL 220/2006 [corpo] art. 29 n.º 5 (vigor 2021-12-17): "1,15 IAS". -/
def floor115 (ias : Int) : Int := ias * 138000000

/-- Source: DL 220/2006 [corpo] art. 29 n.º 5: "as remunerações que serviram de base ao cálculo …
correspondam, pelo menos, ao valor da remuneração mínima mensal garantida" — compared with R/12. -/
def reachesRmmg (R rmmg : Int) : Prop := 12 * rmmg ≤ R

instance (R rmmg : Int) : Decidable (reachesRmmg R rmmg) := inferInstanceAs (Decidable (_ ≤ _))

/-- Coherent reading (B) of art. 29 applied to a base amount `g` (65 % gross, possibly increased):
n.º 1 cap 2,5 IAS and n.º 2 cap 75 % net; n.º 1 floor IAS prevails over n.º 2 ("sem prejuízo do
disposto na parte final do n.º 1"); n.º 5 floor 1,15 IAS when R ≥ 12·RMMG, "sem prejuízo dos limites" —
MODELLING CHOICE: read as the n.º 1 cap and the n.º 3 cap only, so the 1,15 IAS floor overrides the n.º 2
75 %-net cap (contrast `amountA`); n.º 3 "em qualquer caso" ≤ net.
Source: DL 220/2006 [corpo] art. 29 n.ºs 1–5 (vigor 2021-12-17). -/
def limitB (g R nr ias rmmg : Int) : Int :=
  let u := min g (min (cap25 ias) (cap75 R nr))
  let v := max u (iasU ias)
  let w := if reachesRmmg R rmmg then max v (floor115 ias) else v
  min w (netRef R nr)

def amount (R nr ias rmmg : Int) : Int := limitB (gross65 R) R nr ias rmmg

/-- Reading A of n.º 5: the 1,15 IAS floor is also subject to the 75 %-net ceiling of n.º 2. -/
def amountA (R nr ias rmmg : Int) : Int :=
  let u := min (gross65 R) (min (cap25 ias) (cap75 R nr))
  let v := max u (iasU ias)
  let w := if reachesRmmg R rmmg then max v (min (floor115 ias) (cap75 R nr)) else v
  min w (netRef R nr)

/-- Alternative reading of n.º 2: the 75 %-net ceiling overrides the IAS floor. -/
def amountAlt (R nr ias rmmg : Int) : Int :=
  let u := min (gross65 R) (cap25 ias)
  let v := max u (iasU ias)
  let w := if reachesRmmg R rmmg then max v (floor115 ias) else v
  min (min w (cap75 R nr)) (netRef R nr)

theorem amount_le_net (R nr ias rmmg : Int) : amount R nr ias rmmg ≤ netRef R nr := by
  unfold amount limitB; simp only; omega

theorem amount_le_cap (R nr ias rmmg : Int) (hi : 0 ≤ ias) : amount R nr ias rmmg ≤ cap25 ias := by
  unfold amount limitB cap25 iasU floor115; simp only; split <;> omega

theorem amount_ge_floor (R nr ias rmmg : Int) :
    min (iasU ias) (netRef R nr) ≤ amount R nr ias rmmg := by
  unfold amount limitB; simp only; split <;> omega

theorem amount_ge_115 (R nr ias rmmg : Int) (h : reachesRmmg R rmmg) :
    min (floor115 ias) (netRef R nr) ≤ amount R nr ias rmmg := by
  unfold amount limitB; simp only [if_pos h]; omega

theorem amount_mono (R S nr ias rmmg : Int) (hnr : 0 ≤ nr) (h : R ≤ S) :
    amount R nr ias rmmg ≤ amount S nr ias rmmg := by
  have h1 : R * nr ≤ S * nr := Int.mul_le_mul_of_nonneg_right h hnr
  unfold amount limitB gross65 cap75 netRef reachesRmmg; simp only
  split <;> split <;> omega

/-- The 75 %-net ceiling is below 65 % of gross exactly when the net rate is ≤ 86,666 %. -/
theorem cap75_binds_iff (R nr : Int) (hR : 0 < R) : cap75 R nr < gross65 R ↔ nr ≤ 86666 := by
  unfold cap75 gross65
  constructor
  · intro h
    rw [Int.mul_assoc] at h
    have := (Int.mul_lt_mul_left hR).mp h
    omega
  · intro h
    rw [Int.mul_assoc]
    apply (Int.mul_lt_mul_left hR).mpr
    omega

/-- With the 11 % worker rate, the 75 %-net ceiling binds as soon as IRS withholding ≥ 2,334 %. -/
theorem cap75_binds_withholding (R t : Int) (hR : 0 < R) :
    cap75 R (100000 - workerRate - t) < gross65 R ↔ 2334 ≤ t := by
  rw [cap75_binds_iff R _ hR]; unfold workerRate; omega

/-- Whenever net reference pay is at most the IAS, the subsidy is 100 % of net pay. -/
theorem full_net_replacement (R nr ias rmmg : Int) (h : netRef R nr ≤ iasU ias) :
    amount R nr ias rmmg = netRef R nr := by
  unfold amount limitB; simp only; split <;> omega

theorem reading_floor_vs_75 (R nr ias rmmg : Int) :
    amountAlt R nr ias rmmg ≤ amount R nr ias rmmg := by
  unfold amountAlt amount limitB; simp only; split <;> omega

/-- Readings differ: R = 8 400 € a year (700 €/month), IAS 537,13 €, no IRS withholding (net 89 %):
65 % gross = 455 €, 75 % net = 467,25 €, IAS floor 537,13 € ≤ net 623 €. -/
theorem readings_differ : amountAlt 840000 89000 53713 92000 < amount 840000 89000 53713 92000 := by
  decide

theorem n5_reading_A_le (R nr ias rmmg : Int) : amountA R nr ias rmmg ≤ amount R nr ias rmmg := by
  unfold amountA amount limitB; simp only; split <;> omega

/-- Reading A of n.º 5 at R = 12·RMMG with zero IRS (net rate 89 %): the beneficiary falls short of
1,15 IAS iff RMMG·801 < IAS·1380 (and IAS < 0,75·0,89·RMMG keeps the IAS floor from rescuing). -/
theorem n5_reading_A_iff (rmmg ias : Int) (hr : 0 ≤ rmmg) (hi : 0 ≤ ias)
    (hfl : iasU ias ≤ cap75 (12 * rmmg) 89000) :
    amountA (12 * rmmg) 89000 ias rmmg < floor115 ias ↔ rmmg * 801 < ias * 1380 := by
  unfold amountA gross65 cap75 cap25 iasU floor115 netRef reachesRmmg at *
  simp only [Int.le_refl, if_true]
  omega

/-- Illustrative 2026 parameters (IAS 537,13 €, RMMG 920 €): reading A fails to deliver 1,15 IAS,
while the coherent reading does. -/
theorem n5_reading_A_fails :
    amountA (12 * 92000) 89000 53713 92000 < floor115 53713 ∧
    amount (12 * 92000) 89000 53713 92000 = floor115 53713 := by decide

/-- The R/12 comparison of n.º 5 admits a worker whose 14 monthly wages are only 6/7 of RMMG:
R = 14·w ≥ 12·RMMG iff 7w ≥ 6·RMMG. -/
theorem rmmg_threshold_readings (w rmmg : Int) : reachesRmmg (14 * w) rmmg ↔ 6 * rmmg ≤ 7 * w := by
  unfold reachesRmmg; omega

/-- Upward jump at R = 12·RMMG (2026 illustrative values, no IRS): 236 400 500 000 U ≈ 1 970 cents
per month. -/
theorem rmmg_cliff :
    amount (12 * 92000) 89000 53713 92000 - amount (12 * 92000 - 1) 89000 53713 92000
      = 236400500000 := by decide

/-- Source: DL 220/2006 [corpo] art. 28.º-A n.ºs 1 e 4 (vigor 2026-08-14): "O montante diário do
subsídio de desemprego, calculado nos termos do artigo anterior, é majorado em 10 %" — literal reading:
the increase applies to the art. 28 amount, before the art. 29 limits. -/
def amountMaj (R nr ias rmmg : Int) : Int := limitB (gross65 R * 11 / 10) R nr ias rmmg

/-- Alternative reading: the increase applies to the final (limited) amount. -/
def amountMajAfter (R nr ias rmmg : Int) : Int := amount R nr ias rmmg * 11 / 10

/-- The literal increase is swallowed whenever 110 % of the 65 % amount stays below the IAS floor
(and the n.º 5 floor is not triggered). -/
theorem majoracao_swallowed (R nr ias rmmg : Int) (hR : 0 ≤ R)
    (h : gross65 R * 11 ≤ iasU ias * 10) :
    amountMaj R nr ias rmmg = amount R nr ias rmmg := by
  unfold amountMaj amount limitB gross65 iasU at *
  simp only
  have : R * 6500000 * 11 / 10 ≤ ias * 120000000 := by omega
  have : R * 6500000 ≤ R * 6500000 * 11 / 10 := by omega
  split <;> omega

theorem majoracao_le_cap (R nr ias rmmg : Int) (hi : 0 ≤ ias) :
    amountMaj R nr ias rmmg ≤ cap25 ias := by
  unfold amountMaj limitB cap25 iasU floor115; simp only; split <;> omega

/-- Applying the increase after the limits can breach art. 29 n.º 1's 2,5 IAS ceiling. -/
theorem majoracao_after_breaches_cap :
    cap25 53713 < amountMajAfter 6000000 89000 53713 92000 := by decide

/-! ## §4 Arts. 27, 33 — subsídio de desemprego parcial (cents, scaled ×100) -/

/-- Source: DL 220/2006 [corpo] art. 33 n.º 1 (vigor 1900-01-01): "diferença entre o montante do
subsídio de desemprego acrescido de 35 % do seu valor e a retribuição"; n.º 5: "não pode, em qualquer
caso, ser superior ao montante do subsídio de desemprego". Result in cents × 100. -/
def parcial (s w : Int) : Int := min (135 * s - 100 * w) (100 * s)

/-- Source: DL 220/2006 [corpo] art. 33 n.º 4 a)–b): stays equal to the subsídio when a) 135 % s <
RMMG and b) wage + parcial (n.º 1) < RMMG. Reading with n.º 5 cap in b). -/
def parcialN4 (s w rmmg : Int) : Int :=
  if 135 * s < 100 * rmmg ∧ 100 * w + parcial s w < 100 * rmmg then 100 * s else parcial s w

/-- Same, with b) computed on the uncapped n.º 1 amount. -/
def n4bUncapped (s w rmmg : Int) : Prop := 100 * w + (135 * s - 100 * w) < 100 * rmmg

/-- Source: DL 220/2006 [corpo] art. 27 n.º 1 (vigor 2010-07-01): wage "inferior ao montante do
subsídio de desemprego". -/
def art27 (s w : Int) : Prop := 0 ≤ w ∧ w < s

theorem parcial_pos (s w : Int) (h : art27 s w) : 0 < parcial s w := by
  unfold parcial art27 at *; omega

theorem parcial_le_s (s w : Int) : parcial s w ≤ 100 * s := by unfold parcial; omega

/-- Total income (wage + parcial) is non-decreasing in the wage: no poverty trap in n.ºs 1/5. -/
theorem parcial_total_mono (s w w' : Int) (h : w ≤ w') :
    100 * w + parcial s w ≤ 100 * w' + parcial s w' := by
  unfold parcial; omega

theorem parcial_cap_binds_iff (s w : Int) : parcial s w = 100 * s ↔ 100 * w ≤ 35 * s := by
  unfold parcial; omega

/-- Condition b) of n.º 4 is implied by a), under both readings. -/
theorem parcial_n4b_redundant (s w rmmg : Int) (ha : 135 * s < 100 * rmmg) :
    100 * w + parcial s w < 100 * rmmg ∧ n4bUncapped s w rmmg := by
  unfold parcial n4bUncapped; omega

/-- n.º 4 creates a downward jump in total income when 135 % s crosses RMMG: just below, total is
w + s; at/above, total is min(w + s, 1,35 s). -/
theorem parcial_n4_gain (s w rmmg : Int) (ha : 135 * s < 100 * rmmg) (h : 35 * s < 100 * w) :
    100 * w + parcial s w < 100 * w + parcialN4 s w rmmg := by
  have := parcial_n4b_redundant s w rmmg ha
  unfold parcialN4; rw [if_pos ⟨ha, this.1⟩]; unfold parcial; omega

/-- Concrete cliff of n.º 4 (cents): wage 300 €, RMMG 920 €; subsidy 680 € (1,35 s = 918 € < RMMG)
gives total 980 €; subsidy 682 € (1,35 s = 920,70 € ≥ RMMG) gives total 920,70 €. Both satisfy art. 27. -/
theorem parcial_n4_cliff :
    art27 68000 30000 ∧ art27 68200 30000 ∧
    100 * 30000 + parcialN4 68000 30000 92000 = 9800000 ∧
    100 * 30000 + parcialN4 68200 30000 92000 = 9207000 :=
  ⟨by unfold art27; decide, by unfold art27; decide, by decide, by decide⟩

/-! ## §5 Art. 13 — emprego conveniente (wage condition) -/

/-- Source: DL 220/2006 [corpo] art. 13 n.º 1 c) and n.º 3 (vigor 2010-07-01). `offer`, `benefit`,
`prev` are in the same unit; `month` = month of concession in which the offer occurs. -/
def wageConvenient (offer benefit prev month : Int) : Prop :=
  (if month ≤ 12 then 100 * offer ≥ 110 * benefit else offer ≥ benefit) ∨ offer ≥ prev

/-- Low earner (net ref ≤ IAS, no IRS, R = 14 × monthly wage `pw`): the benefit exceeds the previous
monthly wage, yet an offer paying the previous wage is "conveniente" (n.º 3). -/
theorem conveniente_below_benefit (pw ias rmmg month : Int) (hp : 0 < pw)
    (hlow : netRef (14 * pw) 89000 ≤ iasU ias) :
    let b := amount (14 * pw) 89000 ias rmmg
    pw * 120000000 < b ∧ wageConvenient (pw * 120000000) b (pw * 120000000) month := by
  intro b
  have hb : b = netRef (14 * pw) 89000 := full_net_replacement _ _ _ _ hlow
  refine ⟨?_, Or.inr (Int.le_refl _)⟩
  rw [hb]; unfold netRef; omega

/-! ## §6 Art. 10 n.ºs 4–5 — quotas of agreed terminations -/

/-- Source: DL 220/2006 [corpo] art. 10 n.º 4 a)–b) and n.º 5 "critério mais favorável" (vigor
2012-04-01): ≤ 250 workers: "até três trabalhadores inclusive ou até 25 % do quadro"; > 250: "até 62
trabalhadores inclusive, ou até 20 % do quadro, com um limite máximo de 80". Floor reading of %. -/
def quota (n : Nat) : Nat :=
  if n ≤ 250 then max 3 (n / 4) else min 80 (max 62 (n / 5))

/-- Ceiling reading of the percentages. -/
def quotaCeil (n : Nat) : Nat :=
  if n ≤ 250 then max 3 ((n + 3) / 4) else min 80 (max 62 ((n + 4) / 5))

/-- "Min" reading of the alternative criteria. -/
def quotaMin (n : Nat) : Nat :=
  if n ≤ 250 then min 3 (n / 4) else min 80 (min 62 (n / 5))

theorem quota_mono (n k : Nat) (h : n ≤ k) : quota n ≤ quota k := by
  unfold quota; split <;> split <;> omega

theorem quota_le (n : Nat) : quota n ≤ 80 := by unfold quota; split <;> omega

theorem quota_continuous_250 : quota 250 = 62 ∧ quota 251 = 62 := by decide

theorem quota_ceil_not_mono : quotaCeil 251 < quotaCeil 250 := by decide

theorem quota_min_cliff : quotaMin 250 = 3 ∧ quotaMin 251 = 50 := by decide

/-! ## §7 Arts. 57–58 — early old-age pension -/

/-- Source: DL 220/2006 [corpo] art. 57 n.º 2 (vigor 2026-08-14): "antecipada para os 62 anos …
prazo de garantia … idade igual ou superior a 57 anos". -/
def n2 (age : Nat) (guarantee : Bool) : Prop := 57 ≤ age ∧ guarantee = true

/-- Source: DL 220/2006 [corpo] art. 57 n.º 3: "antecipada para os 57 anos … idade igual ou superior
a 52 anos e … carreira contributiva de, pelo menos, 22 anos civis". -/
def n3 (age career : Nat) : Prop := 52 ≤ age ∧ 22 ≤ career

/-- Source: DL 220/2006 [corpo] art. 57 n.º 4: n.º 2 beneficiaries may opt for n.º 3 if 22 years. -/
def n4 (age career : Nat) (g : Bool) : Prop := n2 age g ∧ 22 ≤ career

theorem art57_n4_redundant (a c : Nat) (g : Bool) (h : n4 a c g) : n3 a c := by
  unfold n4 n2 n3 at *; omega

/-- Source: DL 187/2007 [decreto] art. 19 (vigor 1900-01-01): "15 anos civis". -/
def pensionGuarantee (career : Nat) : Prop := 15 ≤ career

theorem art57_n3_guarantee (a c : Nat) (h : n3 a c) : pensionGuarantee c := by
  unfold n3 pensionGuarantee at *; omega

/-- Source: DL 220/2006 [corpo] art. 58 n.ºs 2–3 (vigor 2014-01-01): years of anticipation relative to
62, "reduzido de um ano por cada período de três anos que exceda 32 anos de carreira contributiva aos
57 anos" (full periods). -/
def antecip (agePension career57 : Nat) : Nat := (62 - agePension) - (career57 - 32) / 3

/-- Reading counting any begun three-year period. -/
def antecipCeil (agePension career57 : Nat) : Nat := (62 - agePension) - (career57 - 32 + 2) / 3

/-- Source: DL 187/2007 [decreto] art. 36 n.ºs 2–3 (vigor 2019-06-15): factor 1 − 0,5 % × months
(milli-percent; months = 12 × years). -/
def reductionFactor (years : Nat) : Int := 100000 - 500 * (12 * years)

theorem antecip_anti_career (p c d : Nat) (h : c ≤ d) : antecip p d ≤ antecip p c := by
  unfold antecip; omega

theorem antecip_zero_iff (c : Nat) : antecip 57 c = 0 ↔ 47 ≤ c := by
  unfold antecip; omega

/-- Career at 57 started at age ≥ 16 (Lei 7/2009 [anexo] art. 68 n.º 2: "16 anos"): at least two
years of anticipation, i.e. a reduction of at least 12 %, always remain for a pension at 57. -/
theorem antecip_ge_two (c s : Nat) (hs : 16 ≤ s) (hc : c ≤ 57 - s) :
    2 ≤ antecip 57 c ∧ reductionFactor (antecip 57 c) ≤ 88000 := by
  unfold antecip reductionFactor; omega

theorem antecip_readings_differ : antecip 57 33 = 5 ∧ antecipCeil 57 33 = 4 := by decide

/-- Source: DL 220/2006 [corpo] art. 58 n.º 4 (vigor 2014-01-01): "1 - (n x 0,25%)". -/
def agreementFactor (n : Nat) : Int := 100000 - 250 * n

theorem agreementFactor_pos (n : Nat) (h : n < 400) : 0 < agreementFactor n := by
  unfold agreementFactor; omega

/-- Gap (days) between the end of the subsidy and the early-pension age, when `d` days separate the
date of unemployment from that age. Unemployed at exactly 57 (n.º 2) or 52 (n.º 3), `d ≥ 1826`. -/
theorem pension_gap (a m y d : Nat) (hd : 1826 ≤ d) : 1046 ≤ d - concession a m y := by
  have := (concession_range a m y).2; omega

/-- Source: DL 220/2006 [corpo] art. 18 n.º 3 (vigor 2026-08-14) and art. 55 n.º 1 c): no benefit at,
and cessation upon reaching, the legal pension age. Days actually paid. -/
def paidDays (a m y daysToLegalAge : Nat) : Nat := min (concession a m y) daysToLegalAge

theorem paidDays_le (a m y t : Nat) : paidDays a m y t ≤ concession a m y ∧ paidDays a m y t ≤ t := by
  unfold paidDays; omega

/-! ## §8 Subsídio social de desemprego (revoked by DL 166/2026, effects until 2026-12-30) -/

/-- Source: DL 220/2006 [corpo] art. 24 n.º 2 (vigor 2026-08-14, revoked): per-capita income "não podem
ultrapassar 80 % do IAS". -/
def resourcesOk (perCapita ias : Int) : Prop := 100 * perCapita ≤ 80 * ias

/-- Source: DL 220/2006 [corpo] art. 30 n.ºs 1, 2, 4 (vigor 2026-08-14, revoked): 100 % / 80 % IAS,
reduced to net ref (R/180, six months); + "1/30 de 10 % da retribuição mínima garantida por cada filho"
per day. Monthly, cents × 100. Reading 1: child increase added after the n.º 2 reduction. -/
def ssd (family : Bool) (children : Nat) (ias rmmg netRef6 : Int) : Int :=
  min (if family then 100 * ias else 80 * ias) (100 * netRef6) + 10 * rmmg * children

/-- Reading 2: child increase included before the n.º 2 reduction. -/
def ssd2 (family : Bool) (children : Nat) (ias rmmg netRef6 : Int) : Int :=
  min ((if family then 100 * ias else 80 * ias) + 10 * rmmg * children) (100 * netRef6)

theorem ssd_readings_order (f : Bool) (k : Nat) (ias rmmg n : Int) (hr : 0 ≤ rmmg) :
    ssd2 f k ias rmmg n ≤ ssd f k ias rmmg n := by
  have : 0 ≤ rmmg * (k : Int) := Int.mul_nonneg hr (Int.natCast_nonneg k)
  unfold ssd ssd2; split <;> rw [Int.mul_assoc] <;> omega

/-- Source: DL 220/2006 [corpo] art. 30 n.º 5: subsequent SSD ≤ the SD previously received. -/
def ssdSubsequent (f : Bool) (k : Nat) (ias rmmg n sd : Int) : Int := min (ssd f k ias rmmg n) sd

/-- Source: DL 220/2006 [corpo] art. 38 n.ºs 1–2 (vigor 2026-08-14, revoked): subsequent SSD period:
"metade dos períodos fixados no n.º 1 do artigo anterior, tendo em conta a idade do beneficiário à data
em que cessou a concessão do subsídio de desemprego" below 40; "a mesma duração do subsídio de
desemprego atribuído inicialmente" from 40. `ageEnd` = age at cessation of the SD, `months` = months of
record used in the initial award, `initial` = the period of the SD initially awarded (art. 37). -/
def ssdSubsequentDays (ageEnd months initial : Nat) : Nat :=
  if ageEnd < 40 then baseDays ageEnd months / 2 else initial

/-- Fixed initial award (unemployed at `a ≤ 39`, so that cessation before 40 is possible): crossing age
40 at cessation adds at most 330 days to the subsequent SSD period. -/
theorem ssd_age40_cliff (a m y : Nat) (ha : a ≤ 39) :
    ssdSubsequentDays 40 m (concession a m y) ≤ ssdSubsequentDays 39 m (concession a m y) + 330 := by
  have hc : concession a m y ≤ concession 39 m y := concession_mono_age a 39 m y ha
  unfold ssdSubsequentDays
  simp only [show ¬ (40 < 40) from by omega, show (39 < 40) from by omega, if_true, if_false]
  unfold concession baseDays increment incPer5 at *
  simp only [show ¬ (39 < 30) from by omega, show (39 < 40) from by omega, if_true, if_false] at *
  have := blocks_le y
  generalize min y 20 / 5 = k at *
  (repeat' split) <;> omega

theorem ssd_age40_cliff_attained :
    ssdSubsequentDays 40 24 (concession 39 24 20) = ssdSubsequentDays 39 24 (concession 39 24 20) + 330 := by
  decide

/-- Source: DL 220/2006 [corpo] art. 59.º-A n.ºs 1 a), 2, 3 (vigor 2026-08-14, revoked): 80 % of last
SSD; 180 days after the end of SSD; request within 90 days from the following day; paid 180 days.
Days counted from the end date `e` of SSD. -/
def art59AWindow (e r : Nat) : Prop := e + 180 < r ∧ r ≤ e + 180 + 90

def art59AAmount (lastSsd : Int) : Int := lastSsd * 80 / 100

theorem art59A_total_le (s : Int) : 180 * art59AAmount s ≤ 144 * s := by
  unfold art59AAmount; omega

/-! ## §9 Deadlines, day-counting, equivalences, coimas -/

/-- Source: DL 220/2006 [corpo] art. 72 n.ºs 1–2 (vigor 2013-02-01): request within 90 consecutive days
of the unemployment date; later requests during the concession reduce it by the delay. `r` = days
from the date of unemployment to the request. Art. 36 n.º 5 (vigor 2026-08-14): same deduction. -/
def effectiveConcession (period r : Nat) : Nat := if r ≤ 90 then period else period - (r - 90)

theorem effectiveConcession_anti (p r s : Nat) (h : r ≤ s) :
    effectiveConcession p s ≤ effectiveConcession p r := by
  unfold effectiveConcession; split <;> split <;> omega

/-- Paid days end at the same calendar day regardless of a late request (r ≤ 90 + period): the end
date (start r + effective period) is fixed at 90 + period. -/
theorem late_request_same_end (p r : Nat) (h : 90 < r) (h2 : r ≤ 90 + p) :
    r + effectiveConcession p r = 90 + p := by
  unfold effectiveConcession; rw [if_neg (by omega)]; omega

/-- Source: DL 220/2006 [corpo] art. 40 n.º 3 (vigor 1900-01-01): "divide-se o somatório dos valores
pagos pelo montante diário … não relevando fracções". -/
def art40Reduction (paid daily : Nat) : Nat := paid / daily

theorem art40_reduction_le_days (k daily paid : Nat) (hp : paid ≤ k * daily) :
    art40Reduction paid daily ≤ k := by
  unfold art40Reduction
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact hp)

/-- Source: DL 220/2006 [corpo] art. 55 n.º 5 (vigor 2026-08-14): remainder of the initial benefit is
deducted so that the global duration does not exceed the new concession period. -/
def newPeriodPaid (newPeriod remainder : Nat) : Nat := newPeriod - remainder

theorem art55_global_le (n r : Nat) : r + newPeriodPaid n r ≤ max n r := by
  unfold newPeriodPaid; omega

/-- Source: DL 220/2006 [corpo] art. 41 n.º 2 (vigor 2016-10-01): communication ≥ 30 days in advance,
for ≤ 30 consecutive days per year. Days from communication to start `adv`, length `len`. -/
def dispensaOk (adv len : Nat) : Prop := 30 ≤ adv ∧ len ≤ 30

/-- Source: DL 220/2006 [corpo] art. 49 n.ºs 5–6 (vigor 2016-10-01): decision within 30 days of
knowledge; re-registration only after 90 days from the decision. Earliest re-registration day,
counted from knowledge of the fact, is ≤ 120 and ≥ 90. -/
def reinscriptionDay (decisionDelay : Nat) : Nat := decisionDelay + 90

theorem reinscription_bounds (d : Nat) (h : d ≤ 30) :
    90 ≤ reinscriptionDay d ∧ reinscriptionDay d ≤ 120 := by
  unfold reinscriptionDay; omega

/-- Source: DL 220/2006 [corpo] art. 78 n.º 2 (vigor 2026-08-14): proof within 90 consecutive days. -/
def proofDeadline (start : Date) : Date := start.addDays 90

example : proofDeadline ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ := by decide

/-- Source: DL 220/2006 [corpo] art. 80 n.º 1 (vigor 2026-08-14): equivalence registration at the
reference pay, "não pode em qualquer caso ser superior a oito vezes o valor do IAS". -/
def equivReg (refMonthly ias : Int) : Int := min refMonthly (8 * ias)

/-- Source: DL 220/2006 [corpo] art. 80 n.º 4 (vigor 2026-08-14), literal order: "diferença entre a
remuneração por trabalho por conta de outrem … e a remuneração de referência". -/
def art80Literal (wage refMonthly ias : Int) : Int := min (wage - refMonthly) (8 * ias)

def art80Reversed (wage refMonthly ias : Int) : Int := min (refMonthly - wage) (8 * ias)

/-- Under art. 27 (wage < subsidy) and art. 29 n.º 3 (subsidy ≤ net ≤ gross reference), the literal
difference is always negative; the reversed one is positive (when IAS > 0). -/
theorem art80_literal_negative (w s ref ias : Int) (h27 : w < s) (h29 : s ≤ ref) (hi : 0 < ias) :
    art80Literal w ref ias < 0 ∧ 0 < art80Reversed w ref ias := by
  unfold art80Literal art80Reversed; omega

/-- Source: DL 220/2006 [corpo] art. 64 n.ºs 1–3 (vigor 2026-08-14): coimas (cents). n.º 3 halved for
employers with ≤ 5 workers. -/
def coima64 : List (Int × Int) := [(10000, 70000), (25000, 100000), (25000, 200000), (12500, 100000)]

/-- Source: DL 433/1982 [corpo] art. 17 n.º 1 (vigor 2002-01-01): "mínimo … (euro) 3,74 e o máximo de
(euro) 3740,98" for natural persons. -/
def rgcoMin : Int := 374
def rgcoMax : Int := 374098

theorem coima64_within_rgco : ∀ p ∈ coima64, rgcoMin ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ rgcoMax := by
  decide

end Law.SegSocial.Desemprego
