import Law.Common

/-!
# Código de Processo Penal, arts. 241–524 — detention, closure of the inquiry, accusation,
# instrução, trial scheduling, special procedures, appeals, execution of fines and prison

## (1) What is formalized (all text read from `data/dre.sqlite3`, act `DL 78/1987`, ctx `corpo`,
path `… > CÓDIGO DE PROCESSO PENAL > …`; latest `vigor` of each article; local re-statements of the
Código Penal from `DL 48/1995 [corpo]`)

This file complements `Law/Processo/Penal.lean` (which already cites arts. 254 n.º 1, 276, 281, 282,
287 n.º 1, 306, 381, 387 n.ºs 1–2, 391-A, 392, 400 n.º 1 d)–f), 411 n.º 1, 413, 432 n.º 1 c)); where one
of those rules is needed here it is re-stated locally with its Source line and marked "re-stated".
* Detention: arts. 255 (flagrante detention by authority / private person; semi-public and private
  crimes), 257 (detention outside flagrante: judge / MP / police own initiative), composed with the
  "detidos em flagrante delito" requirement of art. 381 n.º 1 and the flagrante case of 391-A n.º 3 a).
* Closure of the inquiry: arts. 277 n.º 5, 278, 279 with the art. 287 n.º 1 / 107 n.º 6 terms.
* Accusation: arts. 283 n.º 1, 284 n.º 1, 285 n.ºs 1, 4 with the art. 107 n.º 6 doubling.
* Instrução: arts. 297 n.ºs 1, 3, 300 n.ºs 2, 4, 303 n.º 1, 307 n.º 3, 309 n.º 2, 310 n.ºs 1, 3, measured
  against the art. 306 n.º 1 maximum (re-stated).
* Trial scheduling: arts. 311-A, 311-B n.º 1, 312 n.º 2, 313 n.ºs 1, 4 (with 107 n.º 6); 372 n.º 6, 373 n.º 1.
* Special procedures: sumário 389-A n.º 4, 390 n.º 1, 391; abreviado 391-F, 391-G; sumaríssimo
  395–398.
* Costs/sanctions transcribed without findings: 277 n.º 5, 420 n.º 3, 521-A n.ºs 1–3, 5.
* Appeals: arts. 380-A n.º 1, 391 / 391-G / 310 / 313 n.º 4 / 311-A n.º 5 / 395 n.º 4 / 397 n.º 2 / 399 /
  400 n.º 1 a), b) (appealability as a decision procedure), 400 n.ºs 2–3 (civil part, alçada as a
  parameter), 419 n.ºs 2–3, 438 n.º 1 / 447 n.º 1, 449 n.ºs 1, 3.
* Execution: arts. 479 (counting prison time; two readings of n.º 1 b)), 489–490 (fine payment
  terms), CP arts. 47 n.º 1, 48 n.º 2 → 58 n.º 3, 49 n.º 1, 77 n.º 2, 80 n.º 2 (re-stated).
  **CPP arts. 481 and 484 were revoked** by Lei 115/2009 art. 8 (in force 2010-04-10; the DB row of
  each has `revoked = 1`). The moment of release is now governed by the Código da Execução das Penas
  e Medidas Privativas da Liberdade, `Lei 115/2009 [anexo]` art. 24, whose n.ºs 1–5 repeat 481
  verbatim except that n.º 3 says "deve ter lugar" (481 n.º 3: "pode"); section 9 is sourced to it.
  CPP 484 n.º 3 (plan mandatory after 5 years) has no successor in the CEPMPL (art. 173 has no
  such rule), so section 11 is **historical** (law in force until 2010-04-09).

Units: days (`Nat`) for procedural terms, months for prison sentences, day numbers as in
`Law.Date.toDays` (weekday `(n + 2) % 7`, 0 = Monday). Calendar facts used are proved for every year.

## (2) FINDINGS (proved)
Detention
* `particular_no_sumario`, `particular_no_391A_a`: art. 255 n.º 4 forbids flagrante detention for
  private-accusation crimes, so neither art. 381 (sumário: "detidos em flagrante delito") nor art.
  391-A n.º 3 a) can ever apply to them (`sumario381` omits the 381 n.º 1 b) two-hour hand-over
  condition — an over-approximation, harmless for these negative results); `semipublico_mantem_iff`: for semi-public crimes the
  detention survives iff the complaint is lodged in the act following it.
* `mp_sub_juiz`, `policia_not_sub_juiz_iff`: an MP warrant (art. 257 n.º 1) is always within the
  judge's warrant power, but the police's own-initiative order (n.º 2) is **not**: it is available
  exactly in the cases where the art. 204 danger is not one "que apenas a detenção permita acautelar"
  and no other n.º 1 ground holds — n.º 2 lacks the subsidiarity clause of n.º 1 b).
Inquiry closure and accusation
* `archive_regimes_partition`: after notification of an archiving order every day falls in exactly one
  regime — instrução / hierarchical request (art. 278 n.º 2), superior's own window (278 n.º 1:
  20 days *after* the art. 287 term), reopening only on new evidence (279) — with boundaries at
  20/40 days, or 40/60 under exceptional complexity (107 n.º 6 doubles 287 but not 278).
* `doubling_asymmetry_284_285`: under exceptional complexity art. 107 n.º 6 doubles the assistente's
  10-day term to accuse after the MP (284 n.º 1, which may be "mera adesão") but **not** the 10-day
  term for a private accusation (285 n.º 1), which the assistente must draft alone.
Instrução
* `instr_G_safe_iff`, `instr_S_unsafe`: art. 297 n.º 1 requires the debate date to be fixed "de modo que
  o prazo máximo de duração da instrução possa em qualquer caso ser respeitado". If art. 300 n.º 4
  ("só pode ser adiado uma vez") caps *all* adjournments (reading G), the worst case is date + 20 days
  and the 2-month limit of 306 n.º 1 holds on every calendar iff the debate is set within 39 days of
  receiving the request; if each art. 303 alteration may add its own ≤ 8-day adjournment (reading S),
  no date satisfies 297 n.º 1 in every case. Only reading G is coherent with 297 n.º 1.
Trial scheduling
* `trial_normal_fits`, `trial_complex_fails_iff`, `trial_complex_slack`: from receipt of the
  records, 311-B n.º 1 (20 days to contest, doubled to 40 by 107 n.º 6) plus the 20-day notice of
  313 n.º 1 must fit in the 2-month target of 312 n.º 2. Ordinarily there are ≥ 19 days of slack on
  every calendar; under exceptional complexity the target is **unattainable even with instant
  notifications** for records received in January or February (day ≤ 28) of a common year, and the
  slack is never more than 2 days.
* `deposit_unbounded`: art. 372 n.º 6 (deposit within 10 days, else the sentence is deemed unread and
  re-read within 10 days) sets no limit on repetitions, so the start of the appeal term of
  411 n.º 1 b) has no upper bound.
Special procedures
* `l1_ignores_delivery`, `l1_undefined_iff`, `l2_total`, `l3_undefined`: art. 391 n.º 2 ("Excepto no
  caso previsto no n.º 4 do artigo 389.º-A, o prazo … conta-se a partir da entrega da cópia da
  gravação") is coherent only if "o caso previsto no n.º 4" is the waiver ("salvo se … prescindir")
  inside n.º 4: read as the delivery case itself the rule never uses the delivery date and leaves the
  term without a start when the copy is waived; read as the written-sentence case (n.º 5) it is
  undefined for waived oral sentences.
* `sumario_sub_abreviado`, `abreviado_strict`, `special_sub_comum`: appealability in sumário ⊆
  abreviado ⊆ comum; the only extra in abreviado is the custodial coercive measure (391-G), which the
  literal 391 n.º 1 makes unappealable in sumário.
* `sum_condena_spec`, `sum_opposition_veto`: in sumaríssimo a conviction is always the MP's proposal
  or the judge's alternative accepted by MP *and* defendant, and opposition always sends the case to
  another form. (That the 397 n.º 3 nullity never arises is a property of the model, which encodes
  lawful conduct only; it is not an independent legal finding.)
Appeals
* `civil400_mono`, `civil400_half_cliff`: 400 n.º 2 is monotone in claim and loss with a 1-cent
  cliff at half the alçada, for every alçada.
* `n380A_mono`: the absent-defendant options of art. 380-A only grow with the penalty; the 5-year
  line removes the new-evidence condition for a new trial.
* `president_never_votes_binary`: art. 419 n.º 2's casting vote can never be needed on a yes/no
  question (three voters always form a majority).
* `fixacao_windows_partition`: the parties' 30-day window (438 n.º 1) and the PGR's window
  (447 n.º 1: "transitada em julgado há mais de 30 dias") partition time after res judicata.
* `revisao_d_measure`: art. 449 n.º 3 removes revision only when ground d) is the sole ground.
Execution
* `direct12_eq_year`, `iter_le_direct`, `iter12_shorter`: art. 479 n.º 1 b) "cada mês um período
  que termina no dia correspondente do mês seguinte" read *iteratively* makes a 12-month sentence
  from 31 January end 3 days before a 1-year sentence (n.º 1 a)); read *directly* (k months at once)
  12 months = 1 year for every start date. Iteration is never longer than direct counting.
  `end479_valid`: the end date is always a real date; `year479_not_injective`.
