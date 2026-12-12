import Law.Common

/-!
# Imposto do Selo — Código (CIS) and Tabela Geral (TGIS)

All text is from act `Lei 150/1999` (the decree approving the CIS; the Código is in ctx `anexo`,
the Tabela Geral in ctx `anexo2` (vigor 2023-01-01, current) and `anexo3` (vigor 2020-04-01,
an earlier consolidated version)).

## (1) What is formalized
* **Credit and guarantee duration bands** (TGIS verbas 10.1–10.3, 17.1.1–17.1.4, 17.2.1–17.2.4):
  a generic `Bands` structure (rate per month-or-fraction below one year, rate ≥ 1 year, rate ≥ 5
  years), the *literal* set of applicable verbas (`Bands.applicable`), the art. 22 n.º 3 rule
  "aplica-se a maior" (`Bands.rate`), and the competing "first matching verba" reading
  (`Bands.rateFirst`). Instances `v17_1` (general credit), `v17_2` (consumer credit,
  DL 133/2009), `v10` (guarantees); open-ended credit (17.1.4 / 17.2.4) as `openCost`.
  The prorrogation rule ("considerando-se, sempre, como nova concessão de crédito a prorrogação")
  as two-contract splitting `splitCost`.
* **Intra-group loan exemption** (CIS art. 7 n.º 1 g), h)): loans "por prazo não superior a um ano",
  and its two readings under prorrogation.
* **Gratuitous transmissions** (verbas 1.1, 1.2; art. 1 n.º 5 a)–g); art. 6 n.º 1 e); art. 22
  n.º 4): `Grat`, `tax11`, `tax12`, `totalGrat`; the € 500 *usos sociais* limit under the threshold
  and franchise readings.
* **Young buyers' deduction** (art. 7-A n.º 1–2) against verba 1.1, parametric in the IMT
  1.º escalão upper limit `L` (not in this act).
* **Valuation rules** (arts. 13 n.º 2, 6, 7; 14 n.º 1, 3 b)–c); 15 n.º 3 c); 16 n.º 1–2; 17).
* **Gambling** (verbas 11.2, 11.3, 11.4; art. 5 n.º 2 fractional prize payments).
* **Credit titles** minima (verbas 23.1–23.4) and fixed cheque duty (verba 4).
* **Payment of tax on gratuitous transmissions** (art. 45 n.º 1–3): instalment count, minimum
  instalment and the prompt-payment discount; art. 44 n.º 2 € 10 collection floor.
* **Other exemptions as hinge rules** (art. 7 n.º 1 j), n)).
* **Version comparison** of the two TGIS texts in the DB (`tgis2023`, `tgis2020`).

## (2) FINDINGS
* **Art. 22 n.º 3 is what makes verbas 17.1.3 / 10.3 operative** (`v17_1_first_dead`,
  `rate_eq_specific`): literally, 17.1.2 ("prazo igual ou superior a um ano") and 17.1.3 ("igual
  ou superior a cinco anos") overlap for every term ≥ 5 years. Under a first-matching-verba reading
  17.1.3 is dead text (a 6-year credit pays 0,5 %); under art. 22 n.º 3 ("aplica-se a maior") the
  coherent "most specific band" reading is recovered for every term, for any table whose rates
  satisfy `Bands.wf`. For consumer credit the overlap is harmless: 17.2.2 = 17.2.3 = 1,76 %
  (`v17_2_fiveYear_redundant`), so verba 17.2.3 is redundant.
* **Monotone in duration, with exact cliffs** (`Bands.rate_mono`, `v17_1_cliff_1y`,
  `v17_1_cliff_5y`, `v17_2_cliff_1y`): for every well-formed table (in particular 17.1, 17.2, 10)
  the stamp duty never decreases with the term. The 1-year cliff is 0,02 pp for general credit
  (0,48 % → 0,50 %) and 0,068 pp for consumer credit (1,692 % → 1,76 %); the 5-year cliff is
  0,1 pp for general credit and 0 for consumer credit.
* **Consumer credit always costs between 2,93× and 3,525× general credit**
  (`v17_2_vs_v17_1_lower`, `v17_2_vs_v17_1_upper`), for every term.
* **Open-ended credit vs fixed term** (`open_le_fixed_iff_17_1`, `open_le_fixed_iff_17_2`): for a
  constant balance kept n ≥ 1 whole months, the 17.1.4 (resp. 17.2.4) monthly charge is ≤ the
  fixed-term charge iff n ≤ 12; at n = 12 it is strictly cheaper; from 13 months on it is strictly
  dearer (at 60 months: 2,4 % vs 0,6 %).
* **Prorrogation-as-new-credit can *lower* the tax** (`split_17_1_iff`, `split_17_2_iff`): with
  whole-month terms, a D-month general credit can be split into an initial credit plus one
  prorrogation that together pay strictly less than the single credit **iff D ∈ {12, 60, 61}**
  (e.g. 11 + 1 months: 0,48 % < 0,50 %; 59 + 1: 0,54 % < 0,60 %). For consumer credit, iff D = 12.
* **Intra-group loan exemption cliff and rollover** (`group_cliff`, `groupA_rollover_free`,
  `groupB_two_step_taxed`): art. 7 n.º 1 g)/h) exempts loans of ≤ 1 year; a loan of 12 months + 1
  day pays the full 0,5 %. If a prorrogation is assessed on its own term (reading A), every
  duration can be financed exempt by 12-month rollovers, so the "≤ 1 ano" limit is ineffective;
  only the cumulative-term reading B gives it bite.
* **Art. 1 n.º 5 g) is redundant for the tax amount** (`n5g_redundant`): the € 5 000 non-subjection
  of donations between spouses/descendants/ascendants never changes the verba 1.2 tax, because
  art. 6 n.º 1 e) already exempts those beneficiaries for any amount. (It only matters for the
  declarative duties, art. 26 n.º 11 — not formalized.)
* **The family exemption does not reach verba 1.1** (`family_gift_pays_11`,
  `stranger_immovable_gift`): a donated immovable costs a child exactly 0,8 % of its value and a
  stranger 10,8 % (art. 22 n.º 4 lets 1.1 and 1.2 accumulate, against the n.º 2–3 general rule:
  `cumulation_vs_max`).
* **The € 500 *usos sociais* limit, read as a threshold, is non-monotone** (`usos_threshold_nonmono`):
  a donee receiving more than 500 € keeps less than one receiving exactly 500 € iff the gift is at
  most 555,55 €; the
  franchise reading is monotone (`usos_franchise_mono`).
* **Young buyers' deduction (art. 7-A) has no cliff** (`young_eq_hinge`, `young_lipschitz`): the
  1.1 tax becomes exactly 0,8 % of the part of the value above the IMT 1.º escalão limit L, for
  every L ≥ 0, and is 0,8 %-Lipschitz; quota acquisitions (n.º 2) scale the limit proportionally
  (`young_quota_half`).
