import Law.Common

/-!
# Estatuto dos Benefícios Fiscais — the substantive benefits (DL 215/1989, anexo)

`Law/EBF/Sunset.lean` handles only the art. 3.º sunset clock; this module formalizes the *content*
of the benefits themselves. All statutory text is from `data/dre.sqlite3`, act key `DL 215/1989`,
ctx `anexo` (the EBF as republished, consolidated text with the latest `vigor` of each article).

Units (see `Law.Common`): money in integer **cents**; rates in **milli-percent** (1 % = 1000,
so 140 % = 140000, 6/1000 = 600, 8/1000 = 800). A product `rate × cents` is money in units of
10⁻⁵ cent ("scaled"); we compare scaled quantities directly and never round (the EBF never says
how to round). Thresholds such as "1 % do volume de vendas" are represented by their *nominal* euro
value `L` (cents), a universally quantified parameter.

## (1) What is formalized (articles, with the defs that carry their Source lines)
* **Mecenato** (Cap. X): art. 61.º n.º 3 a) (`art61_regalias_ok`); art. 62.º n.ºs 1–8 and 12
  (`art62_2_A`/`art62_2_B`/`art62_2_max`, `art62_4`, `art62_5`, `art62_7`, `Carteira`,
  `art62_12_ok`); art. 62.º-A n.ºs 2–4 (`art62A`); art. 62.º-B n.ºs 14–16 (`art62B`); art. 63.º
  (`art63_total`); art. 65.º n.ºs 1–2 (`art65`); art. 19.º-A (`art19A`); the two readings of every
  "até ao limite de x ‰ … em valor correspondente a y %" clause (`capNom`, `capMaj`).
* **Social / savings**: art. 16.º n.º 5 (`art16_21_ded`), 17.º n.º 1 (`art17_cap`), 18.º n.ºs 2–3
  (`art18_exempt`, `clawback10`), 19.º-B (`art19B_qualifies`, `art19B_extra`), 20.º (`art20_exempt`),
  21.º n.ºs 2–5 (`art21_cap`, `art21_ded`, `art21_tax3b5`, `art21_tax5`), 25.º (`art25_factor`,
  `art25_factorIncl`), 26.º n.º 2 (`art26_tax`).
* **Investment vehicles / non-residents**: art. 22.º-A n.ºs 1 d), 3 (`exempt22A_mob`), 23.º n.º 2
  (`ret23`), 24.º n.º 2 (`ret24`), 24.º-A n.ºs 2 and 4 (`art24A_excl`, `art24A_TGISreduction`),
  27.º n.ºs 1–3 (`art27_isento`), 59.º-G n.º 2 (`ret59G`).
* **Business incentives**: art. 32.º-E n.ºs 1, 4, 5 (`art32E_net`), 41.º-B n.ºs 1, 6 (`irc41B`),
  43.º n.º 1 a)–d) (`irc43a`), 43.º-A n.ºs 1–4, 9 (`art43A_elig`, `art43A_ded`, `art43A_total`),
  43.º-B n.º 1 (`art43B_ded`), 43.º-D n.ºs 1, 3–5 (`art43D_*`), 59.º-B n.ºs 1, 3 (`art59B`),
  59.º-C (`art59C`), 59.º-D n.ºs 1, 12–13 (`art59D_*`).
* **Real estate**: art. 44.º-A n.ºs 1, 6 (`art44A_imi`), 45.º n.ºs 1 b), 2 a), 8 (`art45_conservacao`,
  `lapseLit`, `lapseCoh`), 45.º-A n.ºs 1 a), 2 a) (`art45A_ph_ok`), 46.º n.ºs 1, 5, 7
  (`art46_eligible`, `art46_years`), 48.º n.º 1 (`art48_eligible`), 71.º n.ºs 4, 23 a)
  (`art71_ded`, `art71_reab`).
* **Individuals, other**: art. 39.º-A n.º 2 (`art39A_exempt`), 43.º-C n.ºs 1, 5 (`art43C_*`),
  58.º-A n.ºs 2, 7 (`art58A_year`), 59.º-G n.ºs 11–12, 14 (`art59G_half`), 74.º (`art74_ded`).

## (2) FINDINGS (all proved below)
* **Cap on the gift or on the majorated cost?** (`capMaj_le_capNom`, `capNom_mono`, `capMaj_mono`,
  `cap_readings_agree_iff_150`, `cap_readings_gap_bound`). Every "até ao limite de 1 % … em valor
  correspondente a 150 %" clause has two readings: cap the nominal gift then majorate (N) or cap the
  majorated cost (M). M ≤ N always, both are monotone, and for 150 % they agree iff `3·d ≤ 2·L`;
  the gap is at most `(rate − 100 %)·L`. Art. 62.º n.º 12 caps "os donativos" (nominal), and
  art. 59.º-D n.º 13 caps "a majoração" explicitly, so the EBF's own wording favours N.
* **Art. 62.º n.º 2 — the multi-year contract lowers the rate** (`art62_2_B_contract_penalty`,
  `plurianual_bonus_elsewhere`, `art62_2_max_monotone`, `art62_2_A_ignores_contract`): everywhere
  else in Cap. X a contrato plurianual adds exactly +10 pp (62.º n.º 7, 62.º-A n.º 4, 62.º-B n.º 16,
  65.º n.º 2); in 62.º n.º 2 the plurianual rate (130 %) is *below* the social rate (140 %). If the
  plurianual clause prevails (reading B), signing a contract for social ends costs 10 pp; the
  first-match reading A never rewards a contract for environmental/sport/education ends (120 %);
  only "the most favourable applicable rate" (max) is monotone in the flags (`art62_2_A_not_monotone`,
  `art62_2_B_not_monotone`).
* **Uncapped heads that become capped when "improved"** (`art62A_contract_penalty_iff`,
  `art62B_contract_penalty_iff`, `art62_5_vs_2_iff`): art. 62.º n.º 12 brings 62.º-A n.º 4 under the
  global 1 % cap, although 62.º-A n.º 2 (public scientific entities, 130 %) is uncapped; so a
  multi-year contract with a State laboratory (140 %) yields a *smaller* deductible cost exactly when
  `13·d > 14·L`. Likewise 62.º-B n.º 16 (150 %, capped) vs n.º 14 (140 %, uncapped) iff `14·d > 15·L`,
  and 62.º n.º 5 (150 %, capped, open to "entidades referidas nos números anteriores", i.e. also the
  State of n.º 1) vs n.º 2 (140 %, uncapped) iff `14·d > 15·L`.
* **The "global" 1 % cap of art. 62.º n.º 12** (`art62_12_subsumes_1pct`, `art62_12_not_6permil`,
  `global_cap_leaks`): it makes the individual 1 % caps of 62.º n.ºs 3 and 5, 62.º-A n.º 3 and
  62.º-B n.ºs 15–16 redundant, but not the 6 ‰ cap of n.º 6; and it does not cover art. 65.º (8 ‰)
  nor art. 19.º-A (8 ‰), so capped donation-like deductions can reach 1 % + 8 ‰ + 8 ‰ of turnover.
* **Art. 63.º n.º 3 carry-forward cliff** (`art63_cliff`, `art63_total_le`): one extra cent of gifts
  above 50 000 € unlocks a carry-forward worth up to 10 % of next year's coleta. The 25 % ceiling of
  `art63_total_le` holds for the n.º 1 heads only: religious gifts (n.º 2, 130 %) reach 32,5 %
  (`art63_n2_exceeds_25`).
* **Art. 17.º n.º 1 age gap** (`art17_gap_iff`, `art17_ge_art21`): "inferior a 35" / "superior a 35"
  leaves a contributor aged exactly 35 with no limit at all (art. 21.º n.º 2 uses "entre os 35 e os
  50"); otherwise the art. 17.º cap is ≥ the art. 21.º cap. `art21_cap_antitone`, `art21_ded_le`.
* **Art. 16.º n.º 5 shared PPR cap** (`art16_21_subadditive`, `art16_21_ge_max`).
* **Art. 18.º n.º 3** (`art18_cap_binds_iff`): the 11 704,70 € cap binds iff payments ≥ 35 114,10 €.
* **Art. 25.º gap at exactly 8 years** (`art25_gap_at_8`, `art25_not_antitone`,
  `art25_incl_antitone`): with strict "após oito anos" a deposit maturing on the 8th anniversary
  counts at 100 % while one day earlier counts 80 % and one day later 40 % (`art25_gap_days`); the
  inclusive reading is antitone.
* **Withholding regimes disagree on the 25 % look-through** (`ret23_vs_22A_iff`, `ret24_eq_ret23`,
  `ret59G_vs_23_iff`): art. 22.º-A n.º 3 c) and 59.º-G n.º 2 b) spare EU/treaty entities > 25 % held
  by residents; arts. 23.º and 24.º n.º 2 b) do not — for non-resident entities the regimes diverge
  exactly on those holders. Art. 59.º-G also names non-resident individuals, which arts. 23.º/24.º
  ("entidades") do not (`ret59G_vs_23_singular`; literal reading, see `ret23`).
* **Art. 27.º** (`art27_mono_rate`, `art27_mono_holding`, `art27_lost_by_resident_ownership`): exemption is
  monotone in the foreign tax rate and in the holding of 2 a) iii), and is lost by a non-EU corporate
  seller once resident ownership exceeds 25 %.
* **Art. 24.º-A table** (`art24A_total`, `art24A_mono`, `art24A_cliff_50`, `art24A_TGIS_iff`): the
  exclusion table is total on [5 %, ∞), monotone, doubles at 50 %, and n.º 4's "dois últimos
  escalões" is exactly "eligible share > 25 %".
