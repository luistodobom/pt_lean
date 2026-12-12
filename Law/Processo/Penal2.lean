import Law.Common

/-!
# Código de Processo Penal (arts. 1–240, second part) — assistente, procedural time, searches and
# seizures, interception, coercive measures (cumulation, substitution, durations, reexamination),
# habeas corpus and compensation for unlawful deprivation of liberty

## (1) What is formalized (all text read from `data/dre.sqlite3`)
The CPP is approved by `DL 78/1987`; its articles live in ctx `corpo` with path
`Diploma > CÓDIGO DE PROCESSO PENAL > …` (each article has a single version in the DB; the vigor of
that consolidated version is quoted in every `Source:` line). This module complements
`Law/Processo/Penal.lean` (which formalizes the *admissibility thresholds* of arts. 196–203, the
art. 215 table, art. 218 n.º 1, arts. 103/104/107/107-A and others) and covers the articles of
arts. 1–240 that it does not cite. Where a rule of that module is needed it is **re-stated locally**
with its own `Source:` line (art. 1 j)/l), the thresholds of arts. 197–202, the art. 215 table).
* art. 68 n.º 1 a)–e), n.ºs 2–3 (vigor 2022-03-21), art. 70 n.ºs 1–2 (vigor 2007-09-15): who may be
  assistente; the "maiores de 16 anos" / "menor de 16 anos" boundary; one lawyer per crime-group.
* art. 103 n.ºs 3–4 (vigor 2019-05-23): interrogation of the arguido (night ban 0–7 h; 4 h + one
  resumption of 4 h after ≥ 60 min); art. 105 n.ºs 1–3 (vigor 2015-05-14), art. 106 n.º 1
  (vigor 1900-01-01), arts. 108–110 (vigor 1900-01-01): default terms and acceleration;
  art. 113 n.ºs 2, 3, 5, 12 (vigor 2026-09-01): presumed dates of notification.
* art. 174 n.ºs 4–5 (vigor 2022-03-21), art. 177 n.ºs 1–3 (vigor 2007-09-15): searches, the 7–21 h
  window for domiciliary searches, who may order them by day and by night.
* art. 178 n.º 6 (vigor 2020-10-01), art. 179 n.º 1 (vigor 1900-01-01), art. 185 n.ºs 3, 8, 10
  (vigor 2026-09-01), art. 186 n.ºs 3–4 (vigor 2020-10-01), art. 187 n.ºs 1, 3, 6 (vigor 2021-12-24),
  art. 188 n.ºs 3–4 (vigor 2007-09-15), art. 189 n.º 2 (vigor 2007-09-15): seizures and interception.
* arts. 192 n.º 3 (vigor 2026-09-01), 193 n.ºs 2–3 (vigor 2007-09-15), 194 n.ºs 2–3, 5
  (vigor 2022-03-21), 195 (vigor 1900-01-01): general conditions, subsidiarity, judge vs request.
* Cumulation and substitution: arts. 196 n.º 8 (vigor 2022-08-02), 197 n.º 2 (vigor 2022-03-21),
  198 n.º 2 (vigor 2007-09-15), 199 n.º 1 (vigor 2022-03-21), 200 n.ºs 1, 4 (vigor 2025-11-25),
  201 n.º 2 (vigor 2007-09-15), 205 (vigor 1900-01-01); arts. 208, 210, 211 (vigor 1900-01-01/1999).
* Durations: art. 215 n.ºs 1–3, 5, 6, 8 (vigor 2021-12-24, re-stated), 218 n.ºs 1–3 (vigor
  2007-09-15), 212 n.º 2 (vigor 2015-10-04), **213 n.º 1 (vigor 2007-09-15) reexamination every
  3 months, proved for every calendar date**, 214 n.º 2 (vigor 2013-03-23), 217 n.º 2 (vigor 2007-09-15).
* arts. 219 n.º 1 (vigor 2026-09-01), 220 n.º 1 (vigor 1995-12-03), 221 n.º 4, 222 n.º 2,
  223 n.ºs 2, 4, 6 (vigor 1900-01-01): appeal and habeas corpus; arts. 225 (vigor 2022-03-21),
  226 (vigor 1900-01-01): compensation.
* Month arithmetic: `DL 47344/1966 [anexo]` (Código Civil) art. 279 c) (vigor 1900-01-01), to which
  CPP art. 104 n.º 1 leads through civil procedure (`addMonths`, with end-of-month clamping).

Units: dates are `Law.Date`; comparisons via `Date.key`; day numbers and weekdays as in
`Law.Date.toDays` (weekday = `(n+2) % 7`, 5 = Saturday, 6 = Sunday); time of day in minutes
(0–1440); durations of measures in calendar months; sanctions in UC (parameter).

## (2) FINDINGS (proved)
Calendar / reexamination (art. 213 n.º 1 a) with CC art. 279 c))
* `addMonths_chain`, `addMonths_drift`, `grid_drift_example`: "três meses a contar … do último
  reexame" counted from the *last* reexamination drifts **earlier** than the quarterly grid counted from
  the application date (end-of-month clamping is not undone): chained deadlines are never later than the
  grid and at most 3 days earlier, for every date. Hence `grid_not_compliant`: scheduling reexams on the
  quarterly anniversaries of the application (e.g. PP applied 2026-11-30: 2027-02-28, then 2027-05-30)
  **violates** art. 213 n.º 1 a) — the second deadline is 2027-05-28.
* `reexam_lower_bound` (∀ dates, ∀ schedules): a detention lasting `L` months needs at least
  `⌈(L−3)/3⌉` periodic reexaminations; `reexam_min_215` instantiates it with every art. 215 limit
  (≥ 15 reexaminations at 46 months, the largest limit of art. 215 n.ºs 1–5; n.º 6 can go higher and is
  not instantiated); `first_reexam_before_extinction`: under every level and phase of art. 215 the first
  reexamination deadline falls strictly before the earliest extinction (an immediate consequence of the
  smallest limit, 4 months, exceeding 3), so art. 213 is never mooted by art. 215 n.ºs 1–5. `drift_forces_extra_reexam`: the bound is not always attained —
  for PP applied 2026-11-30 and lasting 6 months, *every* schedule with a single reexamination lapses
  (two are needed although `⌈(6−3)/3⌉ = 1`).
Assistente (art. 68)
* `assistente_gap_iff`: if "maiores de 16 anos" (a)) is read strictly (age > 16) while d) covers
  "menor de 16 anos", then for an offended person aged exactly 16 in a public crime outside e) **nobody**
  can become assistente under art. 68 n.º 1 a), b), d), e) — exactly that configuration (c) concerns a
  deceased offended and special laws, n.º 1 proémio, are not modelled); under the inclusive reading
  (`assistente_total`) someone always can. CP art. 113 n.º 4 uses the same "menor de 16 anos" line for the right of complaint,
  so only the inclusive reading is coherent.
Time
* `interrog_max`, `interrog_full_window`: art. 103 n.ºs 3–4 allow at most 480 minutes of interrogation per
  day, and a full 480-minute day is possible only if it starts between 07:00 and 15:00 (outside the
  night-time exceptions of n.º 3 a), b), which are not modelled).
* `notif_compare`: with weekends as the only non-working days, the art. 113 n.º 2 (and n.º 12) presumption
  lands 3–5 days after posting, the n.º 5 "5.º dia útil" 5–7 days after, and **always strictly later**;
  the n.º 2 date is +5 exactly when posting on a Wednesday. n.º 3 counts from the deposit date
  (not posting); `pres2_le_pres3_deposit`: n.º 2 is never later than n.º 3 for any deposit ≥ posting.
Searches (arts. 174, 177)
* `day_night_overlap_iff`: "entre as 7 e as 21 horas" and "entre as 21 e as 7 horas" overlap exactly at
  07:00 and 21:00 under the literal closed reading; `half_open_coherent`: reading the day window as
  [07:00, 21:00) leaves a single shared instant (07:00), removed by reading the night window as
  [21:00, 07:00) too (`half_open_partition`).
* `night_implies_day`: for every authority (judge, MP, OPC) and every case, a lawful night-time
  domiciliary search is also lawful by day — the night regime is a pure restriction.
* `violent_inversion`: for violent crime with maximum in [5, 8) years (art. 1 j) but not l)), with
  imminent danger, an OPC may search a home **by day without any warrant** (art. 177 n.º 3 a) → 174 n.º 5
  a) "criminalidade violenta"), while **not even the judge** may order it by night (177 n.º 2 a) requires
  "especialmente violenta").
