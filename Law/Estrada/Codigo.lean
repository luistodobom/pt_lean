import Law.Common

/-!
# Código da Estrada — speeding, alcohol, contraordenação classes, inibição de conduzir, points

## (1) What is formalized, and where the text comes from
The Código da Estrada was approved by DL 114/94, but the DB rows for `DL 114/1994 [decreto]`,
`DL 2/1998 [anexo]` and `DL 44/2005 [corpo]` hold superseded versions (e.g. the 2005 art. 148.º is
still "Cassação do título de condução" without points). The **consolidated, current** text is the
republication in `Lei 72/2013 [anexo]` (articles carry vigor dates up to 2021-01-08, i.e. after
DL 102-B/2020). All `Source:` lines below refer to that act unless stated.

* art. 27.º n.º 2 a)/b), n.º 3, n.º 7 — speeding coima bands by vehicle class and locality
  (`band`, `bandMinC`, `bandMaxC`); n.º 6/7 minimum motorway speed. The n.º 1 table of maximum
  speeds is **not in the DB** ("(ver documento original)" in every version), so the limit `L` is a
  parameter and only the excess `v − L` matters.
* art. 145.º n.º 1 b), c), d), l) and art. 146.º i), j), m) — classification (grave / muito grave)
  of speeding and alcohol; art. 136.º n.ºs 2–3 and 138.º n.º 1 — leve = coima only, grave/muito
  grave = coima + sanção acessória.
* art. 81.º n.ºs 2, 3, 4, 6, 7 — alcohol thresholds (0,5 / 0,2 g/l), coima bands, TAE→TAS
  conversion (1 mg/l of air ≙ 2,3 g/l of blood); CP (DL 48/1995) art. 292.º n.º 1 — crime at
  1,2 g/l; CP art. 69.º n.º 1 a) — proibição de conduzir 3 months – 3 years.
* art. 147.º n.º 2 (inibição 1 m–1 y / 2 m–2 y), 140.º (halving for muito graves), 141.º n.ºs 2–4
  (suspension periods, caução), 143.º (reincidência: doubling of minimums; n.º 2 time served not
  counted).
* art. 121.º-A and 148.º — the points system: 12 initial points, deductions (n.º 1 a)/b), n.º 2),
  same-day cap of 6 (n.º 3), effects at ≤ 5 / ≤ 3 / 0 points (n.º 4), recovery +3 per clean
  3-year period up to 15 (n.º 5, 2 years for professionals by n.º 6), +1 per revalidation with
  voluntary training up to 16 (n.º 7).
* art. 172.º (voluntary payment at the minimum), 183.º n.º 1 (instalments: minimum ≥ 2 UC, each
  ≥ 50 €, ≤ 12 months), 122.º n.º 1 (3-year probation), 188.º/189.º (2-year prescriptions).

Units: money in cents (`Int`), speed excess in km/h (`Nat`), blood alcohol (TAS) in mg/l
(0,5 g/l = `500`), breath alcohol (TAE) in µg/l, durations in months, points in `Nat`.
Classes are ranked `0` none, `1` leve, `2` grave, `3` muito grave, `4` crime.

## (2) FINDINGS
* **Art. 27.º n.º 2 bands and arts. 145.º/146.º agree exactly** (`speedClass_eq_bandClass`): for
  every vehicle class, locality and excess, the classification of 145.º b)/c) and 146.º i) equals
  "band 1 → leve, band 2 → grave, bands 3–4 → muito grave". The two articles were written with the
  same thresholds; the only band that does not change class is 3 → 4 (`band4_same_class`).
* **Monotonicity** (`band_mono`, `speedClass_mono`, `bandMinC_mono_excess`, `band_outro_ge`,
  `band_dentro_ge`): coima band and class are monotone in the excess; "other vehicles" are never
  treated better than light vehicles/motorcycles, and inside localities never better than outside.
  `band_ligeiro_dentro_eq_outro_fora`: the band table for light vehicles inside localities is
  *identical* to that for other vehicles outside localities (20/40/60).
* **Cliffs** (`cliff_*`, `bandMinC_jump_le`, `bandMaxC_jump_le`): one km/h more can raise the minimum
  coima by up to 200 € and the maximum by up to 1000 €, add 2 points and a month of minimum
  inhibition; e.g. a light car inside a locality at +20 → +21 km/h goes from 60 € (leve, 0 points)
  to 120 € + 1–12 months of inhibition + 2 points.
* **Coima frames overlap but voluntary payment is strictly monotone** (`band_frames_overlap`,
  `voluntary_strict_mono`): the maximum of each band is ≥ the minimum of the next, but under
  art. 172.º (payment at the minimum) the amount strictly increases with the band.
  `frames_ratio_five`: every coima frame used here (27, 25, 81, 84) has max = 5 × min.
* **Art. 145.º d) vs b)/c)** (`dMax_differs_iff`, `dReadings_differ_iff`, `dReadings_disagree`): for limits fixed for the driver/vehicle, d) uses
  20/40 thresholds "sem prejuízo de b) ou c)". Under the cumulative reading (max) d) changes the
  outcome **only** for light vehicles/motorcycles outside localities with excess in (20,30] or
  (40,60] (`dMax_differs_iff`); under the "b)/c) prevail" reading the same driver at +50 km/h is
  grave instead of muito grave (`dReadings_disagree`). Also a grave offence under d) can carry
  the *leve* coima band of 27.º n.º 2 (`d_grave_with_band1`).
* **Alcohol is a clean partition, consistent with CP 292.º** (`alc_partition`, `alcClass_mono`,
  `alc_coima_matches_class`, `influence_iff_sanctioned`): for both driver categories every TAS is in
  exactly one of none / grave / muito grave / crime, the 81.º n.º 6–7 coima bands coincide with
  145.º l)/146.º j), the "under influence" thresholds of 81.º n.ºs 2–3 coincide with the lower
  edge of the sanctioned zone, and the crime threshold 1,2 g/l is *not* lowered for special drivers
  (`crime_threshold_common`), and the CE upper edges "inferior a 1,2 g/l" of 146.º j) and 81.º n.º 6 b)
  coincide with it (`co_upper_eq_crime`), so there is no gap or overlap with art. 134.º n.º 1.
  `alc_special_dominates`: special drivers are never better off (class, coima, points).
  `alc_points_mono`, `alc_inhib_mono`: points (0/3/5/6) and minimum inhibition/prohibition
  (0/1/2/3 months) are monotone in TAS across the CE/CP boundary.
* **Art. 81.º n.º 7 must be read as a simultaneous substitution** (`n7_simultaneous_coherent`,
  `n7_sequential_incoherent`): replacing "0,8→0,5" before "0,5→0,2" empties the grave band
  and contradicts 145.º l).
* **TAE equivalents** (`tae_*`): by n.º 4 the thresholds in breath are 87, 218, 348 and 522 µg/l
  (0,2/0,5/0,8/1,2 g/l are not exact multiples of 2,3), and classifying by TAE is exactly
  classifying by the converted TAS (`alcClassTAE_eq`).
* **Points** (`deduct_nonneg`, `cassation_iff`, `natInt_agree`): balances never go below 0 and
  cassation happens exactly when the deducted total reaches the balance; the clamped-ℕ and
  unclamped-ℤ readings of "subtraídos todos os pontos" agree.
  `points_mono_class`: for every subject, muito grave costs ≥ grave.
* **Same-day cap readings** (`R1_additive_alcohol`, `R3_alcohol_free`, `R2_uncaps`): only the reading
  "alcohol/drug points in full + others capped at 6" makes every alcohol/drug deduction happen
  "em qualquer circunstância" without also uncapping the other offences.
  `noalc_day_range`: a non-alcohol day always deducts between 2 and 6 points; hence
  `noalc_days_needed_dayR1`: losing `p` points needs ≥ ⌈p/6⌉ such days (2 from 12, 3 from 16).
* **The formation safety net can be skipped** (`skip_formation_iff`): with non-alcohol days
  (deductions 2..6) a driver with `p ≥ 6` points can reach 0 without ever being at 1–5 points
  (so without the compulsory training of n.º 4 a)) **iff `p ≠ 7`**; the theory-test zone (≤ 3) can
  always be skipped from `p ≥ 4` (`skip_test_always`). One alcohol day (5 + 2) skips even from 7
  (`alcohol_skips_from_7`).