* **Art. 16 n.º 2 coefficient bands overlap at 1,2 and 1,8** (`factor16_overlap`,
  `factor16_choice_mono`, `factor16_range`): "até 1,2" / "entre 1,2 e 1,8" / "entre 1,8 e 3,5"
  give two factors at exactly 1,2 (5 or 7) and 1,8 (7 or 10). Any choice rule (min or max) is
  monotone in the coefficient and stays within n.º 1 b)'s "factor entre 5 e 10"; the trespass value
  jumps by 3/7 (+42,9 %) across 1,8 (`trespass_cliff_18`).
* **Art. 15 n.º 3 c) bond formula** (`vt_le_face`, `vt_antitone_t`, `vt_halvings_conflict`): the
  value is ≤ N + J and non-increasing in t; the two "reduzido a metade" rules for multiple
  amortizations pull in opposite directions — neither always raises nor always lowers the value.
* **Art. 5 n.º 2 closes the instalment loophole in verba 11.4** (`v11_4_superadditive`,
  `v11_4_split_strict`): the 20 % on the excess over € 5 000 is superadditive, so applying it per
  instalment would undertax (two 5 000 € payments: 0 € instead of 1 000 €); art. 5 n.º 2 assesses on
  the whole prize.
* **Verba 11.4 has no cliff** (`v11_4_net_mono`): the net prize is non-decreasing in the gross.
* **Credit-title minima** (`letra_min_binds_iff`, `fatura_min_binds_iff`): the € 1 minimum of
  verbas 23.1–23.3 binds exactly below € 200, the € 0,50 minimum of 23.4 exactly below € 100.
* **Art. 45: paying more tax can cost less** (`art45_cliff_1000`, `art45_steps`,
  `art45_instalment_bounds`, `art45_discount_le`): tax above € 1 000 is split into 5–10 instalments
  ≥ € 200; prompt payment earns 0,5 %/month on each instalment but the first. Hence a liability of
  € 1 000,01–€ 1 060 is settled with less cash than a liability of exactly € 1 000, and the same
  inversion recurs at every € 200 step from € 1 200 to € 2 000. The discount never exceeds
  13,5 % of the tax.
* **The 2023 TGIS text keeps every rate of the `anexo3` text** (`tgis_2020_rates_kept`,
  `tgis_new_verbas`): every verba of `anexo3` keeps its rate in `anexo2`; the verbas present only
  in `anexo2` are 11.4, 17.3.1–4, 29.1–2 and 30. This is a diff of the two DB *texts*, not of the
  law in force: `anexo3` is incomplete (it stops at verba 28 and has no 17.3), and the DB itself
  records that 11.4 was added by Lei 66-B/2012 art. 206, verba 29 by DL 7/2015 art. 5 and 17.3.4
  amended by Lei 7-A/2016 art. 153 — all before 2020. Only verba 30 (criptoativos) is genuinely
  new in the 2023 text.

## (3) Deliberately left out / gaps
* `anexo3` is garbled and incomplete: its heading of 17.2 is the heading of 17.3 ("sobre o valor
  cobrado") followed by the consumer-credit items, 17.3 is missing, and it stops at verba 28 (no
  11.4, no 29, both in force before 2020); `anexo2` repeats the end of verba 30
  inside 29.2. We use `anexo2` and only compare rates.
* Art. 15 n.º 3 a) formula is "(ver documento original)" in the DB: not formalized.
* Art. 70-A (50 % aggravation of 17.2, facts up to 31-12-2022) has expired; not formalized.
* Month counting ("por cada mês ou fração") is taken as whole months + a fraction flag; how a
  "month" is measured in days is not stated.
* Rounding: amounts are exact in 10⁻⁵ cent; the statute does not say how to round.
* Art. 45 n.º 3 fixes only a maximum (10) and a minimum instalment (€ 200); `nInst` takes the
  *largest* admissible count, ⌊T / 200 €⌋ capped at 10. The art. 45 findings depend on this choice,
  and on reading "0,5 % ao mês" as 0,5 % per month of anticipation of each instalment.
* Choice of verba for credit hinges (art. 7 n.º 1 n)) is 17.1.4; a consumer overdraft would fall
  under 17.2.4 (0,141 %) instead.
* `factor16_range` and `art5_2_parts_sum` are close to definitional (the choice functions only
  return 5/7/10; the parts are proportional by construction); they document the model, not a
  property of the statute.
* Subjective incidence (art. 2), encargo (art. 3), territoriality (art. 4), and deadlines
  (arts. 26, 39, 44 n.º 1) are not formalized here.
-/

namespace Law.Fiscal.Selo

/-! ## A. Duration bands (verbas 10, 17.1, 17.2) -/

/-- A term of `m` whole months plus (if `f`) a positive fraction of a month. Number of
"meses ou frações" counted by verbas 10.1 / 17.1.1 / 17.2.1. -/
def counted (m : Nat) (f : Bool) : Nat := m + (if f then 1 else 0)