* `tap_wider_than_mail_iff`: interception (art. 187 n.º 1) is admissible whenever correspondence seizure
  (art. 179 n.º 1 b)) is, and strictly more: exactly for catalogue crimes with maximum ≤ 3 years.
  `report_lag`: under art. 188 n.ºs 3–4, the latest lawful date for intercepted material to reach the
  judge is between 48 h and 408 h (17 days) after interception (both attained, `report_lag_tight`).
Coercive measures
* `cumulation_consistent`, `cumulation_exhaustive_conflict_iff`: the cumulation clauses (196 n.º 8,
  198 n.º 2, 199 n.º 1, 201 n.º 2, 205) are consistent if 201 n.º 2 is read as a non-exhaustive
  permission; read as exhaustive ("only with não contactar") it contradicts 196 n.º 8 and 199 n.º 1
  exactly on the pairs OPH–TIR and OPH–suspensão. `custodial_same_exclusions`: PP and OPH exclude exactly
  the same measures (caução, apresentação periódica).
* `caucao_substitute_iff`: under art. 197 n.º 2, for crimes with maximum ≤ 6 months a caução the arguido
  cannot pay has a substitute only through art. 200 n.º 4 (ameaça/coação/perseguição); otherwise none.
* `r210_agree_outside_f`, `r210_211_f_case`: art. 210 (measures of 198–201 while PP is pending) and
  art. 211 n.º 2 (OPH during suspension of PP): read as subject to the thresholds of 198–201 they lose
  nothing for PP under 202 a)–e), but for PP under 202 f) with a crime ≤ 6 months (other than
  ameaça/coação/perseguição, art. 200 n.º 4) the 210 set is empty and 211 n.º 2 imposes an OPH that
  art. 201 n.º 1 would not allow.
* `limit_antitone_iff`: maximum durations by measure (218 n.º 1: 198–199 doubled base periods;
  218 n.ºs 2–3: 200 and 201 get the full art. 215) decrease with severity (TIR ≤ … ≤ PP) **iff** the
  level is not art. 215 n.º 3 or the phase is instrução, with or without the n.º 5 increment; at the
  n.º 3 level the art. 200 prohibitions outlast periodic reporting (12 > 8, 30 > 28, 40 > 36 months,
  more with n.º 5). Art. 215 n.º 6 is not modelled here.
* `puerperio_le`, `puerperio_eq_iff`: art. 211 n.º 1 "quando se esgotar o terceiro mês posterior ao
  parto": counted as 3 months from birth (CC 279 c)) it never ends later than the end of the third
  calendar month after birth, and coincides with it iff the birth day is ≥ the last day of that month.
* `n6_excludes_214n2`: when art. 215 n.º 6 actually elevates the limit (half the penalty above the
  ordinary limit), art. 214 n.º 2 can never extinguish the detention within that limit (arithmetically
  immediate: served ≤ pen/2 < pen; n.º 6's condition of confirmation on appeal is not modelled).
Compensation
* `contribution_bars_iff`: after the arguido's own fault (art. 225 n.º 2) compensation survives exactly
  on grounds a) and d).
* `early_reading_defeats_225c`, `late_reading_timely`: if the one-year term of art. 226 n.º 1 ran from
  the *earlier* of release/final decision, a claim on ground 225 n.º 1 c) (proved only by the final
  decision) would be time-barred for every case where the decision comes more than a year after release;
  from the *later* event a timely filing date always exists (the day of the final decision,
  `late_reading_timely`).

## (3) Deliberately left out
* Non-quantitative content: arts. 69 (powers of the assistente), 175–176, 180–184, 190, 191, 193 n.º 1,
  194 n.ºs 4, 6–11, 206–207, 209, 212 n.ºs 1, 3–4, 213 n.ºs 2–5, 216, 220 n.ºs 2–3, 224, 227–228;
  concrete perigos of art. 204 (only the ground letter is used for art. 194 n.ºs 2–3).
* Judicial holidays and public holidays (only weekends are non-working days in `notif_compare`);
  terms of hours are kept as hour counts (178 n.º 6, 187 n.º 3, 188 n.º 4, 200 n.º 4).
* Arts. 1–67, 71–102, 111–173 not listed above are either non-quantitative or already formalized in
  `Law/Processo/Penal.lean` (arts. 1, 13, 14, 16, 41, 77, 103 n.º 1–2, 104, 107, 107-A, 141, 145, 152)
  or `Law/Prazos/*`.
-/

namespace Law.Processo.Penal2

open Law

/-! ## 0. Calendar months (CC art. 279 c)) -/

/-- A real calendar date (month 1–12, day within the month). -/
def Ok (t : Date) : Prop := 1 ≤ t.m ∧ t.m ≤ 12 ∧ 1 ≤ t.d ∧ t.d ≤ Date.daysInMonth t.y t.m

/-- Absolute month index. -/
def mIdx (t : Date) : Nat := t.y * 12 + (t.m - 1)

/-- Day `d` of month index `i`, clamped to the last day of that month. -/
def ofIdx (i d : Nat) : Date :=
  ⟨i / 12, i % 12 + 1, min d (Date.daysInMonth (i / 12) (i % 12 + 1))⟩

/-- "O prazo fixado em semanas, meses ou anos, a contar de certa data, termina às 24 horas do dia que
corresponda, dentro da última semana, mês ou ano, a essa data; mas, se no último mês não existir dia
correspondente, o prazo finda no último dia desse mês".
Source: DL 47344/1966 [anexo] art. 279 c) (vigor 1900-01-01); applied through DL 78/1987 [corpo]
art. 104 n.º 1 (vigor 2007-09-15). -/
def addMonths (t : Date) (k : Nat) : Date := ofIdx (mIdx t + k) t.d

theorem dim_bounds (y m : Nat) : 28 ≤ Date.daysInMonth y m ∧ Date.daysInMonth y m ≤ 31 := by
  unfold Date.daysInMonth; split <;> (try split) <;> omega

theorem mIdx_ofIdx (i d : Nat) : mIdx (ofIdx i d) = i := by
  simp only [mIdx, ofIdx]; omega

theorem ofIdx_ok (i d : Nat) (hd : 1 ≤ d) : Ok (ofIdx i d) := by
  have := dim_bounds (i / 12) (i % 12 + 1)
  simp only [Ok, ofIdx]; omega

theorem addMonths_ok (t : Date) (k : Nat) (h : Ok t) : Ok (addMonths t k) :=
  ofIdx_ok _ _ h.2.2.1

theorem addMonths_zero (t : Date) (h : Ok t) : addMonths t 0 = t := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  cases t with
  | mk y m d =>
    simp only [addMonths, ofIdx, mIdx, Nat.add_zero] at *
    have e1 : (y * 12 + (m - 1)) / 12 = y := by omega
    have e2 : (y * 12 + (m - 1)) % 12 + 1 = m := by omega
    rw [e1, e2]; simp; omega

theorem ofIdx_lt (i j d e : Nat) (h : i < j) : (ofIdx i d).key < (ofIdx j e).key := by
  have := dim_bounds (i / 12) (i % 12 + 1)
  simp only [ofIdx, Date.key]; omega

/-- More months, strictly later date (for every start date). -/
theorem addMonths_strict (t : Date) (a b : Nat) (h : a < b) :
    (addMonths t a).key < (addMonths t b).key := ofIdx_lt _ _ _ _ (by omega)

/-- **Drift**: adding `a` then `b` months never lands later than adding `a + b` at once. -/
theorem addMonths_chain (t : Date) (a b : Nat) :
    (addMonths (addMonths t a) b).key ≤ (addMonths t (a + b)).key := by
  simp only [addMonths]; rw [mIdx_ofIdx, Nat.add_assoc]
  simp only [ofIdx, Date.key]; omega

/-- … and the drift is at most 3 days (same month, clamped day ≥ 28). -/
theorem addMonths_drift (t : Date) (a b : Nat) :
    (addMonths t (a + b)).key ≤ (addMonths (addMonths t a) b).key + 3 := by
  have h1 := dim_bounds ((mIdx t + a) / 12) ((mIdx t + a) % 12 + 1)
  have h2 := dim_bounds ((mIdx t + (a + b)) / 12) ((mIdx t + (a + b)) % 12 + 1)
  simp only [addMonths]; rw [mIdx_ofIdx, Nat.add_assoc]
  simp only [ofIdx, Date.key] at *; omega

