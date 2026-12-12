import Law.Common

/-!
# Referendo local (LO 4/2000) compared with the national referendum (Lei 15-A/1998)

## What is formalized (text read from `data/dre.sqlite3`)
* `LO 4/2000` [corpo] (regime jurídico do referendo local), consolidated text:
  - arts. 2, 13, 16 (initiative signatures: ladder `min(5000, 8 %)` / `min(300, 20 %)` below 3 750
    electors, cap of +50 %, ≥ 15 mandatários) with `Lei 169/1999` [corpo] art. 21 n.º 1 (plenário in
    freguesias with ≤ 150 electors) → `req100`, `window`, `feasibleB`;
  - arts. 24–34 (deliberation 15/30 days, parecer 5 days suspending, TC submission 8, TC 25,
    reformulation 8 + 25 (+5 for popular), TC internal steps arts. 28 n.º 9, 29, 30, date fixed in
    2 + 5 days, referendum 40–60 days after fixing) → `maxChain`, `tcReadingA/B`, `sunday_in_window`;
  - arts. 38, 39, 45, 50, 53, 56, 67, 69, 70, 71, 76, 78, 79, 86, 120, 120-A, 163 (pre-referendum
    timetable; campaign groups 2 %/4 %; poster locations ladder; State funding formula and transfer
    date) → `preDeadlines`, `groupDeadlines`, `locaisR1/R2`, `literal_consignment_overspends`;
  - arts. 112, 130–132, 143, 145, 147, 150, 153–155, 219 (postponement, ballot classification,
    general count, proclamation, nullity repetition, binding effect) → `answer`, `result`;
  - arts. 168, 172–201 (crime frames, attempt, aggravation) and 204–218 (coimas, in escudos).
* `Lei 15-A/1998` [decreto] (Lei Orgânica do Regime do Referendo), for comparison: arts. 16, 19, 26–28,
  34, 35, 41, 47, 106, 122, 169, 171, 174–176, 184, 190, 194–223 (crime frames), 225–239 (coimas),
  240.
* General part re-stated locally: `DL 48/1995` [corpo] arts. 23 n.º 1, 41 n.º 1, 47 n.º 1 (Código
  Penal); `DL 433/1982` [corpo] art. 17 n.ºs 1–2 (RGCO coima ceilings).

Units: electors / signatures are `Nat`; thresholds stored ×100 (`req100 E = 100 · required`) so
"8 %" and "20 %" are exact; days are `Nat` day numbers with weekday `(n + 2) % 7` (as `Date.weekday`
on `Date.toDays`), Sunday = 6; prison in months, fines in days; coimas in escudos.

## FINDINGS
* `req100_mono`, `req100_lipschitz`: the art. 13 signature ladder is monotone in the electorate and
  never jumps (≤ 0,2 signatures per extra elector) — in particular it is continuous at the 3 750 cut
  because 8 % · 3 750 = 300 exactly. `n2_never_relief`: yet n.º 2, written as a relief for small
  units, always requires *strictly more* signatures than n.º 1 would (for every 0 < E < 3 750).
* `window_empty_iff`: n.º 3 (no more than 150 % of the minimum) and n.º 2 together leave **no lawful
  number of signatures** exactly for electorates E ∈ {1, 2, 3, 6}; `freguesia_window_ok`: art. 2 n.º 1
  + Lei 169/1999 art. 21 (no referendum where the plenário replaces the assembly, E ≤ 150) removes
  the gap for freguesias but not for municipalities. *Modelling choice*: the n.º 3 cap is taken as
  150 % of the exact (fractional) minimum 20 %·E; if "limite mínimo" means the whole number of
  signatures actually required (⌈20 %·E⌉), the window is never empty (`windowCeil_nonempty`), so this
  finding (which only concerns E ≤ 6 anyway) rests on that reading. `mandatarios_subscritores_iff`: if the ≥ 15
  mandatários of art. 16 must be among the subscribers, a lawful initiative exists iff E ≥ 50.
* `grupo_municipal_exceeds_initiative_iff` / `grupo_freguesia_exceeds_initiative_iff`: forming a
  campaign group (art. 39: 2 % / 4 %) needs more signatures than *proposing* the referendum iff
  E > 250 000 (municipal) / E > 125 000 (freguesia); `grupo_municipal_exceeds_national_iff`: a
  municipal group then also needs more than a *national* campaign group (Lei 15-A art. 41: 5 000).
* `tcReadingA_iff`, `tcReadingA_infeasible_full`, `tcReadingB_fits`: art. 30 n.º 1 ("sessão plenária
  … no prazo de oito dias a contar da data do recebimento do pedido") is infeasible together with
  arts. 28 n.º 9, 29 n.ºs 1–2, 30 n.º 2 if the request is the TC request and each actor uses its full
  time (5 + 1 + 5 + 2 > 8); read as receipt of the memorandum it always fits in art. 26's 25 days
  (`tc_sanation_exceeds_25`: but not when an art. 28 n.º 4 sanation round is needed).
* `sunday_in_window`: the 40–60 day window of art. 33 always contains a Sunday (art. 96 n.º 2).
* `only_163_can_precede_fixing`, `transfer_before_fixing_iff`: of 22 deadlines counted backwards from
  the referendum day, only art. 163 n.º 5 (State funds "até 30 dias antes do início da campanha" =
  42 days before) can fall on or before the day the date is fixed, which happens iff the date is set
  ≤ 42 days ahead; national art. 184 n.º 5 (20 days before campaign) never does (`national_transfer_after_decree`).
* `group_deadlines_safe_iff_A/B`: a campaign group constituted within art. 39's 15 days and registered
  by the CNE within its 15 days is guaranteed to be in time for every group-dependent deadline
  (56 n.º 3 at 27 days before, 56 n.º 4, 76, 120, 120-A, 86, campaign start) only if the referendum is
  ≥ 57 days after convocation (≥ 42 if registration counts from filing); `group_unsafe_in_window`:
  both bounds leave unsafe dates in art. 33's 40–60 window, *assuming* the convocation (art. 38) is
  the date-fixing decision of art. 33 (if it is the art. 34 edital, up to 3 days later, it is worse). National law anchors the
  group deadline on the referendum day (art. 41: 30th day before) and avoids this.
* `locaisR1_mono`, `locaisR2_not_mono`: art. 50 n.º 2 d) read as "one *more* per fraction of 2 500
  above 2 500" is monotone; read as the total number of fractions it drops from 3 to 2 at 2 501.
  (`art50_overlap` merely records that "até 250" / "entre 250 e 1000" share 250 if inclusive.)
* `literal_consignment_overspends`, `national_literal_consignment_overspends`: applying the funding
  formula V + A·E "de acordo com o critério do n.º 2" per freguesia (local art. 163 n.º 4; national
  art. 184 n.º 4, + b per assembly) hands out strictly more than the municipality received whenever
  there are ≥ 2 freguesias and V > 0 — only a proportional reading is coherent.
* `postpone_readingA_iff`, `nullity_repeat_late`, `nullity_readingA_infeasible`: art. 150 n.º 2
  ("até ao 11.º dia subsequente à votação"), counted from the original polling day, is incompatible
  with a calamity postponement beyond day 10 (art. 112 n.º 2 allows 14) and *always* incompatible
  with a nullity repetition (art. 155 n.º 2: second Sunday after the decision ⇒ ≥ 14 days after a
  Sunday vote, + 1 day for the count); counted from the repeated vote it is trivially feasible
  (`readingB_always` is a definitional truth).
  The national law (art. 171 n.º 3: proclamation on the day of the last meeting) has no such cap.
  `nullity_repeat_window`: locally the repetition always falls between R + 14 and R + 21 (tight).
* `day_partition`: campaign (R−12…R−2, art. 45), eve (art. 213, coima) and polling day (art. 177,
  crime) partition the last 13 days; `publication_necessary`: art. 147 n.º 4 makes publication a
  second, independent condition of the art. 219 binding effect.
* `per_question_partition`, `ballot_level_overlap`, `yes_no_le_valid`, `pct_below_100`: arts.
  130–132 are coherent only per question ("no tocante a qualquer das perguntas"): ballot-level nullity
  overlaps validity; per question, yes + no + blank + null = votantes, and the art. 143 d) / 147 d)
  percentages of yes and no (relative to *valid ballots*) can sum to less than 100 %.
