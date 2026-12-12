import Law.Common

/-!
# CIRS — incidence (cat. A, B, E), capital gains, residence, simplified regime, losses,
# liberatory / autonomous rates, withholding, payments on account and deadlines

All text from `data/dre.sqlite3`, act `Lei 82-E/2014` (republication of the CIRS), ctx `anexo`,
consolidated text (latest `vigor` of each article). Articles already formalized in
`Law/IRS/Rates.lean`, `Deducoes.lean`, `MinimoExistencia.lean` (12-B, 25, 43 n.º 2/3/5, 53, 54, 68,
68-A, 69, 70, 72, 78–78-H, 83-A, 84, 87) are not re-cited, except art. 68 n.º 1 (column A), which is
re-stated locally (`tax68`) because the withholding-vs-final-tax comparisons need it.

## (1) What is formalized
* **Cat. A** — art. 2 n.º 3 b) 2) (meal allowance, +70 % for vouchers), n.º 3 b) 5) (housing-loan
  exception, 180 426,40 €, 70 % of the ECB rate), n.º 3 c) (abono para falhas, 5 %), n.º 4 b), n.º 7
  (termination payments: average × years-or-fraction, 24-month and 5-year claw-backs);
  art. 2-A n.º 1 f) and n.º 5 (relocation: > 100 km, 10 % of annual pay capped at 4 200 €, once per 3 years).
* **Cat. B** — art. 3 n.º 4 (agricultural exclusion ≤ 4,5 × IAS), n.º 10 (depreciation recapture in
  4 equal fractions); art. 4 n.º 2 (25 %) and n.º 3 (60 %).
* **Cat. E** — art. 5 n.º 3 (life insurance: 35 % first-half test, 1/5 and 3/5 exclusions).
* **Mais-valias** — art. 10 n.º 5 a)–b), n.º 10 d), n.º 12, n.º 22, n.º 25 with art. 43 n.º 2 b),
  n.º 8 g), n.º 12 (crypto FIFO and the 365-day exclusion; partial reinvestment × 50 % inclusion;
  exit valuation); the cross-references of art. 10 n.º 5 e), 15, 16, art. 10-A n.º 1, n.º 6,
  art. 17-A n.º 6 checked against the current numbering; art. 10-A n.º 3 c), n.º 8 (5 instalments).
* **Residence** — art. 16 n.º 1 a), n.º 3, n.º 14, n.º 15 b), n.º 16; art. 17 n.º 1, n.º 3;
  art. 17-A n.º 1, n.º 2 b); art. 99-B n.º 4 (95 % "casado, único titular").
* **Simplified regime** — art. 31 n.º 1 (coefficients a)–h)), n.º 2, n.º 5/8, n.º 6, n.º 10, n.º 13;
  art. 76 n.º 1 a), n.º 2 (default coefficient 0,75).
* **Losses** — art. 55 n.º 1 a)–d) (carry-forward periods 12/6/5/5 years), mechanics of deduction.
* **Rates** — art. 71 n.º 1, 4, 5, 7, 9–10, 13, 17 (28 / 25 / 35 %), art. 73 n.º 1, 2, 6, 7, 10, 11.
* **Withholding & payments** — art. 99-C n.º 8, 9; art. 99-D n.º 7; art. 100 n.º 3; art. 101 n.º 1;
  art. 101-B n.º 1 d); art. 101-C n.º 7; art. 101-D n.º 1, 3; art. 102 n.º 1–3, 6; art. 102-A n.º 1–2.
* **Deadlines** — art. 57 n.º 4 a), n.º 5; art. 60 n.º 1, 3; art. 76 n.º 1 a), n.º 3; art. 77 n.º 1
  a), c); art. 92 n.º 2; art. 97 n.º 1 a); art. 102 n.º 1, 6; art. 112 n.º 2–3; art. 128 n.º 1–3;
  LGT (DL 398/1998) art. 45 n.º 1, 4 re-stated locally.

## (2) FINDINGS
* **Art. 60 n.º 3 extension runs past every downstream deadline** (`ext60_after_liquidation`):
  the extended filing deadline (31 Dec of year Y+1) is after the liquidation deadline of art. 77
  n.º 1 a) (31 Jul), of art. 77 n.º 1 c) (30 Nov) and the payment deadline of art. 97 n.º 1 a)
  (31 Aug), for every year; a return filed on time under the extension cannot be liquidated within
  the deadline that art. 77 a) attaches to returns "apresentada nos prazos referidos no n.º 1 do
  artigo 60.º".
* **One-day window** (`grace76_to_liq77`): the 30-day grace of art. 76 n.º 1 a) ends on 30 July,
  exactly one day before the liquidation deadline of art. 77 n.º 1 a), in every year.
* **Why art. 102 uses the *penultimate* year** (`poa_first_before_liq_last_year`): the first payment
  on account (20 July of year Y) always precedes the deadline for liquidating year Y−1 (31 July of
  Y), so the previous year's liquidation is not guaranteed to exist in time (art. 77 a) only sets
  an upper limit; in practice it is often earlier). And the art. 102 n.º 6 condition
  ("liquidação do penúltimo ano efetuada até 31 de maio") is automatically met whenever the
  penultimate year was liquidated within art. 77 a) or c) (`poa_n6_redundant_timely`); it only bites
  for returns filed under the art. 60 n.º 3 extension or late.
* **Art. 102-A n.º 2 under uniform distribution is vacuous** (`credit_month_readingA_trivial`): if
  "pagamento médio mensal" is compared with "imposto médio mensal", the month the taxpayer enters
  credit is always January whenever there is any overpayment. The reading that compares cumulative
  payments with the *annual* tax (`creditMonthB`) yields a well-defined month in 1..12
  (`credit_month_readingB_spec`).
* **Two refund windows for the same withholding** (`refund_windows_differ`): art. 71 n.º 13
  (2 years from the end of the year *following* the taxable event) ends one year later than
  art. 101-C n.º 7 (2 years from the end of the year of the event), both concerning tax withheld
  under art. 71 — but on different grounds (n.º 13 governs the n.º 11 EU/EEA progressive-rate
  refund; 101-C n.º 7 the treaty-relief refund).
* **Document-keeping vs caducidade** (`docs_shorter_than_caducidade`): art. 128 n.º 3 (4 years)
  matches LGT 45 n.º 1/4 (`docs_match_lgt45`), but when a loss is carried forward art. 92 n.º 2
  extends caducidade to the carry-forward period (art. 55: 12 / 6 / 5 / 5 years) — always beyond
  the document-keeping period. Model: caducidade ends at loss year + carry-forward years (a lower
  bound; counting the LGT 45 4-year term from the year of use would end later still).
* **Art. 76 n.º 2 default coefficient = max(0,75; art. 31 coefficient)** (`coef76_eq_max`): the
  exceptions d) and g) are exactly the coefficients above 0,75 (`coef76_exceptions_iff`), so a
  non-filer's *coefficient* is never below the art. 31 one (`coef76_ge`). This compares
  coefficients only: if the n.º 13 add-on (up to +0,15 for b)) is not applied to non-filers, a b)
  filer's effective rate (0,75–0,90) can exceed the non-filer's 0,75.
* **Art. 31 coefficients bounded and n.º 13 confines the effective coefficient**
  (`coef31_bounds`, `n13_bounds`, `n13_exact_iff`): for b)/c) the taxable income lies in
  [c·G, (c + 0,15)·G] (0,75–0,90 and 0,35–0,50), equal to c·G iff documented expenses ≥ 15 % G;
  the n.º 10 start-up reductions preserve the order b) > c) > f) (`n10_preserves_order`).
* **Art. 5 n.º 3 eight-year gap** (`insurance_strict_not_mono`, `insurance_incl_mono`): read
  literally ("antes de oito anos" / "depois dos primeiros oito anos") a redemption at exactly
  8 years gets no exclusion while one a month earlier gets 1/5; the inclusive reading of
  "depois dos primeiros oito anos" is monotone and agrees elsewhere.
* **Agricultural cliff** (`agr_cliff`): art. 3 n.º 4 excludes the *whole* income up to 4,5 IAS and
  nothing above; with the art. 31 a) coefficient one cent more makes ≥ 0,15 × 4,5 IAS taxable.
* **Termination-payment seniority step** (`sev_fraction_step`): "número de anos ou fração" makes
  one extra month after a full year add a whole average monthly pay to the exempt amount.
