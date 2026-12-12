import Law.Common

/-!
# Regulamento Geral dos Estabelecimentos Prisionais (RGEP) — visits, leave procedure, prison work,
# assessment periods, disciplinary procedure; measured against the CEPMPL

## What is formalized (sources)
* `DL 51/2011 [anexo]` — the Regulamento Geral (consolidated text in `data/dre.sqlite3`; all the
  articles used are at their only/latest vigor, given per def):
  - admission and assessment: arts. 18 n.º 1 (≤ 15 days in the admission sector), 19 n.º 1
    (initial assessment ≤ 72 h), 53 n.ºs 1, 3 (nurse ≤ 24 h, doctor ≤ 72 h), 67 n.ºs 1, 3
    (assessment completed after leaving the sector, within the Code's 60 days), 69 n.º 6 (annual
    PIR review), 70 n.º 3 (reformulation ≤ 15 days);
  - visits: arts. 111 n.ºs 1, 3, 4 (regime comum: 2 × ≤ 1 h/week, accumulation ≤ 2 h, 3 persons),
    112 n.ºs 1, 3, 5 (alargadas: after 6 months, ≥ 15 days' notice, ≤ 6 persons, ≤ 2 h),
    118 n.º 3 (re-appraisal after 6 months), 120 n.º 1, 122 n.ºs 1, 3, 4 (intimate visits:
    monthly, ≤ 12/year, ≤ 3 h), 124 n.ºs 1, 3 b), 5, 188 n.ºs 1, 3, 4, 5 (regime aberto:
    2 × ≤ 1 h 30, ≤ 3 h, 4 persons, alargada wait reduced to 1 month), 204 n.ºs 1, 3, 5 (regime de
    segurança, extraordinary yearly visit), 222 n.º 1, 250 n.º 2;
  - contacts: arts. 126 n.º 4, 127 n.ºs 1, 3, 4 (letters, parcels), 132 n.º 1 (≥ 15 min/day of
    calls), 209 n.º 1, 210 n.º 2 (regime de segurança: 3 × ≤ 10 min/week; lawyer ≤ 10 min/day),
    234 n.º 2;
  - leave procedure: arts. 138 n.ºs 1, 3 (jurisdictional: request ≥ 30 days ahead, remitted within
    5 days), 139 n.º 1 (≥ 10 days), 141 n.º 2 (≥ 15 days), 189 n.ºs 2, 6 (short leave: ≥ 10 days,
    whole days, once every 3 months, "não podendo ser cumuladas com licenças de saída
    jurisdicionais");
  - prison work: arts. 83 n.ºs 1 b)–c), 2 a), 85 n.ºs 1 b), e), g), 2 a), 87 n.º 1;
  - discipline and security: arts. 161 n.º 5, 162 n.º 2, 163 n.º 2, 166 n.º 3, 171 n.ºs 2, 4,
    173 n.º 4, 174 n.º 8, 65 n.º 7, 214 n.º 1, 219 n.º 1.
* `Lei 115/2009 [anexo]` (CEPMPL), re-stated locally where the regulation is measured against it:
  arts. 15 n.º 5, 19 n.ºs 1, 4, 5, 7, 21 n.ºs 1–2, 46 n.ºs 1–2, 51 n.ºs 1–2, 58 n.º 3, 59 n.ºs 2–4,
  79 n.º 4, 80 n.º 2, 93 n.º 4, 105 n.º 1 f)–g), 107 n.º 3, 108 n.º 3, 110 n.º 3, 114 n.º 2,
  115 n.ºs 3–4.

Units: hours for the admission timeline, minutes for visits and calls, days for leave and
disciplinary measures, working days (WD) for the disciplinary procedure, months for waiting
periods, grams for parcels. Day numbers follow `Law.Date.toDays`, so day `n` is a Monday iff
`(n + 2) % 7 = 0` (as `Law.Date.weekday`).

## FINDINGS (all proved below)
* `rgep_admission_within_cepmpl`, `assessment_window`: every admission timeline meeting RGEP
  arts. 18, 19, 53, 67 meets CEPMPL art. 19 n.ºs 1, 4 (regulation within statute; near-definitional,
  since 67 n.º 3 incorporates the Code's 60 days by reference; the 60 days are counted from
  ingresso); since 67 n.º 1
  starts the full assessment only *after* the (≤ 15-day) admission stay, the remaining window for
  the Code's 60 days is between 45 and 60 days, for every stay length.
* `pir_remaining_redundant`, `pir_readings_differ`: in CEPMPL 21 n.º 1 ("a pena, soma das penas ou
  parte da pena não cumprida exceda um ano") the third limb is redundant under the disjunctive
  reading (the unserved part never exceeds the sentence), for every year length; the competing
  reading in which the unserved part is *the* measure is strictly narrower (2-year sentence with
  11 months left).
* `accum_limit_redundant` (∀ regime with an accumulation rule): the "até ao limite de duas / três
  horas" of RGEP 111 n.º 3 / 188 n.º 3 is implied by n.º 1 (it is exactly 2 × the per-period
  maximum), so it adds nothing.
* `reg_admits_below_floor`, `floor_guaranteed_iff`: the per-period "até uma hora" of 111 n.º 1 /
  204 n.º 1 (and "até uma hora e meia" of 188 n.º 1) admits weekly schedules below the CEPMPL
  58 n.º 3 floor of one hour per week; every compliant schedule respects the floor iff each period
  lasts at least 30 minutes — the regulation must be read with that implicit minimum.
* `perm_visits_exact`: during permanência obrigatória no alojamento, CEPMPL 107 n.º 3 (≤ 1 h/week)
  and 58 n.º 3 (≥ 1 h/week) leave exactly 60 minutes: the director's "pode autorizar" has no room
  unless 107 n.º 3 is read as a derogation of 58 n.º 3. `cell_two_full_weeks`,
  `cell_two_full_weeks_sharp`, `perm_three_full_weeks`, `concurso_seven_full_weeks` (∀ start day):
  a disciplinary cell of the maximum 21 days (CEPMPL 105 g), visits only "quando circunstâncias
  ponderosas o justifiquem", 108 n.º 3) always contains 2 whole calendar weeks (and only 2 if it
  does not start on a Monday); 30 days contain 3, the 60-day concurso cap 7.
* `alargada_never_short`, `alargada_n5_iff`, `alargada_wait_inversion`: with the 6-month wait of
  112 n.º 1, no prisoner with a sentence ≤ 6 months ever gets an alargada visit; 188 n.º 5 (1 month
  for the CEPMPL 14 n.º 2 cases, sentences ≤ 1 year) makes it reachable iff the sentence exceeds
  1 month; a 13-month sentence in regime aberto waits 6 months where a 12-month one waits 1
  (sentence = time from ingresso to release: no prior remand, no early release).
