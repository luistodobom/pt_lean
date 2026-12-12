import Law.Common

/-!
# Taxes on property: IMI, AIMI (CIMI, DL 287/2003 anexo) and IUC (Lei 22-A/2007 anexo2)

## (1) What is formalized (sources: `data/dre.sqlite3`)
CIMI — Código do IMI, `DL 287/2003` ctx `anexo` (NOT `anexo2`, which is the CIMT):
* art. 11-A (exemption for low-income owners: 2,3 × 14 IAS income, 10 × 14 IAS VPT) — `exempt11A`.
* art. 17 (rustic VPT = 20 × rendimento fundiário, rounded up to 10 €) — `vptRustic`.
* art. 38 n.º 1–2 (`Vt = Vc × A × Ca × Cl × Cq × Cv`, rounded up to the next 10 €) — `vptExact`, `vpt`.
* art. 38 n.º 5 (devolutos/ruínas: max of the art. 38 and art. 45 valuations) — `vpt38n5`.
* art. 39 (`Vc` = construction value + 25 %) — `vcOf`.
* art. 40 (`A = (Aa + 0,30·Ab)·Caj + 0,025·Ac + 0,005·Ad`) — `area40`, and the literal n.º 1 `area40Literal`.
* art. 42 n.º 1 (Cl ∈ [0,4; 3,5], 0,35 rural), art. 43 n.º 1 (Cq ∈ [0,5; 1,7]), art. 43 n.º 4 (the
  "localização e operacionalidade relativas" cap of 0,05 when `Vc × A < 250 000 €`) — `clValid`,
  `cqValid`, `cq43`.
* art. 44 (Cv as a function of age; the table itself is "ver documento original" in the DB, so it
  is a parameter assumed nonincreasing) — `vpt_antitone_age`.
* art. 45 (building plots: `Vc × A × Ca × Cl × %Veap`, %Veap ∈ [15 %, 45 %]) — `vpt45`.
* art. 112 n.º 1, 3, 4, 5, 6, 7, 8, 9, 12, 14, 17, 18, 19, 20 (IMI rates and municipal surcharges);
  art. 112-A (fixed deduction for dependants: 30/70/140 €); art. 112-B (devolutos in zonas de
  pressão urbanística: décuplo, +20 % per year, cap 20×, raised by 50 %/100 %).
* art. 113 n.º 6 and 135-L (no assessment below 10 €); art. 120 n.º 1 (1/2/3 installments at
  100 €/500 €); art. 138 (triennial VPT update; 75 % for housing); art. 140 (salvaguarda: yearly
  increase ≤ max(75 €, ⅓ of the difference)).
* AIMI, arts. 135-A … 135-F: 600 000 € deduction (singular persons and heranças indivisas), 0,7 %
  / 1 % (> 1 M€) / 1,5 % (> 2 M€) for singular persons, 0,4 % for legal persons, 0,7 % flat for
  heranças indivisas, joint option doubling deduction and brackets (135-D), company property for
  personal use of shareholders (135-F n.º 4), 7,5 % for tax-haven entities (135-F n.º 5),
  condomínio exclusion (135-C n.º 3 c)), devoluto exclusion from the deduction (135-C n.º 4).
IUC — Código do IUC, `Lei 22-A/2007` ctx `anexo2`, arts. 2, 7 n.º 5, 9, 10, 11, 12, 13, 14, 15:
  the full rate tables of categories A, B, C, D, E and the per-unit rates of F and G.

## (2) FINDINGS (all proved below)
AIMI
* **Brackets are on the gross sum, and the two readings differ by up to 4 800 €**
  (`aimi_gross_minus_net`, `aimi_readings_gap_max`, `aimi_readings_agree_below_1M`): 135-F n.º 2–3
  apply 1 %/1,5 % to the "valor tributável determinado nos termos do n.º 1 do artigo 135.º-C",
  i.e. *before* the 600 000 € deduction (gross reading), while n.º 1 applies 0,7 % after it. The
  alternative (brackets on the net value) charges less for every VPT sum above 1 M€, by exactly
  `0,3 %·(clip) + 0,5 %·(clip)` (`aimi_net_lt_gross_above_1M`), reaching 4 800 € from 2,6 M€ on.
* **No cliffs; marginal rate ≤ 1,5 %** (`aimiSing_lipschitz`, `aimiSing_mono`): under both readings
  one more cent of VPT never costs more than 1,5 % of it.
* **Joint taxation never costs more than separate** (`aimiJoint_le_separate`, both readings), and
  is exactly twice the tax of half the sum (`aimiJoint_double`).
* **Legal persons pay less than individuals above 1,2 M€** (`aimi_coletiva_lt_singular_iff`):
  0,4 % flat (no deduction) is strictly less than the individual schedule iff the VPT sum
  exceeds 1 200 000 €.
* **Shareholder-use property costs exactly 0,7 % × min(V, 600 000 €) more inside a company**
  (`aimi_n4_minus_singular`): 135-F n.º 4 copies the individual schedule but not the deduction.
* **Heranças indivisas escape the progressive rates** (`aimi_heranca_le_singular`,
  `aimi_heranca_gap`): 135-F n.º 2–3 apply only to "pessoa singular", so an undivided estate pays a
  flat 0,7 %; lifting the equiparação (135-E) can *raise* the tax (`aimi_135E_can_cost_more`).
* **Tax-haven rate dominates** (`aimi_offshore_ge`).
* **Condomínio cliff** (`aimi_condominio_cliff`): 135-C n.º 3 c) excludes a condomínio's unit only
  while its VPT ≤ 20 × annual IAS; one cent above, the whole value is taxed at 0,4 %.
* **10 € minimum cliff** (`aimi_minimum_cliff`): 135-L turns a 9,99 € assessment into 0.
IMI
* **Art. 112-B growth rule: three readings, very different** (`compound_cap_year`,
  `linear_cap_year`, `baseAdditive_cap_year`, `readings_year4`): "elevada ao décuplo, agravada,
  em cada ano subsequente, em mais 20 %" hits the 20× cap in the 5th year if compounding, the 6th
  if +20 % of the décuplo, and only the 51st if +20 % of the base rate (making the cap a dead
  letter). With the 112-B n.º 3 b) raised cap (40×): 9th / 16th / 151st year
  (`compound_cap40_year`, `linear_cap40_year`, `baseAdditive_cap40_year`).
* **112-B rates can exceed the tax-haven rate** (`devoluto112B_vs_offshore`): 20 × r > 7,5 % iff
  the municipal rate r > 0,375 %, and with the 112-B n.º 3 b) cap (40×) always (≥ 12 %).
* **Art. 112 n.º 20 must be read as raising only alínea b)** (`n20_readingB_coherent`,
  `n20_readingU_incoherent`): if "a majoração prevista no número anterior é elevada a 50 %"
  applied to both alíneas, legal persons' alojamento-local cap would *drop* from 100 % to 50 %.
* **Art. 112 n.º 9's 20 € floor breaks the "até ao triplo" cap** (`n9_floor_exceeds_triple_iff`):
  for abandoned forest plots with VPT ≤ 833,33 € the minimum coleta exceeds 3 × the base coleta
  (unboundedly as VPT → 0, `n9_floor_factor_example`).
* **Stacking n.º 6 and n.º 7** (`n6n7_additive_le_multiplicative`, `n6n7_gap`): the additive
  reading is lower than the multiplicative by exactly r·a·b; minimum rates 0,15 % vs 0,168 %;
  adding the n.º 12 reduction additively annihilates the tax (`n6n7n12_additive_zero`).
* **112-A deduction needs a clamp** (`ded112A_unclamped_negative`): with the minimum rate 0,3 %,
  140 € exceeds the whole IMI of any home with VPT < 46 666,67 € (`ded112A_absorbed_iff`); the
  clamped rule is antitone in dependants and monotone in VPT (`imiFam_antitone_dep`,
  `imiFam_mono_vpt`); marginal value of dependants is 30, 40, 70, 0 € (`ded112A_increments`).
* **Art. 11-A exemption cliff** (`exempt11A_cliff`): one cent above 140 IAS of global VPT loses
  the whole exemption: ≥ 0,3 % × 140 IAS of tax.
* **Art. 138 n.º 2 has an absurd literal reading** (`update138_literal_decreases`,
  `update138_increment_coherent`): "coeficiente correspondente a 75 % do fator" taken literally
  (0,75 × c) *reduces* the VPTs of art. 6 n.º 1 a), c), d) (housing, building plots, outros)
  whenever c < 4/3, i.e. in every realistic triennium; the
  "75 % of the increase" reading stays between 1 and c.
* **Salvaguarda (art. 140) always completes in 3 years** (`salvaguarda_three_years`) and never
  overshoots (`salvaguarda_le_new`).
* **Art. 43 n.º 4 creates a VPT cliff at Vc × A = 250 000 €** (`cq43_cliff`).
* **VPT range** (`vpt_range_34`): for fixed Vc, A, Ca, Cv the statutory ranges of Cl and Cq allow a
  34-fold spread of VPT; VPT is monotone in every factor (`vpt_mono`), antitone in age
  (`vpt_antitone_age`).
* **Art. 40 n.º 1 is not self-contained** (`area40Literal_ne`): read without the coefficients of
  n.º 2–4 it contradicts art. 45 n.º 1, which spells the same expression with 0,3/0,025/0,005;
  the land component is continuous and concave at 2 × implantation (`area40_land_step`).
IUC
* **Category C/D tables are not monotone in age** (`c_ax3_age_anomalies`, `d_ax4_age_anomalies`):
  e.g. C 3-axle 21–23 t non-pneumatic, first registration 1994–96 pays 499 € vs 462 € for the
  *older* 1991–93 and 426 € for 1997–99; D 4-axle < 23 t 1994–96 non-pneumatic pays 73 € < 75 €
  pneumatic (`d_ax4_pneu_anomaly`) — these look like transcription errors (all other cells obey
  "older ≥ newer" and "other suspension ≥ pneumatic", `c_d_motor_other_ok`, `c_artic_ok`,
  `d_artic_ok`).
* **Weight monotonicity holds in every column** of all 16 C/D heavy tables (`cd_weight_mono`) and
  D (hire) ≤ C (own account) cell by cell for motor vehicles (`d_lt_c_motor`).
* **C articulated table lacks a column** (`c_artic_9_columns`): 9 rates per row against D's 10;
  the "2000 e após, outro tipo de suspensão" rate is missing in the DB text.
