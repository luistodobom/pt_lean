import Law.Common

/-!
# CIRS — specific deductions, deductions to the tax (*deduções à coleta*), IRS Jovem, capital gains

## (1) What is formalized (all from `Lei 82-E/2014 [anexo]`, i.e. the CIRS, DB `data/dre.sqlite3`)
* art. 25 n.º 1 a)–c), n.º 2, n.º 4 (vigor 2025-01-01): category A specific deduction
  (`8,54 × IAS`, raised up to `0,75 × 12 × IAS` by professional-order dues, replaced by the
  contributions when these exceed it, union dues ×2 capped at 1 % of gross, "até à sua concorrência").
* art. 53 n.º 1, 2, 4 (vigor 2025-01-01): category H (pensions) specific deduction.
* art. 54 n.º 2 (original text): 85 % capital abatement of annuities.
* art. 78 n.º 3 (order of the deductions, refund only for n.º 2), n.º 7 (global cap of the
  deductions c)–h), k), m) by income band), n.º 8 (+5 % per dependant, ≥ 3 dependants), n.º 9
  (halving for dependants in two returns), n.º 14 (separate taxation: halved limits, 50 % of the
  dependants' expenses) (vigor 2025-07-01).
* art. 78-A n.º 1–4 (original text): dependants (600 € / 300 € alternate residence, +126/63 € up to
  3 years, +300/150 € 2nd dependant up to 6 years, +600/300 € 3rd and later, n.ºs 2 and 3 not
  cumulative), ascendants (525 €, +110 € if only one).
* art. 78-B n.º 1, 9 (vigor 2025-07-01): general family expenses 35 % ≤ 250 €; single parent
  45 % ≤ 335 €.
* art. 78-C n.º 1 (vigor 2025-07-01): health 15 % ≤ 1 000 €.
* art. 78-D n.º 1, 11 a) (vigor 2025-07-01): education 30 % ≤ 800 €; displaced-student rents
  (≤ 400 €, global limit +300 € "quando a diferença seja relativa a rendas").
* art. 78-E n.º 1, 4, 5, 10 (vigor 2026-05-25): housing — rents 15 % ≤ 800 € (n.º 10: 1 000 €),
  raised by income band (n.º 4: 1 100 € → linear → 800 € at 30 000 €), interest 296 € / 450 € (n.º 5).
* art. 78-F n.º 1, 3, 6, 7, 8 (vigor 2026-01-01): 15 % / 100 % / 35 % / 100 % / 30 % of VAT,
  global 250 €.
* art. 78-H n.º 1 (original): domestic work 5 % ≤ 200 €; art. 84 n.º 1 (vigor 2025-07-01): care
  homes 25 % ≤ 403,75 €; art. 83-A n.º 1 (original): alimony 20 %; art. 87 n.ºs 1, 6, 7, 9
  (vigor 2024-01-01): disability (IAS multiples, phase-out 2 / 1,5 / 1 / 0,5 IAS).
* art. 12-B n.º 1, 3, 5 (vigor 2025-01-01): IRS Jovem (100 / 75 / 50 / 25 %, cap 55 × IAS, age ≤ 35,
  10 years of income).
* art. 43 n.º 2, 3, 5 (vigor 2026-05-25): capital-gains inclusion (50 %; 100 % for subsidised
  real estate; 10 / 20 / 30 % exclusion by holding period), with art. 72 n.º 1 c), n.º 14 (vigor
  2026-01-01) and the art. 68 n.º 1 table (vigor 2026-11-05) for the mandatory-aggregation cliff.

Units: cents (`Int`), rates in milli-percent; `rate × cents` is in 10⁻⁵ cent (`U = 100000` per
cent). Where the statute multiplies by a fraction we keep exact numerators (stated per definition).
IAS and the art. 78 n.º 7 b) formula are parameters (the IAS is not in the DB; the n.º 7 b) formula
is "(ver documento original)" in the DB).

## (2) FINDINGS
* F1 **art. 25 n.º 2 must compare with the *raised* limit** (`r1_cliff`, `r2_mono`,
  `r1_eq_r2_iff`): if "o limite fixado na alínea a)" means the plain 8,54 × IAS, a worker whose
  contributions exceed it by 1 cent loses the whole n.º 4 professional-order uplift (up to
  0,46 × IAS): the deduction *falls* as contributions rise. Comparing with the raised limit (`max`)
  is monotone; the readings differ exactly when `a < c < raised`.
* F2 **Net category-A income is monotone** (`net25_mono`) whenever contributions grow by at most
  98 % of gross: the switch a)→n.º 2 and the union-dues term create no cliff.
* F3 **Pensions vs. wages** (`ded53_eq_ded25`, `ded53_exceeds_gross`): without union dues, art. 53
  n.ºs 1/2/4 b) gives exactly the art. 25 deduction whenever contributions ≤ gross; but art. 53 n.º 4
  is outside the "até à sua concorrência" clause, so a pension below 8,54 × IAS with union dues
  has a deduction *larger than the pension* (negative net cat. H income), impossible in cat. A.
* F4 **Order of art. 78 n.º 3 does not affect the tax** (`applySeq_eq`, `applySeq_perm`), but it
  **maximises the double-taxation credit carried forward** under art. 81 n.º 3
  (`dti_carry_statutory_ge`): placing j) after a)–i) leaves at least as much unused credit (which
  survives 5 years) as any position earlier in the sequence; deductions a)–i) are simply lost.
* F5 **Art. 78 n.º 7 a)/b) boundary** (`cap78_cliff_absorbed_iff`): whatever the (missing in DB) b)
  formula, its value at the 1st bracket limit L1 = 8 342 € must be ≥ 1 017,73 € (the coleta
  12,2 % × L1) for the passage "sem limite" → b) to have no effect at L1; below that the cap
  bites discontinuously. (Modelled with the *whole* coleta at L1 still available, i.e. no a)/b)
  deductions consumed first; those lower the threshold.) `cap78_cont_iff`: a linear interpolation `lo + (hi−lo)(80 000 − x)/(80 000 − L1)`
  meets c) (1 000 €) continuously iff `lo = 1 000 €`, and is non-increasing iff `lo ≤ hi`
  (`cap78_antitone`, `cap78_antitone_iff`).
