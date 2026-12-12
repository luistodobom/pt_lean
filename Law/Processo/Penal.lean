import Law.Common

/-!
# Código de Processo Penal — coercive measures, preventive-detention limits, procedural deadlines,
# forms of procedure, competence, provisional suspension and appeal thresholds

## (1) What is formalized (all text read from `data/dre.sqlite3`)
The CPP is approved by `DL 78/1987`; the code's articles live in ctx `corpo` with path
`Diploma > CÓDIGO DE PROCESSO PENAL > …` (the diploma's own arts. 1–2 share the ctx/labels). Articles:
* art. 1 n.º 1 j), l) (vigor 2023-02-15): criminalidade violenta (max ≥ 5 y) / especialmente violenta (≥ 8 y).
* arts. 196–203 (coercive measures; vigor 2007-09-15 … 2025-11-25): abstract admissibility thresholds
  (prison / > 6 m / > 2 y / > 3 y doloso / > 3 y doloso / art. 202 a)–f) / art. 203 n.º 2), as
  `adm`, `pp202`, `pp203`; art. 202 n.º 1 c) with both readings of the 3-year qualifier.
* art. 215 n.ºs 1–3, 5, 6 (vigor 2021-12-24): maximum durations of preventive detention by phase and
  level (`pp215`, `pp215n5`, `level215`), n.º 6 with two readings (`n6Max`, `n6Replace`);
  art. 218 n.º 1 (vigor 2007-09-15): doubled periods for arts. 198–199 (`m218`).
* arts. 141 n.º 1, 254 n.º 1, 382 n.ºs 1, 5, 384 n.ºs 2–3, 387 n.ºs 1–2: detention hours and
  summary-trial days.
* art. 276 n.ºs 1–3, 5 (vigor 2010-10-29), both readings of the n.º 2 cross-reference
  ("artigo anterior" — art. 275, vigor 2026-09-01, has no deadline); art. 306 n.ºs 1–2
  (vigor 1999-01-01); art. 287 n.º 1 and 107 n.ºs 6–7 (vigor 2026-09-01); art. 107-A (vigor 2026-09-01);
  arts. 411 n.º 1, 413 n.º 1 (vigor 2013-03-23).
* arts. 381 (vigor 2016-03-01), 391-A (vigor 2026-09-01; n.º 2 revoked), 392 (vigor 2022-03-21):
  procedural forms as decision procedures (`sumario`, `abreviado`, `sumarissimo`).
* arts. 13, 14 (vigor 2016-03-01), 16 (vigor 2026-09-01): court competence, two readings of the
  precedence between art. 14 n.º 2 and art. 16 n.º 2 (`coletivoL`, `coletivoP`).
* arts. 281 n.ºs 1, 8, 9 (vigor 2026-09-01), 282 n.ºs 1, 5 (vigor 2022-03-21): provisional suspension,
  two readings of n.ºs 8–9 (autonomous vs capped by n.º 1).
* art. 400 n.º 1 d)–f), art. 432 n.º 1 c) (vigor 2022-03-21): appeal to the STJ (`stj400`).
* Local CP model (frames in months, transcribed from `DL 48/1995 [corpo]`): arts. 131–133, 136, 137,
  145, 152, 171–176, 204, 210, 213, 221, 223, 225, 231, 256, 290; terrorism frames of
  `Lei 52/2003 [corpo]` arts. 3, 4, 5-A (vigor 2023-02-15), incl. the art. 4 n.º 2 "+1/3" frames of
  the lowest frame of each listed base offence (CP and `Lei 109/2009` arts. 3, 3-C, 3-D).

Units: long durations in **calendar months** (`Nat`), short terms in days, detention in hours, day
numbers as in `Law.Date.toDays` (weekday = `(n+2) % 7`). Findings that mix months and days are proved
for **every** calendar position (`span`, `span_bounds`: 2 months ≤ 62 d, 3 months ∈ [89, 92] d,
4 months ∈ [120, 123] d, any year, leap or not).

## (2) FINDINGS (proved)
Coercive measures
* `pp_nested_A`: except for art. 202 n.º 1 f), every crime admitting prisão preventiva admits OPH (and,
  by `adm_chain`, every lighter measure) — the precondition of the subsidiarity rule of art. 193 n.º 2.
  `pp_f_breaks_hierarchy`: 202 f) (irregular entry / extradition / expulsion) has no crime threshold,
  so preventive detention is abstractly admissible where not even caução (art. 197) is.
* `pp_nested_B_fails_iff`, `terror_frames_le_3y`, `terror_min_max_is_32m`,
  `pp202c_readings_agree_on_terror`, `pp202c_readings_diverge_on_terror`: art. 202 n.º 1 c) is
  ambiguous (does "> 3 anos" qualify terrorism?); under the narrow reading nesting fails exactly for
  terrorism offences ≤ 3 years. Such an offence exists: extorsão "como garantia de dívida" (CP 223
  n.º 4, up to 2 years) with terrorist purpose, Lei 52/2003 art. 4 n.º 2 (+1/3 → 32 months); on it
  the readings diverge, on every other modelled terrorism frame they coincide.
* `pp202b_adds_iff`, `vd_pp_only_via_b`: art. 202 b) adds to a) exactly the violent crimes whose
  maximum is **exactly** 5 years (art. 1 j) "igual ou superior" vs 202 a) "superior"); e.g. domestic
  violence (CP 152, max 5 y) is detainable only through b).
* `decisive202d_spec`, `cp202d_decisive`, `cp202d_inert`: art. 202 d) matters exactly for frames
  with max in (3 y, 5 y]; every crime it names has such a frame (10 frames: no named crime is
  redundant), while 4 frames of named crimes (CP 221 n.º 1, 225 n.º 1, 231 n.º 2, 256 n.º 1) stay outside.
* `pp203_negligent`, `pp203_reachable`: art. 203 n.º 2 does not require an intentional crime, so for a
  negligent crime with max > 3 years (CP 137 n.º 2) neither OPH nor preventive detention is admissible
  under arts. 201–202, yet preventive detention becomes admissible after violating periodic reporting.
Art. 215 and 218
* `pp215_mono_phase`, `pp215_strict_phase`, `pp215_strict_level`, `pp215n5_mono`,
  `pp215_increments_mono`: limits strictly increase with phase and with elevation level, n.º 5 keeps
  monotonicity, and elevation increments grow with the phase.
* `pp215_total_max`, `pp215_total_max_attained`: n.ºs 1–5 never exceed 46 months, attained only at
  n.º 3 + n.º 5 before res judicata. `complexity_alone_no_elevation`: complexity alone never elevates
  (base without complexity ⇒ base with it).
  `level215_violent`: every violent crime reaches n.º 2, so its "> 8 anos" clause only matters for
  non-violent conduct.
* `n6_readings_differ_iff`, `n6_thresholds`, `n6_max_effective_iff`, `n6_bound`: n.º 6 "eleva-se para
  metade da pena" read as *replacement* would shorten detention for every confirmed penalty below
  twice the current limit (36 months at base level, 92 months at n.º 3 + n.º 5); only the `max`
  reading is coherent with "eleva-se"; it never exceeds 150 months given the 25-year ceiling
  (`n6_bound_attained`). The "only coherent reading" is an interpretive argument, not a theorem.
* `m218_vs_pp`: **severity inversion** — the lighter measures of arts. 198–199 (art. 218 n.º 1:
  n.º 1 periods doubled) outlast preventive detention at base and n.º 2 levels, but at the n.º 3 level
  preventive detention lasts longer than periodic reporting in every phase except instrução.
Deadlines
* `inq_ge_pp`, `inq_eq_pp_iff`, `inq_literal_incoherent`: art. 276 n.º 2 literally refers to "o prazo
  de 6 meses referido no **artigo** anterior" (art. 275 has none). Under the literal reading the
  inquiry deadline with detainees stays 6 months while art. 215 n.º 3 a) allows 12 months of detention
  before accusation; under the corrected reading ("número anterior") the deadline is ≥ the 215 a)
  limit in every category, equal only in the n.º 3 case. `inq_mono`, `inq_presos_shorter`,
  `inq_rogatoria_bound` (≤ 27 months with the n.º 5 suspension).
* `pipeline_n3_overrun` vs `pipeline_fits`, `pipeline_n3_fits_without_doubling`: at the art. 215
  n.º 3 level, accusation at the 12-month limit + the request for instrução at the 107 n.º 6 doubled
  term (40 days) + the 3 months of art. 306 n.º 2 **always** overrun the 16-month limit of 215 n.º 3 b),
  whatever the calendar; at every other level the same pipeline always fits, and at n.º 3 it would
  fit without the doubling (a counterfactual: n.º 3 presupposes complexity, hence the doubling).