/-- Order on terms. -/
def PrazoLe (m : Nat) (f : Bool) (m' : Nat) (f' : Bool) : Prop :=
  m < m' ∨ (m = m' ∧ (f = true → f' = true))

/-- A three-band table: per month-or-fraction below 1 year; ≥ 1 year; ≥ 5 years (milli-%). -/
structure Bands where
  monthly : Int
  oneYear : Int
  fiveYear : Int

/-- Well-formedness used by the general theorems. -/
def Bands.wf (b : Bands) : Prop := 0 ≤ b.monthly ∧ 12 * b.monthly ≤ b.oneYear ∧ b.oneYear ≤ b.fiveYear

/-- Literal list of applicable sub-verbas: a term of `m` months (+ fraction `f`) is "inferior a um
ano" iff `m < 12`; "igual ou superior a um ano" iff `12 ≤ m`; "≥ cinco anos" iff `60 ≤ m`. -/
def Bands.applicable (b : Bands) (m : Nat) (f : Bool) : List Int :=
  (if m < 12 then [b.monthly * (counted m f : Int)] else []) ++
  (if 12 ≤ m then [b.oneYear] else []) ++ (if 60 ≤ m then [b.fiveYear] else [])

def maxList : List Int → Int
  | [] => 0
  | x :: xs => max x (maxList xs)

/-- Art. 22 n.º 3: "Quando mais de uma taxa estiver prevista, aplica-se a maior."
Source: Lei 150/1999 [anexo] art. 22 n.º 3 (vigor 2013-01-01) -/
def Bands.rate (b : Bands) (m : Nat) (f : Bool) : Int := maxList (b.applicable m f)

/-- Competing reading: the first matching sub-verba (in the order of the Tabela). -/
def Bands.rateFirst (b : Bands) (m : Nat) (f : Bool) : Int := (b.applicable m f).headD 0

/-- The "most specific band" reading. -/
def Bands.rateSpecific (b : Bands) (m : Nat) (f : Bool) : Int :=
  if m < 12 then b.monthly * (counted m f : Int) else if m < 60 then b.oneYear else b.fiveYear

/-- Verba 17.1.1–17.1.3: 0,04 % per month or fraction; 0,50 %; 0,60 %.
Source: Lei 150/1999 [anexo2] verba 17.1 (vigor 2023-01-01) -/
def v17_1 : Bands := ⟨40, 500, 600⟩

/-- Verba 17.2.1–17.2.3 (consumer credit, DL 133/2009): 0,141 %/month; 1,76 %; 1,76 %.
Source: Lei 150/1999 [anexo2] verba 17.2 (vigor 2023-01-01) -/
def v17_2 : Bands := ⟨141, 1760, 1760⟩

/-- Verba 10.1–10.3 (guarantees): 0,04 %/month; 0,5 %; 0,6 % (10.3 also "sem prazo").
Source: Lei 150/1999 [anexo2] verba 10 (vigor 2023-01-01) -/
def v10 : Bands := ⟨40, 500, 600⟩

theorem v17_1_wf : v17_1.wf := by simp [Bands.wf, v17_1]
theorem v17_2_wf : v17_2.wf := by simp [Bands.wf, v17_2]
theorem v10_wf : v10.wf := by simp [Bands.wf, v10]

theorem counted_le (m : Nat) (f : Bool) (h : m < 12) : (counted m f : Int) ≤ 12 := by
  unfold counted; cases f <;> simp <;> omega

/-- Under art. 22 n.º 3 the literal overlapping table equals the most-specific reading. -/
theorem rate_eq_specific (b : Bands) (hw : b.wf) (m : Nat) (f : Bool) :
    b.rate m f = b.rateSpecific m f := by
  obtain ⟨h0, h1, h2⟩ := hw
  have hc : 0 ≤ b.monthly * (counted m f : Int) := Int.mul_nonneg h0 (by omega)
  unfold Bands.rate Bands.applicable Bands.rateSpecific
  by_cases a : m < 12
  · have b1 : ¬ 12 ≤ m := by omega
    have b2 : ¬ 60 ≤ m := by omega
    simp [a, b1, b2, maxList]; omega
  · have b1 : 12 ≤ m := by omega
    by_cases c : 60 ≤ m
    · have c' : ¬ m < 60 := by omega
      simp [a, b1, c, c', maxList]; omega
    · have c' : m < 60 := by omega
      simp [a, b1, c, c', maxList]; omega

/-- First-match reading makes verba 17.1.3 dead: a 5-year+ credit pays 0,50 %, never 0,60 %. -/
theorem v17_1_first_dead (m : Nat) (f : Bool) (h : 60 ≤ m) :
    v17_1.rateFirst m f = 500 ∧ v17_1.rate m f = 600 := by
  have b1 : ¬ m < 12 := by omega
  have b2 : 12 ≤ m := by omega
  simp [Bands.rateFirst, Bands.rate, Bands.applicable, v17_1, maxList, b1, b2, h]; omega

/-- 17.2.2 and 17.2.3 carry the same rate, so the overlap never matters for consumer credit. -/
theorem v17_2_fiveYear_redundant (m : Nat) (f : Bool) :
    v17_2.rateFirst m f = v17_2.rate m f := by
  unfold Bands.rateFirst Bands.rate Bands.applicable
  by_cases a : m < 12
  · have b1 : ¬ 12 ≤ m := by omega
    have b2 : ¬ 60 ≤ m := by omega
    simp [a, b1, b2, maxList, v17_2]; unfold counted; cases f <;> simp <;> omega
  · have b1 : 12 ≤ m := by omega
    by_cases c : 60 ≤ m <;> simp [a, b1, c, maxList, v17_2] <;> omega

/-- Monotonicity in the term, for every well-formed table. -/
theorem Bands.rate_mono (b : Bands) (hw : b.wf) {m m' : Nat} {f f' : Bool}
    (h : PrazoLe m f m' f') : b.rate m f ≤ b.rate m' f' := by
  rw [rate_eq_specific b hw, rate_eq_specific b hw]
  obtain ⟨h0, h1, h2⟩ := hw
  unfold Bands.rateSpecific
  have cle : (counted m f : Int) ≤ counted m' f' := by
    unfold counted PrazoLe at *; cases f <;> cases f' <;> simp at * <;> omega
  have hm : m ≤ m' := by unfold PrazoLe at h; omega
  by_cases a : m < 12
  · have hk := Int.mul_le_mul_of_nonneg_left (counted_le m f a) h0
    by_cases a' : m' < 12
    · simp only [a, a', if_true]; exact Int.mul_le_mul_of_nonneg_left cle h0
    · have c : m < 60 := by omega
      by_cases c' : m' < 60 <;> simp only [a, a', c, c', if_true, if_false] <;> omega
  · have a' : ¬ m' < 12 := by omega
    by_cases c : m < 60 <;> by_cases c' : m' < 60 <;>
      simp only [a, a', c, c', if_true, if_false] <;> omega

theorem v17_1_cliff_1y : v17_1.rate 12 false - v17_1.rate 11 true = 20 := by decide
theorem v17_1_cliff_5y : v17_1.rate 60 false - v17_1.rate 59 true = 100 := by decide
theorem v17_2_cliff_1y : v17_2.rate 12 false - v17_2.rate 11 true = 68 := by decide
theorem v17_2_cliff_5y : v17_2.rate 60 false - v17_2.rate 59 true = 0 := by decide

/-- Consumer credit ≥ 2,93 × general credit, every term. -/
theorem v17_2_vs_v17_1_lower (m : Nat) (f : Bool) : 293 * v17_1.rate m f ≤ 100 * v17_2.rate m f := by
  rw [rate_eq_specific _ v17_1_wf, rate_eq_specific _ v17_2_wf]
  unfold Bands.rateSpecific v17_1 v17_2
  by_cases a : m < 12 <;> by_cases c : m < 60 <;> simp [a, c] <;> omega

/-- Consumer credit ≤ 3,525 × general credit, every term (equality below one year). -/
theorem v17_2_vs_v17_1_upper (m : Nat) (f : Bool) : 1000 * v17_2.rate m f ≤ 3525 * v17_1.rate m f := by
  rw [rate_eq_specific _ v17_1_wf, rate_eq_specific _ v17_2_wf]
  unfold Bands.rateSpecific v17_1 v17_2
  by_cases a : m < 12 <;> by_cases c : m < 60 <;> simp [a, c] <;> omega

/-- Verba 17.1.4 / 17.2.4: monthly rate on the average monthly balance; a constant balance kept
`n` months pays `monthly * n`.
Source: Lei 150/1999 [anexo2] verba 17.1.4, 17.2.4 (vigor 2023-01-01) -/
def openCost (b : Bands) (n : Nat) : Int := b.monthly * n

theorem open_le_fixed_iff_17_1 (n : Nat) (hn : 1 ≤ n) :
    openCost v17_1 n ≤ v17_1.rate n false ↔ n ≤ 12 := by
  rw [rate_eq_specific _ v17_1_wf]
  unfold openCost Bands.rateSpecific v17_1 counted
  by_cases a : n < 12 <;> by_cases c : n < 60 <;> simp [a, c] <;> omega

theorem open_le_fixed_iff_17_2 (n : Nat) (hn : 1 ≤ n) :
    openCost v17_2 n ≤ v17_2.rate n false ↔ n ≤ 12 := by
  rw [rate_eq_specific _ v17_2_wf]
  unfold openCost Bands.rateSpecific v17_2 counted
  by_cases a : n < 12 <;> by_cases c : n < 60 <;> simp [a, c] <;> omega

theorem open_12_strictly_cheaper : openCost v17_1 12 < v17_1.rate 12 false ∧
    openCost v17_2 12 < v17_2.rate 12 false := by decide

/-- Credit of `a` whole months followed by one prorrogation of `b` months, which verba 17.1/17.2
treats "sempre, como nova concessão de crédito" (assessed on the prorrogation's own term). -/
def splitCost (t : Bands) (a b : Nat) : Int := t.rate a false + t.rate b false

theorem split_17_1_iff (D : Nat) :
    (∃ a b, 1 ≤ a ∧ 1 ≤ b ∧ a + b = D ∧ splitCost v17_1 a b < v17_1.rate D false) ↔
      (D = 12 ∨ D = 60 ∨ D = 61) := by
  constructor
  · rintro ⟨a, b, ha, hb, hab, h⟩
    unfold splitCost at h
    rw [rate_eq_specific _ v17_1_wf, rate_eq_specific _ v17_1_wf,
      rate_eq_specific _ v17_1_wf] at h
    unfold Bands.rateSpecific v17_1 counted at h
    by_cases x1 : a < 12 <;> by_cases x2 : a < 60 <;> by_cases y1 : b < 12 <;>
      by_cases y2 : b < 60 <;> by_cases z1 : D < 12 <;> by_cases z2 : D < 60 <;>
      simp [x1, x2, y1, y2, z1, z2] at h <;> omega
  · rintro (rfl | rfl | rfl)
    · exact ⟨11, 1, by decide⟩
    · exact ⟨59, 1, by decide⟩
    · exact ⟨59, 2, by decide⟩

theorem split_17_2_iff (D : Nat) :
    (∃ a b, 1 ≤ a ∧ 1 ≤ b ∧ a + b = D ∧ splitCost v17_2 a b < v17_2.rate D false) ↔ D = 12 := by
  constructor
  · rintro ⟨a, b, ha, hb, hab, h⟩
    unfold splitCost at h
    rw [rate_eq_specific _ v17_2_wf, rate_eq_specific _ v17_2_wf,
      rate_eq_specific _ v17_2_wf] at h
    unfold Bands.rateSpecific v17_2 counted at h
    by_cases x1 : a < 12 <;> by_cases x2 : a < 60 <;> by_cases y1 : b < 12 <;>
      by_cases y2 : b < 60 <;> by_cases z1 : D < 12 <;> by_cases z2 : D < 60 <;>
      simp [x1, x2, y1, y2, z1, z2] at h <;> omega
  · rintro rfl; exact ⟨11, 1, by decide⟩

/-! ## B. Intra-group loans (art. 7 n.º 1 g), h)) -/

/-- Rate on an intra-group / centralized-treasury loan: exempt "por prazo não superior a um ano",
otherwise verba 17.1.
Source: Lei 150/1999 [anexo] art. 7 n.º 1 g), h) (vigor 2024-01-01) -/
def groupRate (m : Nat) (f : Bool) : Int :=
  if m < 12 ∨ (m = 12 ∧ f = false) then 0 else v17_1.rate m f

theorem group_cliff : groupRate 12 false = 0 ∧ groupRate 12 true = 500 := by decide

/-- Every loan beyond one year pays at least 0,5 %; every loan up to one year pays 0. -/
theorem group_split (m : Nat) (f : Bool) :
    (PrazoLe m f 12 false → groupRate m f = 0) ∧ (¬ PrazoLe m f 12 false → 500 ≤ groupRate m f) := by
  constructor
  · intro h; unfold PrazoLe at h; unfold groupRate; cases f <;> simp at h ⊢ <;> omega
  · intro h
    unfold PrazoLe at h
    have h12 : 12 ≤ m := by cases f <;> simp at h <;> omega
    unfold groupRate
    rw [if_neg (by cases f <;> simp at h ⊢ <;> omega), rate_eq_specific _ v17_1_wf]
    unfold Bands.rateSpecific v17_1
    have : ¬ m < 12 := by omega
    by_cases c : m < 60 <;> simp [*]

/-- Reading A: each prorrogation is a new loan assessed on its own term. -/
def chainCostA (pieces : List Nat) : Int := (pieces.map (fun p => groupRate p false)).foldr (· + ·) 0

theorem chainCostA_replicate (k : Nat) : chainCostA (List.replicate k 12) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [chainCostA, List.replicate_succ, List.map_cons, List.foldr_cons] at ih ⊢
    rw [ih]; decide

/-- Under reading A every duration that is a multiple of 12 months is financed tax-free by
rollovers: the "≤ 1 ano" limit is ineffective. -/
theorem groupA_rollover_free (k : Nat) :
    ∃ pieces : List Nat, pieces.foldr (· + ·) 0 = 12 * k ∧ chainCostA pieces = 0 := by
  refine ⟨List.replicate k 12, ?_, chainCostA_replicate k⟩
  induction k with
  | zero => rfl
  | succ k ih => simp only [List.replicate_succ, List.foldr_cons] at ih ⊢; omega

/-- Reading B: the exemption tests the cumulative term; the prorrogation of `b` months after an
initial `a` months is exempt only if `a + b ≤ 12`. -/
def twoStepCostB (a b : Nat) : Int :=
  groupRate a false + (if a + b ≤ 12 then 0 else v17_1.rate b false)

theorem groupB_two_step_taxed (a b : Nat) (hb : 1 ≤ b) (h : 12 < a + b) : 40 ≤ twoStepCostB a b := by
  unfold twoStepCostB
  have g := (group_split a false)
  have hb' : 40 ≤ v17_1.rate b false := by
    rw [rate_eq_specific _ v17_1_wf]; unfold Bands.rateSpecific v17_1 counted
    by_cases x : b < 12 <;> by_cases y : b < 60 <;> simp [x, y] <;> omega
  have : 0 ≤ groupRate a false := by
    unfold groupRate; split
    · omega
    · rw [rate_eq_specific _ v17_1_wf]; unfold Bands.rateSpecific v17_1 counted
      by_cases x : a < 12 <;> by_cases y : a < 60 <;> simp [x, y] <;> omega
  rw [if_neg (by omega)]; omega

/-! ## C. Gratuitous transmissions (verbas 1.1, 1.2; arts. 1 n.º 5, 6 n.º 1 e), 22 n.º 4) -/

inductive Rel | conjuge | descendente | ascendente | outro
  deriving DecidableEq, Repr

/-- "cônjuge ou unido de facto, descendentes e ascendentes". -/
def Rel.family : Rel → Bool
  | .outro => false
  | _ => true

structure Grat where
  rel : Rel
  imovel : Bool        -- immovable property (art. 1 n.º 3 a))
  doacao : Bool        -- inter vivos donation (vs. succession)
  valor : Int          -- cents, as determined by arts. 13–17
  segVida : Bool       -- art. 1 n.º 5 a)
  fundos : Bool        -- art. 1 n.º 5 b)
  mecenato : Bool      -- art. 1 n.º 5 c)
  usosSociais : Bool   -- art. 1 n.º 5 d)
  benefIRC : Bool      -- art. 1 n.º 5 e)
  usoPessoal : Bool    -- art. 1 n.º 5 f)