* **Crypto FIFO maximises the exempt part** (`fifo_exempt_eq`): under art. 43 n.º 8 g) (oldest
  first) the part of a sale excluded by art. 10 n.º 22 (≥ 365 days) is `min q (old stock)`, which
  is the obvious upper bound for any lot choice (that bound itself is not formalized).
* **Partial reinvestment composes with the 50 % inclusion** (`reinvest_incl_formula`,
  `reinvest_antitone`): taxable = 50 % × G × (B − min(R,B)) / B, antitone in R, zero iff R ≥ B
  (for B > 0). `reinvest_incl_formula` is only associativity of multiplication.
* **Residence is not a calendar-year test** (`stay_resident_every_year_touched`,
  `dec31_arrival_resident`): a single continuous stay of more than 183 days makes the person
  resident under art. 16 n.º 1 a) in *every* calendar year it touches, even one in which they were
  present for a single day (n.º 3 then starts residence on that day).
* **Art. 17-A**: individual 90 % tests imply the household test (`ue90_both_implies_household`)
  but not conversely (`ue90_household_not_individual`).
* **Art. 99-B n.º 4** (`unico_titular_iff`): "≥ 95 % of the englobed income" ⇔ the other spouse
  earns at most 1/19 of the first.
* **Art. 71 n.º 9 englobamento dichotomy** (`englobar71_pays_low`, `englobar71_never_high`): with
  other income X, englobing 28 %-income G never costs more if X + G ≤ 23 089 € and always costs
  ≥ 30,6 % × G (> 28 %) if X ≥ 23 089 €. Model: X and G are rendimento coletável, G englobed at
  100 % (not art. 40-A dividends, englobed at 50 %), single filer, column-A rates only (no art. 69
  quotient, art. 70 minimum, art. 68-A surcharge, or deductions à coleta).
* **Art. 73 cliff and scaling** (`aut73_cliff`, `aut73_phev_half`, `aut73_lpg_three_quarters`,
  `aut73_order`): the 30 000 € acquisition cost doubles the rate on all charges; n.º 10/11 rates
  are exactly 50 % / 75 % of n.º 2 on both sides of the threshold (the electric case is trivially
  0 = 2·0: n.º 2 excludes those vehicles; motorcycles, always at 10 % under a), are not modelled).
* **Art. 101-B n.º 1 d) creates a withholding gap** (`withheld_zero_or_ge25`): the amount withheld
  is either 0 or ≥ 25 €, for every rate and payment (immediate from the definition; the rule only
  covers categories B, E and F).
* **Art. 102 rounding** (`poa_rounding_bounds`): three payments rounded up to euros exceed the
  65 % target by less than 3 €; readings P (65 % × (C·RLB/RLT − R)) and Q (65 %·C·RLB/RLT − R)
  differ by 35 % × R (`poa_readings_gap`) and both keep payments + withholding ≤ the expected tax
  (`poa_P_coherent`; "expected tax" here is the penultimate-year proxy `T = C·RLB/RLT`).
* **Stale cross-references** (`stale_refs`): art. 10 n.º 5 e) → n.º 23 (exceptional circumstances
  are in n.º 26), art. 10 n.º 15/16 → n.ºs 10–11 (share exchange / merger are n.ºs 13–14),
  art. 10-A n.º 1 → n.ºs 8–9 (same), and art. 10-A n.º 6 / 17-A n.º 6 cite alíneas of art. 60
  n.º 1, which has none. (`decide` over a hand-transcribed subject table: the content is the
  transcription in `art10Subj` / `citations`, not the proof.)

## (3) Deliberately left out
* Qualitative lists (art. 2 n.º 1–3 bulk, art. 3 n.º 1–2, art. 4 n.º 1/4, art. 5 n.º 2, art. 10
  n.º 1/3/4, art. 57 n.º 7, art. 101-A conta corrente) beyond the numeric rules above; art. 72 and
  72-A (the latter ceased); art. 100 n.º 1 table ("ver documento original"); withholding tables
  (by despacho); art. 102-B interest start dates; art. 10 n.º 24 (its "n.os 19 e 20" also looks
  stale but the intended target is not determinable from the text). IAS, RMMG, the art. 53 CIVA limit, EURIBOR and the art. 151 table are parameters.
* Amounts are exact (milli-percent × cents); the statute rarely says how to round.
* Durations in art. 5 n.º 3 and 10 n.º 5 are in whole months; residence uses day numbers.
-/

namespace Law.IRS.Incidencia

/-! ## 1. Category A (arts. 2, 2-A) -/

/-- Taxable part of the meal allowance `s` against the legal limit `L`, scaled ×10:
cash: excess over `L`; vouchers: excess over `L` + 70 %.
Source: Lei 82-E/2014 [anexo] art. 2 n.º 3 b) 2) (vigor 2025-01-01) -/
def meal10 (s L : Int) (vouchers : Bool) : Int :=
  max 0 (10 * s - (if vouchers then 17 else 10) * L)

theorem meal_mono (s s' L : Int) (v : Bool) (h : s ≤ s') : meal10 s L v ≤ meal10 s' L v := by
  unfold meal10; split <;> omega

theorem meal_vouchers_le_cash (s L : Int) (hL : 0 ≤ L) : meal10 s L true ≤ meal10 s L false := by
  simp [meal10]; omega

/-- The voucher advantage is at most 70 % of the legal limit. -/
theorem meal_voucher_gain_le (s L : Int) (hL : 0 ≤ L) :
    meal10 s L false - meal10 s L true ≤ 7 * L := by
  simp [meal10]; omega

/-- Abono para falhas: taxable in the part exceeding 5 % of the fixed monthly pay `m` (×100).
Source: Lei 82-E/2014 [anexo] art. 2 n.º 3 c) (vigor 2025-01-01) -/
def falhas100 (a m : Int) : Int := max 0 (100 * a - 5 * m)

theorem falhas_zero_iff (a m : Int) : falhas100 a m = 0 ↔ 20 * a ≤ m := by
  unfold falhas100; omega

/-- Housing-loan exception: value ≤ 180 426,40 € and rate ≥ 70 % of the ECB rate (milli-%).
Source: Lei 82-E/2014 [anexo] art. 2 n.º 3 b) 5) (vigor 2025-01-01) -/
def loanExcepted (value rate ecb : Int) : Bool := value ≤ 18042640 && 100 * rate ≥ 70 * ecb

/-- Years "ou fração" of seniority from months.
Source: Lei 82-E/2014 [anexo] art. 2 n.º 4 b) (vigor 2025-01-01) -/
def yearsOrFraction (months : Nat) : Nat := (months + 11) / 12

/-- Taxable part of a termination payment `P` (cat. A, n.º 4 b)): excess over average monthly
regular pay `avg` × years-or-fraction, unless managers (n.º 4 a)), a new bond within 24 months
(n.º 4 b) in fine) or the exemption was used in the last 5 years (n.º 7). Simplification: for
managers the whole `P` is taxed, whereas n.º 4 a) taxes only the part corresponding to the
management functions.
Source: Lei 82-E/2014 [anexo] art. 2 n.º 4, n.º 7 (vigor 2025-01-01) -/
def severanceTaxable (P avg : Int) (months : Nat) (manager newBond24 used5y : Bool) : Int :=
  if manager || newBond24 || used5y then P else max 0 (P - avg * (yearsOrFraction months : Int))

/-- FINDING: one month beyond full years adds a whole average pay to the exempt amount. -/
theorem sev_fraction_step (k : Nat) :
    yearsOrFraction (12 * k + 1) = yearsOrFraction (12 * k) + 1 := by
  unfold yearsOrFraction; omega

theorem sev_antitone_seniority (P avg : Int) (m m' : Nat) (havg : 0 ≤ avg) (h : m ≤ m') :
    severanceTaxable P avg m' false false false ≤ severanceTaxable P avg m false false false := by
  have : yearsOrFraction m ≤ yearsOrFraction m' := by unfold yearsOrFraction; omega
  have h2 : avg * (yearsOrFraction m : Int) ≤ avg * (yearsOrFraction m' : Int) :=
    Int.mul_le_mul_of_nonneg_left (by exact_mod_cast this) havg
  simp [severanceTaxable]; omega

/-- The 24-month claw-back cliff: the new bond makes the exempt part taxable. -/
theorem sev_newbond_jump (P avg : Int) (m : Nat) :
    severanceTaxable P avg m false true false - severanceTaxable P avg m false false false
      = min P (avg * (yearsOrFraction m : Int)) := by
  simp [severanceTaxable]; omega

/-- Relocation exclusion (> 100 km): up to 10 % of annual pay `A`, capped at 4 200 €.
Source: Lei 82-E/2014 [anexo] art. 2-A n.º 1 f) (vigor 2018-01-01) -/
def relocExcluded (paid A km : Int) : Int :=
  if km > 100 then min paid (min (A / 10) 420000) else 0

