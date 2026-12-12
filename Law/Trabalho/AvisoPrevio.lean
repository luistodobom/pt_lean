import Law.Common

/-!
# Código do Trabalho — notice periods (aviso prévio) on termination

## What is formalized (sources, all `Lei 7/2009 [anexo]`, text read from `data/dre.sqlite3`)
* art. 363.º n.º 1 a)–d), n.º 2, n.º 4 (vigor 2023-05-01): employer's notice in collective dismissal,
  15/30/60/75 days by seniority bands <1, [1,5), [5,10), ≥10 years; both spouses → next band up;
  missing notice is paid.
* art. 371.º n.º 3 (vigor 2023-05-01): the same table for extinção de posto de trabalho.
* art. 400.º n.º 1 and n.º 3 (vigor 2023-05-01): worker's resignation notice, 30/60 days ("até dois
  anos ou mais de dois anos"); fixed-term 15/30 days ("pelo menos seis meses ou inferior").
* art. 345.º n.º 1 (vigor 2023-05-01): employer's notice for termo incerto, 7/30/60 days "conforme o
  contrato tenha durado até seis meses, de seis meses a dois anos ou por período superior".
* "ano completo de antiguidade": calendar-anniversary reading vs 365-day-block reading, using
  `Law.Date`.

## FINDINGS
* `notice363_mono`, `notice363_step`: the 363.º table is monotone, with cliffs of exactly +15, +30,
  +15 days at 1, 5, 10 years and no other change.
* `cliff5_vs_compensation`: the +30-day cliff at 5 years equals the art. 366.º compensation accrued over
  782–783 days (~2.1 years) of seniority (arithmetic on `notice363`; the 366.º formula is restated
  inline, not imported from `Compensacao`, and pay is uncapped).
* `spouse_rule_gap`, `spouse_rule_effect`: 363.º n.º 2 ("escalão imediatamente superior") has no
  referent for seniority ≥ 10 years (top band); under the saturating completion (our choice — any
  value ≥ 75 would also be monotone) the spouse rule has no effect there, and strictly raises notice
  everywhere else.
* `worker_notice_exceeds_employer_iff`: a worker resigning (400.º n.º 1) must give *more* notice than an
  employer dismissing collectively (363.º) exactly when seniority < 1 year or 2 < years < 5.
* `art345_ambiguous_iff`: art. 345.º n.º 1 is ambiguous **exactly** at a duration of six months
  ("até seis meses" and "de seis meses a dois anos" both include it: 7 vs 30 days) and nowhere else;
  `art345_readings_differ` quantifies the gap (23 days); `art345_high_matches_400` shows the upper
  reading is the one consistent with 400.º n.º 3's "pelo menos seis meses" convention.
* `anniversary_vs_365_blocks`: for 2019-03-01 → 2024-02-28 the 365-day-block reading counts 5 complete
  years but the calendar reading counts 4, changing the 363.º notice from 30 to 60 days. (The end date
  is chosen so that the result holds whether or not the end day itself is counted as worked; on
  2024-02-29 the answer would depend on that convention.)

## Left out
* 400.º n.º 2 (contractual extension to 6 months), n.º 4 (termo incerto counts elapsed duration —
  implicit in using elapsed days), 400.º n.º 6 and 401.º (worker's indemnity for missing notice).
* The procedural deadlines of 360.º–362.º, 369.º–370.º.
-/

namespace Law.Trabalho.AvisoPrevio

/-- Employer's notice in collective dismissal, by complete years of seniority `y`.
Source: Lei 7/2009 [anexo] art. 363 n.º 1 (vigor 2023-05-01)
"a) 15 dias, no caso de trabalhador com antiguidade inferior a um ano; b) 30 dias, … igual ou superior
a um ano e inferior a cinco anos; c) 60 dias, … igual ou superior a cinco anos e inferior a 10 anos;
d) 75 dias, … igual ou superior a 10 anos." -/
def notice363 (y : Nat) : Nat :=
  if y < 1 then 15 else if y < 5 then 30 else if y < 10 then 60 else 75

/-- Source: Lei 7/2009 [anexo] art. 371 n.º 3 (vigor 2023-05-01) — the same four bands, transcribed
independently. -/
def notice371 (y : Nat) : Nat :=
  if y < 1 then 15 else if y < 5 then 30 else if y < 10 then 60 else 75

theorem notice371_eq_363 : ∀ y, notice371 y = notice363 y := fun _ => rfl

theorem notice363_mono {y y' : Nat} (h : y ≤ y') : notice363 y ≤ notice363 y' := by
  unfold notice363; split <;> split <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> omega