* **Art. 2 n.º 1 c)/d): "com peso bruto superior a 2500 kg" qualifies only the mixed-use
  vehicles** (`cd_light_row1_dead_under_both`): if it also qualified goods vehicles, the
  "Até 2 500" rows of arts. 11–12 would be unreachable.
* **Category A favours diesel at every displacement** (`iucA_outros_le_gas`), and is monotone in
  displacement and newer-is-dearer (`iucA_mono_cc`, `iucA_year_order`).
* **Category B**: monotone (`iucB_mono`); WLTP brackets never cost more than NEDC for the same
  g/km (`iucB_wltp_le_nedc`); a 308,49 € cliff at 2 500 → 2 501 cm³ (`iucB_cc_cliff`).
* **Category F threshold vs art. 7 n.º 5 conversions** (`iucF_conversion_conflict`): 1 kW = 1,341
  HP and 1 HP = 0,7457 kW are not inverse; a 26,820 HP boat is ≥ 20 kW (taxable) with the first
  and < 20 kW (not taxable) with the second — and that is the only milli-HP value where they
  disagree. The threshold is a 59 € cliff (`iucF_cliff`).
* **Category G cap binds from 18 274 kg** (`iucG_cap_iff`).
* **Category E has no rate below 120 cm³** (`iucE_gap`) although art. 2 n.º 1 e) taxes all
  ciclomotores registered since 1992.

## (3) Deliberately left out
* The coefficient tables of arts. 40-A (Caj), 41 (Ca), 43 (Cq tables I/II), 44 (Cv) and the
  coefficients of IUC art. 10 n.º 3 are "ver documento original"/absent in the DB: they are
  parameters. The IAS value is a parameter.
* Rustic valuation arts. 18–36 (rendimento fundiário accounting) beyond art. 17's factor 20.
* Procedural articles (liquidação deadlines, reclamações, organismos), incidence definitions.
* Rounding of coletas to cents (statute silent); values are exact in units of 10⁻⁵ cent.
* AIMI deductions in IRS/IRC (135-I, 135-J) — they depend on the IRS/IRC coleta.
-/

namespace Law.Fiscal.Patrimonio

/-! ## Generic helpers -/

/-- `max 0 (x - t)`. -/
def hinge (x t : Int) : Int := max 0 (x - t)

/-- Step function over brackets with lower bounds: start at `d`, move to `v` whenever `lb ≤ w`. -/
def stepFn (w d : Nat) : List (Nat × Nat) → Nat
  | [] => d
  | (lb, v) :: rest => if lb ≤ w then stepFn w v rest else d

/-- Values nondecreasing along the bracket list, starting at `d`. -/
def AscFrom : Nat → List (Nat × Nat) → Bool
  | _, [] => true
  | d, (_, v) :: rest => d ≤ v && AscFrom v rest

theorem stepFn_ge : ∀ (w d : Nat) (l : List (Nat × Nat)), AscFrom d l = true → d ≤ stepFn w d l
  | _, _, [], _ => Nat.le_refl _
  | w, d, (lb, v) :: rest, h => by
    simp only [AscFrom, Bool.and_eq_true, decide_eq_true_eq] at h
    simp only [stepFn]
    split
    · exact Nat.le_trans h.1 (stepFn_ge w v rest h.2)
    · exact Nat.le_refl _