/-- Month addition is monotone in the start date. -/
theorem addMonths_mono (s t : Date) (k : Nat) (hs : Ok s) (ht : Ok t) (h : s.key ≤ t.key) :
    (addMonths s k).key ≤ (addMonths t k).key := by
  obtain ⟨s1, s2, s3, s4⟩ := hs
  obtain ⟨t1, t2, t3, t4⟩ := ht
  have := dim_bounds s.y s.m
  have := dim_bounds t.y t.m
  simp only [Date.key] at h
  by_cases e : mIdx s = mIdx t
  · have hy : s.y = t.y := by simp only [mIdx] at e; omega
    have hm : s.m = t.m := by simp only [mIdx] at e; omega
    have hd : s.d ≤ t.d := by omega
    simp only [addMonths, ofIdx, Date.key, e]; omega
  · have : mIdx s < mIdx t := by simp only [mIdx] at e ⊢; omega
    exact Nat.le_of_lt (ofIdx_lt _ _ _ _ (by omega))

/-- Witness of the drift: 2026-11-30 + 3 + 3 months = 2027-05-28, but + 6 months = 2027-05-30. -/
theorem grid_drift_example :
    addMonths (addMonths ⟨2026, 11, 30⟩ 3) 3 = ⟨2027, 5, 28⟩ ∧ addMonths ⟨2026, 11, 30⟩ 6 = ⟨2027, 5, 30⟩ := by
  decide

/-! ## 1. Assistente (arts. 68, 70) -/

/-- Art. 68 n.º 1 a): "Os ofendidos … desde que maiores de 16 anos". `strict = true`: age > 16;
`strict = false`: aged 16 or more. Source: DL 78/1987 [corpo] art. 68 n.º 1 a) (vigor 2022-03-21) -/
def a68a (strict : Bool) (age : Nat) : Bool := if strict then decide (16 < age) else decide (16 ≤ age)

/-- Art. 68 n.º 1 d): "No caso de o ofendido ser menor de 16 anos ou por outro motivo incapaz, o
representante legal …". Source: DL 78/1987 [corpo] art. 68 n.º 1 d) (vigor 2022-03-21) -/
def a68d (age : Nat) (incapaz : Bool) : Bool := decide (age < 16) || incapaz

/-- Someone may become assistente for a living offended person: a) the offended; b) whoever's
complaint the procedure depends on (here: the offended, in semi-public/private crimes); d) the
representative; e) anyone, for the listed crimes (peace and humanity, corruption, …). Not modelled:
c) (deceased offended) and "pessoas e entidades a quem leis especiais conferirem esse direito".
Source: DL 78/1987 [corpo] art. 68 n.º 1 a), b), d), e) (vigor 2022-03-21) -/
def assistentePossible (strict : Bool) (age : Nat) (queixa incapaz listE : Bool) : Bool :=
  a68a strict age || queixa || a68d age incapaz || listE

/-- **Gap of the strict reading**: nobody can become assistente exactly for a capable offended aged 16
in a public crime outside the art. 68 n.º 1 e) list, and only under the strict reading. -/
theorem assistente_gap_iff (strict : Bool) (age : Nat) (queixa incapaz listE : Bool) :
    assistentePossible strict age queixa incapaz listE = false ↔
      strict = true ∧ age = 16 ∧ queixa = false ∧ incapaz = false ∧ listE = false := by
  cases strict <;> cases queixa <;> cases incapaz <;> cases listE <;>
    simp [assistentePossible, a68a, a68d]
  all_goals omega

/-- Under the inclusive reading a) and the age part of d) partition all ages. -/
theorem assistente_total (age : Nat) :
    (a68a false age || a68d age false) = true ∧ (a68a false age && a68d age false) = false := by
  simp only [a68a, a68d, Bool.or_false, if_neg Bool.false_ne_true]
  by_cases h : 16 ≤ age <;> simp [h] <;> omega

/-- Art. 68 n.º 2: "no prazo de 10 dias a contar da advertência"; n.º 3 a): "Até cinco dias antes do
início do debate instrutório ou da audiência de julgamento" (day numbers).
Source: DL 78/1987 [corpo] art. 68 n.ºs 2, 3 a) (vigor 2022-03-21) -/
def assistDeadline2 (advert : Nat) : Nat := advert + 10
/-- Source: DL 78/1987 [corpo] art. 68 n.º 3 a) (vigor 2022-03-21) -/
def assistDeadline3a (debate : Nat) : Nat := debate - 5

/-- Art. 70 n.ºs 1–2: one lawyer per group of assistentes for each crime, "não sendo todavia lícito a
cada pessoa ter mais de um representante": a representation is a function person ↦ lawyer, and every
crime-group (without incompatible interests) has a single lawyer.
Source: DL 78/1987 [corpo] art. 70 n.ºs 1–2 (vigor 2007-09-15) -/
def groupOk (lawyer : Nat → Nat) (g : List Nat) : Prop := ∀ p ∈ g, ∀ q ∈ g, lawyer p = lawyer q

/-- A person offended by two crimes ties the two groups to one lawyer. -/
theorem shared_member_same_lawyer (lawyer : Nat → Nat) (g1 g2 : List Nat) (p : Nat)
    (h1 : groupOk lawyer g1) (h2 : groupOk lawyer g2) (hp1 : p ∈ g1) (hp2 : p ∈ g2) :
    ∀ a ∈ g1, ∀ b ∈ g2, lawyer a = lawyer b := by
  intro a ha b hb
  rw [h1 a ha p hp1, h2 p hp2 b hb]

/-! ## 2. Procedural time (arts. 103, 105, 106, 108–110, 113) -/

/-- An interrogation session, in minutes of the day `[a, b]`. -/
structure Sess where
  a : Nat
  b : Nat
  deriving Repr

/-- Art. 103 n.º 3: "não pode ser efectuado entre as 0 e as 7 horas" (outside the exceptions of a), b));
n.º 4: "duração máxima de quatro horas, podendo ser retomado, em cada dia, por uma só vez e idêntico
prazo máximo, após um intervalo mínimo de sessenta minutos".
Source: DL 78/1987 [corpo] art. 103 n.ºs 3–4 (vigor 2019-05-23) -/
def sessOk (s : Sess) : Prop := s.a ≤ s.b ∧ s.b - s.a ≤ 240 ∧ 420 ≤ s.a ∧ s.b ≤ 1440

/-- Source: DL 78/1987 [corpo] art. 103 n.º 4 (vigor 2019-05-23) -/
def dayOk : List Sess → Prop
  | [] => True
  | [s] => sessOk s
  | [s, t] => sessOk s ∧ sessOk t ∧ s.b + 60 ≤ t.a
  | _ => False

def total : List Sess → Nat
  | [] => 0
  | s :: ss => (s.b - s.a) + total ss

/-- At most 8 hours of interrogation per day. -/
theorem interrog_max (ss : List Sess) (h : dayOk ss) : total ss ≤ 480 := by
  match ss, h with
  | [], _ => simp [total]
  | [s], h => simp only [dayOk, sessOk] at h; simp [total]; omega
  | [s, t], h => simp only [dayOk, sessOk] at h; simp [total]; omega

/-- A full 480-minute day must start between 07:00 and 15:00 (and attains 4 h + 1 h + 4 h). -/
theorem interrog_full_window (s t : Sess) (h : dayOk [s, t]) (hf : total [s, t] = 480) :
    420 ≤ s.a ∧ s.a ≤ 900 := by
  simp only [dayOk, sessOk] at h; simp [total] at hf; omega

theorem interrog_full_attained : dayOk [⟨900, 1140⟩, ⟨1200, 1440⟩] ∧ total [⟨900, 1140⟩, ⟨1200, 1440⟩] = 480 := by
  simp [dayOk, sessOk, total]

/-- Art. 105 n.º 1: "é de 10 dias o prazo para a prática de qualquer acto processual"; n.º 2: "dois dias"
for despachos de mero expediente / urgentes. Art. 106 n.º 1: "no prazo de dois dias".
Source: DL 78/1987 [corpo] art. 105 n.ºs 1–2 (vigor 2015-05-14); art. 106 n.º 1 (vigor 1900-01-01) -/
def defaultTerm (expediente : Bool) : Nat := if expediente then 2 else 10

/-- Art. 105 n.º 3: "Decorridos três meses sobre o termo do prazo … devem … consignar a concreta razão".
Source: DL 78/1987 [corpo] art. 105 n.º 3 (vigor 2015-05-14) -/
def lateReasonDue (termEnd : Date) : Date := addMonths termEnd 3