/-- Art. 1 n.º 5 (non-subjection for verba 1.2), with alínea g) switchable.
Source: Lei 150/1999 [anexo] art. 1 n.º 5 (vigor 2024-06-29) -/
def naoSujeito (withG : Bool) (g : Grat) : Bool :=
  g.segVida || g.fundos || g.mecenato || (g.usosSociais && decide (g.valor ≤ 50000)) ||
  g.benefIRC || g.usoPessoal || (withG && g.rel.family && g.doacao && decide (g.valor ≤ 500000))

/-- Art. 6 n.º 1 e): spouse/partner, descendants and ascendants exempt in verba 1.2.
Source: Lei 150/1999 [anexo] art. 6 n.º 1 e) (vigor 2024-01-01) -/
def isento12 (g : Grat) : Bool := g.rel.family

/-- Verba 1.2: 10 % (scaled: cents × milli-%).
Source: Lei 150/1999 [anexo2] verba 1.2 (vigor 2023-01-01) -/
def tax12 (withG : Bool) (g : Grat) : Int :=
  if naoSujeito withG g || isento12 g then 0 else 10000 * g.valor

/-- Verba 1.1: 0,8 % on onerous acquisition or *donation* of immovables.
Source: Lei 150/1999 [anexo2] verba 1.1 (vigor 2023-01-01) -/
def tax11 (g : Grat) : Int := if g.imovel && g.doacao then 800 * g.valor else 0