* `binding_iff_min`, `no_show_paradox`, `blank_makes_binding`: art. 219 n.º 2 (= national art. 240)
  needs ⌊E/2⌋ + 1 voters; a losing-side voter who turns out converts a non-binding result into a
  binding defeat, and a blank ballot can make a result binding.
* `ratio_outliers_local`, `ratio_outliers_national`: across the 34 + 34 crime frames, the explicit
  "1 month of prison ↔ 10 days of fine" correspondence fails only in local arts. 178 (min 3 months vs
  ≥ 100 days) and 197 (6 months vs 120 days); `ratio_eff_outliers`: with CP's 1-month minimum also
  local 177 n.º 2 / national 199 n.º 2, whose fine *minimum* is 10 × the prison *maximum*; `n217_2_literal_breaks_ratio`: in national art. 217
  n.º 2 only the reading "até 120 dias" fits the pattern, the literal "multa de 120 dias" does not.
* `local_harsher_only_vote_buying`, `local_milder_list`: comparing prison maxima, no law dominates the other: local is harsher
  only for vote buying (art. 187: 2 years vs national art. 209: 1 year), national harsher in 11
  pairs (fine-only frames are not compared there: e.g. 177 n.º 1 vs 199 n.º 1, 50 vs 100 days). `fine_min_inversion_178_200`: local art. 178 has the lower prison but higher fine minimum.
* `propaganda_fine_inversion`: the qualified offence of propaganda *at the polling station* on
  referendum day has a lower minimum fine than propaganda anywhere (local 30 < 50 days, national
  60 < 100) — a 40-day fine (local) / 80-day fine (national) is within the frame of the graver
  offence but not of the simple one (`fineInFrame`, CP art. 47 n.º 1 limits when unstated).
* `attempt_clause_needed_local/national`: arts. 168 / 190 ("a tentativa é sempre punível") are
  needed for every crime except coacção de eleitor (5 years); `agg_fine_exceeds_360_*`: the +⅓
  aggravation (arts. 201 / 223) lifts the fine maximum above CP art. 47's 360 days for 5 / 6 frames.
* `n234_1_empty`, `n234_1_readingA`: national art. 234 n.º 1 (as amended by LO 2/2026) has an empty
  coima frame "de 10000000$00 a 5000000$00"; read as 1 000 000$00 it equals n.º 2 b).
  `only_218_exceeds_rgco_singular`: of the local coimas applicable to natural persons, only art. 218
  (1 000 000$–2 000 000$) exceeds the RGCO ceiling for natural persons (3 740,98 €) — for any
  conversion rate between 200 and 201 escudos per euro — so it rests on RGCO's "se o contrário não
  resultar de lei".

## Deliberately left out
* LO 4/2000 art. 10 is **absent from the DB** (art. 13 n.º 1 refers to "n.º 2 do artigo 10.º"): the
  titular organs of the representative initiative are not formalized.
* Voting-operation details (arts. 66–126 except the dated deadlines), registers, mesa composition,
  public-expense provisions other than art. 163, art. 8 temporal limits (would need election
  calendars), escudo→euro conversion of coimas (treated as escudos; rate is a parameter).
* National arts. 53–56, 227–228 (flagged revoked by Lei 72-A/2015 in the DB) are not used.
-/

namespace Law.Eleicoes.ReferendoLocal

/-! ## 1. Initiative signatures (LO 4/2000 arts. 2, 13, 16) -/

/-- Required signatures ×100.
Source: LO 4/2000 [corpo] art. 13 n.º 1 (vigor 1900-01-01) "por um mínimo de 5000 ou 8% dos cidadãos
eleitores recenseados na respectiva área, consoante o que for menor."
Source: LO 4/2000 [corpo] art. 13 n.º 2 (vigor 1900-01-01) "Nos municípios e freguesias com menos de
3750 cidadãos recenseados, a iniciativa em causa tem de ser proposta por, pelo menos, 300 ou por 20%
do número daqueles cidadãos, consoante o que for menor." -/
def req100 (E : Nat) : Nat :=
  if E < 3750 then (if 20 * E ≤ 30000 then 20 * E else 30000)
  else (if 8 * E ≤ 500000 then 8 * E else 500000)

/-- What n.º 1 alone would require (×100). Source: LO 4/2000 [corpo] art. 13 n.º 1 (vigor 1900-01-01). -/
def reqN1 (E : Nat) : Nat := if 8 * E ≤ 500000 then 8 * E else 500000

/-- `s` signatures satisfy the minimum and the cap.
Source: LO 4/2000 [corpo] art. 13 n.º 3 (vigor 1900-01-01) "A iniciativa proposta não pode ser
subscrita por um número de cidadãos que exceda em 50% o respectivo limite mínimo exigido." -/
def window (E s : Nat) : Prop := req100 E ≤ 100 * s ∧ 200 * s ≤ 3 * req100 E

/-- Decidable form of "some lawful number of signatures exists" (the least admissible number). -/
def feasibleB (E : Nat) : Bool := 200 * ((req100 E + 99) / 100) ≤ 3 * req100 E

/-- Alternative reading of n.º 3: the cap is 150 % of the whole number of signatures required. -/
def windowCeil (E s : Nat) : Prop :=
  req100 E ≤ 100 * s ∧ 2 * s ≤ 3 * ((req100 E + 99) / 100)

theorem windowCeil_nonempty (E : Nat) : ∃ s, windowCeil E s :=
  ⟨(req100 E + 99) / 100, by unfold windowCeil; omega⟩

theorem req100_mono {E E' : Nat} (h : E ≤ E') : req100 E ≤ req100 E' := by
  unfold req100; split <;> split <;> split <;> split <;> omega

theorem req100_lipschitz (E : Nat) : req100 (E + 1) ≤ req100 E + 20 := by
  unfold req100; split <;> split <;> split <;> split <;> omega

theorem req100_le_5000 (E : Nat) : req100 E ≤ 500000 := by
  unfold req100; split <;> split <;> omega

/-- n.º 2 never relieves: for every small unit it is strictly stricter than n.º 1. -/
theorem n2_never_relief (E : Nat) (h0 : 0 < E) (h : E < 3750) : reqN1 E < req100 E := by
  unfold reqN1 req100; rw [if_pos h]; split <;> split <;> omega

theorem feasible_iff (E : Nat) : (∃ s, window E s) ↔ feasibleB E = true := by
  unfold feasibleB window
  constructor
  · rintro ⟨s, h1, h2⟩
    have : (req100 E + 99) / 100 ≤ s := by omega
    simp only [decide_eq_true_eq]; omega
  · intro h
    simp only [decide_eq_true_eq] at h
    exact ⟨(req100 E + 99) / 100, by omega, h⟩

theorem feasibleB_large (E : Nat) (h : 10 ≤ E) : feasibleB E = true := by
  unfold feasibleB req100; simp only [decide_eq_true_eq]
  split <;> split <;> omega

/-- The only electorates with no lawful number of signatures. -/
theorem window_empty_iff (E : Nat) : (¬ ∃ s, window E s) ↔ (E = 1 ∨ E = 2 ∨ E = 3 ∨ E = 6) := by
  rw [feasible_iff]
  by_cases h : 10 ≤ E
  · simp [feasibleB_large E h]; omega
  · have : E < 10 := by omega
    have key : ∀ e < 10, (feasibleB e = false ↔ (e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 6)) := by decide
    simpa using key E this

/-- Plenário threshold. Source: Lei 169/1999 [corpo] art. 21 n.º 1 (vigor 1900-01-01) "Nas
freguesias com 150 eleitores ou menos, a assembleia de freguesia é substituída pelo plenário dos
cidadãos eleitores." Exclusion: LO 4/2000 [corpo] art. 2 n.º 1 (vigor 1900-01-01) "à excepção das
freguesias em que a assembleia seja substituída pelo plenário dos cidadãos eleitores." -/
def plenarioMax : Nat := 150

theorem freguesia_window_ok (E : Nat) (h : plenarioMax < E) : ∃ s, window E s := by
  rw [feasible_iff]; exact feasibleB_large E (by unfold plenarioMax at h; omega)

