import Law.Common

/-!
# Lei Geral do Trabalho em Funções Públicas (LTFP) vs Código do Trabalho

## What is formalized (text read from `data/dre.sqlite3`; `Lei 35/2014 [anexo]` = LTFP, `Lei 7/2009 [anexo]` = CT)
* Probation (período experimental): LTFP arts. 49.º n.ºs 1–3, 50.º n.º 1, 51.º n.ºs 1–2;
  CT arts. 111.º n.º 3, 112.º n.ºs 1–2, 7, 113.º n.º 1.
* Fixed-term contracts: LTFP arts. 59.º n.º 1, 60.º n.ºs 1, 3, 61.º n.º 1, 62.º n.º 2, 66.º n.º 1,
  293.º n.º 1, 294.º n.º 1; CT arts. 143.º n.º 1, 148.º n.º 1, 149.º n.ºs 2, 4, 344.º n.º 1, 345.º n.º 1.
* Working time: LTFP arts. 105.º n.º 1, 109.º n.º 1, 111.º n.ºs 2 b)–d), 3–5, 112.º n.º 2, 114.º n.ºs 1, 2,
  4, 114.º-A n.ºs 1, 3, 116.º n.º 1, 118.º n.º 4, 119.º n.º 2 c)–d), 3, 123.º n.º 1, 126.º n.ºs 2, 4,
  127.º n.º 1; CT arts. 203.º n.º 1, 211.º n.º 1 (applied to LTFP workers through LTFP art. 101.º).
* Overtime: LTFP arts. 120.º n.ºs 2–4, 155.º n.ºs 1, 3, 162.º n.ºs 1–2, 163.º n.º 1; CT arts. 228.º n.ºs 1–2,
  268.º n.ºs 1–2.
* Night / shift supplements: LTFP arts. 160.º n.º 1, 161.º n.ºs 2, 4.
* Discipline: LTFP arts. 176.º n.º 5, 178.º n.ºs 1–3, 5, 180.º n.º 1, 181.º n.ºs 2, 4, 182.º n.º 2, 191.º n.º 3,
  192.º n.º 2, 193.º, 194.º n.º 4, 205.º n.º 1, 211.º n.º 1, 213.º n.º 2, 214.º n.ºs 1, 2, 4, 218.º n.º 8,
  219.º n.ºs 1–4, 220.º n.ºs 2–4, 222.º n.º 2, 223.º, 225.º n.º 2, 232.º n.º 5, 233.º n.º 5, 234.º n.º 1,
  240.º n.º 3; CT arts. 328.º n.ºs 3–4, 329.º n.ºs 1–3.
* Termination: LTFP arts. 296.º n.ºs 2, 4, 304.º n.ºs 1–2, 305.º n.º 1, 306.º n.º 1; CT art. 400.º n.ºs 1–3.
* Other deadlines: LTFP arts. 43.º n.º 1, 97.º n.ºs 1–3.
* Union time: LTFP arts. 345.º n.ºs 1–3, 5–6, 346.º n.º 2; CT art. 468.º n.ºs 1–2, 5.

Units: days, months, hours or minutes as `Nat` (stated per definition); supplements in milli-percent
(1 % = 1000), so an hour paid at 125 % weighs `125000`. Money (base pay `Rb`, RMMG) is a parameter.

## FINDINGS
* `ct_probation_termo_overlap`, `ltfp_probation_termo_functional`, `probation_termo_agree_off6`:
  CT 112.º n.º 2 a)/b) overlap for a termo incerto expected to last exactly six months (30 or 15 days);
  LTFP 49.º n.º 2 rewrote the same rule as a clean partition ("superior" / "não … superior"), and the two
  agree everywhere else. `ltfp_probation_certo_incerto_split`: under LTFP a 6-month termo certo gets 30
  days but a termo incerto expected to last 6 months gets 15.
* `probation_training_floor`: under 50.º n.º 1 (= CT 113.º n.º 1) at least ⌈P/2⌉ days of the probation
  must be actual (non-training) work. The LTFP wording ("desde que não excedam metade") also admits an
  all-or-nothing reading, unlike CT's "na parte em que"; the floor holds under both readings
  (`probation_training_floor_cliff`), but saturation (`probation_training_saturates`) is CT's capped reading.
* `termo_ct_not_ltfp_iff`: a fixed-term renewal chain admissible under CT (148.º/149.º) fails the LTFP
  (60.º–62.º) **exactly** when it has 3 renewals, or 2 renewals of an initial term under 6 months.
  `termo_ltfp_not_ct_iff`: an LTFP-admissible chain fails CT exactly when it exceeds 24 months or its
  renewals add up to more than the initial term. `ltfp_short_total_lt12`: an LTFP contract that
  starts under 6 months can never reach 12 months (total ≤ 2 × initial), while
  `ltfp_reach36` shows 36 months is reachable from a 6-month start (CT needs a 12-month start to reach
  its 24: `ct_total_le_twice_initial`).
* `ltfp_denuncia_conflict`, `ct_certo_no_60`: LTFP 304.º n.º 1 (60 days if > 2 years of seniority) and
  n.º 2 (30 days for fixed-term) both literally apply whenever a termo certo worker with more than 24 months
  of seniority in that contract resigns (possible for admissible chains of 25–36 months); n.º 2 is
  naturally read as lex specialis, so this is an overlap of wording rather than an unresolvable conflict.
  In CT a termo certo can never reach the 60-day branch of 400.º n.º 1, so **for termo certo** the overlap
  is LTFP-specific (created by the 3-year cap of 60.º n.º 1). For termo incerto it exists in both codes
  (`ct_incerto_overlap`: CT 148.º n.º 5 allows 4 years).
* `ltfp_workday_ot_within_48`, `ct_workday_ot_can_break_48`: with the 35 h week of 105.º, overtime at
  the daily limit (2 h on 5 days) never breaks the 48-hour average of CT 211.º; with CT's 40 h it does.
  `ct_period_ot_lt150`, `ltfp_150_in_one_period`: in CT the 48 h average caps overtime in a reference
  period of ≤ 17 whole weeks (the default four-month period of 211.º n.º 1; an IRCT may stretch it to 12
  months, where this bound disappears) at 136 h < 150 h, while under LTFP all 150 h fit in 15 weeks of 2 h days.
* `cap60_iff_weighted`, `cap60_never_binds_52h`, `cap60_breaks_53h`: (monthly reading of 120.º n.º 3,
  hourly pay by 155.º with N = 35) the "60 % of base pay" ceiling is a ceiling of 91 weighted hours,
  independent of pay: 52 working-day hours at the top rate (175 %) reach it exactly, 53 exceed it.
  `cap163_safe_36h`, `cap163_not_redundant`: the 1/3 ceiling of 163.º n.º 1 for nomeados is never hit by
  ≤ 36 low-tier hours but **is** hit by a month of 2 h/day on 23 working days that respects every
  limit of 120.º n.º 2 — so 163.º is a genuine extra restriction. `cap163_dominates_60`: for nomeados the
  120.º n.º 3 escape is always capped by 163.º.
* `turno_monotone`, `turno_not_strict`: the overlapping ranges of 161.º n.º 2 force any admissible choice
  to be weakly monotone in the regime (permanente ≥ prolongado ≥ semanal) but allow ties (22 %, 20 %).
  `turno_beats_night`, `turno_floor_60pct`: since the shift supplement "inclui o que fosse devido por
  trabalho noturno" (161.º n.º 4), every admissible fixing of every regime beats the 25 % night premium
  of 160.º whenever ≤ 60 % of the hours are night hours; 60 % is tight at the 15 % floor.
* `single_break_max_10h`, `ltfp_single_break_rest_ok`: under LTFP 109.º n.º 1 (no 6-hour exception for
  days over 10 h as in CT 213.º n.º 1; the altered intervals of 109.º n.ºs 2–3, which tolerate up to 6
  consecutive hours, are not modelled) a day with one interval has at most 10 h of work — exactly the cap of 111.º n.º 2 c) for flexible
  hours — and such a day repeated at a fixed start always leaves ≥ 11 h of rest (123.º n.º 1).
  `rigido_a_ok`, `rigido_b_week35`: the default rigid schedules of 112.º n.º 2 respect 105.º and 109.º
  (b: 6,5 h × 5 + 2,5 h on Saturday = 35 h). `jornada_continua_needs_break`: a jornada contínua (reduction
  ≤ 1 h of a 7 h day) is impossible without its single ≤ 30-minute break, and with it work is ≥ 5,5 h
  (reading 114.º n.º 4's "trabalho seguido" as interrupted by the break, although n.º 1 counts the break
  as working time "para todos os efeitos").
* `flex_falta_cliff`: 111.º n.º 3 turns a 1-minute weekly debit into a whole falta (7 h, 111.º n.º 5);
  `flex_faltas_bounds`: faltas = ⌈debit / 7 h⌉.
* `meia_jornada_hourly`: 114.º-A pays 60 % for 50 % of the time — 6/5 of the full-time hourly rate.
* `prescricao_readingB_redundant`, `prescricao_max_A`: if the one-year prescription of the infraction
  (178.º n.º 1) were also a deadline for the final decision, the 18-month procedure prescription of
  n.º 5 could never bind (even with the 6-month suspension of n.º 3), so the coherent reading is that
  the year only limits instauração; the latest final notification is then 36 months after the facts
  (24 in CT 329.º, where the same redundancy argument applies: `ct_prescricao_readingB_redundant`).
  These bounds ignore the penal-law prescription of 178.º n.º 1 (infraction that is also a crime), the
  judicial suspension of n.º 6 and the 176.º n.º 5 suspension after cessation of the vínculo.
* `procedure_total_le`: all bounded phases of the common disciplinary procedure (205.º–222.º, with every
  statutory extension except the open-ended ones) add up to ≤ 297 days, far below 18 months; only the
  "excecional complexidade" extension of 205.º n.º 1 or new diligences (220.º n.º 1) can make 178.º n.º 5
  bite (the bound is < 540 days). `recurso_after_efeitos`: the 225.º n.º 2 appeal window always ends after
  the 223.º effect date (14 / 5 days), so a last-day appeal suspends (225.º n.º 4) a sanction already in
  effect. `averiguacoes_fit`: 233.º n.º 5 + 234.º n.º 1 (30 days) fit in the 3-month prescription of 232.º n.º 5.
* `multa_lt_suspensao`: every admissible LTFP fine (≤ 6 daily base pays) costs less than
  every admissible suspension (≥ 20 days without pay, 182.º n.º 2); one LTFP suspension can equal the
  whole annual CT suspension allowance (`ct_year_le_one_ltfp`); at most 12 suspensions fit in a year
  (`ltfp_susp_count_le12`).
* `prescricao_sancao_mono`, `reabilitacao_mono`, `ccs_placement_iff`: the sanction-prescription
  (193.º) and rehabilitation (240.º n.º 3) tables are monotone along the 180.º scale, and cessação da
  comissão de serviço can be inserted in that scale consistently with both tables exactly between
  suspensão and despedimento.