* **Art. 19.º-B cliff** (`art19B_cliff`, `art19B_mono`, `art19B_extra_le`).
* **Art. 41.º-B vs CIRC art. 87.º** (`irc41B_saving`, `irc41B_saving_le`, `irc41B_mono`) and
  **art. 43.º a) still beats art. 41.º-B above 112 500 €** (`art43a_beats_41B_iff`) with the current
  17 % general rate (Lei 2/2014 [anexo] art. 87 n.º 1); the non-cumulation clauses (41.º-B n.º 3,
  43.º n.º 8) let the taxpayer choose, so — if art. 43.º is still in force, see (3) — the old
  interiority rate is the better option for taxable profit above 112 500 €.
* **Art. 43.º-A** (`art43A_ten_exceed`, `art43A_cliff`, `art43A_ded_le`, `art43A_total_le`): with the
  "> 10 000 € per company" floor, ten or more eligible subscriptions always exceed the 100 000 € cap.
* **Art. 43.º-D n.º 5 double counting** (`art43D_lit_double_count`, `art43D_coh_conserves`,
  `art43D_readings_agree_iff`): read literally ("a parte que exceda o limite da alínea b)") the
  carry-forward re-deducts amounts already absorbed by the 4 M€ limit of alínea a).
* **Art. 32.º-E claw-back exceeds the benefit** (`art32E_fail_first`, `art32E_fail_second`): failure
  costs +5 % of the costs for a first listing, +55 % if n.º 4 applies to a second listing (n.º 5).
* **Art. 45.º** (`art45_top_blocks`, `art45_five_levels`, `art71_alt_path`): on a 5-level scale a
  building already "bom" can never qualify (needs +2 levels), while art. 71.º n.º 23 a) ii) has an
  alternative path, and its path i) has no "bom" floor (`art71_i_weaker`); **art. 45.º n.º 8 literal "ou"** (`lapseLit_always`, `lapseCoh_compliant`): read
  literally, the n.º 2 c) exemption *always* lapses.
* **Art. 46.º** (`art46_income_cliff`, `art46_years_antitone`); **art. 48.º** (`art48_mono_ias`);
  **art. 71.º n.º 4** (`art71_saturation_iff`); **art. 39.º-A** (`art39A_le`);
  **art. 59.º-D** (`art59D_le`, `art59D_mono`); **art. 74.º** (`art74_mono_deps`).

## (3) Deliberately left out
* Purely qualitative eligibility lists (entity types in 62.º n.º 1/3/6, 62.º-B n.ºs 1–13, 58.º-A
  n.º 1 a)–g)) are booleans supplied by the user; recognition procedures, platforms, deadlines for
  requests (covered by `Law/Prazos`), and the Zona Franca da Madeira (33.º–36.º-A).
* Art. 22.º (OIC taxation) only through 22.º-A; IMT/IMI/IRC rates of other codes are parameters
  (except the 17 % general IRC rate used in `art43a_beats_41B_iff`).
* Art. 65.º refers to "n.os 1 e 3 e … alíneas b), d), e), f) e g) do n.º 6 do artigo 61.º", but
  art. 61.º has only 4 numbers (the reference is to the old numbering, now art. 62.º, whose n.º 6 b)
  is itself revoked); art. 71.º keeps orphan alíneas a)–b) under a revoked n.º 7; art. 44.º-A has an
  unnumbered paragraph between n.ºs 4 and 6. These are recorded, not formalized.
* Art. 43.º (interioridade, vigor 1900-01-01 in the DB, not flagged revoked) is taken as in force;
  if it is in fact superseded, `art43a_beats_41B_iff` is only of historical interest.
-/

namespace Law.EBF.Beneficios

/-! ## 1. Mecenato -/

/-- Reading N: cap the *nominal* gift at `L`, then majorate: `rate · min d L` (10⁻⁵ cent).
Source: DL 215/1989 [anexo] art. 62 n.º 3–5 (vigor 2026-08-18): "até ao limite de 1 % do volume de
vendas ... em valor correspondente a 150 % do respetivo total". -/
def capNom (rate d L : Int) : Int := rate * min d L

/-- Reading M: cap the *majorated* cost at `L` (scaled `100000·L`). Same Source as `capNom`. -/
def capMaj (rate d L : Int) : Int := min (rate * d) (100000 * L)

theorem capMaj_le_capNom (rate d L : Int) (hr : 100000 ≤ rate) (hL : 0 ≤ L) :
    capMaj rate d L ≤ capNom rate d L := by
  unfold capMaj capNom
  by_cases h : d ≤ L
  · rw [Int.min_eq_left h]; exact Int.min_le_left _ _
  · have h' : min d L = L := Int.min_eq_right (by omega)
    rw [h']
    have : 100000 * L ≤ rate * L := Int.mul_le_mul_of_nonneg_right hr hL
    exact Int.le_trans (Int.min_le_right _ _) this

theorem capNom_mono (rate d d' L : Int) (hr : 0 ≤ rate) (h : d ≤ d') :
    capNom rate d L ≤ capNom rate d' L := by
  unfold capNom
  exact Int.mul_le_mul_of_nonneg_left (by omega) hr

theorem capMaj_mono (rate d d' L : Int) (hr : 0 ≤ rate) (h : d ≤ d') :
    capMaj rate d L ≤ capMaj rate d' L := by
  unfold capMaj
  have : rate * d ≤ rate * d' := Int.mul_le_mul_of_nonneg_left h hr
  omega

/-- For the 150 % heads the two readings agree iff the majorated gift fits under the cap. -/
theorem cap_readings_agree_iff_150 (d L : Int) (hL : 0 < L) :
    capMaj 150000 d L = capNom 150000 d L ↔ 3 * d ≤ 2 * L := by
  unfold capMaj capNom; omega

/-- The readings never differ by more than the majoration applied to the cap. -/
theorem cap_readings_gap_bound (rate d L : Int) (hr : 100000 ≤ rate) (hL : 0 ≤ L) :
    capNom rate d L - capMaj rate d L ≤ (rate - 100000) * L := by
  unfold capNom capMaj
  by_cases h : d ≤ L
  · rw [Int.min_eq_left h]
    -- capNom = rate*d; capMaj = min (rate*d) (100000*L)
    have h1 : rate * d ≤ rate * L := Int.mul_le_mul_of_nonneg_left h (by omega)
    have h2 : (rate - 100000) * L = rate * L - 100000 * L := Int.sub_mul _ _ _
    have h3 : 0 ≤ (rate - 100000) * L := Int.mul_nonneg (by omega) hL
    omega
  · have h' : min d L = L := Int.min_eq_right (by omega)
    rw [h']
    have h1 : rate * L ≤ rate * d := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have h2 : (rate - 100000) * L = rate * L - 100000 * L := Int.sub_mul _ _ _
    have h4 : 100000 * L ≤ rate * L := Int.mul_le_mul_of_nonneg_right hr hL
    omega

/-- Purpose flags of a gift to the entities of art. 62.º n.º 1. -/
structure Fim where
  social : Bool
  ambDespEdu : Bool
  plurianual : Bool
  deriving DecidableEq, Repr

/-- Reading A (first match, in the order of the text).
Source: DL 215/1989 [anexo] art. 62 n.º 2 (vigor 2026-08-18): "140 % ... fins de caráter social,
a 120 %, se destinados exclusivamente a fins de caráter ambiental, desportivo e educacional, ou a
130 % ... contratos plurianuais"; n.º 1 "na sua totalidade" (100 %). -/
def art62_2_A (f : Fim) : Int :=
  if f.social then 140000 else if f.ambDespEdu then 120000
  else if f.plurianual then 130000 else 100000

/-- Reading B (the contract clause prevails). Same Source as `art62_2_A`. -/
def art62_2_B (f : Fim) : Int :=
  if f.plurianual then 130000 else if f.social then 140000
  else if f.ambDespEdu then 120000 else 100000

/-- Reading Max (the most favourable applicable rate). Same Source as `art62_2_A`. -/
def art62_2_max (f : Fim) : Int :=
  max (if f.social then 140000 else 100000)
    (max (if f.ambDespEdu then 120000 else 100000) (if f.plurianual then 130000 else 100000))

/-- Letters of art. 62.º n.º 6 still in force (b and i are revoked); `g_creche` = creches,
lactários e jardins-de-infância of alínea g). -/
inductive L6 | a | c | d | e | f | g_creche | g_outro | h
  deriving DecidableEq, Repr

/-- Source: DL 215/1989 [anexo] art. 62 n.º 7 a)–c) (vigor 2026-08-18): "120 % ou, no caso das
alíneas d) e e) ..., 130 %"; "130 % ou ... 140 %, quando atribuídos ao abrigo de contratos
plurianuais"; "140 %, quando atribuídos às creches, lactários e jardins-de-infância". -/
def art62_7 (l : L6) (plur : Bool) : Int :=
  match l with
  | .g_creche => 140000
  | .d | .e => if plur then 140000 else 130000
  | _ => if plur then 130000 else 120000

/-- Source: DL 215/1989 [anexo] art. 62 n.º 4 (vigor 2026-08-18): "130 % do respectivo total ou a
140 % no caso de se destinarem a custear as seguintes medidas". -/
def art62_4 (medida : Bool) : Int := if medida then 140000 else 130000

/-- Source: DL 215/1989 [anexo] art. 62 n.º 5 (vigor 2026-08-18): "até ao limite de 1 % ..., em
valor correspondente a 150 % do respetivo total, os donativos concedidos às entidades referidas nos
números anteriores". -/
def art62_5 : Int := 150000

