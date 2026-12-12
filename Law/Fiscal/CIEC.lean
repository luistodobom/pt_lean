import Law.Common

/-!
# Código dos Impostos Especiais de Consumo (CIEC) — rates, floors, regional differentials

All statutory text is from act `DL 73/2010`, ctx `anexo` (the Código), consolidated text in
`data/dre.sqlite3` (latest `vigor` of each article). Units: money in cents (or in
10⁻⁵ cent where a milli-percent rate multiplies an amount), alcohol in hundredths of % vol, Plato
in hundredths of a degree, sugar in tenths of g/l.

## (1) What is formalized
* **Beer** (art. 71 n.º 1–2; art. 66 n.º 2 a)): the six alíneas literally (`beerBand`), the
  decision procedure (`beerRate`), and the competing per-hl×degree reading of n.º 1 (`beerTaxR2`).
* **Other alcohol rates** (arts. 72–76 n.º 2), the intermediate/spirits boundary at 22 % vol
  (art. 66 n.º 2 f), n.º 3 b)), the medronho 25 % rate with its 31-12-2026 sunset (art. 76 n.º 3).
* **Regional differentials** (art. 77 n.º 1–2 Açores; art. 78 n.º 1–5 Madeira) and **small
  producers** (art. 79 small distilleries incl. the non-cumulation rule n.º 3; art. 80 small
  breweries; art. 80-A small independent producers) as a generic annual-limit cliff `smallTax2`.
* **Sweetened non-alcoholic drinks** (art. 87-C n.º 2 a)–e)): drinks, liquid and solid concentrates.
* **Cigarettes** (art. 103 n.º 1–6): specific + ad valorem, the minimum tax = IMTR − IVA of the pack,
  with two readings of the IVA term of the IMTR in n.º 6 (A: IVA contained in the PMP; B: IVA rate
  applied on top of the PMP); everything parametric in the specific element, ad valorem rate, IVA
  rate (not in this act) and PMP.
* **Regional cigarettes** (art. 105 Açores, art. 105-A Madeira incl. the n.º 3 add-on and the
  80 % / 87 % floors).
* **Other tobacco** (art. 103-A heated tobacco, 104 cigars/cigarillos/water-pipe, 104-A fine-cut,
  104-B water-pipe, 104-C e-liquids, 104-D nicotine pouches), their floors expressed through the
  equivalence factors, and the weight-rounding rule.
* **Personal-use guide levels** (art. 61 n.º 3) measured with the Code's own equivalence factors.
* **Energy products**: art. 92 n.º 1–2 portaria admissibility, n.º 4 LPG rates; art. 93-A n.º 5
  refund cap.
* **Losses in circulation** (art. 49 n.º 2 a)–b)); **payment** (art. 12 n.º 1, 3; art. 13 n.º 4 a);
  art. 14 n.º 1, 4, 6).

## (2) FINDINGS
* **Beer table is a partition and monotone in both variables** (`beerBand_unique`,
  `beerBand_cover`, `beerRate_eq_band`, `beerRate_mono_plato`, `beerRate_mono_alc`), with cliffs:
  crossing 3,5 % vol at least doubles the rate for every beer above 7º Plato
  (`beer_alc_cliff_doubles`); the largest Plato step is +7,23 €/hl at exactly 7º → 7,01º
  (`beer_plato_jump_le`, `beer_plato_jump_at7`, `beer_plato_jump_iff`).
* **Unit of art. 71 n.º 1**: under the per-hl×degree reading the tax is *not* monotone in alcohol
  (`beerR2_not_mono_alc`); it is monotone in alcohol exactly for beers of ≥ 2,8º Plato
  (`beerR2_mono_alc_iff`), in particular for all beers with Plato ≥ 2 × % vol
  (`beerR2_mono_alc_plausible`); the per-hl reading (consistent with "(euro)/hl" in n.º 2) is
  unconditionally monotone.
* **Small-producer cliff** (`small_cliff`): for every limit and positive rate, one extra hl above the
  limit more than doubles the year's tax (assuming the status, and the 50 % rate, are lost for the
  whole year's production once the limit is exceeded — the Code is silent on in-year overshoot). For a small brewery (art. 80) at 19,29 €/hl and a net price
  of 100 €/hl, every production in (200 000, 223 900] hl yields lower net receipts than 200 000 hl
  (`brewery_dominated`, `brewery_dominated_tight`). Halving preserves band monotonicity
  (`small_beer_mono`).
* **22 % vol cliff** (`cliff22_up`, `cliff22_quadruple`): an NC 2204–2206 product crossing 22 % vol
  becomes a spirit; for every spirits rate ≥ 399,46 €/hl the tax jumps up, and at the current
  1 602,51 €/hl at least quadruples (87,92 → ≥ 352,71 €/hl of product).
* **Regional spirits are coherently ordered** (`regional_chain`): local < shipped to the continent <
  continental, for both regions and every positive rate. The Madeira fixed rate (1 253,70 €) is above
  the small-distillery 50 % iff the continental rate < 2 507,40 € (`madeira_vs_small`); under the
  non-cumulation rule of art. 79 n.º 3 a Madeira small distillery loses the Madeira differential
  entirely (`small_madeira_readings`).
* **Art. 79 n.º 3 does not exclude cumulation with the medronho rate of art. 76 n.º 3**: read
  literally a small medronho distillery pays 12,5 % (`medronho_small_cumulates`). The medronho rate
  quadruples on 1-1-2027, 22 days after the snapshot (`medronho_sunset`, `medronho_days_left`).
* **Sugar tax** monotone in all three tables (`sugar_mono`); the only big cliff is at 80 g/l
  (+13,92 €/hl, `sugar_cliff80`).
* **Cigarette minimum tax (reading A) binds exactly below the PMP** (`minA_binds_iff`), for every
  specific element, ad valorem ≥ 0, IVA > 0 and PMP; the floor is tangent at the PMP
  (`minA_at_PMP`). Consequences: below the PMP, tobacco tax + IVA is a constant equal to the IMTR
  (`burden_const_below`); **cheaper cigarettes pay strictly more tobacco tax**
  (`taxA_strict_anti_below`); the tax is minimal exactly at the PMP (`taxA_min_at_PMP`,
  `taxA_eq_normU_above`).
* **Reading B of n.º 6 is incoherent**: the "minimum" exceeds the normal tax at the PMP itself
  (`minB_exceeds_at_PMP`), and with the current rates and IVA 23 % it binds for every price up to
  21 % above the PMP (`minB_binds_above`). Reading A is the coherent one.
* **The Azores/Madeira small-producer cigarette regimes are surcharges at ordinary prices**: the
  Açores normal element (35,36 € + 42 %) is below the continental one (151,88 € + 1 %) iff the price
  is ≤ 284,19 €/1000 (≈ 5,68 € per pack) (`acores_normal_lt_iff`); for every IVA rate and PMP, a
  regional cigarette priced above max(PMP, 284,20 €/1000) pays strictly more than a continental-rate
  one (`acores_dearer`). Madeira: threshold 1 098,38 €/1000 (`madeira_normal_lt_iff`,
  `madeira_dearer`).
* **Heated and fine-cut tobacco floors bind for all cheap products**: for every PMP, ad valorem
  rate and reading, the floor binds for heated tobacco up to 0,93 €/g (`heated_floor_binds`) and for
  fine-cut up to 0,74 €/g (`fine_floor_binds`); the specific elements alone never reach the floor.
* **E-liquids: one of art. 104-C n.º 2 or n.º 4–5 is dead text** (`eliquid_rates_dead`,
  `eliquid_dichotomy`): reading the 0,05 ml equivalence as "0,05 ml ≡ 1 cigarette", every floor
  exceeds the corresponding specific rate (all four products) for every cigarette specific element
  ≥ 105,31 € (current 151,88 €); reading it as a multiplier, the floors never bind.