* `fifth_day_weekend`, `fifth_day_one_holiday`, `fifth_day_tight`: art. 387 n.º 2 a) ("até ao 5.º
  dia") is exactly calibrated: searching from the 2nd day (end of the 48 hours), with weekends a working
  day is reached by the 4th day, with one extra holiday by the 5th (tight), with two holidays possibly
  not at all.
* `detention_consistent`, `appeal_bounds` (art. 411/413 terms ∈ [30, 90] days), `multa107A_doubling`,
  `term30_weekend` (a 30-day term ends on a weekend iff it starts on Thursday/Friday).
Forms, competence, SPP, appeals
* `special_forms_5y`, `abreviado_unbounded`, `flagrante_expedited`: sumário and sumaríssimo are
  confined to the 5-year line, but the in-force processo abreviado (391-A n.º 2 revoked, no ceiling in
  n.º 1) reaches a flagrante qualified homicide (max 25 y); every flagrante detention goes to an
  expedited form. `sumario_delivery_mono`.
* `c14a_redundant_L`, `c14_readings_diverge_iff`, `c14_witnesses`, `c14_16_conflict`: under the
  literal precedence (art. 14 n.º 2 only for processes "não devendo ser julgados pelo tribunal
  singular") art. 14 n.º 2 a) (death as element) is **dead letter**; the readings differ exactly on
  death-element crimes ≤ 5 years (CP 133, 136); and art. 14 n.º 1 vs 16 n.º 2 b) is a positive
  competence conflict for Título III crimes ≤ 5 years (e.g. CP 243 tortura, 1–5 y). `five_year_line`.
* `spp8_readings_agree`, `spp9_readings_diverge`: whether art. 281 n.ºs 8–9 are subject to the
  5-year ceiling of n.º 1 is irrelevant for domestic violence (CP 152 ≤ 5 y) but decisive for 7 frames
  of sexual crimes against minors (base frames up to 10 years: CP 171 n.º 2, 175 n.º 2; the CP 177
  aggravations, not modelled, raise this further).
* `stj400_mono`, `stj400_double_conforme`, `stj_lines_agree`: appeal to the STJ is monotone in the
  penalty; a confirmed conviction in (5 y, 8 y] is unappealable while the same penalty after an
  altering Relação decision is appealable.

## (3) Deliberately left out
* The concrete presuppositions (art. 204 perigos, art. 193 proportionality) and the art. 216
  suspension (illness), which are not quantitative; the art. 215 n.º 2 catalogue and "criminalidade
  altamente organizada" are flags, not enumerated over the corpus.
* Calendar subtleties of month addition (day-of-month clamping, art. 479), judicial holidays
  (art. 104 n.º 2 / férias judiciais), and the transfer of terms ending on non-working days.
* Art. 281 n.º 1 "sanção diferente da prisão": its two readings (fine-only vs any alternative
  non-prison sanction) are not modelled; per `Law/Penal/Frames.lean` no CP frame with an alternative
  fine has a prison maximum above 5 years, so they coincide on the CP (not re-proved here).
* Arts. 400 n.º 2 (civil part), 432 n.º 1 a), b), d); júri composition rules of art. 13 beyond the
  > 8-year threshold; procedure against legal persons.
-/

namespace Law.Processo.Penal

/-! ## 0. Calendar facts used to make month-based findings calendar-independent

Durations stated in months are counted by the calendar (CPP art. 104 n.º 1 → civil procedure;
CP art. 41 n.º 4 / CPP art. 479). We prove the bounds on the length of `k` consecutive calendar
months that the findings below need, for every year (leap or not) and every starting month. -/

/-- Successor month. -/
def nextYM (y m : Nat) : Nat × Nat := if m = 12 then (y + 1, 1) else (y, m + 1)

/-- Number of days in `k` consecutive calendar months starting with month `m` of year `y`. -/
def span : Nat → Nat → Nat → Nat
  | _, _, 0 => 0
  | y, m, k + 1 => Date.daysInMonth y m + span (nextYM y m).1 (nextYM y m).2 k

theorem feb_bounds (y : Nat) : 28 ≤ Date.daysInMonth y 2 ∧ Date.daysInMonth y 2 ≤ 29 := by
  simp only [Date.daysInMonth]; cases Date.isLeap y <;> simp

private theorem months12 (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨
    m = 12 := by omega

/-- Two consecutive months never exceed 62 days; three lie in [89, 92]; four in [120, 123]. -/
theorem span_bounds (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    span y m 2 ≤ 62 ∧ 89 ≤ span y m 3 ∧ span y m 3 ≤ 92 ∧ 120 ≤ span y m 4 ∧ span y m 4 ≤ 123 := by
  have f0 := feb_bounds y
  have f1 := feb_bounds (y + 1)
  rcases months12 m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [span, nextYM, Date.daysInMonth] at f0 f1 ⊢ <;> omega

/-! ## 1. Penalty frames of the Código Penal (and Lei 52/2003) used as test data

Frames in **months** (`lo`, `hi`; `lo = 0` = "até", i.e. the general minimum). -/

structure Frame where
  src : String
  lo : Nat
  hi : Nat
  /-- an alternative fine is provided ("ou com pena de multa") -/
  altFine : Bool := false
  deriving Repr, DecidableEq

/-- Source: DL 48/1995 [corpo] arts. 131, 133, 136, 137 (vigor 1900-01-01), 132 n.º 1 (vigor 2025-04-18):
homicide family. -/
def cpHomicide : List Frame :=
  [⟨"CP 131", 96, 192, false⟩, ⟨"CP 132 n1", 144, 300, false⟩, ⟨"CP 133", 12, 60, false⟩,
   ⟨"CP 136", 12, 60, false⟩, ⟨"CP 137 n1", 0, 36, true⟩, ⟨"CP 137 n2", 0, 60, false⟩]

/-- The intentional crimes enumerated in CPP art. 202 n.º 1 d), with every frame the CP gives them.
Source: DL 48/1995 [corpo] art. 145 n.º 1 (vigor 2025-04-18), 204 (vigor 2017-05-01),
213 (vigor 2017-05-01), 221 n.ºs 1, 5 (vigor 2021-12-24), 225 n.ºs 1, 5 (vigor 2021-12-24),
231 n.ºs 1, 2, 4 (vigor 2017-05-01), 256 n.ºs 1, 3, 4 (vigor 2007-09-15), 290 n.ºs 1, 2 (vigor 2007-09-15). -/
def cp202d : List Frame :=
  [⟨"CP 145 n1 a", 0, 48, false⟩, ⟨"CP 145 n1 b", 12, 60, false⟩, ⟨"CP 145 n1 c", 36, 144, false⟩,
   ⟨"CP 204 n1", 0, 60, true⟩, ⟨"CP 204 n2", 24, 96, false⟩,
   ⟨"CP 213 n1", 0, 60, true⟩, ⟨"CP 213 n2", 24, 96, false⟩,
   ⟨"CP 221 n1", 0, 36, true⟩, ⟨"CP 221 n5 a", 0, 60, true⟩, ⟨"CP 221 n5 b", 24, 96, false⟩,
   ⟨"CP 225 n1", 0, 36, true⟩, ⟨"CP 225 n5 a", 0, 60, true⟩, ⟨"CP 225 n5 b", 24, 96, false⟩,
   ⟨"CP 231 n1", 0, 60, true⟩, ⟨"CP 231 n2", 0, 6, true⟩, ⟨"CP 231 n4", 12, 96, false⟩,
   ⟨"CP 256 n1", 0, 36, true⟩, ⟨"CP 256 n3", 6, 60, true⟩, ⟨"CP 256 n4", 12, 60, false⟩,
   ⟨"CP 290 n1", 12, 60, false⟩, ⟨"CP 290 n2", 24, 96, false⟩]

/-- Terrorism offences (CPP art. 1 i) → Lei 52/2003). Direct frames of arts. 3, 4 (except n.º 2),
5-A, and art. 4 n.º 2 frames derived ("agravada de um terço nos seus limites mínimo e máximo") from
the base offences it lists: furto qualificado (CP 204 n.º 1), roubo (CP 210 n.º 1), extorsão (CP 223
n.ºs 1, 2, 4), burla informática (CP 221 n.º 1), abuso de cartão (CP 225 n.º 1), falsificação (CP 256
n.º 1), falsidade informática / aquisição / atos preparatórios (Lei 109/2009 arts. 3 n.º 1, 3-C,
3-D). This includes the lowest-maximum frame of every listed base offence (the higher frames of
those offences are omitted). Note CP 223 n.º 4 ("pena de prisão até 2 anos"), which gives 32 months.
Source: Lei 52/2003 [corpo] arts. 3, 4, 5-A (vigor 2023-02-15); DL 48/1995 [corpo] arts. 204, 210
(vigor 2017-05-01), 221, 225 (vigor 2021-12-24), 223 (vigor 1900-01-01), 256 (vigor 2007-09-15);
Lei 109/2009 [corpo] arts. 3, 3-C, 3-D (vigor 2021-12-24). -/
def terrorFrames : List Frame :=
  [⟨"L52 3 n1", 96, 180, false⟩, ⟨"L52 3 n2", 180, 240, false⟩, ⟨"L52 3 n3", 12, 96, false⟩,
   ⟨"L52 4 n1", 24, 120, false⟩, ⟨"L52 4 n3", 12, 60, false⟩, ⟨"L52 4 n4", 12, 72, false⟩,
   ⟨"L52 4 n6", 24, 60, false⟩, ⟨"L52 4 n7", 24, 60, false⟩, ⟨"L52 4 n8", 0, 48, true⟩,
   ⟨"L52 4 n9", 0, 60, true⟩, ⟨"L52 4 n10", 0, 60, false⟩, ⟨"L52 4 n11", 0, 60, false⟩,
   ⟨"L52 4 n12", 0, 60, false⟩, ⟨"L52 4 n13", 0, 48, false⟩, ⟨"L52 4 n14", 12, 60, false⟩,
   ⟨"L52 5-A n1", 96, 180, false⟩,
   ⟨"L52 4 n2 (CP 204 n1)", 0, 80, false⟩, ⟨"L52 4 n2 (CP 221 n1)", 0, 48, false⟩,
   ⟨"L52 4 n2 (CP 225 n1)", 0, 48, false⟩, ⟨"L52 4 n2 (CP 256 n1)", 0, 48, false⟩,
   ⟨"L52 4 n2 (CP 210 n1)", 16, 128, false⟩, ⟨"L52 4 n2 (CP 223 n1)", 0, 80, false⟩,
   ⟨"L52 4 n2 (CP 223 n2)", 8, 80, false⟩, ⟨"L52 4 n2 (CP 223 n4)", 0, 32, false⟩,
   ⟨"L52 4 n2 (L109 3 n1)", 0, 80, false⟩, ⟨"L52 4 n2 (L109 3-C)", 16, 80, false⟩,
   ⟨"L52 4 n2 (L109 3-D)", 16, 80, false⟩]