* `xmas_n3_earlier_iff`, `xmas_n3_later_iff`, `xmas_n3_weekend_iff`: CEPMPL art. 24 n.º 3 (ex-CPP
  481 n.º 3; release on the morning of 23 December when the last day is Christmas) advances release
  w.r.t. n.º 2 only when
  25 December falls Tuesday–Saturday; on a Monday it is **later** than n.º 2's previous working day
  (Friday 22) and falls on a Saturday; on Tuesday it falls on a Sunday.
* `sub49_readings_differ_iff`, `sub49_481n5`: CP 49 n.º 1 "reduzido a dois terços" does not say how to
  round; floor and ceiling differ iff the fine days are not a multiple of 3, and the CEPMPL art. 24
  n.º 5 (ex-CPP 481 n.º 5) "≤ 15 days" exemption covers fines up to 23 days (floor) vs 22 days (ceiling).
  `sub49_below_month`: the 49 n.º 1 derogation of CP 41 n.º 1 is operative for every fine ≤ 40 days.
* `discount80_neutral_iff`, `discount80_min_penalizes`: CP 80 n.º 2 ("1 dia de privação da liberdade
  por, pelo menos, 1 dia de multa") is neutral w.r.t. later subsidiary prison iff the ratio is 3/2
  (when the discounted days do not exceed the fine);
  at the minimum ratio 1 a detainee who later does not pay serves strictly more in total.
* `work_cap_only_concurso`: the 480-hour cap (CP 58 n.º 3 via 48 n.º 2) never binds a single fine
  (≤ 360 days, CP 47 n.º 1) but binds unified fines of concurso (CP 77 n.º 2, ≤ 900 days), where the
  hours stop growing while subsidiary prison keeps growing (`work_flat_prison_grows`). Modelling
  choice: "correspondentemente aplicável" is read as one fine day ↦ one hour of work.
* `plan484_at_56` (**historical**: CPP 484 revoked 2010-04-10), `lc_cap_binds`: the CPP 484 n.º 3
  threshold (plan mandatory when imprisoned > 5 years) coincides exactly with the CP 61 n.º 4 threshold (> 6 years) at the 5/6 point; the 5-year
  cap of CP 61 n.º 5 binds at the half point iff the sentence exceeds 10 years, at 2/3 iff > 15
  years, and never at 5/6.

## (3) Deliberately left out
* Non-quantitative content: notícia do crime (241–253), inquiry acts (262–275-A), evidence and
  conduct of the hearing (321–371-A), sentence requirements (374–380), processo de perda (398-A–398-Q),
  appeal grounds/effects/regimes of subida (402, 403, 406–410), revision procedure (450–466), the
  bulk of execution (467–478, 482–488, 492–509) and costs (510–524).
* Judicial holidays (férias judiciais) and the art. 104 / CPC transfer of terms ending on non-working
  days; postal presumptions (art. 113) — all chains are best cases with instant notification, so
  infeasibility findings are robust and feasibility findings are upper bounds on slack.
* The 3- and 4-month variants of art. 306; liberdade condicional procedure beyond 484 n.º 3.
* The UC fines (277 n.º 5: 6–20 UC; 420 n.º 3: 3–10 UC; 521-A: 2–100 UC, +50 %) are transcribed but
  no finding is claimed on them.
-/

namespace Law.Processo.Penal3
open Law

/-! ## 0. Calendar helpers -/

def nextYM (y m : Nat) : Nat × Nat := if m = 12 then (y + 1, 1) else (y, m + 1)

/-- Days from day `d ≤ 28` of month `m` to the same day two months later. All "every calendar"
results below quantify over such start days only (starts on days 29–31 are not covered formally;
by hand they also give windows of 59–62 days). -/
def twoMonths (y m : Nat) : Nat :=
  Date.daysInMonth y m + Date.daysInMonth (nextYM y m).1 (nextYM y m).2

private theorem months12 (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨
    m = 12 := by omega

theorem feb_bounds (y : Nat) : 28 ≤ Date.daysInMonth y 2 ∧ Date.daysInMonth y 2 ≤ 29 := by
  simp only [Date.daysInMonth]; cases Date.isLeap y <;> simp

theorem dim_bounds (y m : Nat) : 28 ≤ Date.daysInMonth y m ∧ Date.daysInMonth y m ≤ 31 := by
  unfold Date.daysInMonth
  split <;> (try split) <;> omega

theorem twoMonths_bounds (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    59 ≤ twoMonths y m ∧ twoMonths y m ≤ 62 := by
  have f0 := feb_bounds y
  rcases months12 m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [twoMonths, nextYM, Date.daysInMonth] at f0 ⊢ <;> omega

/-- A two-month window has exactly 59 days iff it starts in January or February of a common year. -/
theorem twoMonths_59_iff (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    twoMonths y m = 59 ↔ ((m = 1 ∨ m = 2) ∧ Date.isLeap y = false) := by
  rcases months12 m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [twoMonths, nextYM, Date.daysInMonth] <;> cases Date.isLeap y <;> simp

/-! ## 1. Detention (arts. 255, 257) -/

inductive ProcType | publico | semipublico | particular
  deriving DecidableEq, Repr

inductive Detentor | autoridade | pessoa
  deriving DecidableEq, Repr

structure Flagrante where
  /-- "crime punível com pena de prisão" -/
  punivelPrisao : Bool
  tipo : ProcType
  quem : Detentor
  /-- an authority "estiver presente" or "puder ser chamada em tempo útil" -/
  autoridadeDisponivel : Bool
  /-- the complaint is exercised "em acto a ela seguido" -/
  queixaLogo : Bool
  deriving Repr

/-- Who may detain in flagrante delicto.
Source: DL 78/1987 [corpo] art. 255 n.º 1 a), b), n.º 4 (vigor 1900-01-01): "Tratando-se de crime cujo
procedimento dependa de acusação particular, não há lugar a detenção em flagrante delito, mas apenas
à identificação do infractor." -/
def podeDeter (f : Flagrante) : Bool :=
  f.punivelPrisao && f.tipo != .particular &&
    (match f.quem with
     | .autoridade => true
     | .pessoa => !f.autoridadeDisponivel)

/-- Whether the detention is maintained.
Source: DL 78/1987 [corpo] art. 255 n.º 3 (vigor 1900-01-01): "a detenção só se mantém quando, em acto
a ela seguido, o titular do direito respectivo o exercer". -/
def mantem (f : Flagrante) : Bool := podeDeter f && (f.tipo != .semipublico || f.queixaLogo)

/-- Re-stated: sumário needs a person "detid[o] em flagrante delito, nos termos dos artigos 255.º e
256.º" whose detention is maintained, for a crime with prison maximum ≤ 5 years (n.º 1) or above
with the MP's undertaking (n.º 2). Over-approximation: the n.º 1 b) condition (hand-over within two
hours when a private person detained) is not modelled; only negative results are drawn from it. Source: DL 78/1987 [corpo] art. 381 n.ºs 1–2 (vigor 2016-03-01) -/
def sumario381 (f : Flagrante) (maxM : Nat) (mpLe5 : Bool) : Bool :=
  mantem f && (decide (maxM ≤ 60) || mpLe5)

/-- Re-stated: "O agente tenha sido detido em flagrante delito e o julgamento não puder efectuar-se
sob a forma de processo sumário". Source: DL 78/1987 [corpo] art. 391-A n.º 3 a) (vigor 2026-09-01) -/
def abrev391Aa (f : Flagrante) (maxM : Nat) (mpLe5 : Bool) : Bool :=
  podeDeter f && !sumario381 f maxM mpLe5

/-- **Private-accusation crimes never reach the sumário form**, whatever the penalty or detainer. -/
theorem particular_no_sumario (f : Flagrante) (m : Nat) (b : Bool) (h : f.tipo = .particular) :
    sumario381 f m b = false := by
  simp [sumario381, mantem, podeDeter, h]

/-- ... nor the flagrante route of processo abreviado (only 391-A n.º 3 b), c) remain). -/
theorem particular_no_391A_a (f : Flagrante) (m : Nat) (b : Bool) (h : f.tipo = .particular) :
    abrev391Aa f m b = false := by
  simp [abrev391Aa, podeDeter, h]