/-- Art. 22 n.º 4: verbas 1.1 and 1.2 accumulate ("a acrescer").
Source: Lei 150/1999 [anexo] art. 22 n.º 4 (vigor 2013-01-01) -/
def totalGrat (g : Grat) : Int := tax11 g + tax12 true g

theorem n5g_redundant (g : Grat) : tax12 true g = tax12 false g := by
  unfold tax12 naoSujeito isento12
  cases h : g.rel.family <;> simp_all

theorem family_gift_pays_11 (g : Grat) (h : g.rel.family = true) : totalGrat g = tax11 g := by
  simp [totalGrat, tax12, isento12, h]

theorem stranger_immovable_gift (g : Grat) (h : g.rel = .outro) (hi : g.imovel = true)
    (hd : g.doacao = true) (h1 : g.segVida = false) (h2 : g.fundos = false)
    (h3 : g.mecenato = false) (h4 : g.usosSociais = false) (h5 : g.benefIRC = false)
    (h6 : g.usoPessoal = false) : totalGrat g = 10800 * g.valor := by
  simp [totalGrat, tax11, tax12, naoSujeito, isento12, Rel.family, *]; omega

/-- Without art. 22 n.º 4 the general rule (n.º 2 no accumulation, n.º 3 the higher rate) would
apply; n.º 4 adds exactly the verba 1.1 tax (0,8 %) on top of verba 1.2, for any gift with
non-negative value. -/
theorem cumulation_vs_max (g : Grat) (hv : 0 ≤ g.valor) :
    totalGrat g - max (tax11 g) (tax12 true g) = min (tax11 g) (tax12 true g) ∧
    (tax12 true g ≠ 0 → totalGrat g - max (tax11 g) (tax12 true g) = tax11 g) := by
  unfold totalGrat tax11 tax12
  constructor
  · omega
  · intro h
    split <;> split <;> simp_all <;> omega

/-- A movable *usos sociais* gift of `v` cents to a non-family donee, no other alínea of art. 1
n.º 5 applicable. -/
def usosGift (v : Int) : Grat :=
  { rel := .outro, imovel := false, doacao := true, valor := v, segVida := false, fundos := false,
    mecenato := false, usosSociais := true, benefIRC := false, usoPessoal := false }

/-- Net received by a non-family donee of a *usos sociais* gift of `v` cents, under the threshold
reading of "até ao montante de € 500" built into `naoSujeito`/`tax12` (≤ 500 € not subject,
otherwise the whole value is taxed at 10 %).
Source: Lei 150/1999 [anexo] art. 1 n.º 5 d) (vigor 2024-06-29) -/
def netThreshold (v : Int) : Int := 100000 * v - tax12 true (usosGift v)
/-- Franchise reading: only the excess over € 500 is taxed. -/
def netFranchise (v : Int) : Int := 100000 * v - 10000 * max 0 (v - 50000)

/-- Exactly the gifts of 500,01 € … 555,55 € leave the donee with less than a 500 € gift. -/
theorem usos_threshold_nonmono (v : Int) (h1 : 50000 < v) :
    netThreshold v < netThreshold 50000 ↔ v ≤ 55555 := by
  have e1 : tax12 true (usosGift v) = 10000 * v := by
    simp [tax12, naoSujeito, isento12, usosGift, Rel.family]; omega
  have e2 : tax12 true (usosGift 50000) = 0 := by decide
  unfold netThreshold; rw [e1, e2]; omega

theorem usos_franchise_mono (v w : Int) (h : v ≤ w) : netFranchise v ≤ netFranchise w := by
  unfold netFranchise; omega

/-! ## D. Young buyers (art. 7-A) -/

/-- Verba 1.1 tax after the art. 7-A deduction "até à sua concorrência", limited to verba 1.1
applied to the IMT 1.º escalão upper limit `L` (parameter, cents).
Source: Lei 150/1999 [anexo] art. 7-A n.º 1 (vigor 2024-07-26) -/
def youngTax (v L : Int) : Int := 800 * v - min (800 * v) (800 * L)

theorem young_eq_hinge (v L : Int) : youngTax v L = 800 * max 0 (v - L) := by
  unfold youngTax; omega

theorem young_lipschitz (v w L : Int) (h : v ≤ w) : 0 ≤ youngTax w L - youngTax v L ∧
    youngTax w L - youngTax v L ≤ 800 * (w - v) := by
  unfold youngTax; omega

/-- Art. 7-A n.º 2: for a quota `q/d` the limit is reduced proportionally (scaled by `d`).
Source: Lei 150/1999 [anexo] art. 7-A n.º 2 (vigor 2024-07-26) -/
def youngTaxQuota (v L q d : Int) : Int := 800 * v * d - min (800 * v * d) (800 * L * q)

/-- A half share (q/d = 1/2) gets half the limit: 0,8 % of twice-the-share-value above L,
i.e. of the share value above L/2. -/
theorem young_quota_half (v L : Int) : youngTaxQuota v L 1 2 = 800 * max 0 (2 * v - L) := by
  unfold youngTaxQuota; omega

/-! ## E. Valuation (arts. 13–17) -/

/-- Art. 13 n.º 2: "o valor declarado ou o resultante de avaliação, consoante o que for maior".
Source: Lei 150/1999 [anexo] art. 13 n.º 2 (vigor 2016-08-02) -/
def val13_2 (declarado avaliacao : Int) : Int := max declarado avaliacao