/-- Any step function with ascending values is monotone (lower bounds need not be sorted). -/
theorem stepFn_mono : ∀ (d : Nat) (l : List (Nat × Nat)), AscFrom d l = true →
    ∀ {w w' : Nat}, w ≤ w' → stepFn w d l ≤ stepFn w' d l
  | _, [], _, _, _, _ => Nat.le_refl _
  | d, (lb, v) :: rest, h, w, w', hw => by
    have h' := h
    simp only [AscFrom, Bool.and_eq_true, decide_eq_true_eq] at h'
    simp only [stepFn]
    by_cases h1 : lb ≤ w
    · rw [if_pos h1, if_pos (Nat.le_trans h1 hw)]
      exact stepFn_mono v rest h'.2 hw
    · rw [if_neg h1]
      split
      · exact Nat.le_trans h'.1 (stepFn_ge w' v rest h'.2)
      · exact Nat.le_refl _

/-! ## CIMI — valuation of urban property (arts. 38–46) and rustic property (art. 17) -/

namespace CIMI

/-- Round up to the next 10 € (1 000 cents).
Source: DL 287/2003 [anexo] art. 38 n.º 2 (vigor 2023-10-07); art. 17 (vigor 1900-01-01) -/
def ceil10 (x : Nat) : Nat := (x + 999) / 1000 * 1000

theorem ceil10_ge (x : Nat) : x ≤ ceil10 x := by unfold ceil10; omega
theorem ceil10_lt (x : Nat) : ceil10 x < x + 1000 := by unfold ceil10; omega
theorem ceil10_mono {x y : Nat} (h : x ≤ y) : ceil10 x ≤ ceil10 y := by unfold ceil10; omega

/-- Rustic VPT = 20 × rendimento fundiário (cents), rounded up to 10 €.
Source: DL 287/2003 [anexo] art. 17 (vigor 1900-01-01) -/
def vptRustic (rf : Nat) : Nat := ceil10 (20 * rf)

theorem vptRustic_bounds (rf : Nat) : 20 * rf ≤ vptRustic rf ∧ vptRustic rf < 20 * rf + 1000 :=
  ⟨ceil10_ge _, ceil10_lt _⟩

/-- Vc = average construction value per m² + 25 % (land of implantation).
Source: DL 287/2003 [anexo] art. 39 n.º 1 (vigor 2021-01-01) -/
def vcOf (cm : Nat) : Nat := cm + cm / 4

theorem vcOf_exact (cm : Nat) (h : cm % 4 = 0) : 4 * vcOf cm = 5 * cm := by unfold vcOf; omega

/-- Land components: Ac = free land up to 2 × implantation; Ad = the excess.
Source: DL 287/2003 [anexo] art. 40 n.º 4 (vigor 2007-01-01) -/
def acOf (free impl : Nat) : Nat := min free (2 * impl)
def adOf (free impl : Nat) : Nat := free - 2 * impl

/-- `A` of art. 40, scaled by 10⁹: areas in milli-m², `caj` in thousandths.
`A = (Aa + 0,30·Ab)·Caj + 0,025·Ac + 0,005·Ad`.
Source: DL 287/2003 [anexo] art. 40 n.º 1–4 (vigor 2007-01-01) -/
def area40 (aa ab caj free impl : Nat) : Nat :=
  (1000 * aa + 300 * ab) * caj + 25000 * acOf free impl + 5000 * adOf free impl

/-- The same expression as spelled out in art. 45 n.º 1 for building plots
(`A = [Aa + Ab × 0,3] × Caj + Ac × 0,025 + Ad × 0,005`), scaled identically.
Source: DL 287/2003 [anexo] art. 45 n.º 1 (vigor 2021-01-01) -/
def area45 (aa ab caj free impl : Nat) : Nat :=
  (1000 * aa + 300 * ab) * caj + 25000 * acOf free impl + 5000 * adOf free impl

/-- Art. 40 n.º 1 read in isolation: `A = (Aa + Ab) × Caj + Ac + Ad`.
Source: DL 287/2003 [anexo] art. 40 n.º 1 (vigor 2007-01-01) -/
def area40Literal (aa ab caj free impl : Nat) : Nat :=
  (1000 * aa + 1000 * ab) * caj + 1000000 * (acOf free impl + adOf free impl)

/-- FINDING: the literal n.º 1 disagrees with art. 45 as soon as there are dependent areas or
free land; only with the coefficients of n.º 2–4 do arts. 40 and 45 coincide. -/
theorem area40Literal_ne (aa ab caj free impl : Nat) (hc : 0 < caj) (h : 0 < ab ∨ 0 < free) :
    area40 aa ab caj free impl < area40Literal aa ab caj free impl := by
  unfold area40 area40Literal acOf adOf
  have h1 : (1000 * aa + 300 * ab) * caj ≤ (1000 * aa + 1000 * ab) * caj :=
    Nat.mul_le_mul_right _ (by omega)
  rcases h with h | h
  · have : (1000 * aa + 300 * ab) * caj < (1000 * aa + 1000 * ab) * caj :=
      Nat.mul_lt_mul_of_pos_right (by omega) hc
    omega
  · omega

theorem area40_eq_area45 : area40 = area45 := rfl

/-- The land component is continuous at 2 × implantation: each extra milli-m² adds 25 (below)
or 5 (above) — never a jump, and the marginal weight drops (concavity). -/
theorem area40_land_step (aa ab caj free impl : Nat) :
    area40 aa ab caj (free + 1) impl - area40 aa ab caj free impl =
      (if free < 2 * impl then 25000 else 5000) := by
  unfold area40 acOf adOf
  split <;> omega

theorem area40_mono_free (aa ab caj impl : Nat) {f f' : Nat} (h : f ≤ f') :
    area40 aa ab caj f impl ≤ area40 aa ab caj f' impl := by
  unfold area40 acOf adOf; omega

theorem area40_mono_aa (ab caj free impl : Nat) {a a' : Nat} (h : a ≤ a') :
    area40 a ab caj free impl ≤ area40 a' ab caj free impl := by
  unfold area40
  have : (1000 * a + 300 * ab) * caj ≤ (1000 * a' + 300 * ab) * caj :=
    Nat.mul_le_mul_right _ (by omega)
  omega

/-- Exact VPT (art. 38 n.º 1) as a product: `vcA` = Vc × A in the units above; coefficients in
thousandths. Source: DL 287/2003 [anexo] art. 38 n.º 1 (vigor 2023-10-07) -/
def vptExact (vcA ca cl cq cv : Nat) : Nat := vcA * ca * cl * cq * cv

/-- Rounded VPT in cents: `vcA` is in cents × 10⁹ (Vc in cents/m², A scaled by 10⁹) and four
coefficients in thousandths, so divide by 10²¹, then round up to 10 €.
Source: DL 287/2003 [anexo] art. 38 n.º 1–2 (vigor 2023-10-07) -/
def vpt (vcA ca cl cq cv : Nat) : Nat :=
  ceil10 ((vptExact vcA ca cl cq cv + 10 ^ 21 - 1) / 10 ^ 21)

/-- VPT is monotone in every factor of art. 38 (and so is its rounding). -/
theorem vpt_mono {v v' ca ca' cl cl' cq cq' cv cv' : Nat} (h1 : v ≤ v') (h2 : ca ≤ ca')
    (h3 : cl ≤ cl') (h4 : cq ≤ cq') (h5 : cv ≤ cv') :
    vpt v ca cl cq cv ≤ vpt v' ca' cl' cq' cv' := by
  unfold vpt vptExact
  apply ceil10_mono
  apply Nat.div_le_div_right
  have := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul h1 h2) h3) h4) h5
  omega

/-- Cl range. Source: DL 287/2003 [anexo] art. 42 n.º 1 (vigor 2012-01-01) -/
def clValid (rural : Bool) (cl : Nat) : Prop := (if rural then 350 else 400) ≤ cl ∧ cl ≤ 3500

/-- Cq range. Source: DL 287/2003 [anexo] art. 43 n.º 1 (vigor 2016-08-09) -/
def cqValid (cq : Nat) : Prop := 500 ≤ cq ∧ cq ≤ 1700

/-- FINDING: for fixed Vc·A, Ca, Cv, the statutory ranges of Cl and Cq allow a 34-fold spread
of VPT (3,5 × 1,7 / (0,35 × 0,5) = 34), and no more. -/
theorem vpt_range_34 (v ca cv cl cq cl' cq' : Nat) (r r' : Bool) (h : clValid r cl) (hq : cqValid cq)
    (h' : clValid r' cl') (hq' : cqValid cq') :
    vptExact v ca cl' cq' cv ≤ 34 * vptExact v ca cl cq cv := by
  unfold clValid at h h'; unfold cqValid at hq hq'
  have hcl : 350 ≤ cl := by split at h <;> omega
  have hcl' : cl' ≤ 3500 := h'.2
  have key : cl' * cq' ≤ 34 * (cl * cq) := by
    have a : cl' * cq' ≤ 3500 * 1700 := Nat.mul_le_mul hcl' hq'.2
    have b : 350 * 500 ≤ cl * cq := Nat.mul_le_mul hcl hq.1
    omega
  unfold vptExact
  have e1 : v * ca * cl' * cq' * cv = (v * ca * cv) * (cl' * cq') := by grind
  have e2 : 34 * (v * ca * cl * cq * cv) = (v * ca * cv) * (34 * (cl * cq)) := by grind
  rw [e1, e2]
  exact Nat.mul_le_mul_left _ key

theorem vpt_range_34_attained : vptExact 1 1 3500 1700 1 = 34 * vptExact 1 1 350 500 1 := by decide

/-- Art. 44: if the Cv table is nonincreasing in age, VPT is antitone in age. -/
theorem vpt_antitone_age (cvT : Nat → Nat) (hT : ∀ a b, a ≤ b → cvT b ≤ cvT a)
    (v ca cl cq : Nat) {a b : Nat} (h : a ≤ b) :
    vpt v ca cl cq (cvT b) ≤ vpt v ca cl cq (cvT a) :=
  vpt_mono (Nat.le_refl _) (Nat.le_refl _) (Nat.le_refl _) (Nat.le_refl _) (hT a b h)

/-- Cq per art. 43 n.º 1 and 4: `base` = 1 + other majorations − minorations (thousandths),
`lor` = the claimed "localização e operacionalidade relativas" majoration, `capL` the table
cap (a parameter: the table is not in the DB). When Vc × A < 250 000 € the cap is 0,05.
The result is clamped to [0,5; 1,7]. `vcA` is in cents × 10⁹.
Source: DL 287/2003 [anexo] art. 43 n.º 1, 4 (vigor 2016-08-09) -/
def cq43 (capL base lor vcA : Nat) : Nat :=
  max 500 (min 1700 (base + min lor (if vcA < 25000000 * 10 ^ 9 then 50 else capL)))

theorem cq43_valid (capL base lor vcA : Nat) : cqValid (cq43 capL base lor vcA) := by
  unfold cqValid cq43; split <;> omega

/-- FINDING (art. 43 n.º 4 cliff): crossing Vc × A = 250 000 € (one unit) lifts the LOR cap from
0,05 to `capL`; with `base + capL ≤ 1,7` the exact VPT jumps by at least
`250 000 € × (capL − 50) × Ca·Cl·Cv` — a discontinuity, not a gradual change. -/
theorem cq43_cliff (capL base ca cl cv : Nat) (hL : 50 ≤ capL) (hb : 500 ≤ base)
    (hc : base + capL ≤ 1700) :
    let t := 25000000 * 10 ^ 9
    vptExact t ca cl (cq43 capL base capL t) cv - vptExact (t - 1) ca cl (cq43 capL base capL (t - 1)) cv
      ≥ t * ca * cl * (capL - 50) * cv := by
  intro t
  have e1 : cq43 capL base capL t = base + capL := by
    unfold cq43; simp only [t]; rw [if_neg (by omega)]; omega
  have e2 : cq43 capL base capL (t - 1) = base + 50 := by
    unfold cq43; simp only [t]; rw [if_pos (by omega)]; omega
  rw [e1, e2]
  unfold vptExact
  have hle : (t - 1) * ca * cl * (base + 50) * cv ≤ t * ca * cl * (base + 50) * cv :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _
      (Nat.mul_le_mul_right _ (Nat.sub_le t 1))))
  have split : t * ca * cl * (base + capL) * cv
      = t * ca * cl * (base + 50) * cv + t * ca * cl * (capL - 50) * cv := by
    rw [show base + capL = (base + 50) + (capL - 50) by omega, Nat.mul_add, Nat.add_mul]
  omega

/-- Building plots: `Vt = Vc × A × Ca × Cl × %Veap`, %Veap in milli-percent of 100 (15–45 %).
Source: DL 287/2003 [anexo] art. 45 n.º 1–2 (vigor 2021-01-01) -/
def vpt45 (vcA ca cl veap : Nat) : Nat := vcA * ca * cl * veap
def veapValid (veap : Nat) : Prop := 150 ≤ veap ∧ veap ≤ 450

/-- Art. 38 n.º 5: devolutos/ruins (on the municipality's request) take the higher valuation.
Source: DL 287/2003 [anexo] art. 38 n.º 5 (vigor 2023-10-07) -/
def vpt38n5 (v38 v45 : Nat) : Nat := max v38 v45

/-- A plot's value can never exceed 45 % of an otherwise identical building with Cq = Cv = 1:
the art. 45 formula is the art. 38 one with Cq·Cv replaced by %Veap ≤ 0,45. -/
theorem vpt45_le_building (v ca cl veap : Nat) (h : veapValid veap) :
    vpt45 v ca cl veap * 1000 ≤ 450 * vptExact v ca cl 1000 1000 := by
  unfold vpt45 vptExact veapValid at *
  have : v * ca * cl * veap ≤ v * ca * cl * 450 := Nat.mul_le_mul_left _ h.2
  have e : v * ca * cl * 1000 * 1000 = v * ca * cl * 1000000 := by
    rw [Nat.mul_assoc (v * ca * cl)]
  rw [e]
  have : v * ca * cl * veap * 1000 ≤ v * ca * cl * 450 * 1000 := Nat.mul_le_mul_right _ this
  have e2 : 450 * (v * ca * cl * 1000000) = v * ca * cl * 450 * 1000 * 1000 := by
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [e2]; exact Nat.le_trans this (Nat.le_mul_of_pos_right _ (by decide))

/-! ### Art. 138 — triennial update -/

/-- Commercial etc. (art. 6 n.º 1 b)): factor `c` (thousandths). Housing, building plots and
"outros" (art. 6 n.º 1 a), c), d); n.º 2): "um coeficiente correspondente a
75 % do fator de atualização". Literal reading: `0,75·c`; increment reading: `1 + 0,75·(c − 1)`.
Source: DL 287/2003 [anexo] art. 138 n.º 1–2 (vigor 2016-03-31) -/
def update138Literal (c : Nat) : Nat := 3 * c / 4
def update138Increment (c : Nat) : Nat := 1000 + 3 * (c - 1000) / 4

/-- FINDING: the literal reading lowers the VPT of housing, building plots and "outros" whenever the monetary coefficient is < 4/3
(i.e. under 33 % cumulative inflation in three years). -/
theorem update138_literal_decreases (c : Nat) (h : c < 1333) : update138Literal c < 1000 := by
  unfold update138Literal; omega

theorem update138_increment_coherent (c : Nat) (h : 1000 ≤ c) :
    1000 ≤ update138Increment c ∧ update138Increment c ≤ c := by
  unfold update138Increment; omega

end CIMI

/-! ## IMI rates (arts. 112, 112-A, 112-B) and payment rules -/

namespace IMI

/-- Rates in milli-percent. Source: DL 287/2003 [anexo] art. 112 n.º 1 a), c) (vigor 2023-10-07) -/
def rateRustic : Int := 800
def urbanMin : Int := 300
def urbanMax : Int := 450
/-- Source: DL 287/2003 [anexo] art. 112 n.º 18 (vigor 2023-10-07) -/
def urbanMaxPAEL : Int := 500
/-- Source: DL 287/2003 [anexo] art. 112 n.º 4 (vigor 2023-10-07) -/
def rateOffshore : Int := 7500

/-- A municipal urban rate is valid (n.º 1 c), 5, 18). -/
def urbanValid (pael : Bool) (r : Int) : Prop := urbanMin ≤ r ∧ r ≤ (if pael then urbanMaxPAEL else urbanMax)

/-- Default rate if the deliberation is not communicated by 31 December.
Source: DL 287/2003 [anexo] art. 112 n.º 14 (vigor 2023-10-07) -/
def effectiveRate (communicated : Bool) (r : Int) : Int := if communicated then r else urbanMin

/-- Tax-haven rate (n.º 4) does not apply to individuals (n.º 17).
Source: DL 287/2003 [anexo] art. 112 n.º 4, 17 (vigor 2023-10-07) -/
def baseRate (offshore singular : Bool) (r : Int) : Int :=
  if offshore && !singular then rateOffshore else r

/-- Devolutos/ruínas: triple. Source: DL 287/2003 [anexo] art. 112 n.º 3 (vigor 2023-10-07) -/
def rateDevoluto (r : Int) : Int := 3 * r

theorem triple_below_offshore (p : Bool) (r : Int) (h : urbanValid p r) : rateDevoluto r < rateOffshore := by
  unfold urbanValid rateDevoluto rateOffshore urbanMin urbanMaxPAEL urbanMax at *; split at h <;> omega

/-! ### Art. 112-B: the three readings of "agravada, em cada ano subsequente, em mais 20 %" -/

