import Law.Common

/-!
# Código das Expropriações (Lei 168/1999, anexo): valuation formulas, arbitral rule, deadlines,
# reversion windows, interest and payment

## What is formalized (text read from `data/dre.sqlite3`)
Consolidated text of **`Lei 168/1999 [anexo]`** (the Código das Expropriações; one row per article,
latest vigor: most articles carry vigor 1900-01-01 = unchanged original wording, arts. 17-A, 20, 23,
76-A, 77, 88 vigor 2008-09-05, art. 74 vigor 2003-02-20, art. 14 vigor 2026-08-09). Republications
are not counted again. General-part rules used are re-stated locally with their own Source lines:
CC arts. 279 c) and 559 (`DL 47344/1966 [anexo]`), CPA art. 87 c)–d) (`DL 4/2015 [anexo]`, same rule
as the old CPA art. 72 cited by CE art. 98, `DL 442/1991 [anexo]`), CT art. 234 n.º 1 fixed holidays
(`Lei 7/2009 [anexo]`).

* Valuation of building land, art. 26 n.ºs 2, 4, 6, 7 a)–i), 8, 9, 10 (percentages of construction
  cost, infrastructure increments, special-conditions adjustment, reinforcement, risk factor);
  art. 25 n.º 2 a) (core infrastructure); the comparable-sales method of art. 26 n.º 2 / art. 27 n.º 1
  (three highest of the last five years; 10 % envelope correction).
* Buildings, art. 28 n.ºs 2–3; unlicensed constructions, art. 95; partial expropriation, art. 29 n.º 2.
* Mais-valias excluded, art. 23 n.º 2 b); index update, art. 24 n.ºs 1, 3 vs art. 68 n.º 3.
* Arbitration: art. 45 n.º 4, 47 n.º 1 b), 48, 49 n.ºs 2, 4, 5, 51 n.ºs 1, 5; value of the cause art. 38 n.º 2.
* Caducity of the DUP, art. 13 n.ºs 3, 5; zones art. 4 n.ºs 2, 5.
* Vistoria ad perpetuam rei memoriam, art. 21 n.ºs 2, 5–8; deposit after urgent possession art. 20 n.º 6 a).
* Judicial appeal, arts. 52 n.º 1, 60 n.º 1, 61 n.º 2, 62 n.º 1, 64 n.ºs 1–3, 65.
* Payment: art. 67 n.º 5, 70 n.º 2, 51 n.º 1 (late-remittance interest), 71 n.º 1, 72 n.ºs 1–3, 73 n.º 2.
* Reversion: art. 5 n.ºs 1 a), 4 a), 5, 9; 74 n.ºs 2, 4; 76-A n.º 5; 77 n.º 1.
* Pre-emption valuation art. 92 n.º 2; requisition art. 80 n.º 2, 84 n.º 6; art. 42 n.º 4 fine.
* Cross-references in arts. 17 n.º 6, 21 n.º 4 d)–e), 49 n.º 3 checked against the current text.

Units: money in cents (`Int`), percentages in milli-percent (1 % = 1000). Products of a cost by a
percentage are kept exact in 10⁻⁵ cent; after the art. 26 n.º 10 factor, in 10⁻¹⁰ cent.
Deadlines: "dias" of the procedure (non-judicial, art. 98 n.º 1) are counted in **working days**
(Mon–Fri minus the fixed holidays of CT art. 234 n.º 1; the movable ones — Good Friday, Easter, Corpus
Christi — are omitted, which only makes the overflow findings below conservative); periods in months
or years follow CC 279 c) (`addMonths`).

## FINDINGS (all proved below)
* `pct_le_25`, `pct_eq_25_iff`: under the additive reading of art. 26 n.º 7 the land value is at most
  25 % of the construction cost (15 % of n.º 6 + 10 % = sum of the nine increments), attained only when
  the base is 15 % and **all nine** infrastructures are at their maximum. `core_infra_le_20`: land that
  only has the four infrastructures of art. 25 n.º 2 a) is capped at 20 %.
* `readingB_void`: the alternative reading of n.º 7 ("raised up to the limit of each percentage") can
  never exceed the n.º 6 ceiling of 15 % (every increment cap is ≤ 2 % < 15 %), so it would leave the
  word "acrescida" without effect; of the two readings formalized, only the additive one gives n.º 7
  content (reading B is modelled as `max p0 cap`; other readings are not considered).
* `value_le_cap`, `value_ge_85`, `value_mono_pct`, `value_anti_delta`, `value_anti_R`, `value_anti_f`:
  the art. 26 n.ºs 4–10 value is ≤ 25 % of the (adjusted) cost, ≥ 85 % of the pre-factor value,
  monotone in each percentage, antitone in the special-site extra cost (n.º 8: an aggravation is
  *subtracted*, a saving *added*), in the reinforcement expense (n.º 9) and in the risk factor (n.º 10).
* `factor_order_gap`: applying the n.º 10 factor *before* deducting the n.º 9 reinforcement (instead of
  to "o valor resultante … dos n.ºs 4 a 9") lowers the value by exactly R·f; the readings coincide
  iff R = 0 or f = 0.
* `top3_ge_mean5`: the art. 26 n.º 2 / 27 n.º 1 choice of "the three years, among the last five, with
  the highest annual mean" always gives a mean ≥ the five-year mean. `pooled_between`: the pooled-
  transactions reading of "média aritmética … entre os preços unitários" lies between the smallest
  and largest annual mean; `pooled_vs_means_differ`: it differs from the mean-of-annual-means reading.
* `art28_n3_dead_same_soil`, `art28_n3_applies_iff`: art. 28 n.º 3 (soil minus demolition, "desde que
  superior" to soil + building) can only ever apply if the soil is re-valued for the post-demolition
  use; with the same soil value it is a dead letter.
* `laudo_bounds`, `laudo_majority`, `laudo_near_median`, `laudo_jump`, `laudo_reflect`,
  `laudo_translate`: the art. 49 n.º 2 fallback (mean of the two closest laudos, or the middle one on a
  tie) stays within the laudos, agrees with a two-laudo majority, deviates from the median by at most
  half the smaller gap, is translation/reflection equivariant, but is **discontinuous at ties**: moving
  one laudo by 1 cent can move the award by d/2 for any gap d.
* `valor38_collapses`, `valor38_single`: the art. 38 n.º 2 "maior dos seguintes" always equals the
  difference between the two extreme positions (alínea b)); alínea a) never strictly prevails. This
  rests on the modelling convention that a side that does not appeal stands on the arbitral award `A`
  (so alínea b) is taken to be defined even with a single appeal, where it then ties with alínea a)).
* `perito_owner_veto`, `perito_two_split`: under art. 62 n.º 1 b) a majority not including the owner
  sends the nomination to the court: the other interessados can never impose an expert on the owner;
  with two interessados who disagree, it always goes to the court.
* `arb_chain_overflow` (with `arb_chain_fits_calendar`): every actor meeting every arbitral deadline
  (arts. 45 n.º 4, 47 n.º 1, 47 n.º 1 b) dilação, 48, 49 n.º 5 extension, 51 n.º 1 = 128 working
  days) after promoting the arbitration on the last day allowed by art. 13 n.º 3 still lets the DUP
  lapse for missing the 18-month remittance deadline (publication 2025-09-01: remittance due
  2027-03-01, compliant chain ends 2027-03-05), while the same chain counted in calendar days fits for
  every publication date of a full leap cycle. `arb_chain_120_fits`: without the edital dilação the
  witness fits. (Outside Lean, a Python check found 930 of the 1461 publication
  dates of 2024–2027 overflow with 128 working days and none with ≤ 123; this count is not a theorem.)
* `zone_remit_le_90m`: for expropriation by zones the last remittance deadline is at most 7 ½ years
  (90 months) after the DUP, for every DUP date.
* `rev_a_within_20y`, `rev_window_full`, `rev_suspension_shift`: art. 5 — the request window of a
  2-year non-use reversion always closes before the 20-year extinction; a fact at most 17 years after
  adjudication keeps its full 3-year window; `rev_truncated_witness`: later facts lose part of it
  (and `rev_feb29_quirk`: CC 279 c) makes the cut-off not strict on 29 February).