/-- Art. 13 n.º 6: on consolidation of ownership with usufruct, the tax falls on VPT minus the
value of the bare ownership already assessed.
Source: Lei 150/1999 [anexo] art. 13 n.º 6 (vigor 2016-08-02) -/
def val13_6 (vpt valorRaiz : Int) : Int := vpt - valorRaiz

/-- Art. 13 n.º 7: usucapião where all constructions were paid by the usucapiente: 20 % of VPT
(scaled ×5 to stay in ℤ: returns 5 × value).
Source: Lei 150/1999 [anexo] art. 13 n.º 7 (vigor 2016-08-02) -/
def val13_7x5 (vpt : Int) (construiu : Bool) : Int := if construiu then vpt else 5 * vpt

/-- Verba 1.2 tax on a usucapião (×5 scaling as above). -/
def taxUsucapiaoX5 (vpt : Int) (construiu : Bool) : Int := 10000 * val13_7x5 vpt construiu

/-- Usucapião with own constructions pays an effective 2 % of VPT instead of 10 %. -/
theorem usucapiao_effective (vpt : Int) :
    taxUsucapiaoX5 vpt true = 5 * (2000 * vpt) ∧ taxUsucapiaoX5 vpt false = 5 * (10000 * vpt) := by
  simp [taxUsucapiaoX5, val13_7x5]; omega

/-- Art. 14 n.º 3 b)/c): works of art — 60 % of the insured value when the taxpayer presents the
policy; the full insured value when the AT obtains it from the insurer.
Source: Lei 150/1999 [anexo] art. 14 n.º 3 b), c) (vigor 2004-01-01) -/
def val14_3x10 (seguro : Int) (apresentadoPeloContribuinte : Bool) : Int :=
  if apresentadoPeloContribuinte then 6 * seguro else 10 * seguro

/-- Presenting the policy always saves exactly 40 % of the insured value in tax base. -/
theorem art14_3_incentive (seguro : Int) :
    val14_3x10 seguro false - val14_3x10 seguro true = 4 * seguro := by
  simp [val14_3x10]; omega

/-- Art. 15 n.º 3 c): `Vt = (N + J)/(1 + r t / 1200)` with `r` in milli-% (so `r t/1200` becomes
`r t / 1 200 000`) and `t` in months (rounded up), in whole cents (floor).
Source: Lei 150/1999 [anexo] art. 15 n.º 3 c) (vigor 1900-01-01) -/
def vt (N J r t : Nat) : Nat := (N + J) * 1200000 / (1200000 + r * t)

/-- With more than one amortization, J and t are both halved. -/
def vtMulti (N J r t : Nat) : Nat := vt N (J / 2) r (t / 2)

theorem vt_le_face (N J r t : Nat) : vt N J r t ≤ N + J := by
  unfold vt
  calc (N + J) * 1200000 / (1200000 + r * t) ≤ (N + J) * 1200000 / 1200000 :=
        Nat.div_le_div_left (by omega) (by omega)
    _ = N + J := by omega

theorem vt_antitone_t (N J r t t' : Nat) (h : t ≤ t') : vt N J r t' ≤ vt N J r t := by
  unfold vt
  exact Nat.div_le_div_left (by have := Nat.mul_le_mul_left r h; omega) (by omega)

theorem vt_antitone_r (N J r r' t : Nat) (h : r ≤ r') : vt N J r' t ≤ vt N J r t := by
  unfold vt
  exact Nat.div_le_div_left (by have := Nat.mul_le_mul_right t h; omega) (by omega)

/-- The two halvings pull in opposite directions: for some bonds the multi-amortization value is
higher, for others lower. -/
theorem vt_halvings_conflict :
    vtMulti 100000 0 5000 120 > vt 100000 0 5000 120 ∧
    vtMulti 100000 100000 1000 2 < vt 100000 100000 1000 2 := by decide

/-- Art. 16 n.º 2: factor by location coefficient `c` (in thousandths, 1,2 = 1200), inclusive
reading of "até" and "entre": the list of applicable factors.
Source: Lei 150/1999 [anexo] art. 16 n.º 2 (vigor 1900-01-01) -/
def factors16 (c : Nat) : List Nat :=
  (if c ≤ 1200 then [5] else []) ++ (if 1200 ≤ c ∧ c ≤ 1800 then [7] else []) ++
  (if 1800 ≤ c ∧ c ≤ 3500 then [10] else [])

/-- The coefficient values with two applicable factors are exactly 1,2 and 1,8 (within the CIMI
range 0–3,5). -/
theorem factor16_overlap (c : Nat) (h : c ≤ 3500) :
    (factors16 c).length = 2 ↔ (c = 1200 ∨ c = 1800) := by
  unfold factors16
  by_cases a : c ≤ 1200 <;> by_cases b : 1200 ≤ c <;> by_cases d : c ≤ 1800 <;>
    by_cases e : 1800 ≤ c <;> simp [a, b, d, e, h] <;> omega

/-- Choice rules: lower factor at the boundary (half-open reading `(1,2; 1,8]` closed on the left
band) or higher factor (the "maior valor" spirit of n.º 1). -/
def factorMin (c : Nat) : Nat := if c ≤ 1200 then 5 else if c ≤ 1800 then 7 else 10
def factorMax (c : Nat) : Nat := if c < 1200 then 5 else if c < 1800 then 7 else 10

theorem factorMin_mem (c : Nat) (h : c ≤ 3500) : factorMin c ∈ factors16 c := by
  unfold factorMin factors16
  by_cases a : c ≤ 1200 <;> by_cases d : c ≤ 1800 <;> simp [a, d, h] <;> omega

theorem factorMax_mem (c : Nat) (h : c ≤ 3500) : factorMax c ∈ factors16 c := by
  unfold factorMax factors16
  by_cases a : c < 1200 <;> by_cases d : c < 1800 <;> simp [a, d, h] <;> omega

theorem factor16_choice_mono (c c' : Nat) (h : c ≤ c') :
    factorMin c ≤ factorMin c' ∧ factorMax c ≤ factorMax c' ∧ factorMin c ≤ factorMax c := by
  unfold factorMin factorMax
  refine ⟨?_, ?_, ?_⟩ <;> split <;> split <;> (try split) <;> (try split) <;> omega

theorem factor16_range (c : Nat) :
    5 ≤ factorMin c ∧ factorMin c ≤ 10 ∧ 5 ≤ factorMax c ∧ factorMax c ≤ 10 := by
  unfold factorMin factorMax; refine ⟨?_, ?_, ?_, ?_⟩ <;> split <;> (try split) <;> omega

/-- Art. 16 n.º 1: value = max(declared, factor × average taxable income of the last 3 years);
scaled ×3 (sum of the three incomes).
Source: Lei 150/1999 [anexo] art. 16 n.º 1 (vigor 1900-01-01) -/
def val16x3 (declarado : Int) (factor : Nat) (r1 r2 r3 : Int) : Int :=
  max (3 * declarado) ((factor : Int) * (r1 + r2 + r3))

/-- Crossing the 1,8 coefficient raises the trespass component by 3/7 (+42,9 %). -/
theorem trespass_cliff_18 (r : Int) (hr : 0 < r) :
    7 * (val16x3 0 (factorMin 1801) r r r) = 10 * (val16x3 0 (factorMin 1800) r r r) := by
  simp [val16x3, factorMin]; omega