* `ban296_readings`: 296.º n.º 4 ("quádruplo dos meses … com aproximação por excesso") has two readings
  (4·⌈m⌉ vs ⌈4m⌉) that differ by up to 3 months (`ban296_gap31`: 31 days of compensation → 8 vs 5 months).
* `credit_n1_seamless`, `regional_le_double`, `regional_split_doubles`, `credit_total_le190`,
  `municipal_vs_ct468`: the 200-associate threshold of 345.º n.º 1 a)/b) is seamless; the "fração ≥ 100"
  rounding of n.º 2 gives each structure at most 2× the n.º 1 rate, attained by splitting into 100-member
  structures; with the n.º 3 floor the total is ≤ 190 members; the municipal table of n.º 5 equals CT
  468.º n.º 2 for ≥ 25 unionized workers and gives nothing below 25 (CT gives 1).

## Left out
* Qualitative conditions (motives of 57.º, causes of 186.º, dirimentes/atenuantes 190.º), carreiras,
  mobility procedure, requalificação (245.º–275.º, revoked), cedência, collective bargaining.
* Counting rule for 305.º n.º 1 and 43.º n.º 1: the day of the triggering event is excluded (Código
  Civil art. 279.º b)).
* Calendar conversion of months to days for 178.º (we reason in months there, in days for the
  procedure); dias úteis vs calendar days in the CPA sense (deadlines are inputs).
* The night period itself (CT 223.º) and the within-day crossing of the 100-hour tier (see
  `Law/Trabalho/Tempo.lean`); 162.º = CT 268.º is restated only as a per-hour weight table.
* CT 112.º n.ºs 4–6 reductions for prior contracts; 296.º n.º 2 d) (pay until retirement age).
-/

namespace Law.Trabalho.LTFP

/-! ## 1. Período experimental -/

/-- LTFP careers by "grau de complexidade funcional". -/
inductive Carreira | assistenteOperacional | assistenteTecnico | tecnicoSuperior
  deriving DecidableEq, Repr

/-- Source: Lei 35/2014 [anexo] art. 49 n.º 1 (vigor 1900-01-01)
"a) 90 dias, … assistente operacional …; b) 180 dias, … assistente técnico …; c) 240 dias, … técnico
superior". -/
def probIndet : Carreira → Nat
  | .assistenteOperacional => 90
  | .assistenteTecnico => 180
  | .tecnicoSuperior => 240

/-- Source: Lei 35/2014 [anexo] art. 49 n.º 3 (vigor 1900-01-01)
"o período experimental na nomeação definitiva tem a duração de um ano" (in days, 365). -/
def probNomeacao : Nat := 365

/-- CT categories of art. 112 n.º 1. -/
inductive CatCT | generalidade | especial | direcao
  deriving DecidableEq, Repr

/-- Source: Lei 7/2009 [anexo] art. 112 n.º 1 (vigor 1900-01-01)
"a) 90 dias para a generalidade dos trabalhadores; b) 180 dias …; c) 240 dias para trabalhador que exerça
cargo de direcção ou quadro superior." -/
def ctProbIndet : CatCT → Nat
  | .generalidade => 90
  | .especial => 180
  | .direcao => 240

/-- The LTFP's longest probation (nomeação definitiva) exceeds every CT probation, and the LTFP
contract table uses the same three values as CT. -/
theorem ltfp_probation_ge_ct (c : CatCT) :
    ctProbIndet c < probNomeacao ∧ ∃ k : Carreira, probIndet k = ctProbIndet c := by
  cases c
  · exact ⟨by decide, .assistenteOperacional, rfl⟩
  · exact ⟨by decide, .assistenteTecnico, rfl⟩
  · exact ⟨by decide, .tecnicoSuperior, rfl⟩

/-- Fixed-term kinds. -/
inductive Termo | certo | incerto
  deriving DecidableEq, Repr

/-- LTFP probation in a fixed-term contract; `d` = (expected) duration in months.
Source: Lei 35/2014 [anexo] art. 49 n.º 2 (vigor 1900-01-01)
"a) 30 dias, no contrato a termo certo de duração igual ou superior a seis meses e no contrato a termo
incerto cuja duração se preveja vir a ser superior àquele limite. b) 15 dias, no contrato a termo certo de
duração inferior a seis meses e no contrato a termo incerto cuja duração se preveja não vir a ser superior
àquele limite." — as a relation, transcribing each alínea. -/
def ltfpProbTermo (t : Termo) (d p : Nat) : Prop :=
  (((t = .certo ∧ 6 ≤ d) ∨ (t = .incerto ∧ 6 < d)) ∧ p = 30) ∨
  (((t = .certo ∧ d < 6) ∨ (t = .incerto ∧ d ≤ 6)) ∧ p = 15)

/-- Source: Lei 7/2009 [anexo] art. 112 n.º 2 (vigor 1900-01-01)
"a) 30 dias em caso de contrato com duração igual ou superior a seis meses; b) 15 dias em caso de
contrato a termo certo com duração inferior a seis meses ou de contrato a termo incerto cuja duração
previsível não ultrapasse aquele limite." -/
def ctProbTermo (t : Termo) (d p : Nat) : Prop :=
  (6 ≤ d ∧ p = 30) ∨ (((t = .certo ∧ d < 6) ∨ (t = .incerto ∧ d ≤ 6)) ∧ p = 15)

/-- CT 112.º n.º 2: a termo incerto expected to last exactly 6 months falls under both a) and b). -/
theorem ct_probation_termo_overlap : ctProbTermo .incerto 6 30 ∧ ctProbTermo .incerto 6 15 := by
  unfold ctProbTermo; decide

/-- LTFP 49.º n.º 2 is a total function: exactly one period for every kind and duration. -/
theorem ltfp_probation_termo_functional (t : Termo) (d : Nat) :
    (∃ p, ltfpProbTermo t d p) ∧ ∀ p q, ltfpProbTermo t d p → ltfpProbTermo t d q → p = q := by
  unfold ltfpProbTermo
  cases t <;> constructor
  · by_cases h : 6 ≤ d
    · exact ⟨30, Or.inl ⟨Or.inl ⟨rfl, h⟩, rfl⟩⟩
    · exact ⟨15, Or.inr ⟨Or.inl ⟨rfl, by omega⟩, rfl⟩⟩
  · intro p q hp hq; simp at hp hq; omega
  · by_cases h : 6 < d
    · exact ⟨30, Or.inl ⟨Or.inr ⟨rfl, h⟩, rfl⟩⟩
    · exact ⟨15, Or.inr ⟨Or.inr ⟨rfl, by omega⟩, rfl⟩⟩
  · intro p q hp hq; simp at hp hq; omega

/-- Off the 6-month incerto point the two codes give the same probation. -/
theorem probation_termo_agree_off6 (t : Termo) (d p : Nat) (h : ¬ (t = .incerto ∧ d = 6)) :
    ltfpProbTermo t d p ↔ ctProbTermo t d p := by
  unfold ltfpProbTermo ctProbTermo
  cases t <;> simp at h ⊢ <;> omega

/-- Under LTFP the 6-month boundary splits certo and incerto: 30 vs 15 days. -/
theorem ltfp_probation_certo_incerto_split :
    ltfpProbTermo .certo 6 30 ∧ ltfpProbTermo .incerto 6 15 ∧
    ¬ ltfpProbTermo .certo 6 15 ∧ ¬ ltfpProbTermo .incerto 6 30 := by
  unfold ltfpProbTermo; decide

/-- Days counted toward probation: actual work `w` plus training `t` only up to half the period.
Source: Lei 35/2014 [anexo] art. 50 n.º 1 (vigor 1900-01-01) "compreendendo as ações de formação …
desde que não excedam metade do período experimental"; identical rule in Lei 7/2009 [anexo] art. 113
n.º 1 (vigor 1900-01-01) "na parte em que não exceda metade da duração daquele período". -/
def probCounted (P w t : Nat) : Nat := w + min t (P / 2)

/-- At least ⌈P/2⌉ days of non-training work are needed to complete a probation of `P` days. -/
theorem probation_training_floor (P w t : Nat) (h : P ≤ probCounted P w t) : P - P / 2 ≤ w := by
  unfold probCounted at h; omega

/-- All-or-nothing reading of LTFP 50.º n.º 1 ("desde que não excedam metade"): training counts only if
it does not exceed half the period. -/
def probCountedCliff (P w t : Nat) : Nat := w + if t ≤ P / 2 then t else 0

/-- The ⌈P/2⌉ floor also holds under the all-or-nothing reading. -/
theorem probation_training_floor_cliff (P w t : Nat) (h : P ≤ probCountedCliff P w t) : P - P / 2 ≤ w := by
  unfold probCountedCliff at h; split at h <;> omega

/-- Training beyond half the period is useless: counted days are monotone and saturate. -/
theorem probation_training_saturates (P w t t' : Nat) (h : P / 2 ≤ t) (h' : t ≤ t') :
    probCounted P w t' = probCounted P w t := by
  unfold probCounted; omega

/-- Admissible actual probation after IRCT/agreement.
Source: Lei 35/2014 [anexo] art. 51 n.ºs 1–2 (vigor 1900-01-01) "pode ser reduzida por instrumento de
regulamentação coletiva … não pode ser excluído". -/
def ltfpProbAdm (legal p : Nat) : Prop := 0 < p ∧ p ≤ legal

/-- Source: Lei 7/2009 [anexo] art. 111 n.º 3 (vigor 2023-05-01) "pode ser excluído por acordo escrito";
art. 112 n.º 7 (vigor 1900-01-01) "pode ser reduzida … por acordo escrito". -/
def ctProbAdm (legal p : Nat) : Prop := p ≤ legal

/-- Every LTFP-admissible probation is CT-admissible; the converse fails exactly at exclusion (0). -/
theorem probAdm_diverge (legal p : Nat) :
    (ltfpProbAdm legal p → ctProbAdm legal p) ∧ (ctProbAdm legal p ∧ ¬ ltfpProbAdm legal p ↔ p = 0) := by
  unfold ltfpProbAdm ctProbAdm; omega

/-! ## 2. Contratos a termo -/

/-- A termo certo renewal chain: initial term and renewals, in months. -/
structure Chain where
  init : Nat
  ren : List Nat
  deriving Repr

def Chain.total (c : Chain) : Nat := c.init + c.ren.sum

/-- LTFP admissibility of a termo certo chain (generic motive).
Source: Lei 35/2014 [anexo] art. 60 n.º 1 (vigor 1900-01-01) "não podendo exceder três anos, incluindo
renovações, nem ser renovado mais de duas vezes"; art. 62 n.º 2 (vigor 1900-01-01) "Os contratos celebrados
por prazo inferior a seis meses podem ser renovados uma única vez, por período igual ou inferior ao
inicialmente contratado." -/
def ltfpAdm (c : Chain) : Prop :=
  c.total ≤ 36 ∧ c.ren.length ≤ 2 ∧
  (c.init < 6 → c.ren.length ≤ 1 ∧ ∀ r ∈ c.ren, r ≤ c.init)

/-- Extra cap for motive 57.º n.º 1 e) (urgent needs).
Source: Lei 35/2014 [anexo] art. 60 n.º 3 (vigor 1900-01-01) "não pode ter duração superior a um ano,
incluindo renovações". -/
def ltfpAdmUrgente (c : Chain) : Prop := ltfpAdm c ∧ c.total ≤ 12