* `art65_reading_last_coherent`: with sequential alegações (art. 64 n.ºs 2–3) the reading of art. 65
  "termo fixado para as alegações" as the *first* party's term makes the decision deadline fall before
  the last party's term as soon as there are three sequential slots; only the "last term" reading is
  coherent for all cases.
* `interest_linear`, `late51_zero_iff`: art. 70 n.º 2 / 51 n.º 1 late-remittance interest is zero iff
  the 30-day deadline is met and grows linearly afterwards (no cliff on day 31).
* `upd24_deflation`, `ratchet68_ge`, `upd_rounding_path`: art. 24 updates follow the index down as well
  as up, while art. 68 n.º 3 only ratchets up; rounding to cents at the art. 24 n.º 3 intermediate date
  changes the result (path dependence) — shown both for truncation (`upd_rounding_path`) and for
  round-half-up (`upd_rounding_path_nearest`); the statute itself prescribes no rounding.
* `pre92_A_implies_B`, `pre92_readings_differ`: art. 92 n.º 2 "inferior … em, pelo menos, 20 %"
  measured on the price is strictly more demanding than measured on the valuation.
* `req84_literal_excludes_early`: art. 84 n.º 6 literally sets a *minimum* of 60 days for payment; the
  readings "minimum" and "maximum" agree only on day 60.
* `xref_dangling`: art. 21 n.º 4 d)–e) cite "n.º 8 anterior" / "n.º 10 anterior" (not prior numbers;
  n.º 10 does not exist), art. 49 n.º 3 cites the revoked art. 23 n.º 4, art. 17 n.º 6 cites art. 14 n.º 2
  for "empresas requerentes" though that number now concerns municipal assemblies (the companies are in
  n.º 7). Exactly these four of the checked references are broken.

## Left out
* Qualitative criteria (art. 23 n.ºs 1, 3, 5; art. 27 n.º 3 income method; art. 28 n.º 1 elements;
  art. 30–31 tenancy and business-interruption damages) beyond their arithmetic skeleton.
* Competence/form rules (arts. 10–12, 14, 17, 36–37, 39–41, 43–46 except deadlines, 53, 56–59, 63, 66,
  75–76, 78–79, 81–83, 85–91, 93–94, 96–97) — no numeric content beyond what is used.
* CC 279 e) / CPA 87 f) end-of-term shift to the next working day (the witness end date 2027-03-01 is a
  Monday, so it is unaffected), judicial holidays (férias judiciais) for the CPC-counted judicial
  deadlines, and movable holidays.
* The legal interest rate (CC 559 portaria), UC value and price indices are parameters.
-/

namespace Law.Urbanismo.Expropriacoes
open Law Law.Date

/-! ## 0. Calendar: CC 279 c) and working days (CPA 87 c), CT 234) -/

/-- CC 279 c): a period in months/years ends on the corresponding day, or the last day of the month.
Source: DL 47344/1966 [anexo] art. 279 c) (vigor 1900-01-01). -/
def addMonths (t : Date) (k : Nat) : Date :=
  let m0 := t.m - 1 + k
  let y := t.y + m0 / 12
  let m := m0 % 12 + 1
  ⟨y, m, min t.d (daysInMonth y m)⟩

theorem dim_le (y m : Nat) : daysInMonth y m ≤ 31 := by
  unfold daysInMonth; split <;> (try split) <;> omega

theorem addMonths_chain_key (t : Date) (a b : Nat) :
    (addMonths (addMonths t a) b).key ≤ (addMonths t (a + b)).key := by
  simp only [addMonths, key]
  have hy : t.y + (t.m - 1 + a) / 12 + ((t.m - 1 + a) % 12 + 1 - 1 + b) / 12
      = t.y + (t.m - 1 + (a + b)) / 12 := by omega
  have hm : ((t.m - 1 + a) % 12 + 1 - 1 + b) % 12 + 1 = (t.m - 1 + (a + b)) % 12 + 1 := by omega
  rw [hy, hm]; omega

theorem addMonths_mono (t u : Date) (k : Nat) (ht : 1 ≤ t.m ∧ t.m ≤ 12 ∧ t.d ≤ 31)
    (hu : 1 ≤ u.m ∧ u.m ≤ 12 ∧ u.d ≤ 31) (h : t.key ≤ u.key) :
    (addMonths t k).key ≤ (addMonths u k).key := by
  obtain ⟨ty, tm, td⟩ := t
  obtain ⟨uy, um, ud⟩ := u
  simp only [key] at h ht hu
  by_cases he : ty = uy ∧ tm = um
  · obtain ⟨rfl, rfl⟩ := he
    simp only [addMonths, key]; omega
  · have hlt : ty * 12 + tm < uy * 12 + um := by omega
    simp only [addMonths, key]
    have := dim_le (ty + (tm - 1 + k) / 12) ((tm - 1 + k) % 12 + 1)
    have := dim_le (uy + (um - 1 + k) / 12) ((um - 1 + k) % 12 + 1)
    omega

theorem addMonths_shape (t : Date) (k : Nat) :
    1 ≤ (addMonths t k).m ∧ (addMonths t k).m ≤ 12 ∧ (addMonths t k).d ≤ 31 := by
  have := dim_le (t.y + (t.m - 1 + k) / 12) ((t.m - 1 + k) % 12 + 1)
  simp only [addMonths]; omega

/-- Fixed mandatory holidays.
Source: Lei 7/2009 [anexo] art. 234 n.º 1 (vigor 2016-04-02) "1 de janeiro, …, 25 de abril, 1 de maio,
…, 10 de junho, 15 de agosto, 5 de outubro, 1 de novembro, 1, 8 e 25 de dezembro" (movable ones omitted). -/
def fixedHolidays : List (Nat × Nat) :=
  [(1,1),(4,25),(5,1),(6,10),(8,15),(10,5),(11,1),(12,1),(12,8),(12,25)]

/-- CPA: "O prazo fixado suspende-se nos sábados, domingos e feriados".
Source: DL 4/2015 [anexo] art. 87 c) (vigor 1900-01-01); applied by Lei 168/1999 [anexo] art. 98 n.º 1
(vigor 1900-01-01) "Os prazos não judiciais … contam-se … nos termos dos artigos 72.º e 73.º do CPA"
(old CPA DL 442/1991 [anexo] art. 72 n.º 1 b), same rule). Day numbers as in `Date.toDays`. -/
def isBizDay (n : Nat) : Bool :=
  (n + 2) % 7 < 5 && !(fixedHolidays.contains ((ofDays n).m, (ofDays n).d))

def nextBiz : Nat → Nat → Nat
  | 0, n => n + 1
  | fuel + 1, n => if isBizDay (n + 1) then n + 1 else nextBiz fuel (n + 1)

/-- End day of a period of `k` working days starting after day `n` (CPA 87 b): the start day is
not counted). Fuel 10 covers every run of non-working days. -/
def bdAdd (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextBiz 10 (bdAdd n k)

theorem nextBiz_gt (f n : Nat) : n + 1 ≤ nextBiz f n := by
  induction f generalizing n with
  | zero => simp [nextBiz]
  | succ f ih =>
    simp only [nextBiz]
    split
    · omega
    · have := ih (n+1); omega

/-- A period of k working days never ends before k calendar days. -/
theorem bdAdd_ge (n k : Nat) : n + k ≤ bdAdd n k := by
  induction k with
  | zero => simp [bdAdd]
  | succ k ih => simp only [bdAdd]; have := nextBiz_gt 10 (bdAdd n k); omega

theorem bdAdd_mono (n k : Nat) : bdAdd n k ≤ bdAdd n (k + 1) := by
  simp only [bdAdd]; have := nextBiz_gt 10 (bdAdd n k); omega

/-! ## 1. Art. 26: value of building land by construction cost -/

/-- Ceiling of the base percentage: "um máximo de 15% do custo da construção".
Source: Lei 168/1999 [anexo] art. 26 n.º 6 (vigor 1900-01-01). -/
def baseCap : Int := 15000

/-- Increments of art. 26 n.º 7, one field per alínea (milli-percent of construction cost). -/
structure Infra where
  a : Int  -- acesso rodoviário pavimentado
  b : Int  -- passeios
  c : Int  -- água
  d : Int  -- saneamento
  e : Int  -- energia eléctrica BT
  f : Int  -- águas pluviais
  g : Int  -- estação depuradora
  h : Int  -- gás
  i : Int  -- rede telefónica
  deriving DecidableEq, Repr

/-- "a) … 1,5%; b) … 0,5%; c) … 1%; d) … 1,5%; e) … 1%; f) … 0,5%; g) … 2%; h) … 1%; i) … 1%".
Source: Lei 168/1999 [anexo] art. 26 n.º 7 a)–i) (vigor 1900-01-01). -/
def infraCap : Infra := ⟨1500, 500, 1000, 1500, 1000, 500, 2000, 1000, 1000⟩