/-- Source: LO 4/2000 [corpo] art. 16 n.º 1 (vigor 1900-01-01) "a identificação dos mandatários
designados pelos cidadãos subscritores, em número não inferior a 15." -/
def minMandatarios : Nat := 15

/-- Reading "mandatários are among the subscribers": feasible iff E ≥ 50. -/
theorem mandatarios_subscritores_iff (E : Nat) :
    (∃ s, window E s ∧ minMandatarios ≤ s) ↔ 50 ≤ E := by
  unfold window minMandatarios
  constructor
  · rintro ⟨s, ⟨h1, h2⟩, h3⟩
    revert h2; unfold req100; split <;> split <;> omega
  · intro h
    refine ⟨max 15 ((req100 E + 99) / 100), ⟨?_, ?_⟩, by omega⟩ <;>
      (unfold req100; split <;> split <;> omega)

/-! ## 2. Campaign groups (LO 4/2000 art. 39; Lei 15-A/1998 arts. 16, 41) -/

/-- Source: LO 4/2000 [corpo] art. 39 n.º 1 (vigor 1900-01-01) "cidadãos, em número não inferior a 2%
ou 4% dos recenseados na área correspondente à autarquia, no caso, respectivamente, de referendo
municipal ou de freguesia, constituir-se em grupo". (×100) -/
def grupoMun100 (E : Nat) : Nat := 2 * E
/-- Source: LO 4/2000 [corpo] art. 39 n.º 1 (vigor 1900-01-01). (×100) -/
def grupoFreg100 (E : Nat) : Nat := 4 * E
/-- Source: Lei 15-A/1998 [decreto] art. 41 n.º 1 (vigor 2005-09-09) "podem cidadãos eleitores, em
número não inferior a 5000, constituir-se em grupo". (×100) -/
def grupoNac100 : Nat := 500000
/-- Source: Lei 15-A/1998 [decreto] art. 16 (vigor 2016-10-01) "por cidadãos eleitores portugueses, em
número não inferior a 60 000". (×100) -/
def iniciativaNac100 : Nat := 6000000

theorem grupo_municipal_exceeds_initiative_iff (E : Nat) :
    req100 E < grupoMun100 E ↔ 250000 < E := by
  unfold req100 grupoMun100; split <;> split <;> omega

theorem grupo_freguesia_exceeds_initiative_iff (E : Nat) :
    req100 E < grupoFreg100 E ↔ 125000 < E := by
  unfold req100 grupoFreg100; split <;> split <;> omega

theorem grupo_municipal_exceeds_national_iff (E : Nat) :
    grupoNac100 < grupoMun100 E ↔ 250000 < E := by
  unfold grupoNac100 grupoMun100; omega

theorem local_initiative_below_national (E : Nat) : 12 * req100 E ≤ iniciativaNac100 := by
  have := req100_le_5000 E; unfold iniciativaNac100; omega

/-! ## 3. Procedure up to the date (LO 4/2000 arts. 24–33; Lei 15-A/1998 arts. 26–35) -/

/-- Maximal span (days) from the initiative to the referendum day, all actors using their full time.
Source: LO 4/2000 [corpo] art. 24 n.ºs 1, 3, 4 (vigor 1900-01-01) "no prazo de 15 dias … caso esta
tenha origem representativa, ou de 30 dias, caso a origem seja popular"; parecer "no prazo de cinco
dias"; "Os prazos … suspendem-se durante o transcurso do prazo a que se refere o número anterior."
Source: LO 4/2000 [corpo] art. 25 (vigor 1900-01-01) "No prazo de oito dias"; art. 26 "no prazo de 25
dias"; art. 27 n.ºs 1–3 (8 days, 25 days, 5 days); art. 32 ("no prazo de dois dias … nos cinco dias
subsequentes"); art. 33 n.º 1 "no prazo mínimo de 40 dias e no prazo máximo de 60 dias". -/
def maxChain (popular parecer reform : Bool) : Nat :=
  (if popular then 30 else 15) + (if parecer then 5 else 0) + 8 + 25
  + (if reform then (if popular then 5 else 0) + 8 + 25 else 0) + 2 + 5 + 60

/-- Every local referendum takes place within 173 days of the initiative (popular, with parecer and
one reformulation round is the worst case) and never earlier than 40 days after the date is fixed. -/
theorem chain_bound (p q r : Bool) : maxChain p q r ≤ 173 ∧ 115 ≤ maxChain p q r := by
  cases p <;> cases q <;> cases r <;> decide

/-- TC internal steps (days after receipt of the request).
Source: LO 4/2000 [corpo] art. 28 n.º 9 (vigor 1900-01-01) admission "no prazo de cinco dias";
art. 29 n.ºs 1–2 distribution "no prazo de um dia", memorandum "no prazo de cinco dias";
art. 30 n.º 2 "A decisão não deve ser proferida antes de decorridos dois dias sobre a entrega das
cópias do memorando"; art. 30 n.º 1 "sessão plenária a realizar no prazo de oito dias a contar da
data do recebimento do pedido". Reading A: "pedido" = the request to the TC (day 0). -/
def tcReadingA (a d m D : Nat) : Prop := a + d + m + 2 ≤ D ∧ D ≤ 8
/-- Reading B: the 8 days run from the President's receipt of the memorandum copy. -/
def tcReadingB (a d m D : Nat) : Prop := a + d + m + 2 ≤ D ∧ D ≤ a + d + m + 8

theorem tcReadingA_iff (a d m : Nat) : (∃ D, tcReadingA a d m D) ↔ a + d + m ≤ 6 := by
  unfold tcReadingA; constructor
  · rintro ⟨D, h1, h2⟩; omega
  · intro h; exact ⟨8, by omega, by omega⟩

theorem tcReadingA_infeasible_full : ¬ ∃ D, tcReadingA 5 1 5 D := by
  rw [tcReadingA_iff]; omega

/-- Under reading B the decision (plus 5 days for the acórdão, art. 30 n.º 3) always fits in the 25
days of art. 26. -/
theorem tcReadingB_fits (a d m : Nat) (ha : a ≤ 5) (hd : d ≤ 1) (hm : m ≤ 5) :
    ∃ D, tcReadingB a d m D ∧ D + 5 ≤ 25 :=
  ⟨a + d + m + 2, by unfold tcReadingB; omega, by omega⟩

/-- With a sanation round (art. 28 n.º 4: 8 days, then a new admission decision, 5 days) and every
step at its maximum, even reading B with the earliest lawful decision day overruns art. 26's 25 days.
Source: LO 4/2000 [corpo] art. 28 n.º 4 (vigor 1900-01-01) "no prazo de oito dias, sanar a
irregularidade". -/
theorem tc_sanation_exceeds_25 : ∀ D, tcReadingB (5 + 8 + 5) 1 5 D → 25 < D := by
  intro D h; unfold tcReadingB at h; omega

/-- The 40–60 day window always contains a Sunday (day number n: weekday `(n+2) % 7`, Sunday = 6).
Source: LO 4/2000 [corpo] art. 96 n.º 2 (vigor 1900-01-01) "O referendo só pode realizar-se num
domingo ou em dia de feriado nacional, autonómico ou autárquico." -/
theorem sunday_in_window (f : Nat) : ∃ k, 40 ≤ k ∧ k ≤ 60 ∧ (f + k + 2) % 7 = 6 :=
  ⟨40 + (6 + 7 - (f + 42) % 7) % 7, by omega, by omega, by omega⟩

theorem sunday_in_window_date (t : Law.Date) :
    ∃ k, 40 ≤ k ∧ k ≤ 60 ∧ (t.toDays + k + 2) % 7 = 6 := sunday_in_window t.toDays

/-! ## 4. Pre-referendum timetable (days before the referendum day R) -/

structure Deadline where
  art : String
  before : Nat   -- the act must be done by day R − before
  deriving DecidableEq, Repr