* F6 **Separate taxation never helps the household** (`sep_le_joint`, `sep_loss_le_half`,
  `sep_loss_health`): with the 78 n.º 14 halving the two spouses' deductions never exceed the pooled
  deduction, and the loss is up to half the cap (500 € of health deduction when all expenses are one
  spouse's).
* F7 **78-A n.º 4 (non-cumulation) reading** (`nc_max_eq_n3`, `nc_max_antitone_age`,
  `nc_n2prio_increases_with_age`): "max" and "n.º 3 prevails" coincide; "n.º 2 prevails" makes the
  deduction for a 2nd child *increase* from age 3 to age 4 (726 € → 900 €), contradicting the
  age-gradient purpose. Under the coherent reading the deduction is antitone in age.
* F8 **Rank of dependants matters and birth order is not optimal** (`birth_order_not_optimal`):
  children aged 5 and 2 get 1 500 € ranked oldest-first but 1 626 € if the 2-year-old is "1st",
  because n.º 4 kills the 126 € infant bonus of a 2nd dependant; the CIRS does not define the
  ranking.
* F9 **Alternate residence: 78 n.º 9 must not apply on top of 78-A n.º 1 b)** (`shared_halving`,
  `double_halving_loses_half`): 78-A's "shared" amounts are exactly half of the full ones for every
  age and rank, so the two parents together get the full deduction; halving again (78 n.º 9) would
  lose 50 % of it.
* F10 **78-D n.º 11 a)** (`d11_R1_nonrent_le_800`, `d11_R2_incoherent`, `d11_400_redundant`,
  `d11_400_binding`): reading the +300 € as "up to the rent part" keeps the non-rent part ≤ 800 €;
  reading it as "+300 € whenever there is any rent" lets 1 cent of rent unlock 300 € of education
  deduction. The 400 € rent cap is redundant once education alone reaches 700 €.
* F11 **78-E n.º 4 b) parse** (`n4_lipschitz`, `n4P2_cliff_30k`, `n4P2_increasing`): the
  garbled `800 € + [1100 € – 800 €) × [...]]` must be `800 + 300·ratio`; the other parse
  `800 + 1100 − 800·ratio` is continuous at L1 but jumps by 1 100 € at 30 000 € and is *increasing*
  in income. Under P1 the cap is continuous and 300/(30 000 − L1)-Lipschitz (`n4_lipschitz`),
  antitone (`n4_antitone`), and after n.º 10 (1 000 € floor) n.º 4 matters only for
  `3x < 30 000 € + 2·L1` (`n4_matters_iff`), i.e. below 15 561,33 € (`n4_matters_threshold`).
* F12 **78-B single parents** (`b9_ge_b1`, `b9_gain_le`): n.º 9 is never worse and gains at most 85 €.
  Saturation points (`sat_*`): 714,29 € (78-B), 744,45 € (78-B n.º 9), 6 666,67 € (78-C),
  2 666,67 € (78-D), 5 333,34 € / 6 666,67 € (78-E rents, n.º 1 / n.º 10), 1 615 € (84), 4 000 € (78-H).
* F13 **IRS Jovem** (`jovem_readings_le`, `jovem_readings_eq_iff`, `jovem_total_small`,
  `jovem_total_max_iff`, `jovem_income_cap_total`, `jovem_age_total`, `jovem_age_antitone`):
  capping the *exemption* at 55 × IAS (R_exempt) vs capping the *income* (R_income) agree iff
  p = 100 % or income ≤ 55 × IAS; over 10 years an income ≤ 55 × IAS gets exactly 5,5 years of
  income exempt; the maximal 550 × IAS needs income ≥ 220 × IAS under R_exempt and is unreachable
  (max 302,5 × IAS) under R_income. Starting at 27 or later loses benefit (front-loaded schedule
  cut by the 35-year age limit): total 550 % at ≤ 26 (`jovem_age_total_le26`), 100 % at 35,
  antitone in start age (model: income every year, age rises by 1 per year, benefit in a year iff
  age ≤ 35 that year).
* F14 **Art. 43 cliffs** (`re_support_cliff`, `excl_mono`, `anniversary_asymmetry`):
  real-estate support crossing 30 % of VPT doubles the taxable gain; holding-period exclusion is
  monotone in the sale date but the 2-year boundary is strict while 5/8 are inclusive (sale on the
  2nd anniversary: 0 %; on the 5th: 20 %).
* F15 **Art. 72 n.º 14 cliff** (`n14_cliff`): once income incl. a short-term gain G reaches
  86 634 € (with other income ≥ 46 566 €), G moves from the 28 % flat rate to ≥ 44,6 % marginal:
  a jump of ≥ 16,6 % × G for 1 cent of extra income.
* F16 **Art. 87 n.º 9 phase-out** (`phaseout_first_drop`): 4 IAS → 2 IAS is a 2 IAS drop, every
  later step 0,5 IAS; total phase-out 5 IAS.

## (3) Deliberately left out
* The exact text of art. 78 n.º 7 b) and of art. 68-A n.º 1 (both "(ver documento original)" in
  the DB): b) is a parameter; the 68-A first-bracket minimum is taken as 80 000 € from 68-A n.º 1's
  own words ("superior a 80 000").
* Eligibility conditions (CAE sectors, invoices, NIF identification, residence 78 n.º 5,
  78 n.º 6, 78-G), 78 n.ºs 10–13 (unequal parental sharing), art. 87 n.ºs 2–4.
* Rounding: the statute does not say how; integer divisions are noted where used.
* Art. 12-B's interaction with art. 22 n.º 4 (exempt income counted for the rate) and art. 55.

## (4) Modelling choices (readings not forced by the text)
* Union dues (25 n.º 1 c), 53 n.º 4 a)) "desde que não excedam … 1 %" is read as a *cap*
  (`min(dues, 1 % gross)`), not as an all-or-nothing eligibility condition.
* 53 n.º 4 b) "o montante da dedução prevista no n.º 1" is read as the 8,54 × IAS amount `a`
  (`(c − a)⁺`), not as the pensioner's own n.º 1 deduction `min(g, a)`; the two coincide whenever
  `c ≤ g` (the hypothesis of `ded53_eq_ded25`) and when `c ≤ a` (`ded53_exceeds_gross`).
* 78-A ranks dependants by list position (the CIRS gives no ranking rule; see F8).
* 78 n.º 3 (`applySeq`) treats each n.º 1 deduction amount as fixed, independent of order, and
  leaves out the refundable n.º 2 payments.
* 78 n.º 7 cap (`cap78`, `eff78`): x is the rendimento coletável after the art. 69 divisor; the
  coleta is passed in directly.
-/

namespace Law.IRS.Deducoes

/-! ## 0. Percent-with-cap deductions -/

/-- `r` milli-percent of expenses `e` (cents), capped at `cap` cents; result in 10⁻⁵ cent. -/
def pctCap (r cap e : Int) : Int := min (r * e) (cap * 100000)