/-- Art. 109 n.º 2: remission "em três dias"; n.º 3: PGR decides "no prazo de cinco dias"; n.º 5 b):
complementary information "no prazo máximo de cinco dias"; c) inquiry "que não pode exceder quinze dias".
Source: DL 78/1987 [corpo] art. 109 n.ºs 2, 3, 5 (vigor 1900-01-01) -/
def accelPGRDays (info inquiry : Bool) : Nat := 3 + 5 + (if info then 5 else 0) + (if inquiry then 15 else 0)

/-- Sanction frames in UC for manifestly unfounded requests: art. 110 ("entre seis e vinte UCS"),
art. 221 n.º 4 ("entre seis e vinte UCs"), art. 223 n.º 6 ("entre 6 UC e 30 UC").
Source: DL 78/1987 [corpo] arts. 110, 221 n.º 4, 223 n.º 6 (vigor 1900-01-01) -/
def sanctionUC : Nat → Nat × Nat
  | 110 => (6, 20) | 221 => (6, 20) | 223 => (6, 30) | _ => (0, 0)

/-- Next working day (weekends only), day numbers as in `Date.toDays`. -/
def nextUtil (n : Nat) : Nat :=
  if (n + 2) % 7 = 5 then n + 2 else if (n + 2) % 7 = 6 then n + 1 else n

/-- Art. 113 n.º 2 (registered post) and n.º 12 (electronic): "presumem-se feitas no terceiro dia
posterior ao do seu envio, quando seja útil, ou no primeiro dia útil seguinte a esse, quando o não seja".
Source: DL 78/1987 [corpo] art. 113 n.ºs 2, 12 (vigor 2026-09-01) -/
def pres2 (n : Nat) : Nat := nextUtil (n + 3)

/-- Art. 113 n.º 3: simple post, "no 5.º dia posterior à data indicada na declaração".
Source: DL 78/1987 [corpo] art. 113 n.º 3 (vigor 2026-09-01) -/
def pres3 (n : Nat) : Nat := n + 5

/-- `k`-th working day after `n`. Art. 113 n.º 5: "no 5.º dia útil posterior à data de expedição" is
`utilAfter n 5`. Source: DL 78/1987 [corpo] art. 113 n.º 5 (vigor 2026-09-01) -/
def utilAfter (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextUtil (utilAfter n k + 1)

theorem nextUtil_add7 (n : Nat) : nextUtil (n + 7) = nextUtil n + 7 := by
  unfold nextUtil
  have : (n + 7 + 2) % 7 = (n + 2) % 7 := by omega
  rw [this]; split <;> (try split) <;> omega

theorem utilAfter_add7 (n k : Nat) : utilAfter (n + 7) k = utilAfter n k + 7 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [utilAfter, ih]
    rw [show utilAfter n k + 7 + 1 = (utilAfter n k + 1) + 7 by omega, nextUtil_add7]

theorem utilAfter_shift (r q k : Nat) : utilAfter (r + 7 * q) k = utilAfter r k + 7 * q := by
  induction q with
  | zero => rfl
  | succ q ih => rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega, utilAfter_add7, ih]; omega

theorem pres2_shift (r q : Nat) : pres2 (r + 7 * q) = pres2 r + 7 * q := by
  induction q with
  | zero => rfl
  | succ q ih =>
    rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega]
    simp only [pres2] at *
    rw [show r + 7 * q + 7 + 3 = (r + 7 * q + 3) + 7 by omega, nextUtil_add7, ih]; omega

private theorem notif_base : ∀ r, r < 7 → r + 3 ≤ pres2 r ∧ pres2 r ≤ r + 5 ∧ r + 5 ≤ utilAfter r 5 ∧
    utilAfter r 5 ≤ r + 7 ∧ pres2 r < utilAfter r 5 ∧ (pres2 r = r + 5 ↔ (r + 2) % 7 = 2) := by
  decide

/-- **Notification presumptions compared, for every posting day**: n.º 2 ∈ [+3, +5], equal to +5 iff
posted on a Wednesday (weekday 2); n.º 5 ∈ [+5, +7] and always strictly later than n.º 2; hence also
n.º 2 ≤ n.º 3. -/
theorem notif_compare (n : Nat) : n + 3 ≤ pres2 n ∧ pres2 n ≤ pres3 n ∧ n + 5 ≤ utilAfter n 5 ∧
    utilAfter n 5 ≤ n + 7 ∧ pres2 n < utilAfter n 5 ∧ (pres2 n = n + 5 ↔ (n + 2) % 7 = 2) := by
  have h := Nat.div_add_mod n 7
  have hb := notif_base (n % 7) (Nat.mod_lt _ (by decide))
  have e1 := pres2_shift (n % 7) (n / 7)
  have e2 := utilAfter_shift (n % 7) (n / 7) 5
  rw [show n % 7 + 7 * (n / 7) = n by omega] at e1 e2
  rw [e1, e2]
  have : (n + 2) % 7 = (n % 7 + 2) % 7 := by omega
  simp only [pres3]; rw [this]; omega

/-- n.º 3 counts from the deposit date declared by the distributor, not from posting; since the deposit
cannot precede posting, n.º 2 (from posting) is still never later than n.º 3 (from the deposit). -/
theorem pres2_le_pres3_deposit (posting deposit : Nat) (h : posting ≤ deposit) :
    pres2 posting ≤ pres3 deposit := by
  have := (notif_compare posting).2.1; simp only [pres3] at *; omega

/-! ## 3. Searches, seizures, interception (arts. 174–189) -/

/-- Literal time windows (minutes of the day, `t < 1440`): art. 177 n.º 1 "entre as 7 e as 21 horas";
n.º 2 "Entre as 21 e as 7 horas". Source: DL 78/1987 [corpo] art. 177 n.ºs 1–2 (vigor 2007-09-15) -/
def dayLit (t : Nat) : Bool := decide (420 ≤ t) && decide (t ≤ 1260)
/-- Source: DL 78/1987 [corpo] art. 177 n.º 2 (vigor 2007-09-15) -/
def nightLit (t : Nat) : Bool := decide (1260 ≤ t) || decide (t ≤ 420)
/-- Half-open reading [07:00, 21:00). -/
def dayHO (t : Nat) : Bool := decide (420 ≤ t) && decide (t < 1260)

/-- The literal windows overlap exactly at 07:00 and 21:00. -/
theorem day_night_overlap_iff (t : Nat) :
    (dayLit t && nightLit t) = true ↔ (t = 420 ∨ t = 1260) := by
  simp [dayLit, nightLit]; omega

/-- Under the half-open reading of the day window, the literal night window loses exactly 21:00. -/
theorem half_open_coherent (t : Nat) (ht : t < 1440) :
    (dayHO t = true ∧ nightLit t = true) ↔ t = 420 := by
  simp [dayHO, nightLit]; omega

/-- Night window read as `[21:00, 07:00)` (open at 07:00). -/
def nightHO (t : Nat) : Bool := decide (1260 ≤ t) || decide (t < 420)

/-- With both windows half-open, every minute of the day is in exactly one of them. -/
theorem half_open_partition (t : Nat) : (dayHO t != nightHO t) = true := by
  simp only [dayHO, nightHO]; by_cases h1 : 420 ≤ t <;> by_cases h2 : t < 1260 <;> simp [h1, h2] <;> omega

inductive Auth | juiz | mp | opc
  deriving DecidableEq, Repr

/-- Facts of a case relevant to arts. 174 n.º 5 and 177 n.º 2 (maximum penalty in months). -/
structure SCase where
  maxM : Nat
  terror : Bool := false
  violentKind : Bool := false
  altOrg : Bool := false
  imminent : Bool := false
  consent : Bool := false
  flagrante : Bool := false
  deriving Repr

/-- "'Criminalidade violenta' … máximo igual ou superior a 5 anos"; "'especialmente violenta' … igual ou
superior a 8 anos". Source: DL 78/1987 [corpo] art. 1 n.º 1 j), l) (vigor 2023-02-15) -/
def violenta (c : SCase) : Bool := c.violentKind && decide (60 ≤ c.maxM)
/-- Source: DL 78/1987 [corpo] art. 1 n.º 1 l) (vigor 2023-02-15) -/
def especViolenta (c : SCase) : Bool := c.violentKind && decide (96 ≤ c.maxM)

/-- Art. 174 n.º 5: searches by OPC without warrant: a) "terrorismo, criminalidade violenta ou altamente
organizada, quando haja fundados indícios da prática iminente de crime que ponha em grave risco a vida";
b) consent; c) "detenção em flagrante por crime a que corresponda pena de prisão".
Source: DL 78/1987 [corpo] art. 174 n.º 5 (vigor 2022-03-21) -/
def n174_5 (c : SCase) : Bool :=
  ((c.terror || violenta c || c.altOrg) && c.imminent) || c.consent || (c.flagrante && decide (0 < c.maxM))

