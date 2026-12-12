import Law.Common

/-!
# Lei 98/2009 — acidentes de trabalho e doenças profissionais: benefits, survivors, remição

## What is formalized (all text from `data/dre.sqlite3`, act `Lei 98/2009 [corpo]`, consolidated
text — the act has a single body, no republication annex; vigor 1900-01-01 = original wording
unless stated)

* Incapacity benefits: art. 48.º n.º 3 a)–e) (IPA 80 % + 10 %/pessoa a cargo ≤ 100 %; IPATH 50–70 %;
  IPP 70 % of the reduction; ITA 70 % / 75 % after 12 months; ITP 70 % of the reduction), art. 21.º
  n.º 2 (degree unit), art. 22.º (conversion after 18 months, ≤ 30), art. 52.º n.ºs 3–4 (provisional
  pension below / from 30 %), art. 72.º n.º 1 (1/14 instalments), art. 18.º n.ºs 4–5 (aggravated
  liability: 100 % / 70–100 % / reduction; death pension split per arts. 59–61), art. 11.º n.º 3
  (pre-existing incapacity: compensated degree is the difference).
* Survivors: art. 57.º n.º 1 (titulares), 59.º n.º 1 a)–b) (30 % / 40 %; ex-cônjuge capped by the
  alimentos), 60.º n.º 1 (children's eligibility) and n.º 2 (20/40/50 %, doubled ≤ 80 % for orphans),
  61.º n.ºs 1–3 (ascendants 10 % each ≤ 30 %; alone 15 %/20 % ≤ 80 % with rateio), 62.º n.º 1
  (> 75 %), 64.º n.ºs 1–3 (80 % cap, proportional rateio), 49.º n.º 1 d) (ascendant "a cargo"),
  63.º (3 R to the FAT), 59.º n.º 3 (remarriage lump sum).
* Subsidies: 65.º (subsídio por morte 12 × 1,1 IAS, split and ex-cônjuge cap), 66.º (funeral, 4,4 IAS,
  doubled with trasladação), 67.º (elevada incapacidade: IPA / IPATH 70–100 % / IPP ≥ 70 % × degree),
  68.º, 69.º n.ºs 3–4, 47.º n.º 2 (6 × 1,1 IAS monthly cumulation cap), 54.º n.º 1, 55.º, 120.º n.º 1
  (prestação suplementar ≤ 1,1 IAS, suspended after 30 days of hospitalisation).
* Remição: 75.º n.ºs 1, 2 a)–b), 4, 5 (accidents); 135.º n.ºs 1–2 (occupational diseases).
* Occupational diseases: 116.º n.ºs 1–2 and 131.º (20 % bonus, eligibility, cap at the reference
  retribution), 115.º (IPATH "pensão mensal"), 103.º, 129.º n.º 1 and 151.º n.º 2 (start of the death
  pension, 12-month window, 5-year request term).
* Deadlines: 24.º n.º 2 b) (8 days), 86.º n.º 1 (48 h), 87.º n.º 1 (24 h), 88.º n.º 2 and 90.º n.º 1
  (8 days, vigor 2024-11-10), 89.º n.º 3 (2 days).

Units: money in cents; rates and incapacity degrees in milli-percent (100 % = 100000). Pensions of
§1/§4/§5 in u6 = cents × 10⁶ (so 70 % × g × R is the exact integer `R * (7 * g)`), survivors' shares
in u5 = cents × 10⁵, rateio results as exact (numerators, common denominator). IAS, RMMG, the
pensão social and the remição capitalisation factor are parameters; theorems hold for all values
(or the stated ranges).

## FINDINGS (all proved below)
* `ipath_floor_below_ipp` / `ipp_le_ipath_ceiling`: **IPATH can pay less than IPP.** The IPATH floor
  (50 %) is below the IPP pension of every degree > 5/7 ≈ 71,43 %, while the IPATH ceiling dominates
  every IPP — the ordering of "absolute for usual work" vs "partial" depends on the 50–70 % choice.
  `ipp_lt_ipa`: cliff of ≥ 10 % of R at the IPP→IPA boundary (100 % IPP = 70 % < 80 %).
  `ipaRate_saturates`: from the 2nd pessoa a cargo on, further dependants add nothing.
* `ita_75_phase` with `itaCum_closed`: the 75 % ITA rate can only run between month 12 and the art. 22
  conversion — at most 6 months (18 with prorrogação).
* `prov_overpays_iff`: from 30 % the provisional pension's monthly instalment (monthly value of the
  daily ITP) exceeds the definitive monthly instalment (1/14) of the same degree iff the daily
  divisor D < 420 = 30 × 14 (≈ +15 % for D = 365): an instalment cliff at 30 % in art. 52 n.ºs 3–4.
  On a yearly basis with 12 provisional payments (`prov_annual_overpays_iff`) it overpays only if
  D < 360 — so with D = 365 the yearly totals are ≈ 1,4 % *lower*; the number of provisional
  payments per year is not fixed by art. 52.
* `culpa_dominates`, `ipath_ranges_abut`: art. 18 dominates the ordinary regime for every incapacity
  type; the two IPATH ranges meet only at 70 %. `culpaDeathA_total` / `culpaDeath_readingC_short`:
  for death, only the reading "the 100 % pension is split in the 59–61 proportions" gives n.º 4 a)
  any effect; keeping the ordinary percentages gives ≤ 80 % < 100 % for every scenario.
* `compensated_telescopes`, `ipp_successive`: the art. 11 n.º 3 differences telescope — successive
  accidents at constant retribution are paid exactly as one at the global degree.
* Rateio (art. 64): `survivors_le_cap` (∀ scenarios the total ≤ 80 %), `rateio_exact` (when triggered
  it hits 80 % exactly), `rateio_proportional` (common factor), `rateio_no_gain`; `rateio_idem`:
  the class rateio of **art. 61 n.º 3 is redundant** with 64 n.º 2 (same 80 % cap, idempotent cut).
* `young_spouse_children_no_rateio` vs `old_spouse_three_children_rateio`: a spouse below reform age
  with any number of children never triggers the rateio (30 + 50 %); at reform age (or disabled)
  with ≥ 3 children it always does (90 %). `orphans_saturate`: ≥ 2 orphans already take the whole
  80 %, so a spouse or any ascendant forces a rateio (`orphans_plus_spouse_rateio`,
  `orphans_plus_ascendants_rateio`; an ex-cônjuge does too whenever his alimentos are positive).
  `child_per_capita_antitone`.
* `ex_spouse_lowers_ascendants`: **non-monotonicity** — adding an ex-cônjuge with any alimentos moves
  ascendants from 61 n.º 2 (15 % each, ≤ 80 %) to 61 n.º 1 (10 % each, ≤ 30 %): the ascendants' total
  strictly drops for every k ≥ 1, and if the alimentos are < 5 % of R the family total drops too.
* `asc_dependency_partner_cliff`: under 49 n.º 1 d) an ascendant with income in [PS, 2·PS] is "a
  cargo" if he has a partner with no income, not if single; `asc_individual_redundant`.
* `sub67_cliff` (no subsidy at 69,999 %, 9,24 IAS at 70 %), `sub67IPP_mono`, `sub67_consistent` (IPP at
  100 % = IPA; IPATH range = IPP range above 70 %).
* `sub65_unallocated`: with only an ex-cônjuge with a small pension, part of the subsídio por morte
  is left unallocated — art. 65 has no redistribution rule.
* `payB_penalizes`: reading art. 47 n.º 2 as capping the *whole* cumulated set makes accepting a
  rehabilitation subsidy reduce the income of anyone above 6,6 IAS/month; only the reading "only
  the subsidy j) is cut" (`payA_mono`, `payA_never_below`) is coherent.
* `remicao_cliff_30`: if the 30 % pension ≤ 6 RMMG, 29,999 % ⇒ compulsory total remição, 30 % ⇒ no
  remição possible at all. `remicao_gap` + `remicao_gap_inhabited`: below 30 % a pension > 6 RMMG
  (R > ≈ 28,6 RMMG/year) is neither compulsorily nor optionally redeemable.
  (All "not redeemable" statements refer to n.ºs 1–2; the n.º 3 foreign-worker remição is not
  modelled.) `partial_feasible_iff`, `maxRedeem_mono`. `remicao_global_flip`: by 75 n.º 5 two sub-30 %
  accidents whose sum reaches 30 % lose compulsory remição.
* `dp_vs_at_threshold`, `dp_at_divergence`: occupational-disease remição (135, non-evolving
  disease) has no value limit below 30 % and a residual threshold (7,7 IAS/yr under the monthly reading) below the accident one
  (6 RMMG) iff RMMG > 77/60 IAS — same degree, opposite answers depending on cause.
* `bonus_cap_idle_ipp`, `bonus_cap_binds_ipa_iff`: the 116 n.º 2 cap never binds for IPP or IPATH
  pensions and binds for IPA iff there is ≥ 1 pessoa a cargo. `bonus_b_redundant_from_80`,
  `bonusEligible_mono`.