theorem pctCap_mono {r cap e e' : Int} (hr : 0 ≤ r) (h : e ≤ e') :
    pctCap r cap e ≤ pctCap r cap e' := by
  unfold pctCap; have := Int.mul_le_mul_of_nonneg_left h hr; omega

theorem pctCap_le_cap (r cap e : Int) : pctCap r cap e ≤ cap * 100000 := by
  unfold pctCap; omega

theorem pctCap_subadd {r cap e f : Int} (hr : 0 ≤ r) (hc : 0 ≤ cap) (he : 0 ≤ e) (hf : 0 ≤ f) :
    pctCap r cap (e + f) ≤ pctCap r cap e + pctCap r cap f := by
  unfold pctCap; rw [Int.mul_add]
  have := Int.mul_nonneg hr he; have := Int.mul_nonneg hr hf; omega

/-- Source: Lei 82-E/2014 [anexo] art. 78-B n.º 1 (vigor 2025-07-01) — 35 % up to 250 € per s.p. -/
def ded78B (e : Int) : Int := pctCap 35000 25000 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-B n.º 9 (vigor 2025-07-01) — single parent 45 % ≤ 335 €. -/
def ded78B9 (e : Int) : Int := pctCap 45000 33500 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-C n.º 1 (vigor 2025-07-01) — 15 % up to 1 000 €. -/
def ded78C (e : Int) : Int := pctCap 15000 100000 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-D n.º 1 (vigor 2025-07-01) — 30 % up to 800 €. -/
def ded78D (e : Int) : Int := pctCap 30000 80000 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-E n.º 1 a) (vigor 2026-05-25) — rents 15 % ≤ 800 €. -/
def ded78Ea (e : Int) : Int := pctCap 15000 80000 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-E n.º 10 (vigor 2026-05-25) — limit raised to 1 000 €. -/
def ded78Ea10 (e : Int) : Int := pctCap 15000 100000 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-E n.º 1 b)–d) (vigor 2026-05-25) — interest 15 % ≤ 296 €. -/
def ded78Eb (e : Int) : Int := pctCap 15000 29600 e
/-- Source: Lei 82-E/2014 [anexo] art. 84 n.º 1 (vigor 2025-07-01) — care homes 25 % ≤ 403,75 €. -/
def ded84 (e : Int) : Int := pctCap 25000 40375 e
/-- Source: Lei 82-E/2014 [anexo] art. 78-H n.º 1 (vigor 1900-01-01) — domestic work 5 % ≤ 200 €. -/
def ded78H (e : Int) : Int := pctCap 5000 20000 e
/-- Source: Lei 82-E/2014 [anexo] art. 83-A n.º 1 (vigor 1900-01-01) — alimony 20 %, no cap. -/
def ded83A (e : Int) : Int := 20000 * e

/-- Source: Lei 82-E/2014 [anexo] art. 78-F n.º 1, 3, 6, 7, 8 (vigor 2026-01-01): 15 % of the
VAT of n.º 1 sectors, 100 % of transport passes (n.º 3), 35 % of veterinary medicines (n.º 6),
100 % of periodicals (n.º 7), 30 % of sports/gyms (n.º 8), all "concorrendo para o limite" of 250 €
per household. -/
def ded78F (vSect vPass vVet vPer vGym : Int) : Int :=
  min (15000 * vSect + 100000 * vPass + 35000 * vVet + 100000 * vPer + 30000 * vGym) (25000 * 100000)

theorem ded78F_le_250 (a b c d e : Int) : ded78F a b c d e ≤ 25000 * 100000 := by
  unfold ded78F; omega

theorem ded78F_mono {a b c d e a' b' c' d' e' : Int} (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c')
    (h4 : d ≤ d') (h5 : e ≤ e') : ded78F a b c d e ≤ ded78F a' b' c' d' e' := by
  unfold ded78F; omega

/-! Saturation thresholds (F12): the expense (cents) from which each cap binds. -/

theorem sat_78B (e : Int) : ded78B e = 25000 * 100000 ↔ 71429 ≤ e := by
  unfold ded78B pctCap; omega
theorem sat_78B9 (e : Int) : ded78B9 e = 33500 * 100000 ↔ 74445 ≤ e := by
  unfold ded78B9 pctCap; omega
theorem sat_78C (e : Int) : ded78C e = 100000 * 100000 ↔ 666667 ≤ e := by
  unfold ded78C pctCap; omega
theorem sat_78D (e : Int) : ded78D e = 80000 * 100000 ↔ 266667 ≤ e := by
  unfold ded78D pctCap; omega
theorem sat_78Ea (e : Int) : ded78Ea e = 80000 * 100000 ↔ 533334 ≤ e := by
  unfold ded78Ea pctCap; omega
theorem sat_78Ea10 (e : Int) : ded78Ea10 e = 100000 * 100000 ↔ 666667 ≤ e := by
  unfold ded78Ea10 pctCap; omega
theorem sat_84 (e : Int) : ded84 e = 40375 * 100000 ↔ 161500 ≤ e := by
  unfold ded84 pctCap; omega
theorem sat_78H (e : Int) : ded78H e = 20000 * 100000 ↔ 400000 ≤ e := by
  unfold ded78H pctCap; omega

/-- F12: the single-parent rule (78-B n.º 9) is never worse than n.º 1. -/
theorem b9_ge_b1 (e : Int) (he : 0 ≤ e) : ded78B e ≤ ded78B9 e := by
  unfold ded78B ded78B9 pctCap; omega

/-- F12: and gains at most 85 €. -/
theorem b9_gain_le (e : Int) (he : 0 ≤ e) : ded78B9 e - ded78B e ≤ 8500 * 100000 := by
  unfold ded78B ded78B9 pctCap; omega

/-! ## 1. Art. 25 — category A specific deduction -/

/-- n.º 1 a) as raised by n.º 4: `a = 8,54·IAS`, raised by professional-order dues `ord` up to
`a9 = 75 % × 12 × IAS = 9·IAS`.
Source: Lei 82-E/2014 [anexo] art. 25 n.º 1 a), n.º 4 (vigor 2025-01-01) -/
def raised (a a9 ord : Int) : Int := min (a + max 0 ord) a9

/-- Reading R1 of n.º 2: contributions `c` compared with the *plain* a) limit `a`.
Source: Lei 82-E/2014 [anexo] art. 25 n.º 2 (vigor 2025-01-01) -/
def base25R1 (a a9 ord c : Int) : Int := if a < c then c else raised a a9 ord

/-- Reading R2 of n.º 2: contributions compared with the limit as raised by n.º 4 (a `max`).
Source: Lei 82-E/2014 [anexo] art. 25 n.º 2 (vigor 2025-01-01) -/
def base25R2 (a a9 ord c : Int) : Int := max (raised a a9 ord) c