/-- Art. 177 n.º 2: night-time domiciliary search only in a) "Terrorismo ou criminalidade especialmente
violenta ou altamente organizada"; b) consent; c) "Flagrante delito … pena de prisão superior, no seu
máximo, a 3 anos". Source: DL 78/1987 [corpo] art. 177 n.º 2 (vigor 2007-09-15) -/
def n177_2 (c : SCase) : Bool :=
  (c.terror || especViolenta c || c.altOrg) || c.consent || (c.flagrante && decide (36 < c.maxM))

/-- Lawfulness of a domiciliary search by authority, case and time (`night`).
n.º 1: judge, 7–21 h; n.º 2: night only in its cases; n.º 3 a): MP/OPC by day in the cases of 174 n.º 5;
n.º 3 b): MP/OPC by night in the cases of n.º 2 b), c).
Source: DL 78/1987 [corpo] art. 177 n.ºs 1–3 (vigor 2007-09-15) -/
def domLawful : Auth → SCase → Bool → Bool
  | .juiz, c, night => if night then n177_2 c else true
  | _, c, night => if night then c.consent || (c.flagrante && decide (36 < c.maxM)) else n174_5 c

/-- The night regime is a pure restriction, for every authority. -/
theorem night_implies_day (a : Auth) (c : SCase) (h : domLawful a c true = true) :
    domLawful a c false = true := by
  cases a <;> simp [domLawful, n174_5] at h ⊢ <;> grind

/-- **Inversion**: violent (not especially violent) crime with imminent danger — an OPC may search the home
by day without warrant, while not even the judge may order it by night (absent consent/flagrante). -/
theorem violent_inversion (c : SCase) (hv : c.violentKind = true) (h1 : 60 ≤ c.maxM) (h2 : c.maxM < 96)
    (ht : c.terror = false) (ho : c.altOrg = false) (hc : c.consent = false) (hf : c.flagrante = false)
    (hi : c.imminent = true) :
    domLawful .opc c false = true ∧ domLawful .juiz c true = false := by
  simp [domLawful, n174_5, n177_2, violenta, especViolenta, hv, ht, ho, hc, hf, hi]; omega

/-- Art. 174 n.º 4: the search warrant "tem um prazo de validade máxima de 30 dias".
Source: DL 78/1987 [corpo] art. 174 n.º 4 (vigor 2022-03-21) -/
def warrantValid (issued day : Nat) : Bool := decide (issued ≤ day) && decide (day ≤ issued + 30)

/-- Art. 178 n.º 6: OPC seizures validated "no prazo máximo de setenta e duas horas"; art. 187 n.º 3:
"no prazo máximo de setenta e duas horas"; art. 188 n.º 4: "quarenta e oito horas".
Source: DL 78/1987 [corpo] art. 178 n.º 6 (vigor 2020-10-01); art. 187 n.º 3 (vigor 2021-12-24);
art. 188 n.º 4 (vigor 2007-09-15) -/
def hoursLimit : Nat → Nat
  | 178 => 72 | 187 => 72 | 188 => 48 | _ => 0

/-- Art. 185 n.º 3: "no prazo de 10 dias"; n.º 10: "reduzido para cinco dias"; n.º 8: remission "no
prazo máximo de 30 dias após a apreensão". Source: DL 78/1987 [corpo] art. 185 n.ºs 3, 8, 10
(vigor 2026-09-01) -/
def n185term (urgent : Bool) : Nat := if urgent then 5 else 10

/-- Art. 186 n.º 3: "no prazo máximo de 60 dias, findo o qual … se consideram perdidos a favor do
Estado"; n.º 4 (notificação edital): "90 dias". Source: DL 78/1987 [corpo] art. 186 n.ºs 3–4
(vigor 2020-10-01) -/
def forfeitDay (notified : Nat) (edital : Bool) : Nat := notified + (if edital then 90 else 60)

/-- Art. 179 n.º 1 b): correspondence seizure for "crime punível com pena de prisão superior, no seu
máximo, a três anos". Source: DL 78/1987 [corpo] art. 179 n.º 1 (vigor 1900-01-01) -/
def mail179 (maxM : Nat) : Bool := decide (36 < maxM)

/-- Art. 187 n.º 1: a) "superior, no seu máximo, a 3 anos" or b)–g) catalogue (drugs, weapons,
contraband, telephone threats, …); art. 189 n.º 2 extends it to location data.
Source: DL 78/1987 [corpo] art. 187 n.º 1 (vigor 2021-12-24); art. 189 n.º 2 (vigor 2007-09-15) -/
def tap187 (maxM : Nat) (catalogue : Bool) : Bool := decide (36 < maxM) || catalogue

theorem tap_wider_than_mail_iff (maxM : Nat) (cat : Bool) :
    (mail179 maxM = true → tap187 maxM cat = true) ∧
    ((tap187 maxM cat && !mail179 maxM) = true ↔ (cat = true ∧ maxM ≤ 36)) := by
  cases cat <;> simp [mail179, tap187] <;> omega

/-- Art. 188 n.º 3: OPC reports "de 15 em 15 dias a partir do início da primeira intercepção"; n.º 4: the
MP takes them to the judge "no prazo máximo de quarenta e oito horas". Hours `t` are counted from the
start of the first interception (`t = 0`); material intercepted at hour `t` goes in the first report
due at a positive multiple of 360 h that is `≥ t` (modelling choice: material intercepted exactly at a
report instant is in that report), and `judgeBy t` is the **latest lawful** arrival at the judge (48 h
later). The judge may of course receive it earlier. Source: DL 78/1987 [corpo] art. 188 n.ºs 3–4
(vigor 2007-09-15) -/
def judgeBy (t : Nat) : Nat := max 1 ((t + 359) / 360) * 360 + 48

/-- The latest lawful arrival is 48 h to 408 h (17 days) after interception; both bounds attained. -/
theorem report_lag (t : Nat) : t + 48 ≤ judgeBy t ∧ judgeBy t ≤ t + 408 := by
  simp only [judgeBy]; omega

theorem report_lag_tight : judgeBy 360 = 360 + 48 ∧ judgeBy 0 = 0 + 408 := by decide

/-- Art. 187 n.º 6: "pelo prazo máximo de três meses, renovável por períodos sujeitos ao mesmo limite".
Source: DL 78/1987 [corpo] art. 187 n.º 6 (vigor 2021-12-24) -/
def tapEnd (start : Date) : Date := addMonths start 3

/-! ## 4. Coercive measures (arts. 191–211) -/

inductive Medida | tir | caucao | apresentacao | suspensao | proibicao | oph | pp
  deriving DecidableEq, Repr