* **Recovery cap conflict n.º 5 (15) vs n.º 7 (16)** (`recoverLiteral_decreases`,
  `recoverGuarded_*`): the literal `min(p+3, 15)` *removes* a point from a 16-point driver who had a
  clean period; the guarded reading `max(p, min(p+3,15))` never decreases, agrees with the literal
  one on `p ≤ 15`, and keeps every reachable balance in [0,16] (`reach_le_16`).
  `recover_periods`: from `p ≤ 15`, exactly ⌈(15−p)/3⌉ clean periods restore 15 points.
* **Inhibition** (`halved_mg_eq_grave`, `reincid_and_attenuation_both`, `reincid_attenuation_commute`):
  art. 140.º halving turns the muito-grave frame (2–24 m) exactly into the grave frame (1–12 m).
  Arts. 140.º and 143.º look mutually exclusive (no grave offence in 5 years vs prior one < 5 years
  ago), but because 143.º n.º 2 does not count time served, **both apply** exactly when
  `F ≤ t₁ − t₀ < F + s` (s = days served); then the order of doubling/halving is irrelevant for the
  statutory minima (even months) though not in general (`double_halve_order`).
* **Instalments** (`instalment_*`): art. 183.º eligibility of the speeding bands depends on the UC;
  band 3 (300 €) is eligible iff UC ≤ 150 €, the alcohol a) frame (250 €) iff UC ≤ 125 €; the maximum
  number of instalments is `min(12, A/50 €)`.

## (3) Deliberately left out
* The art. 27.º n.º 1 table of maximum speeds (absent from the DB) and art. 28.º special limits:
  the limit is a parameter. Average-speed control (n.º 4), tachograph (n.º 5): procedural.
* The other ~40 grave/muito grave offences of 145.º/146.º (only their point values by subject).
* Calendar computation of 3-year periods, revalidation dates, the 2-year bar after cassation
  (148.º n.º 11) and prescriptions: stated as constants only.
* Psychotropic substances (no quantitative threshold in the text), and the "considerado em relatório
  médico" routes of 81.º n.ºs 2–3, 81.º n.º 6 b) and 146.º j): the alcohol model is by TAS only, so
  `alc_partition` / `influence_iff_sanctioned` are about the TAS thresholds, not about every case of
  "sob influência".

## (4) Modelling choices
* Art. 145.º d) vs b)/c): the same excess `e` is fed to both, i.e. b)/c) ("limites legalmente
  impostos") are read as also covering the driver/vehicle-specific limits of d). If the excess for
  b)/c) were measured over the general limit instead, `dMax`/`dPrevail` would compare different
  numbers.
* The cliff theorems use `genericPoints` (2/4); for the 148.º n.º 1 special subjects (e.g. speeding
  in a zona de coexistência: 3/5) the point jumps differ.
* Art. 143.º: the prior *conviction* requirement and the "sancionada com sanção acessória"
  condition are assumed; only the 5-year window and n.º 2 are modelled. Art. 140.º: the paid-coima
  condition is assumed.
* `cassation_absorbing` holds by construction (`stepEv` never revives a 0 balance).
* TAS/TAE are naturals (mg/l, µg/l); `tasOfTae` floors, which is exact for comparisons with the
  integer thresholds, so `alcClassTAE_eq` is close to definitional.
-/

namespace Law.Estrada.Codigo

/-! ## Art. 27.º — speeding bands -/

/-- Vehicle classes of art. 27.º n.º 2: a) automóvel ligeiro ou motociclo; b) outros veículos. -/
inductive Veh | ligMoto | outro deriving DecidableEq, Repr

/-- dentro / fora das localidades. -/
inductive Loc | dentro | fora deriving DecidableEq, Repr

/-- Upper limits (km/h of excess) of bands 1.º, 2.º, 3.º.
Source: Lei 72/2013 [anexo] art. 27 n.º 2 a) 1.º–4.º, b) 1.º–4.º (vigor 1900-01-01)
"1.º … se exceder até 20 km/h, dentro das localidades, ou até 30 km/h, fora das localidades; …" -/
def thr1 : Veh → Loc → Nat
  | .ligMoto, .dentro => 20 | .ligMoto, .fora => 30
  | .outro, .dentro => 10 | .outro, .fora => 20

/-- Source: Lei 72/2013 [anexo] art. 27 n.º 2 a) 2.º, b) 2.º (vigor 1900-01-01) -/
def thr2 : Veh → Loc → Nat
  | .ligMoto, .dentro => 40 | .ligMoto, .fora => 60
  | .outro, .dentro => 20 | .outro, .fora => 40

/-- Source: Lei 72/2013 [anexo] art. 27 n.º 2 a) 3.º, b) 3.º (vigor 1900-01-01) -/
def thr3 : Veh → Loc → Nat
  | .ligMoto, .dentro => 60 | .ligMoto, .fora => 80
  | .outro, .dentro => 40 | .outro, .fora => 60

def bandOf (a b c e : Nat) : Nat :=
  if e = 0 then 0 else if e ≤ a then 1 else if e ≤ b then 2 else if e ≤ c then 3 else 4

/-- Coima band (0 = no excess) for excess `e` km/h over the limit.
Source: Lei 72/2013 [anexo] art. 27 n.º 2 (vigor 1900-01-01); n.º 3 extends it to limits fixed
for the driver or the vehicle. -/
def band (v : Veh) (l : Loc) (e : Nat) : Nat := bandOf (thr1 v l) (thr2 v l) (thr3 v l) e

/-- Minimum coima of each band, in cents ("De (euro) 60 a (euro) 300", 120–600, 300–1500, 500–2500).
Source: Lei 72/2013 [anexo] art. 27 n.º 2 a)/b) 1.º–4.º (vigor 1900-01-01) -/
def bandMinC : Nat → Int
  | 1 => 6000 | 2 => 12000 | 3 => 30000 | 4 => 50000 | _ => 0

/-- Maximum coima of each band, in cents.
Source: Lei 72/2013 [anexo] art. 27 n.º 2 a)/b) 1.º–4.º (vigor 1900-01-01) -/
def bandMaxC : Nat → Int
  | 1 => 30000 | 2 => 60000 | 3 => 150000 | 4 => 250000 | _ => 0

/-- Minimum motorway speed and its coima.
Source: Lei 72/2013 [anexo] art. 27 n.ºs 6–7 (vigor 1900-01-01)
"nas autoestradas os condutores não podem transitar a velocidade instantânea inferior a 50 km/h"
… "coima de (euro) 60 a (euro) 300". -/
def motorwayMin : Nat := 50
def motorwayMinFrame : Int × Int := (6000, 30000)

/-- Art. 27 n.º 7 applies iff speed < 50 km/h on a motorway. -/
def motorwayTooSlow (v : Nat) : Bool := v < motorwayMin

theorem band_le_4 (v : Veh) (l : Loc) (e : Nat) : band v l e ≤ 4 := by
  unfold band bandOf; grind

theorem band_zero_iff (v : Veh) (l : Loc) (e : Nat) : band v l e = 0 ↔ e = 0 := by
  unfold band bandOf; grind

/-- Bands are monotone in the excess. -/
theorem band_mono (v : Veh) (l : Loc) {e e' : Nat} (h : e ≤ e') : band v l e ≤ band v l e' := by
  unfold band bandOf; cases v <;> cases l <;> simp only [thr1, thr2, thr3] <;> grind

/-- "Other vehicles" are never in a lower band than light vehicles / motorcycles. -/
theorem band_outro_ge (l : Loc) (e : Nat) : band .ligMoto l e ≤ band .outro l e := by
  unfold band bandOf; cases l <;> simp only [thr1, thr2, thr3] <;> grind

/-- Inside localities is never a lower band than outside. -/
theorem band_dentro_ge (v : Veh) (e : Nat) : band v .fora e ≤ band v .dentro e := by
  unfold band bandOf; cases v <;> simp only [thr1, thr2, thr3] <;> grind