/-- Crimes against the sexual self-determination of minors (CP Livro II Título I Cap. V Secção II),
the domain of CPP art. 281 n.º 9 (only the base frames of arts. 171–176 n.ºs 1–3; arts. 176 n.ºs 4–7,
176-A, 176-B (all ≤ 5 years) and the CP art. 177 n.ºs 1, 4, 7, 8 aggravations, which are not
"pelo resultado" and so stay within n.º 9 — e.g. CP 175 n.º 2 with 177 n.º 8 reaches 15 years — are
not modelled).
Source: DL 48/1995 [corpo] art. 171 (vigor 2015-09-23), 172 (vigor 2020-09-01), 173–175 (vigor
2015-09-23), 176 n.ºs 1–3 (vigor 2024-02-14). -/
def cpSexMinors : List Frame :=
  [⟨"CP 171 n1", 12, 96, false⟩, ⟨"CP 171 n2", 36, 120, false⟩, ⟨"CP 171 n3", 0, 36, false⟩,
   ⟨"CP 171 n4", 6, 60, false⟩, ⟨"CP 172 n1", 12, 96, false⟩, ⟨"CP 172 n2", 0, 12, false⟩,
   ⟨"CP 172 n3", 0, 60, false⟩, ⟨"CP 173 n1", 0, 24, false⟩, ⟨"CP 173 n2", 0, 36, false⟩,
   ⟨"CP 174 n1", 0, 24, false⟩, ⟨"CP 174 n2", 0, 36, false⟩, ⟨"CP 175 n1", 12, 96, false⟩,
   ⟨"CP 175 n2", 24, 120, false⟩, ⟨"CP 176 n1", 12, 60, false⟩, ⟨"CP 176 n2", 12, 96, false⟩,
   ⟨"CP 176 n3", 12, 96, false⟩]

/-- Domestic violence, the domain of CPP art. 281 n.º 8 (non result-aggravated: n.ºs 1–2).
Source: DL 48/1995 [corpo] art. 152 n.ºs 1, 2 (vigor 2021-08-17). -/
def cpVD : List Frame := [⟨"CP 152 n1", 12, 60, false⟩, ⟨"CP 152 n2", 24, 60, false⟩]

/-! ## 2. Coercive measures: arts. 196–203 and the legal definitions of art. 1 -/

/-- The facts relevant to the admissibility of a coercive measure. `maxM` is the maximum of the
prison frame in months (`0` = not punishable with prison). -/
structure Imput where
  maxM : Nat
  doloso : Bool := true
  fortes : Bool := true
  /-- conduct directed against life, physical integrity, personal liberty, sexual liberty /
  self-determination or public authority (art. 1 j)) -/
  violentKind : Bool := false
  terror : Bool := false
  altOrg : Bool := false
  /-- one of the crimes enumerated in art. 202 n.º 1 d) -/
  list202d : Bool := false
  /-- one of the weapons crimes of art. 202 n.º 1 e) -/
  list202e : Bool := false
  /-- ameaça, coação or perseguição (art. 200 n.º 4) -/
  ameacaCoacaoPers : Bool := false
  /-- art. 202 n.º 1 f): irregular entry/stay, extradition or expulsion pending -/
  irregular : Bool := false
  deriving Repr

/-- 'Criminalidade violenta': "puníveis com pena de prisão de máximo igual ou superior a 5 anos".
Source: DL 78/1987 [corpo] art. 1 n.º 1 j) (vigor 2023-02-15) -/
def violenta (i : Imput) : Bool := i.violentKind && decide (60 ≤ i.maxM)

/-- 'Criminalidade especialmente violenta': "máximo igual ou superior a 8 anos".
Source: DL 78/1987 [corpo] art. 1 n.º 1 l) (vigor 2023-02-15) -/
def especViolenta (i : Imput) : Bool := i.violentKind && decide (96 ≤ i.maxM)

inductive Medida
  | tir | caucao | apresentacao | suspensao | proibicao | oph | pp
  deriving DecidableEq, Repr

/-- Art. 202 n.º 1 c): "crime doloso de terrorismo ou que corresponda a criminalidade altamente
organizada punível com pena de prisão de máximo superior a 3 anos". Reading `true` (A): the
3-year threshold qualifies both; reading `false` (B): it qualifies only organized crime.
Source: DL 78/1987 [corpo] art. 202 n.º 1 c) (vigor 2021-12-24) -/
def pp202c (readA : Bool) (i : Imput) : Bool :=
  i.fortes && i.doloso &&
    (if readA then (i.terror || i.altOrg) && decide (36 < i.maxM)
     else i.terror || (i.altOrg && decide (36 < i.maxM)))

/-- Source: DL 78/1987 [corpo] art. 202 n.º 1 a) (vigor 2021-12-24) -/
def pp202a (i : Imput) : Bool := i.fortes && i.doloso && decide (60 < i.maxM)
/-- Source: DL 78/1987 [corpo] art. 202 n.º 1 b) (vigor 2021-12-24) -/
def pp202b (i : Imput) : Bool := i.fortes && i.doloso && violenta i
/-- Source: DL 78/1987 [corpo] art. 202 n.º 1 d), e) (vigor 2021-12-24) -/
def pp202de (i : Imput) : Bool :=
  i.fortes && i.doloso && (i.list202d || i.list202e) && decide (36 < i.maxM)

/-- Prisão preventiva admissible (abstract presuppostos of art. 202 n.º 1 a)–f)).
Source: DL 78/1987 [corpo] art. 202 n.º 1 (vigor 2021-12-24) -/
def pp202 (readA : Bool) (i : Imput) : Bool :=
  pp202a i || pp202b i || pp202c readA i || pp202de i || i.irregular

/-- Abstract admissibility of each measure.
Source: DL 78/1987 [corpo] art. 196 n.º 1 (vigor 2022-08-02); art. 197 n.º 1 (vigor 2022-03-21):
"punível com pena de prisão"; art. 198 n.º 1 (vigor 2007-09-15): "máximo superior a seis meses";
art. 199 n.º 1 (vigor 2022-03-21): "máximo superior a 2 anos"; art. 200 n.ºs 1, 4 (vigor 2025-11-25):
"fortes indícios de prática de crime doloso … máximo superior a 3 anos", or ameaça/coação/perseguição;
art. 201 n.º 1 (vigor 2007-09-15): same as 200 n.º 1; art. 202 (above). -/
def adm (readA : Bool) : Medida → Imput → Bool
  | .tir, _ => true
  | .caucao, i => decide (0 < i.maxM)
  | .apresentacao, i => decide (6 < i.maxM)
  | .suspensao, i => decide (24 < i.maxM)
  | .proibicao, i => (i.fortes && i.doloso && decide (36 < i.maxM)) || (i.fortes && i.ameacaCoacaoPers)
  | .oph, i => i.fortes && i.doloso && decide (36 < i.maxM)
  | .pp, i => pp202 readA i