/-- Deadlines anchored on the referendum day ("antes do início da campanha" = +12, art. 45).
Source: LO 4/2000 [corpo] art. 45 (vigor 1900-01-01) "O período de campanha inicia-se no 12.º dia
anterior"; art. 67 n.º 1 (vigor 2011-12-01) "Até ao 35.º dia anterior"; art. 69 n.ºs 1–2 (30.º, 28.º);
art. 70 n.º 1 (15.º); art. 71 n.ºs 1–2 (três, dois dias); art. 76 n.º 1 (18.º); art. 78 (vigor
2011-12-01) (cinco dias); art. 79 n.º 3 (três dias); art. 86 n.º 1 (5.º); art. 50 n.º 1 and 53 n.º 1
("até três dias antes do início da campanha"); art. 56 n.ºs 1, 3, 4 (20, 15, 10 dias antes do início
da campanha); art. 120 n.ºs 1–4 (vigor 2010-12-20) (20.º, 17.º, 16.º, 14.º); art. 120-A n.º 3 (16.º);
art. 163 n.º 5 (vigor 1900-01-01) "até 30 dias antes do início da campanha". -/
def preDeadlines : List Deadline :=
  [⟨"45", 12⟩, ⟨"67.1", 35⟩, ⟨"69.1", 30⟩, ⟨"69.2", 28⟩, ⟨"70.1", 15⟩, ⟨"71.1", 3⟩, ⟨"71.2", 2⟩,
   ⟨"76.1", 18⟩, ⟨"78", 5⟩, ⟨"79.3", 3⟩, ⟨"86.1", 5⟩, ⟨"50.1", 15⟩, ⟨"53.1", 15⟩, ⟨"56.1", 32⟩,
   ⟨"56.3", 27⟩, ⟨"56.4", 22⟩, ⟨"120.1", 20⟩, ⟨"120.2", 17⟩, ⟨"120.3", 16⟩, ⟨"120.4", 14⟩,
   ⟨"120-A.3", 16⟩, ⟨"163.5", 42⟩]

theorem only_163_can_precede_fixing :
    (preDeadlines.filter (fun x => 40 ≤ x.before)).map (·.art) = ["163.5"] := by decide

/-- For any date fixed at `f` with the referendum at `R ∈ [f+40, f+60]`, every R-anchored deadline
except 163 n.º 5 falls strictly after `f`; 163 n.º 5 falls on/before `f` iff `R ≤ f + 42`. -/
theorem transfer_before_fixing_iff (f R : Nat) (h : f + 40 ≤ R) :
    (∀ x ∈ preDeadlines, x.art ≠ "163.5" → f < R - x.before) ∧ (R - 42 ≤ f ↔ R ≤ f + 42) := by
  have hall : ∀ x ∈ preDeadlines, x.art ≠ "163.5" → x.before < 40 := by decide
  refine ⟨fun x hx hne => ?_, by omega⟩
  have := hall x hx hne; omega

/-- Source: Lei 15-A/1998 [decreto] art. 184 n.º 5 (vigor 1900-01-01) "transferida para os municípios
até 20 dias antes do início da campanha"; art. 47 (campaign from the 12.º dia anterior); art. 35 n.º 2
(vigor 2005-09-09) "entre o 40.º e o 180.º dia a contar da publicação do decreto". -/
theorem national_transfer_after_decree (p R : Nat) (h : p + 40 ≤ R) : p + 8 ≤ R - (20 + 12) := by
  omega

/-- Deadlines that a campaign group (or party) must meet, in days before R.
Source: LO 4/2000 [corpo] arts. 45, 56 n.ºs 3–4, 76 n.º 1, 86 n.º 1 (vigor 1900-01-01); art. 120
n.ºs 3–4 and 120-A n.º 3 (vigor 2010-12-20). -/
def groupDeadlines : List Nat := [27, 22, 18, 16, 16, 14, 12, 5]

/-- Reading A: the group exists when the CNE registers it (art. 39 n.º 1: constitution within 15 days
of the convocation `c`; n.º 4: CNE "pronunciar-se-á nos 15 dias subsequentes").
Source: LO 4/2000 [corpo] art. 39 n.ºs 1, 4 (vigor 1900-01-01). -/
theorem group_deadlines_safe_iff_A (c R : Nat) :
    (∀ d ∈ groupDeadlines, c + 30 + d ≤ R) ↔ c + 57 ≤ R := by
  simp [groupDeadlines]; omega

/-- Reading B: the group counts from filing (day c + 15); the same bound applies to parties' art. 38
declaration ("Até ao 15.º dia subsequente ao da convocação"). -/
theorem group_deadlines_safe_iff_B (c R : Nat) :
    (∀ d ∈ groupDeadlines, c + 15 + d ≤ R) ↔ c + 42 ≤ R := by
  simp [groupDeadlines]; omega

/-- Both readings leave unsafe dates inside art. 33's 40–60 day window. -/
theorem group_unsafe_in_window (c : Nat) :
    (∃ g, 40 ≤ g ∧ g ≤ 60 ∧ ¬ ∀ d ∈ groupDeadlines, c + 30 + d ≤ c + g) ∧
    (∃ g, 40 ≤ g ∧ g ≤ 60 ∧ ¬ ∀ d ∈ groupDeadlines, c + 15 + d ≤ c + g) :=
  ⟨⟨40, by decide, by decide, by rw [group_deadlines_safe_iff_A]; omega⟩,
   ⟨40, by decide, by decide, by rw [group_deadlines_safe_iff_B]; omega⟩⟩

/-- National: groups by the 30.º dia anterior — always before every local-style group deadline (≤ 27).
Source: Lei 15-A/1998 [decreto] art. 41 n.º 1 (vigor 2005-09-09) "Até ao 30.º dia anterior ao da
realização do referendo". -/
theorem national_group_anchor_safe (R : Nat) : ∀ d ∈ groupDeadlines, R - 30 ≤ R - d := by
  simp [groupDeadlines]; omega

/-! ## 5. Poster locations (art. 50 n.º 2) -/

/-- Reading 1: d) adds one location per (started) fraction of 2 500 above 2 500.
Source: LO 4/2000 [corpo] art. 50 n.º 2 (vigor 1900-01-01) "a) Até 250 eleitores - um; b) Entre 250 e
1000 eleitores - dois; c) Entre 1000 e 2500 eleitores - três; d) Acima de 2500 eleitores, por cada
fracção de 2500 eleitores a mais - um." -/
def locaisR1 (n : Nat) : Nat :=
  if n ≤ 250 then 1 else if n ≤ 1000 then 2 else if n ≤ 2500 then 3
  else 3 + (n - 2500 + 2499) / 2500

/-- Reading 2: d) gives the total, one per fraction of 2 500. -/
def locaisR2 (n : Nat) : Nat :=
  if n ≤ 250 then 1 else if n ≤ 1000 then 2 else if n ≤ 2500 then 3 else (n + 2499) / 2500

theorem locaisR1_mono {n m : Nat} (h : n ≤ m) : locaisR1 n ≤ locaisR1 m := by
  unfold locaisR1; split <;> split <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

theorem locaisR2_not_mono : locaisR2 2501 < locaisR2 2500 := by decide

/-- The literal inclusive reading of a)/b) assigns 250 electors to both. -/
theorem art50_overlap : (250 ≤ 250 ∧ 250 ≤ 250 ∧ 250 ≤ 1000) ∧ locaisR1 250 = 1 := by decide

/-! ## 6. Funding formula (local art. 163; national art. 184) -/

/-- Source: LO 4/2000 [corpo] art. 163 n.º 2 (vigor 1900-01-01) "Montante a transferir = V + A x E". -/
def montante (V A E : Nat) : Nat := V + A * E

/-- Literal art. 163 n.º 4: each freguesia receives the formula on its own electors.
Source: LO 4/2000 [corpo] art. 163 n.º 4 (vigor 1900-01-01) "a verba atribuída é consignada às
freguesias da respectiva área, de acordo com o critério estabelecido no n.º 2." -/
def literalSplit (V A : Nat) (Es : List Nat) : Nat := (Es.map (montante V A)).sum