* `art115_literal_incoherent`: the literal "pensão mensal … 50–70 % da retribuição de referência"
  (annual) gives ≥ 7 × the reference retribution a year, above the cap that 116 n.º 2 imposes even on
  the bonified pension; only the annual-pension reading is coherent.
* `death_request_cliff`: requesting the occupational-disease death pension in month 12 loses nothing,
  in month 13 loses 13 monthly payments, though the 5-year term of 151 n.º 2 still runs.

## Deliberately left out
Prestações em espécie (arts. 25–46), insurance and FAT administration (78–85), rehabilitation
procedures (154–166 except deadlines), contra-ordenações (167–173: classification only, frames are
in the Código do Trabalho), the TNI incapacity table and the remição capitalisation tables (art. 76:
a separate decree-law; represented by a positive factor that cancels out), the 59 n.º 2 split between
spouse and ex-spouse (cumulative reading used; the 64 cap then governs), CPC/CPA day-counting rules
of art. 180 (deadlines kept in calendar units).
-/

namespace Law.SegSocial.AcidentesTrabalho

/-! ## Arithmetic helpers (multiplication by a non-negative factor) -/

theorem mulL {R a b : Int} (hR : 0 ≤ R) (h : a ≤ b) : R * a ≤ R * b :=
  Int.mul_le_mul_of_nonneg_left h hR

theorem mulLt {R a b : Int} (hR : 0 < R) (h : a < b) : R * a < R * b :=
  Int.mul_lt_mul_of_pos_left h hR

theorem mulL_iff {R a b : Int} (hR : 0 < R) : R * a ≤ R * b ↔ a ≤ b := by
  constructor
  · intro h; exact (Int.mul_le_mul_left hR).mp h
  · exact mulL (by omega)

theorem mulLt_iff {R a b : Int} (hR : 0 < R) : R * a < R * b ↔ a < b := by
  constructor
  · intro h
    by_cases h' : a < b
    · exact h'
    · have := mulL (R := R) (by omega) (show b ≤ a by omega); omega
  · exact mulLt hR

/-!
## 1. Pensions and indemnities for incapacity (art. 48.º n.º 3, art. 18.º n.º 4)

Units in this section: `R` = annual retribuição (art. 71.º n.º 3) in cents; incapacity degree `g`
in milli-percent (`100000` = 100 %, the "unidade" of art. 21.º n.º 2); pensions in **u6** =
cents × 10⁶, so a rate `r` (milli-percent) of `R` is `R * (10 * r)` and 70 % of a reduction `g`
is `R * (7 * g)`, both exact.
-/

/-- Rate-based annual amount (u6): `r` milli-percent of `R`. -/
def ratePension (R r : Int) : Int := R * (10 * r)

/-- IPA: "pensão anual e vitalícia igual a 80 % da retribuição, acrescida de 10 % desta por cada
pessoa a cargo, até ao limite da retribuição" (rate, milli-percent; `k` pessoas a cargo).
Source: Lei 98/2009 [corpo] art. 48 n.º 3 a) (vigor 1900-01-01) -/
def ipaRate (k : Nat) : Int := min 100000 (80000 + 10000 * (k : Int))

/-- IPATH: "pensão anual e vitalícia compreendida entre 50 % e 70 % da retribuição".
Source: Lei 98/2009 [corpo] art. 48 n.º 3 b) (vigor 1900-01-01) -/
def ipathOk (r : Int) : Prop := 50000 ≤ r ∧ r ≤ 70000

/-- IPP: "pensão anual e vitalícia correspondente a 70 % da redução sofrida na capacidade geral de
ganho" (u6). Source: Lei 98/2009 [corpo] art. 48 n.º 3 c) (vigor 1900-01-01) -/
def ippPension (R g : Int) : Int := R * (7 * g)

/-- ITA: "indemnização diária igual a 70 % da retribuição nos primeiros 12 meses e de 75 % no
período subsequente" (`m` = month of incapacity counted from 0).
Source: Lei 98/2009 [corpo] art. 48 n.º 3 d) (vigor 1900-01-01) -/
def itaRate (m : Nat) : Int := if m < 12 then 70000 else 75000

/-- ITP: "indemnização diária igual a 70 % da redução sofrida na capacidade geral de ganho",
expressed in deci-milli-percent (so `10 * itaRate` is the comparable ITA figure).
Source: Lei 98/2009 [corpo] art. 48 n.º 3 e) (vigor 1900-01-01) -/
def itpRate10 (g : Int) : Int := 7 * g

theorem ipaRate_mono {k k' : Nat} (h : k ≤ k') : ipaRate k ≤ ipaRate k' := by
  unfold ipaRate; omega

/-- From the second pessoa a cargo on, the cap "até ao limite da retribuição" absorbs every further
dependant. -/
theorem ipaRate_saturates (k : Nat) (h : 2 ≤ k) : ipaRate k = 100000 := by
  unfold ipaRate; omega

theorem ipaRate_bounds (k : Nat) : 80000 ≤ ipaRate k ∧ ipaRate k ≤ 100000 := by
  unfold ipaRate; omega

theorem ipp_mono {R g g' : Int} (hR : 0 ≤ R) (h : g ≤ g') : ippPension R g ≤ ippPension R g' :=
  mulL hR (by omega)

/-- Cliff between IPP and IPA: even a 100 % IPP gives 70 % of `R`, strictly below the 80 % floor of
the IPA pension; the step at the IPP→IPA boundary is at least 10 % of `R`. -/
theorem ipp_lt_ipa (R g : Int) (k : Nat) (hR : 0 < R) (hg : g ≤ 100000) :
    ippPension R g + ratePension R 10000 ≤ ratePension R (ipaRate k) := by
  unfold ippPension ratePension
  have hk := ipaRate_bounds k
  have := mulL (R := R) (by omega) (show 7 * g + 10 * 10000 ≤ 10 * ipaRate k by omega)
  rw [Int.mul_add] at this; omega

/-- **Inversion IPATH < IPP.** For every degree above 5/7 (≈ 71,43 %), the IPP pension strictly
exceeds the IPATH floor of 50 %: art. 48 n.º 3 b) allows a worker absolutely incapacitated for the
usual work to be paid less than one with a merely partial incapacity of 72 %. -/
theorem ipath_floor_below_ipp (R g : Int) (hR : 0 < R) (hg : 500000 < 7 * g) :
    ratePension R 50000 < ippPension R g := by
  unfold ippPension ratePension; exact mulLt hR (by omega)

/-- …whereas the IPATH ceiling (70 %) dominates every IPP pension. -/
theorem ipp_le_ipath_ceiling (R g : Int) (hR : 0 ≤ R) (hg : g ≤ 100000) :
    ippPension R g ≤ ratePension R 70000 := by
  unfold ippPension ratePension; exact mulL hR (by omega)

/-- ITA dominates ITP at every month and every reduction degree. -/
theorem itp_le_ita (g : Int) (m : Nat) (hg : g ≤ 100000) : itpRate10 g ≤ 10 * itaRate m := by
  unfold itpRate10 itaRate; split <;> omega

/-! ### Art. 22.º: conversion of temporary into permanent incapacity, and the 75 % ITA phase -/

/-- "A incapacidade temporária converte-se em permanente decorridos 18 meses consecutivos" … "pode
prorrogar o prazo …, até ao máximo de 30 meses".
Source: Lei 98/2009 [corpo] art. 22 n.ºs 1–2 (vigor 1900-01-01) -/
def tiMaxMonths (prorrogado : Bool) : Nat := if prorrogado then 30 else 18

/-- Cumulative ITA over the first `m` months, in milli-percent-months of the monthly retribution. -/
def itaCum : Nat → Int
  | 0 => 0
  | m + 1 => itaCum m + itaRate m

theorem itaCum_closed (m : Nat) :
    itaCum m = if m ≤ 12 then 70000 * (m : Int) else 840000 + 75000 * ((m : Int) - 12) := by
  induction m with
  | zero => simp [itaCum]
  | succ n ih =>
    simp only [itaCum, ih, itaRate]
    split <;> split <;> split <;> omega

/-- The 75 % ITA rate of art. 48 n.º 3 d) can only ever apply between month 12 and the conversion
date of art. 22.º: at most 6 months without prorrogação, 18 with it; the maximum total ITA is
12 × 70 % + 18 × 75 % of the monthly retribution. -/
theorem ita_75_phase (p : Bool) :
    tiMaxMonths p - 12 = (if p then 18 else 6) ∧
    itaCum (tiMaxMonths p) = (if p then 2190000 else 1290000) := by
  cases p <;> simp [tiMaxMonths, itaCum_closed]

/-! ### Art. 18.º n.º 4: aggravated liability (actuação culposa do empregador) -/

/-- "Nos casos de incapacidade permanente absoluta para todo e qualquer trabalho, ou incapacidade
temporária absoluta, e de morte, igual à retribuição".
Source: Lei 98/2009 [corpo] art. 18 n.º 4 a) (vigor 1900-01-01) -/
def culpaIPARate : Int := 100000