theorem semipublico_mantem_iff (f : Flagrante) (h : f.tipo = .semipublico) :
    mantem f = true ↔ (podeDeter f = true ∧ f.queixaLogo = true) := by
  simp [mantem, h]

/-- A private person may detain only when no authority is available. -/
theorem pessoa_subsidiaria (f : Flagrante) (h : f.quem = .pessoa) (hd : podeDeter f = true) :
    f.autoridadeDisponivel = false := by
  simp [podeDeter, h] at hd; exact hd.2

structure ForaFlagrante where
  /-- "nos casos em que for admissível prisão preventiva" (art. 202, a parameter here) -/
  ppAdmissivel : Bool
  /-- n.º 1 a): would not appear voluntarily -/
  naoApresentaria : Bool
  /-- n.º 1 b): an art. 204 situation exists in concreto -/
  sit204 : Bool
  /-- n.º 1 b): "que apenas a detenção permita acautelar" -/
  soDetencao : Bool
  /-- n.º 1 c): indispensable for the protection of the victim -/
  protVitima : Bool
  /-- n.º 2 b): "fundado o receio de fuga ou de continuação da actividade criminosa" -/
  fugaOuContinuacao : Bool
  /-- n.º 2 c): urgency and danger in delay -/
  urgencia : Bool
  deriving Repr

/-- Flight / continuation of criminal activity are art. 204 a), c) situations. -/
def ForaFlagrante.wf (x : ForaFlagrante) : Prop := x.fugaOuContinuacao = true → x.sit204 = true

/-- Source: DL 78/1987 [corpo] art. 257 n.º 1 a)–c) (vigor 2010-10-29) -/
def grounds257 (x : ForaFlagrante) : Bool :=
  x.naoApresentaria || (x.sit204 && x.soDetencao) || x.protVitima

/-- "por mandado do juiz ou, nos casos em que for admissível prisão preventiva, do Ministério Público".
Source: DL 78/1987 [corpo] art. 257 n.º 1 (vigor 2010-10-29) -/
def mandadoJuiz (x : ForaFlagrante) : Bool := grounds257 x
/-- Source: DL 78/1987 [corpo] art. 257 n.º 1 (vigor 2010-10-29) -/
def mandadoMP (x : ForaFlagrante) : Bool := x.ppAdmissivel && grounds257 x

/-- Source: DL 78/1987 [corpo] art. 257 n.º 2 a)–c) (vigor 2010-10-29) -/
def ordemPolicia (x : ForaFlagrante) : Bool := x.ppAdmissivel && x.fugaOuContinuacao && x.urgencia

theorem mp_sub_juiz (x : ForaFlagrante) (h : mandadoMP x = true) : mandadoJuiz x = true := by
  simp [mandadoMP, mandadoJuiz] at *; exact h.2

/-- **The police's own-initiative power escapes the judicial subsidiarity test**: police may order a
detention that no judge could warrant exactly when the n.º 1 b) "only detention" clause fails and
no other n.º 1 ground holds. -/
theorem policia_not_sub_juiz_iff (x : ForaFlagrante) (hw : x.wf) :
    (ordemPolicia x = true ∧ mandadoJuiz x = false) ↔
      (ordemPolicia x = true ∧ x.soDetencao = false ∧ x.naoApresentaria = false ∧
        x.protVitima = false) := by
  unfold ForaFlagrante.wf at hw
  cases h1 : x.ppAdmissivel <;> cases h2 : x.fugaOuContinuacao <;> cases h3 : x.urgencia <;>
    cases h4 : x.soDetencao <;> cases h5 : x.naoApresentaria <;> cases h6 : x.protVitima <;>
    cases h7 : x.sit204 <;> simp_all [ordemPolicia, mandadoJuiz, grounds257]

theorem policia_not_sub_juiz_witness :
    ∃ x : ForaFlagrante, x.wf ∧ ordemPolicia x = true ∧ mandadoJuiz x = false :=
  ⟨⟨true, false, true, false, false, true, true⟩, fun _ => rfl, rfl, rfl⟩

/-! ## 2. Closure of the inquiry (arts. 277–279) -/

/-- Re-stated: "A abertura da instrução pode ser requerida no prazo de 20 dias"; art. 107 n.º 6:
"são aumentados em dobro" under exceptional complexity.
Source: DL 78/1987 [corpo] art. 287 n.º 1 (vigor 2026-09-01); art. 107 n.º 6 (vigor 2026-09-01) -/
def rai287 (cx : Bool) : Nat := if cx then 40 else 20

/-- "No prazo de 20 dias a contar da data em que a abertura de instrução já não puder ser requerida"
(not listed in art. 107 n.º 6, hence never doubled).
Source: DL 78/1987 [corpo] art. 278 n.º 1 (vigor 2007-09-15) -/
def hier278 : Nat := 20

/-- Abusive complaint: "uma soma entre 6 UC e 20 UC" (in UC).
Source: DL 78/1987 [corpo] art. 277 n.º 5 (vigor 2007-09-15) -/
def abuso277 : Nat × Nat := (6, 20)

inductive Regime | instrucaoOuPedido | superiorOficioso | soNovasProvas
  deriving DecidableEq, Repr

/-- Regime on day `k` after notification of the archiving order: requests for instrução or for
hierarchical intervention (278 n.º 2 "no prazo previsto para aquele requerimento"); the superior's
own window (278 n.º 1); afterwards reopening only on new evidence.
Source: DL 78/1987 [corpo] arts. 278 n.ºs 1–2 (vigor 2007-09-15), 279 n.º 1 (vigor 1900-01-01) -/
def regime (cx : Bool) (k : Nat) : Regime :=
  if k ≤ rai287 cx then .instrucaoOuPedido
  else if k ≤ rai287 cx + hier278 then .superiorOficioso
  else .soNovasProvas

/-- **Partition of the post-archive timeline**, with the boundaries shifted by complexity. -/
theorem archive_regimes_partition (cx : Bool) (k : Nat) :
    (regime cx k = .instrucaoOuPedido ↔ k ≤ (if cx then 40 else 20)) ∧
    (regime cx k = .superiorOficioso ↔
      ((if cx then 40 else 20) < k ∧ k ≤ (if cx then 60 else 40))) ∧
    (regime cx k = .soNovasProvas ↔ (if cx then 60 else 40) < k) := by
  cases cx <;> simp only [regime, rai287, hier278] <;>
    (by_cases h1 : k ≤ 20 <;> by_cases h2 : k ≤ 40 <;> by_cases h3 : k ≤ 60 <;>
      simp [h1, h2, h3] <;> omega)

/-! ## 3. Accusation (arts. 283–285) -/

/-- "no prazo de 10 dias, deduz acusação". Source: DL 78/1987 [corpo] art. 283 n.º 1 (vigor 2026-09-01) -/
def acc283 : Nat := 10

/-- "Até 10 dias após a notificação da acusação do Ministério Público"; doubled by 107 n.º 6 (which
lists "no n.º 1 do artigo 284.º"). Source: DL 78/1987 [corpo] art. 284 n.º 1 (vigor 2026-09-01);
art. 107 n.º 6 (vigor 2026-09-01) -/
def acc284 (cx : Bool) : Nat := if cx then 20 else 10

/-- "deduza em 10 dias, querendo, acusação particular" — art. 285 is not among the terms of 107 n.º 6.
Source: DL 78/1987 [corpo] art. 285 n.º 1 (vigor 2026-09-01) -/
def acc285 (_cx : Bool) : Nat := 10

/-- "nos cinco dias posteriores à apresentação da acusação particular".
Source: DL 78/1987 [corpo] art. 285 n.º 4 (vigor 2026-09-01) -/
def mp285n4 : Nat := 5

/-- **Doubling asymmetry**: the private accuser never has more time than an adhering assistente, and
strictly less under exceptional complexity. -/
theorem doubling_asymmetry_284_285 (cx : Bool) :
    acc285 cx ≤ acc284 cx ∧ (cx = true → acc285 cx < acc284 cx) := by
  cases cx <;> decide