/-- Public (`publica = true`, n.º 2, uncapped) or private (n.º 3, 1 % cap) scientific beneficiary.
Source: DL 215/1989 [anexo] art. 62-A n.ºs 2–4 (vigor 2026-08-18): "130 %"; "140 % do seu valor
quando atribuídos ao abrigo de contratos plurianuais". -/
def art62A (plur : Bool) : Int := if plur then 140000 else 130000

/-- Source: DL 215/1989 [anexo] art. 62-B n.ºs 14–16 (vigor 2026-08-18): "140 %"; plurianual
"150 %, até ao limite de 1 %". -/
def art62B (plur : Bool) : Int := if plur then 150000 else 140000

/-- Source: DL 215/1989 [anexo] art. 65 n.ºs 1–2 (vigor 1900-01-01): "até ao limite de 8/1000 ...
130 %"; "140 % ... contratos plurianuais". -/
def art65 (plur : Bool) : Int := if plur then 140000 else 130000

/-- Source: DL 215/1989 [anexo] art. 19-A n.º 1 (vigor 2018-08-10): "130 % do respetivo total e até
ao limite de 8/1000 do volume de vendas". -/
def art19A (d L8 : Int) : Int := capNom 130000 d L8

theorem plurianual_bonus_elsewhere :
    (∀ l : L6, l ≠ .g_creche → art62_7 l true = art62_7 l false + 10000) ∧
    art62A true = art62A false + 10000 ∧ art62B true = art62B false + 10000 ∧
    art65 true = art65 false + 10000 := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro l hl; cases l <;> simp_all [art62_7]

/-- Reading B: a contract for social ends lowers the rate from 140 % to 130 %. -/
theorem art62_2_B_contract_penalty :
    art62_2_B ⟨true, false, true⟩ < art62_2_B ⟨true, false, false⟩ := by decide

/-- Reading A: a contract never changes the rate for environmental/sport/education gifts. -/
theorem art62_2_A_ignores_contract :
    art62_2_A ⟨false, true, true⟩ = art62_2_A ⟨false, true, false⟩ ∧
    art62_2_max ⟨false, true, true⟩ > art62_2_A ⟨false, true, true⟩ := by decide

/-- Only the max reading is monotone in every flag (adding a qualifying feature never hurts). -/
theorem art62_2_max_monotone (s a p s' a' p' : Bool)
    (hs : s = true → s' = true) (ha : a = true → a' = true) (hp : p = true → p' = true) :
    art62_2_max ⟨s, a, p⟩ ≤ art62_2_max ⟨s', a', p'⟩ := by
  cases s <;> cases a <;> cases p <;> cases s' <;> cases a' <;> cases p' <;> simp_all [art62_2_max] <;> omega

theorem art62_2_B_not_monotone : ¬ ∀ s a p s' a' p' : Bool,
    (s = true → s' = true) → (a = true → a' = true) → (p = true → p' = true) →
    art62_2_B ⟨s, a, p⟩ ≤ art62_2_B ⟨s', a', p'⟩ := by
  intro h; have := h true false false true false true (by simp) (by simp) (by simp)
  simp [art62_2_B] at this

theorem art62_2_A_not_monotone : ¬ ∀ s a p s' a' p' : Bool,
    (s = true → s' = true) → (a = true → a' = true) → (p = true → p' = true) →
    art62_2_A ⟨s, a, p⟩ ≤ art62_2_A ⟨s', a', p'⟩ := by
  intro h; have := h false false true false true true (by simp) (by simp) (by simp)
  simp [art62_2_A] at this

/-- Art. 62.º-A: a gift `d > 0` to a *public* scientific entity: without contract 130 % uncapped
(n.º 2); with a multi-year contract 140 % (n.º 4) but within the global 1 % cap `L` of art. 62.º
n.º 12 (reading N). The contract is worse exactly when `13·d > 14·L`. -/
theorem art62A_contract_penalty_iff (d L : Int) (hd : 0 < d) :
    capNom (art62A true) d L < art62A false * d ↔ 14 * L < 13 * d := by
  simp only [capNom, art62A, ↓reduceIte, Bool.false_eq_true]; omega

/-- Art. 62.º-B: entity of n.º 1 a): 140 % uncapped (n.º 14) vs plurianual 150 % capped (n.º 16). -/
theorem art62B_contract_penalty_iff (d L : Int) (hd : 0 < d) :
    capNom (art62B true) d L < art62B false * d ↔ 15 * L < 14 * d := by
  simp only [capNom, art62B, ↓reduceIte, Bool.false_eq_true]; omega

/-- Art. 62.º n.º 5 vs n.º 2 for a State entity and a social measure listed in n.º 5. -/
theorem art62_5_vs_2_iff (d L : Int) (hd : 0 < d) :
    capNom art62_5 d L < art62_2_A ⟨true, false, false⟩ * d ↔ 15 * L < 14 * d := by
  simp only [capNom, art62_5, art62_2_A, ↓reduceIte]; omega

/-- Nominal amounts deducted under each capped head subject to art. 62.º n.º 12. -/
structure Carteira where
  d3 : Int  -- 62.º n.ºs 3–4
  d5 : Int  -- 62.º n.º 5
  d6 : Int  -- 62.º n.ºs 6–7
  d8 : Int  -- 62.º n.º 8
  dA : Int  -- 62.º-A n.ºs 3–6
  dB : Int  -- 62.º-B n.ºs 15–16
  deriving Repr

def Carteira.total (c : Carteira) : Int := c.d3 + c.d5 + c.d6 + c.d8 + c.dA + c.dB
def Carteira.nonneg (c : Carteira) : Prop :=
  0 ≤ c.d3 ∧ 0 ≤ c.d5 ∧ 0 ≤ c.d6 ∧ 0 ≤ c.d8 ∧ 0 ≤ c.dA ∧ 0 ≤ c.dB

/-- Source: DL 215/1989 [anexo] art. 62 n.º 12 (vigor 2026-08-18): "Os donativos concedidos nos
termos dos n.os 3 a 8, bem como dos n.os 3 a 6 do artigo 62.º-A e dos n.os 15 e 16 do artigo 62.º-B,
não podem ultrapassar na sua globalidade 1 %". -/
def art62_12_ok (c : Carteira) (L1 : Int) : Prop := c.total ≤ L1

/-- Individual caps: 1 % (n.ºs 3, 5; 62.º-A n.º 3; 62.º-B n.ºs 15–16), 6 ‰ (n.º 6), 1 ‰ (n.º 8).
Source: DL 215/1989 [anexo] art. 62 n.ºs 3, 5, 6, 8 (vigor 2026-08-18). -/
def indiv_ok (c : Carteira) (L1 L6 L8 : Int) : Prop :=
  c.d3 ≤ L1 ∧ c.d5 ≤ L1 ∧ c.d6 ≤ L6 ∧ c.d8 ≤ L8 ∧ c.dA ≤ L1 ∧ c.dB ≤ L1

theorem art62_12_subsumes_1pct (c : Carteira) (L1 : Int) (hn : c.nonneg)
    (h : art62_12_ok c L1) : c.d3 ≤ L1 ∧ c.d5 ≤ L1 ∧ c.dA ≤ L1 ∧ c.dB ≤ L1 := by
  unfold art62_12_ok Carteira.total at h; unfold Carteira.nonneg at hn; omega

theorem art62_12_not_6permil (L1 L6 : Int) (h : 0 ≤ L6) (h6 : L6 < L1) :
    ∃ c : Carteira, c.nonneg ∧ art62_12_ok c L1 ∧ L6 < c.d6 := by
  refine ⟨⟨0, 0, L1, 0, 0, 0⟩, ?_, ?_, ?_⟩ <;>
    simp [Carteira.nonneg, art62_12_ok, Carteira.total] <;> omega

/-- Art. 65.º (8 ‰) and art. 19.º-A (8 ‰) are outside art. 62.º n.º 12: the maximal nominal total of
capped gift-like deductions is `L1 + L65 + L19A`, not `L1`. -/
theorem global_cap_leaks (L1 L6 L8 L65 L19 : Int) (h6 : 0 ≤ L6) (h8 : 0 ≤ L8) (hL : L6 + L8 ≤ L1) :
    (∃ c : Carteira, ∃ x65 x19 : Int, c.nonneg ∧ indiv_ok c L1 L6 L8 ∧ art62_12_ok c L1 ∧
        x65 ≤ L65 ∧ x19 ≤ L19 ∧ c.total + x65 + x19 = L1 + L65 + L19) ∧
    (∀ c : Carteira, ∀ x65 x19 : Int, art62_12_ok c L1 → x65 ≤ L65 → x19 ≤ L19 →
        c.total + x65 + x19 ≤ L1 + L65 + L19) := by
  constructor
  · refine ⟨⟨L1 - L6 - L8, 0, L6, L8, 0, 0⟩, L65, L19, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [Carteira.nonneg, indiv_ok, art62_12_ok, Carteira.total] <;> omega
  · intro c x65 x19 h a b; unfold art62_12_ok at h; omega

/-- Source: DL 215/1989 [anexo] art. 61 n.º 3 a) (vigor 2026-08-18): "regalias cujo valor de mercado
não ultrapasse, anualmente, o limite de 5 % dos donativos". -/
def art61_regalias_ok (regalias donativos : Int) : Prop := 100 * regalias ≤ 5 * donativos

theorem art61_regalias_mono (r d d' : Int) (h : art61_regalias_ok r d) (hd : d ≤ d') :
    art61_regalias_ok r d' := by unfold art61_regalias_ok at *; omega

/-- Total IRS deduction over the gift year and the 3 following years (scaled), for gifts `d` subject
to the 15 % limit, coletas `c0..c3`. Only gifts counted at face value (n.º 1 b)); the religious gifts
of n.º 2 ("considerada em 130 %") are not modelled here — see `art63_n2_exceeds_25`.
Source: DL 215/1989 [anexo] art. 63 n.ºs 1 b), 3 (vigor 2021-01-01): "25 % das importâncias
atribuídas, até ao limite de 15 % da colecta"; "Quando o valor anual dos donativos seja superior a
50 000 (euro) ... pode sê-lo nas liquidações dos três períodos de tributação seguintes, até ao limite
de 10 % da coleta". -/
def art63_total (d c0 c1 c2 c3 : Int) : Int :=
  let first := min (25000 * d) (15000 * c0)
  let r0 := 25000 * d - first
  if 5000000 < d then
    let k1 := min r0 (10000 * c1)
    let k2 := min (r0 - k1) (10000 * c2)
    let k3 := min (r0 - k1 - k2) (10000 * c3)
    first + k1 + k2 + k3
  else first