/-- F1: under R1 the deduction drops when contributions pass `a`. -/
theorem r1_cliff (a a9 ord eps : Int) (h0 : 0 ≤ ord) (he : 0 < eps) :
    base25R1 a a9 ord a - base25R1 a a9 ord (a + eps) = min (a + ord) a9 - a - eps := by
  unfold base25R1 raised; split <;> split <;> omega

/-- F1 (concrete, IAS = 522,50 €): ordens dues of 300 €; contributions 1 cent above 8,54 IAS lose
the uplift: deduction falls from 4 702,50 € (raised limit 9 × IAS) to 4 462,16 €. -/
theorem r1_cliff_concrete :
    base25R1 446215 470250 30000 446216 < base25R1 446215 470250 30000 446215 := by decide

theorem r2_mono {a a9 ord c c' : Int} (h : c ≤ c') :
    base25R2 a a9 ord c ≤ base25R2 a a9 ord c' := by
  unfold base25R2; omega

theorem r1_eq_r2_iff (a a9 ord c : Int) (h0 : 0 ≤ ord) (ha : a ≤ a9) :
    base25R1 a a9 ord c = base25R2 a a9 ord c ↔ ¬ (a < c ∧ c < raised a a9 ord) := by
  unfold base25R1 base25R2 raised; split <;> omega

/-- Full art. 25 deduction in 1/100 cent (to keep the 1 % of n.º 1 c) exact), coherent reading:
`min(gross, base + indemnities + 2·min(dues, 1 % gross))` ("até à sua concorrência").
Source: Lei 82-E/2014 [anexo] art. 25 n.º 1 a)–c), n.º 2, n.º 4 (vigor 2025-01-01) -/
def ded25 (a a9 ord c ind dues g : Int) : Int :=
  min (100 * g) (100 * (base25R2 a a9 ord c + max 0 ind) + 2 * min (100 * dues) g)

/-- Net category A income in 1/100 cent. -/
def net25 (a a9 ord c ind dues g : Int) : Int := 100 * g - ded25 a a9 ord c ind dues g

theorem ded25_le_gross (a a9 ord c ind dues g : Int) : ded25 a a9 ord c ind dues g ≤ 100 * g := by
  unfold ded25; omega

/-- F2: net income is monotone in gross when contributions grow by at most 98 % of the gross. -/
theorem net25_mono {a a9 ord ind dues g g' c c' : Int} (hg : g ≤ g') (hc : c ≤ c')
    (hcg : 100 * (c' - c) ≤ 98 * (g' - g)) :
    net25 a a9 ord c ind dues g ≤ net25 a a9 ord c' ind dues g' := by
  unfold net25 ded25 base25R2 raised; omega

/-- Source: Lei 82-E/2014 [anexo] art. 53 n.º 1, 2, 4 a)–b) (vigor 2025-01-01), in 1/100 cent:
`min(g, a) + (c − a)⁺ + 2·min(dues, 1 % g)`. -/
def ded53 (a c dues g : Int) : Int :=
  100 * min g a + 100 * max 0 (c - a) + 2 * min (100 * dues) g

/-- F3: without union dues the pension deduction equals the wage deduction whenever
`0 ≤ c ≤ g`. -/
theorem ded53_eq_ded25 (a c g : Int) (hc : 0 ≤ c) (hcg : c ≤ g) :
    ded53 a c 0 g = ded25 a a 0 c 0 0 g := by
  unfold ded53 ded25 base25R2 raised; omega

/-- F3: a pension below `a` with union dues has a deduction larger than the pension. -/
theorem ded53_exceeds_gross (a c dues g : Int) (hg : 0 < g) (hga : g < a) (hc : c ≤ a)
    (hd : 0 < dues) : 100 * g < ded53 a c dues g := by
  unfold ded53; omega

/-- Source: Lei 82-E/2014 [anexo] art. 54 n.º 2 (vigor 1900-01-01): 85 % abated → 15 % taxable
(in 1/100 cent). The presumption favours the holder iff the true capital part is < 85 %. -/
def taxable54 (r : Int) : Int := 15 * r

theorem art54_favours_iff (r k : Int) : taxable54 r ≤ 100 * (r - k) ↔ 100 * k ≤ 85 * r := by
  unfold taxable54; omega

/-! ## 2. Art. 78 n.º 3 — order of the deductions -/

/-- Apply deductions in order, each "até ao seu montante" (clamped at zero). -/
def applySeq : Int → List Int → Int
  | c, [] => c
  | c, d :: ds => applySeq (max 0 (c - d)) ds

def AllNonneg : List Int → Prop
  | [] => True
  | d :: ds => 0 ≤ d ∧ AllNonneg ds

/-- The sequential result is `max 0 (C − Σ)`. -/
theorem applySeq_eq : ∀ (ds : List Int) (c : Int), 0 ≤ c → AllNonneg ds →
    applySeq c ds = max 0 (c - ds.sum)
  | [], c, hc, _ => by simp [applySeq]; omega
  | d :: ds, c, hc, h => by
    simp only [applySeq, List.sum_cons]
    rw [applySeq_eq ds _ (by omega) h.2]; have := h.1
    have : 0 ≤ ds.sum := by
      clear hc
      induction ds with
      | nil => simp
      | cons x xs ih => simp [List.sum_cons]; have := h.2.1; have := ih ⟨h.1, h.2.2⟩; omega
    omega

theorem perm_sum {l1 l2 : List Int} (h : l1.Perm l2) : l1.sum = l2.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [List.sum_cons, ih]
  | swap x y l => simp [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem allNonneg_perm {l1 l2 : List Int} (h : l1.Perm l2) : AllNonneg l1 → AllNonneg l2 := by
  induction h with
  | nil => exact id
  | cons x _ ih => exact fun h' => ⟨h'.1, ih h'.2⟩
  | swap x y l => exact fun h' => ⟨h'.2.1, h'.1, h'.2.2⟩
  | trans _ _ ih1 ih2 => exact fun h' => ih2 (ih1 h')

/-- F4: the order of art. 78 n.º 3 does not change the tax due. -/
theorem applySeq_perm {l1 l2 : List Int} (c : Int) (hc : 0 ≤ c) (hp : l1.Perm l2)
    (h : AllNonneg l1) : applySeq c l1 = applySeq c l2 := by
  rw [applySeq_eq _ _ hc h, applySeq_eq _ _ hc (allNonneg_perm hp h), perm_sum hp]

