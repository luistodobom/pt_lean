import Law.Common

/-!
# Estatuto dos Militares das Forças Armadas (EMFAR) — rank ladders, promotion minima, age limits,
# reserve and retirement, unlimited / registered leave, removal from the permanent cadre

## What is formalized
Source act: `DL 90/2015` (Decreto-Lei n.º 90/2015, which approves the EMFAR in its annex; this is
the statute in force — `DL 236/1999`, the previous EMFAR, was replaced by it). Every article is the
consolidated text of `DL 90/2015 [anexo]` at its latest `vigor` in `data/dre.sqlite3`; the promotion
tables of anexos II–IV are in contexts `anexo3` (Anexo II, vigor 1900-01-01), `anexo4` (Anexo III,
vigor 2023-09-05) and `anexo5` (Anexo IV, vigor 2023-09-05).

* Hierarchy and ranks: arts. 26.º n.º 3, 28.º n.º 1, 50.º n.º 2, 128.º n.ºs 3 and 5, 129.º n.º 3,
  130.º n.º 3 (one `Posto` per rung, Navy/Army–Air Force names identified as the statute does).
* Promotion modalities: arts. 51.º–54.º, 197.º n.º 1, 198.º, 229.º, 244.º-B; minimum times in rank:
  arts. 199.º, 230.º, 244.º-C, 251.º n.ºs 1 a)/2 a); time in rank counts only effective service:
  arts. 48.º n.º 2, 49.º, 182.º; licence ⇒ no promotion / preterição: 68.º n.º 1 c), 105.º n.º 8.
* Anexo II (Marinha), III (Exército), IV (Força Aérea): the "tempo mínimo" and "modalidade" columns
  of all 26 class/arm/speciality tables, checked against the articles.
* Exclusion from promotion by choice: art. 185.º; art. 60.º n.º 5; 155.º n.º 2; 158.º n.º 2.
* Reserve: 153.º (incl. n.º 1 c) 40 years of military service + 55 years of age, n.º 2 pilots),
  154.º (age limits by rank and training base), 155.º n.º 1 (maximum time in rank/subcategory),
  159.º n.º 1 (which caps are suspendable), 160.º (120 days), 156.º n.ºs 6, 8, 9.
* Service-time counting: 47.º, 48.º n.º 3 (+10 % for arts. 153.º and 161.º), 104.º n.º 6 (no increase
  for study leave), 119.º n.º 4 (completing 40 years of effective service in reserve).
* Retirement (reforma): 161.º n.º 1 a)–c), n.º 3.
* Unlimited leave: 105.º n.ºs 1, 2, 3, 5, 7, 8; removal from the QP: 171.º n.º 1 c)–e), n.º 2.
* Registered leave: 101.º n.ºs 2–6, 8; marriage leave 100.º; transfer leave 103.º; holidays 96.º
  n.ºs 2, 4; parental-suspension spacing 102.º n.º 3.
* Seniority anticipation on entry: 196.º n.º 2 (officers), 227.º n.º 3 (sergeants).
* Age caps to change category: 232.º n.º 1 b), 244.º-D b).
* RC (contract) ranks and minimum times: 269.º, 270.º n.ºs 1–2.
* Administrative complaints: 109.º n.ºs 1, 3; 110.º n.ºs 2–4.
* Temporary inactivity: 149.º n.º 1 a), n.º 2; 150.º n.º 1; RC/RV special cases 265.º n.º 2.
* Navigation/flight-time equivalence of the embarkation tirocínios: 208.º n.º 6.

Units: ages and times-in-rank in whole **years** (ℕ) for the rank tables (the statute states them
in years); months where the statute uses months (153.º/161.º/48.º arithmetic); days for leave and
procedural deadlines.

## FINDINGS (all proved below)
* `ladder_chain`, `next_iff_prev`, `next_up`: each of the four QP career tracks (officers with a
  master's base, officers with a licentiate base, sergeants, praças) is a single chain under "posto
  seguinte" (art. 50.º n.º 2), climbing exactly one rung per promotion inside the same category.
* `ageLimit_mono`: within every track the reserve age limits of art. 154.º are monotone in rank.
  `ageLimit_lt_reform`, `voluntary_before_limit`: every limit is strictly between the 55 years of
  voluntary reserve (153.º n.º 1 c)) and the 66 years of compulsory retirement (161.º n.º 1 a)).
* `lic_above_mestre`: at every rank a licentiate-base officer has a strictly *higher* age limit than
  a master-base officer (CMG 60 vs 58, CFR 59 vs 57, others 58 vs 57); `licCMG_outlasts`: a
  licentiate coronel stays in the active list longer than master-base COM/BGEN and as long as a
  CALM/MGEN — only VALM and ALM (master track) exceed him.
* `cum_next`: the cumulative minimum times (sum of arts. 199.º / 230.º / 244.º-C) along each chain.
  `reachable_iff`: **reachability of each rank from the entry age** under the age limits — a
  master-base officer entering at ALF/GMAR/STEN at age `a` can, even at the fastest pace, reach
  CMG/COR iff `a < 35` and any flag rank iff `a < 32`; a licentiate-base officer reaches CMG iff
  `a < 37`; a sergeant reaches SMOR iff `a < 37`; a praça reaches CMOR iff `a < 37`.
  Modelling: `a` is the (whole-year) age at the *seniority date* in the entry rank; the fastest
  career promotes on the day each minimum time is completed, ignores vacancies, merit and the other
  conditions, and assumes entry at the bottom rung (ALF/STEN/GMAR, not 2TEN/TEN, 196 n.º 1). A
  seniority anticipation under 196 n.º 2 (§13) moves that date before the actual entry, so in
  terms of the *actual* entry age every frontier rises by the years anticipated.
  `category_change_too_late`: with the 38-year cap of 232.º n.º 1 b) / 244.º-D b) on admission to
  officer courses, a candidate admitted at 37 or 38 can no longer reach the top of the licentiate
  track (the cap itself is therefore not what limits the career).
* `smor_cap_binds_iff`, `cmor_cap_binds_iff`: for the fastest career the 8-year cap of 155.º n.º 1
  f)/g) in SMOR/CMOR (not the 60-year age limit) determines the reserve date iff entry age < 32
  (same reading of the entry age as for `reachable_iff`).
* `fiveYear_operative_iff`: the 161.º n.º 1 b) route (5 years in reserve out of service) can precede
  the 66-year retirement for every rank **except** master-base VALM and ALM (62+5, 65+5 > 66).
  `n3_independent`, `n3_extends`: by 161.º n.º 3 the retirement date of a militar sent early to the
  reserve under 155.º does not depend on the early-transition age, and is strictly later than under
  the reading without n.º 3 whenever the transition was early *and* transition age + 5 < 66
  (otherwise both readings give 66). The model assumes the 5 years out of service run continuously
  from the transition (161 n.º 1 b) also allows interpolated periods).
* `voluntary_service_iff`, `earliest_voluntary`: with the +10 % of 48.º n.º 3, the "40 anos de tempo
  de serviço militar" of 153.º n.º 1 c) are reached after exactly 437 months (36 y 5 m) of effective
  service; voluntary reserve is first possible at max(55 y, entry + 36 y 5 m), so the age requirement
  is the binding one iff service started by 18 y 7 m (`age_binds_iff`). `study_leave_delays`: each
  month of study leave (104.º n.º 6, no increase) can only postpone it. Modelling: only the 10 %
  of 48.º n.º 3 is applied (increases from special legislation, 48.º n.º 4, are ignored); the entry
  age `e` is the start of the counted effective service (48.º n.º 1 d)–g) may count schooling).
* `n4_normal_case`: for every rank whose limit is 57 (all but the top rungs), anybody who entered
  at 18 or later reaches the limit without 40 years of effective service, so the "right to complete
  40 years in reserve" of 119.º n.º 4 is the general case, not an exception.