/-- Prisão preventiva after violation of a measure: "desde que ao crime caiba pena de prisão de
máximo superior a 3 anos" (a) on violation, (b) on a new intentional crime of the same nature.
Source: DL 78/1987 [corpo] art. 203 n.º 2 (vigor 2010-10-29) -/
def pp203 (i : Imput) (violated newSimilar : Bool) : Bool :=
  decide (36 < i.maxM) && (violated || newSimilar)

/-- The non-custodial thresholds form a chain: 199 ⇒ 198 ⇒ 197, and 201 ⇒ 199. -/
theorem adm_chain (r : Bool) (i : Imput) :
    (adm r .suspensao i = true → adm r .apresentacao i = true) ∧
    (adm r .apresentacao i = true → adm r .caucao i = true) ∧
    (adm r .oph i = true → adm r .suspensao i = true) ∧
    (adm r .oph i = true → adm r .proibicao i = true) := by
  simp [adm]; grind

/-- **Nesting of prisão preventiva inside OPH (reading A)**: except for the art. 202 n.º 1 f) case,
every crime for which preventive detention is abstractly admissible also admits the less severe
obrigação de permanência na habitação (and hence every lighter measure) — as the subsidiarity rule
of art. 193 n.º 2 presupposes. -/
theorem pp_nested_A (i : Imput) (hf : i.irregular = false) (h : adm true .pp i = true) :
    adm true .oph i = true := by
  simp [adm, pp202, pp202a, pp202b, pp202c, pp202de, violenta, hf] at h ⊢
  grind

/-- Under reading B of art. 202 n.º 1 c), the nesting would fail for any terrorism offence with a
maximum ≤ 3 years. -/
theorem pp_nested_B_fails_iff (i : Imput) (hf : i.irregular = false)
    (ht : i.terror = true) (hd : i.doloso = true) (hfo : i.fortes = true) :
    (adm false .pp i = true ∧ adm false .oph i = false) ↔ i.maxM ≤ 36 := by
  simp [adm, pp202, pp202a, pp202b, pp202de, violenta, pp202c, ht, hd, hfo, hf]

/-- ...and the law in force contains such a frame: among the terrorism frames modelled, exactly one
has a maximum ≤ 3 years — extorsão "como garantia de dívida" (CP 223 n.º 4, up to 2 years) committed
with a terrorist purpose under Lei 52/2003 art. 4 n.º 2 (+1/3: up to 2 years 8 months). -/
theorem terror_frames_le_3y :
    (terrorFrames.filter (fun f => f.hi ≤ 36)).map Frame.src = ["L52 4 n2 (CP 223 n4)"] := by decide

theorem terror_min_max_is_32m : (terrorFrames.map Frame.hi).foldl min 1000 = 32 := by decide

/-- On every other terrorism frame (maximum > 3 years) the two readings give the same answer. -/
theorem pp202c_readings_agree_on_terror (f : Frame) (_hf : f ∈ terrorFrames) (h : 36 < f.hi)
    (i : Imput) (hm : i.maxM = f.hi) : pp202c true i = pp202c false i := by
  simp [pp202c]; rw [hm]; cases i.terror <;> cases i.altOrg <;> simp [h]

/-- ...but on the CP 223 n.º 4 terrorism frame they diverge: preventive detention under 202 n.º 1 c)
is admissible only under reading B, so the ambiguity of c) is not idle on the law in force. -/
theorem pp202c_readings_diverge_on_terror :
    ∃ f ∈ terrorFrames, ∀ i : Imput, i.maxM = f.hi → i.terror = true → i.doloso = true →
      i.fortes = true → pp202c true i = false ∧ pp202c false i = true := by
  refine ⟨⟨"L52 4 n2 (CP 223 n4)", 0, 32, false⟩, by decide, fun i hm ht hd hf => ?_⟩
  simp [pp202c, hm, ht, hd, hf]

/-- **Art. 202 n.º 1 f) breaks the hierarchy**: it requires no crime threshold at all, so preventive
detention is abstractly admissible where not even caução (any prison-punishable crime) or OPH is. -/
theorem pp_f_breaks_hierarchy :
    ∃ i : Imput, adm true .pp i = true ∧ adm true .oph i = false ∧ adm true .caucao i = false :=
  ⟨{ maxM := 0, irregular := true }, by decide, by decide, by decide⟩

/-- Art. 202 n.º 1 b) adds something to a) **exactly** for violent crimes whose maximum is exactly
5 years (art. 1 j) says "igual ou superior", art. 202 a) says "superior"). -/
theorem pp202b_adds_iff (i : Imput) :
    (pp202b i && !pp202a i) = true ↔
      (i.fortes = true ∧ i.doloso = true ∧ i.violentKind = true ∧ i.maxM = 60) := by
  simp [pp202b, pp202a, violenta]
  grind

/-- Domestic violence (CP 152 n.ºs 1–2, maximum 5 years) is therefore admissible for preventive
detention *only* through art. 202 n.º 1 b). -/
theorem vd_pp_only_via_b :
    cpVD.all (fun f => f.hi == 60) = true ∧
    ∀ i : Imput, i.maxM = 60 → i.violentKind = true → pp202a i = false ∧ pp202b i = (i.fortes && i.doloso) := by
  refine ⟨by decide, fun i hm hv => ?_⟩
  exact ⟨by simp [pp202a, hm], by unfold pp202b violenta; rw [hm, hv]; cases i.fortes <;> cases i.doloso <;> decide⟩

/-- A frame from the art. 202 d) list is *decisive* (d) adds to a)) iff its maximum lies in
(3 years, 5 years]; frames ≤ 3 years are excluded by the threshold, frames > 5 years are already
covered by a). -/
def decisive202d (f : Frame) : Bool := 36 < f.hi && f.hi ≤ 60

theorem decisive202d_spec (i : Imput) (hd : i.list202d = true) (hf : i.fortes = true)
    (hdo : i.doloso = true) :
    (pp202de i && !pp202a i) = true ↔ (36 < i.maxM ∧ i.maxM ≤ 60) := by
  simp [pp202de, pp202a, hd, hf, hdo]

/-- **Corpus check**: every crime named in art. 202 n.º 1 d) has at least one CP frame on which d) is
decisive (no named crime is redundant), and the decisive frames are exactly these ten. -/
theorem cp202d_decisive :
    (cp202d.filter decisive202d).map Frame.src =
      ["CP 145 n1 a", "CP 145 n1 b", "CP 204 n1", "CP 213 n1", "CP 221 n5 a", "CP 225 n5 a",
       "CP 231 n1", "CP 256 n3", "CP 256 n4", "CP 290 n1"] := by decide

/-- ...and four frames of the listed crimes (the simple forms ≤ 3 years and receptação negligente)
are outside d) despite the crime being named. -/
theorem cp202d_inert :
    ((cp202d.filter (fun f => f.hi ≤ 36)).map Frame.src) =
      ["CP 221 n1", "CP 225 n1", "CP 231 n2", "CP 256 n1"] := by decide

/-- **Art. 203 n.º 2 does not require an intentional crime** (unlike arts. 200–202): for a negligent
crime with maximum > 3 years (e.g. CP 137 n.º 2, homicídio por negligência grosseira, up to 5 years)
neither OPH nor preventive detention is admissible under arts. 201–202, but periodic reporting
(art. 198) is, and its violation opens preventive detention through art. 203 n.º 2 a). -/
theorem pp203_negligent (i : Imput) (hneg : i.doloso = false) (hi : i.irregular = false)
    (hm : 36 < i.maxM) :
    adm true .oph i = false ∧ adm true .pp i = false ∧ adm true .apresentacao i = true ∧
      pp203 i true false = true := by
  simp [adm, pp202, pp202a, pp202b, pp202c, pp202de, pp203, hneg, hi]; omega

/-- Art. 203 n.º 2 a) is always reachable: whenever its threshold holds, some violable non-custodial
measure (art. 198) was admissible. -/
theorem pp203_reachable (r : Bool) (i : Imput) (v n : Bool) (h : pp203 i v n = true) :
    adm r .apresentacao i = true ∧ adm r .suspensao i = true := by
  simp [pp203, adm] at h ⊢; omega

/-! ## 3. Maximum durations of preventive detention: art. 215 (with 216–218) -/

