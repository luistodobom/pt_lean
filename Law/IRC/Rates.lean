import Law.Common

/-!
# IRC rates (CIRC art. 87), state surcharge (art. 87-A) and municipal derrama (LFL art. 18)

## (1) What is formalized

* **CIRC art. 87** (`Lei 2/2014 [anexo] art. 87`, vigor 2025-11-12): the rate-selection rule as an
  inductive relation `Applies` with one constructor per statutory clause (n.º 1, 2, 4 proémio,
  4 d), 4 h), 4 i), 5, 8), a computable selector `select`, and the tax of each resulting
  `Schedule` (flat rate, or a low rate on the first 50 000 € and a high rate on the excess).
  n.º 3 (de minimis) is modelled as the *size of the State-aid benefit* the reduced rates confer.
* **CIRC art. 87-A** (`Lei 2/2014 [anexo] art. 87-A`, vigor 2018-01-01): the derrama estadual.
  The n.º 1 table is not in the DB ("(ver documento original)"); its brackets/rates are read off
  n.º 2 itself (3 % / 5 % / 9 % with limits 1,5 M€ / 7,5 M€ / 35 M€).  We formalize the text of
  n.º 2 literally (`derramaN2`), the *marginal* reading of the table (`derramaEstadual`), the
  competing *whole-amount* reading (`derramaWhole`), and the reading where the n.º 2 thresholds
  are tested on the *excess over 1,5 M€* rather than on the lucro tributável (`derramaN2Excess`).
* **Lei das Finanças Locais** (`Lei 73/2013 [corpo] art. 18`, vigor 2020-04-01): the municipal
  derrama cap (n.º 1: ≤ 1,5 %) and the payroll apportionment of n.º 2.
* Combined statutory burden IRC + derrama municipal + derrama estadual, with IRC on the
  matéria coletável `mc` and both derramas on the lucro tributável `lt` (`mc ≤ lt`).

Units (Law.Common): money in cents, rates in milli-percent, `tax` results in 10⁻⁵ cent (exact).

## (2) FINDINGS
* `applies_exhaustive`, `applies_functional`, `select_spec`: art. 87 is a total, single-valued
  rule; the clauses that genuinely overlap (n.º 4 d)/h)/i), all 35 %) agree, so overlap is
  harmless (`overlap_h_i_example`).  n.º 1 and n.º 5 are disjoint once n.º 1's "exceto" is read.
  Note that much of the disjointness is built into `Applies` (n.º 1 carries `¬ n2 ∧ ¬ n5`, n.º 4
  proémio carries `¬ n4Special`, n.º 2 carries `startup = false`), so `applies_functional` mainly
  certifies that these encoded exceptions are consistent, plus the d)/h)/i) agreement.