/-- Multiplier of the base rate in year `k` (k = 0: first year, décuplo), uncapped, scaled so the
statements stay in ℕ:
* compound: `10 · 1,2^k`  — compare `10·12^k` with `cap·10^k`;
* linear (+20 % of the décuplo, i.e. +2 per year): `10 + 2k`;
* base-additive (+20 % of the base rate, +0,2 per year): `10 + k/5`, scaled ×5: `50 + k`.
Source: DL 287/2003 [anexo] art. 112-B n.º 1 a)–b) (vigor 2023-10-07) -/
def compoundReaches (cap k : Nat) : Prop := cap * 10 ^ k ≤ 10 * 12 ^ k
def linearMult (k : Nat) : Nat := 10 + 2 * k
def baseAdditiveMult5 (k : Nat) : Nat := 50 + k

instance (cap k : Nat) : Decidable (compoundReaches cap k) := by unfold compoundReaches; infer_instance

private theorem compound_step (cap n : Nat) (h : cap * 10 ^ n ≤ 10 * 12 ^ n) :
    cap * 10 ^ (n + 1) ≤ 10 * 12 ^ (n + 1) := by
  rw [Nat.pow_succ, Nat.pow_succ]
  have := Nat.mul_le_mul_right 10 h
  have : 10 * 12 ^ n * 10 ≤ 10 * 12 ^ n * 12 := Nat.mul_le_mul_left _ (by decide)
  rw [← Nat.mul_assoc]; omega

private theorem compound_from (cap k0 : Nat) (h0 : compoundReaches cap k0) :
    ∀ j, compoundReaches cap (k0 + j)
  | 0 => h0
  | j + 1 => compound_step cap (k0 + j) (compound_from cap k0 h0 j)

/-- FINDING: compounding reaches the 20× cap in year index 4 (the 5th year) and not before. -/
theorem compound_cap_year (k : Nat) : compoundReaches 20 k ↔ 4 ≤ k := by
  constructor
  · intro h
    match k, h with
    | 0, h | 1, h | 2, h | 3, h => exact absurd h (by decide)
    | k + 4, _ => omega
  · intro h
    obtain ⟨j, rfl⟩ : ∃ j, k = 4 + j := ⟨k - 4, by omega⟩
    exact compound_from 20 4 (by decide) j

/-- With the 112-B n.º 3 b) raised cap (+100 %, 40×): year index 8 (the 9th year). -/
theorem compound_cap40_year (k : Nat) : compoundReaches 40 k ↔ 8 ≤ k := by
  constructor
  · intro h
    match k, h with
    | 0, h | 1, h | 2, h | 3, h | 4, h | 5, h | 6, h | 7, h => exact absurd h (by decide)
    | k + 8, _ => omega
  · intro h
    obtain ⟨j, rfl⟩ : ∃ j, k = 8 + j := ⟨k - 8, by omega⟩
    exact compound_from 40 8 (by decide) j

theorem linear_cap_year (k : Nat) : 20 ≤ linearMult k ↔ 5 ≤ k := by unfold linearMult; omega
theorem linear_cap40_year (k : Nat) : 40 ≤ linearMult k ↔ 15 ≤ k := by unfold linearMult; omega
theorem baseAdditive_cap_year (k : Nat) : 20 * 5 ≤ baseAdditiveMult5 k ↔ 50 ≤ k := by
  unfold baseAdditiveMult5; omega
theorem baseAdditive_cap40_year (k : Nat) : 40 * 5 ≤ baseAdditiveMult5 k ↔ 150 ≤ k := by
  unfold baseAdditiveMult5; omega

/-- In the 5th year (k = 4) the three readings give 20 (capped from 20,736), 18 and 10,8 times
the base rate. -/
theorem readings_year4 : compoundReaches 20 4 ∧ linearMult 4 = 18 ∧ baseAdditiveMult5 4 * 2 = 108 := by
  decide

/-- FINDING: the capped 112-B rate (20× the municipal rate) exceeds the 7,5 % tax-haven rate iff
the municipal rate exceeds 0,375 %; with the n.º 3 b) cap (40×) it always does (≥ 12 %). -/
theorem devoluto112B_vs_offshore (p : Bool) (r : Int) (h : urbanValid p r) :
    (20 * r > rateOffshore ↔ r > 375) ∧ 40 * r ≥ 12000 ∧ 40 * r > rateOffshore := by
  unfold urbanValid urbanMin rateOffshore at *; omega

/-! ### Art. 112 n.º 19–20: majorations in zonas de pressão urbanística -/

/-- Maximum majoration (percent) for alojamento local (`al`) or vacant housing, by whether the
owner is a legal person. Reading B: n.º 20 raises only alínea b) (25 % → 50 %). Reading U:
n.º 20 sets "a majoração" (both alíneas) to 50 %.
Source: DL 287/2003 [anexo] art. 112 n.º 19 a)–b), 20 (vigor 2023-10-07) -/
def cap19B (al coletiva : Bool) : Nat := if al then 100 else if coletiva then 50 else 25
def cap19U (al coletiva : Bool) : Nat := if coletiva then 50 else if al then 100 else 25

/-- FINDING: only reading B honours "é elevada": legal persons' caps are ≥ individuals'. -/
theorem n20_readingB_coherent (al : Bool) : cap19B al false ≤ cap19B al true := by
  cases al <;> decide

theorem n20_readingU_incoherent : cap19U true true < cap19U true false := by decide

/-! ### Art. 112 n.º 9: abandoned forest plots -/

/-- Coleta (units 10⁻⁵ cent) with the n.º 9 majoration `m` (≤ 3, "até ao triplo") and the 20 € floor.
Source: DL 287/2003 [anexo] art. 112 n.º 1 a), 9 (vigor 2023-10-07) -/
def coletaN9 (vpt m : Int) : Int := max (2000 * 100000) (vpt * rateRustic * m)

/-- FINDING: the floor makes the effective factor exceed the triple iff VPT ≤ 833,33 €. -/
theorem n9_floor_exceeds_triple_iff (vpt : Int) (h : 0 ≤ vpt) :
    coletaN9 vpt 3 > 3 * (vpt * rateRustic) ↔ vpt ≤ 83333 := by
  unfold coletaN9 rateRustic; omega

/-- E.g. a 100 € forest plot: base coleta 0,80 €, majorated coleta 20 € — 25×. -/
theorem n9_floor_factor_example : coletaN9 10000 3 = 25 * (10000 * rateRustic) := by decide

/-! ### Art. 112 n.º 6, 7, 12: stacking of municipal reductions -/

/-- n.º 6 (up to −30 %) and n.º 7 (up to −20 %, "cumulativa"): multiplicative vs additive
stacking, scaled by 10⁴. Source: DL 287/2003 [anexo] art. 112 n.º 6, 7 (vigor 2023-10-07) -/
def stackMult (r a b : Int) : Int := r * (100 - a) * (100 - b)
def stackAdd (r a b : Int) : Int := r * 100 * (100 - a - b)

theorem n6n7_gap (r a b : Int) : stackMult r a b - stackAdd r a b = r * a * b := by
  unfold stackMult stackAdd; grind

theorem n6n7_additive_le_multiplicative (r a b : Int) (hr : 0 ≤ r) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    stackAdd r a b ≤ stackMult r a b := by
  have := n6n7_gap r a b
  have : 0 ≤ r * a * b := Int.mul_nonneg (Int.mul_nonneg hr ha) hb
  omega

/-- Minimum effective urban rate: 0,168 % (multiplicative) vs 0,15 % (additive). -/
theorem n6n7_min_rates : stackMult urbanMin 30 20 = 168 * 10000 ∧ stackAdd urbanMin 30 20 = 150 * 10000 := by
  decide

/-- If n.º 12 (up to −50 %) also stacked additively with n.º 6 and 7 (i.e. the second reduction
is 20 % + 50 %), the rate would vanish. (Pure arithmetic on the additive reading.) -/
theorem n6n7n12_additive_zero (r : Int) : stackAdd r 30 (20 + 50) = 0 := by
  unfold stackAdd; omega

/-! ### Art. 112-A: IMI familiar -/

/-- Fixed deduction (cents) by number of dependants.
Source: DL 287/2003 [anexo] art. 112-A n.º 1 (vigor 2023-10-07) -/
def ded112A (n : Nat) : Int := if n = 0 then 0 else if n = 1 then 3000 else if n = 2 then 7000 else 14000

/-- IMI after the deduction, clamped at 0 (units 10⁻⁵ cent). -/
def imiFam (vpt r : Int) (n : Nat) : Int := max 0 (vpt * r - ded112A n * 100000)
/-- The unclamped literal subtraction. -/
def imiFamRaw (vpt r : Int) (n : Nat) : Int := vpt * r - ded112A n * 100000

theorem ded112A_mono {n m : Nat} (h : n ≤ m) : ded112A n ≤ ded112A m := by
  unfold ded112A; split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem ded112A_increments :
    ded112A 1 - ded112A 0 = 3000 ∧ ded112A 2 - ded112A 1 = 4000 ∧ ded112A 3 - ded112A 2 = 7000 ∧
    ∀ n, 3 ≤ n → ded112A (n + 1) = ded112A n := by
  refine ⟨by decide, by decide, by decide, fun n h => ?_⟩
  unfold ded112A; split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem imiFam_antitone_dep (vpt r : Int) {n m : Nat} (h : n ≤ m) : imiFam vpt r m ≤ imiFam vpt r n := by
  have := ded112A_mono h; unfold imiFam; omega

theorem imiFam_mono_vpt (r : Int) (hr : 0 ≤ r) (n : Nat) {v v' : Int} (h : v ≤ v') :
    imiFam v r n ≤ imiFam v' r n := by
  have := Int.mul_le_mul_of_nonneg_right h hr; unfold imiFam; omega

/-- FINDING: the literal subtraction can be negative at a valid rate: a 40 000 € home at 0,3 %
owes 120 € of IMI but the 3-dependant deduction is 140 €. -/
theorem ded112A_unclamped_negative : imiFamRaw 4000000 urbanMin 3 < 0 := by decide

/-- The 140 € deduction is fully absorbed at the minimum rate iff VPT ≥ 46 666,67 €. -/
theorem ded112A_absorbed_iff (vpt : Int) : imiFamRaw vpt urbanMin 3 ≥ 0 ↔ vpt ≥ 4666667 := by
  unfold imiFamRaw ded112A urbanMin; simp; omega

/-! ### Art. 11-A exemption, arts. 113 n.º 6, 120, 140 -/