/-- The light-vehicle/inside table and the other-vehicle/outside table are identical. -/
theorem band_ligeiro_dentro_eq_outro_fora (e : Nat) : band .ligMoto .dentro e = band .outro .fora e := by
  rfl

theorem bandMinC_mono {b b' : Nat} (h : b ≤ b') (hb : b' ≤ 4) : bandMinC b ≤ bandMinC b' := by
  have : b ≤ 4 := by omega
  match b, b', this, hb with
  | 0, 0, _, _ | 0, 1, _, _ | 0, 2, _, _ | 0, 3, _, _ | 0, 4, _, _ => decide
  | 1, 1, _, _ | 1, 2, _, _ | 1, 3, _, _ | 1, 4, _, _ => decide
  | 2, 2, _, _ | 2, 3, _, _ | 2, 4, _, _ => decide
  | 3, 3, _, _ | 3, 4, _, _ | 4, 4, _, _ => decide
  | 1, 0, _, _ | 2, 0, _, _ | 2, 1, _, _ | 3, 0, _, _ | 3, 1, _, _ | 3, 2, _, _
  | 4, 0, _, _ | 4, 1, _, _ | 4, 2, _, _ | 4, 3, _, _ => omega

/-- Minimum coima is monotone in the excess, for every vehicle class and locality. -/
theorem bandMinC_mono_excess (v : Veh) (l : Loc) {e e' : Nat} (h : e ≤ e') :
    bandMinC (band v l e) ≤ bandMinC (band v l e') :=
  bandMinC_mono (band_mono v l h) (band_le_4 v l e')

/-- Frames of consecutive bands overlap: max of band k ≥ min of band k+1. -/
theorem band_frames_overlap : ∀ b ∈ [1, 2, 3], bandMinC (b + 1) ≤ bandMaxC b := by decide

/-- Art. 172 n.º 1: voluntary payment "pelo mínimo". -/
def voluntary (b : Nat) : Int := bandMinC b

/-- Under voluntary payment (minimum) the amount is strictly increasing in the band. -/
theorem voluntary_strict_mono : ∀ b ∈ [0, 1, 2, 3], voluntary b < voluntary (b + 1) := by decide

/-- The biggest jump of the minimum / maximum between consecutive bands. -/
theorem bandMinC_jump_le : ∀ b ∈ [0, 1, 2, 3], bandMinC (b+1) - bandMinC b ≤ 20000 := by decide
theorem bandMaxC_jump_le : ∀ b ∈ [1, 2, 3], bandMaxC (b+1) - bandMaxC b ≤ 100000 := by decide

/-- A jump in the band at excess `e → e+1` raises the band by exactly one (no band is skipped). -/
theorem band_step_le_one (v : Veh) (l : Loc) (e : Nat) : band v l (e + 1) ≤ band v l e + 1 := by
  unfold band bandOf; cases v <;> cases l <;> simp only [thr1, thr2, thr3] <;> grind

/-! ## Arts. 145.º / 146.º — classification of speeding (ranks 1 leve, 2 grave, 3 muito grave) -/

/-- Grave threshold ("superior a …").
Source: Lei 72/2013 [anexo] art. 145 n.º 1 b), c) (vigor 2021-01-08)
"b) … fora das localidades superior a 30 km/h … motociclo ou de automóvel ligeiro, ou superior a
20 km/h, quando praticado por condutor de outro veículo a motor; c) … dentro das localidades
superior a 20 km/h … ou superior a 10 km/h …" -/
def gThr : Veh → Loc → Nat
  | .ligMoto, .dentro => 20 | .ligMoto, .fora => 30
  | .outro, .dentro => 10 | .outro, .fora => 20

/-- Muito grave threshold.
Source: Lei 72/2013 [anexo] art. 146 i) (vigor 2021-01-08)
"A infração prevista na alínea b) … quando o excesso de velocidade for superior a 60 km/h ou a
40 km/h, respetivamente, bem como … alínea c) … superior a 40 km/h ou a 20 km/h, respetivamente" -/
def mgThr : Veh → Loc → Nat
  | .ligMoto, .dentro => 40 | .ligMoto, .fora => 60
  | .outro, .dentro => 20 | .outro, .fora => 40

/-- Class of a general-limit speeding offence (0 none, 1 leve, 2 grave, 3 muito grave). A speeding
offence not listed in 145/146 is leve (art. 136 n.º 2: sanctionable only with coima). -/
def speedClass (v : Veh) (l : Loc) (e : Nat) : Nat :=
  if e = 0 then 0 else if mgThr v l < e then 3 else if gThr v l < e then 2 else 1

/-- Class implied by a coima band. -/
def bandClass : Nat → Nat
  | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3

/-- **Consistency of art. 27 n.º 2 with arts. 145/146.** -/
theorem speedClass_eq_bandClass (v : Veh) (l : Loc) (e : Nat) :
    speedClass v l e = bandClass (band v l e) := by
  unfold speedClass band bandOf; cases v <;> cases l <;> simp only [thr1, thr2, thr3, gThr, mgThr] <;>
    grind [bandClass]

theorem speedClass_mono (v : Veh) (l : Loc) {e e' : Nat} (h : e ≤ e') :
    speedClass v l e ≤ speedClass v l e' := by
  unfold speedClass; cases v <;> cases l <;> simp only [gThr, mgThr] <;> grind

/-- Band 3 → band 4 is the only band change that keeps the class. -/
theorem band4_same_class : bandClass 3 = bandClass 4 ∧ bandClass 1 < bandClass 2 ∧ bandClass 2 < bandClass 3 := by
  decide

/-- Inibição de conduzir frame in months by class.
Source: Lei 72/2013 [anexo] art. 147 n.º 2 (vigor 1900-01-01)
"duração mínima de um mês e máxima de um ano, ou mínima de dois meses e máxima de dois anos,
consoante seja aplicável às contraordenações graves ou muito graves". Rank 4 is CP art. 69 n.º 1
(proibição de conduzir "entre 3 meses e 3 anos"), Source: DL 48/1995 [corpo] art. 69 n.º 1
(vigor 2023-09-05). -/
def inhibMin : Nat → Nat
  | 2 => 1 | 3 => 2 | 4 => 3 | _ => 0

def inhibMax : Nat → Nat
  | 2 => 12 | 3 => 24 | 4 => 36 | _ => 0

/-- Points deducted for a *generic* subject (art. 148 n.º 1: grave 2, muito grave 4; crime 6 by n.º 2). -/
def genericPoints : Nat → Nat
  | 2 => 2 | 3 => 4 | 4 => 6 | _ => 0

/-- Cliff at the light-vehicle / inside-locality grave threshold: +1 km/h doubles the minimum coima,
adds inhibition of 1–12 months and 2 points. -/
theorem cliff_ligeiro_dentro_20 :
    bandMinC (band .ligMoto .dentro 20) = 6000 ∧ bandMinC (band .ligMoto .dentro 21) = 12000 ∧
    speedClass .ligMoto .dentro 20 = 1 ∧ speedClass .ligMoto .dentro 21 = 2 ∧
    inhibMin (speedClass .ligMoto .dentro 21) = 1 ∧ genericPoints (speedClass .ligMoto .dentro 21) = 2 := by
  decide

/-- General cliff statement: at every class change caused by +1 km/h, the minimum coima rises by
60 € or 180 €, and the points by exactly 2 (generic subject). -/
theorem cliff_class_change (v : Veh) (l : Loc) (e : Nat) (hc : speedClass v l e < speedClass v l (e+1))
    (he : 0 < e) :
    genericPoints (speedClass v l (e+1)) = genericPoints (speedClass v l e) + 2 ∧
    inhibMin (speedClass v l (e+1)) = inhibMin (speedClass v l e) + 1 ∧
    (bandMinC (band v l (e+1)) - bandMinC (band v l e) = 6000 ∨
     bandMinC (band v l (e+1)) - bandMinC (band v l e) = 18000) := by
  rw [speedClass_eq_bandClass, speedClass_eq_bandClass] at *
  have h1 := band_step_le_one v l e
  have h2 := band_mono v l (Nat.le_succ e)
  have h4 := band_le_4 v l (e+1)
  have h0 : band v l e ≠ 0 := by rw [Ne, band_zero_iff]; omega
  generalize band v l e = b at *
  generalize band v l (e+1) = b' at *
  have hb : b = 1 ∨ b = 2 ∨ b = 3 ∨ b = 4 := by omega
  have hb' : b' = b ∨ b' = b + 1 := by omega
  rcases hb with rfl | rfl | rfl | rfl <;> rcases hb' with rfl | rfl <;> revert hc h4 <;> decide