def Infra.sum (x : Infra) : Int := x.a + x.b + x.c + x.d + x.e + x.f + x.g + x.h + x.i

/-- "poderá ser acrescida até ao limite de cada uma das percentagens seguintes" (additive reading).
Source: Lei 168/1999 [anexo] art. 26 n.º 7 (vigor 1900-01-01). -/
def Infra.adm (x : Infra) : Prop :=
  0 ≤ x.a ∧ x.a ≤ 1500 ∧ 0 ≤ x.b ∧ x.b ≤ 500 ∧ 0 ≤ x.c ∧ x.c ≤ 1000 ∧ 0 ≤ x.d ∧ x.d ≤ 1500 ∧
  0 ≤ x.e ∧ x.e ≤ 1000 ∧ 0 ≤ x.f ∧ x.f ≤ 500 ∧ 0 ≤ x.g ∧ x.g ≤ 2000 ∧ 0 ≤ x.h ∧ x.h ≤ 1000 ∧
  0 ≤ x.i ∧ x.i ≤ 1000

/-- Total percentage of the construction cost (art. 26 n.ºs 6 + 7). -/
def pct (p0 : Int) (x : Infra) : Int := p0 + x.sum

def admissible (p0 : Int) (x : Infra) : Prop := 0 ≤ p0 ∧ p0 ≤ baseCap ∧ x.adm

theorem infraCap_sum : infraCap.sum = 10000 := by decide

/-- FINDING: the land value never exceeds 25 % of construction cost. -/
theorem pct_le_25 (p0 : Int) (x : Infra) (h : admissible p0 x) : pct p0 x ≤ 25000 := by
  simp only [admissible, Infra.adm, baseCap, pct, Infra.sum] at *; omega

theorem pct_nonneg (p0 : Int) (x : Infra) (h : admissible p0 x) : 0 ≤ pct p0 x := by
  simp only [admissible, Infra.adm, baseCap, pct, Infra.sum] at *; omega

/-- FINDING: 25 % is reached only with the full base and every one of the nine infrastructures at
its maximum. -/
theorem pct_eq_25_iff (p0 : Int) (x : Infra) (h : admissible p0 x) :
    pct p0 x = 25000 ↔ p0 = 15000 ∧ x = infraCap := by
  obtain ⟨a, b, c, d, e, f, g, hh, i⟩ := x
  simp only [admissible, Infra.adm, baseCap, pct, Infra.sum, infraCap, Infra.mk.injEq] at *
  omega

/-- FINDING: land with only the four infrastructures of art. 25 n.º 2 a) (road access, water,
sewage, electricity = alíneas a), c), d), e) of art. 26 n.º 7) is capped at 20 %.
Source: Lei 168/1999 [anexo] art. 25 n.º 2 a) (vigor 1900-01-01). -/
theorem core_infra_le_20 (p0 : Int) (x : Infra) (h : admissible p0 x)
    (hb : x.b = 0) (hf : x.f = 0) (hg : x.g = 0) (hh : x.h = 0) (hi : x.i = 0) :
    pct p0 x ≤ 20000 := by
  simp only [admissible, Infra.adm, baseCap, pct, Infra.sum] at *; omega

/-- Reading B of n.º 7: the n.º 6 percentage may be "raised up to" one listed percentage. -/
def pctB (p0 cap : Int) : Int := max p0 cap

def capList : List Int := [1500, 500, 1000, 1500, 1000, 500, 2000, 1000, 1000]

/-- FINDING: under reading B the result never exceeds the n.º 6 ceiling — n.º 7 would grant nothing
beyond n.º 6, so only the additive reading gives "acrescida" any content. -/
theorem readingB_void (p0 : Int) (hp : p0 ≤ baseCap) :
    ∀ c ∈ capList, pctB p0 c ≤ baseCap := by
  intro c hc
  simp [capList, baseCap, pctB] at *
  omega

/-- Land value (10⁻¹⁰ cent): cost `C` adjusted by the special-site extra cost `δ` (n.º 8: the
aggravation is subtracted, the saving added), times the percentage, minus reinforcement `R`
(n.º 9, cents), times the risk factor (1 − f) with f ≤ 15 % (n.º 10).
Source: Lei 168/1999 [anexo] art. 26 n.ºs 4, 8, 9, 10 (vigor 1900-01-01) "factor correctivo … no
montante máximo de 15% do valor da avaliação". -/
def preFactor (C δ p0 : Int) (x : Infra) (R : Int) : Int := (C - δ) * pct p0 x - R * 100000

def value (C δ p0 : Int) (x : Infra) (R f : Int) : Int := preFactor C δ p0 x R * (100000 - f)

/-- FINDING: value ≤ 25 % of the adjusted cost (in the same units). -/
theorem value_le_cap (C δ p0 : Int) (x : Infra) (R f : Int) (h : admissible p0 x)
    (hc : 0 ≤ C - δ) (hR : 0 ≤ R) (hf : 0 ≤ f) (hf2 : f ≤ 15000) :
    value C δ p0 x R f ≤ (C - δ) * 25000 * 100000 := by
  have h1 := Int.mul_le_mul_of_nonneg_left (pct_le_25 p0 x h) hc
  have hcap : 0 ≤ (C - δ) * 25000 * 100000 := by
    have := Int.mul_nonneg hc (show (0:Int) ≤ 25000 by omega)
    exact Int.mul_nonneg this (by omega)
  unfold value preFactor
  by_cases hV : 0 ≤ (C - δ) * pct p0 x - R * 100000
  · have h2 := Int.mul_le_mul_of_nonneg_left (show 100000 - f ≤ 100000 by omega) hV
    have h3 : ((C - δ) * pct p0 x - R * 100000) * 100000 ≤ (C - δ) * 25000 * 100000 :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  · have := Int.mul_nonpos_of_nonpos_of_nonneg (show (C - δ) * pct p0 x - R * 100000 ≤ 0 by omega)
      (show (0:Int) ≤ 100000 - f by omega)
    omega

/-- FINDING: the risk factor removes at most 15 %: value ≥ 85 % of the pre-factor value. -/
theorem value_ge_85 (C δ p0 : Int) (x : Infra) (R f : Int)
    (hV : 0 ≤ preFactor C δ p0 x R) (hf2 : f ≤ 15000) :
    preFactor C δ p0 x R * 85000 ≤ value C δ p0 x R f :=
  Int.mul_le_mul_of_nonneg_left (by omega) hV

/-- FINDING: monotone in the percentage (any base or increment). -/
theorem value_mono_pct (C δ p0 p0' : Int) (x x' : Infra) (R f : Int)
    (hc : 0 ≤ C - δ) (hf : f ≤ 100000) (hp : pct p0 x ≤ pct p0' x') :
    value C δ p0 x R f ≤ value C δ p0' x' R f := by
  unfold value preFactor
  apply Int.mul_le_mul_of_nonneg_right _ (by omega)
  have := Int.mul_le_mul_of_nonneg_left hp hc
  omega