* `cap155_reading_irrelevant`: 155.º n.º 1 d) can be read (R1) as applying only where CALM/MGEN is
  the top rank or (R2) to every quadro; both readings give the same COM+CALM cap for every quadro
  (where both b) and d) would apply under R2, b) is stricter). `cap155_nested`: in every quadro the
  COM cap + 2 ≤ COM+CALM cap, and COM+CALM cap ≤ general-officer cap where the latter exists
  (only VALM-quadros, 155.º n.º 1 a); for CALM-quadros that part is vacuous). R2's VALM value is
  `min 7 8` by construction, so `cap155_reading_irrelevant` is a short arithmetic check.
* `excl_only_escolha`, `excl_covers_escolha`: every rank listed in art. 185.º (exclusion from
  promotion *by choice*) is one whose next promotion is by choice, and conversely every rank fed into
  a choice promotion is listed — except VALM (promotion to ALM is by nomination, 197.º n.º 2).
  `excl_antitone`: the exclusion period never increases with rank. Note: `modTo .alm = escolha`
  follows 197.º n.º 1 and the anexos (merged "Escolha" cell), although 197.º n.º 2 makes the actual
  promotion to ALM/GEN an appointment; this is why VALM is the stated exception.
* `escolha_upward_closed`: in every category, once promotion to a rank is by choice, promotion to
  every higher rank is by choice (198.º/229.º/244.º-B/197.º n.º 1). `diuturnidade_only`: in the QP
  only promotion to 2TEN/TEN is by diuturnity (in RC every promotion is, 270.º n.º 2 — `rcMod`).
* `anexos_consistent`: all 26 class tables of anexos II–IV (14 distinct column sets) agree with arts. 198.º/199.º/229.º/230.º/
  244.º-B/244.º-C/197.º, *provided the shorter columns are read bottom-aligned*. The tables are
  garbled in the DB: the Navy officers' "tempo mínimo" column has 6 values for 9 ranks and the Air
  Force engineers' "modalidade" column 5 values for 7 ranks. `marinha_unique_alignment`,
  `faEng_unique_alignment`: bottom alignment is the **only** shift consistent with the articles; the
  naive top alignment contradicts arts. 199.º and 198.º (`marinha_top_wrong`, `faEng_top_wrong`).
* `antecip_meets_first_min_*`: the seniority anticipation of 196.º n.º 2 / 227.º n.º 3 alone fulfils
  the first minimum time in rank (2 years ALF; 4 years 2SAR) iff the school organisation plus course
  lasts ≥ 7 years (master), ≥ 5 (licentiate), ≥ 7 (sergeants); `antecip_lic_minus_mestre`: for the
  same course length the licentiate anticipation exceeds the master one by at most 2 years.
* `abate_vs_li`: the minimum effective service for leaving the QP without indemnity (171.º n.º 2) is
  the same as the minimum for unlimited leave (105.º n.º 2) for officers and sergeants, but only half
  of it for praças (4 vs 8 years): a praça with 4–7 years can leave the QP but cannot take leave.
  `li_interrupt_min`: a voluntary interruption (105.º n.º 5) ends the leave no earlier than day 456
  after the grant, unless the CEM authorises an earlier return (not modelled).
  `effTime_licence_invariant`, `calendar_delay`: licence periods (48.º n.º 2 c), 182.º c)) never count
  for time in rank; the earliest diuturnity date moves by exactly their length.
* `registada_count`: since each registered leave is ≥ 1 month and the total ≤ 6 months per 5 years
  (101.º n.ºs 2–3), at most 6 grants fit in a 5-year period, and 6 only if each is exactly 1 month
  (`registada_six_exact`).
* `reclamacao_extends_recurso`: filing a reclamação (109.º) on its last day and getting no decision
  stretches the hierarchical-appeal window (110.º n.º 3 c)) from notification + 30 to notification +
  75 days; it never shortens it. Days are abstract units shared by all these deadlines (the EMFAR
  does not say whether they are business days; the arithmetic holds in either unit).
* `rc_uniform`: in RC each category needs exactly 4 years from its graduated entry rank to its top
  RC rank (270.º n.º 1), whereas the QP officer needs only 2 years in ALF (`rc_slower_than_qp`).

## Deliberately left out
Qualitative conditions (merit, aptitude, functions performed, courses, provas) are modelled only as
Boolean inputs or not at all; embarkation / navigation / flight-hour and function-time columns of the
anexos (except the 208.º n.º 6 equivalence); quantities fixed by portaria / despacho / other laws
(effectives, indemnities, RLSM durations, LSM obligations, public-administration holiday and
bereavement rules); remuneration of the reserve (119.º n.ºs 1–3, depends on the remuneration
statute); evaluation (81.º–90.º); education (75.º–80.º); functional descriptions (204.º, 216.º,
222.º, 235.º, 240.º, 243.º, 248.º, 252.º-C, 252.º-H). Dates are reduced to day/month/year counters.
The general officer ranks have no minimum time in rank in art. 199.º; we use 0 for them.
-/

namespace Law.Militar.EMFAR

/-! ## 1. Categories, ranks, ladders -/

/-- Source: DL 90/2015 [anexo] art. 28 n.º 1 (vigor 1900-01-01) — categorias. -/
inductive Cat | oficiais | sargentos | pracas
  deriving DecidableEq, Repr

/-- One rung per rank; the Navy and Army/Air Force names of the same rung are identified as in
Source: DL 90/2015 [anexo] art. 128 n.º 3 a)–j), n.º 5 f) (GMAR / STEN / ALF share the bottom rung),
art. 129 n.º 3 (vigor 2018-03-03), art. 130 n.º 3 (vigor 2023-09-05). -/
inductive Posto
  | alm | valm | calm | com | cmg | cfr | cten | ten1 | ten2 | alf
  | smor | sch | saj | sar1 | sar2
  | cmor | cab | cadj
  deriving DecidableEq, Repr

namespace Posto

def all : List Posto :=
  [alm, valm, calm, com, cmg, cfr, cten, ten1, ten2, alf, smor, sch, saj, sar1, sar2, cmor, cab, cadj]

theorem mem_all (p : Posto) : p ∈ all := by cases p <;> decide

/-- Source: DL 90/2015 [anexo] art. 28 n.º 1; 128 n.º 3; 129 n.º 3; 130 n.º 3. -/
def cat : Posto → Cat
  | alm | valm | calm | com | cmg | cfr | cten | ten1 | ten2 | alf => .oficiais
  | smor | sch | saj | sar1 | sar2 => .sargentos
  | cmor | cab | cadj => .pracas

/-- Position in the category, "por ordem decrescente de postos".
Source: DL 90/2015 [anexo] art. 26 n.º 3; art. 128 n.º 3; art. 129 n.º 3; art. 130 n.º 3. -/
def grau : Posto → Nat
  | alm => 9 | valm => 8 | calm => 7 | com => 6 | cmg => 5 | cfr => 4 | cten => 3 | ten1 => 2
  | ten2 => 1 | alf => 0
  | smor => 4 | sch => 3 | saj => 2 | sar1 => 1 | sar2 => 0
  | cmor => 2 | cab => 1 | cadj => 0

/-- "A promoção consiste, em regra, na mudança para o posto seguinte da respetiva categoria."
Source: DL 90/2015 [anexo] art. 50 n.º 2 (vigor 1900-01-01). -/
def next : Posto → Option Posto
  | alf => some ten2 | ten2 => some ten1 | ten1 => some cten | cten => some cfr | cfr => some cmg
  | cmg => some com | com => some calm | calm => some valm | valm => some alm | alm => none
  | sar2 => some sar1 | sar1 => some saj | saj => some sch | sch => some smor | smor => none
  | cadj => some cab | cab => some cmor | cmor => none

def prev : Posto → Option Posto
  | ten2 => some alf | ten1 => some ten2 | cten => some ten1 | cfr => some cten | cmg => some cfr
  | com => some cmg | calm => some com | valm => some calm | alm => some valm | alf => none
  | sar1 => some sar2 | saj => some sar1 | sch => some saj | smor => some sch | sar2 => none
  | cab => some cadj | cmor => some cab | cadj => none

end Posto

open Posto