/-! ### Art. 145.º n.º 1 d) — limits fixed for the driver / vehicle -/

/-- Class under d) alone (with 146 i) last clause).
Source: Lei 72/2013 [anexo] art. 145 n.º 1 d) (vigor 2021-01-08) "O excesso de velocidade superior a
20 km/h sobre os limites … estabelecidos para o condutor ou especialmente fixados para o veículo, sem
prejuízo do estabelecido nas alíneas b) ou c)"; art. 146 i) "… alínea d) … superior a 40 km/h". -/
def dClass (e : Nat) : Nat := if e = 0 then 0 else if 40 < e then 3 else if 20 < e then 2 else 1

/-- Cumulative reading: the more severe of b)/c) and d). -/
def dMax (v : Veh) (l : Loc) (e : Nat) : Nat := max (speedClass v l e) (dClass e)

/-- "b)/c) prevail when they classify the offence": d) only fills the gap. -/
def dPrevail (v : Veh) (l : Loc) (e : Nat) : Nat :=
  if 2 ≤ speedClass v l e then speedClass v l e else dClass e

/-- d) changes the cumulative result exactly for light vehicles outside localities, excess (20,30] ∪ (40,60]. -/
theorem dMax_differs_iff (v : Veh) (l : Loc) (e : Nat) :
    dMax v l e ≠ speedClass v l e ↔
      (v = .ligMoto ∧ l = .fora ∧ ((20 < e ∧ e ≤ 30) ∨ (40 < e ∧ e ≤ 60))) := by
  unfold dMax speedClass dClass; cases v <;> cases l <;> simp only [gThr, mgThr] <;> grind

theorem dReadings_disagree : dMax .ligMoto .fora 50 = 3 ∧ dPrevail .ligMoto .fora 50 = 2 := by decide

/-- The two readings agree everywhere except light vehicles outside localities at excess (40,60]. -/
theorem dReadings_differ_iff (v : Veh) (l : Loc) (e : Nat) :
    dMax v l e ≠ dPrevail v l e ↔ (v = .ligMoto ∧ l = .fora ∧ 40 < e ∧ e ≤ 60) := by
  unfold dMax dPrevail speedClass dClass; cases v <;> cases l <;> simp only [gThr, mgThr] <;> grind

/-- Art. 27 n.º 3 applies the n.º 2 bands to these limits too: a light car outside a locality at
+25 km/h over its own limit is *grave* under d) but carries the band-1 coima (60–300 €). -/
theorem d_grave_with_band1 : dClass 25 = 2 ∧ band .ligMoto .fora 25 = 1 ∧ bandMinC 1 = 6000 := by decide

/-! ## Art. 81.º and CP 292.º — alcohol -/

/-- Driver category: `especial` = regime probatório, socorro/serviço urgente, transporte coletivo de
crianças, táxi, TVDE, pesados de passageiros ou mercadorias, mercadorias perigosas (81.º n.ºs 3, 7). -/
inductive Driver | comum | especial deriving DecidableEq, Repr

/-- "Considera-se sob influência de álcool" threshold (mg/l).
Source: Lei 72/2013 [anexo] art. 81 n.º 2 (vigor 2021-01-08) "igual ou superior a 0,5 g/l";
n.º 3 "… igual ou superior a 0,2 g/l". -/
def influenceT : Driver → Nat | .comum => 500 | .especial => 200

/-- Lower edges of coima bands a)/b) after the n.º 7 reduction.
Source: Lei 72/2013 [anexo] art. 81 n.º 6 a), b), n.º 7 (vigor 2021-01-08)
"a) (euro) 250 a (euro) 1250, se … igual ou superior a 0,5 g/l e inferior a 0,8 g/l; b) (euro) 500 a
(euro) 2500, se … igual ou superior a 0,8 g/l e inferior a 1,2 g/l"; "Os limites de 0,5 g/l e
0,8 g/l … são reduzidos para 0,2 g/l e 0,5 g/l, respetivamente". -/
def coimaLowA : Driver → Nat | .comum => 500 | .especial => 200
def coimaLowB : Driver → Nat | .comum => 800 | .especial => 500

/-- Crime threshold. Source: DL 48/1995 [corpo] art. 292 n.º 1 (vigor 2001-07-18)
"com uma taxa de álcool no sangue igual ou superior a 1,2 g/l". Also the upper edge of 81.º n.º 6 b). -/
def crimeT : Nat := 1200

/-- Coima band of art. 81 n.º 6 (0 none, 1 = a), 2 = b), 3 = outside 81 n.º 6: crime). -/
def alcCoimaBand (d : Driver) (t : Nat) : Nat :=
  if crimeT ≤ t then 3 else if coimaLowB d ≤ t then 2 else if coimaLowA d ≤ t then 1 else 0

/-- Grave edges. Source: Lei 72/2013 [anexo] art. 145 n.º 1 l) (vigor 2021-01-08) "igual ou superior a
0,5 g/l e inferior a 0,8 g/l ou igual ou superior a 0,2 g/l e inferior a 0,5 g/l quando respeite a
condutor em regime probatório, …". Muito grave: art. 146 j) "igual ou superior a 0,8 g/l e inferior
a 1,2 g/l ou igual ou superior a 0,5 g/l e inferior a 1,2 g/l quando respeite a …". -/
def graveLo : Driver → Nat | .comum => 500 | .especial => 200
def mgLo : Driver → Nat | .comum => 800 | .especial => 500

/-- Class by 145 l) / 146 j) / CP 292 (0 none, 2 grave, 3 muito grave, 4 crime). -/
def alcClass (d : Driver) (t : Nat) : Nat :=
  if crimeT ≤ t then 4 else if mgLo d ≤ t then 3 else if graveLo d ≤ t then 2 else 0

/-- Exactly one of: none, grave, muito grave, crime — for every TAS. -/
theorem alc_partition (d : Driver) (t : Nat) :
    (alcClass d t = 0 ∧ t < graveLo d) ∨ (alcClass d t = 2 ∧ graveLo d ≤ t ∧ t < mgLo d) ∨
    (alcClass d t = 3 ∧ mgLo d ≤ t ∧ t < crimeT) ∨ (alcClass d t = 4 ∧ crimeT ≤ t) := by
  unfold alcClass; cases d <;> simp only [graveLo, mgLo, crimeT] <;> grind

theorem alc_rank_cases (d : Driver) (t : Nat) :
    alcClass d t = 0 ∨ alcClass d t = 2 ∨ alcClass d t = 3 ∨ alcClass d t = 4 := by
  rcases alc_partition d t with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;> simp [h]

theorem alcClass_mono (d : Driver) {t t' : Nat} (h : t ≤ t') : alcClass d t ≤ alcClass d t' := by
  unfold alcClass; cases d <;> simp only [graveLo, mgLo, crimeT] <;> grind

/-- Art. 81 n.ºs 6–7 coima bands coincide with the 145/146 classes. -/
theorem alc_coima_matches_class (d : Driver) (t : Nat) :
    alcClass d t = (match alcCoimaBand d t with | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4) := by
  unfold alcClass alcCoimaBand; cases d <;> simp only [graveLo, mgLo, coimaLowA, coimaLowB, crimeT] <;>
    grind

/-- 81 n.ºs 2–3 ("sob influência") ⇔ the TAS is sanctioned (contraordenação or crime). -/
theorem influence_iff_sanctioned (d : Driver) (t : Nat) : influenceT d ≤ t ↔ 0 < alcClass d t := by
  unfold alcClass; cases d <;> simp only [influenceT, graveLo, mgLo, crimeT] <;> grind

/-- Upper edges of the contraordenação zones, transcribed separately from the CP threshold.
Source: Lei 72/2013 [anexo] art. 146 j) (vigor 2021-01-08) "… e inferior a 1,2 g/l ou … e inferior a
1,2 g/l quando respeite a …"; art. 81 n.º 6 b) (vigor 2021-01-08) "… e inferior a 1,2 g/l". -/
def mgHi : Driver → Nat | .comum => 1200 | .especial => 1200
def coimaHiB : Nat := 1200