/-- Exemption test: income ≤ 2,3 × 14 IAS and global VPT ≤ 10 × 14 IAS (all in cents).
Source: DL 287/2003 [anexo] art. 11-A n.º 1 (vigor 2024-01-01) -/
def exempt11A (ias income vptGlobal : Int) : Bool :=
  decide (10 * income ≤ 23 * 14 * ias) && decide (vptGlobal ≤ 10 * 14 * ias)

/-- MODELLING CHOICE: the owner's only property is the exempt home, so the global VPT tested in
n.º 1 equals the VPT of the taxed property. -/
def imi11A (ias income vpt r : Int) : Int := if exempt11A ias income vpt then 0 else vpt * r

/-- FINDING (cliff): for an owner whose only property is the home, one cent of VPT over 140 IAS
costs at least 0,3 % × 140 IAS. -/
theorem exempt11A_cliff (ias income r : Int) (hi : 10 * income ≤ 23 * 14 * ias) (hr : 300 ≤ r)
    (hias : 0 ≤ ias) :
    imi11A ias income (140 * ias) r = 0 ∧
    imi11A ias income (140 * ias + 1) r ≥ 300 * (140 * ias) := by
  unfold imi11A exempt11A
  constructor
  · have h0 : 140 * ias ≤ 10 * 14 * ias := by omega
    simp only [decide_eq_true hi, decide_eq_true h0, Bool.and_self, if_true]
  · have h1 : ¬ (140 * ias + 1 ≤ 10 * 14 * ias) := by omega
    simp only [h1, decide_false, Bool.and_false, Bool.false_eq_true, if_false]
    have : (140 * ias + 1) * 300 ≤ (140 * ias + 1) * r := Int.mul_le_mul_of_nonneg_left hr (by omega)
    omega

/-- Number of installments. Source: DL 287/2003 [anexo] art. 120 n.º 1 (vigor 2020-04-01) -/
def installments (c : Int) : Nat := if c ≤ 10000 then 1 else if c ≤ 50000 then 2 else 3

theorem installments_mono {c c' : Int} (h : c ≤ c') : installments c ≤ installments c' := by
  unfold installments; split <;> split <;> (try split) <;> (try split) <;> omega

/-- No assessment below 10 €. Source: DL 287/2003 [anexo] art. 113 n.º 6 (vigor 2019-01-01);
same rule for AIMI in art. 135-L (vigor 1900-01-01). -/
def collected (c : Int) : Int := if c < 1000 then 0 else c

theorem minimum_cliff : collected 999 = 0 ∧ collected 1000 = 1000 := by decide

/-- Salvaguarda, scaled ×3 (units ⅓ cent): yearly cap = previous + max(75 €, ⅓ × difference).
Source: DL 287/2003 [anexo] art. 140 n.º 1 (vigor 2016-03-31) -/
def salvStep (old new : Int) (prev3 : Int) : Int := min (3 * new) (prev3 + max (3 * 7500) (new - old))

def salvYear (old new : Int) : Nat → Int
  | 0 => 3 * old
  | k + 1 => salvStep old new (salvYear old new k)

/-- FINDING: the phase-in is complete after at most three years, for every old/new coleta (no
hypothesis `old ≤ new` needed). -/
theorem salvaguarda_three_years (old new : Int) : salvYear old new 3 = 3 * new := by
  simp only [salvYear, salvStep]; omega

theorem salvaguarda_le_new (old new : Int) (h : old ≤ new) (k : Nat) : salvYear old new k ≤ 3 * new := by
  cases k with
  | zero => simp only [salvYear]; omega
  | succ k => simp only [salvYear, salvStep]; omega

/-- When the total increase is < 225 €, the 75 € floor makes the first-year step larger than ⅓
of the increase (units: ⅓ cent, so the right-hand side `new − old` is ⅓ of the increase). -/
theorem salvaguarda_floor_faster (old new : Int) (h : old < new) (h2 : new - old < 22500) :
    salvYear old new 1 - 3 * old > new - old := by
  simp only [salvYear, salvStep]; omega

end IMI

/-! ## AIMI (arts. 135-A … 135-L) -/

namespace AIMI

open Law.Fiscal.Patrimonio (hinge)

/-- Thresholds in cents. Source: DL 287/2003 [anexo] art. 135-C n.º 2 (vigor 2023-10-07),
art. 135-F n.º 2–3 (vigor 2019-01-01) -/
def ded : Int := 60000000
def b1 : Int := 100000000
def b2 : Int := 200000000

/-- Individual, gross reading (brackets on the sum of VPTs, n.º 1 of 135-C), units 10⁻⁵ cent:
0,7 % on (min(V,1M) − 600k)⁺, 1 % on 1–2 M, 1,5 % above 2 M.
Source: DL 287/2003 [anexo] art. 135-F n.º 1–3 (vigor 2019-01-01) -/
def singGross (v : Int) : Int := 700 * hinge v ded + 300 * hinge v b1 + 500 * hinge v b2
/-- Brackets applied to the value after the deduction (net reading). -/
def singNet (v : Int) : Int := 700 * hinge v ded + 300 * hinge v (ded + b1) + 500 * hinge v (ded + b2)

/-- Joint option: deduction and brackets doubled.
Source: DL 287/2003 [anexo] art. 135-D n.º 1 (vigor 2018-01-01); 135-F n.º 2–3 -/
def jointGross (v : Int) : Int := 700 * hinge v (2 * ded) + 300 * hinge v (2 * b1) + 500 * hinge v (2 * b2)
def jointNet (v : Int) : Int :=
  700 * hinge v (2 * ded) + 300 * hinge v (2 * ded + 2 * b1) + 500 * hinge v (2 * ded + 2 * b2)

/-- Heranças indivisas: 0,7 % after the deduction, no marginal rates (n.º 2–3 say "pessoa singular").
Source: DL 287/2003 [anexo] art. 135-F n.º 1 (vigor 2019-01-01); 135-C n.º 2 b) -/
def heranca (v : Int) : Int := 700 * hinge v ded

/-- Legal persons: 0,4 %, no deduction. Source: DL 287/2003 [anexo] art. 135-F n.º 1 -/
def coletiva (v : Int) : Int := 400 * max 0 v

/-- Company property for personal use of shareholders: 0,7 %/1 %/1,5 % with no deduction.
Source: DL 287/2003 [anexo] art. 135-F n.º 4 (vigor 2019-01-01) -/
def n4 (v : Int) : Int := 700 * max 0 v + 300 * hinge v b1 + 500 * hinge v b2

/-- Tax-haven entities. Source: DL 287/2003 [anexo] art. 135-F n.º 5 (vigor 2019-01-01) -/
def offshore (v : Int) : Int := 7500 * max 0 v

theorem aimiSing_mono {x y : Int} (h : x ≤ y) : singGross x ≤ singGross y ∧ singNet x ≤ singNet y := by
  unfold singGross singNet hinge ded b1 b2; omega

/-- No cliffs: one more cent never costs more than 1,5 % of it (both readings). -/
theorem aimiSing_lipschitz {x y : Int} (h : x ≤ y) :
    singGross y - singGross x ≤ 1500 * (y - x) ∧ singNet y - singNet x ≤ 1500 * (y - x) := by
  unfold singGross singNet hinge ded b1 b2; omega

theorem aimi_gross_minus_net (v : Int) :
    singGross v - singNet v = 300 * (hinge v b1 - hinge v (ded + b1)) + 500 * (hinge v b2 - hinge v (ded + b2)) := by
  unfold singGross singNet; omega

theorem aimi_readings_agree_below_1M (v : Int) (h : v ≤ b1) : singGross v = singNet v := by
  unfold singGross singNet hinge ded b1 b2 at *; omega

/-- FINDING: gross ≥ net, the gap is at most 4 800 € (= 0,8 % × 600 000 €), reached from 2,6 M€. -/
theorem aimi_readings_gap_max (v : Int) :
    0 ≤ singGross v - singNet v ∧ singGross v - singNet v ≤ 800 * ded ∧
    (v ≥ ded + b2 → singGross v - singNet v = 800 * ded) := by
  unfold singGross singNet hinge ded b1 b2; omega

/-- The net reading charges strictly less for every VPT sum above 1 M€. -/
theorem aimi_net_lt_gross_above_1M (v : Int) (h : v > b1) : singNet v < singGross v := by
  unfold singGross singNet hinge ded b1 b2 at *; omega

theorem aimi_gap_is_4800_eur : 800 * ded = 480000 * 100000 := by decide

/-- FINDING: joint never exceeds separate (any split, both readings). -/
theorem aimiJoint_le_separate (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    jointGross (a + b) ≤ singGross a + singGross b ∧ jointNet (a + b) ≤ singNet a + singNet b := by
  unfold jointGross singGross jointNet singNet hinge ded b1 b2; omega

theorem aimiJoint_double (x : Int) : jointGross (2 * x) = 2 * singGross x ∧ jointNet (2 * x) = 2 * singNet x := by
  unfold jointGross singGross jointNet singNet hinge; omega

/-- FINDING: a legal person pays strictly less than an individual iff the VPT sum > 1,2 M€. -/
theorem aimi_coletiva_lt_singular_iff (v : Int) (h : 0 ≤ v) : coletiva v < singGross v ↔ v > 120000000 := by
  unfold coletiva singGross hinge ded b1 b2; omega

/-- FINDING: shareholder-use property inside a company costs exactly 0,7 % × min(V, 600 000 €) more. -/
theorem aimi_n4_minus_singular (v : Int) (h : 0 ≤ v) : n4 v - singGross v = 700 * min v ded := by
  unfold n4 singGross hinge ded b1 b2; omega

theorem aimi_heranca_le_singular (v : Int) : heranca v ≤ singGross v := by
  unfold heranca singGross hinge; omega

theorem aimi_heranca_gap (v : Int) : singGross v - heranca v = 300 * hinge v b1 + 500 * hinge v b2 := by
  unfold heranca singGross; omega

/-- FINDING: lifting the equiparação (135-E) for a sole heir with no other property raises the
tax whenever the estate exceeds 1 M€; with two equal heirs a 5 M€ estate also pays more
(2 × 2,5 M€ individual > flat 0,7 % on 4,4 M€). -/
theorem aimi_135E_can_cost_more :
    (∀ v, v > b1 → heranca v < singGross v) ∧ heranca 500000000 < 2 * singGross 250000000 := by
  refine ⟨fun v hv => ?_, by decide⟩
  unfold heranca singGross hinge ded b1 b2 at *; omega

theorem aimi_offshore_ge (v : Int) : singGross v ≤ offshore v ∧ n4 v ≤ offshore v ∧ coletiva v ≤ offshore v := by
  unfold offshore singGross n4 coletiva hinge ded b1 b2; omega

/-- Condomínio units are excluded while VPT ≤ 20 × annual IAS (`iasA`, a parameter); they are
then taxed as legal persons (135-A n.º 2). Source: DL 287/2003 [anexo] art. 135-C n.º 3 c) -/
def condominio (iasA v : Int) : Int := if v ≤ 20 * iasA then 0 else coletiva v