* **Cigars (art. 104 n.º 1 a))**: the "percentage" 451,92 €/milheiro read as a percentage is
  incoherent (tax > 4 × the VAT-inclusive price, `cigar_V_incoherent`); read as a specific amount the floor of n.º 2 a)
  (416,22 €) is dead (`cigar_floor_dead_S`). The cigarillo floor of n.º 2 b) is dead too
  (`cigarillo_floor_dead`).
* **Water-pipe tobacco: art. 104 n.º 1 e) (50 %) conflicts with art. 104-B n.º 2 (75 %)** for every
  positive price (`hookah_conflict`).
* **Weight rounding is ordinary round-half-up and monotone** (`roundRule_eq`, `roundRule_mono`,
  `pouch_mono`); up to 0,49 g per pack goes untaxed (`pouch_round_gap`).
* **Art. 61 n.º 3 guide levels are non-uniform in cigarette equivalents** using the Code's own
  equivalence factors: 800 (cigarettes), 2000 (fine-cut), 61 (heated), 600 (e-liquid)
  (`guide_nonuniform`).
* **Art. 92 n.º 1 and n.º 2 are jointly satisfiable iff the floor is ≤ the ceiling**
  (`isp_feasible_iff`, a generic interval fact): the floor (road contribution + CO₂ adicionamento,
  the latter indexed to ETS auction prices by art. 92-A n.º 2) is not bounded by anything in the
  text, so nothing guarantees it stays below the fixed statutory ceiling. No concrete conflict is
  shown: the n.º 1 intervals are images absent from the DB. LPG motor fuel is 14–17× the heating rate for every admissible
  heating rate (`lpg_ratio`). Refund cap: full below 25 000 l, partial above 40 000 l for every
  admissible portaria (`refund_full_low`, `refund_partial_high`).
* **Art. 49 n.º 2 a)/b) leave a gap at exactly 1 400 000 l** (`tanker_gap`; the residual alínea e)
  may fill it at 0,4 % for gasolines, not for the kerosene codes) and the absolute loss
  franchise is non-monotone: every tanker cargo in (1 400 000, 1 999 998] l is allowed less loss than
  a 1 399 999 l cargo (`tanker_nonmono`); for heavy oils the (garbled "1000 kg-ar") threshold is
  irrelevant (`heavy_threshold_irrelevant`).
* **Payment**: the € 10 de minimis rule is the only discontinuity of the collected amount
  (`collected_step`; the 30 l non-commercial-drinks limb of art. 12 n.º 3 is not modelled).
  `guarantee_covers` (art. 14 n.º 6) is a definitional sanity check, not a finding.

## (3) Deliberately left out
* Art. 92 n.º 1, 92-A n.º 1, 94 n.º 4 and 95 rate intervals are images ("ver documento original")
  absent from the DB: only the textual parts of arts. 92–95 are formalized (art. 93 colored diesel
  rules, 94/95 regional ISP, 88–91 incidence and exemptions are qualitative).
* Art. 103 n.º 8 (computation of the PMP) and n.º 9 (correction of the ad valorem rate by the
  Directive 2011/64 threshold, not in the DB); the PMP is a parameter.
* The IVA rate is a parameter (CIVA, not this act); the add-on of art. 105-A n.º 3 is treated as
  outside the minimum (both placements agree above the PMP, which is where `madeira_dearer` holds).
* Art. 87-C n.º 1 refers to "alínea c) do número seguinte" for a different unit, but n.º 2 c) is a
  drink band; the concentrates are in n.º 2 e) — a stale cross-reference, noted but not formalized.
* Art. 48 storage-loss limits, arts. 66–67 and 87-A/87-B exemptions (qualitative conditions).
* The rates in the DB are taken as they stand (e.g. cigarette ad valorem 1 %).
-/

namespace Law.Fiscal.CIEC

/-! ## 1. Beer (art. 71) -/

/-- The beer rate in cents/hl of finished product. `alc` = acquired alcohol in hundredths of
% vol (3,5 % vol = 350); `pl` = degrees Plato in hundredths (7º = 700). Returns 0 for products that
are not beer (≤ 0,5 % vol, art. 66 n.º 2 a)).
Source: DL 73/2010 [anexo] art. 71 n.º 2 a)–f) (vigor 1900-01-01)
Source: DL 73/2010 [anexo] art. 66 n.º 2 a) (vigor 1900-01-01) -/
def beerRate (alc pl : Nat) : Int :=
  if alc ≤ 50 then 0
  else if alc ≤ 350 then 964
  else if pl ≤ 700 then 1206
  else if pl ≤ 1100 then 1929
  else if pl ≤ 1300 then 2413
  else if pl ≤ 1500 then 2895
  else 3385

/-- The six alíneas of art. 71 n.º 2, transcribed literally as conditions (alínea k ↦ `k`).
Source: DL 73/2010 [anexo] art. 71 n.º 2 a)–f) (vigor 1900-01-01) -/
def beerBand : Nat → Nat → Nat → Prop
  | 1, alc, _ => 50 < alc ∧ alc ≤ 350
  | 2, alc, pl => 350 < alc ∧ pl ≤ 700
  | 3, alc, pl => 350 < alc ∧ 700 < pl ∧ pl ≤ 1100
  | 4, alc, pl => 350 < alc ∧ 1100 < pl ∧ pl ≤ 1300
  | 5, alc, pl => 350 < alc ∧ 1300 < pl ∧ pl ≤ 1500
  | 6, alc, pl => 350 < alc ∧ 1500 < pl
  | _, _, _ => False

/-- Rate attached to each alínea, cents/hl.
Source: DL 73/2010 [anexo] art. 71 n.º 2 a)–f) (vigor 1900-01-01) -/
def bandRate : Nat → Int
  | 1 => 964 | 2 => 1206 | 3 => 1929 | 4 => 2413 | 5 => 2895 | 6 => 3385 | _ => 0

/-- Index of the alínea selected by a nested decision procedure. -/
def beerIdx (alc pl : Nat) : Nat :=
  if alc ≤ 350 then 1 else if pl ≤ 700 then 2 else if pl ≤ 1100 then 3
  else if pl ≤ 1300 then 4 else if pl ≤ 1500 then 5 else 6