/-- The CE upper edges (146 j), 81 n.º 6 b)) coincide with the CP 292 n.º 1 threshold for both
categories: no gap and no overlap between contraordenação and crime. (In `alcClass` /
`alcCoimaBand` `crimeT` is used as that upper edge; this theorem is what justifies it.) -/
theorem co_upper_eq_crime (d : Driver) : mgHi d = crimeT ∧ coimaHiB = crimeT := by
  cases d <;> decide

/-- The crime rank depends only on `crimeT`, for both categories. (Given the definition of
`alcClass`, which tests `crimeT` first, this is near-definitional; the substantive cross-check of
the 1,2 g/l edge is `co_upper_eq_crime`.) -/
theorem crime_threshold_common (d : Driver) (t : Nat) :
    alcClass d t = 4 ↔ crimeT ≤ t := by
  unfold alcClass; cases d <;> simp only [graveLo, mgLo, crimeT] <;> grind

/-- Special drivers are never treated more leniently. -/
theorem alc_special_dominates (t : Nat) : alcClass .comum t ≤ alcClass .especial t := by
  unfold alcClass; simp only [graveLo, mgLo, crimeT]; grind

def alcCoimaMin : Nat → Int | 1 => 25000 | 2 => 50000 | _ => 0

theorem alc_coima_special_dominates (t : Nat) (h : t < crimeT) :
    alcCoimaMin (alcCoimaBand .comum t) ≤ alcCoimaMin (alcCoimaBand .especial t) := by
  unfold alcCoimaBand; simp only [crimeT, coimaLowA, coimaLowB] at *
  by_cases h1 : 800 ≤ t
  · simp [show ¬ 1200 ≤ t by omega, h1, show 500 ≤ t by omega, alcCoimaMin]
  · by_cases h2 : 500 ≤ t
    · simp [show ¬ 1200 ≤ t by omega, h1, h2, alcCoimaMin]
    · by_cases h3 : 200 ≤ t
      · simp [show ¬ 1200 ≤ t by omega, h1, h2, h3, alcCoimaMin]
      · simp [show ¬ 1200 ≤ t by omega, h1, h2, h3, alcCoimaMin]

/-- Points for alcohol: grave 3 and muito grave 5 (art. 148 n.º 1 a)/b), "se esta se referir a
condução sob influência do álcool"); crime → proibição de conduzir (CP 69 n.º 1 a)) → 6 (148 n.º 2). -/
def alcPoints : Nat → Nat | 2 => 3 | 3 => 5 | 4 => 6 | _ => 0

theorem alc_points_mono (d : Driver) {t t' : Nat} (h : t ≤ t') :
    alcPoints (alcClass d t) ≤ alcPoints (alcClass d t') := by
  have hm := alcClass_mono d h
  rcases alc_rank_cases d t with h1 | h1 | h1 | h1 <;>
  rcases alc_rank_cases d t' with h2 | h2 | h2 | h2 <;>
  rw [h1, h2] at hm <;> rw [h1, h2] <;> first | decide | omega

theorem alc_inhib_mono (d : Driver) {t t' : Nat} (h : t ≤ t') :
    inhibMin (alcClass d t) ≤ inhibMin (alcClass d t') ∧
    inhibMax (alcClass d t) ≤ inhibMax (alcClass d t') := by
  have hm := alcClass_mono d h
  rcases alc_rank_cases d t with h1 | h1 | h1 | h1 <;>
  rcases alc_rank_cases d t' with h2 | h2 | h2 | h2 <;>
  rw [h1, h2] at hm <;> rw [h1, h2] <;> first | decide | omega

theorem alc_points_special_dominates (t : Nat) :
    alcPoints (alcClass .comum t) ≤ alcPoints (alcClass .especial t) := by
  rcases alc_partition .comum t with ⟨h1, h1'⟩ | ⟨h1, h1'⟩ | ⟨h1, h1'⟩ | ⟨h1, h1'⟩ <;>
  rcases alc_partition .especial t with ⟨h2, h2'⟩ | ⟨h2, h2'⟩ | ⟨h2, h2'⟩ | ⟨h2, h2'⟩ <;>
  simp only [graveLo, mgLo, crimeT] at * <;> rw [h1, h2] <;> first | decide | omega

/-! ### Reading of art. 81.º n.º 7 (substitution of the limits in n.º 6) -/

/-- n.º 6 bands as intervals `[lo, hi)`, general drivers. -/
def n6 : List (Nat × Nat) := [(500, 800), (800, 1200)]

/-- `n6` is the art. 81 n.º 6 a)/b) table for ordinary drivers. -/
theorem n6_eq : n6 = [(coimaLowA .comum, coimaLowB .comum), (coimaLowB .comum, coimaHiB)] := by decide

/-- Replace value `a` by `b` in both ends of every interval. -/
def subst (a b : Nat) (bs : List (Nat × Nat)) : List (Nat × Nat) :=
  bs.map fun (x, y) => (if x = a then b else x, if y = a then b else y)

/-- Simultaneous substitution {0,5 ↦ 0,2, 0,8 ↦ 0,5}. -/
def substSim (bs : List (Nat × Nat)) : List (Nat × Nat) :=
  bs.map fun (x, y) =>
    (if x = 500 then 200 else if x = 800 then 500 else x, if y = 500 then 200 else if y = 800 then 500 else y)

/-- Simultaneous reading: bands [0,2;0,5) and [0,5;1,2), exactly 145 l) / 146 j) for special drivers. -/
theorem n7_simultaneous_coherent :
    substSim n6 = [(graveLo .especial, mgLo .especial), (mgLo .especial, crimeT)] := by decide

/-- "0,8→0,5" first then "0,5→0,2": band a) becomes empty `[0,2;0,2)` and b) swallows the
grave zone, contradicting 145 l). (The opposite order coincides with the simultaneous one.) -/
theorem n7_sequential_incoherent :
    subst 500 200 (subst 800 500 n6) = [(200, 200), (200, 1200)] ∧
    subst 800 500 (subst 500 200 n6) = substSim n6 := by decide

/-! ### Art. 81.º n.º 4 — breath (TAE, µg/l) to blood (TAS, mg/l): ×2,3 -/

/-- Source: Lei 72/2013 [anexo] art. 81 n.º 4 (vigor 2021-01-08)
"1 mg de álcool por litro de ar expirado é equivalente a 2,3 g de álcool por litro de sangue".
In µg/l of air → mg/l of blood: TAS = 23·TAE/10 (floor; thresholds are integers so floor is exact
for comparisons). -/
def tasOfTae (tae : Nat) : Nat := 23 * tae / 10

def alcClassTAE (d : Driver) (tae : Nat) : Nat :=
  if 10 * crimeT ≤ 23 * tae then 4 else if 10 * mgLo d ≤ 23 * tae then 3
  else if 10 * graveLo d ≤ 23 * tae then 2 else 0

theorem alcClassTAE_eq (d : Driver) (tae : Nat) : alcClassTAE d tae = alcClass d (tasOfTae tae) := by
  unfold alcClassTAE alcClass tasOfTae; cases d <;> simp only [graveLo, mgLo, crimeT] <;> grind

theorem tae_crime (tae : Nat) : crimeT ≤ tasOfTae tae ↔ 522 ≤ tae := by unfold tasOfTae crimeT; omega
theorem tae_08 (tae : Nat) : 800 ≤ tasOfTae tae ↔ 348 ≤ tae := by unfold tasOfTae; omega
theorem tae_05 (tae : Nat) : 500 ≤ tasOfTae tae ↔ 218 ≤ tae := by unfold tasOfTae; omega
theorem tae_02 (tae : Nat) : 200 ≤ tasOfTae tae ↔ 87 ≤ tae := by unfold tasOfTae; omega

/-! ## Coima frames: uniform 1:5 ratio -/