theorem literalSplit_eq (V A : Nat) (Es : List Nat) :
    literalSplit V A Es = Es.length * V + A * Es.sum := by
  induction Es with
  | nil => simp [literalSplit]
  | cons e es ih =>
    simp only [literalSplit, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    rw [ih]; unfold montante; simp only [Nat.mul_add, Nat.add_mul]; omega

theorem literal_consignment_overspends (V A : Nat) (Es : List Nat) (hV : 0 < V)
    (h2 : 2 ≤ Es.length) : montante V A Es.sum < literalSplit V A Es := by
  rw [literalSplit_eq]; unfold montante
  have : 2 * V ≤ Es.length * V := Nat.mul_le_mul_right V h2
  omega

/-- National: municipality gets V + a·E + b·F; freguesia f gets V + a·E_f + b·S_f (S_f assemblies).
Source: Lei 15-A/1998 [decreto] art. 184 n.ºs 2, 4 (vigor 1900-01-01) "Montante a transferir = V + a x
E + b x F"; "consignada às freguesias da respectiva área segundo critério idêntico … substituindo-se a
referência ao município por referência à freguesia e esta por assembleia de voto, mas os municípios
podem reservar para si até 30% do respectivo montante." -/
def natLiteralSplit (V a b : Nat) (fs : List (Nat × Nat)) : Nat :=
  (fs.map (fun p => V + a * p.1 + b * p.2)).sum

theorem natLiteralSplit_eq (V a b : Nat) (fs : List (Nat × Nat)) :
    natLiteralSplit V a b fs = fs.length * V + a * (fs.map (·.1)).sum + b * (fs.map (·.2)).sum := by
  induction fs with
  | nil => simp [natLiteralSplit]
  | cons p ps ih =>
    simp only [natLiteralSplit, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    rw [ih]; simp only [Nat.mul_add, Nat.add_mul]; omega

/-- Every freguesia has ≥ 1 assembly, so ΣS_f ≥ F; with F ≥ 2 and V > 0 the literal reading hands out
more than 100 % of the municipal amount (while the municipality may keep up to 30 %). -/
theorem national_literal_consignment_overspends (V a b : Nat) (fs : List (Nat × Nat)) (hV : 0 < V)
    (h2 : 2 ≤ fs.length) (hS : fs.length ≤ (fs.map (·.2)).sum) :
    V + a * (fs.map (·.1)).sum + b * fs.length < natLiteralSplit V a b fs := by
  rw [natLiteralSplit_eq]
  have : 2 * V ≤ fs.length * V := Nat.mul_le_mul_right V h2
  have : b * fs.length ≤ b * (fs.map (·.2)).sum := Nat.mul_le_mul_left b hS
  omega

/-! ## 7. After the vote: postponement, nullity, proclamation -/

/-- Reading A of art. 150 n.º 2: the 11 days run from the *original* polling day R; the assembly
meets the day after the postponed vote p (n.º 1).
Source: LO 4/2000 [corpo] art. 150 n.ºs 1–3 (vigor 1900-01-01) "reunir-se-á no dia subsequente à
realização dessa votação"; "A proclamação e a publicação terão lugar até ao 11.º dia subsequente à
votação."; "aplicável em caso de declaração de nulidade de qualquer votação."
Source: LO 4/2000 [corpo] art. 112 n.ºs 1 a), 2 (vigor 2011-12-01) "nova votação no mesmo dia da
semana seguinte"; "adiar a realização da votação até ao 14.º dia subsequente". -/
def readingA (R p : Nat) : Prop := p + 1 ≤ R + 11
/-- Reading B: the 11 days run from the postponed/repeated vote. -/
def readingB (p : Nat) : Prop := p + 1 ≤ p + 11

theorem postpone_readingA_iff (R p : Nat) : readingA R p ↔ p ≤ R + 10 := by
  unfold readingA; omega

theorem postpone_week_ok (R : Nat) : readingA R (R + 7) := by unfold readingA; omega
theorem postpone_calamity_fails (R : Nat) : ¬ readingA R (R + 14) := by unfold readingA; omega

/-- First Sunday strictly after day `d` (weekday `(d+2) % 7`, Sunday = 6). -/
def firstSundayAfter (d : Nat) : Nat := d + 7 - (d + 3) % 7
/-- Source: LO 4/2000 [corpo] art. 155 n.º 2 (vigor 1900-01-01) "as operações correspondentes são
repetidas no segundo domingo posterior à decisão." (= Lei 15-A/1998 art. 176 n.º 2) -/
def secondSundayAfter (d : Nat) : Nat := firstSundayAfter d + 7

theorem firstSundayAfter_spec (d : Nat) :
    d < firstSundayAfter d ∧ firstSundayAfter d ≤ d + 7 ∧ (firstSundayAfter d + 2) % 7 = 6 := by
  unfold firstSundayAfter; omega

/-- If the referendum day R is a Sunday and the TC decides on a later day, the repetition is ≥ 14
days after R. -/
theorem nullity_repeat_late (R d : Nat) (hR : (R + 2) % 7 = 6) (hd : R < d) :
    R + 14 ≤ secondSundayAfter d := by
  unfold secondSundayAfter firstSundayAfter; omega

/-- Hence reading A of art. 150 n.º 2 (via n.º 3) can never be met after a nullity decision. -/
theorem nullity_readingA_infeasible (R d : Nat) (hR : (R + 2) % 7 = 6) (hd : R < d) :
    ¬ readingA R (secondSundayAfter d) := by
  have := nullity_repeat_late R d hR hd; unfold readingA; omega

theorem readingB_always (p : Nat) : readingB p := by unfold readingB; omega

/-- Contencioso: the TC's final decision comes at most 4 days after the results edital.
Source: LO 4/2000 [corpo] art. 145 n.º 1 (vigor 1900-01-01) "A proclamação pelo presidente e a
publicação dos resultados fazem-se até ao 4.º dia posterior ao da votação."; art. 153 "interposto
perante o Tribunal Constitucional no dia seguinte ao da afixação do edital"; art. 154 n.ºs 3–4
"responderem, querendo, no prazo de um dia"; "decide definitivamente em plenário no prazo de dois
dias a contar do termo do prazo previsto no número anterior." (Same in Lei 15-A/1998 [decreto]
arts. 174–175; there art. 169 n.º 1 allows "até ao 12.º dia posterior".) -/
def tcDecisionMax (edital : Nat) : Nat := edital + 1 + 1 + 2

/-- Local: with the edital by R + 4, a nullity repetition falls between R + 14 and R + 21
(national: up to R + 30, since the edital may come at R + 12). -/
theorem nullity_repeat_window (R e d : Nat) (hR : (R + 2) % 7 = 6) (he : e ≤ R + 4)
    (hd1 : R < d) (hd2 : d ≤ tcDecisionMax e) :
    R + 14 ≤ secondSundayAfter d ∧ secondSundayAfter d ≤ R + 21 := by
  unfold tcDecisionMax at hd2; unfold secondSundayAfter firstSundayAfter; omega

theorem nullity_repeat_window_national (R e d : Nat) (he : e ≤ R + 12) (hd2 : d ≤ tcDecisionMax e) :
    secondSundayAfter d ≤ R + 30 := by
  unfold tcDecisionMax at hd2; unfold secondSundayAfter firstSundayAfter; omega

/-! ## 7b. Campaign, eve and polling day -/

/-- Source: LO 4/2000 [corpo] art. 45 (vigor 1900-01-01) "O período de campanha inicia-se no 12.º dia
anterior e finda às 24 horas da antevéspera do dia do referendo." (= Lei 15-A/1998 art. 47) -/
def campaignDay (R t : Nat) : Prop := R - 12 ≤ t ∧ t ≤ R - 2
/-- Source: LO 4/2000 [corpo] art. 213 (vigor 1900-01-01) "Aquele que no dia anterior ao referendo
fizer propaganda por qualquer modo é punido com coima de 10000$00 a 50000$00." -/
def eveDay (R t : Nat) : Prop := t = R - 1
/-- Source: LO 4/2000 [corpo] art. 177 n.º 1 (vigor 1900-01-01) "Quem no dia do referendo fizer
propaganda por qualquer modo é punido com pena de multa não inferior a 50 dias." -/
def pollDay (R t : Nat) : Prop := t = R