* `segExtra_is_alargada`, `segExtra_fits_112`, `segExtra_more_visitors`: the yearly
  extraordinary visit of RGEP 204 n.º 5 in regime de segurança (special human/religious day,
  2 hours, more visitors than the regular 3) has every feature of the visitas alargadas of
  CEPMPL 59 n.º 2 / RGEP 112 — which CEPMPL 59 n.º 4 denies to regime de segurança — and, having no
  visitor cap, can be larger than any alargada visit allowed in regime comum (≤ 6 persons).
* `intimate_default_within_cap`, `intimate_cap_sharp`: the annual cap of 12 in 122 n.º 3 equals
  the maximum of the default monthly rule of n.º 1, so a "periodicidade diferente" can only
  redistribute visits, never add one.
* `readingA_stable`, `readingB_lapses`, `readingB_admits_current`, `readingA_not_sufficient`,
  `readingA_not_necessary`: RGEP 120 n.º 1 ("que não tenha beneficiado de licença de saída
  jurisdicional há mais de seis meses"). Reading A (last jurisdictional leave more than 6 months
  ago) is stable as time passes; the literal reading B (no such leave dating from more than six
  months ago) lapses for every prisoner who ever had a leave once 7 months pass, and admits one who
  is on leave this month: B is incoherent. Even under A, 120 n.º 1 is neither sufficient (regime
  aberto prisoner on short leaves) nor necessary (leave revoked 2 months ago) for CEPMPL 59 n.º 3
  ("que não beneficie de licenças de saída"); these two are witnesses that 120 n.º 1 (a predicate
  on past jurisdictional leaves only) and 59 n.º 3 (a predicate on current leave status) are
  independent inputs in the model. Remark (not formalized): the first gap is closed by
  124 n.º 3 b).
* `quarter_reading_budget`, `quarter_reading_sharp`, `adjacency_reading_sharp`: RGEP 189 n.º 6
  "não podendo ser cumuladas com licenças de saída jurisdicionais". Read as "not consecutive" it
  only repeats CEPMPL 77 n.º 7 and the annual regime-aberto budget stays 33 days; read as "not in
  the same calendar quarter" it caps the year at 24 days (sharp): the readings diverge by 9 days.
* `incap_partition`, `disc_partition`, `disc_g_extinction_iff`: RGEP 83/85 partition exactly
  (identifying 83's "período de vigência" with 85's "período de duração" as one quantity `D`)
  (no gap, no overlap) incapacity at ⅓ of the activity's duration and disciplinary absence at
  10/11 whole days; a disciplinary cell measure (≤ 21 days) is a ground of extinction iff it
  exceeds half of its legal maximum. `disc_gap_hours`: counted in hours the 10/11-day split has a
  gap (e.g. 250 h is neither).
* `split_sequential_eq`: CEPMPL 46 n.º 2's redistribution of the shares of absent funds c)/d)
  gives the same result whether done simultaneously or one fund at a time in either order (∀ R).
* `discA_feasible_iff`, `discA_full_inquiry_infeasible`, `discB_feasible`: if the 10 working days
  of CEPMPL 110 n.º 3 also cover the RGEP 163 inquiry (reading A), a prisoner who asks for a lawyer
  (166 n.º 3: ≥ 3 WD notice) can be disciplined in time only if the inquiry took ≤ 7 WD — a full
  10-WD inquiry makes compliance impossible; counted from the opening of the disciplinary process
  (reading B) it is always feasible. Only B is coherent.
* `executable_iff`, `impugnation_prescribes`: with suspensive impugnation (CEPMPL 114 n.º 2,
  RGEP 171 n.º 4) and prescription interrupted only by the start of execution (115 n.º 4), a
  permanência measure for a simple infraction prescribes unexecuted whenever the TEP decides
  more than 4 months after the decision; `impugnation_prescribes_grave`: a permanência or cell
  measure for a grave infraction (the only kind for which a cell is available, CEPMPL 105 n.º 2)
  after 6. (Assumes the prescription is not suspended while the impugnation is pending; art. 115
  provides no such suspension. `executable_iff` itself is definitional.)
* `rgep_open_air_within`, `seg_phone_below_common`, `parcels_month_weight`: RGEP 173 n.º 4 /
  174 n.º 8 never go below CEPMPL 51 n.º 2's one hour; any regime-de-segurança phone week under
  209 n.º 1 (≤ 30 min) is below the 105 minutes guaranteed in regime comum by 132 n.º 1; monthly
  parcel weight ≤ 5 kg / 10 kg.

## Left out
* Material criteria and discretion (order, security, reinserção), competence and forms, the
  content of arts. 3–17, 20–66 other than the deadlines above, searches, objects, food, health
  details, foreigners and women (except 234 n.º 2), arts. 252–256-A (only the procedural ones).
* Public holidays (working days are Monday–Friday); "meses" are abstract units (not calendar
  arithmetic). RGEP 257 (CPA vs running days) is not modelled beyond the WD abstraction.
* The CEPMPL leave milestones, leave budgets, discipline caps and the 10-WD calendar span are
  already in `Law.Penal.ExecucaoPenas` and are not repeated.
-/

namespace Law.Penal.RegulamentoPrisional

/-- Generic: a list of values each `≤ c` sums to at most `length * c`. -/
theorem sum_le_len_mul (c : Nat) : ∀ (l : List Nat), (∀ x ∈ l, x ≤ c) → l.sum ≤ l.length * c
  | [], _ => by simp
  | x :: xs, h => by
    have hx := h x (by simp)
    have ih := sum_le_len_mul c xs (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-! ## 1. Admission and assessment (hours after ingresso) -/

/-- Source: DL 51/2011 [anexo] art. 18 n.º 1 (vigor 1900-01-01)
"o recluso é alojado em sector próprio destinado à admissão, onde permanece por período não
superior a 15 dias" -/
def admSectorMaxH : Nat := 15 * 24

/-- Source: DL 51/2011 [anexo] art. 19 n.º 1 (vigor 1900-01-01)
"Após o ingresso, em prazo não superior a 72 horas, o recluso é avaliado" -/
def initialAssessMaxH : Nat := 72

/-- Source: DL 51/2011 [anexo] art. 53 n.º 1 (vigor 1900-01-01)
"No prazo máximo de 24 horas após o ingresso … o recluso é observado pelo enfermeiro" -/
def nurseMaxH : Nat := 24

/-- Source: DL 51/2011 [anexo] art. 53 n.º 3 (vigor 1900-01-01)
"No prazo máximo de 72 horas após o ingresso … o recluso é presente a consulta médica" -/
def doctorMaxH : Nat := 72

/-- Source: Lei 115/2009 [anexo] art. 19 n.º 1 (vigor 1900-01-01)
"permanece por período não superior a 15 dias … no prazo de 72 horas após o ingresso, permitam ao
director … determinar: a) Os cuidados de saúde … mediante avaliação clínica; b) As exigências de
segurança …" -/
def statSectorMaxH : Nat := 15 * 24
/-- Source: Lei 115/2009 [anexo] art. 19 n.º 1 (vigor 1900-01-01) — the 72 hours. -/
def statDetermineMaxH : Nat := 72