/-- Any alínea that literally applies is the one picked by `beerIdx`: the alíneas are pairwise
exclusive. -/
theorem beerBand_unique {k alc pl : Nat} (h : beerBand k alc pl) : k = beerIdx alc pl := by
  match k, h with
  | 1, h | 2, h | 3, h | 4, h | 5, h | 6, h =>
    simp only [beerBand] at h; unfold beerIdx; (repeat' split) <;> omega

/-- The alíneas cover every beer (> 0,5 % vol): no gap in art. 71 n.º 2. -/
theorem beerBand_cover (alc pl : Nat) (h : 50 < alc) : beerBand (beerIdx alc pl) alc pl := by
  unfold beerIdx; (repeat' split) <;> simp only [beerBand] <;> omega

/-- Exactly one alínea applies to each beer, and `beerRate` is its rate. -/
theorem beerRate_eq_band (alc pl : Nat) (h : 50 < alc) :
    beerRate alc pl = bandRate (beerIdx alc pl) := by
  unfold beerRate beerIdx; (repeat' split) <;> first | omega | rfl

/-- Monotone in degrees Plato (alcohol fixed). -/
theorem beerRate_mono_plato (alc : Nat) {p q : Nat} (h : p ≤ q) :
    beerRate alc p ≤ beerRate alc q := by
  unfold beerRate; (repeat' split) <;> omega

/-- Monotone in alcohol content (Plato fixed), for all beers. -/
theorem beerRate_mono_alc {a b : Nat} (pl : Nat) (h : a ≤ b) :
    beerRate a pl ≤ beerRate b pl := by
  unfold beerRate; (repeat' split) <;> omega

/-- The alcohol cliff at 3,5 % vol: for every beer above 7º Plato, crossing 3,5 % vol at least
doubles the rate (9,64 → ≥ 19,29 €/hl). -/
theorem beer_alc_cliff_doubles {a b pl : Nat} (ha : 50 < a) (ha' : a ≤ 350) (hb : 350 < b)
    (hp : 700 < pl) : 2 * beerRate a pl ≤ beerRate b pl := by
  unfold beerRate; (repeat' split) <;> omega

/-- The largest one-step jump in Plato (0,01º) is 7,23 €/hl, reached exactly at 7º → 7,01º. -/
theorem beer_plato_jump_le (alc pl : Nat) :
    beerRate alc (pl + 1) - beerRate alc pl ≤ 723 := by
  unfold beerRate; (repeat' split) <;> omega

theorem beer_plato_jump_at7 (alc : Nat) (h : 350 < alc) :
    beerRate alc 701 - beerRate alc 700 = 723 := by
  unfold beerRate; (repeat' split) <;> omega

/-- ... and 7º → 7,01º (above 3,5 % vol) is the *only* place where the maximal step occurs. -/
theorem beer_plato_jump_iff (alc pl : Nat) :
    beerRate alc (pl + 1) - beerRate alc pl = 723 ↔ 350 < alc ∧ pl = 700 := by
  unfold beerRate; (repeat' split) <;> omega

/-- Reading R2 of art. 71 n.º 1 ("unidade tributável ... hectolitros/grau plato, ou grau
alcoólico"): the rate is per hl × degree (Plato for b)–f), % vol for a)). Units: cents × hundredths
of a degree, per hl.
Source: DL 73/2010 [anexo] art. 71 n.º 1–2 (vigor 1900-01-01) -/
def beerTaxR2 (alc pl : Nat) : Int :=
  if alc ≤ 50 then 0 else if alc ≤ 350 then 964 * alc else beerRate alc pl * pl

/-- Under R2 the tax is not monotone in alcohol: a 3,51 % vol beer of 1º Plato pays less than a
3,5 % vol beer. -/
theorem beerR2_not_mono_alc : beerTaxR2 351 100 < beerTaxR2 350 100 := by decide

/-- ... but R2 is monotone in alcohol for physically plausible beers (Plato ≥ 2 × % vol) — a
*sufficient* condition only; the exact one is `beerR2_mono_alc_iff`. The per-hl reading R1
(`beerRate_mono_alc`) is monotone with no side condition. -/
theorem beerR2_mono_alc_plausible {a b pl : Nat} (h : a ≤ b) (hp : 2 * b ≤ pl) :
    beerTaxR2 a pl ≤ beerTaxR2 b pl := by
  unfold beerTaxR2 beerRate; (repeat' split) <;> omega

/-- Exact characterization: at fixed Plato, R2 is monotone in alcohol iff the beer has at least
2,8º Plato (the 3,5 % vol step 9,64 × 3,5 → 12,06 × Plato must not go down). -/
theorem beerR2_mono_alc_iff (pl : Nat) :
    (∀ a b : Nat, a ≤ b → beerTaxR2 a pl ≤ beerTaxR2 b pl) ↔ 280 ≤ pl := by
  constructor
  · intro h
    have h1 := h 350 351 (by omega)
    unfold beerTaxR2 beerRate at h1
    simp only [show ¬ ((350:Nat) ≤ 50) by omega, show (350:Nat) ≤ 350 by omega,
      show ¬ ((351:Nat) ≤ 50) by omega, show ¬ ((351:Nat) ≤ 350) by omega, ite_true,
      ite_false] at h1
    (repeat' split at h1) <;> omega
  · intro hp a b hab
    unfold beerTaxR2 beerRate; (repeat' split) <;> omega

/-! ## 2. Small producers (arts. 79, 80, 80-A): 50 % of the normal rate below an annual limit -/

/-- Tax in half-cents on annual production `Q` (hl) at normal rate `r` (cents/hl), when the 50 %
rate applies to all production of producers not exceeding the annual limit `L`. Modelling choice:
the status (granted by the director of the customs office) is assumed to be lost for the *whole*
year's production as soon as the limit is exceeded; the Code does not say how an in-year
overshoot is treated.
Source: DL 73/2010 [anexo] art. 80 n.º 1 a), 3 (vigor 1900-01-01) — L = 200 000 hl of beer
Source: DL 73/2010 [anexo] art. 80-A n.º 1 a), 4 (vigor 1900-01-01) — L = 250 hl / 15 000 hl
Source: DL 73/2010 [anexo] art. 79 n.º 1 a), 2 (vigor 1900-01-01) — L = 10 hl pure alcohol -/
def smallTax2 (L Q r : Int) : Int := if Q ≤ L then Q * r else 2 * Q * r

/-- Source: DL 73/2010 [anexo] art. 80 n.º 1 a) (vigor 1900-01-01) -/
def breweryLimit : Int := 200000
/-- Source: DL 73/2010 [anexo] art. 80-A n.º 1 a) (vigor 1900-01-01) -/
def intermediateLimit : Int := 250
/-- Source: DL 73/2010 [anexo] art. 80-A n.º 1 a) (vigor 1900-01-01) -/
def fermentedLimit : Int := 15000
/-- Source: DL 73/2010 [anexo] art. 79 n.º 1 a) (vigor 1900-01-01) -/
def distilleryLimit : Int := 10

/-- The status cliff: one extra hectolitre above the limit more than doubles the whole year's tax,
for every limit and every positive rate. -/
theorem small_cliff (L r : Int) (hL : 0 ≤ L) (hr : 0 < r) :
    2 * smallTax2 L L r < smallTax2 L (L + 1) r := by
  unfold smallTax2
  have h1 : L * r ≤ L * r := Int.le_refl _
  simp only [Int.le_refl, ite_true, show ¬ (L + 1 ≤ L) by omega, ite_false]
  have : 2 * (L + 1) * r = 2 * (L * r) + 2 * r := by grind
  omega

/-- Net receipts (half-cents) at net price `v` cents/hl before excise. A producer just above the
limit keeps less than one exactly at the limit whenever `2Q(v−r) < L(2v−r)`; in particular, for
every price `v ≥ r`, every production in `(L, L + L·r/(2(v−r)))` is dominated. Concretely, with the
beer rate of alínea c) (19,29 €/hl) and a net price of 1 €/l (100 €/hl), a brewery producing
anything in (200 000 hl, 223 900 hl] keeps less than at 200 000 hl, and 223 901 hl is the first
production that breaks even again (`brewery_dominated_tight`). -/
def net2 (L Q r v : Int) : Int := 2 * Q * v - smallTax2 L Q r

theorem brewery_dominated (Q : Int) (h1 : breweryLimit < Q) (h2 : Q ≤ 223900) :
    net2 breweryLimit Q 1929 10000 < net2 breweryLimit breweryLimit 1929 10000 := by
  unfold net2 smallTax2 breweryLimit at *
  simp only [show ¬ (Q ≤ 200000) by omega, ite_false, show (200000:Int) ≤ 200000 by omega, ite_true]
  omega

theorem brewery_dominated_tight (Q : Int) (h1 : 223901 ≤ Q) :
    net2 breweryLimit breweryLimit 1929 10000 < net2 breweryLimit Q 1929 10000 := by
  unfold net2 smallTax2 breweryLimit at *
  simp only [show ¬ (Q ≤ 200000) by omega, ite_false, show (200000:Int) ≤ 200000 by omega, ite_true]
  omega

/-- Small-producer status preserves the monotonicity of the beer bands (each band halved). -/
theorem small_beer_mono (Q : Int) (hQ : 0 ≤ Q) (alc : Nat) {p q : Nat} (h : p ≤ q) :
    smallTax2 breweryLimit Q (beerRate alc p) ≤ smallTax2 breweryLimit Q (beerRate alc q) := by
  have hm := beerRate_mono_plato alc h
  unfold smallTax2; split
  · exact Int.mul_le_mul_of_nonneg_left hm hQ
  · exact Int.mul_le_mul_of_nonneg_left hm (by omega)

/-! ## 3. Other alcoholic beverages, spirits, regional rates (arts. 66, 72–79) -/

/-- Source: DL 73/2010 [anexo] art. 72 n.º 2 (vigor 1900-01-01) — wine, cents/hl -/
def wineRate : Int := 0
/-- Source: DL 73/2010 [anexo] art. 73 n.º 2 (vigor 1900-01-01) — other fermented, cents/hl -/
def otherFermentedRate : Int := 1206
/-- Source: DL 73/2010 [anexo] art. 74 n.º 2 (vigor 1900-01-01) — intermediate products, cents/hl -/
def intermediateRate : Int := 8792
/-- Spirits and ethyl alcohol, cents per hl of pure alcohol.
Source: DL 73/2010 [anexo] art. 76 n.º 2 (vigor 2026-01-01); art. 75 n.º 2 (vigor 1900-01-01) -/
def spiritsRate : Int := 160251

/-- Tax per hl of *product* (cents × 10⁻⁴) of a product of NC 2204–2206 with `alc` hundredths of
% vol, above 1,2 % vol: an intermediate product up to 22 % vol, equiparado a bebida espirituosa
above (taxed on pure alcohol at rate `B`).
Source: DL 73/2010 [anexo] art. 66 n.º 2 f), n.º 3 b) (vigor 1900-01-01); art. 74 n.º 2; art. 76 n.º 2 -/
def ncWineTax (B : Int) (alc : Nat) : Int :=
  if alc ≤ 2200 then intermediateRate * 10000 else B * alc

/-- The 22 % vol cliff: for every spirits rate `B ≥ 399,46 €/hl`, crossing 22 % vol raises the tax;
at the current 1 602,51 €/hl it is at least quadrupled for every such product. -/
theorem cliff22_up (B : Int) (hB : 39946 ≤ B) (alc : Nat) (h : 2200 < alc) :
    ncWineTax B 2200 < ncWineTax B alc := by
  unfold ncWineTax intermediateRate
  simp only [show ¬ (alc ≤ 2200) by omega, ite_false, show (2200:Nat) ≤ 2200 by omega, ite_true]
  have : B * 2201 ≤ B * (alc : Int) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

theorem cliff22_quadruple (B : Int) (hB : spiritsRate ≤ B) (alc : Nat) (h : 2200 < alc) :
    4 * ncWineTax B 2200 ≤ ncWineTax B alc := by
  unfold ncWineTax intermediateRate spiritsRate at *
  simp only [show ¬ (alc ≤ 2200) by omega, ite_false, show (2200:Nat) ≤ 2200 by omega, ite_true]
  have : B * 2201 ≤ B * (alc : Int) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

/-- Regional and reduced spirits rates, in units of 10⁻⁵ cent per hl of pure alcohol, as a function
of the continental rate `B` (cents/hl). Percentages in milli-percent.
Source: DL 73/2010 [anexo] art. 77 n.º 1 (vigor 1900-01-01) — Açores products consumed in Açores, 25 % -/
def acoresLocal (B : Int) : Int := B * 25000
/-- Source: DL 73/2010 [anexo] art. 77 n.º 2 (vigor 1900-01-01) — Açores products consumed on the continent, 50 % -/
def acoresToCont (B : Int) : Int := B * 50000
/-- Source: DL 73/2010 [anexo] art. 78 n.º 1, 2 (vigor 1900-01-01) — spirits/alcohol consumed in Madeira, 1 253,70 €/hl -/
def madeiraGeneral : Int := 125370 * 100000
/-- Source: DL 73/2010 [anexo] art. 78 n.º 4 a) (vigor 1900-01-01) — Rum da Madeira, 40 % of art. 76 n.º 2 -/
def madeiraRum (B : Int) : Int := B * 40000
/-- Source: DL 73/2010 [anexo] art. 78 n.º 4 b) (vigor 1900-01-01) — regional liqueurs, 28 % -/
def madeiraLicor (B : Int) : Int := B * 28000
/-- Source: DL 73/2010 [anexo] art. 78 n.º 5 (vigor 1900-01-01) — n.º 4 products consumed on the continent, 50 % -/
def madeiraToCont (B : Int) : Int := B * 50000
/-- Source: DL 73/2010 [anexo] art. 79 n.º 2 (vigor 1900-01-01) — small distilleries, 50 % -/
def smallDistillery (B : Int) : Int := B * 50000
/-- Source: DL 73/2010 [anexo] art. 76 n.º 3 (vigor 2026-01-01) — medronho spirits, 25 % "até 31 de
dezembro de 2026". -/
def medronho (B : Int) (d : Law.Date) : Int :=
  if d.key ≤ 20261231 then B * 25000 else B * 100000

/-- The regional chains are strictly ordered for every positive continental rate:
local < shipped to the continent < continental rate. -/
theorem regional_chain (B : Int) (hB : 0 < B) :
    acoresLocal B < acoresToCont B ∧ acoresToCont B < B * 100000 ∧
    madeiraLicor B < madeiraRum B ∧ madeiraRum B < madeiraToCont B ∧
    madeiraToCont B < B * 100000 := by
  unfold acoresLocal acoresToCont madeiraLicor madeiraRum madeiraToCont; omega

/-- The Madeira general spirits rate (78 n.º 1, a fixed amount) is above the small-distillery rate
iff the continental rate is below 2 507,40 €/hl; at the current rate a small Madeira distillery
prefers the art. 79 regime (and art. 79 n.º 3 forbids combining the two). -/
theorem madeira_vs_small (B : Int) : smallDistillery B < madeiraGeneral ↔ B < 250740 := by
  unfold smallDistillery madeiraGeneral; omega

/-- Two readings of the non-cumulation rule (art. 79 n.º 3) for a small distillery in Madeira:
`cum` = 50 % of the Madeira rate; `nonCum` = the better of the two regimes. -/
def smallMadeiraCum : Int := madeiraGeneral / 2
def smallMadeiraNonCum (B : Int) : Int := min madeiraGeneral (smallDistillery B)

/-- Under non-cumulation, a small distillery in Madeira pays exactly what a continental small
distillery pays (the Madeira differential is lost) for every continental rate up to 2 507,40 €; the
cumulative reading would be strictly lower whenever `B > 1 253,70 €`. -/
theorem small_madeira_readings (B : Int) (h1 : 125370 < B) (h2 : B < 250740) :
    smallMadeiraNonCum B = smallDistillery B ∧ smallMadeiraCum < smallMadeiraNonCum B := by
  unfold smallMadeiraNonCum smallMadeiraCum smallDistillery madeiraGeneral
  constructor <;> simp only [Int.min_def] <;> split <;> omega

/-- Art. 79 n.º 3 excludes cumulation only with arts. 77 and 78, not with the medronho rate of
art. 76 n.º 3: the literal (cumulative) reading gives a small medronho distillery 12,5 %, strictly
below either regime alone, for every positive rate. The cumulation itself is the interpretive
claim (read off the text of art. 79 n.º 3); the theorem only checks the resulting ordering of rates
in the model's units. -/
theorem medronho_small_cumulates (B : Int) (hB : 0 < B) :
    B * 12500 < medronho B ⟨2026, 12, 1⟩ ∧ medronho B ⟨2026, 12, 1⟩ < smallDistillery B := by
  unfold medronho smallDistillery Law.Date.key; simp; omega

/-- The medronho sunset: on 1 January 2027 the rate quadruples, for every rate and every later
date; the last reduced day is 22 days after the DB snapshot. -/
theorem medronho_sunset (B : Int) (d : Law.Date) (hd : 20261231 < d.key) :
    medronho B d = 4 * medronho B ⟨2026, 12, 31⟩ := by
  unfold medronho; simp only [show ¬ (d.key ≤ 20261231) by omega, ite_false]
  simp [Law.Date.key]; omega

theorem medronho_days_left :
    Law.Date.toDays ⟨2026, 12, 31⟩ - Law.Date.toDays Law.snapshot = 22 := by decide

/-! ## 4. Non-alcoholic sweetened drinks (art. 87-C) -/

/-- Sugar band of art. 87-C n.º 2, sugar `g` in tenths of g/l (25 g/l = 250).
Source: DL 73/2010 [anexo] art. 87-C n.º 2 a)–d), e) (vigor 1900-01-01) -/
def sugarBand (g : Nat) : Nat := if g < 250 then 0 else if g < 500 then 1 else if g < 800 then 2 else 3