/-- The 13 days R−12 … R split exactly into campaign (11 days), the eve (contra-ordenação) and the
polling day (crime): every day is in exactly one class. -/
theorem day_partition (R t : Nat) (hR : 12 ≤ R) (h1 : R - 12 ≤ t) (h2 : t ≤ R) :
    (campaignDay R t ∧ ¬ eveDay R t ∧ ¬ pollDay R t) ∨
    (¬ campaignDay R t ∧ eveDay R t ∧ ¬ pollDay R t) ∨
    (¬ campaignDay R t ∧ ¬ eveDay R t ∧ pollDay R t) := by
  unfold campaignDay eveDay pollDay; omega

/-! ## 8. Ballots, count and binding effect -/

inductive Mark | vazio | sim | nao | dupla | duvida
  deriving DecidableEq, Repr

inductive Ans | yes | no | blank | null
  deriving DecidableEq, Repr

structure Ballot where
  marks : List Mark
  /-- "corte, desenho ou rasura" / "escrita qualquer palavra" (art. 132 n.º 1 c)–d)). -/
  defaced : Bool
  deriving DecidableEq, Repr

/-- Per-question reading.
Source: LO 4/2000 [corpo] art. 132 n.º 1 (vigor 1900-01-01) "Considera-se voto nulo, no tocante a
qualquer das perguntas, o correspondente ao boletim: a) No qual tenha sido assinalado mais de um
quadrado correspondente à mesma pergunta; b) No qual haja dúvidas quanto ao quadrado assinalado;
c) … corte, desenho ou rasura; d) … escrita qualquer palavra." -/
def answer (b : Ballot) (q : Nat) : Ans :=
  if b.defaced then .null else
  match b.marks[q]? with
  | some .sim => .yes
  | some .nao => .no
  | some .vazio => .blank
  | none => .blank
  | some .dupla => .null
  | some .duvida => .null

/-- Source: LO 4/2000 [corpo] art. 130 (vigor 1900-01-01) "consideram-se válidos os votos em que o
leitor haja assinalado correctamente as respostas a uma ou mais das questões formuladas." -/
def valid130 (b : Ballot) : Bool := !b.defaced && b.marks.any (fun m => m == .sim || m == .nao)

/-- Ballot-level reading of art. 132 (any defect anywhere nullifies the ballot). -/
def null132Ballot (b : Ballot) : Bool := b.defaced || b.marks.any (fun m => m == .dupla || m == .duvida)

theorem ballot_level_overlap : ∃ b, valid130 b = true ∧ null132Ballot b = true :=
  ⟨⟨[.sim, .dupla], false⟩, by decide, by decide⟩

def cnt (a : Ans) (q : Nat) (bs : List Ballot) : Nat := (bs.filter (fun b => answer b q == a)).length

/-- Per question, yes + no + blank + null = number of voters (art. 143 n.º 1 b)–e)). -/
theorem per_question_partition (q : Nat) (bs : List Ballot) :
    cnt .yes q bs + cnt .no q bs + cnt .blank q bs + cnt .null q bs = bs.length := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [cnt, List.filter_cons, List.length_cons] at ih ⊢
    cases answer b q <;> simp <;> omega

theorem answer_yes_valid (b : Ballot) (q : Nat) (h : answer b q = .yes ∨ answer b q = .no) :
    valid130 b = true := by
  unfold answer at h; unfold valid130
  cases hd : b.defaced <;> simp only [hd] at h
  · simp only [Bool.not_false, Bool.true_and, List.any_eq_true]
    cases hm : b.marks[q]? with
    | none => simp [hm] at h
    | some m =>
      have hmem := List.mem_of_getElem? hm
      cases m <;> simp [hm] at h
      · exact ⟨_, hmem, by decide⟩
      · exact ⟨_, hmem, by decide⟩
  · simp at h

def validCount (bs : List Ballot) : Nat := (bs.filter valid130).length

/-- Art. 143 n.º 1 d): yes and no answers to a question never exceed the valid ballots. -/
theorem yes_no_le_valid (q : Nat) (bs : List Ballot) :
    cnt .yes q bs + cnt .no q bs ≤ validCount bs := by
  induction bs with
  | nil => simp [cnt, validCount]
  | cons b bs ih =>
    simp only [cnt, validCount, List.filter_cons] at ih ⊢
    cases h : answer b q
    · have := answer_yes_valid b q (Or.inl h); simp [this]; omega
    · have := answer_yes_valid b q (Or.inr h); simp [this]; omega
    · rw [if_neg (by decide), if_neg (by decide)]; split <;> (try simp only [List.length_cons]) <;> omega
    · rw [if_neg (by decide), if_neg (by decide)]; split <;> (try simp only [List.length_cons]) <;> omega

/-- Percentages of yes + no (relative to valid ballots) for question 2 below 100 %. -/
theorem pct_below_100 :
    let bs := [⟨[.sim, .vazio], false⟩, ⟨[.nao, .sim], false⟩]
    cnt .yes 1 bs + cnt .no 1 bs < validCount bs := by decide

/-- Source: LO 4/2000 [corpo] art. 219 n.º 2 (vigor 1900-01-01) "A vinculação referida no número
anterior depende de o mínimo de votantes ser superior a metade dos eleitores inscritos no
recenseamento." Same rule: Lei 15-A/1998 [decreto] art. 240 (vigor 1900-01-01) "quando o número de
votantes for superior a metade dos eleitores inscritos". -/
def binding (E V : Nat) : Prop := E < 2 * V

instance (E V : Nat) : Decidable (binding E V) := inferInstanceAs (Decidable (E < 2 * V))

theorem binding_iff_min (E V : Nat) : binding E V ↔ E / 2 + 1 ≤ V := by unfold binding; omega

theorem binding_mono {E V V' : Nat} (h : V ≤ V') (hb : binding E V) : binding E V' := by
  unfold binding at *; omega

inductive Result | bindingYes | bindingNo | bindingNone | nonBinding
  deriving DecidableEq, Repr

/-- Y yes, N no, O other ballots (blank/null) — all are "votantes". -/
def result (E Y N O : Nat) : Result :=
  if E < 2 * (Y + N + O) then (if N < Y then .bindingYes else if Y < N then .bindingNo else .bindingNone)
  else .nonBinding

/-- No-show paradox: at the threshold, a yes-voter who turns out turns a non-binding result into a
binding "no". -/
theorem no_show_paradox (E Y N O : Nat) (hE : E + 1 = 2 * (Y + 1 + N + O)) (hYN : Y + 1 < N) :
    result E (Y + 1) N O = .bindingNo ∧ result E Y N O = .nonBinding := by
  unfold result; constructor
  · rw [if_pos (by omega), if_neg (by omega), if_pos (by omega)]
  · rw [if_neg (by omega)]

theorem blank_makes_binding (E Y N O : Nat) (hE : E = 2 * (Y + N + O)) (h : N < Y) :
    result E Y N O = .nonBinding ∧ result E Y N (O + 1) = .bindingYes := by
  unfold result; constructor
  · rw [if_neg (by omega)]
  · rw [if_pos (by omega), if_pos h]

/-! ## 7c. Effects (arts. 147 n.º 4, 219–223; national arts. 240–241) -/

/-- Source: LO 4/2000 [corpo] art. 147 n.º 4 (vigor 1900-01-01) "A não publicação nos termos do número
anterior implica ineficácia jurídica do referendo." With art. 219 n.º 2, the result binds iff both. -/
def bindsLocal (E V : Nat) (published : Bool) : Prop := binding E V ∧ published = true

/-- Source: LO 4/2000 [corpo] art. 221 (vigor 1900-01-01) "aprovará o acto de sentido correspondente,
no prazo de 60 dias"; Lei 15-A/1998 [decreto] art. 241 (vigor 1900-01-01) "em prazo não superior,
respectivamente, a 90 ou a 60 dias". -/
def actDeadlineLocal : Nat := 60
def actDeadlineAR : Nat := 90
def actDeadlineGov : Nat := 60

/-- A local result with full turnout still has no effect without publication; publication alone never
suffices. -/
theorem publication_necessary (E : Nat) :
    ¬ bindsLocal E E false ∧ ¬ bindsLocal (2 * E) E true := by
  unfold bindsLocal binding; simp

/-! ## 9. Crime frames (local arts. 168–201; national arts. 190–223) -/