/-- Order of the code (arts. 196–202); arts. 201 n.º 1 and 202 n.º 1 ("Se considerar inadequadas ou
insuficientes … as medidas referidas nos artigos anteriores") make it the subsidiarity order, and art.
193 n.ºs 2–3 the order of the two custodial measures. Source: DL 78/1987 [corpo] art. 193 n.ºs 2–3
(vigor 2007-09-15); art. 194 n.ºs 2–3 (vigor 2022-03-21) ("mais grave") -/
def Medida.rank : Medida → Nat
  | .tir => 0 | .caucao => 1 | .apresentacao => 2 | .suspensao => 3 | .proibicao => 4 | .oph => 5 | .pp => 6

/-- Explicit cumulation permissions (one direction; `permits` symmetrizes):
196 n.º 8 "sempre cumulável com qualquer outra"; 199 n.º 1 "cumulativamente … com qualquer outra";
205 caução "pode sempre ser cumulada", "à excepção da prisão preventiva ou da obrigação de permanência";
198 n.º 2 "com qualquer outra …, com a excepção da obrigação de permanência na habitação e da prisão
preventiva"; 201 n.º 2 "cumulável com a obrigação de não contactar" (art. 200 n.º 1 d)); 200 n.º 1
"cumulativa ou separadamente". Source: DL 78/1987 [corpo] art. 196 n.º 8 (vigor 2022-08-02); art. 198
n.º 2 (vigor 2007-09-15); art. 199 n.º 1 (vigor 2022-03-21); art. 200 n.º 1 (vigor 2025-11-25); art. 201
n.º 2 (vigor 2007-09-15); art. 205 (vigor 1900-01-01) -/
def permits1 (a b : Medida) : Bool :=
  a == .tir || a == .suspensao ||
  (a == .caucao && b != .pp && b != .oph) ||
  (a == .apresentacao && b != .pp && b != .oph) ||
  (a == .oph && b == .proibicao) || (a == .proibicao && b == .proibicao)

def permits (a b : Medida) : Bool := permits1 a b || permits1 b a

/-- Exclusions: 198 n.º 2 and 205 (the "excepção" read as a prohibition); `exh = true` additionally reads
201 n.º 2 as exhaustive (OPH cumulable *only* with the non-contact obligation).
Source: DL 78/1987 [corpo] art. 198 n.º 2 (vigor 2007-09-15); art. 205 (vigor 1900-01-01); art. 201 n.º 2
(vigor 2007-09-15) -/
def forbids1 (exh : Bool) (a b : Medida) : Bool :=
  (a == .apresentacao && (b == .oph || b == .pp)) ||
  (a == .caucao && (b == .oph || b == .pp)) ||
  (exh && a == .oph && b != .proibicao && b != .oph)

def forbids (exh : Bool) (a b : Medida) : Bool := forbids1 exh a b || forbids1 exh b a

def allM : List Medida := [.tir, .caucao, .apresentacao, .suspensao, .proibicao, .oph, .pp]

theorem allM_complete (m : Medida) : m ∈ allM := by cases m <;> simp [allM]

/-- Non-exhaustive reading of 201 n.º 2: no pair is both permitted and forbidden. -/
theorem cumulation_consistent : ∀ a ∈ allM, ∀ b ∈ allM, (permits a b && forbids false a b) = false := by
  decide

/-- Exhaustive reading: conflicts exactly on OPH–TIR (196 n.º 8) and OPH–suspensão (199 n.º 1). -/
theorem cumulation_exhaustive_conflict_iff : ∀ a ∈ allM, ∀ b ∈ allM,
    (permits a b && forbids true a b) = true ↔
      ((a = .oph ∧ (b = .tir ∨ b = .suspensao)) ∨ (b = .oph ∧ (a = .tir ∨ a = .suspensao))) := by
  decide

/-- PP and OPH exclude exactly the same measures, namely caução and apresentação periódica. -/
theorem custodial_same_exclusions : ∀ b ∈ allM, forbids false .pp b = forbids false .oph b ∧
    (forbids false .pp b = true ↔ (b = .caucao ∨ b = .apresentacao)) := by decide

/-- Facts of the imputation used by the admissibility thresholds (maximum in months: art. 195 "atende-se
… ao máximo da pena"). Source: DL 78/1987 [corpo] art. 195 (vigor 1900-01-01) -/
structure Imput where
  maxM : Nat
  doloso : Bool := true
  fortes : Bool := true
  violentKind : Bool := false
  terror : Bool := false
  altOrg : Bool := false
  list202de : Bool := false
  ameacaCoacaoPers : Bool := false
  irregular : Bool := false
  deriving Repr

/-- Re-stated thresholds: 197 n.º 1 "punível com pena de prisão"; 198 n.º 1 "superior a seis meses";
199 n.º 1 "superior a 2 anos"; 200 n.ºs 1, 4 ("fortes indícios … crime doloso … superior a 3 anos", or
"ameaça, de coação ou de perseguição"); 201 n.º 1 (as 200 n.º 1); 202 n.º 1 a)–e) (reading "> 3 anos"
qualifies terrorism too in c)) and f).
Source: DL 78/1987 [corpo] art. 197 n.º 1 (vigor 2022-03-21); 198 n.º 1 (vigor 2007-09-15); 199 n.º 1
(vigor 2022-03-21); 200 n.ºs 1, 4 (vigor 2025-11-25); 201 n.º 1 (vigor 2007-09-15); 202 n.º 1
(vigor 2021-12-24); art. 1 n.º 1 j) (vigor 2023-02-15) -/
def adm : Medida → Imput → Bool
  | .tir, _ => true
  | .caucao, i => decide (0 < i.maxM)
  | .apresentacao, i => decide (6 < i.maxM)
  | .suspensao, i => decide (24 < i.maxM)
  | .proibicao, i => (i.fortes && i.doloso && decide (36 < i.maxM)) || (i.fortes && i.ameacaCoacaoPers)
  | .oph, i => i.fortes && i.doloso && decide (36 < i.maxM)
  | .pp, i => (i.fortes && i.doloso &&
      (decide (60 < i.maxM) || (i.violentKind && decide (60 ≤ i.maxM)) ||
       ((i.terror || i.altOrg || i.list202de) && decide (36 < i.maxM)))) || i.irregular

/-- PP under 202 n.º 1 a)–e) (i.e. not only f)). -/
def ppAE (i : Imput) : Bool := adm .pp { i with irregular := false }

/-- Art. 197 n.º 2: a caução the arguido cannot provide may be replaced by "quaisquer outras medidas de
coacção, à excepção da prisão preventiva ou de obrigação de permanência na habitação, legalmente cabidas
ao caso" (TIR is already imposed by art. 196 n.º 1, so the candidates are 198–200).
Source: DL 78/1987 [corpo] art. 197 n.º 2 (vigor 2022-03-21) -/
def caucaoSubstitutes (i : Imput) : List Medida :=
  [Medida.apresentacao, .suspensao, .proibicao].filter (fun m => adm m i)

/-- For crimes with maximum ≤ 6 months the substitute exists iff art. 200 n.º 4 applies. -/
theorem caucao_substitute_iff (i : Imput) (h : i.maxM ≤ 6) :
    caucaoSubstitutes i ≠ [] ↔ (i.fortes = true ∧ i.ameacaCoacaoPers = true) := by
  have h1 : ¬ 6 < i.maxM := by omega
  have h2 : ¬ 24 < i.maxM := by omega
  have h3 : ¬ 36 < i.maxM := by omega
  cases hf : i.fortes <;> cases ha : i.ameacaCoacaoPers <;> cases hd : i.doloso <;>
    simp [caucaoSubstitutes, adm, List.filter, hf, ha, hd, h1, h2, h3]

/-- Art. 210: while PP is pending, "as medidas previstas nos artigos 198.º a 201.º". `thr = true`:
each subject to its own threshold; `false`: autonomous. Source: DL 78/1987 [corpo] art. 210
(vigor 1999-01-01) -/
def set210 (thr : Bool) (i : Imput) : List Medida :=
  [Medida.apresentacao, .suspensao, .proibicao, .oph].filter (fun m => !thr || adm m i)

/-- When PP rests on 202 a)–e), the threshold reading of art. 210 loses nothing. -/
theorem r210_agree_outside_f (i : Imput) (h : ppAE i = true) : set210 true i = set210 false i := by
  have hfd : i.fortes = true ∧ i.doloso = true ∧ 36 < i.maxM := by
    cases hf : i.fortes <;> cases hd : i.doloso <;> cases hv : i.violentKind <;>
      simp [ppAE, adm, hf, hd, hv] at h
    all_goals refine ⟨rfl, rfl, ?_⟩
    · rcases h with h | ⟨_, h⟩ <;> omega
    · rcases h with (h | h) | ⟨_, h⟩ <;> omega
  obtain ⟨hf, hd, hm⟩ := hfd
  have h1 : 6 < i.maxM := by omega
  have h2 : 24 < i.maxM := by omega
  simp [set210, adm, List.filter, hf, hd, h1, h2, hm]

/-- Art. 211 n.º 2: "Durante o período de suspensão da execução da prisão preventiva o arguido fica
sujeito à medida prevista no artigo 201.º". Source: DL 78/1987 [corpo] art. 211 n.º 2 (vigor 1900-01-01) -/
def forced211 : Medida := .oph

/-- **202 f) case**: PP admissible, but under the threshold reading art. 210 offers nothing and art. 211
n.º 2 imposes an OPH that art. 201 n.º 1 would not allow. -/
theorem r210_211_f_case (i : Imput) (hirr : i.irregular = true) (h : i.maxM ≤ 6)
    (hacp : i.ameacaCoacaoPers = false) :
    adm .pp i = true ∧ set210 true i = [] ∧ set210 false i ≠ [] ∧ adm forced211 i = false := by
  have h1 : ¬ 6 < i.maxM := by omega
  have h2 : ¬ 24 < i.maxM := by omega
  have h3 : ¬ 36 < i.maxM := by omega
  cases hf : i.fortes <;> cases hd : i.doloso <;>
    simp [set210, adm, forced211, List.filter, hf, hacp, hd, hirr, h1, h2, h3]