/-- CT admissibility of a termo certo chain.
Source: Lei 7/2009 [anexo] art. 148 n.º 1 (vigor 2019-10-01) "não pode ser superior a dois anos";
art. 149 n.º 4 (vigor 2019-10-01) "pode ser renovado até três vezes e a duração total das renovações não
pode exceder a do período inicial daquele". -/
def ctAdm (c : Chain) : Prop :=
  c.total ≤ 24 ∧ c.ren.length ≤ 3 ∧ c.ren.sum ≤ c.init

/-- **Exact divergence, CT → LTFP**: a CT-admissible chain is not LTFP-admissible iff it has three
renewals, or two renewals of an initial term shorter than six months. -/
theorem termo_ct_not_ltfp_iff (c : Chain) (h : ctAdm c) :
    ¬ ltfpAdm c ↔ (c.ren.length = 3 ∨ (c.init < 6 ∧ c.ren.length = 2)) := by
  rcases c with ⟨i, ren⟩
  unfold ctAdm Chain.total at h
  unfold ltfpAdm Chain.total
  match ren, h with
  | [], h => simp at h ⊢ <;> omega
  | [a], h => simp at h ⊢ <;> omega
  | [a, b], h => simp at h ⊢ <;> omega
  | [a, b, d], h => simp at h ⊢
  | _ :: _ :: _ :: _ :: t, h => simp at h <;> omega

/-- **Exact divergence, LTFP → CT**: an LTFP-admissible chain is not CT-admissible iff it lasts more
than 24 months or its renewals add up to more than the initial term. -/
theorem termo_ltfp_not_ct_iff (c : Chain) (h : ltfpAdm c) :
    ¬ ctAdm c ↔ (24 < c.total ∨ c.init < c.ren.sum) := by
  rcases c with ⟨i, ren⟩
  unfold ltfpAdm Chain.total at h
  unfold ctAdm Chain.total
  match ren, h with
  | [], h => simp at h ⊢ <;> omega
  | [a], h => simp at h ⊢ <;> omega
  | [a, b], h => simp at h ⊢ <;> omega
  | _ :: _ :: _ :: t, h => simp at h <;> omega

/-- CT: total duration is at most twice the initial term (so the 24-month cap needs a 12-month start). -/
theorem ct_total_le_twice_initial (c : Chain) (h : ctAdm c) : c.total ≤ 2 * c.init ∧ c.total ≤ 24 := by
  unfold ctAdm Chain.total at h; unfold Chain.total; omega

/-- LTFP: a contract that starts below 6 months is capped at twice the start, hence < 12 months. -/
theorem ltfp_short_total_lt12 (c : Chain) (h : ltfpAdm c) (hs : c.init < 6) :
    c.total ≤ 2 * c.init ∧ c.total < 12 := by
  rcases c with ⟨i, ren⟩
  unfold ltfpAdm Chain.total at h; unfold Chain.total
  simp only at hs
  match ren, h with
  | [], h => simp at h ⊢ <;> omega
  | [a], h => simp at h ⊢ <;> omega
  | _ :: _ :: t, h => simp at h <;> omega

/-- LTFP reaches its 36-month cap from a 6-month start ([6, 15, 15]), which CT forbids. -/
theorem ltfp_reach36 : ltfpAdm ⟨6, [15, 15]⟩ ∧ (⟨6, [15, 15]⟩ : Chain).total = 36 ∧ ¬ ctAdm ⟨6, [15, 15]⟩ := by
  unfold ltfpAdm ctAdm Chain.total; decide

/-- The urgent-needs cap (60.º n.º 3) is never weaker than the short-term regime: every short (< 6 months)
LTFP chain already satisfies it. -/
theorem urgente_cap_redundant_short (c : Chain) (h : ltfpAdm c) (hs : c.init < 6) : ltfpAdmUrgente c :=
  ⟨h, by have := ltfp_short_total_lt12 c h hs; omega⟩

/-- Waiting time (months·3) before a new fixed-term hire for the same post: one third of the total.
Source: Lei 35/2014 [anexo] art. 59 n.º 1 (vigor 1900-01-01) "antes de decorrido um período de tempo
equivalente a um terço da duração do contrato, incluindo as suas renovações"; identical formula in
Lei 7/2009 [anexo] art. 143 n.º 1 (vigor 2023-05-01). We return 3 × wait to stay exact. -/
def waitTimes3 (c : Chain) : Nat := c.total

/-- The LTFP maximum waiting time (12 months after a 36-month chain) is 1.5× the CT one (8 months). -/
theorem wait_max (c : Chain) :
    (ltfpAdm c → waitTimes3 c ≤ 3 * 12) ∧ (ctAdm c → waitTimes3 c ≤ 3 * 8) := by
  unfold ltfpAdm ctAdm waitTimes3; omega

/-- Default outcome at the end of a termo certo when nobody communicates anything.
Source: Lei 35/2014 [anexo] art. 61 n.º 1 (vigor 1900-01-01) "não está sujeito a renovação automática";
art. 293 n.º 1 (vigor 1900-01-01) "caduca no final do prazo estipulado, desde que o empregador público ou o
trabalhador não comuniquem, por escrito, até 30 dias antes de o prazo expirar, a vontade de o renovar". -/
def ltfpRenews (renewNoticeDaysBefore : Option Nat) : Bool :=
  match renewNoticeDaysBefore with
  | some d => decide (30 ≤ d)
  | none => false

/-- Source: Lei 7/2009 [anexo] art. 149 n.º 2 (vigor 2019-10-01) "Na ausência de estipulação … e de
declaração de qualquer das partes que o faça cessar, o contrato renova-se"; art. 344 n.º 1 (vigor
2023-05-01) "comunique … a vontade de o fazer cessar, por escrito, respectivamente, 15 ou oito dias antes".
`employerStop`/`workerStop`: days before expiry of a stop notice, if any. -/
def ctRenews (noRenewalClause : Bool) (employerStop workerStop : Option Nat) : Bool :=
  !noRenewalClause &&
  !(match employerStop with | some d => decide (15 ≤ d) | none => false) &&
  !(match workerStop with | some d => decide (8 ≤ d) | none => false)

/-- Opposite defaults: silence renews a CT contract and lets an LTFP contract lapse. -/
theorem silence_defaults : ltfpRenews none = false ∧ ctRenews false none none = true := by decide

/-- Employer's notice of caducidade of a termo incerto (months `d` elapsed), transcribed as a relation.
Source: Lei 35/2014 [anexo] art. 294 n.º 1 (vigor 1900-01-01) "com a antecedência mínima de sete, 30 ou 60
dias, conforme o contrato tenha durado até seis meses, de seis meses até dois anos ou por período superior". -/
def ltfpIncertoNotice (d n : Nat) : Prop :=
  (d ≤ 6 ∧ n = 7) ∨ (6 ≤ d ∧ d ≤ 24 ∧ n = 30) ∨ (24 < d ∧ n = 60)

/-- Source: Lei 7/2009 [anexo] art. 345 n.º 1 (vigor 2023-05-01) "sete, 30 ou 60 dias conforme o contrato
tenha durado até seis meses, de seis meses a dois anos ou por período superior". -/
def ctIncertoNotice (d n : Nat) : Prop :=
  (d ≤ 6 ∧ n = 7) ∨ (6 ≤ d ∧ d ≤ 24 ∧ n = 30) ∨ (24 < d ∧ n = 60)

/-- LTFP 294.º copied CT 345.º verbatim, including its overlap at exactly six months. -/
theorem incerto_notice_same_overlap (d n : Nat) :
    (ltfpIncertoNotice d n ↔ ctIncertoNotice d n) ∧
    (ltfpIncertoNotice d 7 ∧ ltfpIncertoNotice d 30 ↔ d = 6) := by
  unfold ltfpIncertoNotice ctIncertoNotice; omega

/-! ## 3. Denúncia pelo trabalhador -/

/-- Source: Lei 35/2014 [anexo] art. 304 n.º 1 (vigor 1900-01-01) "com a antecedência mínima de 30 ou 60
dias, conforme tenha, respetivamente, até dois anos ou mais de dois anos de antiguidade" (months). -/
def denuncia304n1 (antig : Nat) : Nat := if antig ≤ 24 then 30 else 60

/-- Source: Lei 35/2014 [anexo] art. 304 n.º 2 (vigor 1900-01-01) "com a antecedência mínima de 30 dias,
se o contrato tiver duração igual ou superior a seis meses, ou de 15 dias, se for de duração inferior". -/
def denuncia304n2 (dur : Nat) : Nat := if 6 ≤ dur then 30 else 15

/-- Source: Lei 7/2009 [anexo] art. 400 n.º 1 (vigor 2023-05-01) "30 ou 60 dias, conforme tenha,
respectivamente, até dois anos ou mais de dois anos de antiguidade". -/
def denuncia400n1 (antig : Nat) : Nat := if antig ≤ 24 then 30 else 60

/-- Source: Lei 7/2009 [anexo] art. 400 n.º 3 (vigor 2023-05-01) "30 ou 15 dias, consoante a duração do
contrato seja de pelo menos seis meses ou inferior". -/
def denuncia400n3 (dur : Nat) : Nat := if 6 ≤ dur then 30 else 15

/-- In LTFP, a worker under a termo certo of duration `c.total` with seniority `antig` in it (more than
24 months, necessarily ≤ the duration) falls under both n.º 1 (60 days) and n.º 2 (30 days) of 304.º;
such admissible chains exist (`ltfp_denuncia_conflict_exists`). -/
theorem ltfp_denuncia_conflict (c : Chain) (antig : Nat) (h24 : 24 < antig) (ha : antig ≤ c.total) :
    denuncia304n1 antig = 60 ∧ denuncia304n2 c.total = 30 := by
  unfold denuncia304n1 denuncia304n2; constructor <;> split <;> omega

theorem ltfp_denuncia_conflict_exists : ∃ c, ltfpAdm c ∧ 24 < c.total :=
  ⟨⟨6, [15, 15]⟩, by unfold ltfpAdm Chain.total; decide, by decide⟩

/-- In CT the 60-day branch is unreachable for a termo certo (seniority in the contract ≤ its duration):
n.º 3 never conflicts upward. -/
theorem ct_certo_no_60 (c : Chain) (h : ctAdm c) (antig : Nat) (ha : antig ≤ c.total) :
    denuncia400n1 antig = 30 ∧ denuncia400n3 c.total ≤ denuncia400n1 antig := by
  have := (ct_total_le_twice_initial c h).2
  unfold denuncia400n1 denuncia400n3; constructor <;> split <;> (try split) <;> omega

/-- For termo incerto the overlap exists in CT too: 400.º n.º 4 measures the duration already elapsed,
and Lei 7/2009 [anexo] art. 148 n.º 5 (vigor 2019-10-01) "não pode ser superior a quatro anos" lets it pass
24 months. -/
theorem ct_incerto_overlap (d : Nat) (h : 24 < d) (_h48 : d ≤ 48) :
    denuncia400n1 d = 60 ∧ denuncia400n3 d = 30 := by
  unfold denuncia400n1 denuncia400n3; constructor <;> split <;> omega