/-- Frames (min, max) in cents: art. 27 n.º 2 bands, 27 n.º 7, art. 25 n.º 2 (120–600),
art. 81 n.º 6 a)/b), art. 84 n.ºs 4–5 (250–1250, 500–2500), 78-A n.ºs 3–4.
Source: Lei 72/2013 [anexo] art. 25 n.º 2 (vigor 1900-01-01), art. 84 n.ºs 4–5 (vigor 2021-01-08),
art. 78-A n.ºs 3–4 (vigor 2016-06-01). -/
def frames : List (Int × Int) :=
  [(6000, 30000), (12000, 60000), (30000, 150000), (50000, 250000), (6000, 30000),
   (12000, 60000), (25000, 125000), (50000, 250000), (25000, 125000), (50000, 250000),
   (6000, 30000), (12000, 60000)]

theorem frames_ratio_five : ∀ f ∈ frames, f.2 = 5 * f.1 := by decide

theorem frames_motorway_listed : motorwayMinFrame ∈ frames := by decide

theorem frames_bands_listed : ∀ b ∈ [1, 2, 3, 4], (bandMinC b, bandMaxC b) ∈ frames := by decide

/-! ## Art. 183.º — instalments (UC parameter, cents) -/

/-- Source: Lei 72/2013 [anexo] art. 183 n.º 1 (vigor 2021-01-08) "Sempre que o valor mínimo da coima
aplicável seja igual ou superior a 2 UC … prestações mensais, não inferiores a (euro) 50, pelo
período máximo de 12 meses". -/
def instalmentEligible (uc minC : Int) : Prop := 2 * uc ≤ minC

def instalmentsOk (amount : Int) (n : Nat) : Prop := 1 ≤ n ∧ n ≤ 12 ∧ 5000 * (n : Int) ≤ amount

theorem instalment_band3 (uc : Int) : instalmentEligible uc (bandMinC 3) ↔ uc ≤ 15000 := by
  unfold instalmentEligible; simp only [bandMinC]; omega
theorem instalment_band4 (uc : Int) : instalmentEligible uc (bandMinC 4) ↔ uc ≤ 25000 := by
  unfold instalmentEligible; simp only [bandMinC]; omega
theorem instalment_alcA (uc : Int) : instalmentEligible uc (alcCoimaMin 1) ↔ uc ≤ 12500 := by
  unfold instalmentEligible; simp only [alcCoimaMin]; omega
theorem instalment_band2 (uc : Int) : instalmentEligible uc (bandMinC 2) ↔ uc ≤ 6000 := by
  unfold instalmentEligible; simp only [bandMinC]; omega

/-- Maximum number of instalments for an amount `A` is `min(12, A / 50 €)`. -/
theorem instalment_max (A : Int) (n : Nat) :
    instalmentsOk A n ↔ 1 ≤ n ∧ (n : Int) ≤ min 12 (A / 5000) := by
  unfold instalmentsOk
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨h1, ?_⟩; rw [Int.le_min]; omega
  · rintro ⟨h1, h2⟩; rw [Int.le_min] at h2; omega

/-! ## Art. 147.º, 140.º, 141.º, 143.º — inhibition -/

/-- Art. 140: halving of both limits for muito graves.
Source: Lei 72/2013 [anexo] art. 140 (vigor 1900-01-01) "Os limites mínimo e máximo da sanção acessória
cominada para as contraordenações muito graves podem ser reduzidos para metade". -/
def halve (f : Nat × Nat) : Nat × Nat := (f.1 / 2, f.2 / 2)

/-- Art. 143 n.º 3: "os limites mínimos … são elevados para o dobro".
Source: Lei 72/2013 [anexo] art. 143 n.º 3 (vigor 1900-01-01) -/
def doubleMin (f : Nat × Nat) : Nat × Nat := (2 * f.1, f.2)

def frameOf (k : Nat) : Nat × Nat := (inhibMin k, inhibMax k)

theorem halved_mg_eq_grave : halve (frameOf 3) = frameOf 2 := by decide

theorem reincid_frames : doubleMin (frameOf 2) = (2, 12) ∧ doubleMin (frameOf 3) = (4, 24) := by decide

/-- Order of doubling (143) and halving (140) agrees iff the minimum is even. -/
theorem double_halve_order (f : Nat × Nat) :
    halve (doubleMin f) = doubleMin (halve f) ↔ f.1 % 2 = 0 := by
  obtain ⟨a, b⟩ := f; simp only [halve, doubleMin, Prod.mk.injEq, and_true]; omega

theorem reincid_attenuation_commute : halve (doubleMin (frameOf 3)) = doubleMin (halve (frameOf 3)) := by
  decide

/-- Art. 143 n.ºs 1–2: reincident iff the prior offence (practised at day `t0`) is less than `F`
days ("cinco anos") before the new one (`t1`), not counting the `s` days of sanction served.
Source: Lei 72/2013 [anexo] art. 143 n.ºs 1–2 (vigor 1900-01-01) -/
def reincident (F t0 t1 s : Nat) : Prop := t1 - t0 - s < F

/-- Art. 140: no grave/muito grave offence "nos últimos cinco anos" (prior one at `t0` only).
Source: Lei 72/2013 [anexo] art. 140 (vigor 1900-01-01) -/
def attenuable (F t0 t1 : Nat) : Prop := F ≤ t1 - t0

/-- Both 140 and 143 apply exactly in a window of length `s` (time served) after five years. -/
theorem reincid_and_attenuation_both (F t0 t1 s : Nat) (hF : 0 < F) :
    reincident F t0 t1 s ∧ attenuable F t0 t1 ↔ F ≤ t1 - t0 ∧ t1 - t0 < F + s := by
  unfold reincident attenuable; omega

/-- Concrete instance: offence 2020-01-10, 6 months served, new offence 2025-03-01. -/
theorem reincid_attenuation_example :
    reincident (Date.toDays ⟨2025, 3, 1⟩ - Date.toDays ⟨2020, 3, 1⟩) (Date.toDays ⟨2020, 1, 10⟩)
      (Date.toDays ⟨2025, 3, 1⟩) 182 ∧
    attenuable (Date.toDays ⟨2025, 3, 1⟩ - Date.toDays ⟨2020, 3, 1⟩) (Date.toDays ⟨2020, 1, 10⟩)
      (Date.toDays ⟨2025, 3, 1⟩) := by
  unfold reincident attenuable; decide

/-- Suspension periods (months) and caução (cents).
Source: Lei 72/2013 [anexo] art. 141 n.ºs 2–4 (vigor 2016-06-01) "seis meses a um ano"; "um a dois
anos"; "caução de boa conduta é fixada entre (euro) 500 e (euro) 5000". -/
def suspClean : Nat × Nat := (6, 12)
def suspOneGrave : Nat × Nat := (12, 24)
def caucao : Int × Int := (50000, 500000)

/-- Suspension (only for graves, 141 n.º 1) always lasts at least as long as the minimum inhibition it
replaces, and the one-grave regime at least the maximum (1 year). -/
theorem susp_covers_inhibition :
    inhibMin 2 ≤ suspClean.1 ∧ inhibMax 2 ≤ suspOneGrave.1 ∧ inhibMax 2 = suspClean.2 := by decide

/-! ## Arts. 121.º-A and 148.º — points -/

/-- Source: Lei 72/2013 [anexo] art. 121-A n.º 1 (vigor 2016-06-01) "A cada condutor são atribuídos doze pontos." -/
def initialPoints : Nat := 12
/-- Source: Lei 72/2013 [anexo] art. 121-A n.ºs 2–3 (vigor 2016-06-01); art. 148 n.ºs 5, 7 (vigor 2021-01-08) -/
def cap15 : Nat := 15
def cap16 : Nat := 16

/-- Subject of the offence, as relevant for art. 148 n.º 1. -/
inductive Subj | alcool | psico | telemovel | velCoexist | ultrapPassagem | outra
  deriving DecidableEq, Repr