inductive Phase
  | acusacao | instrutoria | condenacao1 | transito
  deriving DecidableEq, Repr

def Phase.idx : Phase → Nat
  | .acusacao => 0 | .instrutoria => 1 | .condenacao1 => 2 | .transito => 3

inductive Level
  | base | n2 | n3
  deriving DecidableEq, Repr

def Level.idx : Level → Nat
  | .base => 0 | .n2 => 1 | .n3 => 2

/-- Months of preventive detention after which it is extinguished, by phase not yet reached.
n.º 1: 4 / 8 / 14 / 18 months ("Quatro meses … Oito meses … Um ano e dois meses … Um ano e seis
meses"); n.º 2: "elevados, respectivamente, para 6 meses, 10 meses, 1 ano e 6 meses e 2 anos";
n.º 3: "um ano, um ano e quatro meses, dois anos e seis meses e três anos e 4 meses".
Source: DL 78/1987 [corpo] art. 215 n.ºs 1–3 (vigor 2021-12-24) -/
def pp215 : Level → Phase → Nat
  | .base, .acusacao => 4 | .base, .instrutoria => 8 | .base, .condenacao1 => 14 | .base, .transito => 18
  | .n2, .acusacao => 6 | .n2, .instrutoria => 10 | .n2, .condenacao1 => 18 | .n2, .transito => 24
  | .n3, .acusacao => 12 | .n3, .instrutoria => 16 | .n3, .condenacao1 => 30 | .n3, .transito => 40

/-- n.º 5: the limits of c) and d) (and the corresponding elevated ones) "são acrescentados de seis
meses" on appeal to the Tribunal Constitucional or suspension for a prejudicial question.
Source: DL 78/1987 [corpo] art. 215 n.º 5 (vigor 2021-12-24) -/
def pp215n5 (l : Level) (p : Phase) (tc : Bool) : Nat :=
  pp215 l p + (if tc && decide (2 ≤ p.idx) then 6 else 0)

/-- The case features that select the level. n.º 2: terrorism, violent or highly organized
criminality, maximum > 8 years, or the catalogue a)–g); n.º 3: "um dos crimes referidos no número
anterior" **and** exceptional complexity.
Source: DL 78/1987 [corpo] art. 215 n.ºs 2–3 (vigor 2021-12-24) -/
def level215 (i : Imput) (catalogue complex : Bool) : Level :=
  let n2 := i.terror || violenta i || i.altOrg || decide (96 < i.maxM) || catalogue
  if n2 && complex then .n3 else if n2 then .n2 else .base

/-- Monotone in the phase. -/
theorem pp215_mono_phase (l : Level) (p q : Phase) (h : p.idx ≤ q.idx) : pp215 l p ≤ pp215 l q := by
  cases l <;> cases p <;> cases q <;> simp [Phase.idx] at h <;> decide

/-- Strictly increasing in the phase (each later phase gets more time). -/
theorem pp215_strict_phase (l : Level) (p q : Phase) (h : p.idx < q.idx) : pp215 l p < pp215 l q := by
  cases l <;> cases p <;> cases q <;> simp [Phase.idx] at h <;> decide

/-- Strictly increasing in the elevation level, at every phase. -/
theorem pp215_strict_level (l m : Level) (p : Phase) (h : l.idx < m.idx) : pp215 l p < pp215 m p := by
  cases l <;> cases m <;> cases p <;> simp [Level.idx] at h <;> decide

/-- The elevation increments are non-decreasing along the phases (n.º 2 over n.º 1: 2, 2, 4, 6;
n.º 3 over n.º 2: 6, 6, 12, 16) — later phases are elevated at least as much as earlier ones. -/
theorem pp215_increments_mono (p q : Phase) (h : p.idx ≤ q.idx) :
    pp215 .n2 p - pp215 .base p ≤ pp215 .n2 q - pp215 .base q ∧
    pp215 .n3 p - pp215 .n2 p ≤ pp215 .n3 q - pp215 .n2 q := by
  cases p <;> cases q <;> simp [Phase.idx] at h <;> decide

/-- With n.º 5, monotonicity in phase, level and the n.º 5 flag is preserved. -/
theorem pp215n5_mono (l m : Level) (p q : Phase) (t u : Bool)
    (hl : l.idx ≤ m.idx) (hp : p.idx ≤ q.idx) (ht : t = true → u = true) :
    pp215n5 l p t ≤ pp215n5 m q u := by
  have h1 : pp215 l p ≤ pp215 m q := by
    cases l <;> cases m <;> cases p <;> cases q <;> simp [Level.idx, Phase.idx] at hl hp <;> decide
  unfold pp215n5
  cases t <;> cases u <;> simp at ht
  · simp; exact h1
  · simp; split <;> omega
  · simp; split <;> split <;> omega

/-- **Absolute bound** of arts. 215 n.ºs 1–5: preventive detention never exceeds 46 months
(3 years and 10 months) before the n.º 6 rule; attained only at n.º 3 + n.º 5 before res judicata. -/
theorem pp215_total_max (l : Level) (p : Phase) (t : Bool) : pp215n5 l p t ≤ 46 := by
  cases l <;> cases p <;> cases t <;> decide

theorem pp215_total_max_attained (l : Level) (p : Phase) (t : Bool) :
    pp215n5 l p t = 46 ↔ (l = .n3 ∧ p = .transito ∧ t = true) := by
  cases l <;> cases p <;> cases t <;> decide

/-- n.º 3 needs a n.º 2 crime: exceptional complexity alone never elevates art. 215 deadlines
(a case at the base level without complexity stays at the base level with it). -/
theorem complexity_alone_no_elevation (i : Imput) (cat : Bool)
    (h : level215 i cat false = .base) : level215 i cat true = .base := by
  unfold level215 at *; grind

/-- Every violent crime (art. 1 j), maximum ≥ 5 years) reaches at least the n.º 2 level, so the
"máximo superior a 8 anos" clause of n.º 2 only matters for non-violent conduct; in particular an
'especialmente violenta' crime with maximum exactly 8 years is elevated although not "> 8 anos". -/
theorem level215_violent (i : Imput) (cat cx : Bool) (h : violenta i = true) :
    level215 i cat cx ≠ .base := by
  unfold level215; simp [h]; split <;> simp

/-- Art. 215 n.º 6, "eleva-se para metade da pena": reading `max` (the limit is raised to half the
confirmed penalty if that is higher) vs reading `replace` (the limit becomes half the penalty).
Values in **half-months** to stay exact; `pen` is the confirmed penalty in months.
Source: DL 78/1987 [corpo] art. 215 n.º 6 (vigor 2021-12-24) -/
def n6Max (l : Level) (tc : Bool) (pen : Nat) : Nat := max (2 * pp215n5 l .transito tc) pen
def n6Replace (pen : Nat) : Nat := pen

/-- Under the `replace` reading, n.º 6 would *shorten* detention after a confirmed conviction for
every penalty below twice the current limit: below 36 months at base level, and below 92 months
(7 years 8 months) at the n.º 3 + n.º 5 level — contradicting "eleva-se". The `max` reading is the
only coherent one; under it, n.º 6 has effect exactly for penalties above those thresholds. -/
theorem n6_readings_differ_iff (l : Level) (tc : Bool) (pen : Nat) :
    n6Replace pen ≠ n6Max l tc pen ↔ pen < 2 * pp215n5 l .transito tc := by
  unfold n6Replace n6Max; omega

theorem n6_thresholds :
    2 * pp215n5 .base .transito false = 36 ∧ 2 * pp215n5 .n3 .transito true = 92 := by decide

theorem n6_max_effective_iff (l : Level) (tc : Bool) (pen : Nat) :
    n6Max l tc pen > 2 * pp215n5 l .transito tc ↔ pen > 2 * pp215n5 l .transito tc := by
  unfold n6Max; omega

/-- With the art. 41 n.º 3 / art. 77 n.º 2 ceiling of 25 years (300 months) on any penalty, the n.º 6
limit never exceeds 150 months (12 years 6 months; values in half-months), and a 25-year penalty
attains it at every level. -/
theorem n6_bound (l : Level) (tc : Bool) (pen : Nat) (h : pen ≤ 300) : n6Max l tc pen ≤ 300 := by
  have := pp215_total_max l .transito tc
  unfold n6Max; omega

theorem n6_bound_attained (l : Level) (tc : Bool) : n6Max l tc 300 = 300 := by
  have := pp215_total_max l .transito tc
  unfold n6Max; omega

/-- Art. 218 n.º 1: measures of arts. 198–199 last at most the art. 215 n.º 1 periods "elevados ao
dobro". Source: DL 78/1987 [corpo] art. 218 n.º 1 (vigor 2007-09-15) -/
def m218 (p : Phase) : Nat := 2 * pp215 .base p