/-- Career tracks of the QP: officers whose base training is a master's degree (art. 128 n.º 3,
154 a)), officers with a licentiate (128 n.º 5, 154 b)), sergeants (129, 154 c)), praças (130, 154 d)). -/
inductive Track | ofMestre | ofLic | sarg | prac
  deriving DecidableEq, Repr

/-- The ranks each track can include, bottom to top.
Source: DL 90/2015 [anexo] art. 128 n.º 3 a)–j) and n.º 5 a)–f) (vigor 1900-01-01);
art. 129 n.º 3 a)–e) (vigor 2018-03-03); art. 130 n.º 3 a)–c) (vigor 2023-09-05). -/
def Track.postos : Track → List Posto
  | .ofMestre => [alf, ten2, ten1, cten, cfr, cmg, com, calm, valm, alm]
  | .ofLic => [alf, ten2, ten1, cten, cfr, cmg]
  | .sarg => [sar2, sar1, saj, sch, smor]
  | .prac => [cadj, cab, cmor]

/-- A list is a promotion chain: each element's `next` is the following one. -/
def chain : List Posto → Bool
  | a :: b :: rest => a.next == some b && chain (b :: rest)
  | _ => true

/-- FINDING (well-formedness): each track is a chain under "posto seguinte", starts at a rank with
no predecessor (entry rank) and, except for the licentiate track (which stops at CMG by art. 128
n.º 5), ends at a rank with no successor. -/
theorem ladder_chain : ∀ t : Track, chain t.postos = true ∧ (t.postos.head?.bind Posto.prev) = none ∧
    (t ≠ .ofLic → (t.postos.getLast?.bind Posto.next) = none) := by
  intro t; cases t <;> decide

theorem next_iff_prev : ∀ p q : Posto, p.next = some q ↔ q.prev = some p := by
  intro p q; cases p <;> cases q <;> decide

/-- Promotion goes exactly one rung up in the same category (art. 50 n.º 2). -/
theorem next_up : ∀ p q : Posto, p.next = some q → q.cat = p.cat ∧ q.grau = p.grau + 1 := by
  intro p q; cases p <;> cases q <;> decide

/-! ## 2. Age limits (art. 154) -/

/-- Limites de idade de passagem à reserva.
Source: DL 90/2015 [anexo] art. 154 a) i)–vi), b) i)–iii), c) i)–ii), d) i)–ii) (vigor 1900-01-01). -/
def ageLimit : Track → Posto → Nat
  | .ofMestre, .alm => 65 | .ofMestre, .valm => 62 | .ofMestre, .calm => 60
  | .ofMestre, .com => 59 | .ofMestre, .cmg => 58 | .ofMestre, _ => 57
  | .ofLic, .cmg => 60 | .ofLic, .cfr => 59 | .ofLic, _ => 58
  | .sarg, .smor => 60 | .sarg, _ => 57
  | .prac, .cmor => 60 | .prac, _ => 57

/-- Compulsory retirement age. Source: DL 90/2015 [anexo] art. 161 n.º 1 a) (vigor 1900-01-01). -/
def reformAge : Nat := 66

/-- Voluntary reserve: age and military-service requirement.
Source: DL 90/2015 [anexo] art. 153 n.º 1 c) (vigor 1900-01-01). -/
def volAge : Nat := 55
def volServiceYears : Nat := 40

/-- FINDING: age limits are monotone in rank inside every track. -/
theorem ageLimit_mono (t : Track) :
    ∀ p ∈ t.postos, ∀ q ∈ t.postos, p.grau ≤ q.grau → ageLimit t p ≤ ageLimit t q := by
  cases t <;> decide

/-- FINDING: every reserve age limit lies strictly between the voluntary-reserve age (153 n.º 1 c))
and the compulsory retirement age (161 n.º 1 a)). -/
theorem ageLimit_lt_reform : ∀ t p, ageLimit t p < reformAge := by
  intro t p; cases t <;> cases p <;> decide

theorem voluntary_before_limit : ∀ t p, volAge < ageLimit t p := by
  intro t p; cases t <;> cases p <;> decide

/-- FINDING: at every rank of the licentiate track the age limit is strictly higher than at the
same rank in the master track. -/
theorem lic_above_mestre : ∀ p ∈ Track.ofLic.postos, ageLimit .ofMestre p < ageLimit .ofLic p := by
  decide

/-- FINDING: a licentiate-base CMG/COR (60) outlasts every master-base rank except VALM and ALM. -/
theorem licCMG_outlasts : ∀ p ∈ Track.ofMestre.postos,
    (ageLimit .ofLic .cmg < ageLimit .ofMestre p ↔ (p = .valm ∨ p = .alm)) := by
  decide

/-! ## 3. Minimum time in rank, modalities, cumulative times -/

/-- Years of permanence in posto `p` required to access the next posto (`none`: no minimum stated).
Source: DL 90/2015 [anexo] art. 199 a)–f) (vigor 1900-01-01); art. 230 b)–e) (vigor 2018-03-03);
art. 244-C a)–b) (vigor 1900-01-01); art. 251 n.º 1 a), n.º 2 a) (vigor 1900-01-01). -/
def minTime : Posto → Option Nat
  | .alf => some 2 | .ten2 => some 4 | .ten1 => some 7 | .cten => some 5 | .cfr => some 4
  | .cmg => some 4
  | .sar2 => some 4 | .sar1 => some 7 | .saj => some 5 | .sch => some 4
  | .cadj => some 5 | .cab => some 15
  | _ => none

/-- Modalities of promotion. Source: DL 90/2015 [anexo] art. 51 a)–e) (vigor 1900-01-01). -/
inductive Mod | diuturnidade | antiguidade | escolha | distincao | excecional
  deriving DecidableEq, Repr

/-- Ordinary modality of promotion *to* posto `p` (`none` = entry rank).
Source: DL 90/2015 [anexo] art. 197 n.º 1 (promoções a oficial general e de oficiais generais por
escolha); art. 198 a)–e) (vigor 1900-01-01); art. 229 a)–d) (vigor 2018-03-03); art. 244-B a)–b). -/
def modTo : Posto → Option Mod
  | .alm | .valm | .calm | .com => some .escolha
  | .cmg | .cfr | .cten => some .escolha
  | .ten1 => some .antiguidade
  | .ten2 => some .diuturnidade
  | .smor | .sch | .saj => some .escolha
  | .sar1 => some .antiguidade
  | .cmor => some .escolha
  | .cab => some .antiguidade
  | _ => none

/-- Cumulative minimum years from the entry rank of the category (general ranks: 0 per step). -/
def cum : Posto → Nat
  | .alf => 0 | .ten2 => 2 | .ten1 => 6 | .cten => 13 | .cfr => 18 | .cmg => 22
  | .com => 26 | .calm => 26 | .valm => 26 | .alm => 26
  | .sar2 => 0 | .sar1 => 4 | .saj => 11 | .sch => 16 | .smor => 20
  | .cadj => 0 | .cab => 5 | .cmor => 20

/-- `cum` is exactly the running sum of the statutory minimum times along `next`. -/
theorem cum_next : ∀ p q : Posto, p.next = some q → cum q = cum p + (minTime p).getD 0 := by
  intro p q; cases p <;> cases q <;> decide

theorem cum_entry : ∀ p : Posto, p.prev = none → cum p = 0 := by
  intro p; cases p <;> decide

/-- Every rank that has a successor and is not a general-officer rank has a minimum time; exactly
the general-officer feeders (COM, CALM, VALM) lack one in art. 199. -/
theorem minTime_gap : ∀ p : Posto, (p.next.isSome ∧ (minTime p).isNone) ↔ (p = .com ∨ p = .calm ∨ p = .valm) := by
  intro p; cases p <;> decide

/-- FINDING: in every category, promotion by choice is upward closed. -/
theorem escolha_upward_closed : ∀ p q : Posto, p.cat = q.cat → p.grau ≤ q.grau →
    modTo p = some .escolha → modTo q = some .escolha := by
  intro p q; cases p <;> cases q <;> decide

/-- QP only (RC promotions are all by diuturnity, `rcMod`). Diuturnity only for the first promotion of the officer category (198 e)); in the sergeant
category it was revoked (229 e) revogada) and praças have none (244-B). -/
theorem diuturnidade_only : ∀ p : Posto, modTo p = some .diuturnidade ↔ p = .ten2 := by
  intro p; cases p <;> decide