/-- Indemnity for missing notice, in days of base pay.
Source: Lei 35/2014 [anexo] art. 306 n.º 1 (vigor 1900-01-01) "indemnização de valor igual à remuneração
base correspondente ao período de aviso em falta". -/
def indemn306 (required given : Nat) : Nat := required - given

/-- Source: Lei 35/2014 [anexo] art. 305 n.º 1 (vigor 1900-01-01) exoneração "produz efeitos no trigésimo
dia a contar da data da apresentação do respetivo requerimento". Counting excludes the filing day
(Código Civil art. 279.º b)), as for `aceitacaoDeadline`. -/
def exoneracaoEffect (filed : Date) : Date := filed.addDays 30

/-! ## 4. Working time -/

/-- Source: Lei 35/2014 [anexo] art. 105 n.º 1 (vigor 2016-07-01) "a) Sete horas por dia …; b) 35 horas por
semana" (minutes). -/
def ltfpDay : Nat := 7 * 60
def ltfpWeek : Nat := 35 * 60

/-- Source: Lei 7/2009 [anexo] art. 203 n.º 1 (vigor 1900-01-01) "oito horas por dia e quarenta horas por
semana" (minutes). -/
def ctDay : Nat := 8 * 60
def ctWeek : Nat := 40 * 60

/-- Source: Lei 7/2009 [anexo] art. 211 n.º 1 (vigor 2023-05-01) "a duração média do trabalho semanal,
incluindo trabalho suplementar, não pode ser superior a quarenta e oito horas" — applicable to LTFP workers
via Lei 35/2014 [anexo] art. 101 (vigor 1900-01-01) "É aplicável … o regime do Código do Trabalho em
matéria de organização e tempo de trabalho". -/
def mean48 : Nat := 48 * 60

/-- Source: Lei 35/2014 [anexo] art. 120 n.º 2 b) (vigor 1900-01-01) "Duas horas por dia normal de
trabalho"; Lei 7/2009 [anexo] art. 228 n.º 1 d) (vigor 1900-01-01) "Em dia normal de trabalho, duas horas". -/
def otDayMax : Nat := 2 * 60

/-- LTFP: overtime at the daily maximum on all 5 working days never breaks the 48-hour average. -/
theorem ltfp_workday_ot_within_48 (o : Fin 5 → Nat) (h : ∀ i, o i ≤ otDayMax) :
    ltfpWeek + (o 0 + o 1 + o 2 + o 3 + o 4) ≤ mean48 := by
  have := h 0; have := h 1; have := h 2; have := h 3; have := h 4
  unfold ltfpWeek mean48 otDayMax at *; omega

/-- CT: the same pattern (2 h × 5 days) gives 50 h and breaks the 48 h average if sustained. -/
theorem ct_workday_ot_can_break_48 : ctWeek + 5 * otDayMax > mean48 := by decide

/-- CT: over a reference period of at most 17 whole weeks (the default four-month period of 211.º n.º 1;
an IRCT may set up to 12 months, not covered here), the 48 h average caps overtime at 136 h < 150 h. -/
theorem ct_period_ot_lt150 (ws : List Nat) (hl : ws.length ≤ 17)
    (havg : ctWeek * ws.length + ws.sum ≤ mean48 * ws.length) : ws.sum ≤ 136 * 60 ∧ ws.sum < 150 * 60 := by
  unfold ctWeek mean48 at havg; omega

/-- LTFP: all 150 h of 120.º n.º 2 a) fit in 15 weeks of 2 h on each working day, within the 48 h average. -/
theorem ltfp_150_in_one_period :
    let ws := List.replicate 15 (5 * otDayMax)
    ws.sum = 150 * 60 ∧ ws.length ≤ 17 ∧ ltfpWeek * ws.length + ws.sum ≤ mean48 * ws.length := by
  decide

/-- One-interval day: two work blocks and an interval (minutes).
Source: Lei 35/2014 [anexo] art. 109 n.º 1 (vigor 1900-01-01) "O intervalo de descanso não pode ter
duração inferior a uma hora nem superior a duas, de modo a que o trabalhador não preste mais de cinco horas
de trabalho consecutivo". -/
def ok109 (w1 br w2 : Nat) : Prop := w1 ≤ 300 ∧ w2 ≤ 300 ∧ 60 ≤ br ∧ br ≤ 120

/-- Source: Lei 35/2014 [anexo] art. 111 n.º 2 c) (vigor 2016-07-01) "Não podem ser prestadas, por dia,
mais de 10 horas de trabalho". -/
def flexDayMax : Nat := 10 * 60

/-- With one interval, LTFP 109.º n.º 1 caps the day at exactly 10 h of work, matching 111.º n.º 2 c) (no
6-hour exception for > 10 h days as in CT 213.º n.º 1; altered intervals under 109.º n.ºs 2–3 not modelled). -/
theorem single_break_max_10h :
    (∀ w1 br w2, ok109 w1 br w2 → w1 + w2 ≤ flexDayMax) ∧ ok109 300 60 300 := by
  unfold ok109 flexDayMax; constructor
  · intro w1 br w2 h; omega
  · decide

/-- Source: Lei 35/2014 [anexo] art. 123 n.º 1 (vigor 1900-01-01) "período mínimo de descanso de 11 horas
seguidas entre dois períodos diários de trabalho consecutivos". -/
def rest123 : Nat := 11 * 60

/-- Any one-interval LTFP day repeated daily at a fixed start leaves at least 11 h of rest. -/
theorem ltfp_single_break_rest_ok (w1 br w2 : Nat) (h : ok109 w1 br w2) :
    rest123 ≤ 24 * 60 - (w1 + br + w2) := by
  unfold ok109 at h; unfold rest123; omega

/-- Default horário rígido (minutes from midnight): weekday mornings and afternoons.
Source: Lei 35/2014 [anexo] art. 112 n.º 2 (vigor 2016-07-01) "a) … Período da manhã - das 9 horas às
12 horas e 30 minutos; Período da tarde - das 14 horas às 17 horas e 30 minutos. b) … Período da manhã -
das 9 horas e 30 minutos às 12 horas e 30 minutos, de segunda-feira a sexta-feira, e até às 12 horas, aos
sábados; Período da tarde - das 14 horas às 17 horas e 30 minutos, de segunda-feira a sexta-feira." -/
def rigidoA : Nat × Nat × Nat × Nat := (540, 750, 840, 1050)
def rigidoBweek : Nat × Nat × Nat × Nat := (570, 750, 840, 1050)
def rigidoBsat : Nat × Nat := (570, 720)

/-- 112.º n.º 2 a) is a 7-hour day meeting 105.º and 109.º. -/
theorem rigido_a_ok :
    let (a, b, c, d) := rigidoA
    (b - a) + (d - c) = ltfpDay ∧ ok109 (b - a) (c - b) (d - c) ∧ 5 * ((b - a) + (d - c)) = ltfpWeek := by
  unfold rigidoA ok109 ltfpDay ltfpWeek; decide

/-- 112.º n.º 2 b) adds up to exactly 35 h (6,5 h × 5 + 2,5 h on Saturday) and meets 109.º on weekdays. -/
theorem rigido_b_week35 :
    let (a, b, c, d) := rigidoBweek
    let (s, e) := rigidoBsat
    5 * ((b - a) + (d - c)) + (e - s) = ltfpWeek ∧ ok109 (b - a) (c - b) (d - c) ∧ e - s ≤ 300 := by
  unfold rigidoBweek rigidoBsat ok109 ltfpWeek; decide

/-- Jornada contínua: total time `T` (break counted as work), break `b`, blocks `w1`, `w2`.
Source: Lei 35/2014 [anexo] art. 114 n.º 1 (vigor 1900-01-01) "salvo um período de descanso nunca superior
a trinta minutos, que, para todos os efeitos, se considera tempo de trabalho"; n.º 2 "uma redução do período
normal de trabalho diário nunca superior a uma hora"; n.º 4 "O tempo máximo de trabalho seguido, em jornada
contínua, não pode ter uma duração superior a cinco horas." Modelling choice: the break interrupts the
"trabalho seguido" of n.º 4; with no break (`b = 0`) the two blocks form one run `w1 + w2`. -/
def okContinua (w1 b w2 : Nat) : Prop :=
  let T := w1 + b + w2
  b ≤ 30 ∧ ltfpDay - 60 ≤ T ∧ T ≤ ltfpDay ∧ w1 ≤ 300 ∧ w2 ≤ 300 ∧ (b = 0 → w1 + w2 ≤ 300)

/-- Both blocks are non-empty, actual work is always at least 5,5 h, and the break is present (`0 < b`):
without it the merged run would exceed 5 h, so the single ≤ 30-minute break is indispensable. -/
theorem jornada_continua_needs_break (w1 b w2 : Nat) (h : okContinua w1 b w2) :
    0 < w1 ∧ 0 < w2 ∧ 330 ≤ w1 + w2 ∧ 0 < b := by
  unfold okContinua ltfpDay at h; simp only at h; omega

/-- No jornada contínua with a single block exists at all (`w2 = 0`). -/
theorem jornada_continua_two_blocks (w1 b : Nat) : ¬ okContinua w1 b 0 := by
  unfold okContinua ltfpDay; simp only; omega

/-- Number of faltas for a flexible-hours debit `m` minutes.
Source: Lei 35/2014 [anexo] art. 111 n.º 3 (vigor 2016-07-01) "dá lugar à marcação de uma falta … por cada
período igual ou inferior à duração média diária do trabalho"; n.º 5 "a duração média do trabalho é de sete
horas". -/
def flexFaltas (m : Nat) : Nat := (m + ltfpDay - 1) / ltfpDay

theorem flex_faltas_bounds (m : Nat) :
    m ≤ flexFaltas m * ltfpDay ∧ flexFaltas m * ltfpDay < m + ltfpDay := by
  unfold flexFaltas ltfpDay; omega

/-- A one-minute debit costs a whole day's falta; 7 h and 7 h 01 differ by a whole falta. -/
theorem flex_falta_cliff : flexFaltas 1 = 1 ∧ flexFaltas 420 = 1 ∧ flexFaltas 421 = 2 ∧ flexFaltas 0 = 0 := by
  decide

/-- Source: Lei 35/2014 [anexo] art. 111 n.º 4 (vigor 2016-07-01) carry-over for workers with disability
"desde que não ultrapasse o limite de cinco e 10 horas, respetivamente, para a quinzena e para o mês". -/
def flexCarry (monthly : Bool) : Nat := if monthly then 10 * 60 else 5 * 60

/-- The carried amount for a month is below 2 average days, so it can never avoid more than 2 faltas. -/
theorem flex_carry_faltas (monthly : Bool) : flexFaltas (flexCarry monthly) ≤ 2 := by
  cases monthly <;> decide

/-- Meia jornada: half time at 60 % pay.
Source: Lei 35/2014 [anexo] art. 114-A n.º 1 (vigor 2015-09-07) "reduzido em metade do período normal de
trabalho a tempo completo"; n.º 3 "remuneração correspondente a 60 % do montante total". -/
def meiaPay (full : Nat) : Nat := full * 60 / 100