/-- Unused part of the double-taxation credit `j` when it is applied after deductions
summing to `before`, against coleta `c` (carried forward 5 years by art. 81 n.º 3, vigor
2024-01-01). Source: Lei 82-E/2014 [anexo] art. 78 n.º 1 j), n.º 3 (vigor 2025-07-01) -/
def unusedJ (c before j : Int) : Int := j - min j (max 0 (c - before))

/-- F4: the later j) is placed (the more deductions `before` it), the more credit survives.
The statutory position (after a)–i)) maximises the carry-forward over any earlier position. -/
theorem dti_carry_statutory_ge (c j b b' : Int) (hb : b ≤ b') :
    unusedJ c b j ≤ unusedJ c b' j := by
  unfold unusedJ; omega

/-! ## 3. Art. 78 n.º 7 — global cap by income band -/

/-- Art. 68 n.º 1 first bracket limit (8 342 €). Source: Lei 82-E/2014 [anexo] art. 68 n.º 1
(vigor 2026-11-05) -/
def L1 : Int := 834200
/-- Art. 68-A n.º 1 minimum (80 000 €). Source: Lei 82-E/2014 [anexo] art. 68-A n.º 1
(vigor 2016-03-31) -/
def L68A : Int := 8000000

/-- The cap as an option (`none` = "sem limite") with b) an arbitrary formula `F` (cents).
Source: Lei 82-E/2014 [anexo] art. 78 n.º 7 a)–c) (vigor 2025-07-01) -/
def cap78 (F : Int → Int) (x : Int) : Option Int :=
  if x ≤ L1 then none else if x ≤ L68A then some (F x) else some 100000

/-- Effective deductions c)–h), k), m) of total `D`, against remaining coleta `R` (cents). -/
def eff78 (cap : Option Int) (D R : Int) : Int :=
  match cap with
  | none => min D R
  | some k => min (min D k) R

/-- Coleta at L1 in 10⁻⁵ cent (12,2 % × 8 342 €) = 1 017,724 €. -/
theorem coleta_L1 : 12200 * L1 = 10177240000 := by decide

/-- F5: at the boundary the b) value `hi` (limit from the right) removes the effect of the
a)→b) passage for every amount of deductions iff it is at least the coleta at L1. -/
theorem cap78_cliff_absorbed_iff (hi : Int) :
    (∀ D, 0 ≤ D → eff78 none (100000 * D) (12200 * L1) =
        eff78 (some (100000 * hi)) (100000 * D) (12200 * L1)) ↔ 101773 ≤ hi := by
  simp only [eff78, L1]
  constructor
  · intro h; have := h 101773 (by omega); omega
  · intro h D _; omega

/-- Linear candidate for b), numerator over `den = L68A − L1`:
`lo·den + (hi − lo)(L68A − x)`. -/
def capLinNum (hi lo x : Int) : Int := lo * (L68A - L1) + (hi - lo) * (L68A - x)

/-- F5: continuity with c) (1 000 €) at 80 000 € iff `lo = 1 000 €`; at L1 the value is `hi`. -/
theorem cap78_cont_iff (hi lo : Int) :
    (capLinNum hi lo L68A = 100000 * (L68A - L1) ↔ lo = 100000) ∧
    capLinNum hi lo L1 = hi * (L68A - L1) := by
  unfold capLinNum L68A L1; constructor <;> omega

/-- F5: the linear b) is non-increasing in income iff `lo ≤ hi`. -/
theorem cap78_antitone (hi lo x y : Int) (hl : lo ≤ hi) (h : x ≤ y) :
    capLinNum hi lo y ≤ capLinNum hi lo x := by
  unfold capLinNum
  have : (hi - lo) * (L68A - y) ≤ (hi - lo) * (L68A - x) :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

/-- F5 (converse): if `lo > hi` the linear b) *rises* from L1 to 80 000 €, so `lo ≤ hi` is
also necessary for antitonicity. -/
theorem cap78_antitone_iff (hi lo : Int) :
    (∀ x y, L1 ≤ x → x ≤ y → y ≤ L68A → capLinNum hi lo y ≤ capLinNum hi lo x) ↔ lo ≤ hi := by
  constructor
  · intro h
    have h1 := h L1 L68A (by decide) (by decide) (Int.le_refl _)
    have h2 := (cap78_cont_iff hi lo).2
    unfold capLinNum at h1 h2; unfold L68A L1 at *; omega
  · intro hl x y _ h _; exact cap78_antitone hi lo x y hl h

/-- Source: Lei 82-E/2014 [anexo] art. 78 n.º 8 (vigor 2025-07-01): limit majorado 5 % per
dependant when there are ≥ 3 (factor in percent). -/
def maj78 (k : Nat) : Nat := if 3 ≤ k then 100 + 5 * k else 100

/-- n.º 8 is a step of 15 % at the third dependant, then 5 % per dependant. -/
theorem maj78_steps (k : Nat) :
    maj78 3 - maj78 2 = 15 ∧ (3 ≤ k → maj78 (k + 1) - maj78 k = 5) := by
  unfold maj78; constructor
  · decide
  · intro h; simp [show 3 ≤ k + 1 by omega, h]; omega

/-! ## 4. Art. 78 n.º 14 — separate taxation (F6) -/

/-- Spouse share: own expenses + 50 % of the dependants' (`q` = half), halved limit `h`.
Source: Lei 82-E/2014 [anexo] art. 78 n.º 14 a)–b) (vigor 2025-07-01) -/
def sepDed (r h e1 e2 q : Int) : Int := pctCap r h (e1 + q) + pctCap r h (e2 + q)
/-- Pooled household deduction with the full limit `2h`. -/
def jointDed (r h e1 e2 q : Int) : Int := pctCap r (2 * h) (e1 + e2 + 2 * q)

theorem sep_le_joint (r h e1 e2 q : Int) :
    sepDed r h e1 e2 q ≤ jointDed r h e1 e2 q := by
  unfold sepDed jointDed pctCap
  have : r * (e1 + e2 + 2 * q) = r * (e1 + q) + r * (e2 + q) := by
    rw [← Int.mul_add]; congr 1; omega
  omega

theorem sep_loss_le_half (r h e1 e2 q : Int) (hr : 0 ≤ r) (hh : 0 ≤ h) (h1 : 0 ≤ e1 + q)
    (h2 : 0 ≤ e2 + q) : jointDed r h e1 e2 q - sepDed r h e1 e2 q ≤ h * 100000 := by
  unfold sepDed jointDed pctCap
  have : r * (e1 + e2 + 2 * q) = r * (e1 + q) + r * (e2 + q) := by
    rw [← Int.mul_add]; congr 1; omega
  have := Int.mul_nonneg hr h1; have := Int.mul_nonneg hr h2
  omega