/-! ## 4. Reachability of ranks under the age limits -/

/-- Fastest-career reachability: entering the bottom of track `t` at age `a` (age at the seniority
date of the entry rank, which 196 n.º 2 / 227 n.º 3 may place before the actual entry), every intermediate rank
`q` must be left (at age `a + cum q + minTime q`) strictly before its age limit (153 n.º 1 a)). -/
def reachable (t : Track) (a : Nat) (p : Posto) : Prop :=
  ∀ q ∈ t.postos, q.grau < p.grau → a + cum q + (minTime q).getD 0 < ageLimit t q

/-- Maximal (exclusive) entry age for reaching the non-entry rank `p` in track `t`. -/
def maxEntry : Track → Posto → Nat
  | .ofMestre, .ten2 => 55 | .ofMestre, .ten1 => 51
  | .ofMestre, .cten => 44 | .ofMestre, .cfr => 39 | .ofMestre, .cmg => 35
  | .ofMestre, .com => 32 | .ofMestre, .calm => 32 | .ofMestre, .valm => 32
  | .ofMestre, .alm => 32
  | .ofLic, .ten2 => 56 | .ofLic, .ten1 => 52 | .ofLic, .cten => 45
  | .ofLic, .cfr => 40 | .ofLic, .cmg => 37
  | .sarg, .sar1 => 53 | .sarg, .saj => 46 | .sarg, .sch => 41
  | .sarg, .smor => 37
  | .prac, .cab => 52 | .prac, .cmor => 37
  | _, _ => 0

/-- FINDING: exact reachability frontier of every rank of every track, for every entry age. -/
theorem reachable_iff (t : Track) (p : Posto) (hp : p ∈ t.postos) (hn : p.prev.isSome) (a : Nat) :
    reachable t a p ↔ a < maxEntry t p := by
  cases t <;> cases p <;>
    simp_all [Track.postos, reachable, maxEntry, Posto.grau, Posto.prev, cum, minTime, ageLimit] <;> omega

/-- The entry rank of every track is trivially reachable. -/
theorem reachable_entry (t : Track) (a : Nat) : ∀ p ∈ t.postos, p.prev = none → reachable t a p := by
  intro p hp hn q _ hq
  cases t <;> cases p <;> cases q <;> simp_all [Track.postos, Posto.grau, Posto.prev]

/-- FINDING: the 38-year cap on admission to officer courses (232 n.º 1 b), 244-D b)) is never the
real constraint for the top of the licentiate track: from entry age 37 on, CMG is unreachable. -/
theorem category_change_too_late (a : Nat) (h : 37 ≤ a) : ¬ reachable .ofLic a .cmg := by
  rw [reachable_iff .ofLic .cmg (by decide) (by decide)]; simp [maxEntry]; omega

/-- Age cap on admission to courses giving access to a higher category.
Source: DL 90/2015 [anexo] art. 232 n.º 1 b); art. 244-D b) (vigor 1900-01-01). -/
def courseAgeCap : Nat := 38

/-- Maximum time in SMOR / CMOR. Source: DL 90/2015 [anexo] art. 155 n.º 1 f), g). -/
def capTopNCO : Nat := 8

/-- Reserve age of a militar who reached the top rank (SMOR or CMOR, limit 60) at age `s`:
whichever of 153 n.º 1 a) (age limit) and b) (maximum time, 155 n.º 1 f)/g)) comes first. -/
def topReserveAge (s : Nat) : Nat := min 60 (s + capTopNCO)

/-- FINDING: in the fastest sergeant career (entry `a`, SMOR at `a + 20`) the 8-year cap, not the
age limit, sends him to the reserve iff `a < 32`. -/
theorem smor_cap_binds_iff (a : Nat) :
    (a + cum .smor + capTopNCO < ageLimit .sarg .smor) ↔ a < 32 := by
  simp [cum, capTopNCO, ageLimit]; omega

theorem cmor_cap_binds_iff (a : Nat) :
    (a + cum .cmor + capTopNCO < ageLimit .prac .cmor) ↔ a < 32 := by
  simp [cum, capTopNCO, ageLimit]; omega

/-! ## 5. Maximum time in rank (155) and the reading of 155 n.º 1 d) -/

/-- Top posto of the quadro especial (decides which alínea of 155 n.º 1 applies). -/
inductive Topo | valm | calm | cmg | cfr
  deriving DecidableEq, Repr

/-- Cap on years in COM/BGEN. Source: DL 90/2015 [anexo] art. 155 n.º 1 c), e). -/
def capCom : Topo → Option Nat
  | .valm => some 5 | .calm => some 6 | _ => none

/-- Cap on cumulative years in COM + CALM, reading R1 of 155 n.º 1 d) (the closing clause "nos casos
em que estes postos sejam os mais elevados" qualifies all of d)).
Source: DL 90/2015 [anexo] art. 155 n.º 1 b), d). -/
def capComCalmR1 : Topo → Option Nat
  | .valm => some 7 | .calm => some 8 | _ => none

/-- Reading R2: the 8 years of d) for COM + CALM apply to every quadro that has those ranks, so in a
VALM-quadro both b) (7) and d) (8) apply and the stricter governs. -/
def capComCalmR2 : Topo → Option Nat
  | .valm => some (min 7 8) | .calm => some 8 | _ => none

/-- Cap on years as general officer. Source: DL 90/2015 [anexo] art. 155 n.º 1 a). -/
def capGeneral : Topo → Option Nat
  | .valm => some 10 | _ => none

/-- Cap on years in CMG/CFR when it is the top rank. Source: DL 90/2015 [anexo] art. 155 n.º 1 d). -/
def capTopOfficer : Topo → Option Nat
  | .cmg => some 8 | .cfr => some 8 | _ => none

/-- FINDING: the ambiguity of 155 n.º 1 d) is harmless — both readings give the same cap. -/
theorem cap155_reading_irrelevant : ∀ t : Topo, capComCalmR1 t = capComCalmR2 t := by
  intro t; cases t <;> decide

/-- FINDING: caps are nested and leave room in CALM: COM cap + 2 ≤ COM+CALM cap ≤ general cap. -/
theorem cap155_nested : ∀ t : Topo, ∀ c cc, capCom t = some c → capComCalmR1 t = some cc →
    c + 2 ≤ cc ∧ ∀ g, capGeneral t = some g → cc ≤ g := by
  intro t c cc; cases t <;> simp [capCom, capComCalmR1, capGeneral] <;> omega

/-- Which 155 n.º 1 alíneas allow suspension of the transition (vacancy pending).
Source: DL 90/2015 [anexo] art. 159 n.º 1 ("alíneas a) a c) e e) do n.º 1 do artigo 155.º"). -/
def suspendible : Char → Bool
  | 'a' | 'b' | 'c' | 'e' => true
  | _ => false

theorem suspendible_not_d : suspendible 'd' = false ∧ suspendible 'f' = false ∧ suspendible 'g' = false := by
  decide

/-! ## 6. Exclusion from promotion by choice (185) -/

/-- Years passed over by more modern militares after which the militar is excluded from
promotion by choice. Source: DL 90/2015 [anexo] art. 185 a)–d) (vigor 1900-01-01). -/
def exclPeriod : Posto → Option Nat
  | .calm | .com => some 2
  | .cmg => some 2
  | .cfr | .sch => some 3
  | .cten | .ten1 | .saj | .sar1 | .cab => some 4
  | _ => none

/-- FINDING: art. 185 only lists ranks whose next promotion is by choice. -/
theorem excl_only_escolha : ∀ p : Posto, ∀ n, exclPeriod p = some n →
    ∃ q, p.next = some q ∧ modTo q = some .escolha := by
  intro p n; cases p <;> simp [exclPeriod, Posto.next, modTo]