theorem aimi_condominio_cliff (iasA : Int) (h : 0 ≤ iasA) :
    condominio iasA (20 * iasA) = 0 ∧ condominio iasA (20 * iasA + 1) ≥ 400 * (20 * iasA) := by
  unfold condominio coletiva; constructor
  · simp
  · rw [if_neg (by omega)]; omega

/-- Devolutos/ruínas do not benefit from the deduction: net base `(N − 600k)⁺ + D`.
Source: DL 287/2003 [anexo] art. 135-C n.º 4 (vigor 2023-10-07) -/
def netBase (normal devoluto : Int) : Int := hinge normal ded + max 0 devoluto

/-- Moving value into devolutos never lowers the base; it raises it by the unused deduction. -/
theorem netBase_devoluto_penalty (n d : Int) (hn : 0 ≤ n) (hd : 0 ≤ d) :
    hinge (n + d) ded ≤ netBase n d ∧ netBase n d - hinge (n + d) ded = min d (hinge ded n) := by
  unfold netBase hinge ded; omega

/-- 10 € minimum (135-L): a computed AIMI of 9,99 € is not collected. -/
def collected (x : Int) : Int := if x < 1000 * 100000 then 0 else x

theorem aimi_minimum_cliff :
    collected (singGross (ded + 142857)) = 0 ∧ collected (singGross (ded + 142858)) ≥ 1000 * 100000 := by
  decide

end AIMI

/-! ## IUC (Lei 22-A/2007, anexo2) -/

namespace IUC

/-! ### Category A (art. 9): rates in cents by year column (0: > 1995, 1: 1990–95, 2: 1981–89) -/

/-- Source: Lei 22-A/2007 [anexo2] art. 9 (vigor 2024-01-01) -/
def aRows : List (List Nat) :=
  [[1990, 1255, 880], [3995, 2245, 1255], [6240, 3487, 1749], [15831, 8349, 3609],
   [28749, 15654, 7972], [51223, 26311, 12090]]

def aV (row col : Nat) : Nat := (aRows.getD row []).getD col 0

/-- Petrol: ≤1000, >1000, >1300, >1750, >2600, >3500 cm³. -/
def aGas (col cc : Nat) : Nat :=
  stepFn cc (aV 0 col) [(1001, aV 1 col), (1301, aV 2 col), (1751, aV 3 col), (2601, aV 4 col), (3501, aV 5 col)]
/-- Other fuels: ≤1500, >1500, >2000, >3000 cm³ (rows 1–4). -/
def aOut (col cc : Nat) : Nat :=
  stepFn cc (aV 0 col) [(1501, aV 1 col), (2001, aV 2 col), (3001, aV 3 col)]
/-- Electric: ≤100 V, >100 V (rows 1–2). -/
def aElec (col volts : Nat) : Nat := stepFn volts (aV 0 col) [(101, aV 1 col)]

theorem iucA_asc : ∀ col, col < 3 →
    AscFrom (aV 0 col) [(1001, aV 1 col), (1301, aV 2 col), (1751, aV 3 col), (2601, aV 4 col), (3501, aV 5 col)] = true ∧
    AscFrom (aV 0 col) [(1501, aV 1 col), (2001, aV 2 col), (3001, aV 3 col)] = true := by decide

theorem iucA_mono_cc (col : Nat) (hc : col < 3) {cc cc' : Nat} (h : cc ≤ cc') :
    aGas col cc ≤ aGas col cc' ∧ aOut col cc ≤ aOut col cc' :=
  ⟨stepFn_mono _ _ (iucA_asc col hc).1 h, stepFn_mono _ _ (iucA_asc col hc).2 h⟩

/-- FINDING: at every displacement and year column, diesel/other fuels pay ≤ petrol. -/
theorem iucA_outros_le_gas (col : Nat) (hc : col < 3) (cc : Nat) : aOut col cc ≤ aGas col cc := by
  have : col = 0 ∨ col = 1 ∨ col = 2 := by omega
  rcases this with rfl | rfl | rfl <;>
  · simp only [aOut, aGas, aV, aRows, stepFn, List.getD, List.getElem?_cons_zero, List.getElem?_cons_succ,
      Option.getD_some]
    repeat' split
    all_goals omega

/-- Newer registrations pay more, at every displacement. -/
theorem iucA_year_order (cc : Nat) : aGas 2 cc ≤ aGas 1 cc ∧ aGas 1 cc ≤ aGas 0 cc ∧
    aOut 2 cc ≤ aOut 1 cc ∧ aOut 1 cc ≤ aOut 0 cc := by
  simp only [aOut, aGas, aV, aRows, stepFn, List.getD, List.getElem?_cons_zero, List.getElem?_cons_succ,
    Option.getD_some]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (repeat' split) <;> omega

/-! ### Category B (art. 10) -/

/-- Source: Lei 22-A/2007 [anexo2] art. 10 n.º 1 (vigor 2024-01-01) -/
def bCC (cc : Nat) : Nat := stepFn cc 3177 [(1251, 6374), (1751, 12735), (2501, 43584)]
def bNEDC (g : Nat) : Nat := stepFn g 6515 [(121, 9763), (181, 21204), (251, 36325)]
def bWLTP (g : Nat) : Nat := stepFn g 6515 [(141, 9763), (206, 21204), (261, 36325)]
/-- Additional rates for first registration after 1 Jan 2017.
Source: Lei 22-A/2007 [anexo2] art. 10 n.º 2 (vigor 2024-01-01) -/
def bAddNEDC (g : Nat) : Nat := stepFn g 0 [(181, 3177), (251, 6374)]
def bAddWLTP (g : Nat) : Nat := stepFn g 0 [(206, 3177), (261, 6374)]

/-- Category B coleta before the n.º 3 coefficient (whose table is absent from the DB), cents.
`wltp` selects the test cycle (art. 7 n.º 1 b)), `post2017` the n.º 2 additional rate. -/
def iucB (wltp post2017 : Bool) (cc g : Nat) : Nat :=
  bCC cc + (if wltp then bWLTP g else bNEDC g) +
    (if post2017 then (if wltp then bAddWLTP g else bAddNEDC g) else 0)

theorem iucB_mono (w p : Bool) {cc cc' g g' : Nat} (h1 : cc ≤ cc') (h2 : g ≤ g') :
    iucB w p cc g ≤ iucB w p cc' g' := by
  have a := stepFn_mono 3177 [(1251, 6374), (1751, 12735), (2501, 43584)] (by decide) h1
  have b := stepFn_mono 6515 [(141, 9763), (206, 21204), (261, 36325)] (by decide) h2
  have c := stepFn_mono 6515 [(121, 9763), (181, 21204), (251, 36325)] (by decide) h2
  have d := stepFn_mono 0 [(206, 3177), (261, 6374)] (by decide) h2
  have e := stepFn_mono 0 [(181, 3177), (251, 6374)] (by decide) h2
  unfold iucB bCC bWLTP bNEDC bAddWLTP bAddNEDC
  cases w <;> cases p <;> simp only [if_true, if_false, Bool.false_eq_true] <;> omega

/-- WLTP brackets are shifted up: for the same g/km the WLTP rate never exceeds NEDC. -/
theorem iucB_wltp_le_nedc (g : Nat) : bWLTP g ≤ bNEDC g ∧ bAddWLTP g ≤ bAddNEDC g := by
  simp only [bWLTP, bNEDC, bAddWLTP, bAddNEDC, stepFn]
  constructor <;> (repeat' split) <;> omega

/-- 308,49 € cliff from 2 500 to 2 501 cm³. -/
theorem iucB_cc_cliff : bCC 2501 - bCC 2500 = 30849 := by decide

theorem iucB_range (w p : Bool) (cc g : Nat) : 9692 ≤ iucB w p cc g ∧ iucB w p cc g ≤ 86283 := by
  have lo := stepFn_ge cc 3177 [(1251, 6374), (1751, 12735), (2501, 43584)] (by decide)
  simp only [iucB, bCC, bWLTP, bNEDC, bAddWLTP, bAddNEDC, stepFn] at *
  cases w <;> cases p <;> simp only [if_true, if_false, Bool.false_eq_true] <;> (repeat' split) <;> omega

/-! ### Categories C and D (arts. 11, 12) -/

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01), vehicles < 12 t: lower bound kg, cents. -/
def cLight : List (Nat × Nat) := [(2501, 5821), (3501, 13947), (7501, 22624)]
def cLight0 : Nat := 3515
/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01), vehicles < 12 t. -/
def dLight : List (Nat × Nat) := [(2501, 1577), (3501, 3588), (7501, 5980)]
def dLight0 : Nat := 925

/-- Reading "both": the 2 500 kg qualifier applies to goods and mixed-use vehicles alike;
reading "mista": only to mixed-use vehicles. Source: Lei 22-A/2007 [anexo2] art. 2 n.º 1 c)–d)
(vigor 2024-01-01) -/
def inC_both (_goods : Bool) (w : Nat) : Bool := decide (2500 < w)
def inC_mista (goods : Bool) (w : Nat) : Bool := goods || decide (2500 < w)