/-- F6: all health expenses (10 000 €) on one spouse: separate 500 €, pooled 1 000 €. -/
theorem sep_loss_health :
    sepDed 15000 50000 1000000 0 0 = 50000 * 100000 ∧
    jointDed 15000 50000 1000000 0 0 = 100000 * 100000 := by decide

/-! ## 5. Art. 78-A — dependants and ascendants -/

/-- Base per dependant (cents). Source: Lei 82-E/2014 [anexo] art. 78-A n.º 1 a), b)
(vigor 1900-01-01) -/
def base78A (shared : Bool) : Int := if shared then 30000 else 60000
/-- n.º 2 a): ≤ 3 years. Source: Lei 82-E/2014 [anexo] art. 78-A n.º 2 a) (vigor 1900-01-01) -/
def inc2 (shared : Bool) (age : Nat) : Int :=
  if age ≤ 3 then (if shared then 6300 else 12600) else 0
/-- n.º 3: 2nd dependant / 3rd and later, ≤ 6 years (rank is 1-based).
Source: Lei 82-E/2014 [anexo] art. 78-A n.º 3 a)–b) (vigor 1900-01-01) -/
def inc3 (shared : Bool) (rank age : Nat) : Int :=
  if age ≤ 6 then
    (if rank = 2 then (if shared then 15000 else 30000)
     else if 3 ≤ rank then (if shared then 30000 else 60000) else 0)
  else 0

/-- Readings of n.º 4 "não são cumulativas". -/
inductive NC | max | n3prio | n2prio
  deriving DecidableEq

def incr : NC → Bool → Nat → Nat → Int
  | .max, s, r, a => max (inc2 s a) (inc3 s r a)
  | .n3prio, s, r, a => if inc3 s r a ≠ 0 then inc3 s r a else inc2 s a
  | .n2prio, s, r, a => if inc2 s a ≠ 0 then inc2 s a else inc3 s r a

/-- Deduction for one dependant of rank `r` and age `a`.
Source: Lei 82-E/2014 [anexo] art. 78-A n.º 1–4 (vigor 1900-01-01) -/
def dep (nc : NC) (s : Bool) (r a : Nat) : Int := base78A s + incr nc s r a

theorem nc_max_eq_n3 (s : Bool) (r a : Nat) : dep .max s r a = dep .n3prio s r a := by
  unfold dep incr inc2 inc3; cases s <;> simp <;> split <;> split <;> (try split) <;> omega

/-- F7: under the coherent reading the deduction never increases with age. -/
theorem nc_max_antitone_age (s : Bool) (r a b : Nat) (h : a ≤ b) : dep .max s r b ≤ dep .max s r a := by
  unfold dep incr inc2 inc3
  cases s <;> simp <;> (repeat' split) <;> omega

/-- F7: under "n.º 2 prevails" a 2nd child gets more at 4 than at 3. -/
theorem nc_n2prio_increases_with_age :
    dep .n2prio false 2 3 = 72600 ∧ dep .n2prio false 2 4 = 90000 := by decide

/-- F9: the shared (alternate-residence) amounts are exactly half of the full ones. -/
theorem shared_halving (nc : NC) (r a : Nat) : 2 * dep nc true r a = dep nc false r a := by
  cases nc <;> unfold dep incr base78A inc2 inc3 <;> simp <;> (repeat' split) <;> omega

/-- Sum of a household's dependant deductions, ranks 1, 2, … in list order. -/
def depsTotal (nc : NC) (s : Bool) : Nat → List Nat → Int
  | _, [] => 0
  | r, a :: as => dep nc s r a + depsTotal nc s (r + 1) as

/-- F8: children aged 5 and 2: birth order gives 1 500 €, the reverse ranking 1 626 €. -/
theorem birth_order_not_optimal :
    depsTotal .max false 1 [5, 2] = 150000 ∧ depsTotal .max false 1 [2, 5] = 162600 := by decide

/-- F9: with 78 n.º 9 applied on top of 78-A n.º 1 b) each parent gets half of the shared amount,
so the two together get only half of the full deduction. -/
theorem double_halving_loses_half (nc : NC) (r a : Nat) :
    2 * (dep nc true r a / 2) * 2 = dep nc false r a := by
  cases nc <;> unfold dep incr base78A inc2 inc3 <;> simp <;> (repeat' split) <;> omega

/-- Ascendants. Source: Lei 82-E/2014 [anexo] art. 78-A n.º 1 c), n.º 2 b) (vigor 1900-01-01) -/
def asc78A (n : Nat) : Int := 52500 * n + (if n = 1 then 11000 else 0)

/-- One ascendant gets 635 €, two get 525 € each: the per-ascendant amount drops. -/
theorem asc_per_head_drops (n : Nat) (h : 2 ≤ n) : asc78A n = 52500 * n ∧ asc78A 1 = 63500 := by
  unfold asc78A; simp [show n ≠ 1 by omega]

/-! ## 6. Art. 78-D n.º 11 a) — displaced-student rents (F10) -/

/-- Rent part: 30 % of rents, ≤ 400 €. -/
def rentD (R : Int) : Int := min (30000 * R) (40000 * 100000)

/-- R1: the global 800 € is raised by the part of the rent deduction, up to 300 €.
Source: Lei 82-E/2014 [anexo] art. 78-D n.º 1, n.º 11 a) (vigor 2025-07-01) -/
def d11R1 (E R : Int) : Int :=
  min (30000 * E + rentD R) (80000 * 100000 + min (30000 * 100000) (rentD R))
/-- R2: the limit is 1 100 € as soon as there are any rents. -/
def d11R2 (E R : Int) : Int :=
  if 0 < R then min (30000 * E + rentD R) (110000 * 100000) else min (30000 * E) (80000 * 100000)

theorem d11_R1_nonrent_le_800 (E R : Int) : d11R1 E R - rentD R ≤ 80000 * 100000 := by
  unfold d11R1 rentD; omega

theorem d11_R1_le_1100 (E R : Int) : d11R1 E R ≤ 110000 * 100000 := by
  unfold d11R1 rentD; omega

/-- R2: 1 cent of rent unlocks 300 € of education deduction. -/
theorem d11_R2_incoherent : d11R2 1000000 1 - rentD 1 > 80000 * 100000 := by decide

/-- The 400 € rent cap is redundant once the education part reaches 700 €. -/
theorem d11_400_redundant (E R : Int) (hR : 0 ≤ R) (hE : 70000 * 100000 ≤ 30000 * E) :
    d11R1 E R = min (30000 * E + 30000 * R) (80000 * 100000 + min (30000 * 100000) (30000 * R)) := by
  unfold d11R1 rentD; omega