/-- Art. 194 n.ºs 2–3: during the inquiry the judge may apply a more serious measure than requested by
the MP only "com fundamento nas alíneas a) e c) do artigo 204.º", not b).
Source: DL 78/1987 [corpo] art. 194 n.ºs 2–3 (vigor 2022-03-21) -/
def judgeMay (requested applied : Medida) (groundB_only : Bool) : Bool :=
  decide (applied.rank ≤ requested.rank) || !groundB_only

/-- Art. 194 n.º 5: decision "no prazo de cinco dias"; art. 192 n.º 3: arguido constituted after the
arresto "sem exceder … o prazo máximo de 30 dias"; art. 200 n.º 4: "no prazo máximo de 48 horas".
Source: DL 78/1987 [corpo] art. 194 n.º 5 (vigor 2022-03-21); art. 192 n.º 3 (vigor 2026-09-01);
art. 200 n.º 4 (vigor 2025-11-25) -/
def measureTerms : Nat → Nat
  | 194 => 5 | 192 => 30 | _ => 0

/-- Art. 208 n.º 1: caução "quebrada quando se verificar falta injustificada … ou incumprimento de
obrigações"; n.º 2: its value "reverte para o Estado". Source: DL 78/1987 [corpo] art. 208
(vigor 1900-01-01) -/
def caucaoForfeited (unjustifiedAbsence breach : Bool) (amount : Int) : Int :=
  if unjustifiedAbsence || breach then amount else 0

/-! ## 5. Durations, reexamination, extinction (arts. 212–218) -/

inductive Phase | acusacao | instrutoria | condenacao1 | transito
  deriving DecidableEq, Repr

def Phase.idx : Phase → Nat
  | .acusacao => 0 | .instrutoria => 1 | .condenacao1 => 2 | .transito => 3

inductive Level | base | n2 | n3
  deriving DecidableEq, Repr

/-- Re-stated: n.º 1 "Quatro meses … Oito meses … Um ano e dois meses … Um ano e seis meses"; n.º 2
"6 meses, 10 meses, 1 ano e 6 meses e 2 anos"; n.º 3 "um ano, um ano e quatro meses, dois anos e seis
meses e três anos e 4 meses". Source: DL 78/1987 [corpo] art. 215 n.ºs 1–3 (vigor 2021-12-24) -/
def pp215 : Level → Phase → Nat
  | .base, .acusacao => 4 | .base, .instrutoria => 8 | .base, .condenacao1 => 14 | .base, .transito => 18
  | .n2, .acusacao => 6 | .n2, .instrutoria => 10 | .n2, .condenacao1 => 18 | .n2, .transito => 24
  | .n3, .acusacao => 12 | .n3, .instrutoria => 16 | .n3, .condenacao1 => 30 | .n3, .transito => 40

/-- n.º 5: c) and d) "acrescentados de seis meses". Source: DL 78/1987 [corpo] art. 215 n.º 5
(vigor 2021-12-24) -/
def pp215n5 (l : Level) (p : Phase) (tc : Bool) : Nat :=
  pp215 l p + (if tc && decide (2 ≤ p.idx) then 6 else 0)

/-- Maximum duration by measure (`none` = no maximum). Art. 218 n.º 1: 198–199 "prazos referidos no
artigo 215.º, n.º 1, elevados ao dobro"; n.º 2: art. 200 → arts. 215–216; n.º 3: art. 201 → arts. 215–217;
art. 215 for PP. Modelling choices: the whole of art. 215 (incl. the n.º 5 increment, flag `tc`) applies
to 200, 201 and PP; 198–199 take only the n.º 1 periods doubled (n.º 5 not added); n.º 6 is left out.
Source: DL 78/1987 [corpo] art. 218 n.ºs 1–3 (vigor 2007-09-15) -/
def limitM : Medida → Level → Phase → Bool → Option Nat
  | .tir, _, _, _ => none
  | .caucao, _, _, _ => none
  | .apresentacao, _, p, _ => some (2 * pp215 .base p)
  | .suspensao, _, p, _ => some (2 * pp215 .base p)
  | .proibicao, l, p, tc => some (pp215n5 l p tc)
  | .oph, l, p, tc => some (pp215n5 l p tc)
  | .pp, l, p, tc => some (pp215n5 l p tc)

/-- `none` = ∞. -/
def optLe : Option Nat → Option Nat → Bool
  | _, none => true
  | none, some _ => false
  | some a, some b => decide (a ≤ b)

def allL : List Level := [.base, .n2, .n3]
def allP : List Phase := [.acusacao, .instrutoria, .condenacao1, .transito]

/-- **Durations are antitone in severity iff not (n.º 3 level outside instrução)**. -/
theorem limit_antitone_iff : ∀ l ∈ allL, ∀ p ∈ allP, ∀ tc ∈ [false, true],
    (allM.all fun a => allM.all fun b =>
        !decide (a.rank ≤ b.rank) || optLe (limitM b l p tc) (limitM a l p tc))
      = true ↔ (l ≠ .n3 ∨ p = .instrutoria) := by
  decide

/-- Art. 213 n.º 1 a): reexamination "No prazo máximo de três meses a contar da data da sua aplicação ou
do último reexame". `Compliant d rs`: the reexaminations `rs` (in order) each fall within 3 months of the
previous one (the first within 3 months of the application `d`).
Source: DL 78/1987 [corpo] art. 213 n.º 1 a) (vigor 2007-09-15) -/
def Compliant : Date → List Date → Prop
  | _, [] => True
  | p, r :: rs => Ok r ∧ r.key ≤ (addMonths p 3).key ∧ Compliant r rs

def lastOr : Date → List Date → Date
  | p, [] => p
  | _, r :: rs => lastOr r rs

/-- After `n` compliant reexaminations, the last one is no later than `n·3` months after application. -/
theorem compliant_last (rs : List Date) : ∀ (d : Date), Ok d → Compliant d rs →
    Ok (lastOr d rs) ∧ (lastOr d rs).key ≤ (addMonths d (3 * rs.length)).key := by
  induction rs with
  | nil =>
    intro d hd _
    simp only [lastOr, List.length_nil, Nat.mul_zero, addMonths_zero d hd]
    exact ⟨hd, Nat.le_refl _⟩
  | cons r rs ih =>
    intro d hd ⟨hr, hle, hc⟩
    obtain ⟨hok, hl⟩ := ih r hr hc
    refine ⟨hok, ?_⟩
    simp only [lastOr, List.length_cons]
    have m1 := addMonths_mono r (addMonths d 3) (3 * rs.length) hr (addMonths_ok d 3 hd) hle
    have c1 := addMonths_chain d 3 (3 * rs.length)
    have : 3 + 3 * rs.length = 3 * (rs.length + 1) := by omega
    rw [this] at c1; omega

/-- **Lower bound on reexaminations (∀ dates)**: if the detention lasts until `addMonths d L` without
lapsing the deadline of the last reexamination, there were at least `⌈(L−3)/3⌉` of them. -/
theorem reexam_lower_bound (d : Date) (rs : List Date) (L : Nat) (hd : Ok d) (h : Compliant d rs)
    (hcov : (addMonths d L).key ≤ (addMonths (lastOr d rs) 3).key) : L ≤ 3 * rs.length + 3 := by
  obtain ⟨hok, hl⟩ := compliant_last rs d hd h
  have m1 := addMonths_mono _ _ 3 hok (addMonths_ok d _ hd) hl
  have c1 := addMonths_chain d (3 * rs.length) 3
  apply Nat.le_of_not_lt; intro hlt
  have s1 := addMonths_strict d (3 * rs.length + 3) L hlt
  omega

/-- Instantiated with every art. 215 limit (incl. n.º 5): at least `(L − 1) / 3` reexaminations;
15 at the 46-month maximum. -/
theorem reexam_min_215 (d : Date) (rs : List Date) (l : Level) (p : Phase) (tc : Bool) (hd : Ok d)
    (h : Compliant d rs)
    (hcov : (addMonths d (pp215n5 l p tc)).key ≤ (addMonths (lastOr d rs) 3).key) :
    (pp215n5 l p tc - 1) / 3 ≤ rs.length := by
  have := reexam_lower_bound d rs _ hd h hcov
  omega

theorem pp215n5_max : pp215n5 .n3 .transito true = 46 ∧ (46 - 1) / 3 = 15 := by decide

/-- The first periodic reexamination is always due strictly before the earliest art. 215 extinction. -/
theorem first_reexam_before_extinction (d : Date) (l : Level) (p : Phase) (tc : Bool) :
    (addMonths d 3).key < (addMonths d (pp215n5 l p tc)).key := by
  apply addMonths_strict
  cases l <;> cases p <;> cases tc <;> decide