/-- Hourly pay under meia jornada is 6/5 of full time: `meiaPay full / (ltfpWeek/2) = (6/5)·(full/ltfpWeek)`,
cross-multiplied (exact when `meiaPay` does not round, i.e. `5 ∣ full`). -/
theorem meia_jornada_hourly (full : Nat) (h5 : full % 5 = 0) :
    5 * meiaPay full * ltfpWeek = 6 * full * (ltfpWeek / 2) := by
  unfold meiaPay ltfpWeek; omega

/-- Default isenção (modality b): weekly ceiling.
Source: Lei 35/2014 [anexo] art. 118 n.º 4 (vigor 1900-01-01) "não podendo o alargamento da prestação de
trabalho ser superior a duas horas por dia ou a 10 horas por semana". -/
def isencaoWeekMax : Nat := ltfpWeek + 10 * 60

/-- The default isenção keeps the week (45 h) under the 48 h average, while the daily +2 h on 5 days would
give 45 h too: the "ou 10 horas por semana" ceiling is never the binding one in a 5-day week. -/
theorem isencao_default (e : Fin 5 → Nat) (h : ∀ i, e i ≤ 2 * 60) :
    ltfpWeek + (e 0 + e 1 + e 2 + e 3 + e 4) ≤ isencaoWeekMax ∧ isencaoWeekMax ≤ mean48 := by
  have := h 0; have := h 1; have := h 2; have := h 3; have := h 4
  unfold isencaoWeekMax ltfpWeek mean48 at *; omega

/-- Source: Lei 35/2014 [anexo] art. 119 n.º 2 c)–d) (vigor 1900-01-01) "não deve exceder o limite
máximo de 10 dias úteis"; "Não autorização ao mesmo trabalhador mais do que uma vez por trimestre". -/
def naoSujeicaoMaxYear : Nat := 4 * 10

/-- Annual vacation days. Source: Lei 35/2014 [anexo] art. 126 n.º 2 (vigor 1900-01-01) "22 dias úteis";
n.º 4 "acresce um dia útil de férias por cada 10 anos de serviço efetivamente prestado". -/
def ferias (years : Nat) : Nat := 22 + years / 10

/-- Source: Lei 35/2014 [anexo] art. 127 n.º 1 (vigor 1900-01-01) "dois dias úteis de férias por cada mês
completo de duração do contrato" (vínculos < 6 months). -/
def feriasCurto (months : Nat) : Nat := 2 * months

/-- Short vínculos accrue faster than pro rata of 22 days (24 vs 22 per year-equivalent), and the max
under 127.º (5 complete months) is 10 days. -/
theorem ferias_curto (m : Nat) (h : m < 6) :
    22 * m ≤ 12 * feriasCurto m ∧ feriasCurto m ≤ 10 ∧ ferias 0 = 22 := by
  unfold feriasCurto ferias; omega

theorem ferias_mono {a b : Nat} (h : a ≤ b) : ferias a ≤ ferias b := by
  unfold ferias; omega

/-! ## 5. Overtime limits and pay -/

/-- Annual overtime limit, hours; `irct` = value set by collective agreement, if any.
Source: Lei 35/2014 [anexo] art. 120 n.º 2 a) (vigor 1900-01-01) "150 horas de trabalho por ano"; n.º 4
"pode ser aumentado até 200 horas por ano, por instrumento de regulamentação coletiva de trabalho". -/
def ltfpAnnual (irct : Option Nat) : Nat :=
  match irct with
  | some h => max 150 (min h 200)
  | none => 150

/-- Firm sizes for CT 228.º. -/
inductive Size | micro | pequena | media | grande
  deriving DecidableEq, Repr

/-- Source: Lei 7/2009 [anexo] art. 228 n.º 1 a)–b) (vigor 1900-01-01) "a) No caso de microempresa ou
pequena empresa, cento e setenta e cinco horas por ano; b) No caso de média ou grande empresa, cento e
cinquenta horas por ano"; n.º 2 "pode ser aumentado até duzentas horas por ano". -/
def ctAnnual (s : Size) (irct : Option Nat) : Nat :=
  let base := match s with | .micro | .pequena => 175 | _ => 150
  match irct with
  | some h => max base (min h 200)
  | none => base

/-- Public employers face the large-firm limit; the LTFP limit never exceeds CT's, equals it for medium
and large firms, and is 25 h lower than a small firm's default; both IRCT ceilings coincide (200 h). -/
theorem annual_compare (s : Size) (irct : Option Nat) :
    ltfpAnnual irct ≤ ctAnnual s irct ∧ ltfpAnnual irct ≤ 200 ∧ ctAnnual s irct ≤ 200 ∧
    (s = .media ∨ s = .grande → ltfpAnnual irct = ctAnnual s irct) := by
  cases s <;> cases irct <;> simp [ltfpAnnual, ctAnnual] <;> omega

/-- Per-hour overtime weight in milli-percent of the hourly rate (hour pay + supplement).
`high` = beyond 100 h in the year; `restDay`; `first` = first hour of the day.
Source: Lei 35/2014 [anexo] art. 162 n.ºs 1–2 (vigor 1900-01-01) "a) 25 % pela primeira hora ou fração
desta e 37,5 % por hora ou fração subsequente, em dia normal de trabalho; b) 50 % … em dia de descanso …";
"a) 50 % pela primeira hora … e 75 % … b) 100 % …". -/
def ltfpWeight (high restDay first : Bool) : Nat :=
  100000 + (if restDay then (if high then 100000 else 50000)
            else if high then (if first then 50000 else 75000) else (if first then 25000 else 37500))

/-- Source: Lei 7/2009 [anexo] art. 268 n.ºs 1–2 (vigor 2023-05-01) — the same table, transcribed
independently. -/
def ctWeight (high restDay first : Bool) : Nat :=
  100000 + (if restDay then (if high then 100000 else 50000)
            else if high then (if first then 50000 else 75000) else (if first then 25000 else 37500))

/-- LTFP 162.º and CT 268.º (2023 wording) coincide; weights lie in [125 %, 200 %]. -/
theorem weight_same_bounds (h r f : Bool) :
    ltfpWeight h r f = ctWeight h r f ∧ 125000 ≤ ltfpWeight h r f ∧ ltfpWeight h r f ≤ 200000 ∧
    (r = false → ltfpWeight h r f ≤ 175000) := by
  cases h <;> cases r <;> cases f <;> decide

/-- Hourly value ×(52·N): `(Rb × 12)/(52 × N)`.
Source: Lei 35/2014 [anexo] art. 155 n.º 1 (vigor 1900-01-01) "(Rb x 12)/(52 x N), em que Rb é a
remuneração base mensal e N o número de horas da normal duração semanal do trabalho". -/
def hourlyNum (Rb : Nat) : Nat := Rb * 12
def hourlyDen (N : Nat) : Nat := 52 * N

/-- For the same monthly base, the LTFP hourly value (N = 35) is 8/7 of the CT one (N = 40). -/
theorem hourly_ltfp_vs_ct (Rb : Nat) : hourlyNum Rb * hourlyDen 40 * 7 = 8 * (hourlyNum Rb * hourlyDen 35) := by
  unfold hourlyNum hourlyDen; omega

/-- Overtime pay ≤ `num/den` of monthly base, for weighted hours `W` (sum of `ltfpWeight`), all scaled
to integers: `Rb·12·W / (52·N·100000) ≤ Rb·num/den`.
Source: Lei 35/2014 [anexo] art. 120 n.º 3 (vigor 1900-01-01) "desde que não impliquem uma remuneração por
trabalho suplementar superior a 60 % da remuneração base do trabalhador"; art. 163 n.º 1 "não podem, em
cada mês, receber por trabalho suplementar mais do que um terço da remuneração base respetiva";
art. 162 n.º 3 "apurada segundo a fórmula prevista no artigo 155.º". -/
def payWithin (Rb N W num den : Nat) : Prop :=
  Rb * (12 * W * den) ≤ Rb * (num * (52 * N * 100000))

/-- The cap does not depend on pay: it is a cap on weighted hours. -/
theorem payWithin_iff (Rb N W num den : Nat) (h : 0 < Rb) :
    payWithin Rb N W num den ↔ 12 * W * den ≤ num * (52 * N * 100000) :=
  Nat.mul_le_mul_left_iff h

/-- 60 % with N = 35: at most 91 weighted hours (91·100000). -/
theorem cap60_iff_weighted (Rb W : Nat) (h : 0 < Rb) : payWithin Rb 35 W 60 100 ↔ W ≤ 91 * 100000 := by
  rw [payWithin_iff _ _ _ _ _ h]; omega

/-- 52 working-day hours at any rate never break the 60 % cap… -/
theorem cap60_never_binds_52h (Rb : Nat) (hs : List (Bool × Bool)) (h : 0 < Rb) (hl : hs.length ≤ 52) :
    payWithin Rb 35 (hs.map (fun p => ltfpWeight p.1 false p.2)).sum 60 100 := by
  rw [cap60_iff_weighted _ _ h]
  have key : ∀ l : List (Bool × Bool), (l.map (fun p => ltfpWeight p.1 false p.2)).sum ≤ 175000 * l.length := by
    intro l; induction l with
    | nil => simp
    | cons p t ih =>
      have := (weight_same_bounds p.1 false p.2).2.2.2 rfl
      simp only [List.map_cons, List.sum_cons, List.length_cons]; omega
  have := key hs; omega

/-- … but 53 hours at the top working-day rate (175 %) do. -/
theorem cap60_breaks_53h (Rb : Nat) (h : 0 < Rb) :
    ¬ payWithin Rb 35 ((List.replicate 53 (true, false)).map (fun p => ltfpWeight p.1 false p.2)).sum 60 100 := by
  rw [cap60_iff_weighted _ _ h]; decide

/-- 163.º (1/3): up to 36 hours at the ≤ 100 h tier on working days are always safe. -/
theorem cap163_safe_36h (Rb : Nat) (fs : List Bool) (h : 0 < Rb) (hl : fs.length ≤ 36) :
    payWithin Rb 35 (fs.map (fun f => ltfpWeight false false f)).sum 1 3 := by
  rw [payWithin_iff _ _ _ _ _ h]
  have key : ∀ l : List Bool, (l.map (fun f => ltfpWeight false false f)).sum ≤ 137500 * l.length := by
    intro l; induction l with
    | nil => simp
    | cons f t ih => cases f <;> simp [ltfpWeight] at ih ⊢ <;> omega
  have := key fs; omega

/-- A month of 23 working days with 2 h of overtime each (46 h: within 120.º n.º 2 a) and b)) breaks the
163.º ceiling for a nomeado: 163.º is not implied by 120.º n.º 2. -/
theorem cap163_not_redundant (Rb : Nat) (h : 0 < Rb) :
    let day := ltfpWeight false false true + ltfpWeight false false false
    23 * 2 ≤ 150 ∧ ¬ payWithin Rb 35 (23 * day) 1 3 := by
  simp only; rw [payWithin_iff _ _ _ _ _ h]; decide