* `startup_needs_sme`: n.º 8 is inert without the n.º 2 conditions ("Quando o disposto no n.º 2
  seja aplicado").  `startup_reading_A_coherent` vs `startup_reading_B_breaks_n1`: reading n.º 8 as
  replacing only the 15 % (A) keeps the n.º 1 rate on the excess; reading it as a flat 12,5 %
  (B) would lower the marginal rate above 50 000 €, which n.º 2 assigns to n.º 1.
* `sme_le_general`, `startup_le_sme`, `sme_saving_le_1000eur`, `startup_saving_le_2250eur`:
  the reduced rates are worth at most 1 000 € / 2 250 € per period, whatever the profit, so the
  loss of SME/startup status is a *bounded* cliff (`sme_status_cliff`).
* `split_marginal_bounds`, `sme_no_cliff_at_threshold`: tax is monotone and continuous at
  50 000 € (marginal rate between 15 % and 17 %; exact 15 %→17 % switch).
* `derramaN2_eq_marginal`: n.º 2 of art. 87-A forces the *marginal* reading of the table;
  `whole_reading_contradicts_n2` and `whole_reading_cliff` (≈ +120 000 € for 1 cent) show the
  whole-amount reading is incoherent.  `excess_reading_agrees_outside`: testing the thresholds on the
  excess (literal syntax of n.º 2: "O quantitativo da parte … que exceda 1 500 000: a) Quando
  superior a 7 500 000 …") agrees with the table except on (35 M€; 36,5 M€], where it under-taxes
  by 4 % (`excess_reading_gap`) and then jumps by 60 000 € (`excess_reading_cliff`): so the
  thresholds must be read on the lucro tributável.
* `derrama_marginal_bounds`, `derrama_lt_9pct`: derrama estadual is monotone, 9 %-Lipschitz,
  average rate < 9 %.
* `municipal_apportioned_le_cap`: n.º 2 apportionment never yields more than 1,5 % of the profit.
* `total_marginal_le_27_5`, `total_top_marginal_attained`, `total_le_27_5pct`: the combined
  marginal rate is at most 27,5 % and that bound is attained above 35 M€.
* `derrama_without_irc`: a company with zero matéria coletável (losses carried forward) can
  still owe derrama estadual, because 87-A taxes the lucro tributável.
* Scope caveat: `total` applies both derramas unconditionally, but 87-A n.º 1 and LFL art. 18 n.º 1
  reach only residents exercising a commercial/industrial/agricultural activity a título principal
  and non-residents with PE.  `general` (17 %) is also the n.º 5 rate, so theorems quantified over
  `s = general` must be read as about the n.º 1 case.  The municipal-cap result is a
  weighted-average bound (expected), and n.º 2 apportionment applies only when mc > 50 000 € and
  there are establishments in more than one municipality, conditions not modelled.

## (3) Left out
Definitions of PME/Small Mid Cap (DL 372/2007) and startup (Lei 21/2023) are Boolean inputs;
the de minimis ceiling itself (EU Reg.) is not in the DB; autonomous taxation (art. 88),
regional rates (Açores/Madeira), rounding (statute is silent; we keep exact values), and the
art. 18 n.º 3–9 special apportionment formula of the LFL.
-/

namespace Law.IRC

/-- 50 000 € in cents. Source: Lei 2/2014 [anexo] art. 87 n.º 2 (vigor 2025-11-12) -/
def smeThreshold : Int := 5000000

inductive Residence
  | resident          -- sede ou direção efetiva em território português
  | nonResidentPE     -- não residente com estabelecimento estável
  | nonResidentNoPE   -- não residente sem estabelecimento estável (n.º 4)
  deriving DecidableEq, Repr

/-- Facts relevant to art. 87.  For non-residents without PE the facts describe one income item. -/
structure Facts where
  residence : Residence
  /-- "exerçam, diretamente e a título principal, uma atividade económica de natureza agrícola,
  comercial ou industrial" -/
  principalActivity : Bool
  /-- PME / Small Mid Cap per anexo ao DL 372/2007 -/
  sme : Bool
  /-- startup per Lei 21/2023 meeting art. 2 n.º 1 f) -/
  startup : Bool
  /-- n.º 4 d): prémios de rifas, totoloto, … sorteios ou concursos -/
  prize : Bool
  /-- n.º 4 h): capitais pagos em contas por conta de terceiros não identificados -/
  capitalUnidentified : Bool
  /-- n.º 4 h) in fine: beneficiário efetivo identificado -/
  beneficiaryIdentified : Bool
  /-- n.º 4 i): capitais obtidos por entidade domiciliada em regime claramente mais favorável -/
  capitalHaven : Bool
  deriving DecidableEq, Repr

/-- The rate structure selected by art. 87. -/
inductive Schedule
  | flat (r : Int)
  | split (low : Int) (threshold : Int) (high : Int)
  deriving DecidableEq, Repr

/-- Tax in 10⁻⁵ cent on matéria coletável `x`. -/
def Schedule.tax : Schedule → Int → Int
  | .flat r, x => r * x
  | .split lo t hi, x => lo * min x t + hi * (x - min x t)