/-- Art. 17: transparency companies / liberal professions: max(declared trespass, factor-based).
Source: Lei 150/1999 [anexo] art. 17 (vigor 1900-01-01) -/
def val17x3 (declarado : Int) (c : Nat) (r1 r2 r3 : Int) : Int := val16x3 declarado (factorMin c) r1 r2 r3

/-- Value under arts. 16/17 is monotone in the coefficient for non-negative incomes. -/
theorem val17_mono_coef (d : Int) (c c' : Nat) (r1 r2 r3 : Int) (h : c ≤ c') (hr : 0 ≤ r1 + r2 + r3) :
    val17x3 d c r1 r2 r3 ≤ val17x3 d c' r1 r2 r3 := by
  unfold val17x3 val16x3
  have := (factor16_choice_mono c c' h).1
  have : ((factorMin c : Nat) : Int) * (r1 + r2 + r3) ≤ (factorMin c' : Int) * (r1 + r2 + r3) :=
    Int.mul_le_mul_of_nonneg_right (by omega) hr
  omega

/-! ## F. Gambling (verbas 11.2–11.4; art. 5 n.º 2) -/

/-- Verba 11.4: 20 % on the part of a jogos sociais prize exceeding € 5 000 (scaled).
Source: Lei 150/1999 [anexo2] verba 11.4 (vigor 2023-01-01) -/
def tax11_4 (p : Int) : Int := 20000 * max 0 (p - 500000)

/-- Net prize after verba 11.4 (scaled). -/
def net11_4 (p : Int) : Int := 100000 * p - tax11_4 p

theorem v11_4_net_mono (p q : Int) (h : p ≤ q) : net11_4 p ≤ net11_4 q := by
  unfold net11_4 tax11_4; omega

theorem v11_4_superadditive (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    tax11_4 a + tax11_4 b ≤ tax11_4 (a + b) := by
  unfold tax11_4; omega

/-- Per-instalment assessment of a 10 000 € prize paid in two halves: 0 instead of 1 000 €. -/
theorem v11_4_split_strict : tax11_4 500000 + tax11_4 500000 = 0 ∧
    tax11_4 1000000 = 100000 * 100000 := by decide

/-- Art. 5 n.º 2: each fractional payment bears the proportional part of the tax on the whole
prize (scaled by the prize `P`): the parts sum to the whole tax.
Source: Lei 150/1999 [anexo] art. 5 n.º 2 (vigor 2023-01-01) -/
def partTaxScaled (P a : Int) : Int := tax11_4 P * a

theorem art5_2_parts_sum (P a b : Int) (h : a + b = P) :
    partTaxScaled P a + partTaxScaled P b = tax11_4 P * P := by
  unfold partTaxScaled; rw [← Int.mul_add, h]

/-- Verba 11.2 "acrescendo 10 % quando atribuídos em espécie": reading (pp) adds 10 points to the
rate; reading (base) increases the base by 10 %. Returned ×10 to stay in ℤ.
Source: Lei 150/1999 [anexo2] verba 11.2 (vigor 2023-01-01) -/
def tax11_2x10_pp (rate p : Int) : Int := 10 * (rate + 10000) * p
def tax11_2x10_base (rate p : Int) : Int := rate * (11 * p)

/-- For every rate below 100 % (any sign) the percentage-point reading taxes in-kind prizes more. -/
theorem v11_2_readings (rate p : Int) (hr' : rate < 100000) (hp : 0 < p) :
    tax11_2x10_base rate p < tax11_2x10_pp rate p := by
  unfold tax11_2x10_base tax11_2x10_pp
  have : rate * p < 100000 * p := Int.mul_lt_mul_of_pos_right hr' hp
  have e1 : rate * (11 * p) = 11 * (rate * p) := by rw [Int.mul_left_comm]
  have e2 : 10 * (rate + 10000) * p = 10 * (rate * p) + 100000 * p := by
    rw [Int.mul_add, Int.add_mul, Int.mul_assoc]; omega
  omega

/-! ## G. Títulos de crédito (verbas 4, 23) -/

/-- Verbas 23.1–23.3: 0,5 % with a minimum of € 1 (scaled).
Source: Lei 150/1999 [anexo2] verba 23 (vigor 2023-01-01) -/
def tax23 (v : Int) : Int := max (100 * 100000) (500 * v)
/-- Verba 23.4: 0,5 % with a minimum of € 0,50. -/
def tax23_4 (v : Int) : Int := max (50 * 100000) (500 * v)
/-- Verba 4: € 0,05 per cheque (scaled). -/
def tax4 (n : Int) : Int := 5 * 100000 * n

/-- The € 1 minimum of verbas 23.1–23.3 is what the tax amounts to (strictly above the 0,5 %)
exactly for values below € 200. -/
theorem letra_min_binds_iff (v : Int) : 500 * v < tax23 v ↔ v < 20000 := by
  unfold tax23; omega
/-- The € 0,50 minimum of verba 23.4 binds exactly for values below € 100. -/
theorem fatura_min_binds_iff (v : Int) : 500 * v < tax23_4 v ↔ v < 10000 := by
  unfold tax23_4; omega

theorem tax23_mono (v w : Int) (h : v ≤ w) : tax23 v ≤ tax23 w ∧ tax23_4 v ≤ tax23_4 w := by
  unfold tax23 tax23_4; omega

/-! ## H. Payment on gratuitous transmissions (arts. 44 n.º 2, 45) -/

/-- Number of instalments: tax > € 1 000 is split into equal instalments, max 10, min € 200 each.
Modelling choice: the statute does not fix the count; we take the largest admissible one,
`min 10 ⌊T / 200 €⌋`.
Source: Lei 150/1999 [anexo] art. 45 n.º 3 (vigor 2025-07-01) -/
def nInst (T : Int) : Int := if T ≤ 100000 then 1 else min 10 (T / 20000)

/-- Equal instalment (the first absorbs rounding). -/
def prest (T : Int) : Int := T / nInst T

/-- Prompt-payment discount (art. 45 n.º 2): 0,5 % per month on each instalment except the first;
instalment k (k = 1 … n−1) falls due 6k months after the first (n.º 3), so the discount is
`prest × 500 × 6 × (1 + … + (n−1)) = prest × 1500 × n(n−1)` (scaled).
Source: Lei 150/1999 [anexo] art. 45 n.º 2–3 (vigor 2025-07-01) -/
def discount (T : Int) : Int :=
  if T ≤ 100000 then 0 else prest T * 1500 * (nInst T * (nInst T - 1))

/-- Cash needed to settle a liability `T` by prompt payment (scaled). -/
def payNow (T : Int) : Int := 100000 * T - discount T

theorem nInst_cases (T : Int) (h : 100000 < T) :
    (T < 120000 ∧ nInst T = 5) ∨ (120000 ≤ T ∧ T < 140000 ∧ nInst T = 6) ∨
    (140000 ≤ T ∧ T < 160000 ∧ nInst T = 7) ∨ (160000 ≤ T ∧ T < 180000 ∧ nInst T = 8) ∨
    (180000 ≤ T ∧ T < 200000 ∧ nInst T = 9) ∨ (200000 ≤ T ∧ nInst T = 10) := by
  unfold nInst; rw [if_neg (by omega)]; omega

theorem art45_instalment_bounds (T : Int) (h : 100000 < T) :
    5 ≤ nInst T ∧ nInst T ≤ 10 ∧ 20000 ≤ prest T := by
  unfold prest
  rcases nInst_cases T h with ⟨a, b⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b⟩
  all_goals first | (rw [c]; omega) | (rw [b]; omega)

theorem art45_discount_le (T : Int) (hT : 0 ≤ T) : 0 ≤ discount T ∧ discount T ≤ 13500 * T := by
  unfold discount
  split
  · omega
  · rename_i h
    unfold prest
    rcases nInst_cases T (by omega) with ⟨a, b⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b⟩
    all_goals first | (rw [c]; omega) | (rw [b]; omega)

theorem art45_cliff_1000 (T : Int) (h1 : 100000 < T) (h2 : T ≤ 106000) : payNow T < payNow 100000 := by
  have hn : nInst T = 5 := by unfold nInst; rw [if_neg (by omega)]; omega
  unfold payNow discount prest
  rw [if_neg (by omega), hn]; simp; omega

theorem art45_steps (k : Int) (h1 : 6 ≤ k) (h2 : k ≤ 10) :
    payNow (20000 * k) < payNow (20000 * k - 1) := by
  have : k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl <;> decide

/-- Art. 44 n.º 2: tax liquidated by the AT is collected/refunded only if ≥ € 10.
Source: Lei 150/1999 [anexo] art. 44 n.º 2 (vigor 2025-07-01) -/
def collected (T : Int) : Int := if 1000 ≤ T then T else 0

/-- Under the € 10 floor, the verba 1.2 10 % on a gift is never collected below € 100. -/
theorem art44_gift_floor (v : Int) (hv : 0 ≤ v) : collected (v / 10) = 0 ↔ v < 10000 := by
  unfold collected; split <;> omega

/-! ## I. Other exemptions as hinges (art. 7 n.º 1 j), n)) -/

/-- Art. 7 n.º 1 n): credit on a salary account is exempt "na parte em que não exceda, em cada mês,
o montante do salário"; taxable part at verba 17.1.4 (0,04 %).
Source: Lei 150/1999 [anexo] art. 7 n.º 1 n) (vigor 2024-01-01) -/
def taxSalaryAccount (credit salary : Int) : Int := 40 * max 0 (credit - salary)

/-- Art. 7 n.º 1 j): housing loans moved to another bank are exempt "até ao montante do capital em
dívida"; only the excess pays verba 17.1 at rate `r`.
Source: Lei 150/1999 [anexo] art. 7 n.º 1 j) (vigor 2024-01-01) -/
def taxHousingSwitch (r newLoan outstanding : Int) : Int := r * max 0 (newLoan - outstanding)