/-- Source: DL 73/2010 [anexo] art. 87-C n.º 2 a)–d) (vigor 1900-01-01), cents/hl -/
def drinkRate : Nat → Int | 0 => 116 | 1 => 695 | 2 => 926 | _ => 2318
/-- Source: DL 73/2010 [anexo] art. 87-C n.º 2 e) i) (vigor 1900-01-01), cents/hl -/
def liquidConcRate : Nat → Int | 0 => 695 | 1 => 4172 | 2 => 5562 | _ => 13906
/-- Source: DL 73/2010 [anexo] art. 87-C n.º 2 e) ii) (vigor 1900-01-01), cents per 100 kg -/
def solidConcRate : Nat → Int | 0 => 1159 | 1 => 6953 | 2 => 9271 | _ => 23178

theorem sugar_mono {g h : Nat} (hgh : g ≤ h) :
    drinkRate (sugarBand g) ≤ drinkRate (sugarBand h) ∧
    liquidConcRate (sugarBand g) ≤ liquidConcRate (sugarBand h) ∧
    solidConcRate (sugarBand g) ≤ solidConcRate (sugarBand h) := by
  unfold sugarBand; (repeat' split) <;> simp [drinkRate, liquidConcRate, solidConcRate] <;> omega

/-- The largest cliff of the drinks table is at 80 g/l, where the rate is multiplied by more than
2,5 (9,26 → 23,18 €/hl), and it is the unique maximal step (the others are 5,79 and 2,31 €/hl). -/
theorem sugar_cliff80 (g : Nat) :
    drinkRate (sugarBand (g + 1)) - drinkRate (sugarBand g) ≤ 1392 ∧
    (drinkRate (sugarBand (g + 1)) - drinkRate (sugarBand g) = 1392 ↔ g = 799) := by
  unfold sugarBand; (repeat' split) <;> simp [drinkRate] <;> omega

/-! ## 5. Cigarettes: specific + ad valorem with a minimum tax (art. 103) -/

/-- Parameters: specific element `s` (cents per 1000 cigarettes), ad valorem `a` (milli-percent),
IVA rate `t` (milli-percent; not in this act), weighted average price `P` (PMP, cents/1000). -/
structure Cig where
  s : Int
  a : Int
  t : Int
  P : Int

/-- Continental rates. Source: DL 73/2010 [anexo] art. 103 n.º 4 a)–b) (vigor 2025-01-01) -/
def cont (t P : Int) : Cig := ⟨15188, 1000, t, P⟩