/-- … but binds when there are only rents. -/
theorem d11_400_binding : d11R1 0 500000 = 40000 * 100000 := by decide

/-! ## 7. Art. 78-E — housing caps by income (F11) -/

/-- n.º 4 (reading P1), numerator over `den = 3 000 000 − l1` (cents·den), for first-bracket
limit `l1`. Source: Lei 82-E/2014 [anexo] art. 78-E n.º 4 a)–b) (vigor 2026-05-25) -/
def n4P1 (l1 x : Int) : Int :=
  if x ≤ l1 then 110000 * (3000000 - l1)
  else if x ≤ 3000000 then 80000 * (3000000 - l1) + 30000 * (3000000 - x)
  else 80000 * (3000000 - l1)

/-- Reading P2 of the garbled formula: `800 + 1100 − 800·ratio`. -/
def n4P2b (l1 x : Int) : Int := 190000 * (3000000 - l1) - 80000 * (3000000 - x)

/-- F11: P2 matches a) at L1 but jumps by 1 100 € at 30 000 € (vs. 800 € above). -/
theorem n4P2_cliff_30k (l1 : Int) :
    n4P2b l1 l1 = 110000 * (3000000 - l1) ∧
    n4P2b l1 3000000 - 80000 * (3000000 - l1) = 110000 * (3000000 - l1) := by
  unfold n4P2b; omega

/-- F11: P2 increases with income. -/
theorem n4P2_increasing (l1 x y : Int) (h : x < y) : n4P2b l1 x < n4P2b l1 y := by
  unfold n4P2b; omega

theorem n4_antitone (l1 x y : Int) (hl : l1 < 3000000) (h : x ≤ y) : n4P1 l1 y ≤ n4P1 l1 x := by
  unfold n4P1; (repeat' split) <;> omega

theorem n4_lipschitz (l1 x y : Int) (h : x ≤ y) :
    n4P1 l1 x - n4P1 l1 y ≤ 30000 * (y - x) := by
  unfold n4P1; (repeat' split) <;> omega

/-- With n.º 10 (1 000 € floor), n.º 4 matters iff `3x < 3 000 000 + 2·l1`. -/
theorem n4_matters_iff (l1 x : Int) (hl : 0 < l1) (hl' : l1 < 3000000) :
    100000 * (3000000 - l1) < n4P1 l1 x ↔ 3 * x < 3000000 + 2 * l1 := by
  unfold n4P1; (repeat' split) <;> omega

/-- With L1 = 8 342 €: n.º 4 exceeds the 1 000 € of n.º 10 only below 15 561,33 €. -/
theorem n4_matters_threshold (x : Int) :
    100000 * (3000000 - L1) < n4P1 L1 x ↔ x ≤ 1556133 := by
  have := n4_matters_iff L1 x (by decide) (by decide)
  unfold L1 at *; omega

/-- n.º 5 interest caps (numerator over den), analogous; continuous at both ends.
Source: Lei 82-E/2014 [anexo] art. 78-E n.º 5 (vigor 2026-05-25) -/
def n5 (l1 x : Int) : Int :=
  if x ≤ l1 then 45000 * (3000000 - l1)
  else if x ≤ 3000000 then 29600 * (3000000 - l1) + 15400 * (3000000 - x)
  else 29600 * (3000000 - l1)

theorem n5_lipschitz (l1 x y : Int) (hl : l1 < 3000000) (h : x ≤ y) :
    0 ≤ n5 l1 x - n5 l1 y ∧ n5 l1 x - n5 l1 y ≤ 15400 * (y - x) := by
  unfold n5; (repeat' split) <;> omega

/-! ## 8. Art. 12-B — IRS Jovem (F13) -/

/-- Exemption percentage in the k-th year of income (1-based).
Source: Lei 82-E/2014 [anexo] art. 12-B n.º 5 a)–d) (vigor 2025-01-01) -/
def jovemPct (k : Nat) : Int :=
  if k = 1 then 100 else if k ≤ 4 then 75 else if k ≤ 7 then 50 else if k ≤ 10 then 25 else 0

/-- R_exempt (×100): exemption `min(p·Y, 55·IAS)`; `C = 55·IAS`. -/
def exE (p Y C : Int) : Int := min (p * Y) (100 * C)
/-- R_income (×100): `p · min(Y, 55·IAS)`. -/
def exI (p Y C : Int) : Int := p * min Y C

theorem jovemPct_antitone : ∀ i j : Fin 13, 1 ≤ i.val → i ≤ j → jovemPct j ≤ jovemPct i := by decide

theorem jovem_readings_le (p Y C : Int) (hp : 0 ≤ p) (hp1 : p ≤ 100) (hC : 0 ≤ C) :
    exI p Y C ≤ exE p Y C := by
  unfold exI exE
  rcases Int.le_total Y C with h | h
  · rw [Int.min_eq_left h]
    have := Int.mul_le_mul_of_nonneg_left h hp
    have := Int.mul_le_mul_of_nonneg_right hp1 hC; omega
  · rw [Int.min_eq_right h]
    have := Int.mul_le_mul_of_nonneg_left h hp
    have := Int.mul_le_mul_of_nonneg_right hp1 hC; omega

theorem jovem_readings_eq_iff (p Y C : Int) (hp : 0 < p) (hp1 : p ≤ 100) (hC : 0 < C) :
    exI p Y C = exE p Y C ↔ (p = 100 ∨ Y ≤ C) := by
  unfold exI exE
  rcases Int.le_total Y C with h | h
  · rw [Int.min_eq_left h]
    have := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hp)
    have := Int.mul_le_mul_of_nonneg_right hp1 (Int.le_of_lt hC); omega
  · rw [Int.min_eq_right h]
    have h0 := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hp)
    by_cases hlt : p < 100
    · have h2 := Int.mul_lt_mul_of_pos_right hlt hC
      rcases Int.lt_or_eq_of_le h with hYC | hYC
      · have h1 := Int.mul_lt_mul_of_pos_left hYC hp
        omega
      · subst hYC; omega
    · have : p = 100 := by omega
      subst this; omega

/-- 10-year total (×100) under R_exempt with constant income `Y`. -/
def jovemTotalE (Y C : Int) : Int :=
  exE 100 Y C + 3 * exE 75 Y C + 3 * exE 50 Y C + 3 * exE 25 Y C
def jovemTotalI (Y C : Int) : Int :=
  exI 100 Y C + 3 * exI 75 Y C + 3 * exI 50 Y C + 3 * exI 25 Y C

theorem jovem_pct_sum : (List.range 10).foldl (fun s k => s + jovemPct (k + 1)) 0 = 550 := by decide

/-- Income ≤ 55·IAS: exactly 5,5 years' worth of income is exempt over the 10 years. -/
theorem jovem_total_small (Y C : Int) (h0 : 0 ≤ Y) (h : Y ≤ C) : jovemTotalE Y C = 550 * Y := by
  unfold jovemTotalE exE; omega

/-- The maximum 10 × 55·IAS needs income ≥ 4 × 55·IAS = 220·IAS. -/
theorem jovem_total_max_iff (Y C : Int) (hC : 0 < C) : jovemTotalE Y C = 1000 * C ↔ 4 * C ≤ Y := by
  unfold jovemTotalE exE; omega

/-- Under R_income the total never exceeds 5,5 × 55·IAS = 302,5·IAS. -/
theorem jovem_income_cap_total (Y C : Int) : jovemTotalI Y C ≤ 550 * C := by
  unfold jovemTotalI exI; omega

/-- Total percentage with continuous income from age `a` (benefit only while age ≤ 35). -/
def jovemAgeTotal (a : Nat) : Int :=
  (List.range 10).foldl (fun s k => if a + k ≤ 35 then s + jovemPct (k + 1) else s) 0

theorem jovem_age_total :
    jovemAgeTotal 26 = 550 ∧ jovemAgeTotal 27 = 525 ∧ jovemAgeTotal 30 = 425 ∧
    jovemAgeTotal 33 = 250 ∧ jovemAgeTotal 35 = 100 ∧ jovemAgeTotal 36 = 0 := by decide

/-- Any start at age ≤ 26 gets the full 550 %. -/
theorem jovem_age_total_le26 : ∀ a : Fin 27, jovemAgeTotal a = 550 := by decide

theorem jovem_age_antitone : ∀ a b : Fin 40, a ≤ b → jovemAgeTotal b ≤ jovemAgeTotal a := by
  decide

/-! ## 9. Art. 43 / 72 — capital gains (F14, F15) -/

/-- Inclusion percentage of the real-estate balance: 100 % if the public support exceeds 30 %
of the VPT and the sale is within 10 years, else 50 %.
Source: Lei 82-E/2014 [anexo] art. 43 n.º 2 a)–b) (vigor 2026-05-25) -/
def reIncl (support vpt : Int) (within10 : Bool) : Int :=
  if 10 * support > 3 * vpt ∧ within10 then 100 else 50