theorem art63_total_le (d c0 c1 c2 c3 : Int) : art63_total d c0 c1 c2 c3 ≤ 25000 * d := by
  unfold art63_total; simp only; split <;> omega

/-- Art. 63.º n.º 2 (religious entities, "130 % do seu quantitativo", same 15 % limit): the
year-one deduction is 25 % × 130 % = 32,5 % of the gift, so the 25 % bound of `art63_total_le` is
specific to the n.º 1 heads. -/
def art63_n2_first (d c0 : Int) : Int := min (25 * (130000 * d) / 100) (15000 * c0)

theorem art63_n2_exceeds_25 (d c0 : Int) (hd : 0 < d) (hc : 32500 * d ≤ 15000 * c0) :
    25000 * d < art63_n2_first d c0 := by
  unfold art63_n2_first
  have : 25 * (130000 * d) / 100 = 32500 * d := by omega
  omega

/-- One cent above 50 000 € unlocks (at least) the first carry-forward year. -/
theorem art63_cliff (c0 c1 c2 c3 : Int) (h2 : 0 ≤ c2) (h3 : 0 ≤ c3)
    (hbind : 15000 * c0 < 25000 * 5000000) :
    art63_total 5000001 c0 c1 c2 c3 ≥
      art63_total 5000000 c0 c1 c2 c3 + min (25000 * 5000000 - 15000 * c0) (10000 * c1) := by
  unfold art63_total; simp only; split <;> split <;> omega

/-! ## 2. Social benefits and savings -/

/-- Source: DL 215/1989 [anexo] art. 21 n.º 2 a)–c) (vigor 2024-06-29): "(euro) 400 por sujeito
passivo com idade inferior a 35 anos; (euro) 350 ... entre os 35 e os 50 anos; (euro) 300 ... idade
superior a 50 anos". -/
def art21_cap (age : Nat) : Int := if age < 35 then 40000 else if age ≤ 50 then 35000 else 30000

/-- Scaled deduction. Source: DL 215/1989 [anexo] art. 21 n.º 2 (vigor 2024-06-29): "20 % dos
valores aplicados ... tendo como limite máximo". -/
def art21_ded (v : Int) (age : Nat) : Int := min (20000 * v) (100000 * art21_cap age)

theorem art21_cap_antitone (a b : Nat) (h : a ≤ b) : art21_cap b ≤ art21_cap a := by
  unfold art21_cap; split <;> split <;> (try split) <;> (try split) <;> omega

theorem art21_ded_le (v : Int) (a : Nat) : art21_ded v a ≤ 100000 * 40000 := by
  unfold art21_ded art21_cap; split <;> (try split) <;> omega

theorem art21_ded_mono (v v' : Int) (a : Nat) (h : v ≤ v') : art21_ded v a ≤ art21_ded v' a := by
  unfold art21_ded; omega

/-- Source: DL 215/1989 [anexo] art. 17 n.º 1 a)–b) (vigor 2019-01-01): "(euro) 400 por sujeito
passivo com idade inferior a 35 anos; (euro) 350 por sujeito passivo com idade superior a 35 anos". -/
def art17_cap (age : Nat) : Option Int :=
  if age < 35 then some 40000 else if 35 < age then some 35000 else none

theorem art17_gap_iff (a : Nat) : art17_cap a = none ↔ a = 35 := by
  unfold art17_cap; split <;> (try split) <;> simp <;> omega

theorem art17_ge_art21 (a : Nat) (c : Int) (h : art17_cap a = some c) : art21_cap a ≤ c := by
  unfold art17_cap at h; unfold art21_cap
  split at h
  · simp at h; subst h; simp_all
  · split at h
    · simp at h; subst h; split <;> (try split) <;> omega
    · simp at h

/-- Joint deduction of art. 16.º n.º 3 and art. 21.º n.º 2 contributions (scaled).
Source: DL 215/1989 [anexo] art. 16 n.º 5 (vigor 2012-01-01): "são cumuláveis, não podendo, no seu
conjunto, exceder os limites fixados no n.º 2 do artigo 21.º". -/
def art16_21_ded (v16 v21 : Int) (age : Nat) : Int := art21_ded (v16 + v21) age

theorem art16_21_subadditive (v16 v21 : Int) (a : Nat) (h1 : 0 ≤ v16) (h2 : 0 ≤ v21) :
    art16_21_ded v16 v21 a ≤ art21_ded v16 a + art21_ded v21 a := by
  unfold art16_21_ded art21_ded art21_cap; split <;> (try split) <;> omega

theorem art16_21_ge_max (v16 v21 : Int) (a : Nat) (h1 : 0 ≤ v16) (h2 : 0 ≤ v21) :
    art21_ded v16 a ≤ art16_21_ded v16 v21 a ∧ art21_ded v21 a ≤ art16_21_ded v16 v21 a := by
  unfold art16_21_ded art21_ded; omega

/-- Claw-back "majoradas em 10 %, por cada ano ou fracção" (scaled ×100000).
Source: DL 215/1989 [anexo] art. 21 n.º 4 (vigor 2024-06-29); the same formula in art. 18 n.º 2 a)
(vigor 2015-01-01): "acrescidas de 10 %, por cada ano ou fracção". -/
def clawback10 (x : Int) (anos : Nat) : Int := x * (100000 + 10000 * anos)

theorem clawback10_mono (x : Int) (a b : Nat) (hx : 0 ≤ x) (h : a ≤ b) :
    clawback10 x a ≤ clawback10 x b := by
  unfold clawback10
  exact Int.mul_le_mul_of_nonneg_left (by omega) hx

/-- Five times the tax of n.º 3 b): "dois quintos do rendimento ... taxa de 20 %".
Source: DL 215/1989 [anexo] art. 21 n.º 3 b) 1)–2) (vigor 2024-06-29). -/
def art21_tax3b5 (x : Int) : Int := 2 * (20000 * x)

/-- Source: DL 215/1989 [anexo] art. 21 n.º 5 (vigor 2024-06-29): "tributado, autonomamente, à taxa
de 21,5 %". -/
def art21_tax5 (x : Int) : Int := 21500 * x

theorem art21_early_penalty (x : Int) :
    5 * art21_tax5 x - art21_tax3b5 x = 5 * (13500 * x) := by
  unfold art21_tax5 art21_tax3b5; omega

/-- Source: DL 215/1989 [anexo] art. 18 n.º 3 (vigor 2015-01-01): "um terço das importâncias pagas
ou colocadas à disposição com o limite de (euro) 11 704,70". Exact, in thirds of a cent (three times
the exempt amount), so that no rounding of "um terço" is needed. -/
def art18_exempt (x : Int) : Int := min x (3 * 1170470)

theorem art18_cap_binds_iff (x : Int) : art18_exempt x = 3 * 1170470 ↔ 3511410 ≤ x := by
  unfold art18_exempt; omega

theorem art18_mono (x y : Int) (h : x ≤ y) : art18_exempt x ≤ art18_exempt y := by
  unfold art18_exempt; omega

/-- Exempt interest (scaled by the balance): interest attributable to the part of the balance up to
10 500 €. Source: DL 215/1989 [anexo] art. 20 n.º 1 (vigor 2018-08-10): "na parte cujo saldo não
ultrapasse (euro) 10 500". -/
def art20_exempt (juros saldo : Int) : Int := juros * min saldo 1050000

theorem art20_full (j s : Int) (h : s ≤ 1050000) : art20_exempt j s = j * s := by
  unfold art20_exempt; rw [Int.min_eq_left h]

/-- Source: DL 215/1989 [anexo] art. 19-B n.º 1 a)–b) (vigor 2026-01-01): "O aumento da
retribuição base anual média na empresa ... seja, no mínimo, de 4,6 %; e ... dos trabalhadores que
aufiram um valor inferior ou igual à retribuição base média ... no mínimo, de 4,6 %".
`baixos` lists (old, new) base pay of the workers at or below the old average. -/
def art19B_qualifies (mediaAnt mediaNova : Int) (baixos : List (Int × Int)) : Bool :=
  decide (104600 * mediaAnt ≤ 100000 * mediaNova) &&
    baixos.all (fun p => decide (104600 * p.1 ≤ 100000 * p.2))