/-- FINDING: conversely every choice-feeder is listed in art. 185, except VALM (→ ALM by
nomination, 197 n.º 2). -/
theorem excl_covers_escolha : ∀ p q : Posto, p.next = some q → modTo q = some .escolha →
    (exclPeriod p).isSome ∨ p = .valm := by
  intro p q; cases p <;> cases q <;> decide

/-- FINDING: within a category the exclusion period never increases with rank. -/
theorem excl_antitone : ∀ p q : Posto, ∀ m n, p.cat = q.cat → p.grau ≤ q.grau →
    exclPeriod p = some m → exclPeriod q = some n → n ≤ m := by
  intro p q m n; cases p <;> cases q <;> simp [Posto.cat, Posto.grau, exclPeriod] <;> omega

/-- Transition to reserve on 31 December of the year of exclusion (155 n.º 2, 158 n.º 2);
exclusion for lack of absolute merit in two years (60 n.º 5). -/
def exclusionReserveDate (y : Nat) : Date := ⟨y, 12, 31⟩
def meritFailuresForExclusion : Nat := 2

/-! ## 7. Anexos II–IV: the promotion tables -/

/-- One table of anexos II–IV, transcribed column by column as stored in the DB: `postos` is the
"Para promoção a" column (top to bottom), `tempos` the "tempo mínimo (de permanência no posto
anterior)" column, `named` the posto named in "N anos em X" (Army / Air Force tables only), `mods`
the "modalidade de promoção" column. Several columns are shorter than `postos` in the DB. -/
structure Tab where
  postos : List Posto
  tempos : List Nat
  named : List Posto
  mods : List Mod
  deriving Repr

open Mod in
/-- Source: DL 90/2015 [anexo3] Anexo II, "Oficiais da Marinha", classe Marinha (vigor 1900-01-01). -/
def tMarinha : Tab := ⟨[.alm, .valm, .calm, .com, .cmg, .cfr, .cten, .ten1, .ten2], [4, 4, 5, 7, 4, 2], [],
  [escolha, escolha, escolha, escolha, escolha, escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo3] Anexo II, "Oficiais da Marinha", classes Engenheiros navais,
Administração naval, Fuzileiros, Médicos Navais (identical columns) (vigor 1900-01-01). -/
def tMarinhaCalm : Tab := ⟨[.calm, .com, .cmg, .cfr, .cten, .ten1, .ten2], [4, 4, 5, 7, 4, 2], [],
  [escolha, escolha, escolha, escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo3] Anexo II, classes Técnicos superiores navais, Serviço técnico,
Técnico de saúde (identical columns) (vigor 1900-01-01). -/
def tMarinhaCmg : Tab := ⟨[.cmg, .cfr, .cten, .ten1, .ten2], [4, 5, 7, 4, 2], [],
  [escolha, escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo3] Anexo II, "Sargentos da Marinha" (both class groups) (vigor 1900-01-01). -/
def tMarinhaSarg : Tab := ⟨[.smor, .sch, .saj, .sar1], [4, 5, 7, 4], [], [escolha, escolha, escolha, antiguidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo3] Anexo II, "Praças na Marinha" (vigor 1900-01-01). -/
def tMarinhaPrac : Tab := ⟨[.cmor, .cab], [15, 5], [], [escolha, antiguidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo4] Anexo III, "Oficiais do Exército", Corpo de oficiais generais
(General / Tenente-general / Major-general: one merged "Escolha" cell; Brigadeiro-general:
"4 anos em COR", "Escolha") (vigor 2023-09-05). -/
def tExGen : Tab := ⟨[.alm, .valm, .calm], [], [], [escolha]⟩
open Mod in
def tExBgen : Tab := ⟨[.com], [4], [.cmg], [escolha]⟩

open Mod in
/-- Source: DL 90/2015 [anexo4] Anexo III, "Oficiais do Exército": Armas; Serviços; Juristas …
técnicos de saúde (identical columns: "4 anos em TCOR / 5 anos em MAJ / 7 anos em CAP / 4 anos em
TEN / 2 anos em ALF") (vigor 2023-09-05). Same columns: Anexo IV Navegadores, técnicos e polícia aérea. -/
def tExArmas : Tab := ⟨[.cmg, .cfr, .cten, .ten1, .ten2], [4, 5, 7, 4, 2], [.cfr, .cten, .ten1, .ten2, .alf],
  [escolha, escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo4] Anexo III and [anexo5] Anexo IV, Chefes de banda de música
(Anexo IV prints "5 MAJ" without "anos em") (vigor 2023-09-05). -/
def tBanda : Tab := ⟨[.cfr, .cten, .ten1, .ten2], [5, 7, 4, 2], [.cten, .ten1, .ten2, .alf],
  [escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo4] Anexo III "Sargentos do Exército" and [anexo5] Anexo IV "Sargentos da
Força Aérea" ("4 anos em SCH / 5 anos em SAJ / 7 anos em 1SAR / 4 anos em 2SAR") (vigor 2023-09-05). -/
def tSargNamed : Tab := ⟨[.smor, .sch, .saj, .sar1], [4, 5, 7, 4], [.sch, .saj, .sar1, .sar2],
  [escolha, escolha, escolha, antiguidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo4] Anexo III "Praças do Exército" and [anexo5] Anexo IV "Praças da Força
Aérea" (Cabo-mor / Cabo-de-secção: 15 / 5; Escolha / Antiguidade) (vigor 2023-09-05). -/
def tPracNamed : Tab := ⟨[.cmor, .cab], [15, 5], [], [escolha, antiguidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo5] Anexo IV, Pilotos aviadores (General … Major-general: merged
"Escolha"; Brigadeiro-general … Tenente) (vigor 2023-09-05). -/
def tFaPilGen : Tab := ⟨[.alm, .valm, .calm], [], [], [escolha]⟩
open Mod in
def tFaPil : Tab := ⟨[.com, .cmg, .cfr, .cten, .ten1, .ten2], [4, 4, 5, 7, 4, 2],
  [.cmg, .cfr, .cten, .ten1, .ten2, .alf], [escolha, escolha, escolha, escolha, antiguidade, diuturnidade]⟩

open Mod in
/-- Source: DL 90/2015 [anexo5] Anexo IV, "Engenheiros, médicos, administração aeronáutica, juristas
e psicólogos": 7 ranks (Major-general … Tenente), 6 tempos, only 5 modalities (vigor 2023-09-05). -/
def tFaEng : Tab := ⟨[.calm, .com, .cmg, .cfr, .cten, .ten1, .ten2], [4, 4, 5, 7, 4, 2],
  [.cmg, .cfr, .cten, .ten1, .ten2, .alf], [escolha, escolha, escolha, antiguidade, diuturnidade]⟩

/-- All tables (26 class tables of the anexos, identical column sets grouped). -/
def allTabs : List Tab :=
  [tMarinha, tMarinhaCalm, tMarinhaCmg, tMarinhaSarg, tMarinhaPrac, tExGen, tExBgen, tExArmas, tBanda,
   tSargNamed, tPracNamed, tFaPilGen, tFaPil, tFaEng]

/-- Reading of a short column: aligned with the bottom rows of `postos`, shifted by `k` rows. -/
def shiftZip {β} (xs : List Posto) (k : Nat) (ys : List β) : List (Posto × β) := (xs.drop k).zip ys
def alignBottom {β} (xs : List Posto) (ys : List β) : List (Posto × β) := shiftZip xs (xs.length - ys.length) ys

def temposOK (l : List (Posto × Nat)) : Bool :=
  l.all fun (q, t) => match q.prev with
    | some p => minTime p == some t
    | none => false
def namedOK (l : List (Posto × Posto)) : Bool := l.all fun (q, n) => q.prev == some n
def modsOK (l : List (Posto × Mod)) : Bool := l.all fun (q, m) => modTo q == some m
/-- The rows left without a tempo by the bottom alignment are exactly rows whose feeder rank has no
minimum time in the articles. -/
def temposComplete (tb : Tab) : Bool :=
  (tb.postos.take (tb.postos.length - tb.tempos.length)).all fun q => match q.prev with
    | some p => (minTime p).isNone
    | none => true

/-- FINDING: read bottom-aligned, every table of anexos II–IV agrees with arts. 197–199, 229–230,
244-B, 244-C (tempos, named feeder ranks and modalities), and leaves blank only the general ranks. -/
theorem anexos_consistent : ∀ tb ∈ allTabs,
    temposOK (alignBottom tb.postos tb.tempos) = true ∧
    namedOK (alignBottom tb.postos tb.named) = true ∧
    modsOK (alignBottom tb.postos tb.mods) = true ∧
    temposComplete tb = true := by
  decide

/-- FINDING: for the Navy officers' table the bottom alignment is the only consistent one. -/
theorem marinha_unique_alignment :
    ∀ k, k < 4 → (temposOK (shiftZip tMarinha.postos k tMarinha.tempos) = true ↔ k = 3) := by
  decide

theorem marinha_top_wrong : temposOK (shiftZip tMarinha.postos 0 tMarinha.tempos) = false := by decide

/-- FINDING: for the Air Force engineers' table (7 ranks, 5 modalities) only the bottom alignment
agrees with art. 198; the top alignment would make TCOR "antiguidade" and MAJ "diuturnidade". -/
theorem faEng_unique_alignment :
    ∀ k, k < 3 → (modsOK (shiftZip tFaEng.postos k tFaEng.mods) = true ↔ k = 2) := by
  decide

theorem faEng_top_wrong : modsOK (shiftZip tFaEng.postos 0 tFaEng.mods) = false := by decide

/-- Flight time counts four times navigation time.
Source: DL 90/2015 [anexo] art. 208 n.º 6 (vigor 2018-03-03). -/
def navEquiv (navHours flightHours : Nat) : Nat := navHours + 4 * flightHours

/-- A navigation requirement `N` is met by flight time alone iff `f ≥ ⌈N/4⌉`. -/
theorem flight_only_iff (N f : Nat) : N ≤ navEquiv 0 f ↔ (N + 3) / 4 ≤ f := by
  simp [navEquiv]; omega

/-! ## 8. Reserve and retirement: service-time arithmetic (47, 48, 104, 119, 153, 161) -/

/-- Military service time in tenths of a month: effective service increased by 10 % (48 n.º 3),
except study-leave months, which count without increase (104 n.º 6).
Source: DL 90/2015 [anexo] art. 47; art. 48 n.º 3; art. 104 n.º 6 (vigor 1900-01-01). -/
def milTenths (effMonths studyMonths : Nat) : Nat := 11 * (effMonths - studyMonths) + 10 * studyMonths

/-- Voluntary reserve (153 n.º 1 c), n.º 2): written request after 40 years of military service and
55 years of age (age requirement not applicable to pilots aviadores). Ages in months. -/
def volReserveOK (ageMonths effMonths studyMonths : Nat) (pilot : Bool) : Prop :=
  (pilot = true ∨ 12 * volAge ≤ ageMonths) ∧ 10 * (12 * volServiceYears) ≤ milTenths effMonths studyMonths