/-- Source: Lei 115/2009 [anexo] art. 19 n.ºs 4, 5, 7 (vigor 1900-01-01)
"são concluídas no prazo de 60 dias" (convicted, remand, remand later convicted). -/
def statCompleteMaxH : Nat := 60 * 24

/-- Source: DL 51/2011 [anexo] art. 70 n.º 3 (vigor 1900-01-01)
"Caso o plano não seja homologado, o estabelecimento prisional procede à sua reformulação, no prazo
de 15 dias" -/
def pirReformulationDays : Nat := 15

/-- Source: DL 51/2011 [anexo] art. 69 n.º 6 (vigor 1900-01-01) "é avaliada anualmente" -/
def pirReviewMonths : Nat := 12

structure Admission where
  nurse : Nat
  doctor : Nat
  initial : Nat
  leaveSector : Nat
  complete : Nat

/-- RGEP timeline. Art. 67 n.º 1: "Após o termo do período de permanência … no sector destinado à
admissão, os serviços … completam a avaliação"; art. 67 n.º 3: "nos prazos … previstos nos
n.os 4, 5 e 7 do artigo 19.º do Código".
Source: DL 51/2011 [anexo] arts. 18 n.º 1, 19 n.º 1, 53 n.ºs 1, 3, 67 n.ºs 1, 3 (vigor 1900-01-01) -/
def rgepAdmissionOK (a : Admission) : Prop :=
  a.nurse ≤ nurseMaxH ∧ a.doctor ≤ doctorMaxH ∧ a.initial ≤ initialAssessMaxH ∧
  a.leaveSector ≤ admSectorMaxH ∧ a.leaveSector ≤ a.complete ∧ a.complete ≤ statCompleteMaxH

/-- CEPMPL timeline: health care (clinical evaluation) and security elements within 72 h, sector
≤ 15 days, completion ≤ 60 days.
Source: Lei 115/2009 [anexo] art. 19 n.ºs 1, 4 (vigor 1900-01-01) -/
def cepmplAdmissionOK (a : Admission) : Prop :=
  a.doctor ≤ statDetermineMaxH ∧ a.initial ≤ statDetermineMaxH ∧
  a.leaveSector ≤ statSectorMaxH ∧ a.complete ≤ statCompleteMaxH

theorem rgep_admission_within_cepmpl (a : Admission) (h : rgepAdmissionOK a) :
    cepmplAdmissionOK a := by
  unfold rgepAdmissionOK at h
  unfold cepmplAdmissionOK
  simp only [nurseMaxH, doctorMaxH, initialAssessMaxH, admSectorMaxH, statCompleteMaxH,
    statDetermineMaxH, statSectorMaxH] at *
  omega

/-- For every admission stay `s` the window left for completing the assessment (67 n.º 1) is
between 45 and 60 days, and it can always be met. -/
theorem assessment_window (s : Nat) (hs : s ≤ admSectorMaxH) :
    45 * 24 ≤ statCompleteMaxH - s ∧ statCompleteMaxH - s ≤ 60 * 24 ∧
    ∃ a : Admission, a.leaveSector = s ∧ rgepAdmissionOK a := by
  simp only [admSectorMaxH, statCompleteMaxH] at *
  refine ⟨by omega, by omega, ⟨0, 0, 0, s, s⟩, rfl, ?_⟩
  simp only [rgepAdmissionOK, nurseMaxH, doctorMaxH, initialAssessMaxH, admSectorMaxH,
    statCompleteMaxH]
  omega

/-! ### PIR requirement (CEPMPL 21 n.ºs 1–2); durations in days, `y` = length of a year -/

/-- Disjunctive reading.
Source: Lei 115/2009 [anexo] art. 21 n.ºs 1–2 (vigor 1900-01-01)
"Sempre que a pena, soma das penas ou parte da pena não cumprida exceda um ano … Independentemente
da duração da pena, … obrigatório nos casos de reclusos até aos 21 anos ou de condenação em pena
relativamente indeterminada." -/
def pirDisj (y pena soma rem age : Nat) (indet : Bool) : Prop :=
  y < pena ∨ y < soma ∨ y < rem ∨ age ≤ 21 ∨ indet = true

/-- The same without the "parte da pena não cumprida" limb. -/
def pirNoRem (y pena soma age : Nat) (indet : Bool) : Prop :=
  y < pena ∨ y < soma ∨ age ≤ 21 ∨ indet = true

/-- Competing reading: the operative quantity is the unserved part. -/
def pirRem (y rem age : Nat) (indet : Bool) : Prop :=
  y < rem ∨ age ≤ 21 ∨ indet = true

theorem pir_remaining_redundant (y pena soma rem age : Nat) (indet : Bool) (h : rem ≤ pena) :
    pirDisj y pena soma rem age indet ↔ pirNoRem y pena soma age indet := by
  unfold pirDisj pirNoRem
  constructor
  · rintro (h1 | h1 | h1 | h1) <;> first | omega | simp_all
  · rintro (h1 | h1 | h1) <;> first | omega | simp_all

theorem pir_readings_differ :
    (∀ y pena soma rem age indet, rem ≤ pena →
      pirRem y rem age indet → pirDisj y pena soma rem age indet) ∧
    pirDisj 365 730 730 335 30 false ∧ ¬ pirRem 365 335 30 false := by
  refine ⟨fun y pena soma rem age indet _ h => ?_, ?_, ?_⟩
  · unfold pirRem at h; unfold pirDisj
    rcases h with h | h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
  · unfold pirDisj; exact Or.inl (by decide)
  · unfold pirRem; simp

/-! ## 2. Visits (minutes) -/

inductive Regime | comum | aberto | seguranca
  deriving DecidableEq, Repr

/-- Maximum duration of each of the two weekly regular visit periods.
Source: DL 51/2011 [anexo] art. 111 n.º 1 (vigor 1900-01-01) "dois períodos de visita pessoal
regular por semana com duração de até uma hora cada";
art. 188 n.º 1 (vigor 1900-01-01) "com a duração de até uma hora e meia cada";
art. 204 n.º 1 (vigor 1900-01-01) "com duração de até uma hora cada, um deles durante o
fim-de-semana". -/
def periodMaxMin : Regime → Nat
  | .comum => 60
  | .aberto => 90
  | .seguranca => 60

/-- Accumulation of the two periods in one day.
Source: DL 51/2011 [anexo] art. 111 n.º 3 (vigor 1900-01-01) "até ao limite de duas horas";
art. 188 n.º 3 (vigor 1900-01-01) "até ao limite de três horas"; art. 204 has no such rule. -/
def accumMaxMin : Regime → Option Nat
  | .comum => some 120
  | .aberto => some 180
  | .seguranca => none