theorem reloc_cap_binds_iff (A : Int) (hA : 0 ≤ A) : min (A / 10) 420000 = 420000 ↔ 4200000 ≤ A := by
  omega

/-- Once in each 3-year period. Source: Lei 82-E/2014 [anexo] art. 2-A n.º 5 (vigor 2018-01-01) -/
def relocAllowed (lastUse : Option Nat) (y : Nat) : Bool :=
  match lastUse with
  | none => true
  | some u => u + 3 ≤ y

theorem reloc_at_most_one_in_three (u y : Nat) (h : relocAllowed (some u) y = true) : u + 3 ≤ y := by
  simpa [relocAllowed] using h

/-! ## 2. Category B (arts. 3, 4) and art. 31 -/

/-- Art. 3 n.º 4: agricultural income excluded when receipts plus other englobed gross income do
not exceed 4,5 × IAS (`2·x ≤ 9·IAS`).
Source: Lei 82-E/2014 [anexo] art. 3 n.º 4 (vigor 2021-01-01) -/
def agrExcluded (receipts other ias : Int) : Bool := 2 * (receipts + other) ≤ 9 * ias

/-- Simplified-regime coefficients in thousandths.
Source: Lei 82-E/2014 [anexo] art. 31 n.º 1 a)–h) (vigor 2025-07-01) -/
inductive C31 | a | b | c | d | e | f | g | h
  deriving DecidableEq, Repr

def coef31 : C31 → Int
  | .a => 150 | .b => 750 | .c => 350 | .d => 950
  | .e => 300 | .f => 100 | .g => 1000 | .h => 500

theorem coef31_bounds (k : C31) : 100 ≤ coef31 k ∧ coef31 k ≤ 1000 := by
  cases k <;> simp [coef31]

/-- Taxable agricultural income (sales of products, art. 31 a)), ×1000, after the art. 3 n.º 4
exclusion. -/
def agrTaxable1000 (receipts other ias : Int) : Int :=
  if agrExcluded receipts other ias then 0 else coef31 .a * receipts

/-- FINDING: cliff at 4,5 IAS — one cent more makes ≥ 0,15 × 4,5 IAS taxable. -/
theorem agr_cliff (r ias : Int) (h1 : 2 * r ≤ 9 * ias) (h2 : 9 * ias < 2 * (r + 1)) :
    agrTaxable1000 r 0 ias = 0 ∧ agrTaxable1000 (r + 1) 0 ias = 150 * (r + 1) ∧
      2 * 150 * (r + 1) > 150 * 9 * ias := by
  simp [agrTaxable1000, agrExcluded, coef31]; omega

/-- Art. 3 n.º 10: recapture of depreciation in 4 equal fractions (year of transfer + 3).
Source: Lei 82-E/2014 [anexo] art. 3 n.º 10 (vigor 2021-01-01) -/
def recapture (D : Int) (i : Nat) : Int := if i < 4 then D / 4 else 0

theorem recapture_sum (D : Int) :
    D - 3 ≤ recapture D 0 + recapture D 1 + recapture D 2 + recapture D 3 ∧
    recapture D 0 + recapture D 1 + recapture D 2 + recapture D 3 ≤ D := by
  simp [recapture]; omega

/-- Art. 4 n.º 2: land exploitation is "manifestamente acessório" iff direct land costs < 25 %;
n.º 3: integrated if > 60 % of the products' value is used in the commercial activity.
Source: Lei 82-E/2014 [anexo] art. 4 n.º 2, n.º 3 (vigor 2023-01-01) -/
def landAccessory (land total : Int) : Bool := 4 * land < total
def integrated (used total : Int) : Bool := 5 * used > 3 * total

/-- An activity can be both "accessory land" (n.º 2) and "integrated" (n.º 3): the tests are
independent (concrete witness). -/
theorem accessory_and_integrated : landAccessory 10 100 = true ∧ integrated 70 100 = true := by decide

/-- Art. 76 n.º 2: without a return, cat. B is determined with coefficient 0,75, except for
the income of art. 31 n.º 1 d) or g), which keep their own coefficients.
Source: Lei 82-E/2014 [anexo] art. 76 n.º 2 (vigor 2024-01-01) -/
def coef76 (k : C31) : Int := if k = .d ∨ k = .g then coef31 k else 750

/-- FINDING: the default is exactly `max 0,75 coef31`. -/
theorem coef76_eq_max (k : C31) : coef76 k = max 750 (coef31 k) := by
  cases k <;> decide

/-- Coefficient-wise only (ignores the art. 31 n.º 13 add-on and n.º 10 reductions). -/
theorem coef76_ge (k : C31) : coef31 k ≤ coef76 k := by
  cases k <;> simp [coef76, coef31]

theorem coef76_exceptions_iff (k : C31) : (k = .d ∨ k = .g) ↔ 750 < coef31 k := by
  cases k <;> simp [coef31]

/-- Art. 31 n.º 10: in the start year and the next, the b), c), f) coefficients are reduced by
50 % and 25 % (unless cat. A/H income; n.º 11: not after a cessation < 5 years).
Source: Lei 82-E/2014 [anexo] art. 31 n.º 10, n.º 11 (vigor 2025-07-01) -/
def coef31Start (k : C31) (yearIdx : Nat) (eligible : Bool) : Int :=
  if eligible && (k = .b || k = .c || k = .f) then
    if yearIdx = 0 then coef31 k * 50 / 100
    else if yearIdx = 1 then coef31 k * 75 / 100 else coef31 k
  else coef31 k

theorem n10_le (k : C31) (i : Nat) (e : Bool) : coef31Start k i e ≤ coef31 k := by
  cases k <;> cases e <;> simp [coef31Start, coef31] <;> split <;> (try split) <;> omega

theorem n10_preserves_order (i : Nat) :
    coef31Start .c i true < coef31Start .b i true ∧ coef31Start .f i true < coef31Start .c i true := by
  simp [coef31Start, coef31]; split <;> (try split) <;> omega

/-- Art. 31 n.º 13: for b)/c) services, add the positive difference between 15 % of gross `G` and
the documented expenses `E`. Taxable ×1000.
Source: Lei 82-E/2014 [anexo] art. 31 n.º 13 (vigor 2025-07-01) -/
def n13Taxable (c G E : Int) : Int := c * G + max 0 (150 * G - 1000 * E)

theorem n13_bounds (c G E : Int) (hG : 0 ≤ G) (hE : 0 ≤ E) :
    c * G ≤ n13Taxable c G E ∧ n13Taxable c G E ≤ c * G + 150 * G := by
  unfold n13Taxable; omega

theorem n13_exact_iff (c G E : Int) : n13Taxable c G E = c * G ↔ 150 * G ≤ 1000 * E := by
  unfold n13Taxable; omega

theorem n13_antitone_E (c G E E' : Int) (h : E ≤ E') : n13Taxable c G E' ≤ n13Taxable c G E := by
  unfold n13Taxable; omega

/-- With coefficient b) (0,75) the effective coefficient is in [0,75, 0,90]; c): [0,35, 0,50]. -/
theorem n13_b_c_range (G E : Int) (hG : 0 ≤ G) (hE : 0 ≤ E) :
    750 * G ≤ n13Taxable (coef31 .b) G E ∧ n13Taxable (coef31 .b) G E ≤ 900 * G ∧
    350 * G ≤ n13Taxable (coef31 .c) G E ∧ n13Taxable (coef31 .c) G E ≤ 500 * G := by
  simp [n13Taxable, coef31]; omega

/-- Art. 31 n.º 2: social-security contributions exceeding 10 % of gross, up to the net income.
Source: Lei 82-E/2014 [anexo] art. 31 n.º 2 (vigor 2025-07-01) -/
def n2Deduction (net S G : Int) : Int := min (max 0 net) (max 0 (10 * S - G) / 10)

theorem n2_le_net (net S G : Int) : n2Deduction net S G ≤ max 0 net := by
  unfold n2Deduction; omega

/-- Art. 31 n.º 5/8: e) subsidies are spread in 5 equal fractions; on cessation in year `k` (1–5)
the remaining fractions go to the last year. Fraction units of 1/5. -/
def subsidyFractions (k : Nat) : Nat × Nat := (k - 1, 5 - (k - 1))