/-- Extra deduction (the "200 %" minus the ordinary 100 %), per qualifying worker, capped at five
RMMG. Source: DL 215/1989 [anexo] art. 19-B n.ºs 1, 5 (vigor 2026-01-01): "considerados em 200 %";
"O montante máximo anual dos encargos majoráveis, por trabalhador, é o correspondente a cinco vezes a
retribuição mínima mensal garantida". -/
def art19B_extra (q : Bool) (encargos : List Int) (rmmg : Int) : Int :=
  if q then (encargos.map (fun e => min e (5 * rmmg))).sum else 0

theorem art19B_mono (m n n' : Int) (bs : List (Int × Int)) (h : n ≤ n')
    (hq : art19B_qualifies m n bs = true) : art19B_qualifies m n' bs = true := by
  unfold art19B_qualifies at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, hq.2⟩

theorem art19B_extra_le (q : Bool) (es : List Int) (r : Int) (hr : 0 ≤ r) :
    art19B_extra q es r ≤ es.length * (5 * r) := by
  unfold art19B_extra
  split
  · induction es with
    | nil => simp
    | cons e es ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have : min e (5 * r) ≤ 5 * r := Int.min_le_right _ _
      have h2 : ((es.length + 1 : Nat) : Int) * (5 * r) = (es.length : Int) * (5 * r) + 5 * r := by
        rw [Int.natCast_add, Int.add_mul]; simp
      rw [h2]; omega
  · exact Int.mul_nonneg (Int.natCast_nonneg _) (by omega)

/-- The 4,6 % threshold is a cliff: at an average increase of 4,599 % nothing, at 4,6 % the full
majoration (old average base pay 20 000 €; one worker at or below that average, whose pay rises by
exactly 4,6 %, from 15 000 € to 15 690 €). -/
theorem art19B_cliff (es : List Int) (r : Int) :
    art19B_extra (art19B_qualifies 2000000 2091980 [(1500000, 1569000)]) es r = 0 ∧
    art19B_extra (art19B_qualifies 2000000 2092000 [(1500000, 1569000)]) es r =
      (es.map (fun e => min e (5 * r))).sum := by
  constructor <;> simp [art19B_extra, art19B_qualifies]

/-- `n` years after a date (same day and month). -/
def addYears (t : Date) (n : Nat) : Date := ⟨t.y + n, t.m, t.d⟩

/-- Fraction of deposit income counted (milli-%), literal strict reading of "após".
Source: DL 215/1989 [anexo] art. 25 a)–b) (vigor 1900-01-01): "80 % do seu valor, se a data de
vencimento dos rendimentos ocorrer após cinco anos e antes de oito anos ...; 40 % ... após oito
anos". -/
def art25_factor (e m : Date) : Int :=
  if (addYears e 5).key < m.key ∧ m.key < (addYears e 8).key then 80000
  else if (addYears e 8).key < m.key then 40000 else 100000

/-- Inclusive reading of "após oito anos" (from the 8th anniversary on). Same Source. -/
def art25_factorIncl (e m : Date) : Int :=
  if (addYears e 5).key < m.key ∧ m.key < (addYears e 8).key then 80000
  else if (addYears e 8).key ≤ m.key then 40000 else 100000

theorem art25_gap_at_8 (e : Date) : art25_factor e (addYears e 8) = 100000 := by
  simp [art25_factor, addYears, Date.key]

theorem art25_not_antitone (e : Date) :
    art25_factor e (addYears e 7) = 80000 ∧ art25_factor e (addYears e 8) = 100000 ∧
    art25_factor e (addYears e 9) = 40000 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [art25_factor, addYears, Date.key] <;> omega

/-- Concretely: a deposit constituted on 2020-03-15 maturing on 2028-03-14 counts 80 %, on
2028-03-15 (8th anniversary) 100 %, on 2028-03-16 40 %. -/
theorem art25_gap_days :
    art25_factor ⟨2020, 3, 15⟩ ⟨2028, 3, 14⟩ = 80000 ∧ art25_factor ⟨2020, 3, 15⟩ ⟨2028, 3, 15⟩ = 100000 ∧
    art25_factor ⟨2020, 3, 15⟩ ⟨2028, 3, 16⟩ = 40000 := by decide

theorem art25_incl_antitone (e m m' : Date) (h5 : (addYears e 5).key < m.key)
    (h : m.key ≤ m'.key) : art25_factorIncl e m' ≤ art25_factorIncl e m := by
  unfold art25_factorIncl
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Source: DL 215/1989 [anexo] art. 26 n.º 2 (vigor 1900-01-01): "A diferença, quando positiva,
... taxa liberatória de 21,5 %". -/
def art26_tax (valor entregue : Int) : Int := 21500 * max 0 (valor - entregue)

theorem art26_tax_nonneg (v e : Int) : 0 ≤ art26_tax v e := by
  unfold art26_tax; exact Int.mul_nonneg (by decide) (by omega)

/-! ## 3. Investment vehicles and non-residents -/

/-- Holder of units / shares. `detRes` = share held by residents (milli-%). -/
structure Titular where
  residente : Bool
  isento : Bool
  singular : Bool
  paraiso : Bool
  detRes : Int
  ueOuCDT : Bool
  deriving Repr

/-- `true` = the 10 % withholding of art. 23.º n.º 2 applies.
Source: DL 215/1989 [anexo] art. 23 n.º 2 (vigor 2024-06-29): "à taxa de 10 %, exceto quando os
titulares dos rendimentos sejam entidades isentas ... ou entidades não residentes sem estabelecimento
estável ..., excluindo: a) ... regime fiscal claramente mais favorável ...; b) As entidades não
residentes detidas, directa ou indirectamente, em mais de 25 %, por entidades residentes."
Modelling choice: the exception names only "entidades", so (unlike 59.º-G n.º 2, which lists
"pessoas singulares não residentes" separately) a non-resident individual is withheld. `detRes` is
meaningful only for entities (set it to 0 for individuals). -/
def ret23 (h : Titular) : Bool :=
  !(h.isento || (!h.residente && !h.singular && !h.paraiso && !decide (25000 < h.detRes)))

/-- Source: DL 215/1989 [anexo] art. 24 n.º 2 (vigor 2019-01-01): same wording as art. 23 n.º 2. -/
def ret24 (h : Titular) : Bool :=
  !(h.isento || (!h.residente && !h.singular && !h.paraiso && !decide (25000 < h.detRes)))

/-- Source: DL 215/1989 [anexo] art. 59-G n.º 2 (vigor 1900-01-01): "exceto quando os titulares ...
sejam pessoas singulares não residentes, entidades isentas ... ou entidades não residentes ...,
excluindo ... b) ... em mais de 25 % ..., exceto quando essa entidade seja residente noutro
Estado-Membro da União Europeia ... ou num Estado com o qual tenha sido celebrada ... convenção". -/
def ret59G (h : Titular) : Bool :=
  !(h.isento || (!h.residente && h.singular) ||
    (!h.residente && !h.paraiso && !(decide (25000 < h.detRes) && !h.ueOuCDT)))

/-- Non-resident exemption on OIC mobiliário income.
Source: DL 215/1989 [anexo] art. 22-A n.º 1 d) and n.º 3 a), c) (vigor 2024-06-29): "estão isentos
de IRS ou de IRC"; not applicable to holders in listed regimes or to entities "detidas ... em mais de
25 % por entidades ou pessoas singulares residentes ..., exceto quando essa entidade seja residente
noutro Estado membro da União Europeia ...". -/
def exempt22A_mob (h : Titular) : Bool :=
  !h.residente && !h.paraiso && !(decide (25000 < h.detRes) && !h.ueOuCDT)

theorem ret24_eq_ret23 (h : Titular) : ret24 h = ret23 h := rfl

/-- For a non-resident, non-exempt, non-haven entity the capital-risk OIA regime (art. 23.º) and the
OIC mobiliário regime (art. 22.º-A) treat the holder differently exactly when it is > 25 %
resident-owned but resident in the EU/EEA/a treaty state. (Polarity: `ret23 = true` means "withheld",
`exempt22A_mob = true` means "exempt", so equal booleans mean *different* treatment.) -/
theorem ret23_vs_22A_iff (h : Titular) (hr : h.residente = false) (hi : h.isento = false)
    (hp : h.paraiso = false) (hs : h.singular = false) :
    (ret23 h = exempt22A_mob h) ↔ (25000 < h.detRes ∧ h.ueOuCDT = true) := by
  cases hu : h.ueOuCDT <;> by_cases hd : 25000 < h.detRes <;>
    simp [ret23, exempt22A_mob, hr, hi, hp, hu, hd, hs]

theorem ret59G_vs_23_iff (h : Titular) (hr : h.residente = false) (hi : h.isento = false)
    (hp : h.paraiso = false) (hs : h.singular = false) :
    (ret59G h ≠ ret23 h) ↔ (25000 < h.detRes ∧ h.ueOuCDT = true) := by
  cases hu : h.ueOuCDT <;> by_cases hd : 25000 < h.detRes <;>
    simp [ret23, ret59G, hr, hi, hp, hu, hd, hs]

/-- Non-resident individuals: spared by art. 59.º-G n.º 2 (named expressly) but, on the literal
"entidades" of art. 23.º n.º 2, withheld under art. 23.º. -/
theorem ret59G_vs_23_singular (h : Titular) (hr : h.residente = false) (hi : h.isento = false)
    (hs : h.singular = true) : ret59G h = false ∧ ret23 h = true := by
  simp [ret23, ret59G, hr, hi, hs]