/-- "compreendida entre 70 % e 100 % da retribuição".
Source: Lei 98/2009 [corpo] art. 18 n.º 4 b) (vigor 1900-01-01) -/
def culpaIPATHOk (r : Int) : Prop := 70000 ≤ r ∧ r ≤ 100000

/-- "tendo por base a redução da capacidade resultante do acidente" — read as 100 % of the reduction
(u6). Source: Lei 98/2009 [corpo] art. 18 n.º 4 c) (vigor 1900-01-01) -/
def culpaPartial (R g : Int) : Int := R * (10 * g)

/-- Aggravated liability dominates the ordinary one for every incapacity type. -/
theorem culpa_dominates (R g r r' : Int) (k : Nat) (m : Nat) (hR : 0 ≤ R) (hg : 0 ≤ g)
    (h1 : ipathOk r) (h2 : culpaIPATHOk r') :
    ratePension R (ipaRate k) ≤ ratePension R culpaIPARate ∧
    itaRate m ≤ culpaIPARate ∧
    ratePension R r ≤ ratePension R r' ∧
    ippPension R g ≤ culpaPartial R g := by
  have hk := ipaRate_bounds k
  unfold ipathOk at h1; unfold culpaIPATHOk at h2
  refine ⟨mulL hR (by unfold culpaIPARate; omega), by unfold itaRate culpaIPARate; split <;> omega,
    mulL hR (by omega), mulL hR (by omega)⟩

/-- The IPATH ranges of arts. 48 n.º 3 b) (50–70 %) and 18 n.º 4 b) (70–100 %) abut exactly at 70 %:
the only common rate is 70 %. -/
theorem ipath_ranges_abut (r : Int) : ipathOk r ∧ culpaIPATHOk r ↔ r = 70000 := by
  unfold ipathOk culpaIPATHOk; omega

/-! ### Art. 52.º: provisional pension — the 30 % switch

Below 30 % the provisional pension is the art. 48 n.º 3 c) pension (paid in 14 monthly instalments
of 1/14, art. 72.º n.º 1); from 30 % on it is "o valor mensal da indemnização prevista na alínea e)",
i.e. 30 daily ITP indemnities. The statute does not say how the daily retribution is obtained from
the annual one; we take a divisor `D` (365 calendar days; art. 111.º n.º 4 b) uses the number of
days with registered pay, always fewer). Monthly amounts in u6 × (14·D), compared crosswise. -/

/-- Monthly provisional pension, g < 30 %: `R·0,7g/14` — represented as `R * (7*g)` over `14`.
Source: Lei 98/2009 [corpo] art. 52 n.º 3 (vigor 1900-01-01) -/
def provBelowNum (R g : Int) : Int := ippPension R g   -- over denominator 14

/-- Monthly provisional pension, g ≥ 30 %: `30 × R·0,7g/D` — numerator over denominator `D`.
Source: Lei 98/2009 [corpo] art. 52 n.º 4 (vigor 1900-01-01) -/
def provAboveNum (R g : Int) : Int := 30 * ippPension R g   -- over denominator D

/-- From 30 % on, the provisional **monthly instalment** exceeds the definitive monthly instalment
(1/14 of the annual pension) of the same degree iff the daily divisor is below 420 = 30 × 14; with
D = 365 the instalment is ≈ 15 % higher. This compares instalments only: whether the provisional
pension of n.º 4 is paid 12 or 14 times a year is not settled by art. 52 (see
`prov_annual_overpays_iff`: with 12 payments the provisional pension overpays on a yearly basis
only if D < 360, i.e. not for D = 365). -/
theorem prov_overpays_iff (R g D : Int) (hR : 0 < R) (hg : 0 < g) :
    provBelowNum R g * D < provAboveNum R g * 14 ↔ D < 420 := by
  unfold provBelowNum provAboveNum
  generalize hx : ippPension R g = x
  have hx0 : 0 < x := by rw [← hx]; unfold ippPension; exact Int.mul_pos hR (by omega)
  have e : 30 * x * 14 = x * 420 := by omega
  rw [e, mulLt_iff hx0]

/-- Yearly comparison, assuming the n.º 4 provisional pension is paid 12 times a year (it is a
"valor mensal" of a temporary-incapacity indemnity, not an annual pension under art. 72 n.º 1):
it exceeds the definitive annual pension iff the daily divisor is below 360. -/
theorem prov_annual_overpays_iff (R g D : Int) (hR : 0 < R) (hg : 0 < g) :
    provBelowNum R g * D < 12 * provAboveNum R g ↔ D < 360 := by
  unfold provBelowNum provAboveNum
  generalize hx : ippPension R g = x
  have hx0 : 0 < x := by rw [← hx]; unfold ippPension; exact Int.mul_pos hR (by omega)
  have e : 12 * (30 * x) = x * 360 := by omega
  rw [e, mulLt_iff hx0]

/-! ### Art. 11.º n.º 3 and art. 75.º n.º 5: successive incapacities -/

/-- "a reparação é apenas a correspondente à diferença entre a incapacidade anterior e a que for
calculada como se tudo fosse imputado ao acidente": compensated degrees for a chain of global
degrees `g₀ ≤ g₁ ≤ …`. Source: Lei 98/2009 [corpo] art. 11 n.º 3 (vigor 1900-01-01) -/
def compensated : Int → List Int → List Int
  | _, [] => []
  | prev, g :: gs => (g - prev) :: compensated g gs

/-- Last global degree (the pre-existing one if there was no accident). -/
def lastOr (d : Int) : List Int → Int
  | [] => d
  | g :: gs => lastOr g gs

theorem lastOr_cons (d g : Int) (gs : List Int) : lastOr d (g :: gs) = lastOr g gs := rfl

/-- The art. 11 n.º 3 differences telescope: the compensated degrees of all successive accidents add
up to the final global degree minus the pre-existing one. -/
theorem compensated_telescopes (g0 : Int) (gs : List Int) :
    (compensated g0 gs).sum = lastOr g0 gs - g0 := by
  induction gs generalizing g0 with
  | nil => simp [compensated, lastOr]
  | cons g gs ih => simp [compensated, ih, lastOr_cons]; omega

/-- With an unchanged retribution, the sum of the IPP pensions over successive accidents equals the
IPP pension of the global degree (minus any pre-existing incapacity). -/
theorem ipp_successive (R g0 : Int) (gs : List Int) :
    ((compensated g0 gs).map (ippPension R)).sum = ippPension R (lastOr g0 gs - g0) := by
  rw [← compensated_telescopes]
  generalize compensated g0 gs = l
  induction l with
  | nil => simp [ippPension]
  | cons x xs ih => simp [ih, ippPension, Int.mul_add]

/-!
## 2. Death: survivors' pensions (arts. 57.º, 59.º–61.º, 64.º)

Units: `R` annual retribution in cents; shares in **u5** = cents × 10⁵, so `r` milli-percent of
`R` is `R * r`; the judicially fixed alimentos `A` (annual cents) is `A * 100000`.
-/

/-- Cônjuge / união de facto: "30 % da retribuição do sinistrado até perfazer a idade de reforma
por velhice e 40 % a partir daquela idade ou da verificação de deficiência ou doença crónica".
Source: Lei 98/2009 [corpo] art. 59 n.º 1 a) (vigor 1900-01-01) -/
def spouseRate (oldOrDisabled : Bool) : Int := if oldOrDisabled then 40000 else 30000

/-- Children entitled to a pension: "a) Idade inferior a 18 anos; b) Entre os 18 e os 22 anos,
enquanto frequentarem o ensino secundário …; c) Entre os 18 e os 25 anos, enquanto frequentarem curso
de nível superior …; d) Sem limite de idade, quando afectados por deficiência ou doença crónica"
(ages in completed years, bounds read inclusively).
Source: Lei 98/2009 [corpo] art. 60 n.º 1 (vigor 1900-01-01) -/
def childEligible (age : Nat) (secundario superior disabled : Bool) : Bool :=
  age < 18 || (18 ≤ age && age ≤ 22 && secundario) || (18 ≤ age && age ≤ 25 && superior) || disabled

/-- "capacidade para o trabalho sensivelmente afectada": reduction of the capacidade geral de ganho
"em mais de 75 %" (milli-percent); the same threshold excludes remição (art. 75 n.º 4).
Source: Lei 98/2009 [corpo] art. 62 n.º 1 (vigor 1900-01-01) -/
def sensivelmenteAfectada (reduction : Int) : Bool := decide (75000 < reduction)

/-- Filhos: "20 % … se for apenas um, 40 % se forem dois, 50 % se forem três ou mais".
Source: Lei 98/2009 [corpo] art. 60 n.º 2 (vigor 1900-01-01) -/
def childBase : Nat → Int
  | 0 => 0
  | 1 => 20000
  | 2 => 40000
  | _ => 50000

/-- "recebendo o dobro destes montantes, até ao limite de 80 % … se forem órfãos de pai e mãe".
Source: Lei 98/2009 [corpo] art. 60 n.º 2, art. 64 n.º 3 (vigor 1900-01-01) -/
def childRate (n : Nat) (orphans : Bool) : Int :=
  if orphans then min (2 * childBase n) 80000 else childBase n