/-- Source: Lei 2/2014 [anexo] art. 87 n.º 1 (vigor 2025-11-12):
"A taxa do IRC é de 17 %, exceto nos casos previstos nos números seguintes." -/
def general : Schedule := .flat 17000
/-- Source: Lei 2/2014 [anexo] art. 87 n.º 2 (vigor 2025-11-12): "a taxa de IRC aplicável aos
primeiros 50 000 € de matéria coletável é de 15 %, aplicando-se a taxa prevista no número
anterior ao excedente." -/
def smeSchedule : Schedule := .split 15000 smeThreshold 17000
/-- Source: Lei 2/2014 [anexo] art. 87 n.º 8 (vigor 2025-11-12): "a taxa de IRC prevista no
n.º 2 é reduzida para 12,5 %" (reading A: only the n.º 2 rate is replaced). -/
def startupSchedule : Schedule := .split 12500 smeThreshold 17000
/-- Source: Lei 2/2014 [anexo] art. 87 n.º 4 proémio (vigor 2025-11-12): 25 %. -/
def nrSchedule : Schedule := .flat 25000
/-- Source: Lei 2/2014 [anexo] art. 87 n.º 4 d), h), i) (vigor 2025-11-12): 35 %. -/
def nr35 : Schedule := .flat 35000

/-- n.º 4 exceptions (still in force: d, h, i). -/
def Facts.n4Special (f : Facts) : Prop :=
  f.prize = true ∨ (f.capitalUnidentified = true ∧ f.beneficiaryIdentified = false) ∨
    f.capitalHaven = true

/-- Condition of n.º 2 (and, a fortiori, n.º 8).  A non-resident without PE is governed by the
special rule n.º 4 (lex specialis). -/
def Facts.n2 (f : Facts) : Prop :=
  f.residence ≠ .nonResidentNoPE ∧ f.principalActivity = true ∧ f.sme = true

/-- Condition of n.º 5. -/
def Facts.n5 (f : Facts) : Prop := f.residence = .resident ∧ f.principalActivity = false

/-- Art. 87 as a relation, one constructor per clause.
Source: Lei 2/2014 [anexo] art. 87 n.os 1, 2, 4, 5, 8 (vigor 2025-11-12). -/
inductive Applies : Facts → Schedule → Prop
  | n1 {f} : f.residence ≠ .nonResidentNoPE → ¬ f.n2 → ¬ f.n5 → Applies f general
  | n2 {f} : f.n2 → f.startup = false → Applies f smeSchedule
  | n8 {f} : f.n2 → f.startup = true → Applies f startupSchedule
  | n4 {f} : f.residence = .nonResidentNoPE → ¬ f.n4Special → Applies f nrSchedule
  | n4d {f} : f.residence = .nonResidentNoPE → f.prize = true → Applies f nr35
  | n4h {f} : f.residence = .nonResidentNoPE → f.capitalUnidentified = true →
      f.beneficiaryIdentified = false → Applies f nr35
  | n4i {f} : f.residence = .nonResidentNoPE → f.capitalHaven = true → Applies f nr35
  | n5 {f} : f.n5 → Applies f (.flat 17000)

/-- Computable selector. -/
def select (f : Facts) : Schedule :=
  if f.residence = .nonResidentNoPE then
    if f.prize || (f.capitalUnidentified && !f.beneficiaryIdentified) || f.capitalHaven
    then nr35 else nrSchedule
  else if f.principalActivity && f.sme then
    (if f.startup then startupSchedule else smeSchedule)
  else general

theorem select_spec (f : Facts) : Applies f (select f) := by
  obtain ⟨res, pa, sme, st, pr, cu, bi, ch⟩ := f
  unfold select
  cases res <;> cases pa <;> cases sme <;> cases st <;> cases pr <;> cases cu <;> cases bi <;>
    cases ch <;> simp
  all_goals first
    | (refine Applies.n4 rfl ?_; simp [Facts.n4Special]; done)
    | exact Applies.n4d rfl rfl
    | exact Applies.n4h rfl rfl rfl
    | exact Applies.n4i rfl rfl
    | (refine Applies.n2 ?_ rfl; simp [Facts.n2]; done)
    | (refine Applies.n8 ?_ rfl; simp [Facts.n2]; done)
    | (refine Applies.n5 ?_; simp [Facts.n5]; done)
    | (refine Applies.n1 ?_ ?_ ?_ <;> simp [Facts.n2, Facts.n5]; done)