/-- Seller for art. 27.º. Shares/rates in milli-%. -/
structure Alienante where
  naoResidente : Bool
  singular : Bool
  paraiso : Bool
  detRes : Int
  ueOuCDT : Bool
  sujeitoNaoIsento : Bool
  taxaEstrangeira : Int
  participacao : Int
  detidaUmAno : Bool
  artificial : Bool
  imobPT : Bool        -- 2 c) / 3 b): shares in PT real-estate-rich companies
  imobEstrangeira : Bool -- 2 d)
  deriving Repr

/-- `g` = general IRC rate (CIRC art. 87.º n.º 1), a parameter.
Source: DL 215/1989 [anexo] art. 27 n.ºs 1–3 (vigor 1900-01-01): exemption of non-residents' gains,
not applicable to entities "detidas ... em mais de 25 %, por entidades residentes, exceto ... i) ...
União Europeia ...; ii) ... taxa legal ... não seja inferior a 60 % da taxa prevista no n.º 1 do
artigo 87.º do CIRC; iii) ... participação não inferior a 10 %; iv) ... ininterrupto, durante o ano
anterior; v) Não seja parte de uma construção ... artificial", to listed regimes, and to
real-estate-rich companies (2 c), 2 d), 3 b)). -/
def art27_isento (g : Int) (a : Alienante) : Bool :=
  a.naoResidente && !a.paraiso && !a.imobPT && !a.imobEstrangeira &&
  (a.singular ||
    (!decide (25000 < a.detRes) ||
      (a.ueOuCDT && a.sujeitoNaoIsento && decide (60 * g ≤ 100 * a.taxaEstrangeira) &&
        decide (10000 ≤ a.participacao) && a.detidaUmAno && !a.artificial)))

theorem art27_mono_rate (g : Int) (a : Alienante) (t : Int) (ht : a.taxaEstrangeira ≤ t)
    (h : art27_isento g a = true) : art27_isento g { a with taxaEstrangeira := t } = true := by
  by_cases hx : 60 * g ≤ 100 * a.taxaEstrangeira
  · have ht' : 60 * g ≤ 100 * t := by omega
    simp_all [art27_isento]
  · simp_all [art27_isento]
    exact Or.elim h.2 (fun x => Or.inl x) (fun x => Or.inr (Or.inl x))

theorem art27_mono_holding (g : Int) (a : Alienante) (p : Int) (hp : a.participacao ≤ p)
    (h : art27_isento g a = true) : art27_isento g { a with participacao := p } = true := by
  by_cases hx : 10000 ≤ a.participacao
  · have hp' : 10000 ≤ p := by omega
    simp_all [art27_isento]
  · simp_all [art27_isento]
    exact Or.elim h.2 (fun x => Or.inl x) (fun x => Or.inr (Or.inl x))

/-- Raising resident ownership above 25 % loses the exemption of a non-EU corporate seller. -/
theorem art27_lost_by_resident_ownership (g : Int) (a : Alienante) (hs : a.singular = false)
    (hu : a.ueOuCDT = false) (hd : 25000 < a.detRes) : art27_isento g a = false := by
  simp [art27_isento, hs, hu, hd]

/-- Exclusion percentage (milli-%) by eligible-asset share `e` (milli-%), for `e ≥ 5 %`.
Source: DL 215/1989 [anexo] art. 24-A n.º 2 b) (vigor 1900-01-01): table "De 5 % até 10 % | 2,5 % |
Mais de 10 % até 15 % | 5 % | Mais de 15 % até 25 % | 7,5 % | Mais de 25 % a 50 % | 15 % | Mais de
50 % | 30 %". -/
def art24A_pct (e : Int) : Int :=
  if e ≤ 10000 then 2500
  else if e ≤ 15000 then 5000
  else if e ≤ 25000 then 7500
  else if e ≤ 50000 then 15000
  else 30000

/-- `none` below the 5 % floor of n.º 1 b) ("em 5 % ou mais"). Same Source as `art24A_pct`. -/
def art24A_excl (e : Int) : Option Int := if e < 5000 then none else some (art24A_pct e)

/-- Source: DL 215/1989 [anexo] art. 24-A n.º 4 (vigor 1900-01-01): "Aos organismos ... que se
enquadrem nos dois últimos escalões da tabela ... é aplicável uma redução em 25 %". -/
def art24A_TGISreduction (e : Int) : Bool := decide (5000 ≤ e) && decide (15000 ≤ art24A_pct e)

theorem art24A_total (e : Int) : (art24A_excl e).isSome ↔ 5000 ≤ e := by
  unfold art24A_excl; split <;> simp <;> omega

theorem art24A_mono (e e' : Int) (h : e ≤ e') : art24A_pct e ≤ art24A_pct e' := by
  unfold art24A_pct; repeat' split
  all_goals omega

theorem art24A_cliff_50 : art24A_excl 50000 = some 15000 ∧ art24A_excl 50001 = some 30000 := by
  decide

theorem art24A_TGIS_iff (e : Int) : art24A_TGISreduction e = true ↔ 25000 < e := by
  unfold art24A_TGISreduction art24A_pct
  repeat' split
  all_goals simp <;> omega

/-! ## 4. Business incentives -/

/-- IRC under art. 41.º-B (scaled), general rate `g` above 50 000 €.
Source: DL 215/1989 [anexo] art. 41-B n.º 1 (vigor 2025-07-01): "é aplicável a taxa de IRC de
12,5 % aos primeiros 50 000 (euro) de matéria coletável". -/
def irc41B (g mc : Int) : Int := 12500 * min mc 5000000 + g * max 0 (mc - 5000000)

/-- Source: DL 215/1989 [anexo] art. 43 n.º 1 a) (vigor 1900-01-01): "É reduzida a 15 % a taxa de
IRC". -/
def irc43a (mc : Int) : Int := 15000 * mc

/-- Source: Lei 2/2014 [anexo] art. 87 n.º 1 (vigor 2025-11-12): "A taxa do IRC é de 17 %". -/
def taxaGeral : Int := 17000

theorem irc41B_saving (g mc : Int) (h : 0 ≤ mc) :
    g * mc - irc41B g mc = (g - 12500) * min mc 5000000 := by
  unfold irc41B
  have hs : mc = min mc 5000000 + max 0 (mc - 5000000) := by omega
  have e1 : g * mc = g * min mc 5000000 + g * max 0 (mc - 5000000) := by
    conv => lhs; rw [hs]
    rw [Int.mul_add]
  rw [e1, Int.sub_mul]; omega

theorem irc41B_saving_le (g mc : Int) (h : 0 ≤ mc) (hg : 12500 ≤ g) :
    g * mc - irc41B g mc ≤ (g - 12500) * 5000000 := by
  rw [irc41B_saving g mc h]
  exact Int.mul_le_mul_of_nonneg_left (Int.min_le_right _ _) (by omega)

theorem irc41B_mono (g mc mc' : Int) (hg : 0 ≤ g) (h : mc ≤ mc') : irc41B g mc ≤ irc41B g mc' := by
  unfold irc41B
  have : g * max 0 (mc - 5000000) ≤ g * max 0 (mc' - 5000000) :=
    Int.mul_le_mul_of_nonneg_left (by omega) hg
  omega

/-- With the current 17 % rate, the flat 15 % of art. 43.º a) is cheaper than art. 41.º-B exactly
above 112 500 € of taxable profit. -/
theorem art43a_beats_41B_iff (mc : Int) (h : 0 ≤ mc) :
    irc43a mc < irc41B taxaGeral mc ↔ 11250000 < mc := by
  unfold irc43a irc41B taxaGeral; omega

/-- Source: DL 215/1989 [anexo] art. 41-B n.º 6 (vigor 2025-07-01): "os encargos correspondentes à
criação líquida de postos de trabalho são considerados em 120 %"; art. 43 n.º 1 d) (vigor
1900-01-01): "com uma majoração de 50 %". Scaled deductible cost. -/
def art41B_emprego (enc : Int) : Int := 120000 * enc
def art43d_emprego (enc : Int) : Int := 150000 * enc

/-- Eligible amount: only subscriptions above 10 000 € per company count.
Source: DL 215/1989 [anexo] art. 43-A n.º 4 b) (vigor 2017-01-01): "Sejam de montante superior a
(euro) 10 000, por sociedade". Modelling choice: each list entry is the total subscribed in one
company in the year (the floor is "por sociedade"). -/
def art43A_elig (subs : List Int) : Int := (subs.filter (fun s => decide (1000000 < s))).sum

/-- Scaled deduction. Source: DL 215/1989 [anexo] art. 43-A n.ºs 1–2 (vigor 2017-01-01): "até ao
limite de 40 % desta, um montante correspondente a 25 % do montante dos investimentos elegíveis";
"não pode ser superior a (euro) 100 000". -/
def art43A_ded (subs : List Int) (coleta : Int) : Int :=
  min (25000 * min (art43A_elig subs) 10000000) (40000 * coleta)

/-- Over three years with carry-forward. Source: DL 215/1989 [anexo] art. 43-A n.º 3 (vigor
2017-01-01): "pode sê-lo, nas mesmas condições, nos dois períodos de tributação subsequentes". -/
def art43A_total (subs : List Int) (c0 c1 c2 : Int) : Int :=
  let full := 25000 * min (art43A_elig subs) 10000000
  let k0 := min full (40000 * c0)
  let k1 := min (full - k0) (40000 * c1)
  let k2 := min (full - k0 - k1) (40000 * c2)
  k0 + k1 + k2

theorem art43A_ded_le (subs : List Int) (c : Int) :
    art43A_ded subs c ≤ 25000 * 10000000 ∧ art43A_ded subs c ≤ 40000 * c := by
  unfold art43A_ded; omega