theorem salaryAccount_lipschitz (c c' s : Int) (h : c ≤ c') :
    0 ≤ taxSalaryAccount c' s - taxSalaryAccount c s ∧ taxSalaryAccount c' s - taxSalaryAccount c s ≤ 40 * (c' - c) := by
  unfold taxSalaryAccount; omega

theorem housingSwitch_le (newLoan outstanding : Int) (h : 0 ≤ outstanding) :
    taxHousingSwitch 600 newLoan outstanding ≤ 600 * max 0 newLoan := by
  unfold taxHousingSwitch; omega

/-! ## J. Comparison of the two TGIS texts in the DB (rates in 10⁻⁴ %, 1 % = 10 000) -/

/-- Rates of `anexo2` (vigor 2023-01-01). Source: Lei 150/1999 [anexo2] (vigor 2023-01-01) -/
def tgis2023 : List (String × Nat) :=
  [("1.1", 8000), ("1.2", 100000), ("2", 100000), ("10.1", 400), ("10.2", 5000), ("10.3", 6000),
   ("11.1.1", 250000), ("11.1.2", 250000), ("11.2.1", 250000), ("11.2.2", 350000), ("11.3", 45000),
   ("11.4", 200000), ("17.1.1", 400), ("17.1.2", 5000), ("17.1.3", 6000), ("17.1.4", 400),
   ("17.2.1", 1410), ("17.2.2", 17600), ("17.2.3", 17600), ("17.2.4", 1410), ("17.3.1", 40000),
   ("17.3.2", 40000), ("17.3.3", 30000), ("17.3.4", 40000), ("18", 5000), ("21", 5000),
   ("22.1.1", 30000), ("22.1.2", 50000), ("22.1.3", 50000), ("22.1.4", 50000), ("22.1.5", 90000),
   ("22.2", 20000), ("23.1", 5000), ("23.2", 5000), ("23.3", 5000), ("23.4", 5000),
   ("27.1", 50000), ("27.2", 50000), ("29.1", 25), ("29.2", 125), ("30", 40000)]

/-- Rates of `anexo3` (vigor 2020-04-01). Source: Lei 150/1999 [anexo3] (vigor 2020-04-01) -/
def tgis2020 : List (String × Nat) :=
  [("1.1", 8000), ("1.2", 100000), ("2", 100000), ("10.1", 400), ("10.2", 5000), ("10.3", 6000),
   ("11.1.1", 250000), ("11.1.2", 250000), ("11.2.1", 250000), ("11.2.2", 350000), ("11.3", 45000),
   ("17.1.1", 400), ("17.1.2", 5000), ("17.1.3", 6000), ("17.1.4", 400),
   ("17.2.1", 1410), ("17.2.2", 17600), ("17.2.3", 17600), ("17.2.4", 1410), ("18", 5000),
   ("21", 5000), ("22.1.1", 30000), ("22.1.2", 50000), ("22.1.3", 50000), ("22.1.4", 50000),
   ("22.1.5", 90000), ("22.2", 20000), ("23.1", 5000), ("23.2", 5000), ("23.3", 5000),
   ("23.4", 5000), ("27.1", 50000), ("27.2", 50000)]

theorem tgis_2020_rates_kept :
    tgis2020.all (fun e => tgis2023.lookup e.1 == some e.2) = true := by decide +kernel

theorem tgis_new_verbas :
    (tgis2023.filter (fun e => (tgis2020.lookup e.1).isNone)).map Prod.fst =
      ["11.4", "17.3.1", "17.3.2", "17.3.3", "17.3.4", "29.1", "29.2", "30"] := by decide +kernel

/-- The table rates agree with the `Bands` instances used above (×10 unit change). -/
theorem tables_match_bands :
    tgis2023.lookup "17.1.1" = some (10 * 40) ∧ tgis2023.lookup "17.1.3" = some (10 * 600) ∧
    tgis2023.lookup "17.2.1" = some (10 * 141) ∧ tgis2023.lookup "17.2.2" = some (10 * 1760) ∧
    tgis2023.lookup "10.3" = some (10 * 600) := by decide +kernel

end Law.Fiscal.Selo