/-- FINDING: antitone in the special-site extra cost δ (n.º 8). -/
theorem value_anti_delta (C δ δ' p0 : Int) (x : Infra) (R f : Int)
    (hp : 0 ≤ pct p0 x) (hf : f ≤ 100000) (hd : δ ≤ δ') :
    value C δ' p0 x R f ≤ value C δ p0 x R f := by
  unfold value preFactor
  apply Int.mul_le_mul_of_nonneg_right _ (by omega)
  have := Int.mul_le_mul_of_nonneg_right (show C - δ' ≤ C - δ by omega) hp
  omega

theorem value_anti_R (C δ p0 : Int) (x : Infra) (R R' f : Int) (hf : f ≤ 100000) (hR : R ≤ R') :
    value C δ p0 x R' f ≤ value C δ p0 x R f := by
  unfold value preFactor
  exact Int.mul_le_mul_of_nonneg_right (by omega) (by omega)

theorem value_anti_f (C δ p0 : Int) (x : Infra) (R f f' : Int)
    (hV : 0 ≤ preFactor C δ p0 x R) (hff : f ≤ f') :
    value C δ p0 x R f' ≤ value C δ p0 x R f :=
  Int.mul_le_mul_of_nonneg_left (by omega) hV

/-- FINDING: applying the n.º 10 factor before deducting the n.º 9 reinforcement lowers the value by
exactly R·f (in the same units); the two orders agree iff R = 0 or f = 0. -/
theorem factor_order_gap (W R f : Int) :
    (W - R * 100000) * (100000 - f) - (W * (100000 - f) - R * 100000 * 100000) = R * 100000 * f := by
  grind

theorem factor_order_eq_iff (W R f : Int) :
    (W - R * 100000) * (100000 - f) = W * (100000 - f) - R * 100000 * 100000 ↔ R = 0 ∨ f = 0 := by
  have := factor_order_gap W R f
  constructor
  · intro h
    have h0 : R * 100000 * f = 0 := by omega
    rcases Int.mul_eq_zero.mp h0 with h1 | h1
    · left; omega
    · right; exact h1
  · rintro (rfl | rfl) <;> simp at this ⊢ <;> omega

/-! ## 2. Comparable-sales method (art. 26 n.º 2, art. 27 n.º 1) -/

/-- FINDING: "nos três anos, de entre os últimos cinco, com média anual mais elevada": the mean of
the three chosen annual means is ≥ the five-year mean.
Source: Lei 168/1999 [anexo] art. 26 n.º 2 / art. 27 n.º 1 (vigor 1900-01-01). -/
theorem top3_ge_mean5 (a b c d e : Int) (had : d ≤ a) (hae : e ≤ a) (hbd : d ≤ b) (hbe : e ≤ b)
    (hcd : d ≤ c) (hce : e ≤ c) : 3 * (a + b + c + d + e) ≤ 5 * (a + b + c) := by
  have := hbe; have := hcd; omega

/-- Pooled reading (all unit prices of the three years together) vs the mean of annual means:
year `j` has `n j` transactions with total unit prices `s j`. Pooled mean `(s1+s2+s3)/(n1+n2+n3)`.
FINDING: the pooled mean lies between the lowest and highest annual mean (cross-multiplied). -/
theorem pooled_between (s1 s2 s3 n1 n2 n3 m M : Int)
    (l1 : m * n1 ≤ s1) (l2 : m * n2 ≤ s2) (l3 : m * n3 ≤ s3)
    (u1 : s1 ≤ M * n1) (u2 : s2 ≤ M * n2) (u3 : s3 ≤ M * n3) :
    m * (n1 + n2 + n3) ≤ s1 + s2 + s3 ∧ s1 + s2 + s3 ≤ M * (n1 + n2 + n3) := by
  constructor
  · rw [Int.mul_add, Int.mul_add]; omega
  · rw [Int.mul_add, Int.mul_add]; omega

/-- FINDING: the two readings differ: year 1: one sale at 100 €/m²; years 2–3: nine sales each at
10 €/m². Mean of annual means = 40; pooled mean = 280/19 ≈ 14.7 (cross-multiplied comparison). -/
theorem pooled_vs_means_differ :
    let s1 := (100 : Int); let s2 := 90; let s3 := 90; let n1 := (1 : Int); let n2 := 9; let n3 := 9
    (s1 + s2 + s3) * 3 ≠ (s1 / n1 + s2 / n2 + s3 / n3) * (n1 + n2 + n3) := by decide

/-- "corrigido por ponderação da envolvente urbana … numa percentagem máxima de 10%".
Source: Lei 168/1999 [anexo] art. 26 n.º 2 (vigor 1900-01-01). Value in 10⁻⁵ of the unit. -/
def envelope (m corr : Int) : Int := m * (100000 + corr)

theorem envelope_bounds (m corr : Int) (hm : 0 ≤ m) (h1 : -10000 ≤ corr) (h2 : corr ≤ 10000) :
    m * 90000 ≤ envelope m corr ∧ envelope m corr ≤ m * 110000 :=
  ⟨Int.mul_le_mul_of_nonneg_left (by omega) hm, Int.mul_le_mul_of_nonneg_left (by omega) hm⟩

/-! ## 3. Buildings (art. 28), unlicensed constructions (art. 95), partial expropriation (art. 29) -/

/-- n.º 2: soil + buildings; n.º 3: soil minus demolition/eviction, "desde que superior ao valor
determinado nos termos do número anterior". `S2` soil value with the buildings kept, `S3` soil value
for the use that requires demolition.
Source: Lei 168/1999 [anexo] art. 28 n.ºs 2–3 (vigor 1900-01-01). -/
def ind28 (S2 Cb S3 D : Int) : Int := if S3 - D > S2 + Cb then S3 - D else S2 + Cb

theorem ind28_ge (S2 Cb S3 D : Int) : S2 + Cb ≤ ind28 S2 Cb S3 D := by
  unfold ind28; split <;> omega

/-- FINDING: with the same soil value in both branches, n.º 3 never applies. -/
theorem art28_n3_dead_same_soil (S Cb D : Int) (hC : 0 ≤ Cb) (hD : 0 ≤ D) :
    ind28 S Cb S D = S + Cb := by
  unfold ind28; split <;> omega

theorem art28_n3_applies_iff (S2 Cb S3 D : Int) :
    ind28 S2 Cb S3 D ≠ S2 + Cb ↔ S2 + Cb + D < S3 := by
  unfold ind28; split <;> omega

/-- "o valor do solo desocupado é calculado nos termos gerais, mas com dedução do custo estimado
das demolições e dos desalojamentos". Source: Lei 168/1999 [anexo] art. 95 (vigor 1900-01-01). -/
def ind95 (S D : Int) : Int := S - D

/-- Art. 95 never pays more than art. 28 n.º 2 would for the same soil (constructions valued ≥ 0). -/
theorem art95_le_art28 (S Cb D : Int) (hC : 0 ≤ Cb) (hD : 0 ≤ D) : ind95 S D ≤ ind28 S Cb S D := by
  rw [art28_n3_dead_same_soil S Cb D hC hD]; unfold ind95; omega

/-- "especificam-se também, em separado, os montantes da depreciação e dos prejuízos ou encargos, que
acrescem ao valor da parte expropriada". Source: Lei 168/1999 [anexo] art. 29 n.º 2 (vigor 1900-01-01). -/
def ind29 (vPart dep loss : Int) : Int := vPart + dep + loss

theorem ind29_ge_part (v dep loss : Int) (h1 : 0 ≤ dep) (h2 : 0 ≤ loss) : v ≤ ind29 v dep loss := by
  unfold ind29; omega

/-! ## 4. Mais-valias (art. 23 n.º 2 b)) and index update (art. 24, art. 68 n.º 3) -/

/-- Excluded gain from public works concluded less than 5 years ago: only "no caso de não ter sido
liquidado encargo de mais-valia e na medida deste". Source: Lei 168/1999 [anexo] art. 23 n.º 2 b)
(vigor 2008-09-05). -/
def excluded23b (ageYears : Nat) (liquidated : Bool) (gain charge : Int) : Int :=
  if ageYears < 5 ∧ liquidated = false then min gain charge else 0

theorem excluded23b_le (a : Nat) (l : Bool) (g c : Int) (hg : 0 ≤ g) (hc : 0 ≤ c) :
    0 ≤ excluded23b a l g c ∧ excluded23b a l g c ≤ g := by
  unfold excluded23b; split <;> omega

/-- "actualizado … de acordo com a evolução do índice de preços no consumidor". Exact rational
update `v·I1/I0` represented by its numerator over `I0`.
Source: Lei 168/1999 [anexo] art. 24 n.º 1 (vigor 1900-01-01). -/
def upd24num (v I1 : Int) : Int := v * I1

/-- "automaticamente actualizado no caso de agravamento do índice": only upwards.
Source: Lei 168/1999 [anexo] art. 68 n.º 3 (vigor 1900-01-01). -/
def ratchet68num (v I0 I1 : Int) : Int := v * max I0 I1

/-- FINDING: art. 24 follows a falling index below the nominal value. -/
theorem upd24_deflation (v I0 I1 : Int) (hv : 0 < v) (hI : I1 < I0) : upd24num v I1 < v * I0 := by
  unfold upd24num
  have := Int.mul_lt_mul_of_pos_left hI hv
  omega

theorem ratchet68_ge (v I0 I1 : Int) (hv : 0 ≤ v) : v * I0 ≤ ratchet68num v I0 I1 :=
  Int.mul_le_mul_of_nonneg_left (by omega) hv

theorem ratchet68_eq_upd24_iff (v I0 I1 : Int) (hv : 0 < v) :
    ratchet68num v I0 I1 = upd24num v I1 ↔ I0 ≤ I1 := by
  unfold ratchet68num upd24num
  constructor
  · intro h
    have := Int.eq_of_mul_eq_mul_left (by omega) h
    omega
  · intro h; rw [show max I0 I1 = I1 by omega]

/-- Update rounded down to whole cents. -/
def updC (v I0 I1 : Int) : Int := v * I1 / I0

/-- FINDING: art. 24 n.º 3 extends the update to the payment date; rounding to cents at the date of
the final decision and updating again gives a different amount than one update over the whole
period (indices 1000 → 1003 → 1007, 999 cents). -/
theorem upd_rounding_path : updC (updC 999 1000 1003) 1003 1007 ≠ updC 999 1000 1007 := by decide

/-- Update rounded half-up to whole cents (for positive amounts and indices). -/
def updR (v I0 I1 : Int) : Int := (2 * v * I1 + I0) / (2 * I0)

/-- FINDING: the path dependence also holds with round-half-up (100 cents, indices 1000 → 1005 →
1010: 102 vs 101 cents). -/
theorem upd_rounding_path_nearest :
    updR (updR 100 1000 1005) 1005 1010 = 102 ∧ updR 100 1000 1010 = 101 := by decide

/-! ## 5. Arbitral decision (art. 49 n.º 2) and value of the cause (art. 38 n.º 2) -/

/-- "não se obtendo uma decisão arbitral por unanimidade ou maioria, vale como tal a média aritmética
dos laudos que mais se aproximarem ou o laudo intermédio, se as diferenças entre ele e cada um dos
restantes forem iguais". Laudos sorted `a ≤ b ≤ c`; result doubled (exact).
Source: Lei 168/1999 [anexo] art. 49 n.º 2 (vigor 1900-01-01). -/
def laudo2 (a b c : Int) : Int :=
  if b - a < c - b then a + b else if c - b < b - a then b + c else 2 * b

theorem laudo_bounds (a b c : Int) (h1 : a ≤ b) (h2 : b ≤ c) :
    2 * a ≤ laudo2 a b c ∧ laudo2 a b c ≤ 2 * c := by
  unfold laudo2; split <;> (try split) <;> omega

/-- FINDING: when two laudos coincide (a majority), the fallback gives that same value — the rule is
consistent with the majority rule. -/
theorem laudo_majority (a b c : Int) (h1 : a ≤ b) (h2 : b ≤ c) (h : a = b ∨ b = c) :
    laudo2 a b c = 2 * b := by
  unfold laudo2; split <;> (try split) <;> omega

/-- FINDING: distance from the median laudo ≤ half of the smaller gap. -/
theorem laudo_near_median (a b c : Int) (h1 : a ≤ b) (h2 : b ≤ c) :
    laudo2 a b c - 2 * b ≤ c - b ∧ 2 * b - laudo2 a b c ≤ b - a ∧
    laudo2 a b c - 2 * b ≤ b - a ∧ 2 * b - laudo2 a b c ≤ c - b := by
  unfold laudo2; split <;> (try split) <;> omega

/-- FINDING: discontinuity at ties: with gaps d = d the award is b; raising the top laudo by one
cent moves the award to b − d/2, for every b and every gap d > 0. -/
theorem laudo_jump (b d : Int) (_hd : 0 < d) :
    laudo2 (b - d) b (b + d) = 2 * b ∧ laudo2 (b - d) b (b + d + 1) = 2 * b - d := by
  unfold laudo2; constructor <;> split <;> (try split) <;> omega

theorem laudo_reflect (a b c : Int) : laudo2 (-c) (-b) (-a) = - laudo2 a b c := by
  unfold laudo2
  rw [show -b - -c = c - b by omega, show -a - -b = b - a by omega]
  by_cases h1 : b - a < c - b <;> by_cases h2 : c - b < b - a <;>
    simp only [h1, h2, if_true, if_false] <;> omega

theorem laudo_translate (a b c t : Int) : laudo2 (a + t) (b + t) (c + t) = laudo2 a b c + 2 * t := by
  unfold laudo2
  rw [show b + t - (a + t) = b - a by omega, show c + t - (b + t) = c - b by omega]
  by_cases h1 : b - a < c - b <;> by_cases h2 : c - b < b - a <;>
    simp only [h1, h2, if_true, if_false] <;> omega

/-- "corresponde ao maior dos seguintes: a) Decréscimo da indemnização pedida no recurso da entidade
expropriante ou acréscimo global das indemnizações pedidas nos recursos do expropriado …; b) Diferença
entre os valores … do recurso da entidade expropriante e o valor global … pedidas pelo expropriado".
`A` arbitral award, `E` what the expropriante asks, `X` what the expropriados ask (a party that does
not appeal is taken to stand on `A`). Source: Lei 168/1999 [anexo] art. 38 n.º 2 (vigor 1900-01-01). -/
def valor38 (A E X : Int) : Int := max (max (A - E) (X - A)) (X - E)

/-- FINDING: the value of the cause is always the spread X − E; alínea a) never prevails. -/
theorem valor38_collapses (A E X : Int) (h1 : E ≤ A) (h2 : A ≤ X) : valor38 A E X = X - E := by
  unfold valor38; omega

theorem valor38_single (A E X : Int) (h1 : E ≤ A) (h2 : A ≤ X) (h : E = A ∨ X = A) :
    valor38 A E X = max (A - E) (X - A) := by
  unfold valor38; omega

/-! ## 6. Experts (art. 62 n.º 1) -/

/-- "prevalecendo, na falta de acordo, a vontade da maioria, se desta fizer parte o proprietário
expropriado; faltando a designação válida de algum perito, devolve-se a nomeação ao tribunal".
`o` is the owner's nominee, `others` the other interessados' nominees; `none` = to the court.
Source: Lei 168/1999 [anexo] art. 62 n.º 1 b) (vigor 1900-01-01). -/
def peritoChoice (o : Nat) (others : List Nat) : Option Nat :=
  if 2 * (o :: others).count o > others.length + 1 then some o else none

theorem count_two_le (o w : Nat) (l : List Nat) (h : o ≠ w) : l.count o + l.count w ≤ l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.count_cons, List.length_cons, beq_iff_eq]
    by_cases hx : x = o
    · subst hx; simp [h]; omega
    · by_cases hw : x = w
      · subst hw; simp [hx]; omega
      · simp [hx, hw]; omega

/-- FINDING: if any nominee other than the owner's has a strict majority, the nomination goes to the
court: the other interessados can block but never impose an expert on the owner. -/
theorem perito_owner_veto (o w : Nat) (others : List Nat) (hw : w ≠ o)
    (hmaj : 2 * (o :: others).count w > others.length + 1) : peritoChoice o others = none := by
  unfold peritoChoice
  have := count_two_le o w (o :: others) (Ne.symm hw)
  simp only [List.length_cons] at this
  rw [if_neg (by omega)]

theorem perito_two_split (o w : Nat) (hw : w ≠ o) : peritoChoice o [w] = none := by
  unfold peritoChoice; simp [hw]

/-- "A avaliação é efectuada por cinco peritos … Cada parte designa um perito e os três restantes
são nomeados pelo tribunal". Source: Lei 168/1999 [anexo] art. 62 n.º 1 a) (vigor 1900-01-01). -/
def courtExperts : Nat := 3
def totalExperts : Nat := 5

/-! ## 7. Arbitral chain vs the 18-month caducity (arts. 13, 45–51) -/

/-- "a declaração de utilidade pública caduca se não for promovida a constituição da arbitragem no
prazo de um ano ou se o processo de expropriação não for remetido ao tribunal competente no prazo de
18 meses … a contar da data da publicação". Source: Lei 168/1999 [anexo] art. 13 n.º 3 (vigor 1900-01-01). -/
def promoteBy (pub : Date) : Date := addMonths pub 12
def remitBy (pub : Date) : Date := addMonths pub 18

/-- Source: Lei 168/1999 [anexo] art. 45 n.º 4 "O despacho de designação dos árbitros é proferido no
prazo de cinco dias" (vigor 1900-01-01). -/
def d45 : Nat := 5
/-- Source: Lei 168/1999 [anexo] art. 47 n.º 1 "No prazo de 10 dias a contar da sua recepção, a
entidade expropriante notifica" (vigor 1900-01-01). -/
def d47 : Nat := 10
/-- Source: Lei 168/1999 [anexo] art. 47 n.º 1 b) "Por edital, com dilação de oito dias" (vigor 1900-01-01). -/
def d47dil : Nat := 8
/-- Source: Lei 168/1999 [anexo] art. 48 "No prazo de 15 dias a contar da notificação podem as partes
apresentar … os quesitos" (vigor 1900-01-01). -/
def d48 : Nat := 15
/-- Source: Lei 168/1999 [anexo] art. 49 n.ºs 4–5 "no prazo máximo de 30 dias … pode ser prorrogado
até 60 dias" (vigor 1900-01-01). -/
def d49 : Nat := 30
def d49ext : Nat := 60
/-- Source: Lei 168/1999 [anexo] art. 51 n.º 1 "remete o processo … no prazo de 30 dias, a contar do
recebimento da decisão arbitral" (vigor 1900-01-01). -/
def d51 : Nat := 30