theorem art43A_total_le (subs : List Int) (c0 c1 c2 : Int) (he : 0 ≤ art43A_elig subs) :
    art43A_total subs c0 c1 c2 ≤ 25000 * 10000000 := by
  unfold art43A_total; simp only; omega

theorem art43A_cliff (c : Int) (hc : 0 < c) :
    art43A_ded [1000000] c = 0 ∧ 0 < art43A_ded [1000001] c := by
  simp [art43A_ded, art43A_elig]; omega

theorem art43A_elig_ge (subs : List Int) :
    1000001 * ((subs.filter (fun s => decide (1000000 < s))).length : Int) ≤ art43A_elig subs := by
  unfold art43A_elig
  induction subs with
  | nil => simp
  | cons s ss ih =>
    by_cases hs : 1000000 < s
    · simp only [List.filter_cons, hs, decide_true, if_true, List.length_cons, List.sum_cons]
      rw [Int.natCast_add, Int.mul_add]; simp; omega
    · simp only [List.filter_cons, hs, decide_false]; simpa using ih

/-- Ten or more qualifying subscriptions always exceed the 100 000 € annual cap. -/
theorem art43A_ten_exceed (subs : List Int)
    (h : 10 ≤ (subs.filter (fun s => decide (1000000 < s))).length) :
    10000000 < art43A_elig subs := by
  have := art43A_elig_ge subs
  omega

/-- Source: DL 215/1989 [anexo] art. 43-A n.º 9 (vigor 2017-01-01): "uma importância correspondente a
30 % do montante das entradas que não tenham sido utilizadas". Scaled. -/
def art43A_penalty (naoUsadas : Int) : Int := 30000 * naoUsadas

/-- Source: DL 215/1989 [anexo] art. 43-B n.º 1 (vigor 2025-01-01): "poderá deduzir até 20 % dessas
entradas ao montante bruto dos lucros". Scaled, bounded by the profits themselves. -/
def art43B_ded (entradas lucros : Int) : Int := min (20000 * entradas) (100000 * max 0 lucros)

theorem art43B_le (e l : Int) : art43B_ded e l ≤ 20000 * e := by unfold art43B_ded; omega

/-- Gross deduction. Source: DL 215/1989 [anexo] art. 43-D n.ºs 1, 3 (vigor 2025-01-01): "taxa
Euribor a 12 meses ... adicionada de um spread de 2 pontos percentuais"; "somatório ... no próprio
exercício e em cada um dos seis períodos de tributação anteriores, ... zero nas situações em que ...
resulte uma diferença negativa". -/
def art43D_gross (euribor : Int) (aumentos : List Int) : Int :=
  (euribor + 2000) * max 0 aumentos.sum

/-- Deducted now: at most the larger of A = 4 000 000 € and B = 30 % EBITDA (both scaled).
Source: DL 215/1989 [anexo] art. 43-D n.º 4 (vigor 2025-01-01): "não pode exceder ... o maior dos
seguintes limites: a) 4 000 000 (euro); ou b) 30 % do resultado antes de depreciações ...". -/
def art43D_now (D A B : Int) : Int := min D (max A B)

/-- Literal carry-forward. Source: DL 215/1989 [anexo] art. 43-D n.º 5 (vigor 2025-01-01): "A parte
da dedução que exceda o limite previsto na alínea b) do número anterior é dedutível ... nos cinco
períodos de tributação posteriores". -/
def art43D_carryLit (D B : Int) : Int := max 0 (D - B)

/-- Coherent carry-forward: the part exceeding the limit actually applied. Same Source. -/
def art43D_carryCoh (D A B : Int) : Int := max 0 (D - max A B)

theorem art43D_lit_double_count (D A B : Int) (hBA : B < A) (hBD : B < D) :
    D < art43D_now D A B + art43D_carryLit D B := by
  unfold art43D_now art43D_carryLit; omega

theorem art43D_coh_conserves (D A B : Int) :
    art43D_now D A B + art43D_carryCoh D A B = D := by
  unfold art43D_now art43D_carryCoh; omega

theorem art43D_readings_agree_iff (D A B : Int) :
    art43D_carryLit D B = art43D_carryCoh D A B ↔ (A ≤ B ∨ D ≤ B) := by
  unfold art43D_carryLit art43D_carryCoh; omega

/-- Net change in taxable profit (scaled ×100000, relative to not using the regime) when the listing
fails: extra deduction `maj·g` now, then income "100 % dos gastos ... majorado em 5 %".
Source: DL 215/1989 [anexo] art. 32-E n.ºs 1, 4, 5 (vigor 2024-06-29): "majorados em valor
correspondente a 100 %"; "o valor correspondente a 100 % dos gastos e perdas ... majorado em 5 %";
second admission "majorados em valor correspondente a 50 %". -/
def art32E_net (maj g : Int) : Int := 105000 * g - maj * g

theorem art32E_fail_first (g : Int) : art32E_net 100000 g = 5000 * g := by
  unfold art32E_net; omega

theorem art32E_fail_second (g : Int) : art32E_net 50000 g = 55000 * g := by
  unfold art32E_net; omega

/-- Source: DL 215/1989 [anexo] art. 59-B n.ºs 1, 3 (vigor 1900-01-01): "110 % ou 140 %,
respetivamente, das despesas com sistemas de car-sharing e bike-sharing"; "com o limite, em qualquer
caso, de (euro) 6250 por trabalhador dependente". Scaled, per worker, combined with passes.
Modelling simplification: the 6 250 € limit of n.º 3 is applied to the whole majorated amount, although
n.º 3 only speaks of the staff-mobility part cumulated with CIRC art. 43.º n.º 15 passes, and the
passes are counted at 100 %. -/
def art59B (car bike passes : Int) : Int :=
  min (110000 * car + 140000 * bike + 100000 * passes) (100000 * 625000)

/-- Source: DL 215/1989 [anexo] art. 59-C (vigor 1900-01-01): "120 % das despesas com a aquisição
de frotas de velocípedes". -/
def art59C (x : Int) : Int := 120000 * x

/-- Scaled deductible ZIF contribution. Source: DL 215/1989 [anexo] art. 59-D n.ºs 12–13 (vigor
2024-01-01): "consideradas em 130 % do respetivo montante"; "O montante máximo da majoração ... não
pode exceder o equivalente a 8/1000 do volume de negócios". -/
def art59D_ded (c vn : Int) : Int := 100000 * c + min (30000 * c) (800 * vn)

theorem art59D_le (c vn : Int) : art59D_ded c vn ≤ 100000 * c + 800 * vn := by
  unfold art59D_ded; omega

theorem art59D_mono (c c' vn : Int) (h : c ≤ c') : art59D_ded c vn ≤ art59D_ded c' vn := by
  unfold art59D_ded; omega

/-- Source: DL 215/1989 [anexo] art. 59-D n.º 1 a) (vigor 2024-01-01): "o respetivo valor é
dividido: a) Por 12". The quotient used to find the rate; Lean's `Int` division floors to the cent
(the statute does not say how to round). -/
def art59D_rateBase (x : Int) : Int := x / 12

/-! ## 5. Real estate -/

/-- Conservation levels as naturals, `bom` the level "bom".
Source: DL 215/1989 [anexo] art. 45 n.º 1 b) (vigor 2022-06-28): "o respetivo estado de conservação
esteja dois níveis acima do anteriormente atribuído e tenha, no mínimo, um nível bom". -/
def art45_conservacao (antes depois bom : Nat) : Bool := antes + 2 ≤ depois && bom ≤ depois

/-- On any scale with top level `top`, a building within 2 levels of the top never qualifies. -/
theorem art45_top_blocks (antes depois bom top : Nat) (ht : depois ≤ top) (h : top < antes + 2) :
    art45_conservacao antes depois bom = false := by
  simp [art45_conservacao]; omega

/-- With five levels (péssimo 1 … bom 4, excelente 5; DL 266-B/2012 art. 6.º mentions "nível
superior" to bom), buildings already "bom" or better are excluded. -/
theorem art45_five_levels (antes depois : Nat) (hd : depois ≤ 5) (ha : 4 ≤ antes) :
    art45_conservacao antes depois 4 = false := art45_top_blocks antes depois 4 5 hd (by omega)

/-- Source: DL 215/1989 [anexo] art. 71 n.º 23 a) i)–ii) (vigor 2023-10-07): i) "dois níveis acima"
(no minimum level, unlike art. 45.º n.º 1 b)) or ii)
"nível de conservação mínimo 'bom' ... custo das obras ... pelo menos, 25 % do valor patrimonial
tributário ... e este se destine a arrendamento para habitação permanente". -/
def art71_reab (antes depois bom : Nat) (custo vpt : Int) (arrend : Bool) : Bool :=
  decide (antes + 2 ≤ depois) || (decide (bom ≤ depois) && decide (25 * vpt ≤ 100 * custo) && arrend)

/-- Path i) of art. 71.º n.º 23 a) needs only the +2 levels (no "bom" floor), unlike art. 45.º n.º 1 b):
a "mau → médio"-type jump below "bom" qualifies under art. 71.º but not under art. 45.º. -/
theorem art71_i_weaker :
    art71_reab 1 3 4 0 1 false = true ∧ art45_conservacao 1 3 4 = false := by decide

theorem art71_alt_path :
    art71_reab 4 4 4 2500000 10000000 true = true ∧ art45_conservacao 4 4 4 = false := by decide

/-- Use of a dwelling after the first transfer following rehabilitation. -/
structure Uso where
  hppEm6m : Bool     -- became own permanent residence within 6 months
  arrendEm1a : Bool  -- leased for permanent housing within 1 year
  outroDestino : Bool
  paraHPP : Bool     -- destination that grounded the benefit
  deriving Repr