/-- FINDING: without study leave, 40 years of military service = 437 months (36 y 5 m) effective. -/
theorem voluntary_service_iff (m : Nat) : 10 * (12 * volServiceYears) ≤ milTenths m 0 ↔ 437 ≤ m := by
  simp [milTenths, volServiceYears]; omega

/-- FINDING: entering at age `e` (months) with continuous service, voluntary reserve is possible
exactly from max(55 y, e + 36 y 5 m). -/
theorem earliest_voluntary (e t : Nat) :
    volReserveOK (e + t) t 0 false ↔ 437 ≤ t ∧ 660 ≤ e + t := by
  simp [volReserveOK, milTenths, volAge, volServiceYears]; omega

theorem age_binds_iff (e : Nat) : e + 437 ≤ 660 ↔ e ≤ 223 := by omega

/-- Pilots: only the service condition. -/
theorem pilot_voluntary (a t : Nat) : volReserveOK a t 0 true ↔ 437 ≤ t := by
  simp [volReserveOK, milTenths, volServiceYears]; omega

/-- FINDING: study-leave months can only postpone voluntary reserve. -/
theorem study_leave_delays (a e s s' : Nat) (p : Bool) (h : s ≤ s') (h' : s' ≤ e) :
    volReserveOK a e s' p → volReserveOK a e s p := by
  simp only [volReserveOK, milTenths, volAge, volServiceYears]
  intro ⟨h1, h2⟩; exact ⟨h1, by omega⟩

/-- FINDING: art. 119 n.º 4 (complete 40 years of *effective* service in reserve) is the general
case at the 57-year limit: whoever entered at 18 or later has < 40 years there. -/
theorem n4_normal_case : ∀ t p e, ageLimit t p = 57 → 18 ≤ e → ageLimit t p - e < volServiceYears := by
  intro t p e h he; rw [h]; simp [volServiceYears]; omega

/-- Years in reserve out of service after which retirement follows (161 n.º 1 b)). -/
def reserveOutYears : Nat := 5
/-- Age from which retirement may be requested (161 n.º 1 c)). -/
def reformRequestAge : Nat := 60

/-- Retirement age, for a militar in reserve out of service continuously since age `r`, whose
rank age limit is `L`: 161 n.º 1 a) or b), the 5 years counted from `max r L` (n.º 3, when the
transition was early under 155) — or from `r` under the reading without n.º 3.
Source: DL 90/2015 [anexo] art. 161 n.º 1 a), b), n.º 3 (vigor 1900-01-01). -/
def reformAt (L r : Nat) : Nat := min reformAge (max r L + reserveOutYears)
def reformAtNoN3 (r : Nat) : Nat := min reformAge (r + reserveOutYears)

/-- FINDING: the 5-year route precedes 66 for every rank except master-base VALM and ALM. -/
theorem fiveYear_operative_iff : ∀ t, ∀ p ∈ t.postos,
    (ageLimit t p + reserveOutYears < reformAge ↔ ¬ (t = .ofMestre ∧ (p = .valm ∨ p = .alm))) := by
  intro t; cases t <;> decide

/-- FINDING: with n.º 3 the retirement age does not depend on the early transition age. -/
theorem n3_independent (L r r' : Nat) (h : r ≤ L) (h' : r' ≤ L) : reformAt L r = reformAt L r' := by
  simp [reformAt]; omega

/-- … and it is strictly later than without n.º 3 whenever the transition was early and the
5-year route is operative. -/
theorem n3_extends (L r : Nat) (h : r < L) (hL : r + reserveOutYears < reformAge) :
    reformAtNoN3 r < reformAt L r := by
  simp [reformAt, reformAtNoN3, reserveOutYears, reformAge] at *; omega

theorem reformAt_le_66 (L r : Nat) : reformAt L r ≤ reformAge := by simp [reformAt]; omega

/-- Reserve on duty in organisms under MDN tutelage: at most 3 years, not extendable (156 n.º 6);
60 days' notice for convocation (156 n.º 8); one year before returning to duty after voluntary
transition (156 n.º 9). Source: DL 90/2015 [anexo] art. 156 n.ºs 6, 8, 9 (vigor 1900-01-01). -/
def reserveDutyMaxYears : Nat := 3
def convocationNoticeDays : Nat := 60
def canRequestReturn (daysSinceTransition : Nat) : Bool := 365 ≤ daysSinceTransition

/-- ALM/GEN who ceases the functions: reserve 120 days later unless appointed before.
Source: DL 90/2015 [anexo] art. 160 (vigor 1900-01-01). -/
def almReserveDay (cessation : Nat) (appointedOn : Option Nat) : Option Nat :=
  match appointedOn with
  | some d => if d < cessation + 120 then none else some (cessation + 120)
  | none => some (cessation + 120)

theorem almReserve_never_before (c : Nat) (o : Option Nat) (d : Nat) (h : almReserveDay c o = some d) :
    d = c + 120 := by
  unfold almReserveDay at h; split at h
  · split at h <;> simp_all
  · simp_all

/-! ## 9. Unlimited leave (105), removal from the QP (171), time in rank (48, 49, 182) -/

/-- Minimum effective service after entry in the QP for unlimited leave.
Source: DL 90/2015 [anexo] art. 105 n.º 2 (vigor 1900-01-01). -/
def liThreshold (pilot : Bool) : Nat := if pilot then 14 else 8

/-- Minimum effective service after entry in the QP to be removed on request without indemnity
(below it, removal requires an indemnity). Source: DL 90/2015 [anexo] art. 171 n.º 1 c)–d), n.º 2 a)–b)
(vigor 1900-01-01). -/
def abateThreshold (c : Cat) (pilot : Bool) : Nat :=
  match c with
  | .pracas => 4
  | _ => if pilot then 14 else 8