/-- FINDING: every fact pattern is covered by some clause of art. 87. -/
theorem applies_exhaustive (f : Facts) : ∃ s, Applies f s := ⟨_, select_spec f⟩

/-- FINDING: art. 87 is single-valued: whatever clauses apply, they prescribe the same schedule. -/
theorem applies_functional {f : Facts} {s s' : Schedule}
    (h : Applies f s) (h' : Applies f s') : s = s' := by
  cases h <;> cases h' <;>
    simp_all [Facts.n2, Facts.n5, Facts.n4Special, general, smeSchedule, startupSchedule,
      nrSchedule, nr35]

theorem applies_iff_select (f : Facts) (s : Schedule) : Applies f s ↔ s = select f :=
  ⟨fun h => applies_functional h (select_spec f), fun h => h ▸ select_spec f⟩

/-- The overlap is real: one item can fall under n.º 4 h) and i) simultaneously. -/
theorem overlap_h_i_example :
    let f : Facts := ⟨.nonResidentNoPE, false, false, false, false, true, false, true⟩
    Applies f nr35 ∧ Applies f nr35 ∧ select f = nr35 :=
  ⟨Applies.n4h rfl rfl rfl, Applies.n4i rfl rfl, rfl⟩

/-- FINDING: the startup flag is inert unless the n.º 2 conditions hold. -/
theorem startup_needs_sme (f : Facts) (h : ¬ f.n2) :
    select { f with startup := true } = select { f with startup := false } := by
  obtain ⟨res, pa, sme, st, pr, cu, bi, ch⟩ := f
  simp only [Facts.n2] at h
  cases res <;> cases pa <;> cases sme <;> simp_all [select]

/-! ### The tax of a split schedule -/

/-- Marginal-rate bounds for any split schedule with `0 ≤ lo ≤ hi`: the tax is monotone and
Lipschitz, hence continuous (no cliff at the threshold). -/
theorem split_marginal_bounds (lo hi t x y : Int) (h0 : 0 ≤ lo) (h1 : lo ≤ hi) (hxy : x ≤ y) :
    lo * (y - x) ≤ (Schedule.split lo t hi).tax y - (Schedule.split lo t hi).tax x ∧
    (Schedule.split lo t hi).tax y - (Schedule.split lo t hi).tax x ≤ hi * (y - x) := by
  simp only [Schedule.tax]
  have hd : 0 ≤ (y - x) - (min y t - min x t) := by omega
  have hu : 0 ≤ min y t - min x t := by omega
  have := Int.mul_le_mul_of_nonneg_right h1 hd
  have := Int.mul_le_mul_of_nonneg_right h1 hu
  constructor <;> grind

theorem sme_strictly_monotone {x y : Int} (h : x < y) : smeSchedule.tax x < smeSchedule.tax y := by
  have := (split_marginal_bounds 15000 17000 smeThreshold x y (by decide) (by decide) (by omega)).1
  simp only [smeSchedule] at *; omega

/-- Exact behaviour around 50 000 €: 15 % up to it, 17 % on each cent beyond. -/
theorem sme_no_cliff_at_threshold (d : Int) (hd : 0 ≤ d) :
    smeSchedule.tax (smeThreshold + d) = 15000 * smeThreshold + 17000 * d ∧
    smeSchedule.tax (smeThreshold - d) = 15000 * (smeThreshold - d) := by
  simp only [smeSchedule, Schedule.tax, smeThreshold]; omega

theorem sme_le_general (x : Int) (hx : 0 ≤ x) : smeSchedule.tax x ≤ general.tax x := by
  simp only [smeSchedule, general, Schedule.tax, smeThreshold]; omega

theorem startup_le_sme (x : Int) (hx : 0 ≤ x) : startupSchedule.tax x ≤ smeSchedule.tax x := by
  simp only [smeSchedule, startupSchedule, Schedule.tax, smeThreshold]; omega