/-- Ascendentes e outros parentes sucessíveis without titulares of art. 57 n.º 1 a)–c): "15 % …
até perfazerem a idade de reforma por velhice, e 20 % a partir desta idade ou no caso de deficiência".
Source: Lei 98/2009 [corpo] art. 61 n.º 2 (vigor 1900-01-01) -/
def ascRateAlone (oldOrDisabled : Bool) : Int := if oldOrDisabled then 20000 else 15000

/-- With titulares a)–c): "para cada, de 10 % …, não podendo o total das pensões exceder 30 %".
Source: Lei 98/2009 [corpo] art. 61 n.º 1 (vigor 1900-01-01) -/
def ascGroupRate (k : Nat) : Int := min (10000 * (k : Int)) 30000

/-- A death scenario. `ex` = ex-cônjuge/cônjuge separado with alimentos (flag, annual alimentos in
cents); `asc` = ascendentes and other parentes sucessíveis (flag = reform age or disabled). -/
structure Survivors where
  spouse : Option Bool
  ex : Option (Bool × Int)
  children : Nat
  orphans : Bool
  asc : List Bool

/-- Presence of titulares of art. 57 n.º 1 a) to c). -/
def Survivors.hasABC (s : Survivors) : Bool :=
  s.spouse.isSome || s.ex.isSome || s.children != 0

/-- The pre-cap shares (u5), each beneficiary class per arts. 59–61 (ex-cônjuge: "a pensão
estabelecida na alínea anterior … até ao limite do montante dos alimentos fixados judicialmente",
art. 59 n.º 1 b)). Children are one entry (art. 60 n.º 2 fixes the class total); ascendants with
a)–c) present are one entry (the 30 % class cap of 61 n.º 1); otherwise one entry each. -/
def shares (R : Int) (s : Survivors) : List Int :=
  (match s.spouse with | none => [] | some b => [R * spouseRate b]) ++
  (match s.ex with | none => [] | some (b, A) => [min (R * spouseRate b) (A * 100000)]) ++
  (if s.children = 0 then [] else [R * childRate s.children s.orphans]) ++
  (if s.hasABC then (if s.asc = [] then [] else [R * ascGroupRate s.asc.length])
   else s.asc.map (fun b => R * ascRateAlone b))

/-- "o seu total não pode exceder 80 % da retribuição do sinistrado" (u5).
Source: Lei 98/2009 [corpo] art. 64 n.º 1 (vigor 1900-01-01) -/
def cap (R : Int) : Int := R * 80000

/-- Rateio: "Se as pensões … excederem 80 % …, são sujeitas a rateio". Proportional reduction,
returned exactly as (numerators, common denominator).
Source: Lei 98/2009 [corpo] art. 64 n.º 2 (vigor 1900-01-01); art. 61 n.º 3 -/
def rateio (xs : List Int) (C : Int) : List Int × Int :=
  if xs.sum ≤ C then (xs, 1) else (xs.map (· * C), xs.sum)

theorem sum_map_mul (xs : List Int) (C : Int) : (xs.map (· * C)).sum = xs.sum * C := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.sum_cons, ih, Int.add_mul]

theorem getD_map_mul (xs : List Int) (C : Int) (i : Nat) :
    (xs.map (· * C)).getD i 0 = xs.getD i 0 * C := by
  induction xs generalizing i with
  | nil => simp
  | cons x xs ih =>
    rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
    cases (x :: xs)[i]? <;> simp

/-- The cut never lets the total exceed the cap. -/
theorem rateio_le_cap (xs : List Int) (C : Int) :
    (rateio xs C).1.sum ≤ C * (rateio xs C).2 := by
  unfold rateio; split
  · simp; omega
  · dsimp only; rw [sum_map_mul, Int.mul_comm]; exact Int.le_refl _

theorem rateio_den_pos (xs : List Int) (C : Int) (hC : 0 ≤ C) : 0 < (rateio xs C).2 := by
  unfold rateio; split <;> simp <;> omega

/-- When it is triggered, the cut hits the cap exactly. -/
theorem rateio_exact (xs : List Int) (C : Int) (h : C < xs.sum) :
    (rateio xs C).1.sum = C * (rateio xs C).2 := by
  unfold rateio; rw [if_neg (by omega)]; dsimp only; rw [sum_map_mul, Int.mul_comm]

/-- The cut preserves proportions: every share is multiplied by one common factor `k / den`. -/
theorem rateio_proportional (xs : List Int) (C : Int) :
    ∃ k, ∀ i, (rateio xs C).1.getD i 0 = xs.getD i 0 * k := by
  unfold rateio; split
  · exact ⟨1, fun i => by simp⟩
  · exact ⟨C, fun i => getD_map_mul xs C i⟩

/-- No beneficiary gains from the cut. -/
theorem rateio_no_gain (xs : List Int) (C : Int) (hx : ∀ x ∈ xs, 0 ≤ x) (i : Nat) :
    (rateio xs C).1.getD i 0 ≤ xs.getD i 0 * (rateio xs C).2 := by
  have hnn : 0 ≤ xs.getD i 0 := by
    rw [List.getD_eq_getElem?_getD]
    cases h : xs[i]? with
    | none => simp
    | some v => simpa using hx v (List.mem_of_getElem? h)
  unfold rateio; split
  · simp
  · rename_i h
    dsimp only; rw [getD_map_mul]; exact mulL hnn (by omega)

/-- **Redundancy of art. 61 n.º 3.** The class rateio of 61 n.º 3 (cap 80 %) followed by the
general rateio of 64 n.º 2 (cap 80 %) is the same as the latter alone: rateio is idempotent. -/
theorem rateio_idem (xs : List Int) (C : Int) :
    rateio (rateio xs C).1 (C * (rateio xs C).2) = ((rateio xs C).1, 1) := by
  unfold rateio
  rw [if_pos (by simpa [rateio] using rateio_le_cap xs C)]

/-- Total survivors' pensions after rateio never exceed 80 % of the retribution (∀ scenarios). -/
theorem survivors_le_cap (R : Int) (s : Survivors) :
    (rateio (shares R s) (cap R)).1.sum ≤ cap R * (rateio (shares R s) (cap R)).2 :=
  rateio_le_cap _ _

/-! ### Which scenarios trigger the rateio -/

theorem childBase_le (n : Nat) : 0 ≤ childBase n ∧ childBase n ≤ 50000 := by
  unfold childBase; split <;> omega

/-- A spouse below reform age plus any number of (non-orphan) children never reaches the cap. -/
theorem young_spouse_children_no_rateio (R : Int) (n : Nat) (hR : 0 ≤ R) :
    (shares R ⟨some false, none, n, false, []⟩).sum ≤ cap R := by
  have hc := childBase_le n
  have := mulL hR (show childBase n ≤ 50000 by omega)
  by_cases hn : n = 0 <;> simp [shares, Survivors.hasABC, hn, spouseRate, childRate, cap] <;> omega

/-- …but a spouse at reform age (or disabled) with three or more children always does (90 %). -/
theorem old_spouse_three_children_rateio (R : Int) (n : Nat) (hR : 0 < R) (hn : 3 ≤ n) :
    (shares R ⟨some true, none, n, false, []⟩).sum = R * 90000 ∧
    cap R < (shares R ⟨some true, none, n, false, []⟩).sum := by
  have hb : childBase n = 50000 := by
    unfold childBase; split <;> omega
  have hn0 : n ≠ 0 := by omega
  simp [shares, Survivors.hasABC, hn0, spouseRate, childRate, hb, cap]; omega

/-- Orphan doubling saturates at two children: two or more orphans already take the whole 80 % cap,
so a third orphan adds nothing and **any** other beneficiary triggers the rateio. -/
theorem orphans_saturate (n : Nat) (hn : 2 ≤ n) : childRate n true = 80000 := by
  have : childBase n ≥ 40000 := by unfold childBase; split <;> omega
  unfold childRate; simp; omega

/-- Two or more orphans plus a spouse/união de facto (of any age) force the rateio. -/
theorem orphans_plus_spouse_rateio (R : Int) (n : Nat) (b : Bool) (hR : 0 < R) (hn : 2 ≤ n) :
    cap R < (shares R ⟨some b, none, n, true, []⟩).sum := by
  have ho := orphans_saturate n hn
  have hn0 : n ≠ 0 := by omega
  have hs : 30000 ≤ spouseRate b := by unfold spouseRate; split <;> omega
  have := mulLt hR (show (80000 : Int) < spouseRate b + childRate n true by omega)
  simp [shares, Survivors.hasABC, hn0, cap] at *; rw [Int.mul_add] at this; omega