/-- Unlimited leave: minimum length 1 year (105 n.º 1); refusal restricted from 22 years of
effective service (105 n.º 3); maximum 10 years in the active list (105 n.º 7); removal after more
than 10 years without right to reserve (171 n.º 1 e)). -/
def liMinYears : Nat := 1
def liRestrictedRefusal (effYears : Nat) : Bool := 22 ≤ effYears
def liMaxYears : Nat := 10
def abateLiYears : Nat := 10

/-- Pilots of the praça category do not exist (pilots are officers, 221 n.º 1); for the other
categories the comparison is: -/
theorem abate_vs_li : ∀ (c : Cat) (pilot : Bool), (c ≠ .pracas ∨ pilot = false) →
    abateThreshold c pilot ≤ liThreshold pilot ∧
    (abateThreshold c pilot = liThreshold pilot ↔ c ≠ .pracas) := by
  intro c pilot; cases c <;> cases pilot <;> decide

/-- 105 n.º 7 and 171 n.º 1 e) use the same 10-year bound. -/
theorem li_bounds_agree : liMaxYears = abateLiYears := rfl

/-- Voluntary interruption (105 n.º 5): only when the leave was granted more than one year ago;
return 90 days after the communication (or earlier if authorised). Day counts from the grant. -/
def canInterrupt (commDay : Nat) : Bool := 365 < commDay
def returnDay (commDay : Nat) : Nat := commDay + 90

/-- FINDING: an interruption on the militar's initiative (without early authorisation) ends the leave
no earlier than day 456 after the grant. -/
theorem li_interrupt_min (c : Nat) (h : canInterrupt c = true) : 456 ≤ returnDay c := by
  simp [canInterrupt, returnDay] at *; omega

/-- A service history in rank: segments of days, `true` = effective service (48 n.º 1), `false` =
not counted (licença ilimitada / registada, ausência ilegítima, … : 48 n.º 2, 182). -/
def effDays : List (Nat × Bool) → Nat
  | [] => 0
  | (d, b) :: r => (if b then d else 0) + effDays r
def calDays : List (Nat × Bool) → Nat
  | [] => 0
  | (d, _) :: r => d + calDays r
def leaveDays : List (Nat × Bool) → Nat
  | [] => 0
  | (d, b) :: r => (if b then 0 else d) + leaveDays r

/-- Time in rank for promotion counts only effective service from the seniority date.
Source: DL 90/2015 [anexo] art. 49; art. 48 n.º 2 b), c); art. 182 c) (vigor 1900-01-01). -/
def timeInRankOK (p : Posto) (h : List (Nat × Bool)) : Bool :=
  match minTime p with
  | some y => 365 * y ≤ effDays h
  | none => true

/-- FINDING: inserting a licence period anywhere does not change time in rank. -/
theorem effTime_licence_invariant (h₁ h₂ : List (Nat × Bool)) (L : Nat) :
    effDays (h₁ ++ (L, false) :: h₂) = effDays (h₁ ++ h₂) := by
  induction h₁ with
  | nil => simp [effDays]
  | cons x r ih => obtain ⟨d, b⟩ := x; simp [effDays, ih]

/-- FINDING: calendar time = effective time + non-counted time; so the earliest diuturnity date
moves by exactly the length of the licences. -/
theorem calendar_delay (h : List (Nat × Bool)) : calDays h = effDays h + leaveDays h := by
  induction h with
  | nil => rfl
  | cons x r ih => obtain ⟨d, b⟩ := x; cases b <;> simp [calDays, effDays, leaveDays, ih] <;> omega

/-! ## 10. Other leaves (96, 100, 101, 102, 103) -/

/-- Registered leave of a QP militar: never imposed, ≤ 6 months per 5-year period, each grant
≥ 1 month (months). Source: DL 90/2015 [anexo] art. 101 n.ºs 2–3 (vigor 1900-01-01). -/
def registadaQPok (grants : List Nat) : Prop := (∀ g ∈ grants, 1 ≤ g) ∧ grants.sum ≤ 6

theorem length_le_sum (l : List Nat) (h : ∀ g ∈ l, 1 ≤ g) : l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x r ih =>
    simp only [List.length_cons, List.sum_cons]
    have hx := h x (by simp)
    have := ih (fun g hg => h g (by simp [hg]))
    omega

/-- FINDING: at most 6 registered leaves fit in a 5-year period. -/
theorem registada_count (gs : List Nat) (h : registadaQPok gs) : gs.length ≤ 6 :=
  Nat.le_trans (length_le_sum gs h.1) h.2

theorem all_one_of_sum_le_length (l : List Nat) (h : ∀ g ∈ l, 1 ≤ g) (hs : l.sum ≤ l.length) :
    ∀ g ∈ l, g = 1 := by
  induction l with
  | nil => simp
  | cons x r ih =>
    simp only [List.length_cons, List.sum_cons] at hs
    have hx := h x (by simp)
    have hr : ∀ g ∈ r, 1 ≤ g := fun g hg => h g (by simp [hg])
    have := length_le_sum r hr
    intro g hg
    rcases List.mem_cons.mp hg with rfl | hg'
    · omega
    · exact ih hr (by omega) g hg'

/-- FINDING: 6 grants in one 5-year period are possible only if each lasts exactly 1 month. -/
theorem registada_six_exact (gs : List Nat) (h : registadaQPok gs) (h6 : gs.length = 6) :
    ∀ g ∈ gs, g = 1 :=
  all_one_of_sum_le_length gs h.1 (by have := h.2; omega)

/-- RC: ≤ 3 months per 3 years; RV: ≤ 30 days; service prolonged by the leave; no pay, not
effective service. Source: DL 90/2015 [anexo] art. 101 n.ºs 4, 5, 6, 8 (vigor 1900-01-01). -/
def registadaRCmaxMonths : Nat := 3
def registadaRVmaxDays : Nat := 30
def rcEndDay (start duration leave : Nat) : Nat := start + duration + leave

/-- The prolongation of 101 n.º 6 exactly restores the contracted effective service. -/
theorem rc_prolongation_exact (start dur leave : Nat) :
    rcEndDay start dur leave - start - leave = dur := by
  simp [rcEndDay]; omega

/-- Marriage leave: 15 consecutive days, requested ≥ 15 days in advance.
Source: DL 90/2015 [anexo] art. 100 a) (vigor 1900-01-01). -/
def casamentoRequestOK (reqDay startDay : Nat) : Bool := reqDay + 15 ≤ startDay
def casamentoDays : Nat := 15

/-- Transfer leave. Source: DL 90/2015 [anexo] art. 103 n.ºs 1–2 (vigor 2018-03-03). -/
inductive TransferKind | continental | ilhas | estrangeiro
  deriving DecidableEq, Repr

def transferLeave (km : Nat) (moved : Bool) (k : TransferKind) : Nat :=
  if 50 < km ∧ moved = true then (match k with | .continental => 10 | _ => 15) else 0

theorem transferLeave_iff (km : Nat) (moved : Bool) (k : TransferKind) :
    0 < transferLeave km moved k ↔ 50 < km ∧ moved = true := by
  unfold transferLeave; split <;> simp_all <;> cases k <;> simp

theorem transferLeave_mono_km (km km' : Nat) (moved : Bool) (k : TransferKind) (h : km ≤ km') :
    transferLeave km moved k ≤ transferLeave km' moved k := by
  unfold transferLeave
  cases moved <;> cases k <;> simp <;> split <;> split <;> omega