/-- General part re-stated. Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15) "A pena de
prisão tem, em regra, a duração mínima de 1 mês"; art. 47 n.º 1 (vigor 2007-09-15) "o limite mínimo
de 10 dias e o máximo de 360"; art. 23 n.º 1 (vigor 1900-01-01) "Salvo disposição em contrário, a
tentativa só é punível se ao crime consumado respectivo corresponder pena superior a 3 anos de
prisão." -/
def cpFineMax : Nat := 360
def cpAttemptMonths : Nat := 36

/-- A frame as written: prison months (`pmax = 0`: no prison), fine days (`0` = not stated). -/
structure Frame where
  art : String
  pmin : Nat
  pmax : Nat
  fine : Bool
  fmin : Nat
  fmax : Nat
  deriving DecidableEq, Repr

def pf (a : String) (p f : Nat) : Frame := ⟨a, 0, p, true, 0, f⟩

/-- Local frames. Source: LO 4/2000 [corpo] arts. 172–200 (vigor 1900-01-01), e.g. art. 172 "pena de
prisão até 2 anos ou pena de multa até 240 dias"; art. 176 "pena de prisão de 6 meses a 3 anos ou
pena de multa de 60 a 360 dias"; art. 177 n.º 1 "pena de multa não inferior a 50 dias", n.º 2 "pena de
prisão até 3 meses ou pena de multa não inferior a 30 dias"; art. 178 "pena de prisão de 3 meses a 2
anos ou pena de multa não inferior a 100 dias"; art. 185 "pena de prisão até 5 anos"; art. 197 "pena
de prisão até 6 meses ou pena de multa até 120 dias". -/
def localFrames : List Frame :=
  [pf "172" 24 240, pf "173" 12 120, pf "174.1" 12 120, pf "174.2" 24 240, pf "175" 6 60,
   ⟨"176", 6, 36, true, 60, 360⟩, ⟨"177.1", 0, 0, true, 50, 0⟩, ⟨"177.2", 0, 3, true, 30, 0⟩,
   ⟨"178", 3, 24, true, 100, 0⟩, pf "179" 24 240, pf "180.a" 12 120, ⟨"180.b", 0, 0, true, 0, 60⟩,
   ⟨"180.c", 0, 0, true, 0, 60⟩, pf "181" 24 240, pf "182" 12 120, pf "183" 24 240,
   pf "184" 24 240, ⟨"185", 0, 60, false, 0, 0⟩, pf "186" 24 240, pf "187" 24 240, pf "188" 6 60,
   pf "189" 6 60, pf "190" 12 120, pf "191" 36 360, pf "192" 24 240, pf "193" 6 60,
   pf "194" 12 120, pf "195.1" 24 240, pf "195.2" 12 120, pf "196" 6 60, pf "197" 6 120,
   pf "198" 24 240, pf "199" 12 120, pf "200" 24 240]

/-- National frames, aligned with `localFrames` (202 b/c swapped; 221/222 swapped).
Source: Lei 15-A/1998 [decreto] arts. 194–222 (vigor 1900-01-01), e.g. art. 197 n.º 1 "pena de
prisão até um ano ou pena de multa até 120 dias"; art. 199 n.º 1 "multa não inferior a 100 dias",
n.º 2 "prisão até seis meses ou pena de multa não inferior a 60 dias"; art. 200 "prisão de seis meses
a três anos ou pena de multa não inferior a 60 dias"; art. 209 n.º 1 "pena de prisão até um ano ou com
pena de multa até 120 dias"; art. 217 n.º 1 "prisão até três anos ou com pena de multa", n.º 2
"prisão até um ano ou com pena de multa de 120 dias" (read here as "até 120 dias"). -/
def nationalFrames : List Frame :=
  [pf "194" 24 240, pf "195" 12 120, pf "196.1" 12 120, pf "196.2" 24 240, pf "197" 12 120,
   ⟨"198", 6, 36, true, 60, 360⟩, ⟨"199.1", 0, 0, true, 100, 0⟩, ⟨"199.2", 0, 6, true, 60, 0⟩,
   ⟨"200", 6, 36, true, 60, 0⟩, pf "201" 24 240, pf "202.a" 12 120, ⟨"202.c", 0, 0, true, 0, 60⟩,
   ⟨"202.b", 0, 0, true, 0, 60⟩, pf "203" 24 240, pf "204" 12 120, pf "205" 24 240,
   pf "206" 24 240, ⟨"207", 0, 60, false, 0, 0⟩, pf "208" 24 240, pf "209" 12 120, pf "210" 12 120,
   pf "211" 12 120, pf "212" 12 120, pf "213" 36 360, pf "214" 24 240, pf "215" 12 120,
   pf "216" 24 240, ⟨"217.1", 0, 36, true, 0, 0⟩, pf "217.2" 12 120, pf "218" 12 120,
   pf "219" 12 120, pf "220" 24 240, pf "222" 24 240, pf "221" 24 240]

/-- Literal reading of national art. 217 n.º 2: a fixed fine of exactly 120 days. -/
def n217_2_literal : Frame := ⟨"217.2", 0, 12, true, 120, 120⟩

/-- Effective prison minimum (CP art. 41 n.º 1) when not stated. -/
def effPmin (f : Frame) : Nat := if f.pmax = 0 then 0 else max 1 f.pmin

/-- "1 month ↔ 10 days" between explicitly stated limits. -/
def ratioOk (f : Frame) : Bool :=
  (f.fmin == 0 || f.pmin == 0 || f.fmin == 10 * f.pmin) && (f.pmax == 0 || f.fmax == 0 || f.fmax == 10 * f.pmax)

/-- Same, but an unstated prison minimum is CP art. 41 n.º 1's 1 month. -/
def ratioOkEff (f : Frame) : Bool :=
  (f.fmin == 0 || f.pmax == 0 || f.fmin == 10 * effPmin f) && (f.pmax == 0 || f.fmax == 0 || f.fmax == 10 * f.pmax)

theorem ratio_outliers_local :
    (localFrames.filter (fun f => !ratioOk f)).map (·.art) = ["178", "197"] := by decide

theorem ratio_outliers_national :
    (nationalFrames.filter (fun f => !ratioOk f)).map (·.art) = [] := by decide

/-- With the general 1-month minimum, the frames "prisão até k meses ou multa não inferior a 10·k
dias" (local 177 n.º 2, national 199 n.º 2) also break it: their fine *minimum* mirrors the prison
*maximum*. -/
theorem ratio_eff_outliers :
    (localFrames.filter (fun f => !ratioOkEff f)).map (·.art) = ["177.2", "178", "197"] ∧
    (nationalFrames.filter (fun f => !ratioOkEff f)).map (·.art) = ["199.2"] ∧
    (localFrames.filter (fun f => f.fmin != 0 && f.fmin == 10 * f.pmax)).map (·.art) = ["177.2"] ∧
    (nationalFrames.filter (fun f => f.fmin != 0 && f.fmin == 10 * f.pmax)).map (·.art) = ["199.2"] := by
  decide

/-- National 217 n.º 2: the "até 120 dias" reading fits the pattern, the literal fixed 120 does not. -/
theorem n217_2_literal_breaks_ratio :
    ratioOkEff n217_2_literal = false ∧
    (nationalFrames.find? (·.art = "217.2")).map ratioOkEff = some true := by decide

theorem frames_aligned : localFrames.length = 34 ∧ nationalFrames.length = 34 := by decide

def pairs : List (Frame × Frame) := localFrames.zip nationalFrames

/-- Comparison by prison maximum only (fine-only frames have `pmax = 0` on both sides). -/
theorem local_harsher_only_vote_buying :
    (pairs.filter (fun p => p.2.pmax < p.1.pmax)).map (fun p => (p.1.art, p.2.art)) = [("187", "209")] := by
  decide

theorem local_milder_list :
    (pairs.filter (fun p => p.1.pmax < p.2.pmax)).map (fun p => (p.1.art, p.2.art)) =
      [("175", "197"), ("177.2", "199.2"), ("178", "200"), ("188", "210"), ("189", "211"),
       ("193", "215"), ("194", "216"), ("195.1", "217.1"), ("196", "218"), ("197", "219"),
       ("199", "222")] := by decide