/-- Points deducted (rank 2 grave, 3 muito grave).
Source: Lei 72/2013 [anexo] art. 148 n.º 1 a), b) (vigor 2021-01-08) "a) … grave implica a subtração de
três pontos, se esta se referir a condução sob influência do álcool, utilização ou manuseamento
continuado de equipamento …, excesso de velocidade dentro das zonas de coexistência ou ultrapassagem
… nas passagens assinaladas …, e de dois pontos nas demais …; b) … muito grave … cinco pontos, se …
álcool, … substâncias psicotrópicas ou excesso de velocidade dentro das zonas de coexistência, e de
quatro pontos nas demais". -/
def points (k : Nat) (s : Subj) : Nat :=
  if k = 2 then
    (match s with | .alcool | .telemovel | .velCoexist | .ultrapPassagem => 3 | _ => 2)
  else if k = 3 then
    (match s with | .alcool | .psico | .velCoexist => 5 | _ => 4)
  else 0

/-- Source: Lei 72/2013 [anexo] art. 148 n.º 2 (vigor 2021-01-08) "… determinam a subtração de seis pontos". -/
def crimePoints : Nat := 6

theorem points_mono_class (s : Subj) : points 2 s ≤ points 3 s := by cases s <;> decide
theorem points_range (k : Nat) (s : Subj) (hk : k = 2 ∨ k = 3) : 2 ≤ points k s ∧ points k s ≤ 5 := by
  rcases hk with rfl | rfl <;> cases s <;> decide

theorem alcPoints_agree : alcPoints 2 = points 2 .alcool ∧ alcPoints 3 = points 3 .alcool ∧
    alcPoints 4 = crimePoints := by decide

/-- Balance in ℤ with clamping at 0. -/
def deductI (p d : Int) : Int := max (p - d) 0

theorem deduct_nonneg (p d : Int) : 0 ≤ deductI p d := by unfold deductI; omega

/-- Art. 148 n.º 4 c): cassation "sempre que se encontrem subtraídos todos os pontos". -/
theorem cassation_iff (p d : Int) : deductI p d = 0 ↔ p ≤ d := by unfold deductI; omega

/-- ℕ truncated subtraction and the clamped ℤ model agree. -/
theorem natInt_agree (p d : Nat) : ((p - d : Nat) : Int) = deductI p d := by unfold deductI; omega

/-- Art. 148 n.º 4 effects. Source: Lei 72/2013 [anexo] art. 148 n.º 4 a)–c) (vigor 2021-01-08) -/
def mustTrain (p : Nat) : Bool := p ≤ 5
def mustTest (p : Nat) : Bool := p ≤ 3
def cassated (p : Nat) : Bool := p = 0

/-! ### Same-day cap (art. 148 n.º 3) -/

/-- An offence of a day: class rank and subject. -/
abbrev Off := Nat × Subj

def isAlc (s : Subj) : Bool := s == .alcool || s == .psico

def sumAlc (ds : List Off) : Nat := (ds.filter (fun o => isAlc o.2)).foldr (fun o a => points o.1 o.2 + a) 0
def sumOth (ds : List Off) : Nat := (ds.filter (fun o => !isAlc o.2)).foldr (fun o a => points o.1 o.2 + a) 0

/-- R1: alcohol/drug points in full, the others capped at 6.
Source: Lei 72/2013 [anexo] art. 148 n.º 3 (vigor 2021-01-08) "a subtração a efetuar não pode
ultrapassar os seis pontos, exceto quando esteja em causa condenação por contraordenações relativas a
condução sob influência do álcool ou … psicotrópicas, cuja subtração de pontos se verifica em qualquer
circunstância". -/
def dayR1 (ds : List Off) : Nat := sumAlc ds + min (sumOth ds) 6
/-- R2: any alcohol offence lifts the cap for the whole day. -/
def dayR2 (ds : List Off) : Nat := if sumAlc ds = 0 then min (sumOth ds) 6 else sumAlc ds + sumOth ds
/-- R3: the cap applies to the total, but never below the alcohol points. -/
def dayR3 (ds : List Off) : Nat := max (min (sumAlc ds + sumOth ds) 6) (sumAlc ds)

theorem sumAlc_cons_alc (k : Nat) (s : Subj) (ds : List Off) (h : isAlc s = true) :
    sumAlc ((k, s) :: ds) = points k s + sumAlc ds ∧ sumOth ((k, s) :: ds) = sumOth ds := by
  simp [sumAlc, sumOth, List.filter, h]

/-- Under R1, adding an alcohol/drug offence always adds exactly its points ("em qualquer circunstância"). -/
theorem R1_additive_alcohol (k : Nat) (s : Subj) (ds : List Off) (h : isAlc s = true) :
    dayR1 ((k, s) :: ds) = dayR1 ds + points k s := by
  unfold dayR1; obtain ⟨h1, h2⟩ := sumAlc_cons_alc k s ds h; rw [h1, h2]; omega

/-- Under R3 an alcohol offence can be "free": a day with two non-alcohol muito graves (8 → 6) plus a
grave alcohol offence (3) deducts 6, the same as without the alcohol offence. -/
theorem R3_alcohol_free :
    dayR3 [(2, .alcool), (3, .outra), (3, .outra)] = dayR3 [(3, .outra), (3, .outra)] ∧
    dayR1 [(2, .alcool), (3, .outra), (3, .outra)] = 9 := by decide

/-- Under R2 the alcohol offence also un-caps the others: +3 for the alcohol offence costs +5. -/
theorem R2_uncaps :
    dayR2 [(2, .alcool), (3, .outra), (3, .outra)] = dayR2 [(3, .outra), (3, .outra)] + 5 := by decide

theorem readings_order (ds : List Off) : dayR3 ds ≤ dayR1 ds ∧ dayR1 ds ≤ dayR2 ds := by
  unfold dayR1 dayR2 dayR3; split <;> omega

/-- Points of a nonempty list of grave/muito grave offences are ≥ 2 each, so the sum ≥ 2·length. -/
theorem sum_ge (ds : List Off) (hk : ∀ o ∈ ds, o.1 = 2 ∨ o.1 = 3) :
    2 * ds.length ≤ ds.foldr (fun o a => points o.1 o.2 + a) 0 := by
  induction ds with
  | nil => simp
  | cons o ds ih =>
    have h1 := points_range o.1 o.2 (hk o (by simp))
    have h2 := ih (fun o' h' => hk o' (by simp [h']))
    simp only [List.foldr_cons, List.length_cons]; omega

/-- A day with at least one grave/muito grave offence and no alcohol/drug offence deducts 2..6 points. -/
theorem noalc_day_range (ds : List Off) (hne : ds ≠ []) (hk : ∀ o ∈ ds, o.1 = 2 ∨ o.1 = 3)
    (ha : ∀ o ∈ ds, isAlc o.2 = false) : 2 ≤ dayR1 ds ∧ dayR1 ds ≤ 6 := by
  have hf : ds.filter (fun o => isAlc o.2) = [] := by
    rw [List.filter_eq_nil_iff]; intro o ho; simp [ha o ho]
  have hf' : ds.filter (fun o => !isAlc o.2) = ds := by
    rw [List.filter_eq_self]; intro o ho; simp [ha o ho]
  have hs := sum_ge ds hk
  have hl : 1 ≤ ds.length := by cases ds with | nil => exact absurd rfl hne | cons _ _ => simp
  unfold dayR1 sumAlc sumOth; rw [hf, hf']; simp only [List.foldr_nil]; omega

/-- Losing `p` points through non-alcohol days (each ≤ 6) needs at least ⌈p/6⌉ days. -/
theorem sum_le_six (days : List Nat) (h : ∀ d ∈ days, d ≤ 6) :
    days.foldr (· + ·) 0 ≤ 6 * days.length := by
  induction days with
  | nil => simp
  | cons d ds ih =>
    have h1 := h d (by simp)
    have h2 := ih (fun d' h' => h d' (by simp [h']))
    simp only [List.foldr_cons, List.length_cons]; omega

theorem noalc_days_needed (days : List Nat) (h : ∀ d ∈ days, d ≤ 6) (p : Nat)
    (hp : p ≤ days.foldr (· + ·) 0) : p ≤ 6 * days.length := by
  have := sum_le_six days h; omega