/-- Visitors per period (a child under 3 not counted).
Source: DL 51/2011 [anexo] art. 111 n.º 4, art. 188 n.º 4, art. 204 n.º 3 (vigor 1900-01-01) -/
def visitorCap : Regime → Nat
  | .comum => 3
  | .aberto => 4
  | .seguranca => 3

/-- Request ≥ 8 days ahead, answer ≥ 2 days before the date.
Source: DL 51/2011 [anexo] art. 111 n.º 3, art. 188 n.º 3 (vigor 1900-01-01) -/
def accumRequestDays : Nat := 8
def accumAnswerDays : Nat := 2

/-- Source: Lei 115/2009 [anexo] art. 58 n.º 3 (vigor 1900-01-01)
"O período de visitas não pode ter duração inferior a uma hora por semana" -/
def statFloorMin : Nat := 60

def weekOK (r : Regime) (d1 d2 : Nat) : Prop := d1 ≤ periodMaxMin r ∧ d2 ≤ periodMaxMin r

theorem accum_limit_redundant (r : Regime) (k : Nat) (h : accumMaxMin r = some k) (d1 d2 : Nat)
    (hw : weekOK r d1 d2) : d1 + d2 ≤ k ∧ k = 2 * periodMaxMin r := by
  cases r <;> simp [accumMaxMin] at h <;> simp [weekOK, periodMaxMin] at hw ⊢ <;> omega

theorem reg_admits_below_floor (r : Regime) :
    ∃ d1 d2, 0 < d1 ∧ 0 < d2 ∧ weekOK r d1 d2 ∧ d1 + d2 < statFloorMin := by
  refine ⟨20, 20, by decide, by decide, ?_, by decide⟩
  cases r <;> simp [weekOK, periodMaxMin]

/-- Every schedule whose periods last between `m` and the regulatory maximum meets the statutory
floor iff `m ≥ 30`. -/
theorem floor_guaranteed_iff (r : Regime) (m : Nat) (hm : m ≤ periodMaxMin r) :
    (∀ d1 d2, m ≤ d1 → m ≤ d2 → weekOK r d1 d2 → statFloorMin ≤ d1 + d2) ↔ 30 ≤ m := by
  constructor
  · intro h
    have := h m m (Nat.le_refl _) (Nat.le_refl _) ⟨hm, hm⟩
    simp [statFloorMin] at this; omega
  · intro h d1 d2 h1 h2 _
    simp [statFloorMin]; omega

/-- Source: Lei 115/2009 [anexo] art. 107 n.º 3 (vigor 1900-01-01)
"pode autorizar visitas regulares de familiares próximos com a duração máxima de uma hora por
semana" (permanência obrigatória no alojamento). -/
def permVisitMaxMin : Nat := 60

theorem perm_visits_exact (w : Nat) : (statFloorMin ≤ w ∧ w ≤ permVisitMaxMin) ↔ w = 60 := by
  simp [statFloorMin, permVisitMaxMin]; omega

/-- Source: Lei 115/2009 [anexo] art. 105 n.º 1 f)–g), n.º 4 (vigor 1900-01-01)
"f) Permanência obrigatória no alojamento até 30 dias; g) Internamento em cela disciplinar até 21
dias"; concurso: "60 dias, no caso das alíneas f) e g)". Visits during g) only "quando
circunstâncias ponderosas o justifiquem" (art. 108 n.º 3). -/
def cellMaxDays : Nat := 21
def permMaxDays : Nat := 30
def fgConcursoDays : Nat := 60

/-- A day number is a Monday (same convention as `Law.Date.weekday`). -/
def isMonday (n : Nat) : Prop := (n + 2) % 7 = 0

theorem cell_two_full_weeks (s : Nat) :
    ∃ m, s ≤ m ∧ isMonday m ∧ m + 14 ≤ s + cellMaxDays := by
  refine ⟨s + (7 - (s + 2) % 7) % 7, by omega, ?_, ?_⟩ <;> simp [isMonday, cellMaxDays] <;> omega

theorem cell_two_full_weeks_sharp (s : Nat) (hs : ¬ isMonday s) :
    ¬ ∃ m, s ≤ m ∧ isMonday m ∧ m + 21 ≤ s + cellMaxDays := by
  rintro ⟨m, h1, h2, h3⟩
  simp [isMonday, cellMaxDays] at *
  have : m = s := by omega
  subst this; exact hs h2

theorem perm_three_full_weeks (s : Nat) :
    ∃ m, s ≤ m ∧ isMonday m ∧ m + 21 ≤ s + permMaxDays := by
  refine ⟨s + (7 - (s + 2) % 7) % 7, by omega, ?_, ?_⟩ <;> simp [isMonday, permMaxDays] <;> omega

theorem concurso_seven_full_weeks (s : Nat) :
    ∃ m, s ≤ m ∧ isMonday m ∧ m + 49 ≤ s + fgConcursoDays := by
  refine ⟨s + (7 - (s + 2) % 7) % 7, by omega, ?_, ?_⟩ <;> simp [isMonday, fgConcursoDays] <;> omega

/-! ### Visitas alargadas (months since ingresso; sentence `p` in months)
Modelling choice: `p` is the time actually spent in prison from ingresso to release, i.e. the
ingresso coincides with the start of the sentence (no prior remand counted towards it, no
liberdade condicional/early release). With remand before conviction the ingresso is earlier and
the 112 n.º 1 wait may already have run. -/

/-- Source: DL 51/2011 [anexo] art. 112 n.º 1 (vigor 1900-01-01) "Decorrido o prazo de seis meses
após o ingresso"; art. 188 n.º 5 (vigor 1900-01-01) "Nos casos previstos no n.º 2 do artigo 14.º do
Código, o prazo … é reduzido a um mês". -/
def alargadaWait (n5 : Bool) : Nat := if n5 then 1 else 6

/-- Source: Lei 115/2009 [anexo] art. 14 n.º 2 (vigor 2010-10-03) "são colocados em regime aberto
no interior os reclusos condenados em pena de prisão de duração igual ou inferior a um ano" -/
def cepmpl14n2 (p : Nat) : Bool := decide (p ≤ 12)

/-- Some month of the sentence is past the wait. -/
def alargadaReachable (p wait : Nat) : Prop := ∃ m, wait ≤ m ∧ m < p

theorem alargadaReachable_iff (p w : Nat) : alargadaReachable p w ↔ w < p :=
  ⟨fun ⟨m, h1, h2⟩ => by omega, fun h => ⟨w, Nat.le_refl _, h⟩⟩

theorem alargada_never_short (p : Nat) (hp : p ≤ 6) : ¬ alargadaReachable p (alargadaWait false) := by
  rw [alargadaReachable_iff]; simp [alargadaWait]; omega