/-- Two or more orphans plus any ascendant (art. 61 n.º 1, as a)–c) titulares exist) force the
rateio. -/
theorem orphans_plus_ascendants_rateio (R : Int) (n : Nat) (asc : List Bool) (hR : 0 < R)
    (hn : 2 ≤ n) (ha : asc ≠ []) :
    cap R < (shares R ⟨none, none, n, true, asc⟩).sum := by
  have ho := orphans_saturate n hn
  have hn0 : n ≠ 0 := by omega
  have hl : 1 ≤ asc.length := by cases asc <;> simp_all
  have hg : 10000 ≤ ascGroupRate asc.length := by unfold ascGroupRate; omega
  have := mulLt hR (show (80000 : Int) < childRate n true + ascGroupRate asc.length by omega)
  simp [shares, Survivors.hasABC, hn0, ha, cap] at *; rw [Int.mul_add] at this; omega

/-- Per-capita pensions of children never increase with their number (art. 60 n.º 2, 64 n.º 4). -/
theorem child_per_capita_antitone (n : Nat) (o : Bool) (hn : 1 ≤ n) :
    childRate (n + 1) o * n ≤ childRate n o * (n + 1) := by
  have h3 : ∀ m, 3 ≤ m → childBase m = 50000 := by
    intro m hm; unfold childBase; split <;> omega
  rcases Nat.lt_or_ge n 3 with h | h
  · rcases (show n = 1 ∨ n = 2 by omega) with rfl | rfl <;> cases o <;> simp [childRate, childBase] <;> omega
  · have e1 : childRate n o = childRate (n + 1) o := by
      unfold childRate; rw [h3 n h, h3 (n + 1) (by omega)]
    have hc : 0 ≤ childRate (n + 1) o := by
      unfold childRate; rw [h3 (n + 1) (by omega)]; cases o <;> simp <;> omega
    rw [e1]; exact mulL hc (by omega)

/-- The ascendants' class cap of 61 n.º 1: the 4th ascendant cuts each share from 10 % to 7,5 %. -/
theorem asc_group_saturates (k : Nat) (hk : 3 ≤ k) : ascGroupRate k = 30000 := by
  unfold ascGroupRate; omega

/-! ### Non-monotonicity: an ex-spouse with minimal alimentos lowers the family's pensions -/

theorem sum_replicate_int (k : Nat) (a : Int) : (List.replicate k a).sum = k * a := by
  induction k with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih]; push_cast; rw [Int.add_mul, Int.one_mul]; omega

/-- Scenario: only `k` ascendants (below reform age). -/
def ascOnly (k : Nat) : Survivors := ⟨none, none, 0, false, List.replicate k false⟩
/-- Same plus an ex-cônjuge with alimentos `A`. -/
def ascPlusEx (k : Nat) (b : Bool) (A : Int) : Survivors :=
  ⟨none, some (b, A), 0, false, List.replicate k false⟩

theorem ascOnly_total (R : Int) (k : Nat) (hR : 0 < R) :
    (rateio (shares R (ascOnly k)) (cap R)).1.sum =
      R * min (15000 * (k : Int)) 80000 * (rateio (shares R (ascOnly k)) (cap R)).2 := by
  have hs : (shares R (ascOnly k)) = List.replicate k (R * 15000) := by
    simp [shares, ascOnly, Survivors.hasABC, ascRateAlone, List.map_replicate]
  have hsum : (shares R (ascOnly k)).sum = R * (15000 * (k : Int)) := by
    rw [hs, sum_replicate_int]; rw [Int.mul_comm, Int.mul_assoc, Int.mul_comm (15000 : Int)]
  by_cases h : 15000 * (k : Int) ≤ 80000
  · have hle : (shares R (ascOnly k)).sum ≤ cap R := by
      rw [hsum]; exact mulL (by omega) h
    have hm : min (15000 * (k : Int)) 80000 = 15000 * (k : Int) := by omega
    rw [hm]; unfold rateio; rw [if_pos hle]; simp [hsum]
  · have hlt : cap R < (shares R (ascOnly k)).sum := by
      rw [hsum]; exact mulLt hR (by omega)
    have hm : min (15000 * (k : Int)) 80000 = 80000 := by omega
    rw [rateio_exact _ _ hlt, hm]; rfl

/-- **Finding.** Adding an ex-cônjuge with any judicially fixed alimentos (art. 57 n.º 1 b)) moves
the ascendants from art. 61 n.º 2 (15 % each, class cap 80 %) to 61 n.º 1 (10 % each, class cap
30 %); the ascendants' combined pension strictly drops for every `k ≥ 1`, and if the alimentos are
below 5 % of the retribution even the family total drops: a beneficiary with a 1-cent pension
reduces what the family receives. -/
theorem ex_spouse_lowers_ascendants (R A : Int) (k : Nat) (b : Bool) (hR : 0 < R) (hk : 1 ≤ k)
    (hA : A * 100000 < R * 5000) :
    let p := rateio (shares R (ascPlusEx k b A)) (cap R)
    let q := rateio (shares R (ascOnly k)) (cap R)
    p.2 = 1 ∧ p.1 = [min (R * spouseRate b) (A * 100000), R * ascGroupRate k] ∧
    q.1.sum = R * min (15000 * (k : Int)) 80000 * q.2 ∧
    R * ascGroupRate k < R * min (15000 * (k : Int)) 80000 ∧
    p.1.sum < R * min (15000 * (k : Int)) 80000 := by
  have hk0 : List.replicate k false ≠ [] := by
    cases k <;> simp_all
  have hsh : shares R (ascPlusEx k b A) = [min (R * spouseRate b) (A * 100000), R * ascGroupRate k] := by
    simp [shares, ascPlusEx, Survivors.hasABC, hk0]
  have hsp : spouseRate b ≤ 40000 := by unfold spouseRate; split <;> omega
  have h1 := mulL (R := R) (by omega) hsp
  have hg : ascGroupRate k ≤ 30000 := by unfold ascGroupRate; omega
  have h2 := mulL (R := R) (by omega) hg
  have hle : (shares R (ascPlusEx k b A)).sum ≤ cap R := by
    rw [hsh]; simp [cap]; omega
  have hgap : ascGroupRate k + 5000 ≤ min (15000 * (k : Int)) 80000 := by
    unfold ascGroupRate; omega
  have h3 := mulL (R := R) (by omega) hgap
  rw [Int.mul_add] at h3
  have hle' : min (R * spouseRate b) (A * 100000) + R * ascGroupRate k ≤ cap R := by
    simpa [hsh] using hle
  refine ⟨by simp [rateio, hsh, hle'], by simp [rateio, hsh, hle'], ascOnly_total R k hR, by omega, ?_⟩
  simp [rateio, hsh, hle']; omega

/-! ### Art. 18.º n.º 5: death pension under aggravated liability — which reading is coherent -/

/-- Reading A: the art. 18 n.º 4 a) pension ("igual à retribuição") is split among the survivors
"de acordo com as proporções previstas nos artigos 59.º a 61.º" — shares scaled to total `R`.
Source: Lei 98/2009 [corpo] art. 18 n.ºs 4 a), 5 (vigor 1900-01-01) -/
def culpaDeathA (R : Int) (s : Survivors) : List Int × Int :=
  ((shares R s).map (· * (R * 100000)), (shares R s).sum)

/-- Under reading A the survivors always receive exactly 100 % of the retribution (when there is no
beneficiary the denominator is 0 and the statement holds vacuously as `0 = 0`). -/
theorem culpaDeathA_total (R : Int) (s : Survivors) :
    (culpaDeathA R s).1.sum = R * 100000 * (culpaDeathA R s).2 := by
  simp [culpaDeathA, sum_map_mul, Int.mul_comm]

/-- Reading C (each survivor keeps his ordinary 59.º–61.º percentage) gives at most 80 % — strictly
less than the "igual à retribuição" that n.º 4 a) prescribes for death; so only reading A gives
n.º 4 a) any effect in the death case. -/
theorem culpaDeath_readingC_short (R : Int) (s : Survivors) (hR : 0 < R) :
    (rateio (shares R s) (cap R)).1.sum < R * 100000 * (rateio (shares R s) (cap R)).2 := by
  have h1 := survivors_le_cap R s
  have hd := rateio_den_pos (shares R s) (cap R) (by unfold cap; omega)
  have : cap R * (rateio (shares R s) (cap R)).2 < R * 100000 * (rateio (shares R s) (cap R)).2 :=
    Int.mul_lt_mul_of_pos_right (by unfold cap; omega) hd
  omega

/-! ### Art. 49.º n.º 1 d) / 57.º n.º 1 d): when is an ascendant "a cargo" -/

/-- "Ascendente com rendimentos individuais de valor mensal inferior ao valor da pensão social ou
que conjuntamente com os do seu cônjuge ou de pessoa que com ele viva em união de facto não exceda
o dobro deste valor" (`PS` = pensão social, parameter; `j` = partner's income, if any).
Source: Lei 98/2009 [corpo] art. 49 n.º 1 d) (vigor 1900-01-01) -/
def ascDependent (PS a : Int) (partner : Option Int) : Prop :=
  a < PS ∨ (match partner with | none => False | some j => a + j ≤ 2 * PS)

instance (PS a : Int) (p : Option Int) : Decidable (ascDependent PS a p) := by
  unfold ascDependent; cases p <;> infer_instance