/-- Holidays: only after 6 months of effective service (96 n.º 4); holidays not taken for
operational reasons may be taken in the 2 following years (96 n.º 2).
Source: DL 90/2015 [anexo] art. 96 n.ºs 2, 4 (vigor 1900-01-01). -/
def feriasAllowed (serviceMonths : Nat) : Bool := 6 ≤ serviceMonths
def feriasLastYear (yearDue : Nat) : Nat := yearDue + 2

/-- Parental rights of two militares: a second suspension only ≥ 10 days after the end of the first.
Source: DL 90/2015 [anexo] art. 102 n.º 3 (vigor 2018-03-03). -/
def secondSuspensionOK (endFirst startSecond : Nat) : Bool := endFirst + 10 ≤ startSecond

/-- Two admissible consecutive suspensions never overlap. -/
theorem suspensions_disjoint (e1 s2 : Nat) (h : secondSuspensionOK e1 s2 = true) :
    e1 < s2 := by
  simp [secondSuspensionOK] at h; omega

/-! ## 11. Complaints and hierarchical appeal (109, 110) -/

/-- Days are counted from the notification (day 0).
Source: DL 90/2015 [anexo] art. 109 n.ºs 1, 3; art. 110 n.º 3 a)–c), n.º 4 (vigor 1900-01-01). -/
def reclamacaoDeadline (n : Nat) : Nat := n + 15
def reclamacaoDecisionDeadline (r : Nat) : Nat := r + 30
def recursoDeadlineA (n : Nat) : Nat := n + 30
/-- (b) from notification of the decision on the reclamação. -/
def recursoDeadlineB (dn : Nat) : Nat := dn + 30
/-- (c) from the expiry of the period for deciding the reclamação. -/
def recursoDeadlineC (r : Nat) : Nat := reclamacaoDecisionDeadline r + 30

/-- FINDING: a timely reclamação left undecided extends the appeal window to at most
notification + 75 days (reached by filing on the last day), and never shortens it. -/
theorem reclamacao_extends_recurso (n r : Nat) (hr : n ≤ r) (h : r ≤ reclamacaoDeadline n) :
    recursoDeadlineA n < recursoDeadlineC r ∧ recursoDeadlineC r ≤ n + 75 ∧
    (recursoDeadlineC r = n + 75 ↔ r = reclamacaoDeadline n) := by
  simp [recursoDeadlineA, recursoDeadlineC, reclamacaoDecisionDeadline, reclamacaoDeadline] at *; omega

/-- With a decision notified within the decision period, (b) never exceeds (c). -/
theorem recurso_b_le_c (r dn : Nat) (h : dn ≤ reclamacaoDecisionDeadline r) :
    recursoDeadlineB dn ≤ recursoDeadlineC r := by
  simp [recursoDeadlineB, recursoDeadlineC] at *; omega

/-! ## 12. Temporary inactivity (149, 150) and RC/RV special cases (265) -/

/-- Running length of the current illness impediment: periods `(gapBefore, length)` in days are
added up while the gap is < 30 days (149 n.º 2), otherwise the count restarts.
Source: DL 90/2015 [anexo] art. 149 n.º 1 a), n.º 2 (vigor 1900-01-01). -/
def streak : List (Nat × Nat) → Nat → Nat
  | [], acc => acc
  | (gap, d) :: rest, acc => streak rest (if gap < 30 then acc + d else d)

theorem streak_all_short (l : List (Nat × Nat)) (acc : Nat) (h : ∀ x ∈ l, x.1 < 30) :
    streak l acc = acc + (l.map Prod.snd).sum := by
  induction l generalizing acc with
  | nil => simp [streak]
  | cons x r ih =>
    obtain ⟨g, d⟩ := x
    have hg : g < 30 := h (g, d) (by simp)
    simp only [streak, hg, if_true, List.map_cons, List.sum_cons]
    rw [ih (acc + d) (fun y hy => h y (by simp [hy]))]; omega

/-- Thresholds in months: inactivity after 12 months of impediment (149 n.º 1 a)); decision forced
after 48 months (150 n.º 1); 6 years maximum when service-related (150 n.º 1 b)); RC/RV militar kept
until the medical board's decision for at most 3 years (265 n.º 2). -/
def inactivityMonths : Nat := 12
def forcedChoiceMonths : Nat := 48
def serviceRelatedMaxMonths : Nat := 6 * 12
def rcMedicalMaxYears : Nat := 3

/-! ## 13. Seniority anticipation on entry (196 n.º 2, 227 n.º 3) -/

/-- Years by which seniority is anticipated: school organisation + course length exceeding
5 years (master), 3 years (licentiate) or 3 years (sergeants).
Source: DL 90/2015 [anexo] art. 196 n.º 2 a)–b) (vigor 1900-01-01); art. 227 n.º 3 (vigor 2018-03-03). -/
def antecip (base T : Nat) : Nat := T - base
def baseMestre : Nat := 5
def baseLic : Nat := 3
def baseSarg : Nat := 3

theorem antecip_mono (b T T' : Nat) (h : T ≤ T') : antecip b T ≤ antecip b T' := by
  simp [antecip]; omega

/-- FINDING: anticipation alone satisfies the first minimum time in rank iff the course is long
enough (time in rank runs from the seniority date, art. 49). -/
theorem antecip_meets_first_min_mestre (T : Nat) : (minTime .alf).getD 0 ≤ antecip baseMestre T ↔ 7 ≤ T := by
  simp [minTime, antecip, baseMestre]; omega
theorem antecip_meets_first_min_lic (T : Nat) : (minTime .alf).getD 0 ≤ antecip baseLic T ↔ 5 ≤ T := by
  simp [minTime, antecip, baseLic]; omega
theorem antecip_meets_first_min_sarg (T : Nat) : (minTime .sar2).getD 0 ≤ antecip baseSarg T ↔ 7 ≤ T := by
  simp [minTime, antecip, baseSarg]; omega

/-- FINDING: for equal course length the licentiate anticipation exceeds the master one by ≤ 2
years, exactly 2 once the course reaches 5 years. -/
theorem antecip_lic_minus_mestre (T : Nat) :
    antecip baseLic T - antecip baseMestre T ≤ 2 ∧ (5 ≤ T → antecip baseLic T = antecip baseMestre T + 2) := by
  simp [antecip, baseLic, baseMestre]; omega

/-! ## 14. Contract regime (RC) ranks and minimum times (269, 270) -/

/-- Minimum years in the two lower RC ranks of each category (graduated rank → middle → top):
officers ASPOF 1 → STEN/ALF 3 → 2TEN/TEN; sergeants 2SSAR/2FUR 1 → SSAR/FUR 3 → 2SAR;
praças 1GR/2CAB 1 → 2MAR/1CAB 3 → 1MAR/CADJ. All by diuturnity (270 n.º 2).
Source: DL 90/2015 [anexo] art. 269 n.º 1; art. 270 n.º 1 a)–c), n.º 2 (vigor 1900-01-01). -/
def rcMin : Cat → List Nat
  | .oficiais => [1, 3] | .sargentos => [1, 3] | .pracas => [1, 3]
def rcMod : Mod := .diuturnidade

theorem rc_uniform : ∀ c : Cat, (rcMin c).sum = 4 := by intro c; cases c <;> decide

/-- RC officers need 3 years in STEN/ALF against 2 for the QP (199 a)). -/
theorem rc_slower_than_qp : (minTime .alf).getD 0 < (rcMin .oficiais).getLast?.getD 0 := by decide

/-- Promotion list: at most twice the vacancies foreseen; homologated by 15 December, published by
31 December of the previous year. Source: DL 90/2015 [anexo] art. 184 n.ºs 3–4 (vigor 1900-01-01). -/
def listSizeOK (size vacancies : Nat) : Bool := size ≤ 2 * vacancies
def listHomologation (y : Nat) : Date := ⟨y - 1, 12, 15⟩
def listPublication (y : Nat) : Date := ⟨y - 1, 12, 31⟩

theorem list_homologated_before_published (y : Nat) : listHomologation y ≤ listPublication y := by
  show (listHomologation y).key ≤ (listPublication y).key
  simp [listHomologation, listPublication, Date.key]

end Law.Militar.EMFAR