/-- In a private-accusation case the accusations close at most 15 days after the 285 n.º 1
notification, for every complexity level (no term in the chain is doubled). -/
theorem private_chain (cx : Bool) : acc285 cx + mp285n4 = 15 := by cases cx <;> rfl

/-! ## 4. Instrução: debate and decision (arts. 297–310) vs the art. 306 maximum -/

/-- Re-stated: "dois meses, se houver arguidos presos ou sob obrigação de permanência na habitação".
Source: DL 78/1987 [corpo] art. 306 n.ºs 1, 3 (vigor 1999-01-01) — counted from receipt of the request. -/
def instr306presosMonths : Nat := 2

/-- Notice of the debate "pelo menos cinco dias antes"; witnesses "três dias antes".
Source: DL 78/1987 [corpo] art. 297 n.ºs 3, 4 (vigor 2026-09-01) -/
def notice297 : Nat := 5
/-- "pelo menos três dias antes". Source: DL 78/1987 [corpo] art. 297 n.º 4 (vigor 2026-09-01) -/
def noticeWitness297 : Nat := 3

/-- "a qual não pode exceder em 10 dias a anteriormente fixada"; n.º 4: "só pode ser adiado uma vez".
Source: DL 78/1987 [corpo] art. 300 n.ºs 2, 4 (vigor 1999-01-01) -/
def adj300 : Nat := 10

/-- "um prazo para preparação da defesa não superior a oito dias, com o consequente adiamento do debate".
Source: DL 78/1987 [corpo] art. 303 n.º 1 (vigor 2007-09-15) -/
def prep303 : Nat := 8

/-- "no prazo máximo de 10 dias, o despacho de pronúncia ou de não pronúncia".
Source: DL 78/1987 [corpo] art. 307 n.º 3 (vigor 1900-01-01) -/
def dec307 : Nat := 10

/-- Nullity "arguida no prazo de oito dias". Source: DL 78/1987 [corpo] art. 309 n.º 2 (vigor 1999-01-01) -/
def null309 : Nat := 8

/-- Reading G: art. 300 n.º 4 caps every adjournment of the debate (of either cause) at one.
Worst-case day of the decisão instrutória when the debate is first set on day `D` after receipt. -/
def worstG (D : Nat) : Nat := D + max adj300 prep303 + dec307

/-- Reading S: n.º 4 binds only adjournments of art. 300 n.º 1; each of `k` successive art. 303
alterations brings its own ≤ 8-day adjournment. -/
def worstS (D k : Nat) : Nat := D + adj300 + k * prep303 + dec307

/-- **Reading G is coherent with art. 297 n.º 1**: the 2-month limit with detainees can be met "em
qualquer caso" on every calendar exactly when the debate is first fixed within 39 days. -/
theorem instr_G_safe_iff (D : Nat) :
    (∀ y m, 1 ≤ m → m ≤ 12 → worstG D ≤ twoMonths y m) ↔ D ≤ 39 := by
  constructor
  · intro h
    have := h 2027 1 (by decide) (by decide)
    have e : twoMonths 2027 1 = 59 := by decide
    simp [worstG, adj300, prep303, dec307] at this; omega
  · intro hD y m h1 h2
    have := twoMonths_bounds y m h1 h2
    simp [worstG, adj300, prep303, dec307]; omega

/-- **Reading S makes art. 297 n.º 1 unsatisfiable**: for every first date and every calendar there is
an admissible sequence of alterations that overruns the 2-month limit. -/
theorem instr_S_unsafe (D y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    ∃ k, twoMonths y m < worstS D k := by
  refine ⟨8, ?_⟩
  have := twoMonths_bounds y m h1 h2
  simp [worstS, adj300, prep303, dec307]; omega

/-- The earliest possible debate (the 5-day notice) is always safe under reading G. -/
theorem instr_G_earliest (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : worstG notice297 ≤ twoMonths y m :=
  (instr_G_safe_iff notice297).mpr (by decide) y m h1 h2

/-- Appealability of the decisão instrutória: irrecorrível when it "pronunciar o arguido pelos factos
constantes da acusação do Ministério Público"; n.º 3: the order rejecting the 309 nullity is appealable.
Source: DL 78/1987 [corpo] art. 310 n.ºs 1, 3 (vigor 2007-09-15) -/
def recInstrutoria (pronuncia factosAcusacaoMP : Bool) : Bool := !(pronuncia && factosAcusacaoMP)

/-- A non-pronúncia is always appealable; a pronúncia is appealable iff it departs from the MP's facts
(e.g. after an assistente's request for instrução). -/
theorem recInstrutoria_spec (p f : Bool) :
    (p = false → recInstrutoria p f = true) ∧ (p = true → (recInstrutoria p f = true ↔ f = false)) := by
  cases p <;> cases f <;> decide

/-! ## 5. Trial scheduling (arts. 311-A–313, 372–373) -/

/-- "O arguido, em 20 dias a contar da notificação do despacho referido no artigo anterior, apresenta,
querendo, a contestação"; doubled by 107 n.º 6 ("no n.º 1 do artigo 311.º-B").
Source: DL 78/1987 [corpo] art. 311-B n.º 1 (vigor 2026-09-01); art. 107 n.º 6 (vigor 2026-09-01) -/
def contest311B (cx : Bool) : Nat := if cx then 40 else 20

/-- "pelo menos 20 dias antes da data fixada para a audiência".
Source: DL 78/1987 [corpo] art. 313 n.º 1 (vigor 2022-03-21) -/
def notif313 : Nat := 20

/-- "de modo que entre ela e o dia em que os autos forem recebidos não decorram mais de dois meses";
n.º 1: the presiding judge acts "Findo o prazo previsto no artigo anterior".
Source: DL 78/1987 [corpo] art. 312 n.ºs 1–2 (vigor 2026-09-01) -/
def target312Months : Nat := 2

/-- Best case: the 311-A order is notified on the day the records arrive and the 312 order is
notified on the day the contestação term ends. -/
def minToHearing (cx : Bool) : Nat := contest311B cx + notif313

theorem trial_normal_fits (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    minToHearing false + 19 ≤ twoMonths y m := by
  have := twoMonths_bounds y m h1 h2
  simp [minToHearing, contest311B, notif313]; omega

/-- **Under exceptional complexity the 2-month target of 312 n.º 2 is unattainable** exactly for
records received (day ≤ 28) in January or February of a common year. -/
theorem trial_complex_fails_iff (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    twoMonths y m < minToHearing true ↔ ((m = 1 ∨ m = 2) ∧ Date.isLeap y = false) := by
  have hb := twoMonths_bounds y m h1 h2
  rw [← twoMonths_59_iff y m h1 h2]
  simp [minToHearing, contest311B, notif313]; omega

theorem trial_complex_slack (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    twoMonths y m ≤ minToHearing true + 2 := by
  have := twoMonths_bounds y m h1 h2
  simp [minToHearing, contest311B, notif313]; omega

example : twoMonths 2027 1 < minToHearing true := by decide

/-- "fixa publicamente a data dentro dos 10 dias seguintes para a leitura da sentença".
Source: DL 78/1987 [corpo] art. 373 n.º 1 (vigor 1900-01-01) -/
def leitura373 : Nat := 10

/-- "o depósito pode ser efetuado nos 10 dias subsequentes ao ato de leitura, após os quais, não sendo
efetuado o depósito, tem-se a sentença por não lida, sendo designada nova data para a sua leitura,
que deve ocorrer no prazo de 10 dias". Source: DL 78/1987 [corpo] art. 372 n.º 6 (vigor 2026-09-01) -/
def deposito372 : Nat := 10
/-- "nova data para a sua leitura, que deve ocorrer no prazo de 10 dias". Source: DL 78/1987 [corpo] art. 372 n.º 6 (vigor 2026-09-01) -/
def releitura372 : Nat := 10

/-- Latest lawful deposit day (counted from the close of the hearing) after `n` failed deposits. -/
def latestDeposit (n : Nat) : Nat := leitura373 + n * (deposito372 + releitura372) + deposito372

/-- **No upper bound**: art. 372 n.º 6 does not limit the number of re-readings, so the start of the
30-day appeal term (411 n.º 1 b), from the deposit) can be postponed indefinitely. -/
theorem deposit_unbounded (N : Nat) : ∃ n, N ≤ latestDeposit n :=
  ⟨N, by simp [latestDeposit, leitura373, deposito372, releitura372]; omega⟩

theorem deposit_first_cycle : latestDeposit 0 = 20 := rfl

/-! ## 6. Special procedures -/

/-- (Arts. 391-F and 391-G (vigor 2010-10-29 / 2026-09-01) make 389-A and 391 applicable to processo
abreviado, so the readings below govern both special forms.)
How the oral sentence of art. 389-A was documented: `waived` = all declared "prescindir da
entrega" (n.º 4, "salvo se …"); `written` = written and read (n.º 5). -/
structure Sent389A where
  waived : Bool
  written : Bool
  /-- day of oral pronouncement / reading (411 n.º 1 c)) -/
  pronounced : Nat
  /-- day of deposit (411 n.º 1 b)) -/
  deposit : Nat
  /-- day the copy of the recording was delivered ("no prazo de 48 horas"), meaningful iff not waived -/
  delivery : Nat
  deriving Repr

/-- General art. 411 n.º 1 start: a written sentence from its deposit (b)), an oral one from its
pronouncement (c)). Source: DL 78/1987 [corpo] art. 411 n.º 1 b), c) (vigor 2013-03-23) -/
def start411 (s : Sent389A) : Nat := if s.written then s.deposit else s.pronounced