/-- For nomeados, 163.º always dominates the 60 % escape of 120.º n.º 3. -/
theorem cap163_dominates_60 (Rb N W : Nat) (h : payWithin Rb N W 1 3) : payWithin Rb N W 60 100 := by
  unfold payWithin at *
  rcases Nat.eq_zero_or_pos Rb with h0 | h0
  · subst h0; simp
  · have h' := (Nat.mul_le_mul_left_iff h0).1 h
    apply Nat.mul_le_mul_left
    generalize 52 * N * 100000 = X at *
    omega

/-! ## 6. Night work and shift supplement -/

/-- Source: Lei 35/2014 [anexo] art. 160 n.º 1 (vigor 1900-01-01) "acréscimo de 25 %". -/
def night160 : Nat := 25000

/-- Shift regimes of 116.º. -/
inductive Turno | permanente | prolongado | semanal
  deriving DecidableEq, Repr

def turnoRank : Turno → Nat
  | .permanente => 2 | .prolongado => 1 | .semanal => 0

/-- Admissible shift supplement (milli-percent of base pay).
Source: Lei 35/2014 [anexo] art. 161 n.º 2 (vigor 1900-01-01) "a) 25 % a 22 %, quando o regime de turnos
for permanente …; b) 22 % a 20 %, … semanal prolongado …; c) 20 % a 15 %, … semanal …". -/
def turnoAdm : Turno → Nat → Prop
  | .permanente, s => 22000 ≤ s ∧ s ≤ 25000
  | .prolongado, s => 20000 ≤ s ∧ s ≤ 22000
  | .semanal, s => 15000 ≤ s ∧ s ≤ 20000

/-- Any admissible fixing is weakly monotone in the regime's intensity. -/
theorem turno_monotone (a b : Turno) (sa sb : Nat) (ha : turnoAdm a sa) (hb : turnoAdm b sb)
    (h : turnoRank a < turnoRank b) : sa ≤ sb := by
  cases a <;> cases b <;> simp [turnoAdm, turnoRank] at ha hb h ⊢ <;> omega

/-- … but not strictly: the ranges touch, so two different regimes can carry the same percentage. -/
theorem turno_not_strict : turnoAdm .permanente 22000 ∧ turnoAdm .prolongado 22000 ∧
    turnoAdm .prolongado 20000 ∧ turnoAdm .semanal 20000 := by
  simp [turnoAdm]

/-- The supplement "inclui o que fosse devido por trabalho noturno" (161.º n.º 4): with night share
`n/d` of the hours, a shift supplement `s` on all pay beats the 25 % night premium on night hours iff
`25 % · n ≤ s · d`. For **every** admissible fixing of **every** regime this holds whenever at most 60 %
of the hours are night hours. -/
theorem turno_beats_night (t : Turno) (s n d : Nat) (hs : turnoAdm t s) (hn : 5 * n ≤ 3 * d) :
    night160 * n ≤ s * d := by
  have : 15000 ≤ s := by cases t <;> simp [turnoAdm] at hs <;> omega
  have : 15000 * d ≤ s * d := Nat.mul_le_mul_right d this
  unfold night160; omega

/-- … and 60 % is tight at the 15 % floor of the semanal regime. -/
theorem turno_floor_60pct (n d : Nat) : night160 * n ≤ 15000 * d ↔ 5 * n ≤ 3 * d := by
  unfold night160; omega

/-! ## 7. Discipline -/

/-- The scale of 180.º n.º 1 plus cessação da comissão de serviço (n.º 2). -/
inductive Sancao | repreensao | multa | suspensao | despedimento | ccs
  deriving DecidableEq, Repr

/-- Order of the 180.º n.º 1 scale (alíneas a)–d)). Source: Lei 35/2014 [anexo] art. 180 n.º 1. -/
def rank : Sancao → Option Nat
  | .repreensao => some 0 | .multa => some 1 | .suspensao => some 2 | .despedimento => some 3
  | .ccs => none

/-- Prescription of sanctions, months from inimpugnability.
Source: Lei 35/2014 [anexo] art. 193 (vigor 1900-01-01) "a) Um mês … repreensão escrita; b) Três meses …
multa; c) Seis meses … suspensão; d) Um ano … despedimento disciplinar ou de demissão e de cessação da
comissão de serviço." -/
def prescSancao : Sancao → Nat
  | .repreensao => 1 | .multa => 3 | .suspensao => 6 | .despedimento => 12 | .ccs => 12

/-- Rehabilitation waiting time, months.
Source: Lei 35/2014 [anexo] art. 240 n.º 3 (vigor 1900-01-01) "a) Seis meses, no caso de repreensão
escrita; b) Um ano, no caso de multa; c) Dois anos, no caso de suspensão e de cessação da comissão de
serviço; d) Três anos, no caso de despedimento disciplinar ou demissão." -/
def reabilitacao : Sancao → Nat
  | .repreensao => 6 | .multa => 12 | .suspensao => 24 | .despedimento => 36 | .ccs => 24

theorem prescricao_sancao_mono (a b : Sancao) (ra rb : Nat) (ha : rank a = some ra) (hb : rank b = some rb)
    (h : ra ≤ rb) : prescSancao a ≤ prescSancao b ∧ reabilitacao a ≤ reabilitacao b := by
  cases a <;> cases b <;> simp [rank, prescSancao, reabilitacao] at ha hb ⊢ <;> omega

theorem reabilitacao_mono (a b : Sancao) (ra rb : Nat) (ha : rank a = some ra) (hb : rank b = some rb)
    (h : ra < rb) : prescSancao a < prescSancao b ∧ reabilitacao a < reabilitacao b := by
  cases a <;> cases b <;> simp [rank, prescSancao, reabilitacao] at ha hb ⊢ <;> omega

/-- Values of a ranked sanction at position `k` (0..3). -/
def atRank : Nat → Sancao
  | 0 => .repreensao | 1 => .multa | 2 => .suspensao | _ => .despedimento

/-- CCS can be placed into the scale consistently with **both** tables (weakly monotone in each)
exactly when it sits between suspensão and despedimento: it must be ≥ every sanction of rank ≤ 2 and
≤ despedimento in both tables, and it is strictly above multa in both. -/
theorem ccs_placement_iff (k : Nat) (hk : k ≤ 3) :
    (prescSancao (atRank k) ≤ prescSancao .ccs ∧ reabilitacao (atRank k) ≤ reabilitacao .ccs) ↔ k ≤ 2 := by
  rcases (by omega : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3) with h | h | h | h <;> subst h <;> decide

theorem ccs_below_despedimento :
    prescSancao .ccs ≤ prescSancao .despedimento ∧ reabilitacao .ccs ≤ reabilitacao .despedimento ∧
    prescSancao .multa < prescSancao .ccs ∧ reabilitacao .multa < reabilitacao .ccs := by decide

/-- Suspension of a sanction (192.º n.º 2): admissible suspension time, months.
Source: Lei 35/2014 [anexo] art. 192 n.º 2 (vigor 1900-01-01) "não é inferior a seis meses para as sanções
disciplinares de repreensão escrita e de multa e a um ano para a sanção disciplinar de suspensão, nem
superior a um e dois anos, respetivamente". -/
def suspSancaoAdm : Sancao → Nat → Prop
  | .repreensao, t | .multa, t => 6 ≤ t ∧ t ≤ 12
  | .suspensao, t => 12 ≤ t ∧ t ≤ 24
  | _, _ => False

/-- A suspended sanction's minimum suspension time always exceeds its own prescription period. -/
theorem suspSancao_vs_presc (s : Sancao) (t : Nat) (h : suspSancaoAdm s t) : prescSancao s < t := by
  cases s <;> simp [suspSancaoAdm, prescSancao] at h ⊢ <;> omega

/-- Fine limits in days of base pay (daily base = Rb/30, 155.º n.º 3).
Source: Lei 35/2014 [anexo] art. 181 n.º 2 (vigor 1900-01-01) "não pode exceder o valor correspondente a
seis remunerações base diárias por cada infração e um valor total correspondente à remuneração base de 90
dias por ano". Fines are measured here in thirtieths of the monthly base (= daily units). -/
def multaAdm (fines : List Nat) : Prop := (∀ f ∈ fines, f ≤ 6) ∧ fines.sum ≤ 90

/-- Source: Lei 35/2014 [anexo] art. 181 n.º 4 (vigor 1900-01-01) "A sanção de suspensão varia entre 20 e
90 dias por cada infração, num máximo de 240 dias por ano"; art. 182 n.º 2 "a perda das remunerações
correspondentes". -/
def suspAdm (ss : List Nat) : Prop := (∀ s ∈ ss, 20 ≤ s ∧ s ≤ 90) ∧ ss.sum ≤ 240

/-- Source: Lei 7/2009 [anexo] art. 328 n.º 3 c) (vigor 1900-01-01) "não pode exceder 30 dias por cada
infracção e, em cada ano civil, o total de 90 dias"; n.º 4 "podem ser elevados até ao dobro por IRCT". -/
def ctSuspAdm (irct : Bool) (ss : List Nat) : Prop :=
  let k := if irct then 2 else 1
  (∀ s ∈ ss, s ≤ 30 * k) ∧ ss.sum ≤ 90 * k

/-- Every admissible LTFP fine costs strictly less pay than every admissible suspension. -/
theorem multa_lt_suspensao (f s : Nat) (hf : multaAdm [f]) (hs : suspAdm [s]) : f < s := by
  simp [multaAdm, suspAdm] at hf hs; omega

/-- At most 12 suspensions fit in a year; the annual fine cap allows 15 maximal fines. -/
theorem ltfp_susp_count_le12 (ss : List Nat) (h : suspAdm ss) : ss.length ≤ 12 := by
  rcases h with ⟨hmin, hsum⟩
  have : 20 * ss.length ≤ ss.sum := by
    clear hsum
    induction ss with
    | nil => simp
    | cons a t ih =>
      simp only [List.mem_cons, forall_eq_or_imp] at hmin
      have := ih hmin.2; simp only [List.length_cons, List.sum_cons]; omega
  omega

theorem multa_max_count : multaAdm (List.replicate 15 6) ∧ ¬ multaAdm (List.replicate 16 6) := by
  unfold multaAdm; decide

/-- The whole CT annual suspension allowance (without IRCT) fits in one LTFP suspension. -/
theorem ct_year_le_one_ltfp (ss : List Nat) (h : ctSuspAdm false ss) : suspAdm [ss.sum] ∨ ss.sum < 20 := by
  simp [ctSuspAdm, suspAdm] at h ⊢; omega

/-- Source: Lei 7/2009 [anexo] art. 328 n.º 3 a) (vigor 1900-01-01) "não podem exceder um terço da
retribuição diária e, em cada ano civil, a retribuição correspondente a 30 dias" — in thirds of a daily
pay, per day of infractions. -/
def ctMultaAdm (finesThirds : List Nat) : Prop := (∀ f ∈ finesThirds, f ≤ 1) ∧ finesThirds.sum ≤ 90