def arbChainMax : Nat := d45 + d47 + d47dil + d48 + d49ext + d51

theorem arbChainMax_eq : arbChainMax = 128 := by decide

/-- FINDING: all deadlines met, arbitration promoted on the last allowed day, edital notification and
extended decision: the process reaches court on 2027-03-05, after the 18-month limit 2027-03-01.
Modelling choices: promotion = the request of art. 45 n.º 3 (no internal delay before it), every
link counted in working days under art. 98 n.º 1 (including the 5-day despacho of the Relação
president), no postal/receipt delays, and the 49 n.º 5 extension read as a 60-day total. -/
theorem arb_chain_overflow :
    (remitBy ⟨2025, 9, 1⟩).toDays < bdAdd (promoteBy ⟨2025, 9, 1⟩).toDays arbChainMax ∧
    remitBy ⟨2025, 9, 1⟩ = ⟨2027, 3, 1⟩ ∧
    ofDays (bdAdd (promoteBy ⟨2025, 9, 1⟩).toDays arbChainMax) = ⟨2027, 3, 5⟩ := by
  decide +kernel

/-- Without the edital dilação (120 working days) the same case fits. -/
theorem arb_chain_120_fits :
    bdAdd (promoteBy ⟨2025, 9, 1⟩).toDays (arbChainMax - d47dil) ≤ (remitBy ⟨2025, 9, 1⟩).toDays := by
  decide +kernel