theorem alargada_n5_iff (p : Nat) (hp : p ≤ 12) :
    alargadaReachable p (alargadaWait (cepmpl14n2 p)) ↔ 1 < p := by
  rw [alargadaReachable_iff]; simp [alargadaWait, cepmpl14n2, hp]

theorem alargada_wait_inversion (p : Nat) :
    alargadaWait (cepmpl14n2 p) = (if p ≤ 12 then 1 else 6) ∧
    alargadaWait (cepmpl14n2 12) < alargadaWait (cepmpl14n2 13) := by
  by_cases h : p ≤ 12 <;> simp [alargadaWait, cepmpl14n2, h]

/-! ### Regime de segurança: extraordinary yearly visit vs visitas alargadas -/

structure Visit where
  special : Bool
  visitors : Nat
  minutes : Nat

/-- Source: DL 51/2011 [anexo] art. 112 n.ºs 1, 3, 5 (vigor 1900-01-01)
"em data ou por motivo de particular significado humano ou religioso … até ao limite máximo de
seis pessoas … cuja duração máxima é de duas horas" -/
def alargada112 (v : Visit) : Prop := v.special = true ∧ v.visitors ≤ 6 ∧ v.minutes ≤ 120

/-- Source: DL 51/2011 [anexo] art. 204 n.º 5 (vigor 1900-01-01)
"Uma vez por ano, em dia com especial significado humano ou religioso … pode ser autorizada uma
visita extraordinária, com a duração de duas horas, podendo ser autorizado um número de visitantes
superior ao referido no n.º 3." -/
def segExtra (v : Visit) : Prop := v.special = true ∧ v.minutes = 120

/-- Regular visit in regime de segurança. Source: DL 51/2011 [anexo] art. 204 n.ºs 1, 3 -/
def segRegular (v : Visit) : Prop := v.minutes ≤ periodMaxMin .seguranca ∧ v.visitors ≤ 3

/-- Feature reading of CEPMPL 59 n.º 2 ("visitas alargadas … em ocasiões especiais, por motivo de
particular significado humano ou religioso"): a special-occasion visit beyond the regular limits.
CEPMPL 59 n.º 4: "Aos reclusos colocados em regime de segurança não são autorizadas as visitas
previstas no n.º 2."
Source: Lei 115/2009 [anexo] art. 59 n.ºs 2, 4 (vigor 1900-01-01) -/
def alargadaFeature (r : Regime) (v : Visit) : Prop :=
  v.special = true ∧ (visitorCap r < v.visitors ∨ periodMaxMin r < v.minutes)

theorem segExtra_is_alargada (v : Visit) (h : segExtra v) :
    alargadaFeature .seguranca v ∧ ¬ segRegular v := by
  obtain ⟨h1, h2⟩ := h
  refine ⟨⟨h1, Or.inr ?_⟩, fun ⟨h3, _⟩ => ?_⟩ <;> simp [periodMaxMin] at * <;> omega

theorem segExtra_fits_112 (v : Visit) (h : segExtra v) (hv : v.visitors ≤ 6) : alargada112 v := by
  obtain ⟨h1, h2⟩ := h
  exact ⟨h1, hv, by omega⟩

theorem segExtra_more_visitors :
    ∃ v, segExtra v ∧ ∀ w, alargada112 w → w.visitors < v.visitors :=
  ⟨⟨true, 7, 120⟩, ⟨rfl, rfl⟩, fun w ⟨_, h, _⟩ => by simp; omega⟩

/-! ### Intimate visits -/

/-- Source: DL 51/2011 [anexo] art. 122 n.º 1 (vigor 1900-01-01) "uma visita íntima mensal" -/
def intimateDefault (xs : List Nat) : Prop := xs.length = 12 ∧ ∀ x ∈ xs, x ≤ 1

/-- Source: DL 51/2011 [anexo] art. 122 n.º 3 (vigor 1900-01-01)
"não podendo contudo o número anual de visitas ser superior a 12" -/
def intimateAlt (xs : List Nat) : Prop := xs.length = 12 ∧ xs.sum ≤ 12

/-- Source: DL 51/2011 [anexo] art. 122 n.º 4 (vigor 1900-01-01) "duração máxima de três horas" -/
def intimateMaxMin : Nat := 180

theorem intimate_default_within_cap (xs : List Nat) (h : intimateDefault xs) : intimateAlt xs := by
  refine ⟨h.1, ?_⟩
  have := sum_le_len_mul 1 xs h.2
  rw [h.1] at this; omega

theorem intimate_cap_sharp :
    intimateDefault (List.replicate 12 1) ∧ (List.replicate 12 1).sum = 12 ∧
    ∀ xs, intimateAlt xs → intimateMaxMin * xs.sum ≤ 36 * 60 := by
  refine ⟨⟨by simp, by simp⟩, by decide, fun xs h => ?_⟩
  have := h.2; simp [intimateMaxMin]; omega

/-! ### Intimate visits: eligibility (RGEP 120 n.º 1 vs CEPMPL 59 n.º 3)
`pastJur` lists, for each jurisdictional leave enjoyed, how many months ago it was. -/

/-- Reading A of "que não tenha beneficiado de licença de saída jurisdicional há mais de seis
meses": every such leave is more than six months old.
Source: DL 51/2011 [anexo] art. 120 n.º 1 (vigor 1900-01-01) -/
def readingA (pastJur : List Nat) : Prop := ∀ m ∈ pastJur, 6 < m

/-- Literal reading B: no such leave dating from more than six months ago.
Source: DL 51/2011 [anexo] art. 120 n.º 1 (vigor 1900-01-01) -/
def readingB (pastJur : List Nat) : Prop := ∀ m ∈ pastJur, m ≤ 6

/-- Source: Lei 115/2009 [anexo] art. 59 n.º 3 (vigor 1900-01-01)
"O recluso que não beneficie de licenças de saída pode receber visitas íntimas" -/
def statute59 (benefitsNow : Bool) : Prop := benefitsNow = false

theorem readingA_stable (past : List Nat) (k : Nat) (h : readingA past) :
    readingA (past.map (· + k)) := by
  intro m hm
  simp only [List.mem_map] at hm
  obtain ⟨x, hx, rfl⟩ := hm
  have := h x hx; omega

theorem readingB_lapses (past : List Nat) (hne : past ≠ []) : ¬ readingB (past.map (· + 7)) := by
  intro h
  cases past with
  | nil => exact hne rfl
  | cons x xs =>
    have := h (x + 7) (by simp)
    omega

theorem readingB_admits_current : readingB [0] ∧ ¬ readingA [0] := by
  refine ⟨fun m hm => ?_, fun h => ?_⟩
  · simp at hm; omega
  · have := h 0 (by simp); omega

/-- A regime-aberto prisoner whose only jurisdictional leave was 7 months ago and who now enjoys
short leaves (CEPMPL 80) satisfies 120 n.º 1 but not CEPMPL 59 n.º 3. -/
theorem readingA_not_sufficient : ∃ past b, readingA past ∧ ¬ statute59 b :=
  ⟨[7], true, fun m hm => by simp at hm; omega, by simp [statute59]⟩

/-- A prisoner whose leave was revoked 2 months ago and enjoys none now satisfies CEPMPL 59 n.º 3
but not 120 n.º 1. -/
theorem readingA_not_necessary : ∃ past b, statute59 b ∧ ¬ readingA past :=
  ⟨[2], false, rfl, fun h => by have := h 2 (by simp); omega⟩

/-! ## 3. Leave procedure -/

/-- Source: DL 51/2011 [anexo] art. 138 n.ºs 1, 3 (vigor 1900-01-01)
"apresentado … até 30 dias antes da data pretendida para a saída … O requerimento é remetido no
prazo de cinco dias ao Tribunal de Execução das Penas" -/
def jurRequestDays : Nat := 30
def jurRemitDays : Nat := 5

/-- Source: DL 51/2011 [anexo] art. 139 n.º 1 (vigor 1900-01-01) "antecedência mínima de 10 dias" -/
def activityProposalDays : Nat := 10
/-- Source: DL 51/2011 [anexo] art. 141 n.º 2 (vigor 1900-01-01) "antecedência mínima de 15 dias" -/
def prepRequestDays : Nat := 15
/-- Source: DL 51/2011 [anexo] art. 189 n.º 2 (vigor 1900-01-01) "até 10 dias antes" -/
def shortRequestDays : Nat := 10

/-- Whatever the filing day `r`, desired day `s` and remittance day `d`, the TEP always has at
least 25 days. -/
theorem tep_window (r s d : Nat) (h1 : r + jurRequestDays ≤ s) (h2 : d ≤ r + jurRemitDays) :
    d + 25 ≤ s := by
  simp [jurRequestDays, jurRemitDays] at *; omega

/-- Per-quarter model of a calendar year: `j q`, `s q` ∈ {0,1} jurisdictional / short leaves started
in quarter `q` (a spacing of ≥ 3 months allows at most one per quarter; the 4-month spacing of
CEPMPL 79 n.º 4 at most 3 per year). Regime aberto: 7 days per jurisdictional leave
(CEPMPL 79 n.º 4), 3 per short leave (CEPMPL 80 n.º 2).
Quarter reading of "não podendo ser cumuladas com licenças de saída jurisdicionais":
no short leave in a quarter with a jurisdictional leave.
Source: DL 51/2011 [anexo] art. 189 n.º 6 (vigor 1900-01-01) -/
theorem quarter_reading_budget (j0 j1 j2 j3 s0 s1 s2 s3 : Nat)
    (hJ : j0 + j1 + j2 + j3 ≤ 3)
    (hQ : j0 + s0 ≤ 1 ∧ j1 + s1 ≤ 1 ∧ j2 + s2 ≤ 1 ∧ j3 + s3 ≤ 1) :
    7 * (j0 + j1 + j2 + j3) + 3 * (s0 + s1 + s2 + s3) ≤ 24 := by
  omega

/-- The bound 24 is attained by an assignment meeting the hypotheses of `quarter_reading_budget`
(jurisdictional leaves in months 0, 4, 8 — quarters 0, 1, 2 — and a short leave in quarter 3). -/
theorem quarter_reading_sharp :
    ∃ j0 j1 j2 j3 s0 s1 s2 s3 : Nat, j0 + j1 + j2 + j3 ≤ 3 ∧
      (j0 + s0 ≤ 1 ∧ j1 + s1 ≤ 1 ∧ j2 + s2 ≤ 1 ∧ j3 + s3 ≤ 1) ∧
      7 * (j0 + j1 + j2 + j3) + 3 * (s0 + s1 + s2 + s3) = 24 :=
  ⟨1, 1, 1, 0, 0, 0, 0, 1, by decide, by decide, by decide⟩

/-- Adjacency reading (= CEPMPL 77 n.º 7): only the per-quarter and annual limits apply; the
maximum is 33 days, attained. -/
theorem adjacency_reading_sharp (j0 j1 j2 j3 s0 s1 s2 s3 : Nat)
    (hs : s0 ≤ 1 ∧ s1 ≤ 1 ∧ s2 ≤ 1 ∧ s3 ≤ 1)
    (hJ : j0 + j1 + j2 + j3 ≤ 3) :
    7 * (j0 + j1 + j2 + j3) + 3 * (s0 + s1 + s2 + s3) ≤ 33 ∧
    7 * (1 + 1 + 1 + 0) + 3 * (1 + 1 + 1 + 1) = 33 := by
  omega

/-! ## 4. Prison work -/

/-- Incapacity `i` vs duration `D` of the activity (days).
Source: DL 51/2011 [anexo] art. 83 n.º 1 b) (vigor 1900-01-01) "Incapacidade temporária inferior a
um terço do período de vigência da actividade laboral" (suspension) -/
def incapSuspends (i D : Nat) : Prop := 3 * i < D