/-- The SME benefit (the State aid subject to de minimis, n.º 3) is exactly 2 % of the first
50 000 €, hence never more than 1 000 € (= 10¹⁰ units of 10⁻⁵ cent). -/
theorem sme_saving_eq (x : Int) :
    general.tax x - smeSchedule.tax x = 2000 * min x smeThreshold := by
  simp only [smeSchedule, general, Schedule.tax]; omega

theorem sme_saving_le_1000eur (x : Int) :
    general.tax x - smeSchedule.tax x ≤ 2000 * smeThreshold ∧ 2000 * smeThreshold = 100000 * 100000 := by
  simp only [smeSchedule, general, Schedule.tax, smeThreshold]; omega

/-- Startup benefit: 4,5 % of the first 50 000 €, at most 2 250 €. -/
theorem startup_saving_le_2250eur (x : Int) :
    general.tax x - startupSchedule.tax x ≤ 225000 * 100000 := by
  simp only [startupSchedule, general, Schedule.tax, smeThreshold]; omega

/-- FINDING: losing SME status (e.g. crossing a DL 372/2007 threshold) is a cliff in the tax,
but a bounded one: exactly `2 % · min(mc, 50 000 €)`, attained in full at any mc ≥ 50 000 €. -/
theorem sme_status_cliff (x : Int) (hx : smeThreshold ≤ x) :
    general.tax x - smeSchedule.tax x = 100000 * 100000 := by
  simp only [smeSchedule, general, Schedule.tax, smeThreshold] at *; omega

/-- Reading B of n.º 8 ("12,5 % on everything"). -/
def startupReadingB : Schedule := .flat 12500

/-- Reading A keeps the n.º 1 rate (17 %) as marginal rate above 50 000 €, exactly as n.º 2
("aplicando-se a taxa prevista no número anterior ao excedente") prescribes. -/
theorem startup_reading_A_coherent (x : Int) (hx : smeThreshold ≤ x) :
    startupSchedule.tax (x + 1) - startupSchedule.tax x = 17000 := by
  simp only [startupSchedule, Schedule.tax, smeThreshold] at *; omega

/-- Reading B would change the rate on the excess, which n.º 8 does not mention (it reduces only
"a taxa de IRC prevista no n.º 2"); the two readings diverge for every profit above 50 000 €. -/
theorem startup_reading_B_breaks_n1 (x : Int) (hx : smeThreshold < x) :
    startupReadingB.tax (x + 1) - startupReadingB.tax x = 12500 ∧
    startupReadingB.tax x < startupSchedule.tax x := by
  simp only [startupReadingB, startupSchedule, Schedule.tax, smeThreshold] at *; omega

/-! ### Derrama estadual (art. 87-A) -/

def m1_5 : Int := 150000000     -- 1 500 000 €
def m7_5 : Int := 750000000     -- 7 500 000 €
def m35  : Int := 3500000000    -- 35 000 000 €

/-- Marginal reading of the art. 87-A n.º 1 table: 3 % on (1,5 M; 7,5 M], 5 % on (7,5 M; 35 M],
9 % above 35 M€.  Source: Lei 2/2014 [anexo] art. 87-A n.º 1 (vigor 2018-01-01). -/
def derramaEstadual (lt : Int) : Int :=
  3000 * (min (max lt m1_5) m7_5 - m1_5) + 5000 * (min (max lt m7_5) m35 - m7_5) +
    9000 * (max lt m35 - m35)