/-- In calendar days the 128-day chain fits after any promotion date, for every publication date of
the leap cycle 2024–2027 (6 months ≥ 181 days > 128). -/
theorem arb_chain_fits_calendar : (List.range 1461).all (fun i =>
    let t := ofDays (Date.toDays ⟨2024, 1, 1⟩ + i)
    (promoteBy t).toDays + 181 ≤ (remitBy t).toDays) = true := by
  decide +kernel

/-- "com o limite máximo de seis anos" (zones); caducity "a contar do termo fixado para a aquisição
da respectiva zona ou lanço". Source: Lei 168/1999 [anexo] art. 4 n.ºs 2, 5 (vigor 1900-01-01). -/
def zoneLastTerm (dup : Date) : Date := addMonths dup 72

/-- FINDING: for every DUP date and every zone term within the 6-year limit, the remittance deadline
of that zone is at most 90 months after the DUP. -/
theorem zone_remit_le_90m (dup T : Date) (_hd : 1 ≤ dup.m ∧ dup.m ≤ 12 ∧ dup.d ≤ 31)
    (hT : 1 ≤ T.m ∧ T.m ≤ 12 ∧ T.d ≤ 31) (h : T.key ≤ (zoneLastTerm dup).key) :
    (addMonths T 18).key ≤ (addMonths dup 90).key := by
  have h1 := addMonths_mono T (zoneLastTerm dup) 18 hT (addMonths_shape dup 72) h
  have h2 : (addMonths (addMonths dup 72) 18).key ≤ (addMonths dup 90).key :=
    addMonths_chain_key dup 72 18
  unfold zoneLastTerm at h1; omega

/-- "pode ser renovada … no prazo máximo de um ano, a contar do termo dos prazos fixados no n.º 3".
Only the 18-month (remittance) branch is modelled; the 1-year (promotion) branch ends earlier.
Source: Lei 168/1999 [anexo] art. 13 n.º 5 (vigor 1900-01-01). -/
def renewBy (pub : Date) : Date := addMonths (remitBy pub) 12

theorem renew_le_30m (pub : Date) : (renewBy pub).key ≤ (addMonths pub 30).key :=
  addMonths_chain_key pub 18 12

/-! ## 8. Vistoria and urgent possession (arts. 20–22) -/

/-- Art. 21, from the vistoria to possession: report 15 days extendable to 30 (n.ºs 5–6),
notification 5 (n.º 7), reclamação 5 (n.º 7), complementary report 5 (n.º 8). The 2-day escusa
(n.º 2) and the 5-working-day notice (n.º 1) precede the vistoria and are not included.
Source: Lei 168/1999 [anexo] art. 21 n.ºs 5–8 (vigor 1900-01-01). -/
def vistoriaToPossession (extended : Bool) : Nat := (if extended then 30 else 15) + 5 + 5 + 5

theorem vistoria_chain (e : Bool) : 30 ≤ vistoriaToPossession e ∧ vistoriaToPossession e ≤ 45 := by
  cases e <;> decide

/-- "devendo o mesmo ser efectuado no prazo de 10 dias, contados nos termos do artigo 279.º do
Código Civil, a partir da data da investidura". Source: Lei 168/1999 [anexo] art. 20 n.º 6 a)
(vigor 2008-09-05). Calendar days (CC 279), not working days. -/
def urgentDepositBy (possession : Nat) : Nat := possession + 10

/-- The CC-279 10-day deposit is never later than a CPA 10-working-day period would be. -/
theorem urgentDeposit_le_cpa (n : Nat) : urgentDepositBy n ≤ bdAdd n 10 := bdAdd_ge n 10

/-! ## 9. Judicial appeal (arts. 52, 60, 61, 64, 65) -/