/-- One LTFP fine (≤ 6 days) is up to 18× the CT ceiling for a day of infractions (1/3 day), and the
LTFP annual ceiling (90 days) is 3× CT's (30 days). -/
theorem ltfp_fine_vs_ct : 6 * 3 = 18 * 1 ∧ 90 = 3 * 30 ∧ multaAdm [6] ∧ ctMultaAdm [1] := by
  unfold multaAdm ctMultaAdm; decide

/-- Prescription of the infraction: reading A (the year only limits instauração) vs reading B (it also
limits the final notification). Times in months; `c` commission, `i` instauração, `n` notification,
`s` suspension under 178.º n.º 3.
Source: Lei 35/2014 [anexo] art. 178 n.º 1 (vigor 1900-01-01) "A infração disciplinar prescreve no prazo de
um ano sobre a respetiva prática"; n.º 3 "Suspendem os prazos prescricionais … por um período até seis
meses"; n.º 5 "O procedimento disciplinar prescreve decorridos 18 meses, a contar da data em que foi
instaurado quando, nesse prazo, o trabalhador não tenha sido notificado da decisão final." -/
def validA (Y M c i n s : Nat) : Prop := c ≤ i ∧ i ≤ n ∧ i ≤ c + Y + s ∧ n ≤ i + M
def validB (Y M c i n s : Nat) : Prop := c ≤ i ∧ i ≤ n ∧ n ≤ c + Y + s ∧ n ≤ i + M

/-- Under reading B, whenever `Y + s ≤ M` the procedure prescription (`n ≤ i + M`) is implied — it can
never bind. LTFP: `Y = 12`, `s ≤ 6`, `M = 18`. -/
theorem prescricao_readingB_redundant (Y M c i n s : Nat) (hYM : Y + s ≤ M)
    (h : c ≤ i ∧ i ≤ n ∧ n ≤ c + Y + s) : validB Y M c i n s := by
  unfold validB; omega

theorem prescricao_ltfp_B_redundant (c i n s : Nat) (hs : s ≤ 6) (h : c ≤ i ∧ i ≤ n ∧ n ≤ c + 12 + s) :
    validB 12 18 c i n s := prescricao_readingB_redundant 12 18 c i n s (by omega) h

/-- Source: Lei 7/2009 [anexo] art. 329 n.ºs 1, 3 (vigor 1900-01-01) "prescreve um ano após a prática da
infracção"; "prescreve decorrido um ano contado da data em que é instaurado" — the same redundancy. -/
theorem ct_prescricao_readingB_redundant (c i n : Nat) (h : c ≤ i ∧ i ≤ n ∧ n ≤ c + 12) :
    validB 12 12 c i n 0 := prescricao_readingB_redundant 12 12 c i n 0 (by omega) h

/-- Under the coherent reading A, the final notification can come at most `12 + s + 18 ≤ 36` months
after the facts (CT: 24), and that bound is attained. -/
theorem prescricao_max_A (c i n s : Nat) (hs : s ≤ 6) (h : validA 12 18 c i n s) :
    n ≤ c + 36 ∧ validA 12 18 0 18 36 6 ∧ (∀ c' i' n', validA 12 12 c' i' n' 0 → n' ≤ c' + 24) := by
  unfold validA at *; refine ⟨by omega, by decide, fun _ _ _ h => by omega⟩

/-- Source: Lei 35/2014 [anexo] art. 176 n.º 5 (vigor 2019-02-01) "suspende-se por um período máximo de 18
meses … desde que do seu início, ressalvado o tempo de suspensão, não decorram mais de 18 meses até à
notificação ao trabalhador da decisão final". The 18-month procedure clock (excluding suspension) plus
the 18-month suspension: at most 36 months between instauração and notification. -/
theorem cessacao_max (i n susp : Nat) (hs : susp ≤ 18) (h : n - susp ≤ i + 18) : n ≤ i + 36 := by
  omega

/-- Phase durations of the common procedure (days). -/
structure Phases where
  inicio : Nat       -- 205 n.º 1: "no prazo máximo de 10 dias"
  instrucao : Nat    -- 205 n.º 1: "ultima-se no prazo de 45 dias"
  acusacao : Nat     -- 213 n.º 2: "no prazo de 10 dias"
  copia : Nat        -- 214 n.º 1: "no prazo de 48 horas"
  defesa : Nat       -- 214 n.ºs 1, 2, 4: 10–20, 30–60, up to 60
  prova : Nat        -- 218 n.º 8: "20 dias … prorrogado … até 40 dias"
  relatorio : Nat    -- 219 n.ºs 1–2: "cinco dias" / "até ao limite total de 20 dias"
  remessa : Nat      -- 219 n.º 3: "24 horas" + "dois dias"
  parecerCT : Nat    -- 219 n.º 4: "no prazo de cinco dias"
  decisao : Nat      -- 220 n.ºs 2–4: despacho ≤ 30, parecer ≤ 10, decisão ≤ 30
  notif : Nat        -- 214 n.º 1 via 222 n.º 1 (48 h) + 222 n.º 2 "protelada pelo prazo máximo de 30 dias"

/-- Statutory caps with every bounded extension.
Source: Lei 35/2014 [anexo] arts. 205 n.º 1, 213 n.º 2, 214 n.ºs 1, 2, 4, 218 n.º 8, 219 n.ºs 1–4,
220 n.ºs 2–4, 222 n.ºs 1–2 (vigor 1900-01-01). -/
def Phases.ok (p : Phases) : Prop :=
  p.inicio ≤ 10 ∧ p.instrucao ≤ 45 ∧ p.acusacao ≤ 10 ∧ p.copia ≤ 2 ∧ p.defesa ≤ 60 ∧ p.prova ≤ 40 ∧
  p.relatorio ≤ 20 ∧ p.remessa ≤ 3 ∧ p.parecerCT ≤ 5 ∧ p.decisao ≤ 30 + 10 + 30 ∧ p.notif ≤ 2 + 30

def Phases.total (p : Phases) : Nat :=
  p.inicio + p.instrucao + p.acusacao + p.copia + p.defesa + p.prova + p.relatorio + p.remessa +
  p.parecerCT + p.decisao + p.notif

/-- All bounded phases together take ≤ 297 days, attained — far below 18 months (≥ 546 days). -/
theorem procedure_total_le (p : Phases) (h : p.ok) : p.total ≤ 297 ∧ p.total < 18 * 30 := by
  unfold Phases.ok at h; unfold Phases.total; omega

/-- Source: Lei 35/2014 [anexo] art. 232 n.º 5 (vigor 1900-01-01) "prescreve decorridos três meses";
art. 233 n.º 5 "no prazo máximo de 20 dias"; art. 234 n.º 1 "No prazo de 10 dias". -/
theorem averiguacoes_fit (instr rel : Nat) (h1 : instr ≤ 20) (h2 : rel ≤ 10) : instr + rel < 3 * 28 := by
  omega

/-- Effect day of a sanction (223.º), as a day number: day after personal notification, or 15 days after
the edital.
Source: Lei 35/2014 [anexo] art. 223 (vigor 1900-01-01) "produzem efeitos no dia seguinte ao da notificação
do trabalhador ou, não podendo este ser notificado, 15 dias após a publicação de aviso". -/
def efeitos (notified : Option Nat) (aviso : Nat) : Nat :=
  match notified with
  | some d => d + 1
  | none => aviso + 15

/-- Source: Lei 35/2014 [anexo] art. 225 n.º 2 (vigor 1900-01-01) "no prazo de 15 dias, a contar da
notificação … ou de 20 dias, a contar da publicação do aviso"; n.º 4 "O recurso … suspende a eficácia". -/
def recursoDeadline (notified : Option Nat) (aviso : Nat) : Nat :=
  match notified with
  | some d => d + 15
  | none => aviso + 20

/-- The appeal window always outlasts the effect date (by 14 days after personal notice, 5 after an
edital), so under 225.º n.º 4 an appeal lodged on the last day suspends a sanction that is already
producing effects. -/
theorem recurso_after_efeitos (o : Option Nat) (a : Nat) :
    efeitos o a < recursoDeadline o a ∧ recursoDeadline o a - efeitos o a = (if o.isSome then 14 else 5) := by
  cases o <;> simp [efeitos, recursoDeadline] <;> omega

/-- Source: Lei 35/2014 [anexo] art. 191 n.º 3 (vigor 1900-01-01) "A reincidência ocorre quando a infração
é cometida antes de decorrido um ano sobre o dia em que tenha findado o cumprimento de sanção". Days. -/
def reincidente (endPrev commit : Nat) : Bool := decide (endPrev ≤ commit ∧ commit < endPrev + 365)

/-- Source: Lei 35/2014 [anexo] art. 211 n.º 1 (vigor 1900-01-01) preventive suspension "por prazo não
superior a 90 dias"; art. 194 n.º 4 "prazo máximo de cinco dias" for defence against a repreensão. -/
def suspPreventivaMax : Nat := 90

/-- A preventive suspension (pay kept) can last as long as the longest single sanction of suspension. -/
theorem preventiva_eq_max_susp : suspAdm [suspPreventivaMax] ∧ ¬ suspAdm [suspPreventivaMax + 1] := by
  unfold suspAdm suspPreventivaMax; decide

/-! ## 8. Termination by agreement (296.º) -/

/-- Compensation cap in days of base pay, for `d` days of seniority (20 days per year, pro rata).
Source: Lei 35/2014 [anexo] art. 296 n.º 2 (vigor 1900-01-01) "no máximo, a 20 dias de remuneração base por
cada ano completo de antiguidade … b) Em caso de fração de ano, o montante da compensação é calculado
proporcionalmente". Returned ×365 to stay exact. -/
def comp296x365 (d : Nat) : Nat := 20 * d

/-- Ban on new public employment (months), two readings of "quádruplo dos meses da compensação
percebida, calculado com aproximação por excesso"; `c` = compensation in days of base pay (month = 30).
Source: Lei 35/2014 [anexo] art. 296 n.º 4 (vigor 1900-01-01). -/
def banCeilThenTimes4 (c : Nat) : Nat := 4 * ((c + 29) / 30)
def banTimes4ThenCeil (c : Nat) : Nat := (4 * c + 29) / 30

theorem ban296_readings (c : Nat) :
    banTimes4ThenCeil c ≤ banCeilThenTimes4 c ∧ banCeilThenTimes4 c ≤ banTimes4ThenCeil c + 3 := by
  unfold banTimes4ThenCeil banCeilThenTimes4; omega

theorem ban296_gap31 : banCeilThenTimes4 31 = 8 ∧ banTimes4ThenCeil 31 = 5 := by decide

/-- Both readings are monotone in the compensation, and agree on whole months. -/
theorem ban296_mono {a b : Nat} (h : a ≤ b) :
    banCeilThenTimes4 a ≤ banCeilThenTimes4 b ∧ banTimes4ThenCeil a ≤ banTimes4ThenCeil b ∧
    banCeilThenTimes4 (30 * a) = banTimes4ThenCeil (30 * a) := by
  unfold banTimes4ThenCeil banCeilThenTimes4; omega

/-- At the maximum compensation of 20 days/year, every 3 full years of seniority yield (at least) 8 months
of ban under either reading. -/
theorem ban_per_years (y : Nat) : 8 * y ≤ 3 * banTimes4ThenCeil (20 * y) := by
  unfold banTimes4ThenCeil; omega