/-- Source: DL 78/1987 [corpo] art. 391 n.º 2 (vigor 2010-10-29): "Excepto no caso previsto no n.º 4
do artigo 389.º-A, o prazo para interposição do recurso conta-se a partir da entrega da cópia da
gravação da sentença"; art. 389-A n.º 4 (vigor 2013-03-23): "É sempre entregue cópia da gravação …
no prazo de 48 horas, salvo se aqueles expressamente declararem prescindir da entrega".
Reading L1: the excepted case is n.º 4's delivery itself. -/
def startL1 (s : Sent389A) : Option Nat :=
  if !s.waived then some (start411 s)   -- the n.º 4 delivery case: excepted, general 411 rule
  else none                             -- otherwise "from the delivery", which never happens

/-- Reading L2: the excepted case is the waiver ("salvo se … prescindir") within n.º 4. -/
def startL2 (s : Sent389A) : Option Nat :=
  if s.waived then some (start411 s) else some s.delivery

/-- Reading L3: "n.º 4" is taken as an off-by-one reference to the written-sentence case (n.º 5;
already n.º 5 in the Lei 26/2010 text, so this reading presupposes a drafting slip). -/
def startL3 (s : Sent389A) : Option Nat :=
  if s.written then some (start411 s) else if !s.waived then some s.delivery else none

/-- **L1 never uses the delivery date** (the very object of 391 n.º 2) ... -/
theorem l1_ignores_delivery (s : Sent389A) (d : Nat) : startL1 { s with delivery := d } = startL1 s := by
  cases h : s.waived <;> simp [startL1, start411, h]

/-- ... and leaves the term without a start exactly when the copy was waived. -/
theorem l1_undefined_iff (s : Sent389A) : startL1 s = none ↔ s.waived = true := by
  cases h : s.waived <;> simp [startL1, h]

/-- **L2 is total** and counts from the delivery whenever there is one. -/
theorem l2_total (s : Sent389A) :
    (startL2 s).isSome = true ∧ (s.waived = false → startL2 s = some s.delivery) := by
  cases h : s.waived <;> simp [startL2, h]

/-- L3 is undefined for every waived oral sentence. -/
theorem l3_undefined (s : Sent389A) (hw : s.waived = true) (ho : s.written = false) : startL3 s = none := by
  simp [startL3, hw, ho]

/-- "O tribunal só remete os autos … quando: … c) O procedimento se revelar de excecional complexidade".
Source: DL 78/1987 [corpo] art. 390 n.º 1 a)–c) (vigor 2016-03-01) -/
def reenvio390 (inadmissivel diligenciasFalhadas complexo : Bool) : Bool :=
  inadmissivel || diligenciasFalhadas || complexo

/-- Hence a sumário that stays sumário is never "de excecional complexidade", and the doubled appeal
term of art. 107 n.º 6 is never available in it. -/
theorem sumario_never_complex (a b c : Bool) (h : reenvio390 a b c = false) : c = false := by
  cases a <;> cases b <;> cases c <;> simp_all [reenvio390]

inductive Forma | comum | sumario | abreviado | sumarissimo
  deriving DecidableEq, Repr

inductive Decisao
  | sentenca | despachoTermo | coacaoPrivativa | outroDespacho
  | meroExpediente | livreResolucao
  | pronunciaFactosMP | designaAudiencia | despacho311A | rejeicao395 | despacho397
  deriving DecidableEq, Repr

/-- Ordinary appealability.
Sources: DL 78/1987 [corpo] art. 399 n.º 1 (vigor 2026-09-01) "É permitido recorrer … cuja
irrecorribilidade não estiver prevista na lei"; art. 400 n.º 1 a), b) (vigor 2022-03-21); art. 310 n.º 1
(vigor 2007-09-15); art. 313 n.º 4 (vigor 2022-03-21); art. 311-A n.º 5 (vigor 2022-03-21);
art. 395 n.º 4 (vigor 2007-09-15); art. 397 n.º 2 (vigor 2013-03-23) "não admite recurso ordinário";
art. 391 n.º 1 (vigor 2010-10-29) "Em processo sumário só é admissível recurso da sentença ou de
despacho que puser termo ao processo"; art. 391-G (vigor 2026-09-01) "Sem prejuízo do recurso da
aplicação de medidas de coação privativas da liberdade, é correspondentemente aplicável ao processo
abreviado o disposto no artigo 391.º". -/
def recorrivel (f : Forma) (d : Decisao) : Bool :=
  match d with
  | .meroExpediente | .livreResolucao | .pronunciaFactosMP | .designaAudiencia | .despacho311A
  | .rejeicao395 | .despacho397 => false
  | _ =>
    match f with
    | .sumario => d == .sentenca || d == .despachoTermo
    | .abreviado => d == .sentenca || d == .despachoTermo || d == .coacaoPrivativa
    | _ => true

theorem sumario_sub_abreviado (d : Decisao) (h : recorrivel .sumario d = true) :
    recorrivel .abreviado d = true := by
  cases d <;> simp_all [recorrivel]

theorem special_sub_comum (f : Forma) (d : Decisao) (h : recorrivel f d = true) :
    recorrivel .comum d = true := by
  cases f <;> cases d <;> simp_all [recorrivel]

/-- The only decision appealable in abreviado but not in sumário is the custodial coercive measure. -/
theorem abreviado_strict (d : Decisao) :
    (recorrivel .abreviado d = true ∧ recorrivel .sumario d = false) ↔ d = .coacaoPrivativa := by
  cases d <;> simp [recorrivel]

/-- Sumaríssimo (arts. 395–398). Sanctions are coded by naturals; `naoPrivativa` marks the
non-custodial ones (392 n.º 1 requires the proposal to be one). -/
structure Sumarissimo where
  inadmissivel : Bool
  infundado : Bool
  /-- 395 n.º 1 c): proposed sanction "manifestamente insusceptível" -/
  inadequada : Bool
  proposta : Nat
  /-- 395 n.º 2: the judge's alternative sanction -/
  alternativa : Option Nat
  mpConcorda : Bool
  arguidoConcorda : Bool
  /-- 396 n.º 1 b): opposition within 15 days -/
  oposicao : Bool
  deriving Repr

inductive SumOut | reenvio | condena (s : Nat)
  deriving DecidableEq, Repr

/-- "O juiz rejeita o requerimento e reenvia o processo"; n.º 2: alternative sanction "com a
concordância deste e do arguido"; art. 396 n.º 1 b): opposition "no prazo de 15 dias"; art. 397 n.º 1:
without opposition, "procede à aplicação da sanção"; n.º 3: "É nulo o despacho que aplique pena
diferente da proposta ou fixada"; art. 398 n.º 1: with opposition, "ordena o reenvio".
Source: DL 78/1987 [corpo] art. 395 n.ºs 1–2 (vigor 2007-09-15); art. 396 n.º 1 (vigor 1999-01-01);
art. 397 n.ºs 1, 3 (vigor 2013-03-23); art. 398 n.º 1 (vigor 2007-09-15) -/
def sumOutcome (r : Sumarissimo) : SumOut :=
  if r.inadmissivel || r.infundado then .reenvio
  else if r.inadequada then
    match r.alternativa with
    | some s => if r.mpConcorda && r.arguidoConcorda && !r.oposicao then .condena s else .reenvio
    | none => .reenvio
  else if r.oposicao then .reenvio else .condena r.proposta