/-- Source: Lei 82-E/2014 [anexo] art. 31 n.º 5, n.º 8 (vigor 2025-07-01) -/
theorem subsidy_total (k : Nat) (h1 : 1 ≤ k) (h2 : k ≤ 5) :
    (subsidyFractions k).1 + (subsidyFractions k).2 = 5 := by
  simp [subsidyFractions]; omega

/-- Art. 31 n.º 6: unreinvested difference added, increased by 15 %. ×100.
Source: Lei 82-E/2014 [anexo] art. 31 n.º 6 (vigor 2025-07-01) -/
def n6Addition100 (diff : Int) : Int := 115 * diff

/-! ## 3. Category E — life insurance (art. 5 n.º 3) -/

/-- First-half premiums ≥ 35 % of all premiums.
Source: Lei 82-E/2014 [anexo] art. 5 n.º 3 (vigor 2023-01-01) -/
def firstHalfTest (firstHalf total : Int) : Bool := 100 * firstHalf ≥ 35 * total

/-- Excluded fifths by duration in months, literal reading: 1/5 strictly between 5 and 8 years;
3/5 "depois dos primeiros oito anos" read strictly.
Source: Lei 82-E/2014 [anexo] art. 5 n.º 3 a), b) (vigor 2023-01-01) -/
def exclStrict (m : Nat) : Nat := if 96 < m then 3 else if 60 < m ∧ m < 96 then 1 else 0

/-- Inclusive reading: the 3/5 applies once eight years are completed. -/
def exclIncl (m : Nat) : Nat := if 96 ≤ m then 3 else if 60 < m then 1 else 0

/-- FINDING: the strict reading drops to 0 at exactly 8 years. -/
theorem insurance_strict_not_mono : exclStrict 95 = 1 ∧ exclStrict 96 = 0 ∧ exclStrict 97 = 3 := by
  decide

theorem insurance_incl_mono (m m' : Nat) (h : m ≤ m') : exclIncl m ≤ exclIncl m' := by
  unfold exclIncl; split <;> split <;> (try split) <;> (try split) <;> omega

theorem insurance_readings_agree (m : Nat) (h : m ≠ 96) : exclStrict m = exclIncl m := by
  unfold exclStrict exclIncl; split <;> split <;> (try split) <;> (try split) <;> omega

/-- Taxable fifths never exceed the income and never go below 2/5. -/
theorem insurance_taxable_bounds (m : Nat) : 2 ≤ 5 - exclIncl m ∧ exclIncl m ≤ 3 := by
  unfold exclIncl; split <;> (try split) <;> omega

/-! ## 4. Mais-valias (art. 10 with art. 43) -/

/-- Partial reinvestment (art. 10 n.º 12) composed with the 50 % inclusion (art. 43 n.º 2 b)):
gain `G`, reinvestment base `B` = realisation − loan (n.º 5 a)), reinvested `R`.
Result scaled by `100 · B`.
Source: Lei 82-E/2014 [anexo] art. 10 n.º 5 a), n.º 12 (vigor 2026-05-25);
art. 43 n.º 2 b) (vigor 2026-05-25) -/
def reinvestTaxable (G B R : Int) : Int := 50 * (G * (B - min (max 0 R) B))

/-- Excluded part first then 50 %, or 50 % then exclusion: same result. -/
theorem reinvest_incl_formula (G B R : Int) :
    reinvestTaxable G B R = (50 * G) * (B - min (max 0 R) B) := by
  unfold reinvestTaxable; rw [Int.mul_assoc]

theorem reinvest_antitone (G B R R' : Int) (hG : 0 ≤ G) (h : R ≤ R') :
    reinvestTaxable G B R' ≤ reinvestTaxable G B R := by
  unfold reinvestTaxable
  have : B - min (max 0 R') B ≤ B - min (max 0 R) B := by omega
  have := Int.mul_le_mul_of_nonneg_left this hG
  omega

theorem reinvest_zero_iff (G B R : Int) (hG : 0 < G) :
    reinvestTaxable G B R = 0 ↔ B ≤ max 0 R := by
  unfold reinvestTaxable
  constructor
  · intro h
    have h1 : G * (B - min (max 0 R) B) = 0 := by omega
    rcases Int.mul_eq_zero.mp h1 with h2 | h2 <;> omega
  · intro h; have : B - min (max 0 R) B = 0 := by omega
    rw [this]; simp

theorem reinvest_none (G B : Int) (hB : 0 ≤ B) : reinvestTaxable G B 0 = 50 * G * B := by
  unfold reinvestTaxable
  have : B - min (max 0 0) B = B := by omega
  rw [this, Int.mul_assoc]

/-- Reinvestment window: from 24 months before to 36 months after the realisation (month index).
Source: Lei 82-E/2014 [anexo] art. 10 n.º 5 b) (vigor 2026-05-25) -/
def inWindow (realMonth reinvMonth : Int) : Bool := realMonth - 24 ≤ reinvMonth && reinvMonth ≤ realMonth + 36

/-- Art. 57 n.º 4 a): the investments are indicated in the declaration of the realisation year and
of the three following years. For month index `12·y + (m-1)`, the last month of the window lies in
year ≤ y + 3, so the four declarations always cover the whole window. -/
theorem window_covered_by_57 (y m r : Int) (hm : 0 ≤ m ∧ m < 12) (h : inWindow (12 * y + m) r = true)
    (hr : 12 * y + m ≤ r) : r / 12 ≤ y + 3 := by
  simp [inWindow] at h; omega

/-- Art. 10 n.º 10 d): annual instalments ≤ 7,5 % of the invested value, for ≥ 10 years — ten
maximal instalments return at most 75 % of the capital.
Source: Lei 82-E/2014 [anexo] art. 10 n.º 10 d) (vigor 2026-05-25) -/
theorem annuity_ten_years (I p : Int) (h : 1000 * p ≤ 75 * I) : 10 * (1000 * p) ≤ 750 * I := by omega

/-- Crypto lots: (acquisition day, quantity). -/
abbrev Lot := Nat × Nat

/-- Crypto held ≥ 365 days is excluded.
Source: Lei 82-E/2014 [anexo] art. 10 n.º 22 (vigor 2026-05-25) -/
def isOld (sale acq : Nat) : Bool := acq + 365 ≤ sale

/-- Units of a FIFO sale of `q` units that are excluded (held ≥ 365 days).
Source: Lei 82-E/2014 [anexo] art. 43 n.º 8 g) (vigor 2026-05-25); art. 10 n.º 22
(vigor 2026-05-25) -/
def fifoExempt (sale : Nat) : Nat → List Lot → Nat
  | _, [] => 0
  | q, (a, n) :: rest =>
    let t := min q n
    (if isOld sale a then t else 0) + fifoExempt sale (q - t) rest

/-- Old stock available. -/
def oldQty (sale : Nat) : List Lot → Nat
  | [] => 0
  | (a, n) :: rest => (if isOld sale a then n else 0) + oldQty sale rest

def SortedAcq : List Lot → Prop
  | [] => True
  | (a, _) :: rest => (∀ l ∈ rest, a ≤ l.1) ∧ SortedAcq rest

theorem fifo_none_old (sale : Nat) : ∀ (lots : List Lot) (q : Nat),
    (∀ l ∈ lots, isOld sale l.1 = false) → fifoExempt sale q lots = 0 ∧ oldQty sale lots = 0
  | [], _, _ => by simp [fifoExempt, oldQty]
  | (a, n) :: rest, q, h => by
    have ha := h (a, n) (by simp)
    have ih := fifo_none_old sale rest (q - min q n) (fun l hl => h l (by simp [hl]))
    simp only at ha
    simp [fifoExempt, oldQty, ha, ih]

/-- FINDING: FIFO excludes `min q (old stock)` units — the maximum possible. -/
theorem fifo_exempt_eq (sale : Nat) : ∀ (lots : List Lot) (q : Nat),
    SortedAcq lots → fifoExempt sale q lots = min q (oldQty sale lots)
  | [], q, _ => by simp [fifoExempt, oldQty]
  | (a, n) :: rest, q, ⟨hs, hrest⟩ => by
    by_cases ho : isOld sale a = true
    · have ih := fifo_exempt_eq sale rest (q - min q n) hrest
      simp only [fifoExempt, oldQty, ho, if_true]
      rw [ih]; omega
    · have hnot : ∀ l ∈ rest, isOld sale l.1 = false := by
        intro l hl
        have := hs l hl
        simp [isOld] at ho ⊢; omega
      have := fifo_none_old sale rest (q - min q n) hnot
      simp only [fifoExempt, oldQty]
      simp [ho, this.1, this.2]