theorem notice363_step (y : Nat) :
    notice363 (y + 1) = notice363 y ∨
    (y + 1 = 1 ∧ notice363 (y + 1) = notice363 y + 15) ∨
    (y + 1 = 5 ∧ notice363 (y + 1) = notice363 y + 30) ∨
    (y + 1 = 10 ∧ notice363 (y + 1) = notice363 y + 15) := by
  unfold notice363
  by_cases a : y + 1 = 1
  · right; left; subst_vars; simp_all
  by_cases b : y + 1 = 5
  · right; right; left; have : y = 4 := by omega
    subst this; decide
  by_cases c : y + 1 = 10
  · right; right; right; have : y = 9 := by omega
    subst this; decide
  left; split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- 363.º n.º 4: shortfall paid as retribuição. A notice cliff of 30 days (5-year edge) costs 30 days
of pay; the 366.º compensation accrues 14 days of pay per 365 days of seniority. The cliff thus equals
the compensation accrued over between 782 and 783 days, for every monthly pay `b > 0`
(units: b/30 per day of pay, compensation `14·b·s/(30·365)`). -/
theorem cliff5_vs_compensation (b : Nat) (hb : 0 < b) :
    notice363 5 - notice363 4 = 30 ∧
    14 * b * 782 < (notice363 5 - notice363 4) * b * 365 ∧
    (notice363 5 - notice363 4) * b * 365 < 14 * b * 783 := by
  have h : notice363 5 - notice363 4 = 30 := by decide
  rw [h]; exact ⟨rfl, by omega, by omega⟩

/-! ### 363.º n.º 2 — both spouses: "escalão imediatamente superior" -/

/-- Bands 0..3 of 363.º n.º 1. -/
def band (y : Nat) : Nat := if y < 1 then 0 else if y < 5 then 1 else if y < 10 then 2 else 3

def bandNotice : Nat → Nat
  | 0 => 15 | 1 => 30 | 2 => 60 | _ => 75

/-- The band immediately above, if any.
Source: Lei 7/2009 [anexo] art. 363 n.º 2 (vigor 2023-05-01) "No caso de o despedimento abranger
ambos os cônjuges ou pessoas que vivam em união de facto, a comunicação … deverá ser feita com a
antecedência mínima prevista no escalão imediatamente superior ao que seria aplicável se apenas um deles
integrasse o despedimento." -/
def nextBand (k : Nat) : Option Nat := if k < 3 then some (k + 1) else none

theorem bandNotice_band (y : Nat) : bandNotice (band y) = notice363 y := by
  unfold band notice363; split <;> (try split) <;> (try split) <;> rfl

/-- The rule has no referent for seniority ≥ 10 years. -/
theorem spouse_rule_gap (y : Nat) : nextBand (band y) = none ↔ 10 ≤ y := by
  unfold nextBand band; split <;> split <;> (try split) <;> (try split) <;> simp_all <;> omega

/-- Saturating completion: no next band ⇒ stay in the top band. -/
def noticeSpouse (y : Nat) : Nat := bandNotice ((nextBand (band y)).getD (band y))

theorem spouse_rule_effect (y : Nat) :
    (y < 10 → notice363 y < noticeSpouse y) ∧ (10 ≤ y → noticeSpouse y = notice363 y) := by
  unfold noticeSpouse nextBand band notice363
  constructor <;> intro h <;> split <;> (try split) <;> (try split) <;> simp_all [bandNotice] <;> omega

/-- Spouse notice under saturation is still monotone in seniority. -/
theorem noticeSpouse_eq (y : Nat) :
    noticeSpouse y = if y < 1 then 30 else if y < 5 then 60 else 75 := by
  unfold noticeSpouse nextBand band
  by_cases h1 : y < 1 <;> by_cases h2 : y < 5 <;> by_cases h3 : y < 10 <;>
    simp [h1, h2, h3, bandNotice] <;> omega

theorem noticeSpouse_mono {y y' : Nat} (h : y ≤ y') : noticeSpouse y ≤ noticeSpouse y' := by
  rw [noticeSpouse_eq, noticeSpouse_eq]
  split <;> split <;> (try split) <;> (try split) <;> omega

/-! ### 400.º — the worker's own notice -/

/-- Seniority in days, year = 365 days.
Source: Lei 7/2009 [anexo] art. 400 n.º 1 (vigor 2023-05-01) "com a antecedência mínima de 30 ou 60
dias, conforme tenha, respectivamente, até dois anos ou mais de dois anos de antiguidade." -/
def notice400 (s : Nat) : Nat := if s ≤ 2 * 365 then 30 else 60

/-- Employer's 363.º notice measured in days of seniority (complete years = s / 365). -/
def notice363Days (s : Nat) : Nat := notice363 (s / 365)

theorem worker_notice_exceeds_employer_iff (s : Nat) :
    notice363Days s < notice400 s ↔ s < 365 ∨ (2 * 365 < s ∧ s < 5 * 365) := by
  unfold notice363Days notice363 notice400
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Source: Lei 7/2009 [anexo] art. 400 n.º 3 (vigor 2023-05-01) "No caso de contrato de trabalho a
termo, a denúncia pode ser feita com a antecedência mínima de 30 ou 15 dias, consoante a duração do
contrato seja de pelo menos seis meses ou inferior." `m6` = six months in days. -/
def notice400FixedTerm (m6 d : Nat) : Nat := if m6 ≤ d then 30 else 15