/-- An ascendant whose income is between `PS` and `2·PS` is "a cargo" if he has a partner without
income and not if he is single; the strict "inferior" vs. lax "não exceda" also means that a couple
each with exactly `PS` qualifies jointly although neither qualifies individually. -/
theorem asc_dependency_partner_cliff (PS a : Int) (h1 : PS ≤ a) (h2 : a ≤ 2 * PS) :
    ascDependent PS a (some 0) ∧ ¬ ascDependent PS a none := by
  unfold ascDependent; simp; omega

/-- With a partner earning at most `PS`, the individual test is redundant (joint test implies it). -/
theorem asc_individual_redundant (PS a j : Int) (hj : j ≤ PS) :
    ascDependent PS a (some j) ↔ a + j ≤ 2 * PS := by
  unfold ascDependent; simp; omega

/-!
## 3. Lump-sum subsidies (arts. 65.º–69.º, 47.º n.º 2)

`I` = IAS in cents (parameter; art. 67 n.º 5: the one in force at the date of the accident).
-/

/-- Subsídio por situações de elevada incapacidade permanente (u6): IPA "12 vezes o valor de 1,1
IAS"; IPATH "entre 70 % e 100 % de 12 vezes o valor de 1,1 IAS" (fraction `t`); IPP ≥ 70 % "produto
entre 12 vezes o valor de 1,1 IAS e o grau de incapacidade fixado".
Source: Lei 98/2009 [corpo] art. 67 n.ºs 1–4 (vigor 1900-01-01) -/
def sub67IPA (I : Int) : Int := I * 13200000
def sub67IPATH (I t : Int) : Int := I * (132 * t)
def sub67IPP (I g : Int) : Int := if 70000 ≤ g then I * (132 * g) else 0

/-- The 70 % cliff: one milli-point below 70 % there is no subsidy, at 70 % it is 9,24 IAS. -/
theorem sub67_cliff (I : Int) : sub67IPP I 69999 = 0 ∧ sub67IPP I 70000 = I * 9240000 := by
  simp [sub67IPP]

theorem sub67IPP_mono (I g g' : Int) (hI : 0 ≤ I) (h : g ≤ g') (hg : 0 ≤ g) :
    sub67IPP I g ≤ sub67IPP I g' := by
  unfold sub67IPP
  have := mulL (R := I) hI (show 132 * g ≤ 132 * g' by omega)
  have := mulL (R := I) hI (show (0:Int) ≤ 132 * g' by omega)
  simp at this
  split <;> split <;> omega

/-- The IPP subsidy at 100 % equals the IPA subsidy, and the IPATH range (70–100 %) coincides with
the IPP range above the 70 % threshold: the three paragraphs fit together without gaps or overlaps
in value. -/
theorem sub67_consistent (I t : Int) :
    sub67IPP I 100000 = sub67IPA I ∧ (70000 ≤ t → sub67IPATH I t = sub67IPP I t) := by
  refine ⟨by simp [sub67IPP, sub67IPA], fun h => by simp [sub67IPATH, sub67IPP, h]⟩

/-- Subsídio por morte (deci-cents × 14): "igual a 12 vezes o valor de 1,1 IAS", "metade ao cônjuge
… e metade aos filhos …; por inteiro … quando concorrerem isoladamente"; the ex-cônjuge's part "não
pode exceder 12 vezes a pensão mensal que estiver a receber" (monthly pension = annual/14, art. 72
n.º 1; `P` = annual pension in cents); "não é devido se o sinistrado não deixar beneficiários
referidos no n.º 2". Returns (part of the spouse class, part of the children).
Source: Lei 98/2009 [corpo] art. 65 n.ºs 2–4 (vigor 1900-01-01) -/
def sub65 (I : Int) (spouseCls : Option (Option Int)) (children : Bool) : Int × Int :=
  let S := I * 132 * 14
  let capEx : Option Int → Int → Int := fun o x =>
    match o with | none => x | some P => min x (P * 120)
  match spouseCls, children with
  | none, false => (0, 0)
  | none, true => (0, S)
  | some o, false => (capEx o S, 0)
  | some o, true => (capEx o (S / 2), S / 2)

/-- **Gap.** When the only member of the spouse class is an ex-cônjuge with a small pension, the
n.º 3 cap leaves part of the subsídio unallocated (no rule redistributes it for accidents; art. 119
n.º 2 only covers doença profissional and only "na falta de qualquer dos titulares"). -/
theorem sub65_unallocated (I P : Int) (h : P * 120 < I * 132 * 14) :
    (sub65 I (some (some P)) false).1 + (sub65 I (some (some P)) false).2 < I * 132 * 14 := by
  simp [sub65]; omega

/-- Subsídio por despesas de funeral (deci-cents): "igual ao montante das despesas …, com o limite
de quatro vezes o valor de 1,1 IAS, aumentado para o dobro se houver trasladação".
Source: Lei 98/2009 [corpo] art. 66 n.º 2 (vigor 1900-01-01) -/
def sub66 (I E : Int) (trasladacao : Bool) : Int :=
  min (E * 10) (I * 44 * (if trasladacao then 2 else 1))

theorem sub66_mono (I E E' : Int) (t : Bool) (h : E ≤ E') : sub66 I E t ≤ sub66 I E' t := by
  unfold sub66; omega

theorem sub66_trasladacao (I E : Int) (hI : 0 ≤ I) : sub66 I E false ≤ sub66 I E true := by
  unfold sub66; simp; omega

/-- Subsídio para readaptação de habitação: expenses "até ao limite de 12 vezes o valor de 1,1 IAS"
(deci-cents). Source: Lei 98/2009 [corpo] art. 68 n.º 2 (vigor 1900-01-01) -/
def sub68 (I E : Int) : Int := min (E * 10) (I * 132)

/-- Subsídio de reabilitação profissional: expenses, capped at 1,1 IAS/month when the course is
not organised by the IEFP; at most 36 months.
Source: Lei 98/2009 [corpo] art. 69 n.ºs 3–4 (vigor 1900-01-01) -/
def sub69 (I E : Int) (iefp : Bool) : Int := if iefp then E * 10 else min (E * 10) (I * 11)
def sub69MaxMonths : Nat := 36

/-- Art. 47 n.º 2: the subsídio j) cumulated with a), b), c), i) "não podendo no seu conjunto
ultrapassar, mensalmente, … seis vezes o valor de 1,1 IAS" (deci-cents; `o` = the other benefits).
Reading A: only j) is cut. Reading B: the whole cumulated set is cut.
Source: Lei 98/2009 [corpo] art. 47 n.º 2 (vigor 1900-01-01) -/
def payA (I o j : Int) : Int := o + min j (max 0 (I * 66 - o))
def payB (I o j : Int) : Int := if j = 0 then o else min (o + j) (I * 66)

theorem payA_mono (I o j j' : Int) (h : j ≤ j') : payA I o j ≤ payA I o j' := by
  unfold payA; omega

theorem payA_never_below (I o j : Int) (hj : 0 ≤ j) : o ≤ payA I o j := by
  unfold payA; omega

/-- **Reading B is incoherent**: for a sinistrado whose indemnity already exceeds 6,6 IAS a month,
accepting any rehabilitation subsidy lowers his total income below what he gets without it —
penalising the rehabilitation that arts. 44 and 69 promote. Reading A never does. -/
theorem payB_penalizes (I o j : Int) (ho : I * 66 < o) (hj : 0 < j) :
    payB I o j < payB I o 0 ∧ o ≤ payA I o j := by
  unfold payB payA; simp; omega

/-- Prestação suplementar para assistência a terceira pessoa: the retribution paid to the assistant,
"tem como limite máximo o valor de 1,1 IAS" (deci-cents/month); suspended during hospitalisation
"por período de tempo superior a 30 dias" (simplified: the further art. 55 condition "durante o tempo
em que os custos corram por conta da entidade responsável" is assumed to hold, and the suspension is
applied to the whole period rather than only from day 31).
Source: Lei 98/2009 [corpo] art. 54 n.º 1, art. 120 n.º 1, art. 55 (vigor 1900-01-01) -/
def suplementar (I paid : Int) (hospDays : Nat) : Int :=
  if 30 < hospDays then 0 else min (paid * 10) (I * 11)

theorem suplementar_le (I paid : Int) (d : Nat) (hI : 0 ≤ I) : suplementar I paid d ≤ I * 11 := by
  unfold suplementar; split <;> omega

/-!
## 4. Remição (art. 75.º accidents; art. 135.º occupational diseases)