/-- **Severity inversion**: the lighter measures of arts. 198–199 outlast preventive detention at
levels base and n.º 2, but at the n.º 3 level preventive detention can last *longer* than periodic
reporting in every phase except the instrução one (12 > 8, 30 > 28, 40 > 36 months).
Modelling choice: both sides are compared without the art. 215 n.º 5 increment (whether 218 n.º 1's
reference to "215.º, n.º 1" carries n.º 5 is not modelled). -/
theorem m218_vs_pp (l : Level) (p : Phase) :
    pp215 l p ≤ m218 p ↔ (l ≠ .n3 ∨ p = .instrutoria) := by
  cases l <;> cases p <;> decide

/-! ## 4. Detention (arts. 141, 254, 382, 384, 387) — hours and days -/

/-- Source: DL 78/1987 [corpo] art. 254 n.º 1 a) (vigor 1998-09-15): "no prazo máximo de quarenta e
oito horas"; b): "sem nunca exceder vinte e quatro horas". Art. 141 n.º 1 (vigor 2013-03-23),
382 n.º 1 (vigor 2026-09-01), 387 n.º 1 (vigor 2016-03-01), 384 n.º 2 (vigor 2013-03-23): 48 hours. -/
def det254a : Nat := 48
def det254b : Nat := 24
def interrog141 : Nat := 48
def present382 : Nat := 48
def audiencia387 : Nat := 48

/-- Art. 387 n.º 2: start of the summary trial "até ao limite do 5.º dia" (a), "do 15.º dia" (b),
"de 20 dias" (c) after detention; art. 382 n.º 5: "até ao limite máximo de 20 dias"; art. 384 n.º 3:
"no prazo máximo de 15 dias".
Source: DL 78/1987 [corpo] art. 387 n.º 2 (vigor 2016-03-01); 382 n.º 5 (vigor 2026-09-01);
384 n.º 3 (vigor 2013-03-23) -/
def aud387a : Nat := 5
def aud387b : Nat := 15
def aud387c : Nat := 20
def lim382n5 : Nat := 20
def lim384n3 : Nat := 15

/-- The detention / summary-trial windows are mutually consistent: all four 48-hour rules coincide,
24 h < 48 h, the art. 387 ladder is increasing, and arts. 382 n.º 5 / 384 n.º 3 match 387 n.º 2 c) / b). -/
theorem detention_consistent :
    det254b < det254a ∧ det254a = interrog141 ∧ det254a = present382 ∧ det254a = audiencia387 ∧
    audiencia387 < 24 * aud387a ∧ aud387a < aud387b ∧ aud387b < aud387c ∧
    lim382n5 = aud387c ∧ lim384n3 = aud387b := by decide

/-- Day number `n` (as in `Law.Date.toDays`) is a weekday (Mon–Fri): `Date.weekday = (n+2) % 7`. -/
def weekdayN (n : Nat) : Bool := decide ((n + 2) % 7 < 5)
/-- Working day with one extra public holiday `h`. -/
def working1 (h n : Nat) : Bool := weekdayN n && n != h
def working2 (h₁ h₂ n : Nat) : Bool := weekdayN n && n != h₁ && n != h₂

theorem weekdayN_spec (t : Date) : weekdayN t.toDays = decide (t.weekday < 5) := by
  simp [weekdayN, Date.weekday]

/-- **Art. 387 n.º 2 a) is calibrated to "weekend + one holiday"**: when the 48-hour term ends on a
non-working day, with weekends alone the next working day is at most the 4th day after detention;
with one extra holiday at most the 5th (the statutory limit) — for every detention day and every
holiday. -/
theorem fifth_day_weekend (n : Nat) :
    weekdayN (n + 2) = true ∨ weekdayN (n + 3) = true ∨ weekdayN (n + 4) = true := by
  simp [weekdayN]; omega

theorem fifth_day_one_holiday (n h : Nat) :
    working1 h (n + 2) = true ∨ working1 h (n + 3) = true ∨ working1 h (n + 4) = true ∨
      working1 h (n + 5) = true := by
  simp [working1, weekdayN]; omega

/-- The 5th-day limit is tight (a Thursday detention with a holiday on Monday has no working day
on days 2–4 after detention, the window searched from the end of the 48 hours) and it is *insufficient* with two holidays (Monday and Tuesday): the audience
must then start on a non-working day (allowed by art. 103 n.º 2 d)). -/
theorem fifth_day_tight :
    (∃ n h, working1 h (n + 2) = false ∧ working1 h (n + 3) = false ∧ working1 h (n + 4) = false) ∧
    (∃ n h₁ h₂, ∀ k, 2 ≤ k → k ≤ 5 → working2 h₁ h₂ (n + k) = false) := by
  refine ⟨⟨1, 5, by decide, by decide, by decide⟩, ⟨1, 5, 6, ?_⟩⟩
  intro k h1 h2
  have : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> decide

/-- Concrete check with `Law.Date`: 2026-12-09 is day `n` with weekday Wednesday. -/
example : weekdayN (Date.toDays ⟨2026, 12, 10⟩) = true := by decide

/-! ## 5. Inquiry deadlines (art. 276) vs. art. 215 a) -/

/-- Categories of art. 276: plain; a crime of art. 215 n.º 2; exceptional complexity regardless of
the crime ("independentemente do tipo de crime … nos termos do artigo 215.º, n.º 3, parte final");
the art. 215 n.º 3 case (n.º 2 crime **and** complexity). -/
inductive InqCat
  | plain | crime2152 | complexOnly | full3
  deriving DecidableEq, Repr

def InqCat.idx : InqCat → Nat
  | .plain => 0 | .crime2152 => 1 | .complexOnly => 2 | .full3 => 3

/-- The art. 215 level of each inquiry category. -/
def InqCat.level : InqCat → Level
  | .plain => .base | .crime2152 => .n2 | .complexOnly => .base | .full3 => .n3

/-- Art. 276 n.ºs 1–3, with n.º 2 read as "o prazo de 6 meses referido no **número** anterior".
Source: DL 78/1987 [corpo] art. 276 n.ºs 1–3 (vigor 2010-10-29) -/
def inq276 (presos : Bool) : InqCat → Nat
  | .plain => if presos then 6 else 8
  | .crime2152 => if presos then 8 else 14
  | .complexOnly => if presos then 10 else 16
  | .full3 => if presos then 12 else 18

/-- Literal reading of n.º 2: "O prazo de 6 meses referido no **artigo** anterior". Art. 275 (vigor
2026-09-01, "Auto de inquérito") contains no 6-month deadline, so n.º 2 elevates nothing and the
deadline with detained arguidos stays 6 months.
Source: DL 78/1987 [corpo] art. 276 n.º 2 (vigor 2010-10-29), art. 275 (vigor 2026-09-01) -/
def inq276Literal (presos : Bool) (c : InqCat) : Nat := if presos then 6 else inq276 false c

/-- With the corrected reading, the inquiry deadline with detained arguidos is never shorter than the
art. 215 a) limit of preventive detention, and equals it exactly in the art. 215 n.º 3 case. -/
theorem inq_ge_pp (c : InqCat) : pp215 c.level .acusacao ≤ inq276 true c := by
  cases c <;> decide

theorem inq_eq_pp_iff (c : InqCat) : pp215 c.level .acusacao = inq276 true c ↔ c = .full3 := by
  cases c <;> decide

/-- **The literal reading is incoherent**: in the art. 215 n.º 3 case it gives the MP 6 months for
the inquiry with arguidos in custody while art. 215 n.º 3 a) lets the detention last 12 months
before accusation — the n.º 3 a) elevation could never be used within the inquiry deadline. -/
theorem inq_literal_incoherent :
    inq276Literal true .full3 < pp215 (InqCat.level .full3) .acusacao ∧
    ∀ c, c ≠ .full3 → pp215 c.level .acusacao ≤ inq276Literal true c := by
  refine ⟨by decide, fun c hc => ?_⟩
  cases c <;> simp_all <;> decide

/-- Deadlines are monotone in the category and custody shortens them in every category. -/
theorem inq_mono (p : Bool) (c d : InqCat) (h : c.idx ≤ d.idx) : inq276 p c ≤ inq276 p d := by
  cases p <;> cases c <;> cases d <;> simp [InqCat.idx] at h <;> decide

theorem inq_presos_shorter (c : InqCat) : inq276 true c < inq276 false c := by
  cases c <;> decide