/-! ### 345.º n.º 1 — overlapping bands -/

/-- The text as a relation: duration `d`, six months `m6`, two years `y2`, notice `n`.
Source: Lei 7/2009 [anexo] art. 345 n.º 1 (vigor 2023-05-01) "com a antecedência mínima de sete, 30
ou 60 dias conforme o contrato tenha durado até seis meses, de seis meses a dois anos ou por período
superior." -/
def allowed345 (m6 y2 d n : Nat) : Prop :=
  (d ≤ m6 ∧ n = 7) ∨ (m6 ≤ d ∧ d ≤ y2 ∧ n = 30) ∨ (y2 < d ∧ n = 60)

/-- Reading L: six months exactly is "até seis meses". -/
def low345 (m6 y2 d : Nat) : Nat := if d ≤ m6 then 7 else if d ≤ y2 then 30 else 60
/-- Reading H: six months exactly is "de seis meses a dois anos". -/
def high345 (m6 y2 d : Nat) : Nat := if d < m6 then 7 else if d ≤ y2 then 30 else 60

theorem art345_total (m6 y2 d : Nat) (h : m6 < y2) : ∃ n, allowed345 m6 y2 d n :=
  ⟨low345 m6 y2 d, by unfold allowed345 low345; split <;> (try split) <;> omega⟩

theorem art345_readings_sound (m6 y2 d : Nat) (h : m6 < y2) :
    allowed345 m6 y2 d (low345 m6 y2 d) ∧ allowed345 m6 y2 d (high345 m6 y2 d) := by
  unfold allowed345 low345 high345
  constructor <;> split <;> (try split) <;> omega

theorem art345_ambiguous_iff (m6 y2 d : Nat) (h : m6 < y2) :
    (∃ n n', n ≠ n' ∧ allowed345 m6 y2 d n ∧ allowed345 m6 y2 d n') ↔ d = m6 := by
  constructor
  · rintro ⟨n, n', hne, h1, h2⟩; unfold allowed345 at h1 h2; omega
  · intro hd; subst hd
    exact ⟨7, 30, by decide, by unfold allowed345; omega, by unfold allowed345; omega⟩

theorem art345_readings_differ (m6 y2 d : Nat) (h : m6 < y2) :
    (low345 m6 y2 d = high345 m6 y2 d ↔ d ≠ m6) ∧ high345 m6 y2 m6 = low345 m6 y2 m6 + 23 := by
  unfold low345 high345
  constructor
  · split <;> split <;> (try split) <;> (try split) <;> omega
  · simp; omega

/-- Reading H uses the same boundary convention as 400.º n.º 3 (≥ six months → upper band). -/
theorem art345_high_matches_400 (m6 y2 d : Nat) (hd : d ≤ y2) :
    (high345 m6 y2 d = 30 ↔ notice400FixedTerm m6 d = 30) ∧
    (low345 m6 y2 m6 = 7 ∧ notice400FixedTerm m6 m6 = 30) := by
  unfold high345 low345 notice400FixedTerm
  constructor
  · split <;> split <;> (try split) <;> omega
  · simp

theorem high345_mono (m6 y2 : Nat) {d d' : Nat} (h : d ≤ d') :
    high345 m6 y2 d ≤ high345 m6 y2 d' := by
  unfold high345; split <;> split <;> (try split) <;> (try split) <;> omega

/-! ### "ano completo": anniversary vs 365-day blocks -/

/-- Calendar reading: complete years = anniversaries reached. -/
def yearsCal (a b : Law.Date) : Nat :=
  if b.m < a.m ∨ (b.m = a.m ∧ b.d < a.d) then b.y - a.y - 1 else b.y - a.y

/-- Day-count reading: complete blocks of 365 days. -/
def years365 (a b : Law.Date) : Nat := (b.toDays - a.toDays) / 365

theorem anniversary_vs_365_blocks :
    years365 ⟨2019, 3, 1⟩ ⟨2024, 2, 28⟩ = 5 ∧ yearsCal ⟨2019, 3, 1⟩ ⟨2024, 2, 28⟩ = 4 ∧
    notice363 (years365 ⟨2019, 3, 1⟩ ⟨2024, 2, 28⟩) = 60 ∧
    notice363 (yearsCal ⟨2019, 3, 1⟩ ⟨2024, 2, 28⟩) = 30 := by decide

/-- On ordinary dates the two readings coincide. -/
example : years365 ⟨2019, 3, 1⟩ ⟨2024, 3, 1⟩ = 5 ∧ yearsCal ⟨2019, 3, 1⟩ ⟨2024, 3, 1⟩ = 5 := by decide

end Law.Trabalho.AvisoPrevio