/-- "para, querendo, se opor no prazo de 15 dias". Source: DL 78/1987 [corpo] art. 396 n.º 1 b) (vigor 1999-01-01) -/
def oposicao396 : Nat := 15

theorem sum_opposition_veto (r : Sumarissimo) (h : r.oposicao = true) : sumOutcome r = .reenvio := by
  unfold sumOutcome; split
  · rfl
  · split
    · split <;> simp_all
    · simp_all

/-- **Every sumaríssimo conviction is the proposal or the agreed alternative**, hence non-custodial
whenever both candidates are. (The model encodes lawful conduct, so the 397 n.º 3 nullity cannot
arise in it by construction.) -/
theorem sum_condena_spec (r : Sumarissimo) (s : Nat) (h : sumOutcome r = .condena s) :
    s = r.proposta ∨ (r.alternativa = some s ∧ r.mpConcorda = true ∧ r.arguidoConcorda = true) := by
  unfold sumOutcome at h
  split at h
  · cases h
  · split at h
    · split at h
      · rename_i s' hs
        split at h
        · rename_i hc
          cases h; simp at hc; exact Or.inr ⟨hs, hc.1.1, hc.1.2⟩
        · cases h
      · cases h
    · split at h
      · cases h
      · cases h; exact Or.inl rfl

theorem sum_noncustodial (P : Nat → Prop) (r : Sumarissimo) (s : Nat) (hp : P r.proposta)
    (ha : ∀ a, r.alternativa = some a → P a) (h : sumOutcome r = .condena s) : P s := by
  rcases sum_condena_spec r s h with rfl | ⟨h1, _, _⟩
  · exact hp
  · exact ha s h1

/-! ## 7. Appeals -/

/-- Civil part: "só é admissível desde que o valor do pedido seja superior à alçada do tribunal
recorrido e a decisão impugnada seja desfavorável para o recorrente em valor superior a metade desta
alçada" (all in cents; the alçada `A` is a parameter). n.º 3: admissible even when the criminal part
is not. Source: DL 78/1987 [corpo] art. 400 n.ºs 2–3 (vigor 2022-03-21) -/
def civil400 (A valor perda : Nat) : Bool := decide (A < valor) && decide (A < 2 * perda)

theorem civil400_mono (A v v' p p' : Nat) (hv : v ≤ v') (hp : p ≤ p') (h : civil400 A v p = true) :
    civil400 A v' p' = true := by
  simp [civil400] at *; omega

/-- **Cliff at half the alçada** (for every even alçada and every admissible claim value). -/
theorem civil400_half_cliff (A v : Nat) (hv : A < v) (he : A % 2 = 0) :
    civil400 A v (A / 2) = false ∧ civil400 A v (A / 2 + 1) = true := by
  simp [civil400]; omega

/-- Absent defendant (art. 334 n.º 3): "a) Interpor recurso da sentença, ou requerer novo julgamento no
caso de apresentar novos meios de prova, se ao crime corresponder pena de multa ou pena de prisão não
superior a cinco anos; b) Interpor recurso da sentença, ou requerer novo julgamento, se ao crime
corresponder pena de prisão superior a cinco anos" (within 15 days).
Source: DL 78/1987 [corpo] art. 380-A n.º 1 (vigor 1900-01-01) -/
def novoJulgamento380A (maxM : Nat) (novasProvas : Bool) : Bool := decide (60 < maxM) || novasProvas
/-- "no prazo de 15 dias". Source: DL 78/1987 [corpo] art. 380-A n.º 1 (vigor 1900-01-01) -/
def prazo380A : Nat := 15

theorem n380A_mono (m m' : Nat) (np : Bool) (h : m ≤ m') (h1 : novoJulgamento380A m np = true) :
    novoJulgamento380A m' np = true := by
  cases np <;> simp [novoJulgamento380A] at * <;> omega

theorem n380A_line (np : Bool) : novoJulgamento380A 60 np = np ∧ novoJulgamento380A 61 np = true := by
  cases np <;> decide

/-- Conference: "o relator e dois juízes-adjuntos"; the president "só vota, para desempatar, quando não
puder formar-se maioria com os votos do relator e dos juízes-adjuntos".
Source: DL 78/1987 [corpo] art. 419 n.ºs 1–2 (vigor 2022-08-02) -/
def majority3 (a b c : Bool) : Option Bool :=
  if (a && b) || (a && c) || (b && c) then some true
  else if (!a && !b) || (!a && !c) || (!b && !c) then some false else none

/-- Source: DL 78/1987 [corpo] art. 419 n.º 2 (vigor 2022-08-02) -/
def presidentVotes (a b c : Bool) : Bool := (majority3 a b c).isNone

/-- **The casting vote is dead letter on yes/no questions.** -/
theorem president_never_votes_binary (a b c : Bool) : presidentVotes a b c = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Judged in conference when "a) … reclamação da decisão sumária; b) A decisão recorrida não conheça, a
final, do objecto do processo; c) Não tiver sido requerida a realização de audiência e não seja
necessário proceder à renovação da prova". Source: DL 78/1987 [corpo] art. 419 n.º 3 (vigor 2022-08-02) -/
def conferencia419 (reclamacao naoFinal audienciaRequerida renovacao : Bool) : Bool :=
  reclamacao || naoFinal || (!audienciaRequerida && !renovacao)

/-- Requesting a hearing (411 n.º 5) guarantees one for an appeal of a final decision with no summary
decision under reclamação. -/
theorem audiencia_guaranteed (r : Bool) : conferencia419 false false true r = false := by
  cases r <;> rfl

/-- "no prazo de 30 dias a contar do trânsito em julgado do acórdão proferido em último lugar".
Source: DL 78/1987 [corpo] art. 438 n.º 1 (vigor 1900-01-01) -/
def fix438 (k : Nat) : Bool := decide (k ≤ 30)

/-- "decisão transitada em julgado há mais de 30 dias". Source: DL 78/1987 [corpo] art. 447 n.º 1
(vigor 1900-01-01) -/
def pgr447 (k : Nat) : Bool := decide (30 < k)

/-- **The two windows partition the time after res judicata**: no gap, no overlap. -/
theorem fixacao_windows_partition (k : Nat) : (fix438 k || pgr447 k) = true ∧ (fix438 k && pgr447 k) = false := by
  simp [fix438, pgr447]; omega

/-- Rejected appeal: "o tribunal condena o recorrente, se não for o Ministério Público, ao pagamento de
uma importância entre três e dez UCs" (in UC). Source: DL 78/1987 [corpo] art. 420 n.º 3 (vigor 2026-09-01) -/
def rej420 : Nat × Nat := (3, 10)

/-- Dilatory acts: "entre 2 UC e 100 UC" (n.º 1), non-subjects "entre 1 UC e 5 UC" (n.º 2), paid "no
prazo de 10 dias" (n.º 3), "acréscimo de 50 %" when unpaid (n.º 5), in UC / days / percent.
Source: DL 78/1987 [corpo] art. 521-A n.ºs 1–3, 5 (vigor 2026-09-01) -/
def dil521A : Nat × Nat := (2, 100)
def dil521An2 : Nat × Nat := (1, 5)
def dil521Aprazo : Nat := 10
def dil521Aacrescimo : Nat := 50

/-- Revision grounds a)–g); "Com fundamento na alínea d) do n.º 1, não é admissível revisão com o único
fim de corrigir a medida concreta da sanção aplicada".
Source: DL 78/1987 [corpo] art. 449 n.ºs 1, 3 (vigor 2007-09-15) -/
structure Revisao where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  f : Bool
  g : Bool
  soMedida : Bool
  deriving Repr

def otherGrounds (r : Revisao) : Bool := r.a || r.b || r.c || r.e || r.f || r.g

def revisao449 (r : Revisao) : Bool := otherGrounds r || (r.d && !r.soMedida)

theorem revisao_d_measure (r : Revisao) :
    (r.d = true ∧ revisao449 r = false) ↔ (r.d = true ∧ r.soMedida = true ∧ otherGrounds r = false) := by
  cases h1 : otherGrounds r <;> cases h2 : r.d <;> cases h3 : r.soMedida <;> simp [revisao449, h1, h2, h3]

/-! ## 8. Execution: counting prison time (art. 479) -/