/-- Art. 276 n.º 5: suspension for a carta rogatória capped at half the deadline. The longest
possible inquiry clock is therefore 27 months (18 + 9).
Source: DL 78/1987 [corpo] art. 276 n.º 5 (vigor 2010-10-29) -/
theorem inq_rogatoria_bound (p : Bool) (c : InqCat) (s : Nat) (hs : 2 * s ≤ inq276 p c) :
    inq276 p c + s ≤ 27 := by
  have : inq276 p c ≤ 18 := by cases p <;> cases c <;> decide
  omega

/-! ## 6. From accusation to decisão instrutória: arts. 287, 306, 107 n.º 6 vs. art. 215 b) -/

/-- Source: DL 78/1987 [corpo] art. 287 n.º 1 (vigor 2026-09-01): "no prazo de 20 dias"; art. 107
n.º 6 (vigor 2026-09-01): that term "aumentado em dobro" under exceptional complexity. -/
def rai287 (complex : Bool) : Nat := if complex then 40 else 20

/-- Instrução with arguidos presos: 2 months, 3 for an art. 215 n.º 2 crime.
Source: DL 78/1987 [corpo] art. 306 n.ºs 1–2 (vigor 1999-01-01) -/
def instr306 (crime2152 : Bool) : Nat := if crime2152 then 3 else 2

/-- **Statutory overrun at the n.º 3 level.** Accusation at the art. 215 n.º 3 a) limit (12 months),
request for instrução at the doubled 287/107 n.º 6 limit (40 days), instrução using its 3 months of
art. 306 n.º 2: the art. 215 n.º 3 b) limit (16 months) is passed, for every calendar position
(the 4 months between the 12th and the 16th month never exceed 123 days; 3 months of instrução are
at least 89 days). Measured in days from the 12-month mark. -/
theorem pipeline_n3_overrun (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (y' m' : Nat) (h1' : 1 ≤ m')
    (h2' : m' ≤ 12) :
    span y m (pp215 .n3 .instrutoria - pp215 .n3 .acusacao) < rai287 true + span y' m' (instr306 true) := by
  have := span_bounds y m h1 h2
  have := span_bounds y' m' h1' h2'
  simp [pp215, rai287, instr306]; omega

/-- Without the 107 n.º 6 doubling, or at any lower level, the same pipeline always fits inside the
art. 215 b) limit (every calendar position). -/
theorem pipeline_fits (l : Level) (cx crime : Bool)
    (hcoh : (l = .n3 → cx = true ∧ crime = true) ∧ (l = .n2 → crime = true ∧ cx = false) ∧
      (l = .base → crime = false))
    (hno : l = .n3 → False) (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (y' m' : Nat) (h1' : 1 ≤ m')
    (h2' : m' ≤ 12) :
    rai287 cx + span y' m' (instr306 crime) ≤ span y m (pp215 l .instrutoria - pp215 l .acusacao) := by
  have := span_bounds y m h1 h2
  have := span_bounds y' m' h1' h2'
  cases l
  · have hc := hcoh.2.2 rfl; subst hc; cases cx <;> simp [pp215, rai287, instr306] <;> omega
  · obtain ⟨hc, hx⟩ := hcoh.2.1 rfl; subst hc; subst hx; simp [pp215, rai287, instr306]; omega
  · exact absurd rfl hno

/-- Counterfactual: the n.º 3 level presupposes exceptional complexity, so in law the 107 n.º 6
doubling always applies there; this only isolates the doubling as the cause of the overrun. -/
theorem pipeline_n3_fits_without_doubling (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (y' m' : Nat)
    (h1' : 1 ≤ m') (h2' : m' ≤ 12) :
    rai287 false + span y' m' (instr306 true) ≤ span y m (pp215 .n3 .instrutoria - pp215 .n3 .acusacao) := by
  have := span_bounds y m h1 h2
  have := span_bounds y' m' h1' h2'
  simp [pp215, rai287, instr306]; omega

/-! ## 7. Time limits for acts: arts. 105, 107, 107-A, 411, 413 -/

/-- Source: DL 78/1987 [corpo] art. 411 n.º 1 (vigor 2013-03-23) "é de 30 dias"; art. 413 n.º 1
(vigor 2013-03-23) 30 days; art. 107 n.º 6 (vigor 2026-09-01) "aumentados em dobro" under
exceptional complexity; n.º 7: "aumentados em até 30 dias para além" of that. -/
def appeal411 (complex : Bool) (extra : Nat) : Nat :=
  if complex then 60 + min extra 30 else 30

/-- The appeal / response term never exceeds 90 days and the n.º 7 extension only exists on top of
the n.º 6 doubling. -/
theorem appeal_bounds (cx : Bool) (e : Nat) :
    30 ≤ appeal411 cx e ∧ appeal411 cx e ≤ 90 ∧ (cx = false → appeal411 cx e = 30) := by
  cases cx <;> simp [appeal411] <;> omega

/-- Fines for acts within the 3 working days after the term, in half-UCs: 0,5 UC / 1 UC / 2 UC.
Source: DL 78/1987 [corpo] art. 107-A a)–c) (vigor 2026-09-01) -/
def multa107A (day : Nat) : Nat :=
  match day with
  | 1 => 1 | 2 => 2 | 3 => 4 | _ => 0

/-- The late-act fine doubles each day, for every value of the UC (`uc` in cents, fine = half-UCs × uc / 2). -/
theorem multa107A_doubling (uc : Nat) :
    multa107A 2 * uc = 2 * (multa107A 1 * uc) ∧ multa107A 3 * uc = 2 * (multa107A 2 * uc) := by
  simp [multa107A]; omega

/-- A 30-day term counted continuously ends on the weekday two places after its start; hence the
appeal term of art. 411 ends on a weekend exactly when notification falls on Thursday or Friday
(and the term is then carried to the next working day by the civil-procedure rules of art. 104). -/
theorem term30_weekend (n : Nat) :
    weekdayN (n + appeal411 false 0) = false ↔ ((n + 2) % 7 = 3 ∨ (n + 2) % 7 = 4) := by
  simp [weekdayN, appeal411]; omega

/-! ## 8. Forms of procedure and competence (arts. 13, 14, 16, 381, 391-A, 392) -/

structure Caso where
  /-- maximum of the prison frame in months (0 = no prison) -/
  maxM : Nat
  /-- punishable "só com pena de multa" -/
  fineOnly : Bool := false
  flagrante : Bool := false
  detByAuthority : Bool := true
  /-- hours until the private arrester delivered the detainee -/
  deliveryHours : Nat := 0
  /-- the MP states in the accusation that no prison > 5 years should be applied -/
  mpLe5 : Bool := false
  /-- documentary / uniform eyewitness evidence (art. 391-A n.º 3 b), c)) -/
  provasSimples : Bool := false
  /-- the MP proposes a non-custodial sanction (art. 392 n.º 1) -/
  mpNonCustodial : Bool := false
  deriving Repr

/-- Source: DL 78/1987 [corpo] art. 381 n.ºs 1–2 (vigor 2016-03-01) -/
def sumario (c : Caso) : Bool :=
  c.flagrante && decide (0 < c.maxM) && (c.detByAuthority || decide (c.deliveryHours ≤ 2)) &&
    (decide (c.maxM ≤ 60) || c.mpLe5)

/-- In-force art. 391-A: n.º 2 is revoked and n.º 1 sets no penalty ceiling; "provas simples e
evidentes" include flagrante detention when sumário is not possible (n.º 3 a)).
Source: DL 78/1987 [corpo] art. 391-A n.ºs 1–3 (vigor 2026-09-01) -/
def abreviado (c : Caso) : Bool := (c.flagrante && !sumario c) || c.provasSimples

/-- Source: DL 78/1987 [corpo] art. 392 n.º 1 (vigor 2022-03-21) -/
def sumarissimo (c : Caso) : Bool :=
  (decide (0 < c.maxM ∧ c.maxM ≤ 60) || c.fineOnly) && c.mpNonCustodial

/-- Every flagrante detention leads to an expedited form (sumário or abreviado). -/
theorem flagrante_expedited (c : Caso) (h : c.flagrante = true) : (sumario c || abreviado c) = true := by
  simp [abreviado, h]; cases sumario c <;> simp

/-- The sumário and sumaríssimo forms are confined to the 5-year line (or the MP's ≤ 5-year
undertaking / fine-only crimes)... -/
theorem special_forms_5y (c : Caso) :
    (sumario c = true → c.maxM ≤ 60 ∨ c.mpLe5 = true) ∧
    (sumarissimo c = true → c.maxM ≤ 60 ∨ c.fineOnly = true) := by
  constructor <;> intro h <;> simp [sumario, sumarissimo] at h <;> grind

/-- ...while the in-force processo abreviado is not: a flagrante qualified homicide (CP 132 n.º 1,
up to 25 years) without the MP's undertaking goes to abreviado. -/
theorem abreviado_unbounded :
    ∀ m, 60 < m → abreviado { maxM := m, flagrante := true } = true ∧
      sumario { maxM := m, flagrante := true } = false := by
  intro m hm; simp [abreviado, sumario]; omega