/-- Normal tax of a pack priced `p` (cents/1000), in units U = 10⁻⁵ cent × (100 000 + t).
Source: DL 73/2010 [anexo] art. 103 n.º 1–4 (vigor 2025-01-01) -/
def normU (c : Cig) (p : Int) : Int := (c.s * 100000 + c.a * p) * (100000 + c.t)
/-- IVA contained in a VAT-inclusive price `p`, in units U.
Source: DL 73/2010 [anexo] art. 103 n.º 5 ("montante do imposto de valor acrescentado correspondente
ao preço de venda ao público") (vigor 2025-01-01) -/
def ivaU (c : Cig) (p : Int) : Int := p * c.t * 100000

/-- Reading A of n.º 6: the IVA term of the "imposto mínimo total de referência" is the IVA
*contained* in the PMP (same notion as n.º 5).
Source: DL 73/2010 [anexo] art. 103 n.º 6 (vigor 2025-01-01) -/
def imtrA (c : Cig) : Int := normU c c.P + ivaU c c.P
/-- Reading B of n.º 6: "aplicação ... da taxa do IVA ao preço médio" — the IVA rate applied *on top
of* the PMP. -/
def imtrB (c : Cig) : Int := normU c c.P + c.P * c.t * (100000 + c.t)

/-- Minimum tax of n.º 5 = IMTR − IVA of the pack. Source: DL 73/2010 [anexo] art. 103 n.º 5 (vigor 2025-01-01) -/
def minA (c : Cig) (p : Int) : Int := imtrA c - ivaU c p
def minB (c : Cig) (p : Int) : Int := imtrB c - ivaU c p

/-- Tax due: the larger of the normal tax and the minimum. Source: DL 73/2010 [anexo] art. 103 n.º 4–5 (vigor 2025-01-01) -/
def taxA (c : Cig) (p : Int) : Int := if normU c p ≤ minA c p then minA c p else normU c p

/-- Marginal tax-plus-IVA weight of the price. -/
def K (c : Cig) : Int := c.a * (100000 + c.t) + c.t * 100000

theorem K_pos (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) : 0 < K c := by
  unfold K
  have : 0 ≤ c.a * (100000 + c.t) := Int.mul_nonneg ha (by omega)
  omega

theorem minA_sub_normU (c : Cig) (p : Int) : minA c p - normU c p = (c.P - p) * K c := by
  unfold minA imtrA normU ivaU K; grind

/-- **Reading A: the minimum binds exactly for cigarettes cheaper than the PMP**, for every
specific element, every ad valorem rate ≥ 0, every IVA rate > 0 and every PMP. -/
theorem minA_binds_iff (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) (p : Int) :
    normU c p < minA c p ↔ p < c.P := by
  have e := minA_sub_normU c p
  have hK := K_pos c ha ht
  constructor
  · intro h1
    have : 0 < (c.P - p) * K c := by omega
    have := Int.pos_of_mul_pos_left this hK
    omega
  · intro h1
    have := Int.mul_pos (show 0 < c.P - p by omega) hK
    omega

/-- Under reading A the floor is tangent at the PMP: the "imposto mínimo aplicável aos cigarros
vendidos ao PMP" (used by arts. 103-A, 104, 104-A, 104-C) is just the normal tax at the PMP. -/
theorem minA_at_PMP (c : Cig) : minA c c.P = normU c c.P := by
  have := minA_sub_normU c c.P; simp at this; omega

/-- Below the PMP the total burden (IT + IVA) is price-independent and equals the IMTR. -/
theorem burden_const_below (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) {p : Int} (hp : p ≤ c.P) :
    taxA c p + ivaU c p = imtrA c := by
  have e := minA_sub_normU c p
  have hK := K_pos c ha ht
  have : 0 ≤ (c.P - p) * K c := Int.mul_nonneg (by omega) (by omega)
  unfold taxA; rw [if_pos (by omega)]; unfold minA; omega

/-- **Cheaper cigarettes pay more tobacco tax**: below the PMP the tax strictly decreases with the
price. -/
theorem taxA_strict_anti_below (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) {p q : Int}
    (hpq : p < q) (hq : q ≤ c.P) : taxA c q < taxA c p := by
  have b1 := burden_const_below c ha ht (show p ≤ c.P by omega)
  have b2 := burden_const_below c ha ht hq
  have : p * c.t * 100000 < q * c.t * 100000 := by
    have := Int.mul_lt_mul_of_pos_right hpq ht
    omega
  unfold ivaU at b1 b2; omega

/-- At or above the PMP the minimum never binds and the tax is the normal one. -/
theorem taxA_eq_normU_above (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) {p : Int} (hp : c.P ≤ p) :
    taxA c p = normU c p := by
  have e := minA_sub_normU c p
  have hK := K_pos c ha ht
  have : (c.P - p) * K c ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
  unfold taxA; split <;> omega

/-- **The tobacco tax is minimal exactly at the PMP** (V-shaped in the price). -/
theorem taxA_min_at_PMP (c : Cig) (ha : 0 ≤ c.a) (ht : 0 < c.t) (p : Int) :
    taxA c c.P ≤ taxA c p := by
  rw [taxA_eq_normU_above c ha ht (Int.le_refl _)]
  by_cases hp : c.P ≤ p
  · rw [taxA_eq_normU_above c ha ht hp]
    unfold normU
    have : c.a * c.P ≤ c.a * p := Int.mul_le_mul_of_nonneg_left hp ha
    exact Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  · have b := burden_const_below c ha ht (show p ≤ c.P by omega)
    have : p * c.t * 100000 ≤ c.P * c.t * 100000 := by
      have := Int.mul_le_mul_of_nonneg_right (show p ≤ c.P by omega) (Int.le_of_lt ht)
      omega
    unfold imtrA ivaU at b; unfold ivaU at this; omega

/-- **Reading B is incoherent with the "minimum" label**: the minimum exceeds the normal tax at the
PMP itself, for every PMP > 0 and IVA rate > 0. -/
theorem minB_exceeds_at_PMP (c : Cig) (hP : 0 < c.P) (ht : 0 < c.t) :
    normU c c.P < minB c c.P := by
  have : minB c c.P - normU c c.P = c.P * c.t * c.t := by unfold minB imtrB ivaU; grind
  have := Int.mul_pos (Int.mul_pos hP ht) ht
  omega

/-- Under reading B with the continental rates and IVA at 23 %, the minimum binds for every
cigarette priced up to 21 % *above* the PMP — the readings diverge on `[P, 1,21 P]`. -/
theorem minB_binds_above (P p : Int) (hP : 0 < P) (h1 : P ≤ p) (h2 : 100 * p ≤ 121 * P) :
    normU (cont 23000 P) p < minB (cont 23000 P) p := by
  unfold minB imtrB normU ivaU cont; simp only; omega

/-! ## 6. Regional cigarette rates (arts. 105, 105-A) -/

/-- Açores small producers (≤ 500 t): 35,36 € + 42 %, in units U.
Source: DL 73/2010 [anexo] art. 105 n.º 1 (vigor 1900-01-01) -/
def acoresCig (t P : Int) : Cig := ⟨3536, 42000, t, P⟩
/-- Tax ×10⁵ with the 80 % floor. Source: DL 73/2010 [anexo] art. 105 n.º 2 (vigor 1900-01-01) -/
def acoresTax5 (t P p : Int) : Int :=
  max (normU (acoresCig t P) p * 100000) (80000 * minA (cont t P) p)

/-- The Açores "reduced" normal element is below the continental one iff the price is at most
284,19 € per 1000 cigarettes (≈ 5,68 € per pack of 20), for every IVA rate > −100 % and PMP. -/
theorem acores_normal_lt_iff (t P p : Int) (ht : -100000 < t) :
    normU (acoresCig t P) p < normU (cont t P) p ↔ p ≤ 28419 := by
  unfold normU acoresCig cont; simp only
  rw [Int.mul_lt_mul_right (by omega)]; omega

/-- **The Açores small-producer regime is a surcharge for ordinary prices**: for every IVA rate ≥ 0,
every PMP and every price ≥ max(PMP, 284,20 €/1000), a regional cigarette pays strictly more tax than
a continental-rate cigarette at the same price. -/
theorem acores_dearer (t P p : Int) (ht : 0 < t) (hP : P ≤ p) (hp : 28420 ≤ p) :
    taxA (cont t P) p * 100000 < acoresTax5 t P p := by
  rw [taxA_eq_normU_above (cont t P) (by simp [cont]) ht hP]
  unfold acoresTax5
  have : normU (cont t P) p < normU (acoresCig t P) p := by
    unfold normU cont acoresCig; simp only
    exact Int.mul_lt_mul_of_pos_right (by omega) (by omega)
  have := Int.le_max_left (normU (acoresCig t P) p * 100000) (80000 * minA (cont t P) p)
  omega

/-- Madeira small producers: 64,01 € + 9 %, plus for all cigarettes consumed in Madeira the add-on
22,47 € + 9 %. Modelling choice: in `madeiraTax5` the add-on sits *inside* the comparison with the
87 % floor; placing it outside (max(normal, floor) + add-on) can only raise the tax, so
`madeira_dearer` holds under both placements.
Source: DL 73/2010 [anexo] art. 105-A n.º 1, 3 (vigor 1900-01-01) -/
def madeiraCig (t P : Int) : Cig := ⟨6401 + 2247, 9000 + 9000, t, P⟩
/-- Continental-rate cigarette consumed in Madeira: art. 103 tax plus the n.º 3 add-on.
Source: DL 73/2010 [anexo] art. 105-A n.º 3 (vigor 1900-01-01) -/
def contMadeiraTax (t P p : Int) : Int := taxA (cont t P) p + normU ⟨2247, 9000, t, P⟩ p
/-- Source: DL 73/2010 [anexo] art. 105-A n.º 2 (vigor 1900-01-01) -/
def madeiraTax5 (t P p : Int) : Int :=
  max (normU (madeiraCig t P) p * 100000) (87000 * minA (cont t P) p)

/-- Madeira: the regional normal element (incl. the n.º 3 add-on) is below the continental one
plus the add-on iff the price is at most 1 098,37 €/1000. -/
theorem madeira_normal_lt_iff (t P p : Int) (ht : -100000 < t) :
    normU (madeiraCig t P) p < normU (cont t P) p + normU ⟨2247, 9000, t, P⟩ p ↔ p ≤ 109837 := by
  unfold normU madeiraCig cont; simp only
  rw [← Int.add_mul, Int.mul_lt_mul_right (by omega)]; omega

/-- Same phenomenon in Madeira above 1 098,38 €/1000 (≈ 21,97 € per pack). -/
theorem madeira_dearer (t P p : Int) (ht : 0 < t) (hP : P ≤ p) (hp : 109838 ≤ p) :
    contMadeiraTax t P p * 100000 < madeiraTax5 t P p := by
  unfold contMadeiraTax
  rw [taxA_eq_normU_above (cont t P) (by simp [cont]) ht hP]
  unfold madeiraTax5
  have : normU (cont t P) p + normU ⟨2247, 9000, t, P⟩ p < normU (madeiraCig t P) p := by
    unfold normU cont madeiraCig; simp only
    have := Int.mul_lt_mul_of_pos_right
      (show (15188 * 100000 + 1000 * p) + (2247 * 100000 + 9000 * p) <
        (6401 + 2247) * 100000 + (9000 + 9000) * p by omega) (show (0:Int) < 100000 + t by omega)
    grind
  have := Int.le_max_left (normU (madeiraCig t P) p * 100000) (87000 * minA (cont t P) p)
  omega

/-! ## 7. Other tobacco products and their floors (arts. 103-A, 104, 104-A, 104-B, 104-C, 104-D) -/

/-- `m5` denotes the "imposto mínimo sobre os cigarros aplicável aos cigarros vendidos ao PMP", per
1000 cigarettes, in 10⁻⁵ cent. Under reading A it is `s·10⁵ + a·P` (`minA_at_PMP`); under reading B
it is larger. All results below hold for every `m5 ≥ 15188·10⁵`, i.e. for every PMP ≥ 0, every
ad valorem rate ≥ 0 and both readings. -/
def mFloor : Int := 15188 * 100000

/-- Weight rounding (n.º 6 of 103-A / 104-A, n.º 3 of 104-C / 104-D) for a weight `x` in hundredths
of a gram: up if the first decimal is ≥ 5.
Source: DL 73/2010 [anexo] art. 103-A n.º 6 (vigor 2024-01-01) -/
def roundRule (x : Nat) : Nat := if (x / 10) % 10 ≥ 5 then x / 100 + 1 else x / 100

/-- The first-decimal rule is ordinary round-half-up (looking at further decimals never matters),
and is monotone. -/
theorem roundRule_eq (x : Nat) : roundRule x = (x + 50) / 100 := by
  unfold roundRule; split <;> omega

theorem roundRule_mono {x y : Nat} (h : x ≤ y) : roundRule x ≤ roundRule y := by
  rw [roundRule_eq, roundRule_eq]; exact Nat.div_le_div_right (by omega)

/-- Heated tobacco, pack of `w` g priced `p` cents: normal tax ×650 and floor ×650 (half of `m5`
per cigarette, 0,325 g per cigarette ⇒ `w·m5/650` per pack), units 10⁻⁵ cent.
Source: DL 73/2010 [anexo] art. 103-A n.º 4–5 (vigor 2024-01-01) -/
def heatedNormal650 (w p : Int) : Int := 650 * (935000 * w + 15000 * p)
def heatedFloor650 (m5 w : Int) : Int := w * m5

/-- **Heated tobacco: the floor binds for every pack costing ≤ 0,93 € per gram**, for every PMP, ad
valorem rate and reading of art. 103 (the specific element 0,0935 €/g is below the floor's
≥ 0,2336 €/g). -/
theorem heated_floor_binds (m5 w p : Int) (hm : mFloor ≤ m5) (hw : 0 < w) (hp : p ≤ 93 * w) :
    heatedNormal650 w p < heatedFloor650 m5 w := by
  unfold heatedNormal650 heatedFloor650 mFloor at *
  have : w * 1518800000 ≤ w * m5 := Int.mul_le_mul_of_nonneg_left hm (by omega)
  omega

/-- Fine-cut / smoking tobacco, snuff, chewing tobacco: floor = 2/3 of `m5` per cigarette at 0,5 g
per cigarette ⇒ `w·m5/750`.
Source: DL 73/2010 [anexo] art. 104-A n.º 4–5 (vigor 2024-01-01) -/
def fineNormal750 (w p : Int) : Int := 750 * (910000 * w + 15000 * p)

theorem fine_floor_binds (m5 w p : Int) (hm : mFloor ≤ m5) (hw : 0 < w) (hp : p ≤ 74 * w) :
    fineNormal750 w p < w * m5 := by
  unfold fineNormal750 mFloor at *
  have : w * 1518800000 ≤ w * m5 := Int.mul_le_mul_of_nonneg_left hm (by omega)
  omega

/-- E-liquids, specific rates in 10⁻⁵ cent per ml.
Source: DL 73/2010 [anexo] art. 104-C n.º 2 a)–b) (vigor 2024-01-01) -/
def eliqNic : Int := 3510000
def eliqNoNic : Int := 1750000