/-- Exit valuation of crypto on loss of residence: market value minus acquisition value and costs.
Source: Lei 82-E/2014 [anexo] art. 43 n.º 12 (vigor 2026-05-25); art. 10 n.º 25 (vigor 2026-05-25) -/
def exitGain (market acq costs : Int) : Int := max 0 (market - (acq + costs))

theorem exitGain_mono (m m' a c : Int) (h : m ≤ m') : exitGain m a c ≤ exitGain m' a c := by
  unfold exitGain; omega

/-- Art. 10-A n.º 3 c), n.º 8: five equal annual fractions, payable by end of August of the
declaration year and each of the four following years.
Source: Lei 82-E/2014 [anexo] art. 10-A n.º 3 c), n.º 8 (vigor 1900-01-01) -/
def exitInstalmentYears (declYear : Nat) : List Nat := (List.range 5).map (declYear + ·)

theorem exit_instalments_five (y : Nat) :
    (exitInstalmentYears y).length = 5 ∧ (exitInstalmentYears y).head? = some y ∧
    (exitInstalmentYears y).getLast? = some (y + 4) := by
  simp [exitInstalmentYears, List.range_succ]

/-! ### Cross-reference check (art. 10 renumbering) -/

/-- Subject matter of the current numbers of art. 10 (vigor 2026-05-25). -/
inductive Subj | hppReinvest | hppExclusions | rentReinvest | rentExclusions | rentTiming
  | retireReinvest | retireBreach | proportional | shareExchange | merger | catBRealEstate
  | cryptoDef | cryptoNFT | crypto365 | cryptoSwap | exceptional | other
  deriving DecidableEq, Repr

/-- Source: Lei 82-E/2014 [anexo] art. 10 (vigor 2026-05-25) -/
def art10Subj : Nat → Subj
  | 5 => .hppReinvest | 6 => .hppExclusions | 7 => .rentReinvest | 8 => .rentExclusions
  | 9 => .rentTiming | 10 => .retireReinvest | 11 => .retireBreach | 12 => .proportional
  | 13 => .shareExchange | 14 => .merger | 19 => .catBRealEstate | 20 => .cryptoDef
  | 21 => .cryptoNFT | 22 => .crypto365 | 23 => .cryptoSwap | 26 => .exceptional
  | _ => .other

/-- Citations into art. 10 with the subject the citing text requires:
art. 10 n.º 5 e) "circunstâncias excecionais, nos termos do n.º 23";
art. 10 n.º 15 / 16 "n.os 10 e 11" (taxation of "sócios", IRC arts. 73/74);
art. 10-A n.º 1 "n.os 8 e 9 do artigo anterior" (permuta de ações, fusão, cisão).
Source: Lei 82-E/2014 [anexo] art. 10 n.º 5 e), 15, 16 (vigor 2026-05-25); art. 10-A n.º 1
(vigor 1900-01-01) -/
def citations : List (String × Nat × Subj) :=
  [("10.5e", 23, .exceptional), ("10.15", 10, .shareExchange), ("10.15", 11, .merger),
   ("10.16", 10, .shareExchange), ("10.16", 11, .merger),
   ("10-A.1", 8, .shareExchange), ("10-A.1", 9, .merger), ("57.4", 5, .hppReinvest),
   ("10.27", 5, .hppReinvest), ("92.3b", 5, .hppReinvest), ("92.3a", 6, .hppExclusions)]

/-- Number of alíneas in art. 60 n.º 1 (it has none), cited as "alínea a)" by 17-A n.º 6 and
"alínea b)" by 10-A n.º 6. Source: Lei 82-E/2014 [anexo] art. 60 n.º 1 (vigor 2022-06-28) -/
def art60n1Alineas : Nat := 0

/-- FINDING: exactly these citations land on the wrong subject. -/
theorem stale_refs :
    (citations.filter (fun c => art10Subj c.2.1 != c.2.2)).map (fun c => (c.1, c.2.1)) =
      [("10.5e", 23), ("10.15", 10), ("10.15", 11), ("10.16", 10), ("10.16", 11),
       ("10-A.1", 8), ("10-A.1", 9)] ∧
    art10Subj 26 = .exceptional ∧ art10Subj 13 = .shareExchange ∧ art10Subj 14 = .merger ∧
    ¬ (1 ≤ art60n1Alineas) := by decide

/-! ## 5. Residence (arts. 16, 17, 17-A, 99-B) -/

/-- Days of a stay `[a, b)` inside the window `[s, e)` (each day with an overnight stay counts).
Source: Lei 82-E/2014 [anexo] art. 16 n.º 2 (vigor 2024-01-01) -/
def overlap (a b s e : Int) : Int := max 0 (min b e - max a s)

/-- Art. 16 n.º 1 a): > 183 days in some window of `L` days ("12 meses") starting or ending in the
year `[y0, y0+len)`.
Source: Lei 82-E/2014 [anexo] art. 16 n.º 1 a) (vigor 2024-01-01) -/
def Resident16a (a b y0 len L : Int) : Prop :=
  ∃ s, ((y0 ≤ s ∧ s < y0 + len) ∨ (y0 ≤ s + L - 1 ∧ s + L - 1 < y0 + len)) ∧ overlap a b s (s + L) > 183

/-- More than 183 days inside the calendar year suffices (window starting on 1 January). -/
theorem calendar_year_suffices (a b y0 len L : Int) (hlen : 0 < len) (hL : len ≤ L)
    (h : overlap a b y0 (y0 + len) > 183) : Resident16a a b y0 len L :=
  ⟨y0, Or.inl ⟨Int.le_refl _, by omega⟩, by unfold overlap at *; omega⟩

/-- FINDING: a single stay of 184..L days makes the person resident in every year it touches. -/
theorem stay_resident_every_year_touched (a b y0 len L : Int) (hst : 184 ≤ b - a) (hL : b - a ≤ L)
    (hlen : 184 ≤ len) (htouch1 : a < y0 + len) (htouch2 : y0 < b) : Resident16a a b y0 len L := by
  by_cases h1 : y0 ≤ a
  · exact ⟨a, Or.inl ⟨h1, htouch1⟩, by unfold overlap; omega⟩
  · by_cases h2 : b ≤ y0 + len
    · exact ⟨b - L, Or.inr ⟨by omega, by omega⟩, by unfold overlap; omega⟩
    · exact ⟨y0, Or.inl ⟨Int.le_refl _, by omega⟩, by unfold overlap; omega⟩

/-- Arrival on 31 December (day 364 of a 365-day year starting at 0), staying 184 days: resident
in that year although present a single day in it. -/
theorem dec31_arrival_resident :
    overlap 364 548 0 365 = 1 ∧ Resident16a 364 548 0 365 365 :=
  ⟨by decide, stay_resident_every_year_touched 364 548 0 365 365 (by decide) (by decide) (by decide)
    (by decide) (by decide)⟩

/-- Art. 16 n.º 3: residence starts on the first day of presence, or on 1 January if resident
on any day of the previous year.
Source: Lei 82-E/2014 [anexo] art. 16 n.º 3 (vigor 2024-01-01) -/
def residenceStart (prevResident : Bool) (firstDay y0 : Int) : Int :=
  if prevResident then y0 else max y0 firstDay

/-- Whole-year residence in the year of departure.
Source: Lei 82-E/2014 [anexo] art. 16 n.º 14, n.º 15, n.º 16 (vigor 2024-01-01) -/
def wholeYearOnDeparture (daysInYear : Nat) (incomeAfter : Bool) (foreignRate ptRate : Int)
    (euEea : Bool) (returnsNextYear : Bool) : Bool :=
  returnsNextYear ||
    (decide (183 < daysInYear) && incomeAfter &&
      !(euEea || decide (100 * foreignRate ≥ 60 * ptRate)))

/-- Source: Lei 82-E/2014 [anexo] art. 16 n.º 14, n.º 15, n.º 16 (vigor 2024-01-01).
n.º 16 under reading "the year of re-acquisition" adds nothing to n.º 3 (start is already
1 January); so n.º 16 must concern the year of loss. -/
theorem n16_reacquisition_year_redundant (firstDay y0 : Int) : residenceStart true firstDay y0 = y0 := by
  simp [residenceStart]

theorem n15b_threshold (f p : Int) (h : 100 * f ≥ 60 * p) (dy : Nat) (inc : Bool) :
    wholeYearOnDeparture dy inc f p false false = false := by
  simp [wholeYearOnDeparture, h]