/-- Literal transcription of art. 87-A n.º 2 (thresholds tested on the lucro tributável); below
7,5 M€ n.º 2 is silent and the first table line (3 %) applies.
Source: Lei 2/2014 [anexo] art. 87-A n.º 2 a), b) (vigor 2018-01-01): "uma, igual a (euro)
6 000 000, à qual se aplica a taxa de 3 %; outra, igual ao lucro tributável que exceda (euro)
7 500 000, à qual se aplica a taxa de 5 %" / "… outra, igual a (euro) 27 500 000, à qual se aplica
a taxa de 5 %, e outra igual ao lucro tributável que exceda (euro) 35 000 000, … 9 %." -/
def derramaN2 (lt : Int) : Int :=
  if lt ≤ m1_5 then 0
  else if lt ≤ m7_5 then 3000 * (lt - m1_5)
  else if lt ≤ m35 then 3000 * 600000000 + 5000 * (lt - m7_5)
  else 3000 * 600000000 + 5000 * 2750000000 + 9000 * (lt - m35)

/-- Competing reading: n.º 2's "Quando superior a 7 500 000" qualifies "o quantitativo da parte do
lucro tributável que exceda 1 500 000" (the excess `e`), not the profit. -/
def derramaN2Excess (lt : Int) : Int :=
  if lt - m1_5 ≤ 0 then 0
  else if lt - m1_5 ≤ m7_5 then derramaEstadual lt   -- n.º 2 silent: the table applies
  else if lt - m1_5 ≤ m35 then 3000 * 600000000 + 5000 * (lt - m7_5)
  else 3000 * 600000000 + 5000 * 2750000000 + 9000 * (lt - m35)

/-- Competing reading of the table: the rate of the bracket in which `lt` falls applies to the
whole part above 1,5 M€. -/
def derramaWhole (lt : Int) : Int :=
  if lt ≤ m1_5 then 0
  else if lt ≤ m7_5 then 3000 * (lt - m1_5)
  else if lt ≤ m35 then 5000 * (lt - m1_5)
  else 9000 * (lt - m1_5)

/-- FINDING: n.º 2 is exactly the marginal reading of the table, for every profit. -/
theorem derramaN2_eq_marginal (lt : Int) : derramaN2 lt = derramaEstadual lt := by
  unfold derramaN2 derramaEstadual m1_5 m7_5 m35; split <;> (try split) <;> (try split) <;> omega

/-- The excess-tested reading agrees with the table except on the band (35 M€; 36,5 M€]. -/
theorem excess_reading_agrees_outside (lt : Int) (h : lt ≤ m35 ∨ m35 + m1_5 < lt) :
    derramaN2Excess lt = derramaEstadual lt := by
  rw [derramaN2Excess, ← derramaN2_eq_marginal]
  unfold derramaN2 m1_5 m7_5 m35 at *
  repeat' split
  all_goals omega

/-- FINDING: on (35 M€; 36,5 M€] the excess-tested reading of n.º 2 a) keeps taxing at 5 % what
the table taxes at 9 %: it under-collects exactly 4 % of `lt − 35 M€` … -/
theorem excess_reading_gap (lt : Int) (h1 : m35 < lt) (h2 : lt ≤ m35 + m1_5) :
    derramaEstadual lt - derramaN2Excess lt = 4000 * (lt - m35) := by
  rw [derramaN2Excess, ← derramaN2_eq_marginal]
  unfold derramaN2 m1_5 m7_5 m35 at *
  repeat' split
  all_goals omega

/-- … and has a 60 000 € cliff at 36,5 M€ (6·10¹¹ units of 10⁻⁵ cent, plus the 9 % on the extra
cent).  The thresholds must therefore be tested on the lucro tributável, as the table does. -/
theorem excess_reading_cliff :
    derramaN2Excess (m35 + m1_5 + 1) - derramaN2Excess (m35 + m1_5) = 60000 * 100 * 100000 + 9000 := by
  decide

theorem excess_reading_marginal_exceeds_9pct :
    ∃ lt, derramaN2Excess (lt + 1) - derramaN2Excess lt > 9000 :=
  ⟨m35 + m1_5, by decide⟩

/-- FINDING: the whole-amount reading contradicts n.º 2 (e.g. at 10 M€) … -/
theorem whole_reading_contradicts_n2 : derramaWhole 1000000000 ≠ derramaN2 1000000000 := by
  decide