/-- FINDING: under the "both" reading no category-C/D vehicle ever lands in the "Até 2 500" row
(which would be a dead letter); under the "mista" reading a 2 000 kg goods vehicle does. -/
theorem cd_light_row1_dead_under_both :
    (∀ goods w, inC_both goods w = true → stepFn w cLight0 cLight ≠ cLight0 ∧ stepFn w dLight0 dLight ≠ dLight0) ∧
    (inC_mista true 2000 = true ∧ stepFn 2000 cLight0 cLight = 3515) := by
  refine ⟨fun goods w h => ?_, by decide⟩
  simp only [inC_both, decide_eq_true_eq] at h
  simp only [stepFn, cLight, cLight0, dLight, dLight0]
  constructor <;> (repeat' split) <;> omega

theorem d_le_c_light (w : Nat) : stepFn w dLight0 dLight ≤ stepFn w cLight0 cLight := by
  simp only [stepFn, cLight, cLight0, dLight, dLight0]; (repeat' split) <;> omega

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, ax2: rows `(lower weight bound kg, [rates €])`. -/
def c_ax2 : List (Nat × List Nat) := [
  (12000, [245, 253, 226, 238, 215, 225, 208, 215, 206, 213]),  -- 12 000
  (12001, [348, 410, 323, 379, 310, 362, 297, 349, 294, 347]),  -- 12 001 a 12 999
  (13000, [351, 416, 325, 385, 313, 366, 300, 353, 298, 351]),  -- 13 000 a 14 999
  (15000, [392, 435, 363, 407, 348, 389, 332, 371, 330, 368]),  -- 15 000 a 17 999
  (18000, [497, 554, 460, 512, 440, 490, 425, 469, 422, 463])  -- (maior ou igual que) 18 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, ax3: rows `(lower weight bound kg, [rates €])`. -/
def c_ax3 : List (Nat × List Nat) := [
  (12000, [245, 348, 226, 322, 215, 309, 207, 297, 206, 294]),  -- (menor que) 15 000
  (15000, [345, 390, 320, 360, 306, 347, 293, 330, 291, 327]),  -- 15 000 a 16 999
  (17000, [345, 398, 320, 368, 306, 352, 293, 339, 291, 335]),  -- 17 000 a 17 999
  (18000, [448, 494, 417, 458, 398, 438, 380, 423, 376, 419]),  -- 18 000 a 18 999
  (19000, [449, 494, 419, 458, 400, 443, 383, 423, 379, 424]),  -- 19 000 a 20 999
  (21000, [451, 501, 420, 462, 403, 499, 385, 426, 380, 473]),  -- 21 000 a 22 999
  (23000, [504, 561, 467, 523, 449, 499, 429, 476, 427, 473])  -- (maior ou igual que) 23 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, ax4: rows `(lower weight bound kg, [rates €])`. -/
def c_ax4 : List (Nat × List Nat) := [
  (12000, [346, 387, 321, 358, 306, 345, 294, 327, 291, 325]),  -- (menor que) 23 000
  (23000, [435, 491, 407, 456, 389, 435, 371, 420, 368, 417]),  -- 23 000 a 24 999
  (25000, [448, 494, 417, 458, 398, 438, 380, 423, 376, 419]),  -- 25 000 a 25 999
  (26000, [821, 930, 764, 865, 728, 825, 699, 791, 694, 783]),  -- 26 000 a 26 999
  (27000, [831, 952, 773, 885, 738, 846, 711, 814, 704, 806]),  -- 27000 a 28999
  (29000, [856, 965, 793, 897, 758, 859, 728, 824, 722, 819])  -- (maior ou igual que) 29 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, a21: rows `(lower weight bound kg, [rates €])`. -/
def c_a21 : List (Nat × List Nat) := [
  (12000, [244, 246, 225, 228, 214, 217, 207, 209, 205]),  -- 12 000
  (12001, [338, 416, 317, 385, 304, 365, 293, 352, 291]),  -- 12 001 a 17 999
  (18000, [448, 527, 420, 490, 403, 466, 389, 450, 384]),  -- 18 000 a 24 999
  (25000, [483, 539, 454, 503, 433, 477, 420, 459, 418]),  -- 25 000 a 25 999
  (26000, [900, 992, 846, 922, 807, 880, 777, 845, 773])  -- (maior ou igual que) 26 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, a22: rows `(lower weight bound kg, [rates €])`. -/
def c_a22 : List (Nat × List Nat) := [
  (12000, [332, 383, 315, 355, 300, 339, 290, 325, 289]),  -- (menor que) 23 000
  (23000, [430, 487, 406, 454, 385, 433, 372, 418, 370]),  -- 23 000 a 25 999
  (26000, [822, 936, 770, 872, 733, 831, 712, 799, 705]),  -- 26 000 a 30 999
  (31000, [887, 961, 832, 893, 793, 856, 769, 821, 764]),  -- 31 000 a 32 999
  (33000, [945, 1140, 887, 1062, 847, 1012, 821, 973, 814])  -- (maior ou igual que) 33 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, a23: rows `(lower weight bound kg, [rates €])`. -/
def c_a23 : List (Nat × List Nat) := [
  (12000, [836, 942, 782, 876, 749, 836, 725, 804, 719]),  -- (menor que) 36 000
  (36000, [924, 1001, 867, 938, 828, 895, 800, 867, 792]),  -- 36 000 a 37 999
  (38000, [957, 1127, 895, 1059, 858, 1008, 829, 978, 823])  -- (maior ou igual que) 38 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, a32: rows `(lower weight bound kg, [rates €])`. -/
def c_a32 : List (Nat × List Nat) := [
  (12000, [829, 915, 777, 850, 744, 814, 719, 778, 714]),  -- (menor que) 36 000
  (36000, [850, 968, 799, 900, 764, 861, 734, 825, 729]),  -- 36 000 a 37 999
  (38000, [852, 1031, 800, 957, 765, 914, 738, 877, 730]),  -- 38 000 a 39 999
  (40000, [992, 1275, 931, 1185, 887, 1132, 861, 1088, 853])  -- (maior ou igual que) 40 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 11 (vigor 2024-01-01). Category C, a33: rows `(lower weight bound kg, [rates €])`. -/
def c_a33 : List (Nat × List Nat) := [
  (12000, [775, 919, 726, 856, 695, 815, 672, 781, 665]),  -- (menor que) 36 000
  (36000, [914, 1015, 859, 944, 820, 913, 791, 866, 783]),  -- 36 000 a 37 999
  (38000, [924, 1034, 866, 959, 827, 917, 799, 880, 791]),  -- 38 000 a 39 999
  (40000, [944, 1049, 884, 978, 846, 931, 820, 893, 811])  -- (maior ou igual que) 40 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, ax2: rows `(lower weight bound kg, [rates €])`. -/
def d_ax2 : List (Nat × List Nat) := [
  (12000, [71, 73, 66, 69, 62, 65, 60, 61, 59, 61]),  -- 12 000
  (12001, [81, 106, 77, 100, 74, 96, 72, 93, 71, 92]),  -- De 12 001 a 12 999
  (13000, [82, 107, 78, 101, 75, 97, 73, 93, 72, 92]),  -- De 13 000 a 14 999
  (15000, [102, 148, 96, 137, 92, 132, 87, 128, 86, 127]),  -- De 15 000 a 17 999
  (18000, [119, 185, 111, 175, 107, 167, 103, 161, 102, 159])  -- (maior ou igual que)18 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, ax3: rows `(lower weight bound kg, [rates €])`. -/
def d_ax3 : List (Nat × List Nat) := [
  (12000, [70, 83, 65, 78, 61, 75, 59, 73, 59, 73]),  -- (menor que) 15 000
  (15000, [82, 108, 78, 101, 75, 97, 73, 95, 72, 93]),  -- De 15 000 a 16 999
  (17000, [82, 108, 78, 101, 75, 97, 73, 95, 72, 93]),  -- De 17 000 a 17 999
  (18000, [100, 142, 95, 133, 88, 128, 86, 123, 85, 122]),  -- De 18 000 a 18 999
  (19000, [100, 142, 95, 133, 88, 128, 86, 123, 85, 122]),  -- De 19 000 a 20 999
  (21000, [101, 152, 96, 142, 91, 135, 86, 131, 86, 130]),  -- De 21 000 a 22 999
  (23000, [151, 188, 142, 178, 135, 170, 131, 163, 130, 162])  -- (maior ou igual que)23 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, ax4: rows `(lower weight bound kg, [rates €])`. -/
def d_ax4 : List (Nat × List Nat) := [
  (12000, [82, 106, 78, 100, 75, 73, 73, 92, 72, 92]),  -- (menor que) 23 000
  (23000, [117, 140, 109, 132, 104, 127, 102, 122, 101, 122]),  -- De 23 000 a 24 999
  (25000, [133, 155, 126, 145, 119, 137, 116, 134, 115, 133]),  -- De 25 000 a 25 999
  (26000, [216, 271, 204, 252, 193, 243, 186, 234, 185, 233]),  -- De 26 000 a 26 999
  (27000, [217, 271, 205, 255, 194, 243, 187, 235, 186, 233]),  -- De 27 000 a 28 999
  (29000, [245, 364, 229, 343, 219, 327, 212, 317, 210, 314])  -- (maior ou igual que)29 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, a21: rows `(lower weight bound kg, [rates €])`. -/
def d_a21 : List (Nat × List Nat) := [
  (12000, [70, 70, 65, 65, 61, 61, 59, 59, 59, 59]),  -- 12 000
  (12001, [81, 105, 77, 99, 74, 95, 72, 92, 71, 91]),  -- De 12 001 a 17 999
  (18000, [106, 138, 100, 130, 92, 125, 92, 121, 92, 119]),  -- De 18 000 a 24 999
  (25000, [133, 197, 126, 184, 116, 176, 116, 171, 115, 169]),  -- De 25 000 a 25 999
  (26000, [203, 270, 188, 252, 175, 241, 175, 234, 173, 232])  -- (maior ou igual que)26 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, a22: rows `(lower weight bound kg, [rates €])`. -/
def d_a22 : List (Nat × List Nat) := [
  (12000, [81, 105, 77, 99, 74, 96, 72, 92, 71, 91]),  -- (menor que) 23 000
  (23000, [100, 132, 95, 125, 88, 118, 85, 115, 84, 114]),  -- De 23 000 a 24 999
  (25000, [116, 139, 108, 131, 104, 126, 101, 122, 100, 121]),  -- De 25 000 a 25 999
  (26000, [167, 233, 156, 218, 149, 209, 144, 203, 143, 202]),  -- De 26 000 a 28 999
  (29000, [200, 265, 186, 249, 179, 238, 173, 230, 172, 228]),  -- De 29 000 a 30 999
  (31000, [236, 313, 221, 294, 212, 279, 206, 271, 204, 269]),  -- De 31 000 a 32 999
  (33000, [315, 366, 295, 345, 282, 328, 272, 318, 270, 316])  -- (maior ou igual que)33 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, a23: rows `(lower weight bound kg, [rates €])`. -/
def d_a23 : List (Nat × List Nat) := [
  (12000, [232, 265, 217, 249, 207, 237, 202, 229, 199, 228]),  -- (menor que) 36 000
  (36000, [247, 348, 233, 326, 221, 312, 214, 301, 212, 299]),  -- De 36 000 a 37 999
  (38000, [341, 377, 320, 353, 305, 338, 295, 326, 293, 324])  -- (maior ou igual que)38 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, a32: rows `(lower weight bound kg, [rates €])`. -/
def d_a32 : List (Nat × List Nat) := [
  (12000, [196, 228, 183, 215, 176, 206, 170, 198, 169, 197]),  -- (menor que) 36 000
  (36000, [235, 307, 220, 288, 211, 275, 205, 265, 204, 263]),  -- De 36 000 a 37 999
  (38000, [309, 360, 290, 340, 276, 324, 268, 314, 264, 311]),  -- De 38 000 a 39 999
  (40000, [427, 498, 400, 466, 382, 446, 370, 430, 366, 427])  -- (maior ou igual que)40 000
]

/-- Source: Lei 22-A/2007 [anexo2] art. 12 (vigor 2024-01-01). Category D, a33: rows `(lower weight bound kg, [rates €])`. -/
def d_a33 : List (Nat × List Nat) := [
  (12000, [163, 212, 153, 200, 146, 190, 142, 183, 140, 182]),  -- (menor que) 36 000
  (36000, [214, 265, 203, 249, 192, 238, 185, 230, 184, 228]),  -- De 36 000 a 37 999
  (38000, [249, 270, 235, 251, 223, 241, 217, 233, 215, 232]),  -- De 38 000 a 39 999
  (40000, [257, 363, 241, 342, 229, 326, 222, 316, 220, 313])  -- (maior ou igual que)40 000
]

/-- Column `j` of a heavy table as a bracket list; rate at weight `w` (0 below 12 t). -/
def col (t : List (Nat × List Nat)) (j : Nat) : List (Nat × Nat) := t.map fun p => (p.1, p.2.getD j 0)
def heavyRate (t : List (Nat × List Nat)) (j w : Nat) : Nat := stepFn w 0 (col t j)

def cMotor : List (List (Nat × List Nat)) := [c_ax2, c_ax3, c_ax4]
def dMotor : List (List (Nat × List Nat)) := [d_ax2, d_ax3, d_ax4]
def cArtic : List (List (Nat × List Nat)) := [c_a21, c_a22, c_a23, c_a32, c_a33]
def dArtic : List (List (Nat × List Nat)) := [d_a21, d_a22, d_a23, d_a32, d_a33]
def allHeavy : List (List (Nat × List Nat)) := cMotor ++ dMotor ++ cArtic ++ dArtic

theorem cd_weight_asc : ∀ t ∈ allHeavy, ∀ j, j < 10 → AscFrom 0 (col t j) = true := by decide +kernel

/-- Weight monotonicity of every column of every heavy C/D table, for all weights. -/
theorem cd_weight_mono (t : List (Nat × List Nat)) (ht : t ∈ allHeavy) (j : Nat) (hj : j < 10)
    {w w' : Nat} (h : w ≤ w') : heavyRate t j w ≤ heavyRate t j w' :=
  stepFn_mono 0 _ (cd_weight_asc t ht j hj) h

/-- "Older ≥ newer" in both suspension columns of a row (columns: year bands × {pneumatic, other}). -/
def ageOk (r : List Nat) : Bool :=
  (List.range 4).all fun k => decide (r.getD (2 * k + 2) 0 ≤ r.getD (2 * k) 0) && decide (r.getD (2 * k + 3) 0 ≤ r.getD (2 * k + 1) 0)
/-- "Other suspension ≥ pneumatic" in every year band. -/
def pneuOk (r : List Nat) : Bool := (List.range 5).all fun k => decide (r.getD (2 * k) 0 ≤ r.getD (2 * k + 1) 0)

def ageBad (t : List (Nat × List Nat)) : List Nat := (t.filter fun p => !ageOk p.2).map (·.1)
def pneuBad (t : List (Nat × List Nat)) : List Nat := (t.filter fun p => !pneuOk p.2).map (·.1)

/-- FINDING: exactly two rows of C 3-axle motor vehicles break "older ≥ newer" (19–21 t: 424 €
for 2000+ vs 423 € for 1997–99; 21–23 t: 499 € for 1994–96 vs 462 € for 1991–93 and 473 € vs
426 €). -/
theorem c_ax3_age_anomalies : ageBad c_ax3 = [19000, 21000] ∧
    (c_ax3.getD 5 (0, [])).2 = [451, 501, 420, 462, 403, 499, 385, 426, 380, 473] := by decide

/-- FINDING: D ≥4-axle < 23 t, 1994–96: 73 € non-pneumatic, below 75 € pneumatic and below the
newer 1997–99 band (92 €). -/
theorem d_ax4_age_anomalies : ageBad d_ax4 = [12000] := by decide
theorem d_ax4_pneu_anomaly : pneuBad d_ax4 = [12000] ∧ (d_ax4.getD 0 (0, [])).2.getD 4 0 = 75 ∧
    (d_ax4.getD 0 (0, [])).2.getD 5 0 = 73 := by decide

/-- All other motor-vehicle rows are coherent in both directions. -/
theorem c_d_motor_other_ok :
    ageBad c_ax2 = [] ∧ ageBad c_ax4 = [] ∧ ageBad d_ax2 = [] ∧ ageBad d_ax3 = [] ∧
    pneuBad c_ax2 = [] ∧ pneuBad c_ax3 = [] ∧ pneuBad c_ax4 = [] ∧ pneuBad d_ax2 = [] ∧ pneuBad d_ax3 = [] := by
  decide

/-- "Other suspension ≥ pneumatic" for the first 4 year bands (the C articulated rows have no
5th "other" column). -/
def pneuOk9 (r : List Nat) : Bool := (List.range 4).all fun k => decide (r.getD (2 * k) 0 ≤ r.getD (2 * k + 1) 0)

/-- C articulated rows are coherent in every cell they have (the missing 10th column reads as 0,
which `ageOk` only compares as the smaller side). -/
theorem c_artic_ok : ∀ t ∈ cArtic, ageBad t = [] ∧ (t.filter fun p => !pneuOk9 p.2) = [] := by decide

/-- D articulated rows are coherent too. -/
theorem d_artic_ok : ∀ t ∈ dArtic, ageBad t = [] ∧ pneuBad t = [] := by decide

/-- FINDING: hire/public transport (D) pays strictly less than own-account (C) in every cell of
the motor-vehicle tables. -/
theorem d_lt_c_motor : ∀ i, i < 3 → ∀ j, j < 10 → ∀ k, k < 7 →
    k < ((cMotor.getD i []).length) →
      ((dMotor.getD i []).getD k (0, [])).2.getD j 0 < ((cMotor.getD i []).getD k (0, [])).2.getD j 0 := by
  decide +kernel

/-- FINDING: the C articulated table has 9 rate columns (D: 10): the rate for first registration
2000+ with non-pneumatic suspension is missing in the DB text. -/
theorem c_artic_9_columns : (∀ t ∈ cArtic, ∀ p ∈ t, p.2.length = 9) ∧ (∀ t ∈ dArtic, ∀ p ∈ t, p.2.length = 10) := by
  decide

/-- Cliff: a ≥4-axle C motor vehicle going from 25 999 to 26 000 kg pays 821 € instead of 448 €. -/
theorem c_ax4_cliff : heavyRate c_ax4 0 25999 = 448 ∧ heavyRate c_ax4 0 26000 = 821 := by decide

/-! ### Category E (art. 13) -/

/-- Rates (cents) for cm³ ≥ 120: col 0 = after 1996, col 1 = 1992–1996; none below 120 cm³.
Source: Lei 22-A/2007 [anexo2] art. 13 (vigor 2024-01-01) -/
def eRate (col cc : Nat) : Option Nat :=
  if cc < 120 then none else
  some (if col = 0 then stepFn cc 619 [(251, 876), (351, 2118), (501, 6362), (751, 13815)]
        else stepFn cc 0 [(251, 619), (351, 1253), (501, 3747), (751, 6776)])

theorem iucE_gap (col cc : Nat) : eRate col cc = none ↔ cc < 120 := by
  unfold eRate; split <;> simp_all

theorem iucE_older_le_newer (cc : Nat) :
    stepFn cc 0 [(251, 619), (351, 1253), (501, 3747), (751, 6776)] ≤
      stepFn cc 619 [(251, 876), (351, 2118), (501, 6362), (751, 13815)] := by
  simp only [stepFn]; (repeat' split) <;> omega

/-! ### Categories F and G (arts. 14, 15; art. 7 n.º 5) -/

/-- Category F: 2,95 €/kW for boats ≥ 20 kW; power in watts, result in cents × 1000.
Source: Lei 22-A/2007 [anexo2] art. 14 (vigor 2024-01-01); art. 2 n.º 1 f) (vigor 2024-01-01) -/
def iucF (watts : Nat) : Nat := if 20000 ≤ watts then 295 * watts else 0

theorem iucF_cliff : iucF 20000 - iucF 19999 = 5900 * 1000 := by decide

/-- Art. 7 n.º 5: power of `p` milli-HP in kW via "1 HP = 0,7457 kW" is `p·7457/10⁷`; via
"1 kW = 1,341 HP" it is `p/1341`. Taxable iff ≥ 20 kW.
Source: Lei 22-A/2007 [anexo2] art. 7 n.º 5 (vigor 2026-08-05) -/
def taxableViaHP (p : Nat) : Bool := decide (200000000 ≤ p * 7457)
def taxableViaKW (p : Nat) : Bool := decide (20 * 1341 ≤ p)

/-- FINDING: the two conversion rules are not inverse (1,341 × 0,7457 = 0,9999837) and disagree on
taxability exactly at 26,820 HP. -/
theorem iucF_conversion_conflict (p : Nat) : taxableViaHP p ≠ taxableViaKW p ↔ p = 26820 := by
  simp only [taxableViaHP, taxableViaKW, ne_eq, decide_eq_decide]; omega

theorem conversions_not_inverse : 1341 * 7457 < 10000000 := by decide

/-- Category G: 0,75 €/kg capped at 13 705,25 € (cents).
Source: Lei 22-A/2007 [anexo2] art. 15 (vigor 2024-01-01) -/
def iucG (kg : Nat) : Nat := min (75 * kg) 1370525

theorem iucG_cap_iff (kg : Nat) : iucG kg = 1370525 ↔ 18274 ≤ kg := by unfold iucG; omega

theorem iucG_mono {a b : Nat} (h : a ≤ b) : iucG a ≤ iucG b := by unfold iucG; omega

end IUC

end Law.Fiscal.Patrimonio