/-- Source: DL 51/2011 [anexo] art. 85 n.º 1 e) (vigor 1900-01-01) "Incapacidade temporária igual
ou superior a um terço do período de duração da actividade laboral" (extinction) -/
def incapExtinguishes (i D : Nat) : Prop := D ≤ 3 * i

theorem incap_partition (i D : Nat) :
    (incapSuspends i D ∨ incapExtinguishes i D) ∧ ¬ (incapSuspends i D ∧ incapExtinguishes i D) := by
  unfold incapSuspends incapExtinguishes; omega

/-- Source: DL 51/2011 [anexo] art. 83 n.º 2 a) (vigor 1900-01-01) "Cumprimento de medidas
disciplinares, até ao limite de 10 dias de ausência do posto de trabalho" -/
def discSuspends (d : Nat) : Prop := d ≤ 10

/-- Source: DL 51/2011 [anexo] art. 85 n.º 2 a) (vigor 1900-01-01) "ausência do posto de trabalho
por um período igual ou superior a 11 dias" -/
def discExtinguishes (d : Nat) : Prop := 11 ≤ d

theorem disc_partition (d : Nat) :
    (discSuspends d ∨ discExtinguishes d) ∧ ¬ (discSuspends d ∧ discExtinguishes d) := by
  unfold discSuspends discExtinguishes; omega

theorem disc_g_extinction_iff (d : Nat) (h : d ≤ cellMaxDays) :
    discExtinguishes d ↔ cellMaxDays < 2 * d := by
  simp [discExtinguishes, cellMaxDays] at *; omega

/-- Counted in hours, absences strictly between 10 and 11 days fall in neither article. -/
theorem disc_gap_hours : ∃ h : Nat, ¬ (h ≤ 10 * 24) ∧ ¬ (11 * 24 ≤ h) := ⟨250, by decide, by decide⟩