/-- "A prisão fixada em anos termina no dia correspondente, dentro do último ano, ao do início da
contagem e, se não existir dia correspondente, no último dia do mês".
Source: DL 78/1987 [corpo] art. 479 n.º 1 a) (vigor 1995-12-03) -/
def addYears (t : Date) (n : Nat) : Date :=
  ⟨t.y + n, t.m, min t.d (Date.daysInMonth (t.y + n) t.m)⟩

def monthIdx (t : Date) : Nat := t.y * 12 + (t.m - 1)
def dimIdx (i : Nat) : Nat := Date.daysInMonth (i / 12) (i % 12 + 1)

/-- Reading D of n.º 1 b) ("cada mês um período que termina no dia correspondente do mês seguinte ou,
não o havendo, no último dia do mês"): `k` months jump at once to the corresponding day.
Source: DL 78/1987 [corpo] art. 479 n.º 1 b) (vigor 1995-12-03) -/
def addMonthsDirect (t : Date) (k : Nat) : Date :=
  ⟨(monthIdx t + k) / 12, (monthIdx t + k) % 12 + 1, min t.d (dimIdx (monthIdx t + k))⟩

/-- Reading I: each month is a period ending on the day corresponding to the *previous period's end*. -/
def iterD (d i : Nat) : Nat → Nat
  | 0 => d
  | k + 1 => min (iterD d i k) (dimIdx (i + k + 1))

def addMonthsIter (t : Date) (k : Nat) : Date :=
  ⟨(monthIdx t + k) / 12, (monthIdx t + k) % 12 + 1, iterD t.d (monthIdx t) k⟩

/-- Under reading D, 12 months = 1 year for every start date. -/
theorem direct12_eq_year (t : Date) (h1 : 1 ≤ t.m) (h2 : t.m ≤ 12) :
    addMonthsDirect t 12 = addYears t 1 := by
  have e1 : (t.y * 12 + (t.m - 1) + 12) / 12 = t.y + 1 := by omega
  have e2 : (t.y * 12 + (t.m - 1) + 12) % 12 + 1 = t.m := by omega
  simp only [addMonthsDirect, addYears, monthIdx, dimIdx, e1, e2]

theorem iterD_le (d i k : Nat) : iterD d i k ≤ d := by
  induction k with
  | zero => simp [iterD]
  | succ k ih => simp only [iterD]; omega

/-- Iteration is never longer than direct counting (same month, day ≤). -/
theorem iter_le_direct (t : Date) (k : Nat) (hk : 1 ≤ k) :
    (addMonthsIter t k).y = (addMonthsDirect t k).y ∧ (addMonthsIter t k).m = (addMonthsDirect t k).m ∧
    (addMonthsIter t k).d ≤ (addMonthsDirect t k).d := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [addMonthsIter, addMonthsDirect]
  cases k with
  | zero => omega
  | succ k =>
    simp only [iterD]
    have := iterD_le t.d (monthIdx t) k
    have e : monthIdx t + k + 1 = monthIdx t + (k + 1) := by omega
    rw [e]; omega

/-- **Under reading I a 12-month sentence from 31 January ends 3 days before a 1-year sentence**. -/
theorem iter12_shorter :
    addMonthsIter ⟨2025, 1, 31⟩ 12 = ⟨2026, 1, 28⟩ ∧ addYears ⟨2025, 1, 31⟩ 1 = ⟨2026, 1, 31⟩ ∧
    addMonthsDirect ⟨2025, 1, 31⟩ 12 = ⟨2026, 1, 31⟩ := by decide

theorem iter2_differs :
    addMonthsIter ⟨2025, 1, 31⟩ 2 = ⟨2025, 3, 28⟩ ∧ addMonthsDirect ⟨2025, 1, 31⟩ 2 = ⟨2025, 3, 31⟩ := by
  decide

/-- The art. 479 end dates are always real calendar dates. -/
theorem end479_valid (t : Date) (n k : Nat) (h : t.valid = true) :
    (addYears t n).valid = true ∧ (addMonthsDirect t k).valid = true := by
  simp [Date.valid] at h
  have b1 := dim_bounds (t.y + n) t.m
  have b2 := dim_bounds ((monthIdx t + k) / 12) ((monthIdx t + k) % 12 + 1)
  simp [Date.valid, addYears, addMonthsDirect, dimIdx] at *
  refine ⟨⟨⟨⟨by omega, by omega⟩, by omega⟩, by omega⟩, ⟨⟨by omega, by omega⟩, by omega⟩⟩

/-- Two different start dates end on the same day (29 Feb / 28 Feb 2024 + 1 year). -/
theorem year479_not_injective : addYears ⟨2024, 2, 29⟩ 1 = addYears ⟨2024, 2, 28⟩ 1 := by decide

/-! ## 9. Moment of release (CEPMPL art. 24, ex-CPP art. 481) -/

/-- Weekday of a day number, 0 = Monday (as `Law.Date.weekday`). -/
def wd (n : Nat) : Nat := (n + 2) % 7

theorem wd_spec (t : Date) : wd t.toDays = t.weekday := rfl

/-- "Se o último dia do cumprimento da pena for sábado, domingo ou feriado, a libertação pode ter
lugar no dia útil imediatamente anterior": for `X` = 25 December (national holiday; 24 December is not),
the previous working day. Source: Lei 115/2009 [anexo] art. 24 n.º 2 (vigor 1900-01-01); identical to
the revoked DL 78/1987 [corpo] art. 481 n.º 2 (revoked by Lei 115/2009 art. 8 from 2010-04-10) -/
def prevWorking (X : Nat) : Nat :=
  if wd (X - 1) < 5 then X - 1 else if wd (X - 2) < 5 then X - 2 else X - 3

/-- "Quando … o feriado nacional for o 25 de Dezembro, a libertação deve ter lugar durante a manhã do
dia 23" (revoked CPP 481 n.º 3: "pode"). Source: Lei 115/2009 [anexo] art. 24 n.º 3 (vigor 1900-01-01) -/
def xmas481n3 (X : Nat) : Nat := X - 2

/-- n.º 3 brings release forward w.r.t. n.º 2 exactly when Christmas falls Tuesday–Saturday. -/
theorem xmas_n3_earlier_iff (X : Nat) (h : 3 ≤ X) :
    xmas481n3 X < prevWorking X ↔ (1 ≤ wd X ∧ wd X ≤ 5) := by
  simp [xmas481n3, prevWorking, wd]; split <;> (try split) <;> omega

/-- **On a Monday Christmas, n.º 3 is later than n.º 2** (Saturday 23 vs Friday 22). -/
theorem xmas_n3_later_iff (X : Nat) (h : 3 ≤ X) :
    prevWorking X < xmas481n3 X ↔ wd X = 0 := by
  simp [xmas481n3, prevWorking, wd]; split <;> (try split) <;> omega

/-- n.º 3 releases on a weekend day exactly when Christmas falls on Monday or Tuesday. -/
theorem xmas_n3_weekend_iff (X : Nat) (h : 3 ≤ X) : 5 ≤ wd (xmas481n3 X) ↔ (wd X = 0 ∨ wd X = 1) := by
  simp [xmas481n3, wd]; omega

/-- Both cases occur: Christmas 2028 is a Monday, 2029 a Tuesday. -/
example : wd (Date.toDays ⟨2028, 12, 25⟩) = 0 ∧ wd (Date.toDays ⟨2029, 12, 25⟩) = 1 := by decide

/-- "O disposto nos números anteriores não é aplicável … à prisão subsidiária da multa quando não
tenha duração superior a 15 dias". Source: Lei 115/2009 [anexo] art. 24 n.º 5 (vigor 1900-01-01)
(same rule as the revoked DL 78/1987 art. 481 n.º 5) -/
def exempt481n5 (days : Nat) : Bool := decide (days ≤ 15)

/-! ## 10. Fines: payment, substitution, subsidiary prison (arts. 489–491; CP 47–49, 58, 77, 80) -/

/-- "O prazo de pagamento é de 15 dias a contar da notificação"; art. 490 n.º 1: the substitution
request within the same term; n.º 4: a new 15-day term after refusal.
Source: DL 78/1987 [corpo] art. 489 n.º 2 (vigor 1999-01-01); art. 490 n.ºs 1, 4 (vigor 1999-01-01) -/
def pag489 : Nat := 15
/-- "o prazo de pagamento é de 15 dias a contar da notificação da decisão". Source: DL 78/1987 [corpo] art. 490 n.º 4 (vigor 1999-01-01) -/
def pag490n4 : Nat := 15

/-- Latest end of the voluntary-payment phase (no deferral, 489 n.º 3): request on the last day,
refusal notified on day `r` after it. -/
theorem payment_chain (r : Nat) : pag489 + r + pag490n4 = 30 + r := by simp [pag489, pag490n4]; omega