/-- Local 178: milder prison (3 m–2 y vs 6 m–3 y) but higher fine minimum (100 vs 60 days). -/
theorem fine_min_inversion_178_200 :
    ∃ p ∈ pairs, p.1.art = "178" ∧ p.1.pmax < p.2.pmax ∧ p.1.pmin < p.2.pmin ∧ p.2.fmin < p.1.fmin := by
  decide

/-- Propaganda at the polling station (graver) admits fines the simple offence does not.
Source: LO 4/2000 [corpo] art. 177 n.ºs 1–2; Lei 15-A/1998 [decreto] art. 199 n.ºs 1–2 (vigor 1900-01-01). -/
def fineInFrame (f : Frame) (d : Nat) : Bool :=
  f.fine && (if f.fmin = 0 then 10 else f.fmin) ≤ d && d ≤ (if f.fmax = 0 then cpFineMax else f.fmax)

def fineOk (fs : List Frame) (a : String) (d : Nat) : Bool := fs.any (fun f => f.art == a && fineInFrame f d)

/-- For every d: d days of fine fit the graver frame but not the simple one iff 30 ≤ d < 50 (local) /
60 ≤ d < 100 (national); the simple frame's minimum is strictly higher. -/
theorem propaganda_fine_inversion (d : Nat) :
    (fineOk localFrames "177.2" d && !fineOk localFrames "177.1" d) = (30 ≤ d && d < 50) ∧
    (fineOk nationalFrames "199.2" d && !fineOk nationalFrames "199.1" d) = (60 ≤ d && d < 100) := by
  simp only [fineOk, localFrames, nationalFrames, pf, List.any_cons, List.any_nil, fineInFrame,
    cpFineMax]
  constructor <;> (cases h1 : decide (30 ≤ d) <;> cases h2 : decide (d < 50) <;>
    cases h3 : decide (60 ≤ d) <;> cases h4 : decide (d < 100) <;> cases h5 : decide (d ≤ 360) <;>
    simp_all <;> omega)

/-- Source: LO 4/2000 [corpo] art. 168 (vigor 1900-01-01) "A tentativa é sempre punível."; Lei
15-A/1998 [decreto] art. 190 (vigor 1900-01-01) "A tentativa é sempre punida." Without them (CP art.
23 n.º 1) attempt would be punishable only for: -/
theorem attempt_clause_needed_local :
    (localFrames.filter (fun f => cpAttemptMonths < f.pmax)).map (·.art) = ["185"] := by decide

theorem attempt_clause_needed_national :
    (nationalFrames.filter (fun f => cpAttemptMonths < f.pmax)).map (·.art) = ["207"] := by decide

/-- Aggravated (+⅓) fine maximum, with CP art. 47 n.º 1's 360 when unstated.
Source: LO 4/2000 [corpo] art. 201 (vigor 1900-01-01) "As penas previstas nos artigos desta secção são
agravadas de um terço nos seus limites mínimo e máximo nos casos previstos no artigo 167.º";
Lei 15-A/1998 [decreto] art. 223 (vigor 1900-01-01) (same "agravadas de um terço"). -/
def aggFmax3 (f : Frame) : Nat := if f.fine then 4 * (if f.fmax = 0 then cpFineMax else f.fmax) else 0

theorem agg_fine_exceeds_360_local :
    (localFrames.filter (fun f => 3 * cpFineMax < aggFmax3 f)).map (·.art) =
      ["176", "177.1", "177.2", "178", "191"] := by decide

theorem agg_fine_exceeds_360_national :
    (nationalFrames.filter (fun f => 3 * cpFineMax < aggFmax3 f)).map (·.art) =
      ["198", "199.1", "199.2", "200", "213", "217.1"] := by decide

/-! ## 10. Coimas (escudos) -/

structure Coima where
  art : String
  lo : Nat
  hi : Nat
  singular : Bool   -- may be imposed on a natural person
  deriving DecidableEq, Repr

/-- Source: LO 4/2000 [corpo] arts. 204–218 (vigor 1900-01-01), e.g. art. 218 "O presidente do órgão
deliberativo autárquico que não dê conhecimento … é punido com coima de 1000000$00 a 2000000$00";
art. 217 "coima de 5000$00 a 10000$00". (Art. 214: amount received, ≥ 100000$00, no maximum.) -/
def localCoimas : List Coima :=
  [⟨"204", 100000, 500000, true⟩, ⟨"205", 10000, 100000, true⟩, ⟨"206", 1000000, 3000000, false⟩,
   ⟨"207", 200000, 2000000, false⟩, ⟨"208", 20000, 100000, true⟩, ⟨"209", 10000, 200000, true⟩,
   ⟨"210", 10000, 50000, true⟩, ⟨"211", 10000, 50000, true⟩, ⟨"212", 200000, 500000, true⟩,
   ⟨"213", 10000, 50000, true⟩, ⟨"215", 100000, 1000000, false⟩, ⟨"216", 1000000, 2000000, false⟩,
   ⟨"217", 5000, 10000, true⟩, ⟨"218", 1000000, 2000000, true⟩]

/-- Source: Lei 15-A/1998 [decreto] arts. 225–239 (vigor 1900-01-01; art. 234 vigor 2026-07-24:
n.º 1 "coima de 10000000$00 a 5000000$00"; n.º 2 a) "100000$00 a 2500000$00", b) "1000000$00 a
5000000$00"). Arts. 227–228 omitted (revoked by Lei 72-A/2015 per the DB notes). -/
def nationalCoimas : List Coima :=
  [⟨"225", 100000, 500000, true⟩, ⟨"226", 10000, 100000, true⟩, ⟨"229", 20000, 100000, true⟩,
   ⟨"230", 10000, 200000, true⟩, ⟨"231", 10000, 50000, true⟩, ⟨"232", 10000, 50000, true⟩,
   ⟨"233", 200000, 500000, false⟩, ⟨"234.1", 10000000, 5000000, false⟩,
   ⟨"234.2.a", 100000, 2500000, false⟩, ⟨"234.2.b", 1000000, 5000000, false⟩,
   ⟨"235", 200000, 500000, true⟩, ⟨"236", 10000, 50000, true⟩, ⟨"238", 100000, 1000000, false⟩,
   ⟨"239", 1000000, 2000000, false⟩]

theorem n234_1_empty : (nationalCoimas.filter (fun c => c.hi < c.lo)).map (·.art) = ["234.1"] ∧
    ¬ ∃ x : Nat, 10000000 ≤ x ∧ x ≤ 5000000 := by
  refine ⟨by decide, ?_⟩; rintro ⟨x, h1, h2⟩; omega

theorem local_coimas_nonempty : localCoimas.all (fun c => c.lo ≤ c.hi) = true := by decide

/-- Reading A of 234 n.º 1 (1 000 000$00) coincides with n.º 2 b). -/
theorem n234_1_readingA :
    (nationalCoimas.find? (·.art = "234.2.b")).map (fun c => (c.lo, c.hi)) = some (1000000, 5000000) := by
  decide

/-- RGCO ceiling for natural persons, in cents. Source: DL 433/1982 [corpo] art. 17 n.º 1 (vigor
2002-01-01) "Se o contrário não resultar de lei, o montante mínimo da coima aplicável às pessoas
singulares é de (euro) 3,74 e o máximo de (euro) 3740,98." -/
def rgcoSingularMaxCents : Nat := 374098

/-- For every escudo/euro rate `ρ/1000` between 200 and 201 (official: 200,482), x escudos =
x·100000/ρ cents. Only local art. 218 exceeds the natural-person ceiling (already at its minimum). -/
theorem only_218_exceeds_rgco_singular (ρ : Nat) (h1 : 200000 ≤ ρ) (h2 : ρ ≤ 201000) :
    (∀ c ∈ localCoimas, c.singular = true → c.art ≠ "218" → c.hi * 100000 ≤ rgcoSingularMaxCents * ρ) ∧
    rgcoSingularMaxCents * ρ < 1000000 * 100000 := by
  have hall : ∀ c ∈ localCoimas, c.singular = true → c.art ≠ "218" → c.hi ≤ 500000 := by decide
  refine ⟨fun c hc hs hne => ?_, by unfold rgcoSingularMaxCents; omega⟩
  have := hall c hc hs hne; unfold rgcoSingularMaxCents; omega

end Law.Eleicoes.ReferendoLocal