/-- Source: DL 51/2011 [anexo] art. 83 n.º 1 c) (vigor 1900-01-01) "pelo período de 120 dias
imediatamente posteriores ao parto" -/
def maternityDays : Nat := 120
/-- Source: DL 51/2011 [anexo] art. 85 n.º 1 b) (vigor 1900-01-01) "com a antecedência de 30 dias" -/
def resignNoticeDays : Nat := 30
/-- Source: DL 51/2011 [anexo] art. 85 n.º 1 g) (vigor 1900-01-01) "decorridos dois meses" -/
def adaptationMonths : Nat := 2
/-- Source: DL 51/2011 [anexo] art. 87 n.º 1 (vigor 1900-01-01) "avalia mensalmente" -/
def workEvalMonths : Nat := 1

/-- Shares of the remuneration `R` (scaled ×12) for funds a), b), c), d).
Source: Lei 115/2009 [anexo] art. 46 n.ºs 1–2 (vigor 1900-01-01)
"repartidas em quatro partes iguais … No caso de o condenado não se encontrar sujeito às obrigações
previstas nas alíneas c) ou d) …, o montante que lhes corresponde é repartido em partes iguais pelos
restantes fundos." (RGEP art. 90: received through the prison account.) -/
def split12 (R : Int) (hasC hasD : Bool) : Int × Int × Int × Int :=
  match hasC, hasD with
  | true, true => (3 * R, 3 * R, 3 * R, 3 * R)
  | true, false => (4 * R, 4 * R, 4 * R, 0)
  | false, true => (4 * R, 4 * R, 0, 4 * R)
  | false, false => (6 * R, 6 * R, 0, 0)

/-- Sequential reading when both c) and d) are absent: first redistribute c)'s quarter over the
three other funds, then d)'s (grown) share over a), b) — or in the other order. -/
def seqCD (R : Int) : Int × Int × Int × Int :=
  let a := 3 * R + R; let b := 3 * R + R; let d := 3 * R + R
  (a + d / 2, b + d / 2, 0, 0)
def seqDC (R : Int) : Int × Int × Int × Int :=
  let a := 3 * R + R; let b := 3 * R + R; let c := 3 * R + R
  (a + c / 2, b + c / 2, 0, 0)

theorem split_sequential_eq (R : Int) :
    seqCD R = split12 R false false ∧ seqDC R = split12 R false false ∧
    (∀ c d : Bool, let s := split12 R c d; s.1 + s.2.1 + s.2.2.1 + s.2.2.2 = 12 * R) := by
  have h : (3 * R + R) / 2 = 2 * R := by omega
  refine ⟨?_, ?_, ?_⟩
  · simp only [seqCD, split12, h, Prod.mk.injEq]; exact ⟨by omega, by omega, trivial⟩
  · simp only [seqDC, split12, h, Prod.mk.injEq]; exact ⟨by omega, by omega, trivial⟩
  · intro c d; cases c <;> cases d <;> simp [split12] <;> omega

/-! ## 5. Disciplinary procedure (working days) -/

/-- Source: Lei 115/2009 [anexo] art. 110 n.º 3 (vigor 1900-01-01)
"O procedimento disciplinar é considerado urgente, devendo ser concluído no prazo máximo de 10
dias úteis." -/
def procMaxWD : Nat := 10
/-- Source: DL 51/2011 [anexo] art. 163 n.º 2 (vigor 1900-01-01)
"O processo de inquérito é concluído em 10 dias úteis" -/
def inquiryMaxWD : Nat := 10
/-- Source: DL 51/2011 [anexo] art. 166 n.º 3 (vigor 1900-01-01)
"a data para o interrogatório é-lhe notificada com, pelo menos, três dias úteis de antecedência" -/
def lawyerNoticeWD : Nat := 3
/-- Source: DL 51/2011 [anexo] art. 162 n.º 2 (vigor 1900-01-01)
"apresentado ao director … até ao termo do dia útil seguinte ao conhecimento da ocorrência" -/
def autoMaxWD : Nat := 1

structure DiscTimeline where
  inquiry : Nat
  notice : Nat
  rest : Nat

def rgepDiscOK (lawyer : Bool) (t : DiscTimeline) : Prop :=
  t.inquiry ≤ inquiryMaxWD ∧ (lawyer = true → lawyerNoticeWD ≤ t.notice)

/-- Reading A: the statutory 10 WD also cover the inquiry. -/
def discReadingA (t : DiscTimeline) : Prop := t.inquiry + t.notice + t.rest ≤ procMaxWD
/-- Reading B: the 10 WD run from the opening of the disciplinary process (RGEP 165 n.º 1). -/
def discReadingB (t : DiscTimeline) : Prop := t.notice + t.rest ≤ procMaxWD

theorem discA_feasible_iff (i : Nat) :
    (∃ t : DiscTimeline, t.inquiry = i ∧ rgepDiscOK true t ∧ discReadingA t) ↔ i ≤ 7 := by
  constructor
  · rintro ⟨t, rfl, ⟨_, hn⟩, hA⟩
    have := hn rfl
    simp [discReadingA, procMaxWD, lawyerNoticeWD] at *; omega
  · intro h
    refine ⟨⟨i, 3, 0⟩, rfl, ⟨?_, fun _ => ?_⟩, ?_⟩ <;>
      simp [discReadingA, procMaxWD, lawyerNoticeWD, inquiryMaxWD] <;> omega

theorem discA_full_inquiry_infeasible (t : DiscTimeline) (hi : t.inquiry = inquiryMaxWD)
    (h : rgepDiscOK true t) : ¬ discReadingA t := by
  intro hA
  have := (discA_feasible_iff t.inquiry).1 ⟨t, rfl, h, hA⟩
  simp [inquiryMaxWD] at hi; omega

theorem discB_feasible (lawyer : Bool) (i : Nat) (hi : i ≤ inquiryMaxWD) :
    ∃ t : DiscTimeline, t.inquiry = i ∧ rgepDiscOK lawyer t ∧ discReadingB t ∧ 0 < t.rest :=
  ⟨⟨i, 3, 7⟩, rfl, ⟨hi, fun _ => by simp [lawyerNoticeWD]⟩, by simp [discReadingB, procMaxWD], by simp⟩

/-- Source: Lei 115/2009 [anexo] art. 115 n.ºs 3–4 (vigor 1900-01-01)
"A medida disciplinar prescreve nos prazos de quatro ou seis meses a contar do dia seguinte ao da
decisão … interrompe-se com o início de execução da medida." -/
def prescMonths (grave : Bool) : Nat := if grave then 6 else 4

/-- f)/g) measures start only when the impugnation deadline lapses or the TEP decides
(suspensive effect). Source: Lei 115/2009 [anexo] art. 114 n.º 2 (vigor 1900-01-01);
DL 51/2011 [anexo] art. 171 n.º 4 (vigor 1900-01-01). `e` = months from the decision to the final
TEP decision. -/
def executableInTime (grave : Bool) (e : Nat) : Prop := ∃ t, e ≤ t ∧ t ≤ prescMonths grave