/-- Art. 17 n.º 1: resident in an autonomous region if > 183 days there.
Source: Lei 82-E/2014 [anexo] art. 17 n.º 1 (vigor 1900-01-01) -/
def regionResident (days : Nat) : Bool := 183 < days

/-- At most one region can satisfy art. 17 n.º 1 in a year of ≤ 366 days. -/
theorem region_unique (d1 d2 : Nat) (h : d1 + d2 ≤ 366) :
    ¬ (regionResident d1 = true ∧ regionResident d2 = true) := by
  simp [regionResident]; omega

/-- Art. 17 n.º 3: "maior parte da base tributável", majority reading over three places. -/
def majority (x total : Int) : Bool := 2 * x > total

/-- Under the majority reading the principal centre may not exist (40/30/30). Source:
Lei 82-E/2014 [anexo] art. 17 n.º 3 (vigor 1900-01-01) -/
theorem majority_may_fail : majority 40 100 = false ∧ majority 30 100 = false := by decide

/-- Art. 17-A n.º 1 / n.º 2 b): at least 90 % of world income obtained in Portugal.
Source: Lei 82-E/2014 [anexo] art. 17-A n.º 1, n.º 2 b) (vigor 1900-01-01) -/
def ue90 (pt world : Int) : Bool := 10 * pt ≥ 9 * world

theorem ue90_both_implies_household (p1 w1 p2 w2 : Int) (h1 : ue90 p1 w1 = true) (h2 : ue90 p2 w2 = true) :
    ue90 (p1 + p2) (w1 + w2) = true := by
  simp [ue90] at *; omega

theorem ue90_household_not_individual :
    ue90 (100 + 50) (100 + 60) = true ∧ ue90 50 60 = false := by decide

/-- Art. 99-B n.º 4: "casado, único titular" if one spouse earns ≥ 95 % of the englobed income.
Source: Lei 82-E/2014 [anexo] art. 99-B n.º 4 (vigor 2017-01-01) -/
def unicoTitular (a b : Int) : Bool := 100 * a ≥ 95 * (a + b)

theorem unico_titular_iff (a b : Int) : unicoTitular a b = true ↔ 19 * b ≤ a := by
  simp [unicoTitular]; omega

/-! ## 6. Losses (art. 55) -/

/-- Carry-forward periods in years. Source: Lei 82-E/2014 [anexo] art. 55 n.º 1 a)–d)
(vigor 2024-01-01) -/
inductive LossCat | B | F | re43 | ops10
  deriving DecidableEq, Repr

def carryYears : LossCat → Nat
  | .B => 12 | .F => 6 | .re43 => 5 | .ops10 => 5

def usable (c : LossCat) (lossYear t : Nat) : Bool := lossYear < t && t ≤ lossYear + carryYears c

/-- Deduct a loss `L` from successive positive results of the same category, within the window;
returns taxable results. Source: Lei 82-E/2014 [anexo] art. 55 n.º 1 (vigor 2024-01-01) -/
def carry : Nat → List Nat → List Nat
  | _, [] => []
  | L, p :: ps => (p - min L p) :: carry (L - min L p) ps

def sumN : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumN xs

theorem carry_length (L : Nat) : ∀ ps, (carry L ps).length = ps.length
  | [] => rfl
  | _ :: ps => by simp [carry, carry_length _ ps]

/-- Total deducted never exceeds the loss, and results stay ≥ 0 (ℕ); deduction is the minimum
of the loss and the sum of positives. -/
theorem carry_deducted (L : Nat) : ∀ ps, sumN ps - sumN (carry L ps) = min L (sumN ps) ∧
    sumN (carry L ps) ≤ sumN ps
  | [] => by simp [carry, sumN]
  | p :: ps => by
    have ih := carry_deducted (L - min L p) ps
    simp only [carry, sumN]; omega

/-! ## 7. Rates (arts. 71, 73) and art. 68 re-stated -/

/-- Art. 68 n.º 1 column A, marginal form (rate milli-% × cents).
Source: Lei 82-E/2014 [anexo] art. 68 n.º 1 (vigor 2026-11-05) -/
def tax68 (x : Int) : Int :=
  12200 * max 0 x + 3000 * max 0 (x - 834200) + 5500 * max 0 (x - 1258700)
  + 2900 * max 0 (x - 1783800) + 7000 * max 0 (x - 2308900) + 4000 * max 0 (x - 2939700)
  + 8500 * max 0 (x - 4309000) + 1500 * max 0 (x - 4656600) + 3400 * max 0 (x - 8663400)

/-- Liberatory rates (milli-%). Source: Lei 82-E/2014 [anexo] art. 71 n.º 1, 4, 17
(vigor 2025-01-01) -/
def lib71Resident : Int := 28000
def lib71NonResident : Int := 25000
def lib71Opaque : Int := 35000

/-- Art. 71 n.º 9–10: englobing 28 %-income `G` with other income `X`; the 28 % withheld becomes a
payment on account. Settlement = additional tax − withheld (positive: pay more).
Source: Lei 82-E/2014 [anexo] art. 71 n.º 9, n.º 10 (vigor 2025-01-01) -/
def englobSettlement (X G : Int) : Int := tax68 (X + G) - tax68 X - lib71Resident * G

theorem englobar71_pays_low (X G : Int) (hX : 0 ≤ X) (hG : 0 ≤ G) (h : X + G ≤ 2308900) :
    tax68 (X + G) - tax68 X ≤ 23600 * G ∧ englobSettlement X G ≤ -4400 * G := by
  simp only [englobSettlement, lib71Resident, tax68]; omega

theorem englobar71_never_high (X G : Int) (hX : 2308900 ≤ X) (hG : 0 ≤ G) :
    tax68 (X + G) - tax68 X ≥ 30600 * G ∧ englobSettlement X G ≥ 2600 * G := by
  simp only [englobSettlement, lib71Resident, tax68]; omega

/-- Art. 71 n.º 5: non-resident monthly cat. A/B from a single entity: no withholding up to the
RMMG, 25 % on the excess. ×1 (milli-% × cents).
Source: Lei 82-E/2014 [anexo] art. 71 n.º 5 (vigor 2025-01-01) -/
def nr71n5 (x rmmg : Int) : Int := lib71NonResident * max 0 (x - rmmg)

theorem nr71n5_below_flat (x rmmg : Int) (hx : 0 ≤ x) (hr : 0 ≤ rmmg) :
    nr71n5 x rmmg ≤ lib71NonResident * x := by
  simp only [nr71n5, lib71NonResident]; omega

theorem nr71n5_lipschitz (x y rmmg : Int) (h : x ≤ y) :
    0 ≤ nr71n5 y rmmg - nr71n5 x rmmg ∧ nr71n5 y rmmg - nr71n5 x rmmg ≤ 25000 * (y - x) := by
  simp only [nr71n5, lib71NonResident]; omega

/-- Overtime: the RMMG limit applies separately to the first 100 hours.
Source: Lei 82-E/2014 [anexo] art. 71 n.º 7 (vigor 2025-01-01) -/
def nr71n7 (otFirst100 otRest rmmg : Int) : Int :=
  lib71NonResident * max 0 (otFirst100 - rmmg) + lib71NonResident * max 0 otRest

/-- The autonomous allowance never yields more withholding than merging the first 100 hours of
overtime `a` into the monthly pay `x` (it can give up to a second RMMG of allowance).
Source: Lei 82-E/2014 [anexo] art. 71 n.º 7 (vigor 2025-01-01) -/
theorem nr71n7_autonomous_le_merged (x a r rmmg : Int) (hx : 0 ≤ x) (ha : 0 ≤ a) (hm : 0 ≤ rmmg)
    (hr : 0 ≤ r) :
    nr71n5 x rmmg + nr71n7 a r rmmg ≤ nr71n5 (x + a) rmmg + lib71NonResident * r ∧
    nr71n5 rmmg rmmg + nr71n7 rmmg 0 rmmg = 0 := by
  simp only [nr71n7, nr71n5, lib71NonResident]; omega

/-- Autonomous taxation of vehicle charges (milli-%).
Source: Lei 82-E/2014 [anexo] art. 73 n.º 2, n.º 10, n.º 11 (vigor 2025-01-01) -/
inductive Fuel | std | phev | lpg | electric
  deriving DecidableEq, Repr

def rate73 (cost : Int) : Fuel → Int
  | .electric => 0
  | .std => if cost < 3000000 then 10000 else 20000
  | .phev => if cost < 3000000 then 5000 else 10000
  | .lpg => if cost < 3000000 then 7500 else 15000