/-- Art. 64 n.ºs 1–2: each party alleges in 20 days, sequentially ("corre a partir do termo do prazo
para alegação do recorrente"); `k` sequential slots. Art. 65: decision "no prazo máximo de 30 dias a
contar do termo fixado para as alegações das partes".
Source: Lei 168/1999 [anexo] arts. 64 n.ºs 1–3, 65 (vigor 1900-01-01). -/
def lastAllegation (k : Nat) : Nat := 20 * k
def decisionFirstTerm (_k : Nat) : Nat := 20 + 30
def decisionLastTerm (k : Nat) : Nat := 20 * k + 30

/-- FINDING: the "first term" reading puts the decision deadline before the end of the last
allegation period iff there are ≥ 3 sequential slots (both parties principal appellants, n.º 3, plus
a recorrido); the "last term" reading always leaves 30 days. -/
theorem art65_reading_last_coherent (k : Nat) (hk : 1 ≤ k) :
    (decisionFirstTerm k < lastAllegation k ↔ 3 ≤ k) ∧ lastAllegation k + 30 = decisionLastTerm k := by
  unfold decisionFirstTerm lastAllegation decisionLastTerm; omega

/-- Judicial phase upper bound from adjudication: 10 (51 n.º 5) + 20 (52 n.º 1) + 20 + 20 (60 n.º 1,
subordinate) + 30 (61 n.º 2) + 20k + 30 (64–65), excluding the judge's untimed acts (art. 59).
Source: Lei 168/1999 [anexo] arts. 51 n.º 5, 52 n.º 1, 60 n.º 1, 61 n.º 2 (vigor 1900-01-01). -/
def judicialMax (k : Nat) : Nat := 10 + 20 + 20 + 20 + 30 + decisionLastTerm k

theorem judicialMax_mono (k k' : Nat) (h : k ≤ k') : judicialMax k ≤ judicialMax k' := by
  unfold judicialMax decisionLastTerm; omega

/-! ## 10. Interest and payment (arts. 51, 67, 70–73) -/

/-- "Os juros moratórios incidem sobre o montante definitivo da indemnização ou sobre o montante dos
depósitos … e a taxa respectiva é a fixada nos termos do artigo 559.º do Código Civil" (legal rate
`r` in milli-percent per year, a parameter: CC 559 n.º 1 "fixados em portaria").
Source: Lei 168/1999 [anexo] art. 70 n.º 2 (vigor 1900-01-01); DL 47344/1966 [anexo] art. 559 n.º 1.
Unit: cents·milli-percent·day (divide by 100000·365). Modelling choice: `t` below is the elapsed
time in the same unit in which the 30-day deadline is counted, and interest accrues per such unit;
under art. 98 n.º 1 that deadline runs in working days, whereas interest accrues per calendar day,
so `late51` is exact only if both are measured in the same days. -/
def interest (amount r days : Int) : Int := amount * r * days

/-- Art. 51 n.º 1: interest for the remittance delay beyond 30 days.
Source: Lei 168/1999 [anexo] art. 51 n.º 1 "se não for respeitado o prazo fixado, … deposita, também,
juros moratórios correspondentes ao período de atraso" (vigor 1900-01-01). -/
def late51 (amount r : Int) (t : Nat) : Int := interest amount r (t - 30 : Nat)

theorem late51_zero_iff (amount r : Int) (t : Nat) (ha : 0 < amount) (hr : 0 < r) :
    late51 amount r t = 0 ↔ t ≤ 30 := by
  unfold late51 interest
  have hpos : 0 < amount * r := Int.mul_pos ha hr
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with h1 | h1
    · omega
    · omega
  · intro h; rw [show t - 30 = 0 by omega]; simp

/-- FINDING: linear growth, no cliff: each extra day of delay adds exactly amount·r. -/
theorem interest_linear (amount r : Int) (t : Nat) (ht : 30 ≤ t) :
    late51 amount r (t + 1) - late51 amount r t = amount * r := by
  unfold late51 interest
  rw [show t + 1 - 30 = (t - 30) + 1 by omega]
  push_cast; grind

/-- "O pagamento acordado em prestações é efectuado dentro do prazo máximo de três anos".
Source: Lei 168/1999 [anexo] art. 67 n.º 5 (vigor 1900-01-01). -/
def lastInstalmentBy (agreement : Date) : Date := addMonths agreement 36

/-- "decorridos 60 dias sobre a data prevista para o pagamento de qualquer prestação … o expropriado
pode requerer as providências". Source: Lei 168/1999 [anexo] art. 73 n.º 2 (vigor 1900-01-01). -/
def enforceFrom (dueDay : Nat) : Nat := dueDay + 60

/-- Art. 71 n.º 1 deposit 10 days; art. 72 n.º 1 impugnation 30 days; n.º 2 response 10; n.º 3
complementary deposit 10 after the judge's decision (`J` days, untimed).
Source: Lei 168/1999 [anexo] arts. 71 n.º 1, 72 n.ºs 1–3 (vigor 1900-01-01). -/
def paymentChain (J : Nat) : Nat := 10 + 30 + 10 + J + 10

theorem paymentChain_mono (J J' : Nat) (h : J ≤ J') : paymentChain J ≤ paymentChain J' := by
  unfold paymentChain; omega

theorem enforce_after_last (agreement : Date) (due : Nat)
    (h : due ≤ (lastInstalmentBy agreement).toDays) :
    enforceFrom due ≤ (lastInstalmentBy agreement).toDays + 60 := by
  unfold enforceFrom; omega

/-! ## 11. Reversion (art. 5, 74–77) -/

/-- "Se no prazo de dois anos, após a data de adjudicação, os bens expropriados não forem aplicados
ao fim". Source: Lei 168/1999 [anexo] art. 5 n.º 1 a) (vigor 1900-01-01). -/
def nonUseFact (adj : Date) : Date := addMonths adj 24

/-- "Quando tenham decorrido 20 anos sobre a data da adjudicação".
Source: Lei 168/1999 [anexo] art. 5 n.º 4 a) (vigor 1900-01-01). -/
def extinction (adj : Date) : Date := addMonths adj 240

/-- "A reversão deve ser requerida no prazo de três anos a contar da ocorrência do facto".
Source: Lei 168/1999 [anexo] art. 5 n.º 5 (vigor 1900-01-01). -/
def requestBy (fact : Date) : Date := addMonths fact 36

theorem addMonths_years_key (t : Date) (k : Nat) (h : 1 ≤ t.m ∧ t.m ≤ 12) :
    (addMonths t (12 * k)).y = t.y + k ∧ (addMonths t (12 * k)).m = t.m := by
  simp only [addMonths]; omega

/-- FINDING: the request window of the 2-year non-use reversion closes (≤ 5 years) long before the
20-year extinction, for every adjudication date. -/
theorem rev_a_within_20y (adj : Date) (h : 1 ≤ adj.m ∧ adj.m ≤ 12) :
    (requestBy (nonUseFact adj)).key < (extinction adj).key := by
  have h1 : (addMonths (addMonths adj 24) 36).key ≤ (addMonths adj 60).key :=
    addMonths_chain_key adj 24 36
  have h2 : (addMonths adj 60).y = adj.y + 5 ∧ (addMonths adj 60).m = adj.m :=
    addMonths_years_key adj 5 h
  have h3 : (addMonths adj 240).y = adj.y + 20 ∧ (addMonths adj 240).m = adj.m :=
    addMonths_years_key adj 20 h
  have h5 : (addMonths adj 60).d ≤ 31 := (addMonths_shape adj 60).2.2
  simp only [requestBy, nonUseFact, extinction]
  simp only [key] at *
  omega

/-- FINDING: a reversion fact at most 17 years after adjudication keeps its full 3-year window. -/
theorem rev_window_full (adj fact : Date) (_ha : 1 ≤ adj.m ∧ adj.m ≤ 12 ∧ adj.d ≤ 31)
    (hf : 1 ≤ fact.m ∧ fact.m ≤ 12 ∧ fact.d ≤ 31) (h : fact.key ≤ (addMonths adj 204).key) :
    (requestBy fact).key ≤ (extinction adj).key := by
  have h1 := addMonths_mono fact (addMonths adj 204) 36 hf (addMonths_shape adj 204) h
  have h2 : (addMonths (addMonths adj 204) 36).key ≤ (addMonths adj 240).key :=
    addMonths_chain_key adj 204 36
  unfold requestBy extinction; omega

/-- Later facts are truncated by the 20-year extinction (n.º 4 a)), e.g. a fact 18 years after. -/
theorem rev_truncated_witness :
    (extinction ⟨2000, 6, 15⟩).key < (requestBy ⟨2018, 6, 15⟩).key := by decide