/-- F14: one cent of support above 30 % doubles the taxable gain (jump = 50 % × G). -/
theorem re_support_cliff (vpt G : Int) :
    reIncl (3 * vpt / 10) vpt true * G = 50 * G ∧ reIncl (3 * vpt / 10 + 1) vpt true * G = 100 * G := by
  unfold reIncl; constructor <;> simp <;> split <;> omega

/-- Date + whole years (key arithmetic only; 29 Feb maps to a non-existing 29 Feb, harmless for
ordering). -/
def addYears (d : Date) (k : Nat) : Date := ⟨d.y + k, d.m, d.d⟩

/-- Exclusion percentage by holding period. Source: Lei 82-E/2014 [anexo] art. 43 n.º 5 a)–c)
(vigor 2026-05-25) -/
def excl43 (acq sale : Date) : Int :=
  if (addYears acq 8).key ≤ sale.key then 30
  else if (addYears acq 5).key ≤ sale.key then 20
  else if (addYears acq 2).key < sale.key then 10 else 0

theorem excl_mono (acq s1 s2 : Date) (h : s1.key ≤ s2.key) : excl43 acq s1 ≤ excl43 acq s2 := by
  unfold excl43 addYears Date.key at *; simp only at *; (repeat' split) <;> omega

/-- F14: on the 2nd anniversary 0 %, on the 5th 20 %, on the 8th 30 %. -/
theorem anniversary_asymmetry :
    excl43 ⟨2020, 6, 1⟩ ⟨2022, 6, 1⟩ = 0 ∧ excl43 ⟨2020, 6, 1⟩ ⟨2022, 6, 2⟩ = 10 ∧
    excl43 ⟨2020, 6, 1⟩ ⟨2025, 6, 1⟩ = 20 ∧ excl43 ⟨2020, 6, 1⟩ ⟨2028, 6, 1⟩ = 30 := by decide

/-- Effective autonomous rate (art. 72 n.º 1 c), 28 %) after the n.º 5 exclusion, milli-%. -/
def effRate (acq sale : Date) : Int := 28000 * (100 - excl43 acq sale) / 100

theorem effRate_values (acq sale : Date) :
    effRate acq sale ∈ [28000, 25200, 22400, 19600] := by
  unfold effRate excl43; (repeat' split) <;> decide

/-- Art. 68 n.º 1 column A, marginal method, hinge form (rate × cents).
Source: Lei 82-E/2014 [anexo] art. 68 n.º 1 (vigor 2026-11-05) -/
def tax68 (x : Int) : Int :=
  12200 * max 0 x + 3000 * max 0 (x - 834200) + 5500 * max 0 (x - 1258700)
  + 2900 * max 0 (x - 1783800) + 7000 * max 0 (x - 2308900) + 4000 * max 0 (x - 2939700)
  + 8500 * max 0 (x - 4309000) + 1500 * max 0 (x - 4656600) + 3400 * max 0 (x - 8663400)

/-- F15: art. 72 n.º 14 — when other income `X ≥ 46 566 €` and `X + G ≥ 86 634 €` the gain is
aggregated and taxed at ≥ 44,6 %, i.e. ≥ 16,6 % × G more than the 28 % it gets one cent below.
Source: Lei 82-E/2014 [anexo] art. 72 n.º 1 c), n.º 14 (vigor 2026-01-01) -/
theorem n14_cliff (X G : Int) (hX : 4656600 ≤ X) (hG : 0 ≤ G) (h : 8663400 ≤ X + G) :
    tax68 (X + G) - tax68 X - 28000 * G ≥ 16600 * G := by
  unfold tax68; omega

/-! ## 10. Art. 87 — disability (F16) -/

/-- Deductions in hundredths of IAS. Source: Lei 82-E/2014 [anexo] art. 87 n.º 1, 6, 7, 9
(vigor 2024-01-01) -/
def dis87SP : Nat := 400
def dis87Dep : Nat := 250
def dis87Acomp : Nat := 400
def dis87FA : Nat := 100
def phaseout87 : List Nat := [200, 150, 100, 50]

theorem phaseout_first_drop :
    dis87SP - phaseout87.head! = 200 ∧ phaseout87 = [200, 200 - 50, 200 - 100, 200 - 150] ∧
    phaseout87.foldl (· + ·) 0 = 500 ∧ dis87SP + dis87Acomp + dis87FA = 900 := by decide

end Law.IRS.Deducoes