u6 as in §1; `M` = RMMG (monthly, cents; parameter). Modelling choices: one value `M` is used both
for n.º 1 (RMMG "em vigor no dia seguinte à data da alta") and n.º 2 a) (RMMG "em vigor à data da
autorização da remição"), which may differ in time; the remição by agreement of a foreign worker who
leaves Portugal (n.º 3) is not modelled, so "not redeemable" below means "not under n.ºs 1–2".
-/

/-- Six times the RMMG, u6. -/
def sixRMMG (M : Int) : Int := M * 6000000

/-- "É obrigatoriamente remida a pensão anual vitalícia devida a sinistrado com incapacidade
permanente parcial inferior a 30 % … desde que … o valor da pensão anual não seja superior a seis
vezes o valor da retribuição mínima mensal garantida".
Source: Lei 98/2009 [corpo] art. 75 n.º 1 (vigor 1900-01-01) -/
def mandatorySin (R g M : Int) : Prop := g < 30000 ∧ ippPension R g ≤ sixRMMG M

/-- Survivor (beneficiário legal) pensions: same value test, except the > 75 % disabled (n.º 4).
Source: Lei 98/2009 [corpo] art. 75 n.ºs 1, 4 (vigor 1900-01-01) -/
def mandatoryBenef (P M : Int) (disabled75 : Bool) : Prop := disabled75 = false ∧ P ≤ sixRMMG M

/-- Partial remição on request of an amount `x` (u6) of the pension: "a pensão anual sobrante não
pode ser inferior a seis vezes o valor da retribuição mínima mensal garantida" and "o capital da
remição não pode ser superior ao que resultaria de uma pensão calculada com base numa incapacidade de
30 %" — with a common positive capitalisation factor (art. 76: bases técnicas, not in scope), the
latter is `x ≤ ippPension R 30000`.
Source: Lei 98/2009 [corpo] art. 75 n.º 2 a)–b) (vigor 1900-01-01) -/
def partialOk (R g M x : Int) : Prop :=
  30000 ≤ g ∧ 0 < x ∧ sixRMMG M ≤ ippPension R g - x ∧ x ≤ ippPension R 30000

/-- **Cliff at 30 %.** If the 30 % pension does not exceed 6 RMMG, a 29,999 % incapacity must be
fully redeemed, whereas a 30 % one cannot be redeemed at all under n.ºs 1–2 (not even partially;
n.º 3, foreign worker leaving Portugal, aside). -/
theorem remicao_cliff_30 (R M : Int) (hR : 0 ≤ R) (h : ippPension R 30000 ≤ sixRMMG M) :
    mandatorySin R 29999 M ∧ ∀ x, ¬ partialOk R 30000 M x := by
  refine ⟨⟨by omega, Int.le_trans (ipp_mono hR (by omega)) h⟩, ?_⟩
  intro x ⟨_, hx, hs, _⟩; omega

/-- **Gap.** Below 30 % a pension above 6 RMMG is neither compulsorily nor optionally redeemable
(under n.ºs 1–2; n.º 3 aside). -/
theorem remicao_gap (R g M : Int) (hg : g < 30000) (h : sixRMMG M < ippPension R g) :
    ¬ mandatorySin R g M ∧ ∀ x, ¬ partialOk R g M x := by
  refine ⟨fun ⟨_, h'⟩ => by omega, fun x ⟨h', _⟩ => by omega⟩

/-- The gap is inhabited for every RMMG: a witness at 29,999 % with `R = 29·M + 1` cents a year
(in general, at 29,999 % the gap holds iff `R · 209993 > 6·10⁶ · M`, i.e. R > ≈ 28,57 RMMG/yr). -/
theorem remicao_gap_inhabited (M : Int) (hM : 0 ≤ M) :
    sixRMMG M < ippPension (29 * M + 1) 29999 := by
  unfold sixRMMG ippPension
  have : (29 * M + 1) * (7 * 29999) = 6089797 * M + 209993 := by
    rw [Int.add_mul, Int.one_mul, Int.mul_comm 29 M, Int.mul_assoc]; omega
  omega

/-- From 30 % on, partial remição is possible iff the pension exceeds 6 RMMG. -/
theorem partial_feasible_iff (R g M : Int) (hR : 0 < R) (hg : 30000 ≤ g) :
    (∃ x, partialOk R g M x) ↔ sixRMMG M < ippPension R g := by
  constructor
  · rintro ⟨x, -, hx, hs, -⟩; omega
  · intro h
    have h30 : 0 < ippPension R 30000 := by unfold ippPension; exact Int.mul_pos hR (by omega)
    refine ⟨min (ippPension R g - sixRMMG M) (ippPension R 30000), hg, by omega, by omega, by omega⟩

/-- Maximal partially redeemable amount (u6). -/
def maxRedeem (R g M : Int) : Int := min (ippPension R g - sixRMMG M) (ippPension R 30000)

theorem maxRedeem_mono (R g g' M : Int) (hR : 0 ≤ R) (h : g ≤ g') :
    maxRedeem R g M ≤ maxRedeem R g' M := by
  unfold maxRedeem; have := ipp_mono (R := R) hR h; omega

/-- **Art. 75 n.º 5 ("a pensão a remir é a global")**: two accidents each below 30 % whose global
degree reaches 30 % lose compulsory remição even if each pension alone would have qualified. -/
theorem remicao_global_flip (R M g1 g2 : Int) (hR : 0 ≤ R)
    (hg1 : g1 < 30000) (hg2 : g2 < 30000) (hglob : 30000 ≤ g1 + g2)
    (hsmall : ippPension R (g1 + g2) ≤ sixRMMG M) :
    mandatorySin R g1 M ∧ mandatorySin R g2 M ∧ ¬ mandatorySin R (g1 + g2) M ∧
    ∀ x, ¬ partialOk R (g1 + g2) M x := by
  refine ⟨⟨hg1, Int.le_trans (ipp_mono hR (by omega)) hsmall⟩,
    ⟨hg2, Int.le_trans (ipp_mono hR (by omega)) hsmall⟩, fun ⟨h, _⟩ => by omega, ?_⟩
  intro x ⟨_, hx, hs, _⟩; omega

/-- Doença profissional: "Pode ser parcialmente remida … desde que a pensão sobrante seja igual ou
superior a 50 % do valor de 1,1 IAS". The pension in Chapter III is monthly (arts. 115, 103), so
the threshold, annualised (×14), is 7,7 IAS; annual reading: 0,55 IAS. Thresholds in cents × 100
per year (`I` = IAS cents).
Source: Lei 98/2009 [corpo] art. 135 n.ºs 1–2 (vigor 1900-01-01) -/
def dpThresholdMonthly (I : Int) : Int := I * 770
def dpThresholdAnnual (I : Int) : Int := I * 55
/-- Art. 75 n.º 2 a) threshold, same units (6 RMMG per year). -/
def atThreshold (M : Int) : Int := M * 600

/-- Cross-regime comparison: under the monthly reading, the occupational-disease residual threshold
is below the accident one iff RMMG > 77/60 IAS (≈ 1,283 IAS; with the 2026 values it is ≈ 1,71),
and under the annual reading it is always far below. -/
theorem dp_vs_at_threshold (I M : Int) (hI : 0 ≤ I) (hM : I ≤ M) :
    (dpThresholdMonthly I < atThreshold M ↔ 77 * I < 60 * M) ∧
    dpThresholdAnnual I ≤ atThreshold M := by
  unfold dpThresholdMonthly atThreshold dpThresholdAnnual; omega

/-- Art. 135 n.º 1: "Pode ser remida … a pensão devida por doença profissional sem carácter
evolutivo, correspondente a incapacidade permanente parcial inferior a 30 %" — no value limit.
Source: Lei 98/2009 [corpo] art. 135 n.º 1 (vigor 1900-01-01) -/
def dpRedeemable (evolutivo : Bool) (g : Int) : Prop := evolutivo = false ∧ g < 30000

/-- A non-evolving occupational disease below 30 % is redeemable on request whatever the pension's
value, while an accident pension of the same degree above 6 RMMG is not (art. 75 n.ºs 1–2): same
incapacity, opposite answer depending on the cause. (The first conjunct is immediate from the
definition; the content is the accident side.) -/
theorem dp_at_divergence (R g M : Int) (hg : g < 30000) (h : sixRMMG M < ippPension R g) :
    dpRedeemable false g ∧ ¬ mandatorySin R g M ∧ ∀ x, ¬ partialOk R g M x :=
  ⟨⟨rfl, hg⟩, (remicao_gap R g M hg h).1, (remicao_gap R g M hg h).2⟩

/-!
## 5. Doenças profissionais: bonificação (art. 116.º) and IPATH (art. 115.º)
-/

/-- Eligibility for the 20 % bonus: the pensioner, "cessando a sua actividade profissional"
(`ceased`), is affected by "a) Pneumoconiose com grau … não inferior a 50 % … quando completar 50
anos; b) Doença profissional com … não inferior a 70 %, quando completar 50 anos; c) … não inferior a
80 %, independentemente da sua idade" (the radiographic condition of a) is a boolean `radio`;
suspended while the pensioner works exposed to the risk, art. 131).
Source: Lei 98/2009 [corpo] art. 116 n.º 1, art. 131 (vigor 1900-01-01) -/
def bonusEligible (ceased pneumo radio exposed : Bool) (g : Int) (age : Nat) : Prop :=
  ceased = true ∧ exposed = false ∧
  ((pneumo = true ∧ radio = true ∧ 50000 ≤ g ∧ 50 ≤ age) ∨ (70000 ≤ g ∧ 50 ≤ age) ∨ 80000 ≤ g)