/-- The same bound stated on the legal model: for days that are nonempty lists of grave/muito grave
non-alcohol offences, deducting `p` points under R1 needs `p ≤ 6 · (number of days)`. -/
theorem noalc_days_needed_dayR1 (days : List (List Off))
    (h : ∀ ds ∈ days, ds ≠ [] ∧ (∀ o ∈ ds, o.1 = 2 ∨ o.1 = 3) ∧ (∀ o ∈ ds, isAlc o.2 = false))
    (p : Nat) (hp : p ≤ (days.map dayR1).foldr (· + ·) 0) : p ≤ 6 * days.length := by
  have hd : ∀ d ∈ days.map dayR1, d ≤ 6 := by
    intro d hd; rw [List.mem_map] at hd; obtain ⟨ds, hds, rfl⟩ := hd
    obtain ⟨h1, h2, h3⟩ := h ds hds; exact (noalc_day_range ds h1 h2 h3).2
  have := noalc_days_needed _ hd p hp; simpa using this

theorem twelve_needs_two_days (days : List Nat) (h : ∀ d ∈ days, d ≤ 6)
    (hp : initialPoints ≤ days.foldr (· + ·) 0) : 2 ≤ days.length := by
  have := noalc_days_needed days h _ hp; unfold initialPoints at this; omega

/-! ### Skipping the n.º 4 safety net -/

/-- From `p`, a sequence of daily deductions in [2,6] reaches 0 without the balance ever being in
`[1, h]` (after the start). -/
inductive Avoids (h : Nat) : Nat → Prop
  | zero : Avoids h 0
  | step (p d : Nat) : 2 ≤ d → d ≤ 6 → (p - d = 0 ∨ h < p - d) → Avoids h (p - d) → Avoids h p

theorem avoids5_of_ge (p : Nat) (hp : 6 ≤ p) (h7 : p ≠ 7) : Avoids 5 p := by
  induction p using Nat.strongRecOn with
  | ind p ih =>
    by_cases h6 : p = 6
    · subst h6; exact Avoids.step 6 6 (by omega) (by omega) (by omega) Avoids.zero
    · by_cases h9 : p = 9
      · subst h9; exact Avoids.step 9 3 (by omega) (by omega) (by omega)
          (ih 6 (by omega) (by omega) (by omega))
      · exact Avoids.step p 2 (by omega) (by omega) (by omega)
          (ih (p - 2) (by omega) (by omega) (by omega))

theorem not_avoids5_7 : ¬ Avoids 5 7 := by
  intro h
  cases h with
  | step _ d h1 h2 h3 _ => omega

/-- **The compulsory-training trigger (≤ 5 points) can be jumped over iff the balance is not 7.** -/
theorem skip_formation_iff (p : Nat) (hp : 6 ≤ p) : Avoids 5 p ↔ p ≠ 7 := by
  constructor
  · intro h h7; subst h7; exact not_avoids5_7 h
  · exact avoids5_of_ge p hp

/-- The theory-test trigger (≤ 3 points) can always be jumped over from ≥ 4 points. -/
theorem skip_test_always (p : Nat) (hp : 4 ≤ p) : Avoids 3 p := by
  induction p using Nat.strongRecOn with
  | ind p ih =>
    by_cases h : p ≤ 6
    · exact Avoids.step p p (by omega) h (by omega) (by simpa using Avoids.zero)
    · exact Avoids.step p 2 (by omega) (by omega) (by omega) (ih (p - 2) (by omega) (by omega))

/-- One alcohol day (muito grave alcohol 5 + grave 2, R1) deducts 7: from 7 straight to 0. -/
theorem alcohol_skips_from_7 : dayR1 [(3, .alcool), (2, .outra)] = 7 ∧ 7 - 7 = 0 := by decide

/-! ### Recovery (art. 148 n.ºs 5–7) -/

/-- Literal n.º 5: +3, "não podendo ser ultrapassado o limite máximo de quinze pontos".
Source: Lei 72/2013 [anexo] art. 148 n.º 5 (vigor 2021-01-08); art. 121-A n.º 2 (vigor 2016-06-01) -/
def recoverLiteral (p : Nat) : Nat := min (p + 3) cap15
/-- Guarded reading: the cap stops the increase but never takes points away. -/
def recoverGuarded (p : Nat) : Nat := max p (min (p + 3) cap15)
/-- n.º 7: +1 per revalidation with voluntary training, cap 16.
Source: Lei 72/2013 [anexo] art. 148 n.º 7 (vigor 2021-01-08); art. 121-A n.º 3 (vigor 2016-06-01) -/
def revalidBonus (p : Nat) : Nat := max p (min (p + 1) cap16)

theorem recoverLiteral_decreases : recoverLiteral 16 = 15 := by decide

theorem recoverLiteral_decreases_iff (p : Nat) : recoverLiteral p < p ↔ 15 < p := by
  unfold recoverLiteral cap15; omega

theorem recoverGuarded_mono (p : Nat) : p ≤ recoverGuarded p := by unfold recoverGuarded; omega

theorem recoverGuarded_agrees (p : Nat) (h : p ≤ 15) : recoverGuarded p = recoverLiteral p := by
  unfold recoverGuarded recoverLiteral cap15; omega

/-- Events affecting the balance. -/
inductive Ev | day (d : Nat) | crime | clean | reval

def stepEv (p : Nat) : Ev → Nat
  | .day d => p - d
  | .crime => p - crimePoints
  | .clean => if p = 0 then 0 else recoverGuarded p
  | .reval => if p = 0 then 0 else revalidBonus p

def run (p : Nat) (es : List Ev) : Nat := es.foldl stepEv p

/-- Every reachable balance from the initial 12 points stays in [0, 16]; 0 (cassation) is absorbing. -/
theorem reach_le_16 (es : List Ev) : ∀ p, p ≤ 16 → run p es ≤ 16 := by
  induction es with
  | nil => intro p hp; exact hp
  | cons e es ih =>
    intro p hp; apply ih
    cases e <;> simp only [stepEv, recoverGuarded, revalidBonus, cap15, cap16, crimePoints] <;> (try split) <;> omega

theorem cassation_absorbing (es : List Ev) : run 0 es = 0 := by
  induction es with
  | nil => rfl
  | cons e es ih => cases e <;> simp [run, stepEv] at * <;> exact ih

/-- From `1 ≤ p ≤ 15`, `k` clean periods give `min(p + 3k, 15)`. -/
theorem recover_iter (k p : Nat) (h1 : 1 ≤ p) (h : p ≤ 15) :
    run p (List.replicate k .clean) = min (p + 3 * k) 15 := by
  induction k generalizing p with
  | zero => simp [run]; omega
  | succ k ih =>
    rw [List.replicate_succ, run, List.foldl_cons]
    have hs : stepEv p .clean = min (p + 3) 15 := by
      simp only [stepEv, recoverGuarded, cap15]; split <;> omega
    rw [hs]
    have := ih (min (p + 3) 15) (by omega) (by omega)
    rw [run] at this; rw [this]; omega

/-- Exactly ⌈(15 − p)/3⌉ clean periods are needed to get back to 15. -/
theorem recover_periods (p : Nat) (h1 : 1 ≤ p) (h : p ≤ 15) (k : Nat) :
    run p (List.replicate k .clean) = 15 ↔ (15 - p + 2) / 3 ≤ k := by
  rw [recover_iter k p h1 h]; omega

/-- Periods of reference: 3 years, 2 for professional drivers (n.º 6); probation lasts 3 years (122 n.º 1);
prescriptions 2 years (188 n.º 1, 189); no new licence for 2 years after cassation (148 n.º 11).
Source: Lei 72/2013 [anexo] art. 148 n.ºs 5, 6, 11 (vigor 2021-01-08), art. 122 n.º 1 (vigor 2021-01-08),
art. 188 n.º 1 (vigor 1900-01-01), art. 189 (vigor 2016-06-01) -/
def cleanPeriodYears (professional : Bool) : Nat := if professional then 2 else 3
def probationYears : Nat := 3
def prescriptionYears : Nat := 2
def barAfterCassationYears : Nat := 2

/-- A professional driver regains 3 points per year at least as fast: in any horizon of `y` years
the number of completed periods is ≥ that of an ordinary driver. -/
theorem professional_recovers_faster (y : Nat) : y / cleanPeriodYears false ≤ y / cleanPeriodYears true := by
  simp only [cleanPeriodYears, Bool.false_eq_true, if_false, if_true]; omega

end Law.Estrada.Codigo