/-- Scheduling on quarterly anniversaries of the application date violates art. 213 n.º 1 a). -/
theorem grid_not_compliant :
    (addMonths ⟨2026, 11, 30⟩ 6).key > (addMonths (addMonths ⟨2026, 11, 30⟩ 3) 3).key := by decide

/-- **The lower bound is not always attained**: PP applied 2026-11-30, lasting 6 months: whatever single
reexamination `r` is held in time, its own deadline lapses before the 6 months. -/
theorem drift_forces_extra_reexam (r : Date) (hr : Ok r)
    (h : r.key ≤ (addMonths ⟨2026, 11, 30⟩ 3).key) :
    (addMonths r 3).key < (addMonths ⟨2026, 11, 30⟩ 6).key := by
  have hok : Ok (addMonths ⟨2026, 11, 30⟩ 3) := addMonths_ok _ _ (by unfold Ok; decide)
  have m := addMonths_mono r _ 3 hr hok h
  have e : (addMonths (addMonths ⟨2026, 11, 30⟩ 3) 3).key < (addMonths ⟨2026, 11, 30⟩ 6).key := by decide
  omega

/-- Art. 211 n.º 1: suspension for puerpério ends "quando se esgotar o terceiro mês posterior ao parto".
Reading A: three months counted from birth (CC art. 279 c)); reading B: last day of the third calendar
month after the month of birth. Source: DL 78/1987 [corpo] art. 211 n.º 1 (vigor 1900-01-01) -/
def puerperioA (birth : Date) : Date := addMonths birth 3
/-- Source: DL 78/1987 [corpo] art. 211 n.º 1 (vigor 1900-01-01) -/
def puerperioB (birth : Date) : Date := ofIdx (mIdx birth + 3) 31

theorem puerperio_le (b : Date) : (puerperioA b).key ≤ (puerperioB b).key := by
  have := dim_bounds ((mIdx b + 3) / 12) ((mIdx b + 3) % 12 + 1)
  simp only [puerperioA, puerperioB, addMonths, ofIdx, Date.key]; omega

theorem puerperio_eq_iff (b : Date) :
    (puerperioA b).key = (puerperioB b).key ↔
      Date.daysInMonth ((mIdx b + 3) / 12) ((mIdx b + 3) % 12 + 1) ≤ b.d := by
  have := dim_bounds ((mIdx b + 3) / 12) ((mIdx b + 3) % 12 + 1)
  simp only [puerperioA, puerperioB, addMonths, ofIdx, Date.key]; omega

/-- Art. 215 n.º 6, `max` reading: "eleva-se para metade da pena que tiver sido fixada".
Source: DL 78/1987 [corpo] art. 215 n.º 6 (vigor 2021-12-24) -/
def n6Limit (L pen : Nat) : Nat := max L (pen / 2)

/-- Art. 214 n.º 2: PP/OPH extinguish on conviction "se a pena aplicada não for superior à prisão ou à
obrigação de permanência já sofridas". Source: DL 78/1987 [corpo] art. 214 n.º 2 (vigor 2013-03-23) -/
def ext214n2 (pen served : Nat) : Bool := decide (pen ≤ served)

/-- When n.º 6 really elevates the limit, 214 n.º 2 can never apply within that limit. -/
theorem n6_excludes_214n2 (L pen served : Nat) (hel : L < pen / 2) (hs : served ≤ n6Limit L pen) :
    ext214n2 pen served = false := by
  simp only [n6Limit] at hs; simp [ext214n2]; omega

/-- Art. 212 n.º 2: re-applied measures keep "a unidade dos prazos"; art. 215 n.º 8: OPH periods count
in the PP limit. The used time is the sum of all periods. Source: DL 78/1987 [corpo] art. 212 n.º 2
(vigor 2015-10-04); art. 215 n.º 8 (vigor 2021-12-24) -/
def usedTime : List Nat → Nat
  | [] => 0
  | x :: xs => x + usedTime xs

/-- Unity: splitting into periods never yields more than one limit in total. -/
theorem unity (xs : List Nat) (y L : Nat) (h : usedTime xs + y ≤ L) : usedTime (xs ++ [y]) ≤ L := by
  induction xs generalizing L with
  | nil => simp [usedTime] at *; omega
  | cons x xs ih =>
    simp only [usedTime, List.cons_append] at *
    have := ih (L - x) (by omega); omega

/-- Art. 217 n.º 2: after release by expiry of the limits, "alguma ou algumas das medidas previstas nos
artigos 197.º a 200.º". Source: DL 78/1987 [corpo] art. 217 n.º 2 (vigor 2007-09-15) -/
def after217 (m : Medida) : Bool := decide (1 ≤ m.rank) && decide (m.rank ≤ 4)

/-! ## 6. Appeal, habeas corpus, compensation (arts. 219–226) -/

/-- Art. 219 n.º 1: appeal judged "no prazo máximo de 30 dias"; art. 223 n.º 2: STJ "delibera nos oito
dias subsequentes"; n.º 4 c): presentation "no prazo de 24 horas"; n.º 5: "dentro do prazo de oito dias".
Source: DL 78/1987 [corpo] art. 219 n.º 1 (vigor 2026-09-01); art. 223 n.ºs 2, 4, 5 (vigor 1900-01-01) -/
def hcDays : Nat → Nat
  | 219 => 30 | 223 => 8 | _ => 0

/-- Grounds of illegality. Art. 220 n.º 1 (detention): a) delivery term exceeded, b) unlawful place,
c) incompetent entity, d) fact not allowing it; art. 222 n.º 2 (prison): a) incompetent, b) fact,
c) beyond legal/judicial terms. Source: DL 78/1987 [corpo] art. 220 n.º 1 (vigor 1995-12-03); art. 222
n.º 2 (vigor 1900-01-01) -/
inductive Ground | termo | local | incompetente | facto
  deriving DecidableEq, Repr

def hc220 (_ : Ground) : Bool := true
def hc222 : Ground → Bool
  | .local => false | _ => true

/-- Art. 225 n.º 1: compensation when a) illegal under 220 n.º 1 / 222 n.º 2; b) "erro grosseiro";
c) "não foi agente do crime ou actuou justificadamente"; d) violation of ECHR art. 5 n.ºs 1–4; n.º 2:
"Nos casos das alíneas b) e c) … o dever de indemnizar cessa se o arguido tiver concorrido, por dolo ou
negligência". Source: DL 78/1987 [corpo] art. 225 (vigor 2022-03-21) -/
def indemn (a b c d contributed : Bool) : Bool := a || d || ((b || c) && !contributed)

theorem contribution_bars_iff (a b c d : Bool) :
    indemn a b c d true = (a || d) ∧ indemn a b c d false = (a || b || c || d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Art. 226 n.º 1: "não pode, em caso algum, ser proposto depois de decorrido um ano sobre o momento em
que o detido ou preso foi libertado ou foi definitivamente decidido o processo penal respectivo".
`late = true`: from the later of the two events; `false`: from the earlier.
Source: DL 78/1987 [corpo] art. 226 n.º 1 (vigor 1900-01-01) -/
def deadline226 (late : Bool) (release final : Date) : Date :=
  let base := if late then (if release.key ≤ final.key then final else release)
              else (if release.key ≤ final.key then release else final)
  addMonths base 12

/-- A claim on ground 225 n.º 1 c) can only be filed once the final decision exists. -/
def timelyC (late : Bool) (release final filed : Date) : Bool :=
  decide (final.key ≤ filed.key) && decide (filed.key ≤ (deadline226 late release final).key)

/-- **Early reading defeats 225 c)**: decision more than a year after release ⇒ never timely. -/
theorem early_reading_defeats_225c (release final filed : Date) (hrf : release.key ≤ final.key)
    (hlate : (addMonths release 12).key < final.key) : timelyC false release final filed = false := by
  simp only [timelyC, deadline226, hrf, if_true, Bool.false_eq_true, if_false]
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]; omega

/-- Late reading: filing on the day of the final decision is always timely. -/
theorem late_reading_timely (release final : Date) (hf : Ok final) (hr : Ok release) :
    timelyC true release final final = true := by
  simp only [timelyC, deadline226]
  have s := addMonths_strict final 0 12 (by decide)
  rw [addMonths_zero final hf] at s
  by_cases h : release.key ≤ final.key
  · simp [h]; omega
  · have s2 := addMonths_strict release 0 12 (by decide)
    rw [addMonths_zero release hr] at s2
    simp [h]; omega

end Law.Processo.Penal2