/-- … and produces a cliff: one more cent of profit above 7,5 M€ raises the surcharge by more
than 120 000 € (1,2·10¹⁰ cent·10⁻⁵ units = 120 000 €). -/
theorem whole_reading_cliff :
    derramaWhole (m7_5 + 1) - derramaWhole m7_5 > 120000 * 100 * 100000 := by decide

/-- Marginal rate of the derrama estadual lies in [0 %, 9 %]: monotone and continuous. -/
theorem derrama_marginal_bounds (x y : Int) (h : x ≤ y) :
    0 ≤ derramaEstadual y - derramaEstadual x ∧
    derramaEstadual y - derramaEstadual x ≤ 9000 * (y - x) := by
  unfold derramaEstadual m1_5 m7_5 m35; omega

theorem derrama_nonneg (x : Int) : 0 ≤ derramaEstadual x := by
  unfold derramaEstadual m1_5 m7_5 m35; omega

/-- Average derrama estadual rate is strictly below 9 % (for positive profit). -/
theorem derrama_lt_9pct (x : Int) (h : 0 < x) : derramaEstadual x < 9000 * x := by
  unfold derramaEstadual m1_5 m7_5 m35; omega

/-! ### Derrama municipal (Lei 73/2013 art. 18) -/

/-- Source: Lei 73/2013 [corpo] art. 18 n.º 1 (vigor 2020-04-01): "até ao limite máximo de 1,5 %". -/
def municipalCap : Int := 1500

/-- A municipality where the taxpayer has establishments: payroll (massa salarial, n.º 14) and the
derrama rate it deliberated. -/
structure Muni where
  payroll : Int
  rate : Int

/-- `Σ payroll_i · rate_i`.  By n.º 2 the derrama due to municipality i is
`lt · payroll_i / Σ payroll · rate_i`, so the total, multiplied by `Σ payroll`, is
`lt · weightedRate`.  Source: Lei 73/2013 [corpo] art. 18 n.º 2 (vigor 2020-04-01). -/
def weightedRate : List Muni → Int
  | [] => 0
  | m :: ms => m.payroll * m.rate + weightedRate ms

def totalPayroll : List Muni → Int
  | [] => 0
  | m :: ms => m.payroll + totalPayroll ms

theorem weightedRate_le (ms : List Muni) (hp : ∀ m ∈ ms, 0 ≤ m.payroll)
    (hr : ∀ m ∈ ms, m.rate ≤ municipalCap) : weightedRate ms ≤ municipalCap * totalPayroll ms := by
  induction ms with
  | nil => simp [weightedRate, totalPayroll]
  | cons m ms ih =>
    simp only [weightedRate, totalPayroll]
    have h1 := Int.mul_le_mul_of_nonneg_left (hr m (by simp)) (hp m (by simp))
    have h2 := ih (fun x hx => hp x (by simp [hx])) (fun x hx => hr x (by simp [hx]))
    rw [Int.mul_add, Int.mul_comm municipalCap m.payroll]; omega

/-- FINDING: the n.º 2 payroll apportionment can never push the total municipal derrama above
1,5 % of the lucro tributável: `total · W = lt · Σ wᵢ rᵢ ≤ lt · 1,5 % · W`. -/
theorem municipal_apportioned_le_cap (lt : Int) (hlt : 0 ≤ lt) (ms : List Muni)
    (hp : ∀ m ∈ ms, 0 ≤ m.payroll) (hr : ∀ m ∈ ms, m.rate ≤ municipalCap) :
    lt * weightedRate ms ≤ municipalCap * lt * totalPayroll ms := by
  have := Int.mul_le_mul_of_nonneg_left (weightedRate_le ms hp hr) hlt
  rw [Int.mul_comm municipalCap lt, Int.mul_assoc]; exact this

/-! ### Combined burden -/

/-- IRC on matéria coletável `mc` + derrama municipal at rate `dm` + derrama estadual, both on
lucro tributável `lt`. -/
def total (s : Schedule) (dm : Int) (mc lt : Int) : Int :=
  s.tax mc + dm * lt + derramaEstadual lt