/-- Floors per ml under the *division* reading of "ponderado pelo fator de equivalência de 0,05 ml
... por unidade de cigarro" (0,05 ml ≡ 1 cigarette): 25 %·m/1000/0,05 = m/200, 12,5 % ⇒ m/400;
reusable devices 2/3 of these (n.º 5) ⇒ m/300, m/600. Stated multiplied out.
Source: DL 73/2010 [anexo] art. 104-C n.º 4–5 (vigor 2024-01-01) -/
def eliqFloorsBeat (m5 : Int) : Prop :=
  200 * eliqNic < m5 ∧ 400 * eliqNoNic < m5 ∧ 300 * eliqNic < m5 ∧ 600 * eliqNoNic < m5

/-- **The specific e-liquid rates of n.º 2 are dead text** under the division reading: for every
cigarette specific element ≥ 105,31 €/1000 (current: 151,88 €), every PMP and both readings of
art. 103, each floor of n.º 4–5 strictly exceeds the corresponding rate, for all four products. -/
theorem eliquid_rates_dead (s m5 : Int) (hs : 10531 ≤ s) (hm : s * 100000 ≤ m5) :
    eliqFloorsBeat m5 := by
  unfold eliqFloorsBeat eliqNic eliqNoNic; omega

/-- Under the *multiplication* reading (floor per ml = pct·m/1000·0,05) the floors are m/80 000,
m/160 000 (and 2/3 of these), so they never reach the rates unless the reference minimum exceeds
28 000 € per 1000 cigarettes (m5 ≤ 2,8·10¹¹ in 10⁻⁵ cent; current ≈ 152 €) — the floors are dead
instead. Either way, one of n.º 2 or n.º 4–5
is inoperative. -/
theorem eliquid_dichotomy (m5 : Int) (hm : mFloor ≤ m5) (hm' : m5 ≤ 280000000000) :
    eliqFloorsBeat m5 ∧
    (m5 ≤ 80000 * eliqNic ∧ m5 ≤ 160000 * eliqNoNic ∧
     2 * m5 ≤ 3 * 80000 * eliqNic ∧ 2 * m5 ≤ 3 * 160000 * eliqNoNic) := by
  unfold eliqFloorsBeat eliqNic eliqNoNic mFloor at *; omega

/-- Cigars: n.º 1 says "reveste a forma ad valorem ... percentagens seguintes: a) Charutos — 451,92
(euro)/milheiro". Reading S (specific amount, cents/1000) and reading V (451,92 % of the price).
Source: DL 73/2010 [anexo] art. 104 n.º 1 a), n.º 2 a) (vigor 2025-01-01) -/
def cigarS : Int := 45192
def cigarFloor : Int := 41622
def cigarV5 (p : Int) : Int := p * 451920