/-- Literal reading. Source: DL 215/1989 [anexo] art. 45 n.º 8 a)–c) (vigor 2022-06-28): "fica sem
efeito se: a) ... destino diferente ...; ou b) Os imóveis não forem afetos a habitação própria e
permanente no prazo de seis meses ...; ou c) Os imóveis não forem objeto da celebração de um contrato
de arrendamento ... no prazo de um ano". -/
def lapseLit (u : Uso) : Bool := u.outroDestino || !u.hppEm6m || !u.arrendEm1a

/-- Coherent reading: b) for the HPP destination, c) for the rental destination. Same Source. -/
def lapseCoh (u : Uso) : Bool :=
  u.outroDestino || (u.paraHPP && !u.hppEm6m) || (!u.paraHPP && !u.arrendEm1a)

/-- A dwelling cannot be both the owner's permanent home and leased for permanent housing: under
that constraint the literal reading always revokes the exemption of art. 45.º n.º 2 c). -/
theorem lapseLit_always (u : Uso) (hx : !(u.hppEm6m && u.arrendEm1a) = true) : lapseLit u = true := by
  cases h1 : u.hppEm6m <;> cases h2 : u.arrendEm1a <;> simp_all [lapseLit]

theorem lapseCoh_compliant (u : Uso) (ho : u.outroDestino = false)
    (hc : (u.paraHPP && u.hppEm6m) || (!u.paraHPP && u.arrendEm1a)) : lapseCoh u = false := by
  cases h1 : u.paraHPP <;> cases h2 : u.hppEm6m <;> cases h3 : u.arrendEm1a <;> simp_all [lapseCoh]

/-- Source: DL 215/1989 [anexo] art. 45 n.º 2 a) (vigor 2022-06-28): "por um período de três anos
..., podendo ser renovado ... por mais cinco anos"; art. 45-A n.º 2 a) (vigor 1900-01-01) the same. -/
def art45_imiYears (renovado : Bool) : Nat := if renovado then 3 + 5 else 3

/-- Source: DL 215/1989 [anexo] art. 45-A n.º 1 a) (vigor 1900-01-01): "Pelo menos 700/1000 dos
prédios em propriedade horizontal". -/
def art45A_ph_ok (afetas total : Int) : Bool := decide (1000 * afetas ≥ 700 * total)

/-- Source: DL 215/1989 [anexo] art. 46 n.ºs 1, 5 (vigor 2024-01-01): "rendimento bruto total do
agregado familiar, no ano anterior, não seja superior a 153 300 (euro)"; "três anos, aplicável a
prédios urbanos cujo valor patrimonial tributário não exceda 125 000 (euro)". -/
def art46_eligible (rendimento vpt : Int) : Bool := decide (rendimento ≤ 15330000 ∧ vpt ≤ 12500000)

/-- IMI over the 3 exemption years (scaled), rate `r` (CIMI, a parameter). -/
def art46_imi3 (r rendimento vpt : Int) : Int := if art46_eligible rendimento vpt then 0 else 3 * r * vpt

/-- Earning one more cent above 153 300 € loses the whole exemption: income net of IMI drops. -/
theorem art46_income_cliff (r vpt : Int) (hv : vpt ≤ 12500000) (hbig : 100000 < 3 * r * vpt) :
    100000 * 15330001 - art46_imi3 r 15330001 vpt < 100000 * 15330000 - art46_imi3 r 15330000 vpt := by
  simp [art46_imi3, art46_eligible, hv]; omega

/-- Exemption years when the affectation / request is late.
Source: DL 215/1989 [anexo] art. 46 n.º 7 (vigor 2024-01-01): "a isenção inicia-se no ano da
afetação ou do pedido, ..., cessando, todavia, no ano em que findaria se os prazos tivessem sido
cumpridos". -/
def art46_years (anoPrevisto anoReal : Nat) : Nat := (anoPrevisto + 3) - max anoPrevisto anoReal

theorem art46_years_antitone (p a a' : Nat) (h : a ≤ a') : art46_years p a' ≤ art46_years p a := by
  unfold art46_years; omega

theorem art46_years_le (p a : Nat) : art46_years p a ≤ 3 := by unfold art46_years; omega

/-- `iasAnual` = "valor anual do IAS" (a parameter).
Source: DL 215/1989 [anexo] art. 48 n.º 1 (vigor 1900-01-01): "rendimento bruto total do agregado
familiar não seja superior a 2,3 vezes o valor anual do IAS e o valor patrimonial tributário global
... não exceda 10 vezes o valor anual do IAS". -/
def art48_eligible (rend vpt iasAnual : Int) : Bool :=
  decide (10 * rend ≤ 23 * iasAnual ∧ vpt ≤ 10 * iasAnual)

theorem art48_mono_ias (r v i i' : Int) (h : i ≤ i') (he : art48_eligible r v i = true) :
    art48_eligible r v i' = true := by
  simp [art48_eligible] at *; omega

theorem art48_antitone (r r' v v' i : Int) (hr : r' ≤ r) (hv : v' ≤ v)
    (he : art48_eligible r v i = true) : art48_eligible r' v' i = true := by
  simp [art48_eligible] at *; omega

/-- Scaled. Source: DL 215/1989 [anexo] art. 71 n.º 4 (vigor 2023-10-07): "até ao limite de
(euro) 500, 30 % dos encargos suportados pelo proprietário". -/
def art71_ded (enc : Int) : Int := min (30000 * enc) (100000 * 50000)

theorem art71_saturation_iff (e : Int) : art71_ded e = 100000 * 50000 ↔ 166667 ≤ e := by
  unfold art71_ded; omega

/-- IMI with the rate halved during five years, scaled ×100000 (exact, no rounding).
Source: DL 215/1989 [anexo] art. 44-A n.ºs 1, 6 (vigor 2015-01-05): "redução de 50 % da taxa";
"aplicável pelo período de cinco anos". -/
def art44A_imi (r vpt : Int) (anoDoBeneficio : Nat) : Int :=
  if anoDoBeneficio < 5 then 50000 * (r * vpt) else 100000 * (r * vpt)

/-! ## 6. Individuals: other benefits -/

/-- Source: DL 215/1989 [anexo] art. 39-A n.º 2 (vigor 2023-05-18): "não pode exceder o valor
correspondente à diferença entre o montante anual da remuneração ... e o montante global das
remunerações regulares ... no período de tributação anterior ... e não pode, em qualquer caso,
exceder o valor de (euro) 10 000". -/
def art39A_exempt (comp remAnual remAnterior : Int) : Int :=
  min comp (min (max 0 (remAnual - remAnterior)) 1000000)

theorem art39A_le (c r p : Int) (hc : 0 ≤ c) :
    0 ≤ art39A_exempt c r p ∧ art39A_exempt c r p ≤ c ∧ art39A_exempt c r p ≤ 1000000 := by
  unfold art39A_exempt; omega

/-- Source: DL 215/1989 [anexo] art. 43-C n.º 1 (vigor 2024-01-01): "considerados em 50 % do seu
valor"; n.º 5: "parcialmente isentos de IRS até ao montante correspondente a 20 vezes o valor do
indexante dos apoios sociais". -/
def art43C_taxable (ganho : Int) : Int := 50000 * ganho  -- scaled ×100000, exact
def art43C_exitExempt (ganho ias : Int) : Int := min ganho (20 * ias)

/-- Source: DL 215/1989 [anexo] art. 58-A n.ºs 2, 7 (vigor 2024-01-01): "taxa especial de 20 % ...
durante um prazo de 10 anos consecutivos a partir do ano da sua inscrição como residente"; late
registration: "produz efeitos a partir do ano em que a inscrição seja efetuada e vigora pelo
remanescente período legal". -/
def art58A_year (anoResidencia anoInscricao ano : Nat) : Bool :=
  decide (max anoResidencia anoInscricao ≤ ano ∧ ano < anoResidencia + 10)

theorem art58A_late_shrinks (r i i' y : Nat) (h : i ≤ i') (hy : art58A_year r i' y = true) :
    art58A_year r i y = true := by
  simp [art58A_year] at *; omega

/-- Source: DL 215/1989 [anexo] art. 59-G n.ºs 11–12, 14 (vigor 1900-01-01): "considerados em 50 %
do seu valor"; "aplicável às transmissões e arrendamentos efetuados até 31 de dezembro de 2020 e, no
caso dos rendimentos referidos no n.º 11, tem a duração de 12 anos". -/
def art59G_half (anoContrato ano : Nat) : Bool :=
  decide (anoContrato ≤ 2020 ∧ anoContrato ≤ ano ∧ ano < anoContrato + 12)

theorem art59G_last_year : ∀ c y : Nat, art59G_half c y = true → y ≤ 2031 := by
  intro c y h; simp [art59G_half] at h; omega

/-- Scaled. Source: DL 215/1989 [anexo] art. 74 n.ºs 1–2 (vigor 1900-01-01): "10 % dos prémios ...
até ao limite de (euro) 50 [não casados] ... (euro) 100 [casados]"; "Por cada dependente ... elevados
em (euro) 25". -/
def art74_ded (premios : Int) (casado : Bool) (deps : Nat) : Int :=
  min (10000 * premios) (100000 * ((if casado then 10000 else 5000) + 2500 * deps))

theorem art74_mono_deps (p : Int) (c : Bool) (n m : Nat) (h : n ≤ m) :
    art74_ded p c n ≤ art74_ded p c m := by
  unfold art74_ded; split <;> omega

end Law.EBF.Beneficios