/-- Art. 381 n.º 1 b): a private arrest leads to sumário only if delivery took ≤ 2 hours; the rule is
monotone (later delivery never helps). -/
theorem sumario_delivery_mono (c : Caso) (k : Nat) (h : c.deliveryHours ≤ k) :
    sumario { c with deliveryHours := k } = true → sumario c = true := by
  simp [sumario]; grind

/-- Crime features for court competence. -/
structure CrimeC where
  maxM : Nat
  /-- CP Livro II Título III or Título V Capítulo I (arts. 13 n.º 1, 14 n.º 1) -/
  t3v1 : Bool := false
  /-- doloso or result-aggravated, with death as element of the type (art. 14 n.º 2 a)) -/
  deathElem : Bool := false
  /-- CP Livro II Título V Capítulo II (art. 16 n.º 2 a)) -/
  v2 : Bool := false
  /-- art. 16 n.º 3 MP undertaking -/
  mpLe5 : Bool := false
  deriving Repr

/-- Source: DL 78/1987 [corpo] art. 16 n.ºs 2–3 (vigor 2026-09-01) -/
def singular16 (c : CrimeC) : Bool := c.v2 || decide (c.maxM ≤ 60) || (c.mpLe5 && decide (60 < c.maxM))

/-- Art. 14, literal reading `L`: n.º 2 applies only to processes "não devendo ser julgados pelo
tribunal singular"; n.º 1 is unconditional.
Source: DL 78/1987 [corpo] art. 14 n.ºs 1–2 (vigor 2016-03-01) -/
def coletivoL (withA : Bool) (c : CrimeC) : Bool :=
  c.t3v1 || (!singular16 c && ((withA && c.deathElem) || decide (60 < c.maxM)))

/-- Reading `P` (art. 14 prevails; art. 16 is residual, cf. its n.º 1 "que por lei não couberem na
competência dos tribunais de outra espécie"): n.º 2 a)/b) apply unless only the n.º 3 undertaking or
16 n.º 2 a) moves the case to the singular court. -/
def coletivoP (c : CrimeC) : Bool :=
  c.t3v1 || (!c.v2 && !c.mpLe5 && (c.deathElem || decide (60 < c.maxM)))

/-- **Art. 14 n.º 2 a) is dead letter under the literal reading**: with or without it, the same
crimes go to the collective court (16 n.º 2 b) captures every death-element crime ≤ 5 years, and
14 n.º 2 b) already captures those > 5 years). -/
theorem c14a_redundant_L (c : CrimeC) : coletivoL true c = coletivoL false c := by
  cases h1 : c.t3v1 <;> cases h2 : c.deathElem <;> cases h3 : c.v2 <;> cases h4 : c.mpLe5 <;>
    simp [coletivoL, singular16, h1, h2, h3, h4] <;> omega

/-- The two readings differ exactly on death-element crimes with maximum ≤ 5 years outside the
other special lists — e.g. CP 133 (homicídio privilegiado) and 136 (infanticídio), both 1–5 years. -/
theorem c14_readings_diverge_iff (c : CrimeC) (hv : c.v2 = false) (hm : c.mpLe5 = false)
    (ht : c.t3v1 = false) :
    coletivoL true c ≠ coletivoP c ↔ (c.deathElem = true ∧ c.maxM ≤ 60) := by
  cases h2 : c.deathElem <;> simp [coletivoL, coletivoP, singular16, hv, hm, ht, h2] <;> omega

theorem c14_witnesses :
    (cpHomicide.filter (fun f => f.hi ≤ 60 && (f.src == "CP 133" || f.src == "CP 136"))).length = 2 := by
  decide

/-- **Positive competence conflict under the literal reading**: a Título III crime with maximum
≤ 5 years (e.g. CP 243, tortura, 1–5 years) is assigned both to the collective court (14 n.º 1) and
to the singular court (16 n.º 2 b)). -/
theorem c14_16_conflict :
    ∃ c : CrimeC, coletivoL true c = true ∧ singular16 c = true :=
  ⟨{ maxM := 60, t3v1 := true }, by decide, by decide⟩

/-- Art. 16 n.º 4: the singular court seised via n.º 3 cannot apply more than 5 years; and the
singular court's abstract domain is the same 5-year line as sumário / sumaríssimo / SPP. -/
theorem five_year_line (m : Nat) :
    singular16 { maxM := m } = decide (m ≤ 60) ∧
    sumario { maxM := m, flagrante := true } = decide (0 < m ∧ m ≤ 60) := by
  simp [singular16, sumario]

/-! ## 9. Provisional suspension (arts. 281–282) -/

/-- Art. 281 n.º 1 threshold: "pena de prisão não superior a 5 anos ou … sanção diferente da prisão".
Source: DL 78/1987 [corpo] art. 281 n.º 1 (vigor 2026-09-01) -/
def spp1 (f : Frame) : Bool := f.hi ≤ 60

/-- n.ºs 8 / 9 (domestic violence / sexual crimes against minors): reading `autonomous` (the special
regime replaces n.º 1, requiring only b), c)) vs `capped` (n.º 1's 5-year ceiling still applies).
Source: DL 78/1987 [corpo] art. 281 n.ºs 8–9 (vigor 2026-09-01) -/
def sppSpecial (autonomous : Bool) (f : Frame) : Bool := autonomous || spp1 f

/-- Maximum suspension: 2 years, 5 years in the n.ºs 8–9 cases.
Source: DL 78/1987 [corpo] art. 282 n.ºs 1, 5 (vigor 2022-03-21) -/
def spp282 (special : Bool) : Nat := if special then 60 else 24

/-- For domestic violence (n.º 8) the two readings coincide: both CP 152 frames are ≤ 5 years. -/
theorem spp8_readings_agree : cpVD.all (fun f => sppSpecial true f == sppSpecial false f) = true := by
  decide

/-- For n.º 9 they diverge on seven frames (up to 10 years: CP 171 n.º 2, 175 n.º 2): under the
autonomous reading SPP reaches base frames punished with up to 10 years (more with the CP 177
aggravations, not modelled). -/
theorem spp9_readings_diverge :
    (cpSexMinors.filter (fun f => sppSpecial true f != sppSpecial false f)).map Frame.src =
      ["CP 171 n1", "CP 171 n2", "CP 172 n1", "CP 175 n1", "CP 175 n2", "CP 176 n2", "CP 176 n3"] := by
  decide

/-! ## 10. Appeals to the Supremo Tribunal de Justiça (art. 400 n.º 1 d)–f), art. 432) -/

/-- Admissibility of appeal of a Relação decision given in appeal: `abs1` = acquittal at first
instance, `pen1` = first-instance prison (months, 0 if none), `relCond` = the Relação convicts,
`penRel` = prison applied by the Relação (0 = non-custodial), `confirma` = it confirms the first
instance. Source: DL 78/1987 [corpo] art. 400 n.º 1 d)–f) (vigor 2022-03-21) -/
def stj400 (abs1 : Bool) (pen1 : Nat) (relCond : Bool) (penRel : Nat) (confirma : Bool) : Bool :=
  if relCond then
    (!(decide (penRel ≤ 60)) || abs1) && !(confirma && decide (penRel ≤ 96))
  else
    !abs1 && decide (60 < pen1)

/-- Monotone in the penalty applied by the Relação. -/
theorem stj400_mono (a : Bool) (p1 : Nat) (cf : Bool) (p q : Nat) (h : p ≤ q)
    (hp : stj400 a p1 true p cf = true) : stj400 a p1 true q cf = true := by
  cases a <;> cases cf <;> simp [stj400] at hp ⊢ <;> omega

/-- 'Dupla conforme': a confirmed conviction between 5 and 8 years is unappealable while the same
penalty imposed by an altering Relação is appealable. -/
theorem stj400_double_conforme (p1 p : Nat) (h1 : 60 < p) (h2 : p ≤ 96) :
    stj400 false p1 true p true = false ∧ stj400 false p1 true p false = true := by
  simp [stj400]; omega

/-- Art. 432 n.º 1 c): direct appeal from the jury / collective court for prison > 5 years — the
same line as 400 e). Source: DL 78/1987 [corpo] art. 432 n.º 1 c) (vigor 2022-03-21) -/
def stj432c (pen : Nat) : Bool := decide (60 < pen)

theorem stj_lines_agree (p p1 : Nat) (h : p ≤ 96 → False) :
    stj432c p = true ∧ stj400 false p1 true p true = true := by
  simp [stj432c, stj400]; grind

end Law.Processo.Penal