/-- Under reading S the floor of n.º 2 a) (416,22 €) never binds. -/
theorem cigar_floor_dead_S : max cigarS cigarFloor = cigarS := by decide

/-- Under reading V the tax exceeds 4 times the (VAT-inclusive) price for every price > 0 — not a
coherent "percentage". Hence S is the only coherent reading, and under it n.º 2 a) is dead text. -/
theorem cigar_V_incoherent (p : Int) (hp : 0 < p) : 4 * (p * 100000) < cigarV5 p := by
  unfold cigarV5; omega

/-- Cigarillos: tax = the reference minimum (n.º 1 b)); floor = 50 % of it (n.º 2 b)): redundant
for every nonnegative reference minimum.
Source: DL 73/2010 [anexo] art. 104 n.º 1 b), n.º 2 b) (vigor 2025-01-01) -/
theorem cigarillo_floor_dead (m : Int) (hm : 0 ≤ m) : max (2 * m) m = 2 * m := by
  simp only [Int.max_def]; split <;> omega

/-- Water-pipe tobacco: 50 % in art. 104 n.º 1 e) vs 75 % in art. 104-B n.º 2 (milli-percent).
Source: DL 73/2010 [anexo] art. 104 n.º 1 e) (vigor 2025-01-01); art. 104-B n.º 2 (vigor 2023-01-01) -/
def hookah104 (p : Int) : Int := p * 50000
def hookah104B (p : Int) : Int := p * 75000

/-- **Conflict**: the two provisions give different taxes for every positive price; 104-B is 1,5×. -/
theorem hookah_conflict (p : Int) (hp : 0 < p) :
    hookah104 p < hookah104B p ∧ 2 * hookah104B p = 3 * hookah104 p := by
  unfold hookah104 hookah104B; omega

/-- Nicotine pouches: 0,065 €/g on the rounded weight (10⁻¹ cent).
Source: DL 73/2010 [anexo] art. 104-D n.º 2–3 (vigor 2026-01-01) -/
def pouchTax (x : Nat) : Nat := 65 * roundRule x

theorem pouch_mono {x y : Nat} (h : x ≤ y) : pouchTax x ≤ pouchTax y := by
  unfold pouchTax; exact Nat.mul_le_mul_left _ (roundRule_mono h)

/-- Rounding leaves just under half a gram per pack untaxed: 20,49 g is taxed as 20 g. -/
theorem pouch_round_gap (k : Nat) : pouchTax (100 * k + 49) = pouchTax (100 * k) := by
  unfold pouchTax; rw [roundRule_eq, roundRule_eq]; congr 1; omega

/-! ## 8. Personal-use guide levels (art. 61) in cigarette equivalents -/

/-- Limits of art. 61 n.º 3 for cigarettes (units), fine-cut (g), heated (g), e-liquid (ml), and the
Code's own equivalence factors (103-A n.º 5: 0,325 g; 104-A n.º 5: 0,5 g; 104-C n.º 4: 0,05 ml).
Cigarette-equivalents = limit / factor (integer part), i.e. the *division* reading of the factors
(0,05 ml ≡ 1 cigarette for e-liquid; cf. `eliquid_dichotomy` for the alternative).
Source: DL 73/2010 [anexo] art. 61 n.º 3 a), d), g), h) (vigor 2026-01-01) -/
def guideCigEq : List Nat := [800, 1000 * 1000 / 500, 20 * 1000 / 325, 30 * 100 / 5]