/-- CC 279 c) quirk: a fact on 29 Feb, one day after the 17-year mark, still keeps its whole
window (both ends clamp to 28 Feb). -/
theorem rev_feb29_quirk :
    (addMonths ⟨2023, 2, 28⟩ 204).key < (⟨2040, 2, 29⟩ : Date).key ∧
    requestBy ⟨2040, 2, 29⟩ = extinction ⟨2023, 2, 28⟩ := by decide

/-- "Cessa o disposto no n.º 2 anterior se os trabalhos forem suspensos … por prazo superior a dois
anos, contando-se o prazo a que se refere o n.º 5 anterior a partir do final daquele".
Source: Lei 168/1999 [anexo] art. 5 n.º 9 (vigor 1900-01-01). -/
-- Modelling choice: "a partir do final daquele" is read as the end of the two-year period (the
-- suspension start + 2 years). Read as the end of the suspension itself (of unbounded length),
-- `rev_suspension_shift` would not hold.
def requestBySuspended (suspStart : Date) : Date := addMonths (addMonths suspStart 24) 36

/-- FINDING (under the reading of `requestBySuspended`): the suspension window ends no later than
5 years after the suspension began. -/
theorem rev_suspension_shift (s : Date) : (requestBySuspended s).key ≤ (addMonths s 60).key :=
  addMonths_chain_key s 24 36

/-- Art. 74 n.º 4: silence 90 days, then action within one year; art. 76-A n.º 5: agreement within 90
days; art. 77 n.º 1: adjudication request within 120 days of the authorization.
Source: Lei 168/1999 [anexo] art. 74 n.º 4 (vigor 2003-02-20); art. 76-A n.º 5, art. 77 n.º 1
(vigor 2008-09-05). -/
def agreeBy (notif : Nat) : Nat := notif + 90
def adjudicationBy (notif : Nat) : Nat := notif + 120

theorem reversion_agreement_leaves_30 (n : Nat) : adjudicationBy n - agreeBy n = 30 := by
  unfold adjudicationBy agreeBy; omega

/-! ## 12. Pre-emption (art. 92 n.º 2), requisition (arts. 80, 84), fines (art. 42 n.º 4) -/

/-- "a não aceitação do preço convencionado só é possível quando o valor do terreno … seja inferior
àquele em, pelo menos, 20%". Reading A: 20 % of the price; reading B: price ≥ 120 % of value.
Source: Lei 168/1999 [anexo] art. 92 n.º 2 (vigor 1900-01-01). -/
def pre92A (v p : Int) : Prop := 100 * v ≤ 80 * p
def pre92B (v p : Int) : Prop := 120 * v ≤ 100 * p

theorem pre92_A_implies_B (v p : Int) (hv : 0 ≤ v) (h : pre92A v p) : pre92B v p := by
  unfold pre92A pre92B at *; omega

theorem pre92_readings_differ : pre92B 82 100 ∧ ¬ pre92A 82 100 := by
  unfold pre92A pre92B; decide

/-- "O pagamento da indemnização tem lugar no prazo mínimo de 60 dias após a publicação".
Source: Lei 168/1999 [anexo] art. 84 n.º 6 (vigor 1900-01-01). -/
def req84literal (t : Nat) : Prop := 60 ≤ t
def req84maximum (t : Nat) : Prop := t ≤ 60

/-- FINDING: literal ("minimum") and corrected ("maximum") readings agree only on day 60; the literal
one forbids any payment before day 60 after publication. -/
theorem req84_literal_excludes_early (t : Nat) :
    (req84literal t ∧ req84maximum t ↔ t = 60) ∧ (t < 60 → ¬ req84literal t) := by
  unfold req84literal req84maximum; omega

/-- "a requisição, interpolada ou sucessiva, de um mesmo imóvel não pode exceder o período de um
ano". Two periods `[s1,e1)`, `[s2,e2)` (day numbers, disjoint, `e1 ≤ s2`).
Source: Lei 168/1999 [anexo] art. 80 n.º 2 (vigor 1900-01-01). -/
def req80span (s1 e2 Y : Nat) : Prop := e2 - s1 ≤ Y
def req80cumul (s1 e1 s2 e2 Y : Nat) : Prop := (e1 - s1) + (e2 - s2) ≤ Y

/-- The span reading implies the cumulative reading, not conversely (so "interpolada" only has
content under the cumulative reading). -/
theorem req80_span_implies_cumul (s1 e1 s2 e2 Y : Nat) (h1 : s1 ≤ e1) (h2 : e1 ≤ s2) (h3 : s2 ≤ e2)
    (h : req80span s1 e2 Y) : req80cumul s1 e1 s2 e2 Y := by
  unfold req80span req80cumul at *; omega

theorem req80_cumul_not_span : req80cumul 0 100 1000 1100 365 ∧ ¬ req80span 0 1100 365 := by
  unfold req80cumul req80span; decide

/-- "fixa prazo … não superior a 30 dias, sob pena de multa até 10 unidades de conta" (UC parameter).
Source: Lei 168/1999 [anexo] art. 42 n.º 4 (vigor 1900-01-01). -/
def fine42max (uc : Int) : Int := 10 * uc

theorem fine42_mono (uc uc' : Int) (h : uc ≤ uc') : fine42max uc ≤ fine42max uc' := by
  unfold fine42max; omega

/-! ## 13. Cross-references -/

/-- Number of n.ºs per article and revoked n.ºs, from the DB text.
Source: Lei 168/1999 [anexo] arts. 14 (vigor 2026-08-09), 21 (vigor 1900-01-01), 23 (vigor 2008-09-05). -/
def numCount : Nat → Nat
  | 14 => 8 | 21 => 9 | 23 => 7 | _ => 0

def revokedNo : List (Nat × Nat) := [(23, 4)]

/-- Topic of a cited n.º, as far as needed: art. 14 n.º 2 concerns the municipal assembly, n.º 7 the
companies. -/
def mentionsCompanies : Nat × Nat → Bool
  | (14, 7) => true | _ => false

/-- A reference: (citing art, citing n.º, cited art, cited n.º, says "anterior", needs "empresas"). -/
structure XRef where
  fa : Nat
  fn : Nat
  ta : Nat
  tn : Nat
  anterior : Bool
  companies : Bool
  deriving DecidableEq, Repr

/-- Checked references. Source: Lei 168/1999 [anexo] art. 17 n.º 6, art. 21 n.º 4 d)–e),
art. 49 n.ºs 3, 6, art. 13 n.º 7 (vigor 1900-01-01). -/
def xrefs : List XRef :=
  [⟨17, 6, 14, 2, false, true⟩,   -- "empresas requerentes a que se refere o n.º 2 do artigo 14.º"
   ⟨21, 4, 21, 8, true, false⟩,   -- d) "nos termos do n.º 8 anterior"
   ⟨21, 4, 21, 10, true, false⟩,  -- e) "quesitos referidos no n.º 10 anterior"
   ⟨49, 3, 23, 4, false, false⟩,  -- "conformidade com o disposto no n.º 4 do artigo 23.º"
   ⟨49, 6, 21, 3, false, false⟩,  -- "É aplicável o disposto no n.º 3 do artigo 21.º"
   ⟨13, 7, 5, 3, false, false⟩]   -- "obra contínua, nos termos do n.º 3 do artigo 5.º"

def numCount' (a : Nat) : Nat := if a = 5 then 9 else numCount a

def broken (r : XRef) : Bool :=
  r.tn > numCount' r.ta || revokedNo.contains (r.ta, r.tn) ||
  (r.anterior && !(r.ta == r.fa && r.tn < r.fn)) ||
  (r.companies && !mentionsCompanies (r.ta, r.tn))

/-- FINDING: exactly four of the checked references are broken (17 n.º 6, 21 n.º 4 d), 21 n.º 4 e),
49 n.º 3). -/
theorem xref_dangling :
    (xrefs.filter broken).map (fun r => (r.fa, r.fn, r.ta, r.tn)) =
      [(17, 6, 14, 2), (21, 4, 21, 8), (21, 4, 21, 10), (49, 3, 23, 4)] := by decide

end Law.Urbanismo.Expropriacoes