theorem executable_iff (grave : Bool) (e : Nat) :
    executableInTime grave e ↔ e ≤ prescMonths grave :=
  ⟨fun ⟨t, h1, h2⟩ => by omega, fun h => ⟨e, Nat.le_refl _, h⟩⟩

/-- Simple infraction (only permanência obrigatória, f), can be at stake: cell measures, g), apply
only to grave infractions, CEPMPL 105 n.º 2). Modelling choice: no suspension of the 115 n.º 3
prescription during the impugnation is assumed (none is provided in art. 115). -/
theorem impugnation_prescribes (e : Nat) (h : 4 < e) : ¬ executableInTime false e := by
  rw [executable_iff]; simp [prescMonths]; omega

/-- Grave infraction (permanência or cell): prescribes unexecuted when the TEP decides after 6
months. -/
theorem impugnation_prescribes_grave (e : Nat) (h : 6 < e) : ¬ executableInTime true e := by
  rw [executable_iff]; simp [prescMonths]; omega

/-- Source: DL 51/2011 [anexo] art. 171 n.º 2 (vigor 1900-01-01)
"quando não seja previsível que num prazo máximo de 30 dias se possa dar início à execução" -/
def cellStartMaxDays : Nat := 30

/-- Source: DL 51/2011 [anexo] art. 161 n.º 5 (vigor 1900-01-01) "Se decorridos 10 dias se
mantiverem os pressupostos" (quarto de segurança); Lei 115/2009 [anexo] art. 93 n.º 4 (vigor
1900-01-01) "Decorridos 10 dias". -/
def securityRoomDays : Nat := 10

/-! ## 6. Open air, telephone, parcels -/

/-- Source: Lei 115/2009 [anexo] art. 51 n.ºs 1–2 (vigor 1900-01-01)
"não inferior a duas horas diárias … nunca podendo ser inferior a uma hora por dia" -/
def cepmpl51 (reduced : Bool) (m : Nat) : Prop := if reduced then 60 ≤ m else 120 ≤ m

/-- Source: DL 51/2011 [anexo] art. 173 n.º 4, art. 174 n.º 8 (vigor 1900-01-01)
"duração de duas horas diárias, que pode ser reduzida até uma hora" -/
def rgepDiscOpenAir (m : Nat) : Prop := 60 ≤ m ∧ m ≤ 120

/-- Source: DL 51/2011 [anexo] art. 65 n.º 7 (hunger strike: "não inferior a duas horas"),
art. 214 n.º 1 (regime de segurança: "duas horas diárias") (vigor 1900-01-01) -/
def rgepFullOpenAir (m : Nat) : Prop := 120 ≤ m

theorem rgep_open_air_within (m : Nat) :
    (rgepDiscOpenAir m → cepmpl51 true m) ∧ (rgepFullOpenAir m → cepmpl51 false m) := by
  simp [rgepDiscOpenAir, rgepFullOpenAir, cepmpl51]; omega

/-- Source: DL 51/2011 [anexo] art. 132 n.º 1 (vigor 2022-09-09)
"chamadas telefónicas pessoais para o exterior, com a duração de, pelo menos, 15 minutos por dia" -/
def commonCallMinPerDay : Nat := 15

/-- Source: DL 51/2011 [anexo] art. 209 n.º 1 (vigor 2022-09-09)
"três telefonemas por semana em telefone da rede fixa, com duração não superior a 10 minutos cada" -/
def segPhoneOK (calls : List Nat) : Prop := calls.length ≤ 3 ∧ ∀ c ∈ calls, c ≤ 10

/-- Source: DL 51/2011 [anexo] art. 210 n.º 2 (vigor 2022-09-09) lawyer call "não pode exceder
10 minutos"; art. 234 n.º 2 (vigor 2022-09-09) "duas chamadas telefónicas por mês, com a duração de
10 minutos cada". -/
def segLawyerCallMax : Nat := 10
def needyForeignerCalls : Nat × Nat := (2, 10)

theorem seg_phone_below_common (calls : List Nat) (h : segPhoneOK calls) :
    calls.sum ≤ 30 ∧ calls.sum < 7 * commonCallMinPerDay := by
  have := sum_le_len_mul 10 calls h.2
  have := h.1
  simp [commonCallMinPerDay]; omega

/-- Source: DL 51/2011 [anexo] art. 127 n.ºs 1, 3 (vigor 1900-01-01)
"uma encomenda por mês … com o peso máximo de 5 kg cada … recluso que não receba visitas regulares
a receber até um máximo de duas encomendas por mês" (grams). -/
def parcelsOK (noVisits : Bool) (ws : List Nat) : Prop :=
  ws.length ≤ (if noVisits then 2 else 1) ∧ ∀ w ∈ ws, w ≤ 5000

/-- Source: DL 51/2011 [anexo] art. 127 n.º 4 (vigor 1900-01-01) "peso máximo de 1 kg de alimentos
por encomenda"; art. 126 n.º 4 (vigor 1900-01-01) "até quatro cartas por mês". -/
def foodPerParcelG : Nat := 1000
def needyLettersPerMonth : Nat := 4

theorem parcels_month_weight (nv : Bool) (ws : List Nat) (h : parcelsOK nv ws) :
    ws.sum ≤ (if nv then 10000 else 5000) := by
  have := sum_le_len_mul 5000 ws h.2
  have := h.1
  cases nv <;> simp at * <;> omega

/-! ## 7. Regime de segurança review and other periodicities -/

/-- Source: DL 51/2011 [anexo] art. 219 n.º 1 (vigor 1900-01-01) "reavaliada no prazo máximo de
seis meses, ou de três meses no caso de recluso com idade até aos 21 anos" -/
def rgepReevalMonths (age : Nat) : Nat := if age ≤ 21 then 3 else 6
/-- Source: Lei 115/2009 [anexo] art. 15 n.º 5 (vigor 1900-01-01) (same wording) -/
def statReevalMonths (age : Nat) : Nat := if age ≤ 21 then 3 else 6

/-- Source: DL 51/2011 [anexo] art. 118 n.º 3 (vigor 1900-01-01) "decorridos seis meses sobre a
decisão"; art. 124 n.ºs 1, 5 (vigor 1900-01-01) suspension "por um período máximo de seis meses",
new request "decorridos seis meses sobre a revogação". -/
def reappraisalMonths : Nat := 6

/-- Source: DL 51/2011 [anexo] art. 250 n.º 2 (vigor 1900-01-01) "periodicidade quinzenal";
art. 222 n.º 1 (vigor 1900-01-01) remand prisoners "sempre que possível todos os dias". -/
def parentsVisitDays : Nat := 15

theorem reeval_identical (age : Nat) : rgepReevalMonths age = statReevalMonths age := rfl

end Law.Penal.RegulamentoPrisional