/-! ## 9. Other deadlines -/

/-- Source: Lei 35/2014 [anexo] art. 97 n.º 1 (vigor 1900-01-01) "A mobilidade tem a duração máxima de 18
meses"; n.º 2 "prorrogado por um período máximo de seis meses"; n.º 3 "Não pode haver lugar, durante o prazo
de um ano, a mobilidade para o mesmo órgão". -/
def mobilidadeAdm (dur : Nat) (concurso : Bool) : Prop := dur ≤ 18 + (if concurso then 6 else 0)

/-- A single mobility lasts at most 24 months (18 + 6 with a pending concurso), so together with the one-year
bar of n.º 3 one mobility cycle fits in 36 months. (Only the per-mobility bound is proved.) -/
theorem mobilidade_cycle (d : Nat) (c : Bool) (h : mobilidadeAdm d c) : d + 12 ≤ 36 := by
  unfold mobilidadeAdm at h; cases c <;> simp at h <;> omega

/-- Source: Lei 35/2014 [anexo] art. 43 n.º 1 (vigor 1900-01-01) "o prazo para aceitação da nomeação é de 20
dias, a contar, de forma contínua, da data da publicitação". -/
def aceitacaoDeadline (pub : Date) : Date := pub.addDays 20

/-- Source: Lei 35/2014 [anexo] art. 66 n.º 1 (vigor 1900-01-01) preference "durante a execução do contrato
ou até 90 dias após a cessação"; n.º 2 "três meses de remuneração base". -/
def preferenciaJanela : Nat := 90

/-! ## 10. Union time credit -/

/-- Members of a union's board with time credit, national rule (`a` = associates).
Source: Lei 35/2014 [anexo] art. 345 n.º 1 (vigor 1900-01-01) "a) … igual ou inferior a 200 associados, um
membro; b) … mais de 200 associados, um membro por cada 200 associados ou fração, até ao limite máximo de 50
membros". -/
def credN1 (a : Nat) : Nat := if a ≤ 200 then 1 else min ((a + 199) / 200) 50

/-- The 200 threshold is seamless: for 1 ≤ a, `credN1 a = min ⌈a/200⌉ 50`; monotone. -/
theorem credit_n1_seamless (a : Nat) (h : 1 ≤ a) : credN1 a = min ((a + 199) / 200) 50 := by
  unfold credN1; split <;> omega

theorem credN1_mono {a b : Nat} (h : a ≤ b) : credN1 a ≤ credN1 b := by
  unfold credN1; split <;> split <;> omega

/-- Per regional/district structure: "um membro por cada 200 associados ou fração correspondente a, pelo
menos, 100 associados" capped at `cap` (20 regional, 7 district).
Source: Lei 35/2014 [anexo] art. 345 n.º 2 a)–b) (vigor 1900-01-01). -/
def credStruct (cap n : Nat) : Nat := min (n / 200 + (if 100 ≤ n % 200 then 1 else 0)) cap

/-- The "fração ≥ 100" rounding gives each structure at most twice the national rate (n/100 instead of
n/200)… -/
theorem regional_le_double (cap n : Nat) : 100 * credStruct cap n ≤ n := by
  unfold credStruct; split <;> omega

/-- … and that bound is attained by splitting into structures of exactly 100 associates: 7 regions of
100 members give 7 credits, while the 700 associates under n.º 1 b) give 4. -/
theorem regional_split_doubles : 7 * credStruct 20 100 = 7 ∧ credN1 700 = 4 := by decide

theorem credStruct_mono (cap : Nat) {a b : Nat} (h : a ≤ b) : credStruct cap a ≤ credStruct cap b := by
  unfold credStruct
  have h1 : a / 200 ≤ b / 200 := Nat.div_le_div_right h
  by_cases e : a / 200 = b / 200
  · have : a % 200 ≤ b % 200 := by omega
    split <;> split <;> omega
  · have : a / 200 + 1 ≤ b / 200 := by omega
    split <;> split <;> omega

/-- Corrected total with the floor of n.º 3 ("não se verifique um número inferior a 1,5 do resultado da
aplicação do disposto na alínea b) do n.º 1, considerando-se … que o limite máximo … é de 100 membros"),
rounding the floor up. `regs` = associates per structure.
Source: Lei 35/2014 [anexo] art. 345 n.ºs 2–3 (vigor 1900-01-01). -/
def credTotal (a : Nat) (cap : Nat) (regs : List Nat) : Nat :=
  let base := credN1 a + (regs.map (credStruct cap)).sum
  let floor := (3 * min ((a + 199) / 200) 100 + 1) / 2
  max base floor

theorem credStruct_le_cap (cap n : Nat) : credStruct cap n ≤ cap := by unfold credStruct; omega

/-- With ≤ 7 regional structures (cap 20) the corrected total never exceeds 190 members; with ≤ 18
district structures (cap 7), 176. -/
theorem credit_total_le190 (a : Nat) (regs : List Nat) (hl : regs.length ≤ 7) :
    credTotal a 20 regs ≤ 190 := by
  have hs : (regs.map (credStruct 20)).sum ≤ 20 * regs.length := by
    clear hl; induction regs with
    | nil => simp
    | cons r t ih => have := credStruct_le_cap 20 r; simp only [List.map_cons, List.sum_cons, List.length_cons]; omega
  have : credN1 a ≤ 50 := by unfold credN1; split <;> omega
  unfold credTotal; simp only; omega

theorem credit_total_le176 (a : Nat) (regs : List Nat) (hl : regs.length ≤ 18) :
    credTotal a 7 regs ≤ 176 := by
  have hs : (regs.map (credStruct 7)).sum ≤ 7 * regs.length := by
    clear hl; induction regs with
    | nil => simp
    | cons r t ih => have := credStruct_le_cap 7 r; simp only [List.map_cons, List.sum_cons, List.length_cons]; omega
  have : credN1 a ≤ 50 := by unfold credN1; split <;> omega
  unfold credTotal; simp only; omega

/-- The floor can bind: 20 000 associates in 7 regions of 2 857–2 858 give 50 + 98 = 148 < 150. -/
theorem credit_floor_binds :
    credN1 20000 + ([2857, 2857, 2857, 2857, 2857, 2857, 2858].map (credStruct 20)).sum = 148 ∧
    credTotal 20000 20 [2857, 2857, 2857, 2857, 2857, 2857, 2858] = 150 := by decide

/-- Municipal alternative, `n` unionized workers in the municipality.
Source: Lei 35/2014 [anexo] art. 345 n.º 5 (vigor 1900-01-01) "a) … 25 a 49 …, um membro; b) 50 a 99 …,
dois; c) 100 a 199 …, três; d) 200 a 499 …, quatro; e) 500 a 999 …, seis; f) 1000 a 1999 …, sete;
g) 2000 a 4999 …, oito; h) 5000 a 9999 …, 10; i) 10 000 ou mais …, 12". -/
def credMunicipal (n : Nat) : Nat :=
  if n < 25 then 0 else if n < 50 then 1 else if n < 100 then 2 else if n < 200 then 3
  else if n < 500 then 4 else if n < 1000 then 6 else if n < 2000 then 7 else if n < 5000 then 8
  else if n < 10000 then 10 else 12

/-- Source: Lei 7/2009 [anexo] art. 468 n.º 2 (vigor 1900-01-01) "a) Em empresa com menos de 50
trabalhadores sindicalizados, um; b) … 50 a 99 …, dois; … i) … 10 000 ou mais …, 12". -/
def credCT468 (n : Nat) : Nat :=
  if n < 50 then 1 else if n < 100 then 2 else if n < 200 then 3
  else if n < 500 then 4 else if n < 1000 then 6 else if n < 2000 then 7 else if n < 5000 then 8
  else if n < 10000 then 10 else 12

/-- The municipal table equals CT 468.º n.º 2 from 25 unionized workers up, and gives nothing below 25
(CT: one member); both are monotone. -/
theorem municipal_vs_ct468 (n : Nat) :
    (25 ≤ n → credMunicipal n = credCT468 n) ∧ (n < 25 → credMunicipal n = 0 ∧ credCT468 n = 1) := by
  constructor
  · intro h; simp only [credMunicipal, credCT468, show ¬ n < 25 by omega, if_false]
  · intro h; simp [credMunicipal, credCT468, h, show n < 50 by omega]

/-- Bracket decomposition of the CT 468.º n.º 2 table. -/
theorem credCT468_bracket (n : Nat) :
    (n < 50 ∧ credCT468 n = 1) ∨ (50 ≤ n ∧ n < 100 ∧ credCT468 n = 2) ∨
    (100 ≤ n ∧ n < 200 ∧ credCT468 n = 3) ∨ (200 ≤ n ∧ n < 500 ∧ credCT468 n = 4) ∨
    (500 ≤ n ∧ n < 1000 ∧ credCT468 n = 6) ∨ (1000 ≤ n ∧ n < 2000 ∧ credCT468 n = 7) ∨
    (2000 ≤ n ∧ n < 5000 ∧ credCT468 n = 8) ∨ (5000 ≤ n ∧ n < 10000 ∧ credCT468 n = 10) ∨
    (10000 ≤ n ∧ credCT468 n = 12) := by
  unfold credCT468
  repeat' split
  all_goals omega

theorem credCT468_mono {a b : Nat} (h : a ≤ b) : credCT468 a ≤ credCT468 b := by
  have := credCT468_bracket a; have := credCT468_bracket b; omega

theorem credMunicipal_mono {a b : Nat} (h : a ≤ b) : credMunicipal a ≤ credMunicipal b := by
  have hm := municipal_vs_ct468
  by_cases ha : a < 25
  · rw [((hm a).2 ha).1]; exact Nat.zero_le _
  · rw [(hm a).1 (by omega), (hm b).1 (by omega)]; exact credCT468_mono h

/-- Monthly credit per member in minutes: "crédito de horas correspondente a quatro dias de trabalho por
mês, que pode utilizar em períodos de meio dia".
Source: Lei 35/2014 [anexo] art. 345 n.º 6 (vigor 1900-01-01); Lei 7/2009 [anexo] art. 468 n.º 1 (vigor
1900-01-01) "quatro dias de trabalho por mês". -/
def creditMinutes (dayLen : Nat) : Nat := 4 * dayLen

/-- With the 7 h day the public credit is 28 h vs 32 h in CT, but as a share of the week it is the same
(4/5 of a week of normal work). -/
theorem credit_share : creditMinutes ltfpDay = 28 * 60 ∧ creditMinutes ctDay = 32 * 60 ∧
    5 * creditMinutes ltfpDay = 4 * ltfpWeek ∧ 5 * creditMinutes ctDay = 4 * ctWeek := by decide

/-- Source: Lei 35/2014 [anexo] art. 346 n.º 2 (vigor 1900-01-01) "até ao limite de 33 faltas por ano";
Lei 7/2009 [anexo] art. 468 n.º 5 (vigor 1900-01-01) "até ao limite de 33 por ano". -/
def faltasSindicais : Nat := 33

end Law.Trabalho.LTFP