/-- Re-stated: "sendo, em regra, o limite mínimo de 10 dias e o máximo de 360".
Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15) -/
def fineMin : Nat := 10
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15) -/
def fineMax : Nat := 360

/-- Re-stated: unified fine "não podendo ultrapassar … 900 dias tratando-se de pena de multa".
Source: DL 48/1995 [corpo] art. 77 n.º 2 (vigor 1900-01-01) -/
def fineConcursoMax : Nat := 900

/-- Re-stated: "é cumprida prisão subsidiária pelo tempo correspondente reduzido a dois terços, ainda
que o crime não fosse punível com prisão, não se aplicando, para o efeito, o limite mínimo dos dias de
prisão constante do n.º 1 do artigo 41.º" — rounding unspecified: two readings.
Source: DL 48/1995 [corpo] art. 49 n.º 1 (vigor 1995-10-01) -/
def sub49floor (F : Nat) : Nat := 2 * F / 3
/-- Ceiling reading. Source: DL 48/1995 [corpo] art. 49 n.º 1 (vigor 1995-10-01) -/
def sub49ceil (F : Nat) : Nat := (2 * F + 2) / 3

theorem sub49_readings_differ_iff (F : Nat) : sub49floor F ≠ sub49ceil F ↔ F % 3 ≠ 0 := by
  simp [sub49floor, sub49ceil]; omega

theorem sub49_ceil_minus_floor (F : Nat) : sub49ceil F - sub49floor F ≤ 1 ∧ sub49floor F ≤ sub49ceil F := by
  simp [sub49floor, sub49ceil]; omega

/-- **CEPMPL art. 24 n.º 5 (ex-CPP 481 n.º 5) exemption depends on the rounding**: 23-day fines are covered only under floor. -/
theorem sub49_481n5 (F : Nat) :
    (exempt481n5 (sub49floor F) = true ↔ F ≤ 23) ∧ (exempt481n5 (sub49ceil F) = true ↔ F ≤ 22) := by
  simp [exempt481n5, sub49floor, sub49ceil]; omega

/-- Subsidiary prison ranges: single fines 6/7 … 240 days, unified fines up to 600 days. -/
theorem sub49_range (F : Nat) (h1 : fineMin ≤ F) (h2 : F ≤ fineMax) :
    6 ≤ sub49floor F ∧ sub49ceil F ≤ 240 ∧ 7 ≤ sub49ceil F := by
  simp [fineMin, fineMax, sub49floor, sub49ceil] at *; omega

/-- **The derogation of CP 41 n.º 1 (1-month minimum) is operative**: for every fine of at most 40 days
the subsidiary prison is shorter than any calendar month (< 28 days) under both readings. -/
theorem sub49_below_month (F : Nat) (h : F ≤ 40) : sub49ceil F < 28 ∧ sub49floor F < 28 := by
  simp [sub49floor, sub49ceil]; omega

/-- Re-stated: detention is discounted in a fine "à razão de 1 dia de privação da liberdade por, pelo
menos, 1 dia de multa". Ratio `p/q` fine days per detention day, `p ≥ q`.
Source: DL 48/1995 [corpo] art. 80 n.º 2 (vigor 2007-09-15) -/
def ratioOK (p q : Nat) : Bool := decide (0 < q ∧ q ≤ p)

/-- Total deprivation (×3q, exact) of someone detained `D` days, fined `F` days, who then does not pay:
`D` + 2/3 of the remaining `F − D·p/q`. Compared with `2F/3` (×3q) for an undetained non-payer.
Meaningful only when `D·p ≤ q·F` (the discount does not exceed the fine; otherwise nothing remains
and the formula's negative remainder has no legal sense). -/
def totalX (D F p q : Int) : Int := 3 * q * D + 2 * (q * F - D * p)
/-- Source: DL 48/1995 [corpo] art. 49 n.º 1 (vigor 1995-10-01) (undetained non-payer, ×3q) -/
def baseX (F q : Int) : Int := 2 * q * F

/-- **Neutrality iff the ratio is exactly 3/2.** -/
theorem totalX_sub (D F p q : Int) : totalX D F p q - baseX F q = D * (3 * q - 2 * p) := by
  simp only [totalX, baseX]; grind

theorem discount80_neutral_iff (D F p q : Int) (hD : 0 < D) (_hF : D * p ≤ q * F) :
    totalX D F p q = baseX F q ↔ 2 * p = 3 * q := by
  have e := totalX_sub D F p q
  constructor
  · intro h
    have : D * (3 * q - 2 * p) = 0 := by omega
    rcases Int.mul_eq_zero.mp this with h' | h' <;> omega
  · intro h
    have : 3 * q - 2 * p = 0 := by omega
    rw [this, Int.mul_zero] at e; omega

/-- **At the statutory minimum ratio (1:1) a detainee who later does not pay serves strictly more.** -/
theorem discount80_min_penalizes (D F : Int) (hD : 0 < D) : baseX F 1 < totalX D F 1 1 := by
  simp [totalX, baseX]; omega

/-- Re-stated: "cada dia de prisão fixado na sentença é substituído por uma hora de trabalho, no máximo
de 480 horas", applied to fines by CP 48 n.º 2 ("É correspondentemente aplicável o disposto nos n.os 3
e 4 do artigo 58.º"). Source: DL 48/1995 [corpo] art. 58 n.º 3 (vigor 2017-11-21); art. 48 n.º 2
(vigor 1900-01-01) -/
def workHours (F : Nat) : Nat := min F 480

/-- **The 480-hour cap never binds a single fine but binds unified fines above 480 days.** -/
theorem work_cap_only_concurso (F : Nat) :
    (F ≤ fineMax → workHours F = F) ∧ (480 < F → F ≤ fineConcursoMax → workHours F < F) := by
  simp [workHours, fineMax, fineConcursoMax]; omega

/-- Above 480 days the work alternative is flat while subsidiary prison keeps growing. -/
theorem work_flat_prison_grows (F G : Nat) (h1 : 480 ≤ F) (h2 : F + 3 ≤ G) :
    workHours F = workHours G ∧ sub49floor F < sub49floor G := by
  simp [workHours, sub49floor]; omega

/-! ## 11. Liberdade condicional: CPP 484 n.º 3 (historical) vs CP 61 -/

/-- "O pedido de elaboração do plano é obrigatório sempre que o condenado se encontre preso há mais de
cinco anos" (served time in sixths of a month: > 360). Source: DL 78/1987 [corpo] art. 484 n.º 3
(text of the version in force 1995/1998–2010-04-09; **revoked** by Lei 115/2009 art. 8 with effect from
2010-04-10 — the DB `vigor 2010-04-10` row has `revoked = 1`; no successor rule in the CEPMPL) -/
def planMandatory (servedSixths : Nat) : Bool := decide (360 < servedSixths)

/-- Re-stated: release points at 1/2 (n.º 2), 2/3 (n.º 3), 5/6 (n.º 4: "o condenado a pena de prisão
superior a 6 anos é colocado em liberdade condicional logo que houver cumprido cinco sextos da pena");
duration "até ao máximo de cinco anos" (n.º 5). Sentence `P` months; `r`/6 of it remaining at release (3 at 1/2, 2 at 2/3, 1 at 5/6).
Source: DL 48/1995 [corpo] art. 61 n.ºs 2–5 (vigor 2021-12-24) -/
def mandatory61n4 (P : Nat) : Bool := decide (72 < P)
/-- Source: DL 48/1995 [corpo] art. 61 n.º 5 (vigor 2021-12-24) -/
def lcCapBinds (r P : Nat) : Bool := decide (60 * 6 < r * P)

/-- (Historical.) **The two thresholds coincided**: at the 5/6 point the plan is mandatory iff release is mandatory. -/
theorem plan484_at_56 (P : Nat) : planMandatory (5 * P) = mandatory61n4 P := by
  simp [planMandatory, mandatory61n4]; omega

/-- The 5-year cap binds at 1/2 iff P > 10 years, at 2/3 iff P > 15 years, never at 5/6 (P ≤ 25 y). -/
theorem lc_cap_binds (P : Nat) (h : P ≤ 300) :
    (lcCapBinds 3 P = true ↔ 120 < P) ∧ (lcCapBinds 2 P = true ↔ 180 < P) ∧ lcCapBinds 1 P = false := by
  simp [lcCapBinds]; omega

end Law.Processo.Penal3