theorem aut73_phev_half (cost : Int) : 2 * rate73 cost .phev = rate73 cost .std := by
  simp [rate73]; split <;> omega

theorem aut73_lpg_three_quarters (cost : Int) : 4 * rate73 cost .lpg = 3 * rate73 cost .std := by
  simp [rate73]; split <;> omega

theorem aut73_order (cost : Int) :
    rate73 cost .electric ≤ rate73 cost .phev ∧ rate73 cost .phev ≤ rate73 cost .lpg ∧
    rate73 cost .lpg ≤ rate73 cost .std := by
  simp [rate73]; split <;> omega

/-- FINDING: one cent of acquisition cost at 30 000 € doubles the tax on all charges `C`. -/
theorem aut73_cliff (C : Int) (f : Fuel) :
    rate73 3000000 f * C = 2 * (rate73 2999999 f * C) := by
  cases f <;> simp [rate73] <;> omega

/-- Art. 73 n.º 1 / n.º 6 / n.º 7: 50 %, 35 %, 5 %. Source: Lei 82-E/2014 [anexo] art. 73 n.º 1,
n.º 6, n.º 7 (vigor 2025-01-01) -/
def rate73Undocumented : Int := 50000
def rate73Haven : Int := 35000
def rate73Allowances : Int := 5000

/-! ## 8. Withholding (arts. 99-C, 99-D, 100, 101, 101-B, 101-D) and payments on account -/

/-- Art. 101 n.º 1 rates (milli-%). Source: Lei 82-E/2014 [anexo] art. 101 n.º 1 a)–f)
(vigor 2026-05-25) -/
inductive W101 | a | b | c | d | e | f
  deriving DecidableEq, Repr

def rate101 : W101 → Int
  | .a => 16500 | .b => 23000 | .c => 11500 | .d => 20000 | .e => 25000 | .f => 10000

/-- Art. 101-D: base reduced to 50 % (n.º 1) or 25 % (n.º 3). Effective rate ×100.
Source: Lei 82-E/2014 [anexo] art. 101-D n.º 1, n.º 3 (vigor 1900-01-01) -/
def eff101D (k : W101) (basePct : Int) : Int := rate101 k * basePct

theorem eff101D_b50_eq_c : eff101D .b 50 = rate101 .c * 100 := by decide

theorem eff101D_bounded (k : W101) (p : Int) (hp : 0 ≤ p ∧ p ≤ 100) :
    eff101D k p ≤ 25000 * 100 := by
  cases k <;> simp [eff101D, rate101] <;> omega

/-- Art. 101-B n.º 1 d): no withholding if the retention is < 25 €. Withheld amount in units of
10⁻⁵ cent: `r·x`, threshold `2500 · 100000`.
Source: Lei 82-E/2014 [anexo] art. 101-B n.º 1 d) (vigor 2025-07-01) -/
def withheld (r x : Int) : Int := if r * x < 2500 * 100000 then 0 else r * x

/-- FINDING: the withheld amount is either 0 or at least 25 €. -/
theorem withheld_zero_or_ge25 (r x : Int) : withheld r x = 0 ∨ withheld r x ≥ 2500 * 100000 := by
  unfold withheld; split <;> omega

theorem withheld_F_threshold (x : Int) : withheld (rate101 .e) x = 0 ↔ x < 10000 := by
  simp [withheld, rate101]; omega

/-- Art. 99-C n.º 9 / 99-D n.º 7: arrears of `R` over `m` months are withheld at the rate of `R/m`.
For any monotone rate function, spreading never increases the withholding. -/
theorem arrears_spread_le (f : Int → Int) (hf : ∀ x y, x ≤ y → f x ≤ f y) (R m : Int)
    (hR : 0 ≤ R) : f (R / m) * R ≤ f R * R := by
  exact Int.mul_le_mul_of_nonneg_right (hf _ _ (Int.ediv_le_self m hR)) hR

/-- Source: Lei 82-E/2014 [anexo] art. 99-C n.º 8 (vigor 2025-01-01): overtime at 50 % of the
monthly rate. -/
def overtimeRate (monthly : Int) : Int := monthly / 2

theorem overtime_le (r : Int) (hr : 0 ≤ r) : overtimeRate r ≤ r := by unfold overtimeRate; omega

/-- Source: Lei 82-E/2014 [anexo] art. 100 n.º 3 (vigor 1900-01-01): 5 269 € threshold. -/
def art100Limit : Int := 526900

/-- Payments on account (art. 102 n.º 2), reading P: total = 65 % × (T − R), where `T = C·RLB/RLT`.
Units: 1/100 cent. Source: Lei 82-E/2014 [anexo] art. 102 n.º 2 (vigor 2025-01-01) -/
def poaP (T R : Int) : Int := max 0 (65 * (T - R))
/-- Reading Q: 65 % × T − R. Source: Lei 82-E/2014 [anexo] art. 102 n.º 2 (vigor 2025-01-01) -/
def poaQ (T R : Int) : Int := max 0 (65 * T - 100 * R)

theorem poa_readings_gap (T R : Int) (h : R ≤ T) (hq : 100 * R ≤ 65 * T) :
    poaP T R - poaQ T R = 35 * R := by
  simp [poaP, poaQ]; omega

theorem poaQ_le_P (T R : Int) (hR : 0 ≤ R) : poaQ T R ≤ poaP T R := by
  simp [poaP, poaQ]; omega

/-- Both readings: payments + withholding ≤ expected tax when R ≤ T (n.º 4 a) consistency). -/
theorem poa_P_coherent (T R : Int) (hR : 0 ≤ R) (h : R ≤ T) :
    poaP T R + 100 * R ≤ 100 * T ∧ poaQ T R + 100 * R ≤ 100 * T := by
  simp [poaP, poaQ]; omega

/-- Each of the 3 payments rounded up to euros (n.º 3): euros = ⌈A / 30000⌉ (A in 1/100 cent).
Source: Lei 82-E/2014 [anexo] art. 102 n.º 3 (vigor 2025-01-01) -/
def poaEach (A : Int) : Int := (A + 29999) / 30000

/-- The three rounded payments exceed the 65 % target `A` by less than 3 € (= 30 000 units of
1/100 cent). -/
theorem poa_rounding_bounds (A : Int) :
    A ≤ 3 * poaEach A * 10000 ∧ 3 * poaEach A * 10000 < A + 3 * 10000 := by
  unfold poaEach; omega

/-- Not exigible if below 50 €. Source: Lei 82-E/2014 [anexo] art. 102 n.º 3 (vigor 2025-01-01) -/
def poaExigible (A : Int) : Bool := 50 ≤ poaEach A

/-- Art. 102 n.º 6: compensatory interest if the shortfall exceeds 20 % of the normal amount.
Source: Lei 82-E/2014 [anexo] art. 102 n.º 6 (vigor 2025-01-01) -/
def poaInterest (shortfall normal : Int) : Bool := 100 * shortfall > 20 * normal

/-- Reading A: month in credit = first `k` with `k·P/12 > k·T/12`.
Source: Lei 82-E/2014 [anexo] art. 102-A n.º 2 (vigor 1900-01-01) -/
def inCreditA (P T : Int) (k : Nat) : Bool := (k : Int) * P > (k : Int) * T

/-- FINDING: under reading A the month is always January (k = 1) whenever P > T.
Source: Lei 82-E/2014 [anexo] art. 102-A n.º 1, n.º 2 (vigor 1900-01-01) -/
theorem credit_month_readingA_trivial (P T : Int) (k : Nat) (hk : 1 ≤ k) :
    inCreditA P T k = inCreditA P T 1 := by
  simp only [inCreditA, decide_eq_decide]
  constructor
  · intro h
    rcases Int.lt_or_le T P with h' | h'
    · omega
    · have : (k : Int) * P ≤ (k : Int) * T := Int.mul_le_mul_of_nonneg_left h' (by omega)
      omega
  · intro h; have : 0 < (k : Int) := by omega
    exact Int.mul_lt_mul_of_pos_left (by omega) this

/-- Reading B: first month `k` in which cumulative payments `k·P/12` exceed the annual tax `T`. -/
def creditMonthB (P T : Int) : Nat := ((12 * T) / P).toNat + 1