/-- FINDING: for any of the art. 87 resident schedules and any lawful municipal rate, the combined
marginal rate (mc = lt) is between 0 and 27,5 % = 17 + 1,5 + 9. -/
theorem total_marginal_le_27_5 (s : Schedule) (hs : s = general ∨ s = smeSchedule ∨ s = startupSchedule)
    (dm : Int) (h0 : 0 ≤ dm) (h1 : dm ≤ municipalCap) (x y : Int) (hxy : x ≤ y) :
    0 ≤ total s dm y y - total s dm x x ∧ total s dm y y - total s dm x x ≤ 27500 * (y - x) := by
  have hd := derrama_marginal_bounds x y hxy
  have hm := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ y - x by omega)
  have hm0 := Int.mul_nonneg h0 (show 0 ≤ y - x by omega)
  have hsx : 0 ≤ s.tax y - s.tax x ∧ s.tax y - s.tax x ≤ 17000 * (y - x) := by
    rcases hs with rfl | rfl | rfl
    · simp only [general, Schedule.tax]; omega
    · have := split_marginal_bounds 15000 17000 smeThreshold x y (by decide) (by decide) hxy
      simp only [smeSchedule]; omega
    · have := split_marginal_bounds 12500 17000 smeThreshold x y (by decide) (by decide) hxy
      simp only [startupSchedule]; omega
  simp only [total, municipalCap] at *
  rw [Int.mul_sub] at hm0 hm
  omega

/-- The 27,5 % bound is attained: above 35 M€, general rate, municipal cap. -/
theorem total_top_marginal_attained (x : Int) (hx : m35 ≤ x) :
    total general municipalCap (x + 1) (x + 1) - total general municipalCap x x = 27500 := by
  simp only [total, general, Schedule.tax, municipalCap, derramaEstadual, m1_5, m7_5, m35] at *
  omega

/-- Average combined rate never exceeds 27,5 % of the lucro tributável (with `0 ≤ mc ≤ lt`). -/
theorem total_le_27_5pct (s : Schedule) (hs : s = general ∨ s = smeSchedule ∨ s = startupSchedule)
    (dm : Int) (h1 : dm ≤ municipalCap) (mc lt : Int) (hmc : 0 ≤ mc)
    (hle : mc ≤ lt) : total s dm mc lt ≤ 27500 * lt := by
  have hd := derrama_lt_9pct lt
  have hd0 := derrama_nonneg lt
  have hm := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ lt by omega)
  have hs' : s.tax mc ≤ 17000 * mc := by
    rcases hs with rfl | rfl | rfl <;>
      simp only [general, smeSchedule, startupSchedule, Schedule.tax, smeThreshold] <;> omega
  simp only [total, municipalCap] at *
  by_cases h : 0 < lt
  · have := hd h; omega
  · have : lt = 0 := by omega
    subst this; have : mc = 0 := by omega
    subst this; simp [derramaEstadual, m1_5, m7_5, m35] at *; omega

/-- FINDING: derrama estadual is due even with zero IRC, since it falls on the lucro tributável
(before loss deduction), not on the matéria coletável. -/
theorem derrama_without_irc (s : Schedule)
    (hs : s = general ∨ s = smeSchedule ∨ s = startupSchedule) (lt : Int) (h : m1_5 < lt) :
    s.tax 0 = 0 ∧ 0 < total s 0 0 lt := by
  have h0 : s.tax 0 = 0 := by
    rcases hs with rfl | rfl | rfl <;> decide
  refine ⟨h0, ?_⟩
  simp only [total, h0, derramaEstadual, m1_5, m7_5, m35] at *; omega

/-! ### Sanity examples (concrete) -/

-- 100 000 € SME: 15 % × 50 000 + 17 % × 50 000 = 16 000 €.
example : smeSchedule.tax 10000000 = 1600000 * 100000 := by decide
-- 10 M€ profit: derrama estadual 3 % × 6 M + 5 % × 2,5 M = 305 000 €.
example : derramaEstadual 1000000000 = 30500000 * 100000 := by decide

end Law.IRC