/-- The guide levels are wildly non-uniform in cigarette equivalents: 800, 2000, 61, 600 — heated
tobacco is presumed commercial above ≈ 61 cigarette-equivalents, fine-cut only above 2000 (> 32×). -/
theorem guide_nonuniform : guideCigEq = [800, 2000, 61, 600] ∧ 32 * 61 < 2000 := by decide

/-! ## 9. Energy products (arts. 92, 93-A) -/

/-- A portaria rate `r` is admissible under art. 92: within the n.º 1 interval [lo, hi] and not
below road-service contribution `crs` plus the CO₂ adicionamento `co2` (n.º 2).
Source: DL 73/2010 [anexo] art. 92 n.º 1–2 (vigor 2023-01-01) -/
def ispValid (lo hi crs co2 r : Int) : Prop := lo ≤ r ∧ r ≤ hi ∧ crs + co2 ≤ r

/-- n.º 1 and n.º 2 are jointly satisfiable iff `max(lo, crs+co2) ≤ hi`. Since the CO₂ adicionamento
is indexed to EU ETS auction prices (art. 92-A n.º 2) and the n.º 1 intervals are fixed in the
statute, a high enough carbon price makes art. 92 unsatisfiable. -/
theorem isp_feasible_iff (lo hi crs co2 : Int) :
    (∃ r, ispValid lo hi crs co2 r) ↔ (lo ≤ hi ∧ crs + co2 ≤ hi) := by
  unfold ispValid
  constructor
  · rintro ⟨r, h1, h2, h3⟩; omega
  · intro ⟨h1, h2⟩; exact ⟨hi, by omega, by omega, by omega⟩

/-- LPG/methane: carburant 133,56 €/1000 kg vs combustível fixed in [7,92; 9,13].
Source: DL 73/2010 [anexo] art. 92 n.º 4 (vigor 2023-01-01) -/
def lpgCarb : Int := 13356
def lpgFuelOk (r : Int) : Prop := 792 ≤ r ∧ r ≤ 913

/-- For every admissible heating rate, the motor-fuel rate is between 14× and 17× it. -/
theorem lpg_ratio (r : Int) (h : lpgFuelOk r) : 14 * r < lpgCarb ∧ lpgCarb < 17 * r := by
  unfold lpgFuelOk lpgCarb at *; omega

/-- Professional diesel refund: eligible volume = min(V, cap), cap fixed by portaria in
[25 000, 40 000] l per vehicle-year.
Source: DL 73/2010 [anexo] art. 93-A n.º 5 (vigor 2023-01-01) -/
def refundVol (cap V : Int) : Int := min V cap

theorem refund_full_low (cap V : Int) (hc : 25000 ≤ cap ∧ cap ≤ 40000) (hV : V ≤ 25000) :
    refundVol cap V = V := by unfold refundVol; simp only [Int.min_def]; split <;> omega

theorem refund_partial_high (cap V : Int) (hc : 25000 ≤ cap ∧ cap ≤ 40000) (hV : 40000 < V) :
    refundVol cap V < V := by unfold refundVol; simp only [Int.min_def]; split <;> omega

/-! ## 10. Losses in circulation (art. 49) -/

/-- Franchise rate (milli-percent) for light oils (gasoline / kerosene codes) carried by tanker,
cargo `C` litres; literal text: "< 1 400 000 l" ↦ 0,5 %, "> 1 400 000 l" ↦ 0,35 %; neither a) nor
b) covers exactly 1 400 000 l (→ 0 here). Caveat: the residual alínea e) ("óleos leves, não
abrangidos pelas alíneas anteriores", 0,4 % by tanker) can be read as filling the gap for the
gasoline codes (light oils), though not for the kerosene codes 2710 19 21/25 (medium oils).
Source: DL 73/2010 [anexo] art. 49 n.º 2 a)–b) (vigor 2026-01-01) -/
def tankerLight (C : Int) : Int := if C < 1400000 then 500 else if 1400000 < C then 350 else 0
/-- Heavy oils (NC 2710 19 51–69): 0,4 % below and above the (garbled) "1000 kg-ar" threshold `T`. -/
def tankerHeavy (T C : Int) : Int := if C < T then 400 else if T < C then 400 else 0

/-- Literal gap in a)/b): a cargo of exactly 1 400 000 l gets no franchise from either alínea
(possibly filled by the residual alínea e) for gasolines; see `tankerLight`). -/
theorem tanker_gap : tankerLight 1400000 = 0 ∧ 0 < tankerLight 1399999 := by decide

/-- **Non-monotone franchise**: every tanker cargo in (1 400 000 l, 1 999 998 l] has a smaller
*absolute* loss allowance than a cargo of 1 399 999 l — and this holds whatever rate is used to fill
the gap point. -/
theorem tanker_nonmono (C : Int) (h1 : 1400000 < C) (h2 : C ≤ 1999998) :
    C * tankerLight C < 1399999 * tankerLight 1399999 := by
  unfold tankerLight; simp only [show ¬ (C < 1400000) by omega, ite_false, h1, ite_true]
  simp only [show (1399999:Int) < 1400000 by omega, ite_true]; omega

/-- For heavy oils the volume threshold is irrelevant: the rate is 0,4 % on both sides, so the
garbled threshold "1000 kg-ar" cannot change any result (except the literal gap point). -/
theorem heavy_threshold_irrelevant (T T' C : Int) (h : C ≠ T) (h' : C ≠ T') :
    tankerHeavy T C = tankerHeavy T' C := by
  unfold tankerHeavy; (repeat' split) <;> omega

/-! ## 11. Payment (arts. 12–14) -/

/-- No collection below 10 €. The second limb of n.º 3 (non-commercial drinks ≤ 30 l/year per
producer) is not modelled. Source: DL 73/2010 [anexo] art. 12 n.º 3 (vigor 2023-01-01) -/
def collected (x : Int) : Int := if x < 1000 then 0 else x

/-- The de minimis rule is the only discontinuity: one cent more of assessed tax raises the amount
collected by 10 € at the threshold, and by exactly one cent elsewhere above zero. -/
theorem collected_step (x : Int) (hx : 0 ≤ x) :
    collected (x + 1) - collected x = (if x = 999 then 1000 else if x < 999 then 0 else 1) := by
  unfold collected; (repeat' split) <;> omega

/-- Payment deadline (other than global consumption releases): 15.º dia after notification.
Source: DL 73/2010 [anexo] art. 12 n.º 1 (vigor 2023-01-01) -/
def dueDate (notif : Law.Date) : Law.Date := Law.Date.addDays notif 15

/-- Instalments: at most 12 monthly; guarantee reducible by instalments paid.
Source: DL 73/2010 [anexo] art. 14 n.º 1, 4, 6 (vigor 1900-01-01) -/
def instalmentsOk (n : Nat) : Prop := 1 ≤ n ∧ n ≤ 12
def guaranteeAfter (D paid : Int) : Int := D - paid

/-- After any number of instalments the reduced guarantee still covers the outstanding debt
(art. 14 n.º 6 cannot leave the debt uncovered). Definitional sanity check (the model sets the
guarantee to exactly the debt, ignoring the juros de mora of n.º 4), not a finding. -/
theorem guarantee_covers (D paid : Int) (h : paid ≤ D) : D - paid ≤ guaranteeAfter D paid ∧
    0 ≤ guaranteeAfter D paid := by unfold guaranteeAfter; omega

/-- Inhibition waiver for debts ≤ 10 UC (`uc` cents). Source: DL 73/2010 [anexo] art. 13 n.º 4 a) (vigor 2023-01-01) -/
def inhibitionWaived (uc debt : Int) : Prop := debt ≤ 10 * uc

theorem inhibition_mono (uc uc' debt : Int) (h : uc ≤ uc') :
    inhibitionWaived uc debt → inhibitionWaived uc' debt := by
  unfold inhibitionWaived; omega

end Law.Fiscal.CIEC