theorem credit_month_readingB_spec (P T : Int) (hT : 0 ≤ T) (hP : T < P) :
    let k := creditMonthB P T
    1 ≤ k ∧ k ≤ 12 ∧ (k : Int) * P > 12 * T ∧ ((k : Int) - 1) * P ≤ 12 * T := by
  intro k
  have hP0 : 0 < P := by omega
  have q0 : 0 ≤ (12 * T) / P := Int.ediv_nonneg (by omega) (by omega)
  have hk : (k : Int) = (12 * T) / P + 1 := by simp [k, creditMonthB]; omega
  have h1 := Int.emod_add_ediv (12 * T) P
  have h2 := Int.emod_nonneg (12 * T) (by omega : P ≠ 0)
  have h3 := Int.emod_lt_of_pos (12 * T) hP0
  have hq : (12 * T) / P < 12 := by
    rw [Int.ediv_lt_iff_lt_mul hP0]; have : 12 * T < 12 * P := by omega
    omega
  refine ⟨by omega, by omega, ?_, ?_⟩
  · rw [hk, Int.add_mul, Int.one_mul, Int.mul_comm]; omega
  · rw [hk]; simp; rw [Int.mul_comm]; omega

/-! ## 9. Deadlines -/

section Deadlines
open Law.Date

/-- Annual return window, year `y` (= year after income). Source: Lei 82-E/2014 [anexo] art. 60
n.º 1 (vigor 2022-06-28) -/
def filingStart (y : Nat) : Date := ⟨y, 4, 1⟩
def filingEnd (y : Nat) : Date := ⟨y, 6, 30⟩
/-- Source: Lei 82-E/2014 [anexo] art. 60 n.º 3 (vigor 2022-06-28) -/
def filingExtended (y : Nat) : Date := ⟨y, 12, 31⟩
/-- Source: Lei 82-E/2014 [anexo] art. 77 n.º 1 a), c) (vigor 2016-03-31) -/
def liq77a (y : Nat) : Date := ⟨y, 7, 31⟩
def liq77c (y : Nat) : Date := ⟨y, 11, 30⟩
/-- Source: Lei 82-E/2014 [anexo] art. 97 n.º 1 a) (vigor 1900-01-01) -/
def pay97a (y : Nat) : Date := ⟨y, 8, 31⟩
/-- Payments on account of year `y`'s tax. Source: Lei 82-E/2014 [anexo] art. 102 n.º 1
(vigor 2025-01-01) -/
def poaDates (y : Nat) : List Date := [⟨y, 7, 20⟩, ⟨y, 9, 20⟩, ⟨y, 12, 20⟩]
/-- Source: Lei 82-E/2014 [anexo] art. 102 n.º 6 (vigor 2025-01-01) -/
def poaN6Limit (y : Nat) : Date := ⟨y, 5, 31⟩

theorem filing_chain (y : Nat) :
    filingStart y < filingEnd y ∧ filingEnd y < liq77a y ∧ liq77a y < pay97a y ∧
    pay97a y < liq77c y := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (show Date.key _ < Date.key _) <;>
    simp [Date.key, filingStart, filingEnd, liq77a, pay97a, liq77c]

/-- FINDING: the 30-day grace of art. 76 n.º 1 a) ends exactly one day before art. 77 a).
Source: Lei 82-E/2014 [anexo] art. 76 n.º 1 a) (vigor 2024-01-01) -/
theorem grace76_to_liq77 (y : Nat) :
    (filingEnd y).toDays + 30 = Date.toDays ⟨y, 7, 30⟩ ∧
    (liq77a y).toDays = Date.toDays ⟨y, 7, 30⟩ + 1 := by
  simp [filingEnd, liq77a, Date.toDays]

/-- FINDING: the art. 60 n.º 3 extension ends after the liquidation and payment deadlines. -/
theorem ext60_after_liquidation (y : Nat) :
    liq77a y < filingExtended y ∧ pay97a y < filingExtended y ∧ liq77c y < filingExtended y := by
  refine ⟨?_, ?_, ?_⟩ <;> (show Date.key _ < Date.key _) <;>
    simp [Date.key, filingExtended, liq77a, pay97a, liq77c]

/-- FINDING: the first payment on account of year `y` precedes the deadline for liquidating
year `y − 1` (due by 31 July of `y`), by 11 days. -/
theorem poa_first_before_liq_last_year (y : Nat) :
    (poaDates y).head? = some ⟨y, 7, 20⟩ ∧ Date.toDays ⟨y, 7, 20⟩ + 11 = (liq77a y).toDays := by
  simp [poaDates, liq77a, Date.toDays]

/-- The penultimate year (y−2) liquidated within art. 77 a) or c) (in year y−1) is always before
the n.º 6 limit (31 May of y); the extended filing date of y−2 (31 Dec of y−1) too, but a
liquidation after it may fall later. -/
theorem poa_n6_redundant_timely (y : Nat) (hy : 1 ≤ y) :
    liq77a (y - 1) < poaN6Limit y ∧ liq77c (y - 1) < poaN6Limit y ∧
    filingExtended (y - 1) < poaN6Limit y := by
  refine ⟨?_, ?_, ?_⟩ <;> (show Date.key _ < Date.key _) <;>
    simp [Date.key, liq77a, liq77c, poaN6Limit, filingExtended] <;> omega

theorem poa_sorted (y : Nat) :
    (poaDates y).Pairwise (· < ·) := by
  simp [poaDates]; refine ⟨⟨?_, ?_⟩, ?_⟩ <;> (show Date.key _ < Date.key _) <;> simp [Date.key]

/-- Refund windows for non-residents (end-of-year index, year of the taxable fact = `y`):
art. 71 n.º 13: two years counted from the end of the civil year following the fact;
art. 101-C n.º 7: two years counted from the end of the year of the fact.
Source: Lei 82-E/2014 [anexo] art. 71 n.º 13 (vigor 2025-01-01); art. 101-C n.º 7
(vigor 2019-10-01) -/
def refundEnd71 (y : Nat) : Date := ⟨y + 1 + 2, 12, 31⟩
def refundEnd101C (y : Nat) : Date := ⟨y + 2, 12, 31⟩

theorem refund_windows_differ (y : Nat) :
    refundEnd101C y < refundEnd71 y ∧ (refundEnd71 y).y = (refundEnd101C y).y + 1 := by
  refine ⟨?_, ?_⟩
  · show Date.key _ < Date.key _; simp [Date.key, refundEnd71, refundEnd101C]
  · simp [refundEnd71, refundEnd101C]

/-- LGT art. 45 n.º 1 and n.º 4 (periodic taxes: 4 years from the end of the year of the fact).
Source: DL 398/1998 [anexo] art. 45 n.º 1, n.º 4 (vigor 2015-01-01) -/
def caducEndLGT (y : Nat) : Nat := y + 4

/-- Documents must be kept/provided during the 4 following years.
Source: Lei 82-E/2014 [anexo] art. 128 n.º 3 (vigor 1900-01-01) -/
def docsEnd (y : Nat) : Nat := y + 4

/-- With a carried-forward loss, caducidade is that of the exercise of the right.
Source: Lei 82-E/2014 [anexo] art. 92 n.º 2 (vigor 1900-01-01) -/
def caducEnd92 (c : LossCat) (y : Nat) : Nat := y + carryYears c

theorem docs_match_lgt45 (y : Nat) : docsEnd y = caducEndLGT y := rfl

theorem docs_shorter_than_caducidade (c : LossCat) (y : Nat) : docsEnd y < caducEnd92 c y := by
  cases c <;> simp [docsEnd, caducEnd92, carryYears]

/-- Art. 128 n.º 1–2 (15 / 25 days), art. 112 n.º 2–3 (15 / 30 days), art. 76 n.º 3 (30 days),
art. 57 n.º 5 (between 5 and 15 days). Source: Lei 82-E/2014 [anexo] art. 128 n.º 1, n.º 2;
art. 112 n.º 2, n.º 3 (vigor 1900-01-01); art. 76 n.º 3 (vigor 2024-01-01); art. 57 n.º 5
(vigor 2025-03-07) -/
def proofDays (difficulty : Bool) : Nat := if difficulty then 25 else 15
def changeDays : Nat := 15
def cessationDays : Nat := 30
def noReturnNoticeDays : Nat := 30
def clarifyOk (d : Nat) : Bool := 5 ≤ d && d ≤ 15

theorem proof_le (b : Bool) : 15 ≤ proofDays b ∧ proofDays b ≤ 25 := by cases b <;> decide

/-- The art. 57 n.º 5 clarification period never exceeds the art. 128 n.º 1 proof period. -/
theorem clarify_le_proof (d : Nat) (b : Bool) (h : clarifyOk d = true) : d ≤ proofDays b := by
  simp [clarifyOk] at h; cases b <;> simp [proofDays] <;> omega

end Deadlines

end Law.IRS.Incidencia