theorem bonusEligible_mono (c p r e : Bool) (g g' : Int) (a a' : Nat) (hg : g ≤ g') (ha : a ≤ a') :
    bonusEligible c p r e g a → bonusEligible c p r e g' a' := by
  unfold bonusEligible
  rintro ⟨hc, he, h | h | h⟩
  · exact ⟨hc, he, Or.inl ⟨h.1, h.2.1, by omega, by omega⟩⟩
  · exact ⟨hc, he, Or.inr (Or.inl ⟨by omega, by omega⟩)⟩
  · exact ⟨hc, he, Or.inr (Or.inr (by omega))⟩

/-- From 80 % the age conditions of a) and b) are redundant (c) covers them). -/
theorem bonus_b_redundant_from_80 (c p r e : Bool) (g : Int) (a : Nat) (hg : 80000 ≤ g) :
    bonusEligible c p r e g a ↔ c = true ∧ e = false := by
  unfold bonusEligible
  exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, Or.inr (Or.inr hg)⟩⟩

/-- Bonified pension, ×5 (u6): `min (6·P, 5·Rref)` — "bonificada em 20 % do seu valor", "não pode
exceder o valor da retribuição de referência". The theorems below take the occupational-disease
pension `P` from the art. 48 n.º 3 percentages (art. 110 n.º 1: "percentagem legalmente fixada"
applied to the reference retribution) — a modelling choice.
Source: Lei 98/2009 [corpo] art. 116 n.ºs 1–2 (vigor 1900-01-01) -/
def bonified5 (Rref P : Int) : Int := min (6 * P) (5 * (Rref * 1000000))

/-- **The cap of 116 n.º 2 never binds for IPP or IPATH pensions** (1,2 × 70 % < 100 %)… -/
theorem bonus_cap_idle_ipp (R g r : Int) (hR : 0 ≤ R) (hg : g ≤ 100000) (hr : ipathOk r) :
    bonified5 R (ippPension R g) = 6 * ippPension R g ∧
    bonified5 R (ratePension R r) = 6 * ratePension R r := by
  unfold bonified5 ippPension ratePension; unfold ipathOk at hr
  have h1 := mulL hR (show 7 * g ≤ 700000 by omega)
  have h2 := mulL hR (show 10 * r ≤ 700000 by omega)
  constructor <;> omega

/-- …and binds for an IPA pension iff there is at least one pessoa a cargo. -/
theorem bonus_cap_binds_ipa_iff (R : Int) (k : Nat) (hR : 0 < R) :
    bonified5 R (ratePension R (ipaRate k)) < 6 * ratePension R (ipaRate k) ↔ 1 ≤ k := by
  unfold bonified5 ratePension
  have hb := ipaRate_bounds k
  constructor
  · intro h
    rcases Nat.lt_or_ge k 1 with hk | hk
    · have : ipaRate k = 80000 := by unfold ipaRate; omega
      rw [this] at h
      have := mulL (R := R) (by omega) (show (10 * 80000 : Int) ≤ 1000000 by omega)
      omega
    · exact hk
  · intro hk
    have : 90000 ≤ ipaRate k := by unfold ipaRate; omega
    have := mulLt hR (show (5 * 1000000 : Int) / 6 < 10 * ipaRate k by omega)
    have := mulL (R := R) (by omega) (show (6 * 833333 : Int) ≤ 5 * 1000000 by omega)
    have e : 6 * (R * (10 * ipaRate k)) > 5 * (R * 1000000) := by
      have := mulLt hR (show (5000000 : Int) < 6 * (10 * ipaRate k) by omega)
      rw [Int.mul_comm 6, Int.mul_assoc, Int.mul_comm _ 6]; omega
    omega

/-- Art. 115: "o montante da pensão mensal é fixado entre 50 % e 70 % da retribuição de referência"
— literal reading: monthly = r × Rref (Rref is annual, art. 111 n.º 1).
Source: Lei 98/2009 [corpo] art. 115 (vigor 1900-01-01) -/
def art115LiteralAnnual (Rref r : Int) : Int := 14 * (Rref * (10 * r))

/-- **The literal reading of art. 115 is incoherent**: paid 14 times (art. 103) it gives at least
7 × the annual reference retribution, above the cap that art. 116 n.º 2 sets even for the
*bonified* pension (and above the IPA maximum of 100 %). Only the reading "annual pension of
50–70 %, paid in 14 monthly instalments" (as in art. 48 n.º 3 b)) is coherent. -/
theorem art115_literal_incoherent (Rref r : Int) (hR : 0 < Rref) (hr : ipathOk r) :
    Rref * 1000000 * 7 ≤ art115LiteralAnnual Rref r := by
  unfold art115LiteralAnnual; unfold ipathOk at hr
  have := mulL (R := Rref) (by omega) (show (500000 : Int) ≤ 10 * r by omega)
  omega

/-!
## 6. Deadlines
-/

/-- Doença profissional, pensão por morte: "devida a partir do mês seguinte ao do falecimento … no
caso de ser requerida nos 12 meses imediatos ou a partir do mês seguinte ao do requerimento, em caso
contrário" (months as absolute month indices); application deadline 5 years (art. 151 n.º 2).
Source: Lei 98/2009 [corpo] art. 129 n.º 1, art. 151 n.º 2 (vigor 1900-01-01) -/
def deathPensionStart (death req : Nat) : Nat := if req ≤ death + 12 then death + 1 else req + 1
def deathRequestDeadlineMonths : Nat := 60

/-- **Cliff**: requesting in month 12 after the death loses nothing; one month later loses 13
monthly payments (the whole arrears), although the request is still well inside the 5-year term. -/
theorem death_request_cliff (d : Nat) :
    deathPensionStart d (d + 12) = d + 1 ∧ deathPensionStart d (d + 13) = d + 14 ∧
    d + 13 ≤ d + deathRequestDeadlineMonths := by
  simp [deathPensionStart, deathRequestDeadlineMonths]

/-- Months of pension lost by a late request (≥ 0), non-decreasing in the request month. -/
theorem death_start_mono (d r r' : Nat) (h : r ≤ r') :
    deathPensionStart d r ≤ deathPensionStart d r' := by
  unfold deathPensionStart; split <;> split <;> omega

/-- Recidiva: ITA is kept "entre a data da alta e a da nova baixa seguinte, se esta última vier a
ser dada no prazo de oito dias" (days between alta and new baixa).
Source: Lei 98/2009 [corpo] art. 24 n.º 2 b) (vigor 1900-01-01) -/
def recidivaGapCovered (gap : Nat) : Bool := gap ≤ 8

/-- Participation deadlines (hours): sinistrado → empregador 48 h (art. 86 n.º 1); empregador →
seguradora 24 h from knowledge (art. 87 n.º 1); empregador sem seguro → tribunal 8 days (art. 88 n.º
2, vigor 2024-11-10); inscrito marítimo 2 days (art. 89 n.º 3); seguradora → tribunal 8 days from
alta clínica (art. 90 n.º 1, vigor 2024-11-10).
Source: Lei 98/2009 [corpo] arts. 86–90 -/
def hSinistrado : Nat := 48
def hSeguradoraFromEmployer : Nat := 24
def hTribunalNoInsurance : Nat := 8 * 24
def hMaritimo : Nat := 2 * 24
def hSeguradoraTribunal : Nat := 8 * 24

/-- Worst-case chain with transferred responsibility: the employer's 24 h run "a partir da data
do conhecimento", so a victim using his whole 48 h (art. 86 n.º 1) delays the insurer's knowledge up
to 72 h after the accident — still well inside the 8-day term an uninsured employer has to report
to the court. -/
theorem participation_chain (t : Nat) (h : t ≤ hSinistrado) :
    t + hSeguradoraFromEmployer ≤ 72 ∧ t + hSeguradoraFromEmployer < hTribunalNoInsurance := by
  unfold hSinistrado hSeguradoraFromEmployer hTribunalNoInsurance at *; omega

/-- Art. 63: with no beneficiaries "reverte para o Fundo de Acidentes de Trabalho uma importância
igual ao triplo da retribuição anual"; art. 59 n.º 3: remarrying spouse receives "o triplo do valor
da pensão anual". (cents) Source: Lei 98/2009 [corpo] art. 63, art. 59 n.º 3 (vigor 1900-01-01) -/
def fatReversion (R : Int) : Int := 3 * R
def remarriageLump (P : Int) : Int := 3 * P

/-- A spouse's remarriage lump sum (3 × 30–40 % = 0,9–1,2 R) is always below the amount the FAT
receives when there is no beneficiary at all (3 R) (u5). -/
theorem remarriage_lt_fat (R : Int) (b : Bool) (hR : 0 < R) :
    remarriageLump (R * spouseRate b) < fatReversion R * 100000 := by
  unfold remarriageLump fatReversion spouseRate
  split <;> omega

end Law.SegSocial.AcidentesTrabalho
