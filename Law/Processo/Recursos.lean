import Law.Common

/-!
# Código de Processo Civil — recursos (arts. 627–702) and special procedures (863–1121)

## (1) What is formalized (text read from `data/dre.sqlite3`, `Lei 41/2013 [anexo]`)
All articles carry the DB's original-text vigor `1900-01-01` unless another vigor is given.
`Law.Processo.Civil` already formalizes 629, 633 n.º 5, 638 n.ºs 1/5/7 (lengths only), 671 n.ºs 1–3,
672 n.º 1, 678 n.º 1 and 689 n.º 1 (length only); those rules are *re-stated* here only where they are
needed to compose with new articles (this file imports only `Law.Common`).
* **Kinds of appeals, trânsito** — 627, 628.
* **Admission** — 630 n.º 1, 637 n.º 2, 641 n.º 2; factual review 662 n.º 4 vs 674 n.º 3.
* **Who may appeal, renúncia, subordinate and joint appeals** — 631 n.ºs 1–3, 632 n.ºs 1–5,
  633 n.ºs 2–4, 634 n.ºs 1–2, 5.
* **Deadlines and their composition** — 637, 638 n.ºs 1–9 (start rules of n.ºs 2–4, response,
  ampliação), 639 n.ºs 3–4, 641 n.ºs 2, 4, 643 (vigor 2026-12-01), 644 n.ºs 2, 4, 646 n.º 2
  (vigor 2026-12-01), 654 n.º 1, 655 n.º 1, 657 n.ºs 1–3, 661 (vigor 2025-10-22), 665 n.º 3,
  671 n.º 4, 677, 678 n.º 2, 687 n.º 1.
* **Effects of appeals** — 647 n.ºs 1, 3, 4, 648 n.º 1, 650 n.ºs 2–3, 676 n.º 1, 678 n.º 3, 693,
  699 n.º 3.
* **Judgment** — 659 n.º 3 (majority, president's casting vote), 687 n.º 4 (¾ quorum of the pleno),
  695 n.ºs 1–3.
* **Revista** — 629 n.º 2 d) / 671 n.º 2 / 672 n.ºs 1–2, 5 (contradiction grounds and their
  interplay), 674 n.º 3 / 682 n.º 2.
* **Uniformização** — 688 n.ºs 1–3, 689, 691, 692 n.º 1, 695 n.ºs 2–3.
* **Revisão** — 696 a)–h), 696-A n.º 1, 697 n.ºs 2–5 (vigor 2020-01-01), 698 n.º 2, 699 n.º 2,
  700 n.ºs 1–2, 701 n.º 1 a)–e), n.º 2 (vigor 2020-01-01), 701-A n.º 1.
* **Eviction (entrega de coisa imóvel arrendada)** — 863 n.ºs 4–5, 864 n.ºs 1–3, 865 n.ºs 1–4,
  with 728 n.º 1 (20-day oposição) re-stated.
* **Acompanhamento de maiores** — 891 n.º 1, 896 n.º 1, 899 n.º 2, 901 (vigor 2019-02-10).
* **Divisão de coisa comum** — 926 n.ºs 1–2, 927 n.ºs 1–2, 929 n.ºs 1–2, 5–6.
* **Alimentos, herança jacente** — 936 n.º 3, 938 n.ºs 1–2, 940 n.º 1.
* **Prestação de contas** — 941, 942 n.ºs 1, 5, 943 n.º 1, 944 n.ºs 4–5, 945 n.º 1, 946 n.º 1,
  949 n.º 1, 952 n.º 2.
* **Notificação para preferência** — 1004 n.º 2, 1028 n.ºs 2–3, 1029 n.ºs 1, 3, 1032 n.ºs 1–3,
  1036 n.º 2, 1037 n.º 1 b)–c).
* **Inventário** — 1104 n.º 1, 1105 n.º 1, 1114 n.º 4, 1115 n.º 1, 1116 n.º 1, 1119 n.ºs 3–4,
  1120 n.º 1 (vigor 2020-01-01).

Units: days are natural numbers on a single time line (continuous counting of CPC 138 n.º 1;
the suspension in the férias judiciais and the roll-forward to the next open day are **not**
modelled — see `Law.Processo.Civil` for those); money in cents; percentages in milli-percent.
Year- and month-based terms (697, 865 n.º 4) are given by an abstract calendar `Cal` satisfying only
monotonicity and a lower bound, so that every theorem holds for any concrete calendar (CC 279).

## (2) FINDINGS
* `ampliacao_absorbed`, `fase_bound`, `fase_tight`: composing 633 n.º 2, 638 n.ºs 1, 5, 7, 8 —
  the parties' written phase of an apelação can last up to 3 × the appeal period (+ notification
  gaps): 120 days in an ordinary case with recorded evidence. When a subordinate appeal is filed,
  the 15-day response to an ampliação (638 n.º 8) can never be the last act (because every 638
  period is ≥ 15 days); without one it can (`ampliacao_can_be_last`).
* `subordinado_never_earlier`, `subordinado_max`: the subordinate appellant's deadline is never
  earlier than its independent one and can be up to twice the appeal period after notification.
* `revelia_cessation_never_shortens` (638 n.º 2): the cessation of revelia moves the start to a
  notification but never shortens the period.
* `recurso_unico_literal_empty`, `recurso_unico_671_nonempty`: in 644 n.º 4 ("a interpor após o
  trânsito", no period stated) the literal application of 638 n.º 1 (30 days *from the notification*
  of the interlocutory decision) gives an **empty window** whenever the interlocutory period is not
  longer than the final decision's; only the reading "counted from the trânsito" is coherent — as
  671 n.º 4 says expressly (with 15 days instead of 30).
* `revista_susp_imp_apelacao_susp`, `route_dependence`, `caucao_lost_at_revista`: effects
  (647, 676, 678 n.º 3): every suspensive revista corresponds to a suspensive apelação, but not
  conversely; a lease-termination judgment keeps its suspensive effect *per saltum* (678 n.º 3
  applies the apelação effects) and loses it if the case goes through the Relação to the STJ.
* `extraordinarios_devolutivos`: neither extraordinary appeal ever suspends (693, 699 n.º 3).
* `tres_juizes_binario`, `tres_juizes_desempate_iff`: with three judges (659 n.º 3) a majority
  always forms on a yes/no question; the president's casting vote is needed iff the three votes
  are pairwise distinct (≥ 3 positions).
* `pleno_maioria_bound`, `pleno_menos_de_metade`: with the ¾ quorum (687 n.º 4) and majority
  voting, a uniformizing judgment needs more than 3/8 of the judges of the civil sections, and can
  indeed be carried by **fewer than half** of them (7 of 16); the 3/8 ratio is approached
  (`pleno_bound_sharp`). Modelling choice: "maioria" = more than half of the judges present.
* `contradicao_relacao_loose_inversion`, `contradicao_strict_no_inversion`: for interlocutory
  acórdãos of the Relação, 671 n.º 2 b) opens the revista only for conflict with the STJ, but
  629 n.º 2 d) ("sempre admissível", hence 671 n.º 2 a)) catches conflicts with another Relação when
  no ordinary appeal lies "por motivo estranho à alçada". If that phrase is read loosely (some
  non-alçada obstacle exists) a conflict with a mere Relação opens the STJ *regardless of value*
  while a conflict with the STJ itself does not — an inversion; under the strict reading (the
  alçada is not an obstacle) there is none.
* `excecional_n5_risk`: if 672 n.º 2 formal rejection precludes 672 n.º 5, asking for revista
  excecional can make a party lose a revista admissible in general terms; under the other reading
  it never can (`excecional_n5_safe`).
* `facto_conflito_iff`: 674 n.º 3 (STJ reviews facts when a binding rule of evidence was breached)
  and 662 n.º 4 (no appeal from the Relação's 662 n.ºs 1–2 decisions) conflict exactly when the
  Relação breached such a rule while exercising its 662 powers (a Boolean identity once each rule
  is encoded as one flag).
* `revisao_cap5` / `revisao_personalidade_unbounded` (697 n.º 2): outside personality rights and
  outside the incapaz case of 697 n.º 4, no revision is ever possible after the five-year limit,
  whatever the trigger date; with personality rights any trigger (ground ≠ g) opens a 60-day window.
* `n4_R60_vacuous_for_g`, `n4_R5_effective_for_g`, `n4_R5_never_shortens`: 697 n.º 4 extends "o
  prazo previsto no n.º 2" for the incapaz of 631 n.º 3 — but 631 n.º 3 concerns only ground g),
  whose interposition period is the 2-year one of 697 n.º 3. Read as the 60-day period, n.º 4 would
  have **no effect at all**; only the reading "the five-year limit" gives it content. (The vacuity
  theorem is a direct consequence of this textual observation, which the model builds in: the
  60-day branch never sees an incapaz. Only the date of acquisition of capacity / change of legal
  representative `c` is modelled, as one parameter.)
* `g_dominates_sixty`: for the same knowledge date, the g) window contains the 60-day window
  (uses the calendar assumption `dias_le_2anos`; an arithmetic comparison of 60 days vs 2 years).
* `revisao_table_consistent`, `revisao_certidao_iff`: the procedural tables of 698 n.º 2, 700 and
  701 are mutually consistent: the grounds tried in processo comum (700 n.º 2: b, d, g) are exactly
  those whose success leads to re-instruction (701 n.º 1 b)) or to annulment of the decision itself
  (701 n.º 2) — not the partial annulments of the termos of 701 n.º 1 c)–d) (ground e)); every
  ground in which the revising court decides itself (701 n.º 1 a)) requires a certidão, and g) is
  the only other one that does. Both are checks over a hand-coded finite table (`decide`).
* `diferimento_decisao_bound`: the eviction-deferral decision (864–865) falls at most 40 days after
  the citation; `deficiencia_cliff`: 60 % incapacity is not enough, 60,001 % is;
  `fundo_liability_bound`: the Fundo's rent liability is at most 5 monthly rents.
* `tornas_net`, `tornas_total`: 929 n.º 2 (division by adjudication with money compensation) gives
  each co-owner exactly the value of its quota, for any quotas. (Bookkeeping consequence of
  defining each torna as value × quota; not a deep property of the text.)
* `saldo_append`, `saldo_receita_mono`: the prestação de contas balance is additive over periods
  (952 n.º 2 annual vs final accounts give the same total) and every (non-negative) receipt
  inscribed (944 n.º 4) moves it in the author's favour. Both are list-sum arithmetic once the
  balance is modelled as receipts − expenses.
* `preferencia_total`: with n successive licitants (1032 n.º 3) the right can be pending for
  30 + 20(n−1) days after the first declaration, not counting the notification delays between
  licitants (closed form for any n ≥ 1).
* `preco_proporcional_le`: the proportional price of 1029 n.º 1 never exceeds the global price.
* `inoficiosa_lacuna_iff`: 1119 n.ºs 3–4 ("exceder metade" / "inferior a metade") leave a gap
  exactly when the reduction equals half the value of the indivisible good, unlike 1115 n.º 1
  ("pelo menos metade"); both ways of closing the gap are coherent total rules.

## (3) Deliberately left out
* Qualitative conditions (what is a "contradição", "relevância jurídica", "razões sociais
  imperiosas", "prudente arbítrio") are Boolean inputs.
* CPC 138–139 calendar mechanics (férias, closed days, grace days), and the court calendar.
* 630 n.º 2, 635–636, 640, 645, 649, 651–653, 656, 658, 660, 663–670, 673, 675, 679–686, 690, 694,
  698 n.º 1,
  702, 891 n.º 2–904 except the listed numbers, 925, 928, 930–935, 937, 939, 947–951 and the
  remaining special procedures (967–1200): procedural steps without quantitative or decidable
  content beyond what is formalized.
-/

namespace Law.Processo.Recursos

/-! ## 1. Kinds of appeals and trânsito em julgado (627, 628) -/

/-- Source: Lei 41/2013 [anexo] art. 627 n.º 2 (vigor 1900-01-01) "sendo ordinários os recursos de
apelação e de revista e extraordinários o recurso para uniformização de jurisprudência e a
revisão". -/
inductive Especie | apelacao | revista | uniformizacao | revisao
  deriving DecidableEq, Repr

def ordinario : Especie → Bool
  | .apelacao | .revista => true
  | _ => false

/-- Source: Lei 41/2013 [anexo] art. 628 (vigor 1900-01-01) "A decisão considera-se transitada em
julgado logo que não seja suscetível de recurso ordinário ou de reclamação." -/
def transitada (cabeOrdinario cabeReclamacao : Bool) : Bool := !cabeOrdinario && !cabeReclamacao

/-- Extraordinary appeals presuppose trânsito: uniformização runs from the trânsito (689 n.º 1),
revisão only of a "decisão transitada em julgado" (696). Source: Lei 41/2013 [anexo] art. 689 n.º 1
(vigor 1900-01-01); art. 696 (vigor 2020-01-01). -/
def pressupoeTransito : Especie → Bool
  | .uniformizacao | .revisao => true
  | _ => false

/-- The classification of 627 n.º 2 coincides with the trânsito requirement of 689/696: exactly the
extraordinary appeals presuppose a decision that is no longer subject to an ordinary appeal. -/
theorem extraordinario_iff_transito (e : Especie) : pressupoeTransito e = !ordinario e := by
  cases e <;> rfl

/-! ## 2. Who may appeal; renúncia and aceitação (631–634) -/

/-- Source: Lei 41/2013 [anexo] art. 632 n.ºs 1, 2, 4 (vigor 1900-01-01) "a renúncia antecipada só
produz efeito se provier de ambas as partes"; "Não pode recorrer quem tiver aceitado a decisão";
"O disposto nos números anteriores não é aplicável ao Ministério Público." -/
def renunciaEficaz (antecipada renunciaA renunciaB : Bool) : Bool :=
  if antecipada then renunciaA && renunciaB else renunciaA

/-- Source: Lei 41/2013 [anexo] art. 631 n.ºs 1–2, 632 n.ºs 1–4 (vigor 1900-01-01): independent
appeal by party A. `prejudicado` = directly and effectively harmed third party (631 n.º 2). -/
def podeRecorrerIndep (mp vencido prejudicado antecipada renA renB aceitou : Bool) : Bool :=
  (vencido || prejudicado) && (mp || (!renunciaEficaz antecipada renA renB && !aceitou))

/-- Source: Lei 41/2013 [anexo] art. 633 n.º 4 (vigor 1900-01-01) "a renúncia ao direito de recorrer
ou a aceitação ... não obsta à interposição do recurso subordinado, desde que a parte contrária
recorra da decisão" (salvo declaração expressa em contrário). -/
def podeRecorrerSubord (vencido contrariaRecorre declaracaoExpressa : Bool) : Bool :=
  vencido && contrariaRecorre && !declaracaoExpressa

/-- A unilateral anticipated renúncia is ineffective: the renouncing party keeps its appeal. -/
theorem renuncia_unilateral_ineficaz (mp vencido aceitou : Bool) :
    podeRecorrerIndep mp vencido false true true false aceitou =
    podeRecorrerIndep mp vencido false false false false aceitou := by
  cases mp <;> cases vencido <;> cases aceitou <;> rfl

/-- The Ministério Público is immune to renúncia and aceitação (632 n.º 4). -/
theorem mp_imune (vencido prejudicado ant rA rB ac : Bool) :
    podeRecorrerIndep true vencido prejudicado ant rA rB ac = (vencido || prejudicado) := by
  simp [podeRecorrerIndep]

/-- 632 n.º 2 vs 633 n.º 4: a vanquished party that accepted the decision loses the independent
appeal but keeps the subordinate one whenever the opponent appeals (absent an express declaration). -/
theorem aceitacao_subordinado (ant rA rB : Bool) :
    podeRecorrerIndep false true false ant rA rB true = false ∧
    podeRecorrerSubord true true false = true := by
  cases ant <;> cases rA <;> cases rB <;> decide

/-- Source: Lei 41/2013 [anexo] art. 633 n.º 3 (vigor 1900-01-01) "Se o primeiro recorrente desistir
do recurso ou este ficar sem efeito ou o tribunal não tomar conhecimento dele, caduca o recurso
subordinado". -/
def subordinadoSubsiste (desistiu semEfeito naoConhecido : Bool) : Bool :=
  !(desistiu || semEfeito || naoConhecido)

/-- Source: Lei 41/2013 [anexo] art. 634 n.ºs 1–2 (vigor 1900-01-01): the appeal benefits a
non-appealing co-party in necessary joinder, upon adhesion, by dependent interest, or as joint
debtor unless the grounds concern only the appellant. -/
def aproveitaComparte (litisNecessario adesao dependente solidario fundamentoPessoal : Bool) : Bool :=
  litisNecessario || adesao || dependente || (solidario && !fundamentoPessoal)

/-- Source: Lei 41/2013 [anexo] art. 634 n.º 5 (vigor 1900-01-01): who may at any time become main
appellant without having adhered. -/
def podeAssumirPrincipal (litisNecessario dependente solidario : Bool) : Bool :=
  litisNecessario || dependente || solidario

/-- Every co-party that 634 n.º 5 allows to take over the appeal is one the appeal already benefits
(634 n.ºs 1–2), except the joint debtor when the grounds are purely personal to the appellant. -/
theorem assumir_implica_aproveita (ln dep sol fp : Bool) (h : podeAssumirPrincipal ln dep sol = true)
    (hfp : sol = true → ln = false → dep = false → fp = false) :
    aproveitaComparte ln false dep sol fp = true := by
  cases ln <;> cases dep <;> cases sol <;> cases fp <;> simp_all [podeAssumirPrincipal, aproveitaComparte]

/-! ## 3. Deadlines (637–646, 671 n.º 4, 677) and their composition -/

/-- Appeal period, re-stated from `Law.Processo.Civil.prazoRecurso`.
Source: Lei 41/2013 [anexo] art. 638 n.ºs 1, 7 (vigor 1900-01-01) "O prazo para a interposição do
recurso é de 30 dias ... reduzindo-se para 15 dias nos processos urgentes e nos casos previstos no
n.º 2 do artigo 644.º e no artigo 677.º"; "ao prazo de interposição e de resposta acrescem 10 dias". -/
def prazoRecurso (reduzido gravada : Bool) : Nat :=
  (if reduzido then 15 else 30) + (if gravada then 10 else 0)

/-- Which appeals have the reduced period.
Source: Lei 41/2013 [anexo] art. 638 n.º 1 (vigor 1900-01-01); art. 677 (vigor 1900-01-01) "Nos
casos previstos no artigo 673.º e nos processos urgentes, o prazo para a interposição de recurso é
de 15 dias." -/
def reduzido (urgente apelacao644n2 revista673 : Bool) : Bool := urgente || apelacao644n2 || revista673

/-- Response to the ampliação. Source: Lei 41/2013 [anexo] art. 638 n.º 8 (vigor 1900-01-01). -/
def prazoAmpliacao : Nat := 15

/-- Every 638 period is between 15 and 40 days. -/
theorem prazoRecurso_range (r g : Bool) : 15 ≤ prazoRecurso r g ∧ prazoRecurso r g ≤ 40 := by
  cases r <;> cases g <;> decide

/-- Start of the period for a revel party not to be notified.
Source: Lei 41/2013 [anexo] art. 638 n.º 2 (vigor 1900-01-01) "o prazo de interposição corre desde a
publicação da decisão, exceto se a revelia da parte cessar antes de decorrido esse prazo, caso em
que ... o prazo começa a correr da data da notificação". `cessa = some (c, n)`: revelia ceased on
day `c`, notification on day `n`. -/
def fimRevel (pub P : Nat) : Option (Nat × Nat) → Nat
  | none => pub + P
  | some (c, n) => if c ≤ pub + P then n + P else pub + P

/-- The cessation of revelia never shortens the period (the notification follows the cessation,
which follows the publication). -/
theorem revelia_cessation_never_shortens (pub P c n : Nat) (hc : pub ≤ c) (hn : c ≤ n) :
    pub + P ≤ fimRevel pub P (some (c, n)) := by
  simp only [fimRevel]; split <;> omega

/-- Subordinate appeal: counted from the notification of the opponent's interposition.
Source: Lei 41/2013 [anexo] art. 633 n.º 2 (vigor 1900-01-01). -/
def fimSubordinado (notifInterposicao P : Nat) : Nat := notifInterposicao + P

/-- The subordinate deadline is never earlier than the independent one (main appeal filed after the
decision's notification `n`, its notification at or after the filing). -/
theorem subordinado_never_earlier (n f m P : Nat) (hf : n ≤ f) (hm : f ≤ m) :
    n + P ≤ fimSubordinado m P := by
  simp [fimSubordinado]; omega

/-- ... and at most twice the period after the notification of the decision, plus the delay `δ`
of the notification of the interposition — attained when the main appeal is filed on its last day. -/
theorem subordinado_max (n f m P δ : Nat) (hf : f ≤ n + P) (hm : m ≤ f + δ) :
    fimSubordinado m P ≤ n + 2 * P + δ := by
  simp [fimSubordinado]; omega

/-- The written phase of an apelação before the 641 despacho, in the worst case: main appeal filed
on the last day; recorrido answers (and may file a subordinate appeal and/or ask for ampliação) in an
identical period (638 n.º 5, 633 n.º 2); the original appellant answers the subordinate appeal in an
identical period, and the ampliação in 15 days (638 n.º 8). `δ` = notification delay.
Source: Lei 41/2013 [anexo] art. 638 n.ºs 1, 5, 7, 8 (vigor 1900-01-01); art. 633 n.º 2
(vigor 1900-01-01); art. 641 n.º 1 (vigor 1900-01-01) "Findos os prazos concedidos às partes". -/
def fimFase (n P δ : Nat) (subord ampl : Bool) : Nat :=
  let resp := n + P + δ + P
  max (if subord then resp + δ + P else resp) (if ampl then resp + δ + prazoAmpliacao else resp)

/-- With a subordinate appeal, the ampliação response is never the last act (every 638 period ≥ 15). -/
theorem ampliacao_absorbed (n δ : Nat) (r g : Bool) :
    fimFase n (prazoRecurso r g) δ true true = fimFase n (prazoRecurso r g) δ true false := by
  have := prazoRecurso_range r g
  simp only [fimFase, prazoAmpliacao, ↓reduceIte, Bool.false_eq_true]; omega

/-- Without a subordinate appeal it is the last act. -/
theorem ampliacao_can_be_last (n δ : Nat) (r g : Bool) :
    fimFase n (prazoRecurso r g) δ false true > fimFase n (prazoRecurso r g) δ false false := by
  simp only [fimFase, prazoAmpliacao, ↓reduceIte, Bool.false_eq_true]; omega

/-- Upper bound on the written phase: 3 periods + 2 notification gaps. -/
theorem fase_bound (n P δ : Nat) (s a : Bool) (hP : 15 ≤ P) :
    fimFase n P δ s a ≤ n + 3 * P + 2 * δ := by
  cases s <;> cases a <;> simp only [fimFase, prazoAmpliacao, ↓reduceIte, Bool.false_eq_true] <;> omega

/-- The bound is attained: 120 days in an ordinary case with recorded evidence (δ = 0). -/
theorem fase_tight (n : Nat) : fimFase n (prazoRecurso false true) 0 true true = n + 120 := by
  simp [fimFase, prazoRecurso, prazoAmpliacao]

/-- Single appeal of interlocutory decisions when the final decision is not appealed.
Source: Lei 41/2013 [anexo] art. 644 n.º 4 (vigor 1900-01-01) "num recurso único, a interpor após o
trânsito da referida decisão" (no period stated). Literal reading: the general 638 n.º 1 period,
counted "a partir da notificação da decisão" (the interlocutory one, notified on day `ni`);
window = days `x` with `t ≤ x ≤ ni + Pi`. -/
def janelaLiteral (t ni Pi x : Nat) : Prop := t ≤ x ∧ x ≤ ni + Pi

/-- Reading counted from the trânsito.
Source: Lei 41/2013 [anexo] art. 671 n.º 4 (vigor 1900-01-01) "num recurso único, a interpor após o
trânsito daquela decisão, no prazo de 15 dias após o referido trânsito". -/
def janelaTransito (t P x : Nat) : Prop := t ≤ x ∧ x ≤ t + P

/-- The final decision (notified on `nf`) becomes final only after its own appeal period `Pf` has run
(628), and interlocutory decisions precede it: the literal window of 644 n.º 4 is empty whenever
the interlocutory period is not longer than the final one. -/
theorem recurso_unico_literal_empty (ni nf Pi Pf t x : Nat) (hn : ni ≤ nf) (hP : Pi ≤ Pf)
    (ht : nf + Pf < t) : ¬ janelaLiteral t ni Pi x := by
  intro ⟨h1, h2⟩; omega

/-- The reading of 671 n.º 4 (15 days from the trânsito) always gives a non-empty window (trivial;
it does not single out the length of the 644 n.º 4 period, which the text does not state). -/
theorem recurso_unico_671_nonempty (t : Nat) : ∃ x, janelaTransito t 15 x ∧ x = t + 15 :=
  ⟨t + 15, ⟨by omega, by omega⟩, rfl⟩

/-- Other periods of the appeal procedure.
Source: Lei 41/2013 [anexo] art. 639 n.ºs 3–4 (vigor 1900-01-01) (aperfeiçoamento 5 / resposta 5);
art. 643 n.ºs 1, 2, 4, 6 (vigor 2026-12-01) (reclamação 10, resposta idêntica, relator 10, subida 10);
art. 646 n.º 2 (vigor 2026-12-01) (5 days); art. 654 n.º 1 (5); art. 655 n.º 1 (10); art. 657 n.ºs
1–3 (projeto 30, vistas 5); art. 665 n.º 3 (10); art. 678 n.º 2 (10); art. 687 n.º 1 (10)
(vigor 1900-01-01); art. 661 n.ºs 1–3 (vigor 2025-10-22) (60 days of substitution). -/
def prazoAperfeicoamento : Nat := 5
def prazoAudicaoEfeito654 : Nat := 5
def prazoAudicaoNaoConhecimento655 : Nat := 10
def prazoAudicaoSubstituicao665 : Nat := 10
def prazoPronunciaPerSaltum678 : Nat := 10
def prazoVistaMP687 : Nat := 10
def prazoInstrucao646 : Nat := 5
def prazoReclamacao643 : Nat := 10
def prazoRelator643 : Nat := 10
def prazoSubida643 : Nat := 10
def prazoProjetoAcordao : Nat := 30
def prazoVista : Nat := 5
def prazoSubstituicao661 : Nat := 60

/-- Reclamação against non-admission (643), worst case from the notification of the despacho to the
arrival of the main case at the superior court: 10 (reclamação) + 10 (resposta, n.º 2) + 10
(relator, n.º 4) + 10 (subida, n.º 6) = 40 days plus notification/distribution gaps `g1 g2 g3`. -/
def fimReclamacao (n g1 g2 g3 : Nat) : Nat :=
  n + prazoReclamacao643 + g1 + prazoReclamacao643 + g2 + prazoRelator643 + g3 + prazoSubida643

theorem reclamacao_bound (n g1 g2 g3 : Nat) :
    fimReclamacao n g1 g2 g3 = n + 40 + g1 + g2 + g3 := by
  simp [fimReclamacao, prazoReclamacao643, prazoRelator643, prazoSubida643]; omega

/-- Vistas to the two adjuntos (657 n.ºs 2–3): simultaneous (5 days) or successive (5 each). The
successive regime doubles the time, the simultaneous one is never slower. -/
def duracaoVistas (simultanea : Bool) : Nat := if simultanea then prazoVista else 2 * prazoVista

theorem vistas_simultanea_le (s : Bool) : duracaoVistas true ≤ duracaoVistas s := by
  cases s <;> decide

/-! ## 3a. Admission despacho (630, 637, 641) and factual review at the STJ (662 n.º 4, 674 n.º 3) -/

/-- Source: Lei 41/2013 [anexo] art. 630 n.º 1 (vigor 1900-01-01) "Não admitem recurso os despachos
de mero expediente nem os proferidos no uso legal de um poder discricionário"; art. 637 n.º 2
(vigor 1900-01-01) conflict-based appeal without a copy of the acórdão fundamento: "sob pena de
imediata rejeição"; art. 641 n.º 2 a)–b) (vigor 1900-01-01) "O requerimento é indeferido quando:
a) Se entenda que a decisão não admite recurso, que este foi interposto fora de prazo ou que o
requerente não tem as condições necessárias para recorrer; b) Não contenha ou junte a alegação do
recorrente ou quando esta não tenha conclusões." -/
def admitido (meroExpediente discricionario recorrivel legitimidade alegacao conclusoes
    conflito copiaFundamento : Bool) (notificacao interposicao P : Nat) : Bool :=
  !meroExpediente && !discricionario && recorrivel && decide (interposicao ≤ notificacao + P) &&
  legitimidade && alegacao && conclusoes && (!conflito || copiaFundamento)

/-- Filing later can only turn an admission into a rejection; a longer period (638 n.º 7) can only
help. -/
theorem admitido_antitone_tempo (a b c d e f g h : Bool) (n x x' P P' : Nat) (hx : x' ≤ x)
    (hP : P ≤ P') (hadm : admitido a b c d e f g h n x P = true) :
    admitido a b c d e f g h n x' P' = true := by
  simp only [admitido, Bool.and_eq_true, decide_eq_true_eq] at hadm ⊢
  obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := hadm
  exact ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, by omega⟩, h5⟩, h6⟩, h7⟩, h8⟩

/-- Source: Lei 41/2013 [anexo] art. 674 n.º 3 (vigor 1900-01-01) "O erro na apreciação das provas e
na fixação dos factos materiais da causa não pode ser objeto de recurso de revista, salvo havendo
ofensa de uma disposição expressa de lei que exija certa espécie de prova ... ou que fixe a força de
determinado meio de prova" (also 682 n.º 2). -/
def stjConheceFacto674 (ofensaProvaVinculada : Bool) : Bool := ofensaProvaVinculada

/-- Source: Lei 41/2013 [anexo] art. 662 n.º 4 (vigor 1900-01-01) "Das decisões da Relação previstas
nos n.os 1 e 2 não cabe recurso para o Supremo Tribunal de Justiça." -/
def stjConheceFacto662 (decisaoRelacao662 : Bool) : Bool := !decisaoRelacao662

/-- The two rules conflict exactly when the Relação, using its 662 powers, breached a binding rule of
evidence: 674 n.º 3 opens the revista, 662 n.º 4 closes it. -/
theorem facto_conflito_iff (ofensa d662 : Bool) :
    (stjConheceFacto674 ofensa != stjConheceFacto662 d662 && ofensa) = (ofensa && d662) := by
  cases ofensa <;> cases d662 <;> rfl

/-! ## 4. Effects of appeals (647–650, 676, 678 n.º 3, 693, 699 n.º 3) -/

inductive Efeito | devolutivo | suspensivo
  deriving DecidableEq, Repr

/-- The first-instance decision appealed. -/
structure DecisaoApelada where
  termo : Bool                  -- põe termo ao processo
  estadoPessoas : Bool
  arrendamento629 : Bool        -- action of 629 n.º 3 a)–b)
  posseCasaHabitacao : Bool
  indeferimentoApenso : Bool
  indeferimentoCautelar : Bool
  multaOuRegisto : Bool         -- 644 n.º 2 e)–f)
  outroCasoLegal : Bool
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 647 n.º 3 a)–f) (vigor 1900-01-01) "Tem efeito suspensivo da
decisão a apelação: a) Da decisão que ponha termo ao processo em ações sobre o estado das pessoas;
b) ... nas ações referidas nas alíneas a) e b) do n.º 3 do artigo 629.º e nas que respeitem à posse
ou à propriedade de casa de habitação; c) ... indeferimento do incidente processado por apenso;
d) ... indefira liminarmente ou não ordene a providência cautelar; e) ... alíneas e) e f) do n.º 2
do artigo 644.º; f) Nos demais casos previstos por lei." -/
def suspensivoLegal (d : DecisaoApelada) : Bool :=
  (d.termo && (d.estadoPessoas || d.arrendamento629 || d.posseCasaHabitacao)) ||
  d.indeferimentoApenso || d.indeferimentoCautelar || d.multaOuRegisto || d.outroCasoLegal

/-- Source: Lei 41/2013 [anexo] art. 647 n.ºs 1, 4 (vigor 1900-01-01) "A apelação tem efeito
meramente devolutivo, exceto ..."; "o recorrente pode requerer ... efeito suspensivo quando a
execução da decisão lhe cause prejuízo considerável e se ofereça para prestar caução, ficando a
atribuição desse efeito condicionada à efetiva prestação da caução". -/
def efeitoApelacao (d : DecisaoApelada) (pedido prejuizo caucaoPrestada : Bool) : Efeito :=
  if suspensivoLegal d then .suspensivo
  else if pedido && prejuizo && caucaoPrestada then .suspensivo else .devolutivo

/-- Source: Lei 41/2013 [anexo] art. 676 n.º 1 (vigor 1900-01-01) "O recurso de revista só tem efeito
suspensivo em questões sobre o estado de pessoas." -/
def efeitoRevista (estadoPessoas : Bool) : Efeito := if estadoPessoas then .suspensivo else .devolutivo

/-- Source: Lei 41/2013 [anexo] art. 678 n.º 3 (vigor 1900-01-01) "O presente recurso é processado
como revista, salvo no que respeita aos efeitos, a que se aplica o disposto para a apelação." -/
def efeitoPerSaltum := efeitoApelacao

/-- Source: Lei 41/2013 [anexo] art. 693 (vigor 1900-01-01) "efeito meramente devolutivo"; art. 699
n.º 3 (vigor 1900-01-01) "O recebimento do recurso não suspende a execução da decisão recorrida." -/
def efeitoExtraordinario : Especie → Option Efeito
  | .uniformizacao => some .devolutivo
  | .revisao => some .devolutivo
  | _ => none

theorem extraordinarios_devolutivos (e : Especie) (h : ordinario e = false) :
    efeitoExtraordinario e = some .devolutivo := by
  cases e <;> simp_all [ordinario, efeitoExtraordinario]

/-- Every suspensive revista of a judgment ending a case corresponds to a suspensive apelação of the
first-instance judgment on the same matter. -/
theorem revista_susp_imp_apelacao_susp (d : DecisaoApelada) (p q c : Bool) (ht : d.termo = true)
    (h : efeitoRevista d.estadoPessoas = .suspensivo) : efeitoApelacao d p q c = .suspensivo := by
  cases he : d.estadoPessoas <;> simp_all [efeitoRevista, efeitoApelacao, suspensivoLegal]

/-- Route dependence: a judgment ending a lease-termination action is suspended on apelação and
per saltum, but the revista of the Relação's acórdão on it is merely devolutive. -/
theorem route_dependence :
    let d : DecisaoApelada := ⟨true, false, true, false, false, false, false, false⟩
    efeitoApelacao d false false false = .suspensivo ∧
    efeitoPerSaltum d false false false = .suspensivo ∧
    efeitoRevista d.estadoPessoas = .devolutivo := by decide

/-- A suspensive effect obtained by caução on apelação (647 n.º 4) never carries to the revista
unless the matter concerns the state of persons. -/
theorem caucao_lost_at_revista (d : DecisaoApelada) (he : d.estadoPessoas = false)
    (h1 : d.arrendamento629 = false) (h2 : d.posseCasaHabitacao = false)
    (h3 : d.indeferimentoApenso = false) (h4 : d.indeferimentoCautelar = false)
    (h5 : d.multaOuRegisto = false) (h6 : d.outroCasoLegal = false) :
    efeitoApelacao d true true true = .suspensivo ∧
    efeitoApelacao d false true true = .devolutivo ∧
    efeitoRevista d.estadoPessoas = .devolutivo := by
  simp [efeitoApelacao, efeitoRevista, suspensivoLegal, he, h1, h2, h3, h4, h5, h6]

/-- Source: Lei 41/2013 [anexo] art. 648 n.º 1 (vigor 1900-01-01) "a atribuição do efeito
suspensivo extingue-se se o recurso estiver parado durante mais de 30 dias por negligência do
apelante". -/
def suspensaoCaucaoSubsiste (diasParado : Nat) (negligencia : Bool) : Bool :=
  !(negligencia && decide (diasParado > 30))

theorem suspensao_cliff : suspensaoCaucaoSubsiste 30 true = true ∧
    suspensaoCaucaoSubsiste 31 true = false := by decide

theorem suspensao_antitone (a b : Nat) (n : Bool) (hab : a ≤ b)
    (h : suspensaoCaucaoSubsiste b n = true) : suspensaoCaucaoSubsiste a n = true := by
  cases n <;> simp_all [suspensaoCaucaoSubsiste] <;> omega

/-- Source: Lei 41/2013 [anexo] art. 650 n.º 2 (vigor 1900-01-01) (caução within 10 days of the 641
despacho, else traslado) and n.º 3 (release if compliance is proved "no prazo de 30 dias a contar do
trânsito em julgado"). -/
def caucaoTempestiva (despacho prestacao : Nat) : Bool := decide (prestacao ≤ despacho + 10)
def caucaoLibertada (absolvido : Bool) (transito cumprimento : Option Nat) : Bool :=
  absolvido || (match transito, cumprimento with
    | some t, some c => decide (c ≤ t + 30)
    | _, _ => false)

/-! ## 5. Judgment: majority, casting vote, pleno quorum (659, 687, 695) -/

/-- Source: Lei 41/2013 [anexo] art. 659 n.º 3 (vigor 1900-01-01) "A decisão é tomada por maioria,
sendo a discussão dirigida pelo presidente, que desempata quando não possa formar-se maioria."
Three judges (relator + two adjuntos, 659 n.º 2) vote for positions (natural-number labels). -/
def haMaioria (a b c : Nat) : Bool := a == b || b == c || a == c

/-- On a yes/no question a majority always forms: the casting vote is never needed. -/
theorem tres_juizes_binario (a b c : Bool) :
    haMaioria a.toNat b.toNat c.toNat = true := by
  cases a <;> cases b <;> cases c <;> decide

/-- The casting vote is needed iff the three votes are pairwise distinct (≥ 3 positions). -/
theorem tres_juizes_desempate_iff (a b c : Nat) :
    haMaioria a b c = false ↔ (a ≠ b ∧ b ≠ c ∧ a ≠ c) := by
  simp [haMaioria, and_assoc]

/-- Source: Lei 41/2013 [anexo] art. 687 n.º 4 (vigor 1900-01-01) "O julgamento só se realiza com a
presença de, pelo menos, três quartos dos juízes em exercício nas secções cíveis"; with 659 n.º 3
majority (applied to the revista by 679 and to uniformização by 695 n.º 1). -/
def plenoDecide (emExercicio presentes votosFavor : Nat) : Bool :=
  decide (4 * presentes ≥ 3 * emExercicio) && decide (presentes ≤ emExercicio) &&
  decide (2 * votosFavor > presentes) && decide (votosFavor ≤ presentes)

/-- A uniformizing judgment is carried by more than 3/8 of the judges in office (modelling choice:
"maioria" = more than half of the judges present). -/
theorem pleno_maioria_bound (n p v : Nat) (h : plenoDecide n p v = true) : 8 * v > 3 * n := by
  simp only [plenoDecide, Bool.and_eq_true, decide_eq_true_eq] at h; omega

/-- ... and can be carried by fewer than half of them: 7 votes out of 16 judges (12 present). -/
theorem pleno_menos_de_metade : plenoDecide 16 12 7 = true ∧ 2 * 7 < 16 := by decide

/-- The 3/8 bound is sharp in the limit: for every `k`, with `8k` judges, `6k` present, `3k+1`
votes suffice (`k ≥ 1`). -/
theorem pleno_bound_sharp (k : Nat) (hk : 1 ≤ k) : plenoDecide (8 * k) (6 * k) (3 * k + 1) = true := by
  simp only [plenoDecide, Bool.and_eq_true, decide_eq_true_eq]; omega

/-! ## 6. Revista: contradiction grounds (629 n.º 2 d), 671 n.º 2, 672) -/

/-- Readings of "por motivo estranho à alçada do tribunal" (629 n.º 2 d)): `estrita` — the alçada is
not an obstacle (the 629 n.º 1 value test passes) and some other obstacle bars the appeal; `lata` —
some non-alçada obstacle exists, whether or not the alçada is also an obstacle. -/
inductive LeituraAlcada | estrita | lata
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 629 n.º 2 d) (vigor 1900-01-01) "Do acórdão da Relação que esteja
em contradição com outro, dessa ou de diferente Relação, ... e do qual não caiba recurso ordinário
por motivo estranho à alçada do tribunal, salvo se tiver sido proferido acórdão de uniformização de
jurisprudência com ele conforme." -/
def via629d (l : LeituraAlcada) (contradRelacao outroObstaculo valorPassa audConforme : Bool) : Bool :=
  contradRelacao && outroObstaculo && !audConforme &&
  (match l with | .estrita => valorPassa | .lata => true)

/-- Revista of an interlocutory acórdão of the Relação (the restriction of 671 n.º 2 is itself the
non-alçada obstacle of 629 n.º 2 d)).
Source: Lei 41/2013 [anexo] art. 671 n.º 2 a)–b) (vigor 1900-01-01) "só podem ser objeto de revista:
a) Nos casos em que o recurso é sempre admissível; b) Quando estejam em contradição com outro, já
transitado em julgado, proferido pelo Supremo Tribunal de Justiça ..."; b) carries no "independentemente
do valor", so the 629 n.º 1 value test (`valorPassa`) applies to it. `sempreOutro` = the other
629 n.º 2 grounds a)–c). -/
def revistaInterlocutoria (l : LeituraAlcada) (sempreOutro contradSTJ contradRelacao valorPassa
    audConforme : Bool) : Bool :=
  sempreOutro || via629d l contradRelacao true valorPassa audConforme ||
  (contradSTJ && !audConforme && valorPassa)

/-- Loose reading: an inversion — conflict with a mere Relação acórdão opens the STJ below the value
threshold, conflict with the STJ itself does not. -/
theorem contradicao_relacao_loose_inversion :
    revistaInterlocutoria .lata false false true false false = true ∧
    revistaInterlocutoria .lata false true false false false = false := by decide

/-- Strict reading: without a 629 n.º 2 a)–c) ground, every revista of an interlocutory acórdão
requires the value test, whichever court the conflicting acórdão comes from. -/
theorem contradicao_strict_no_inversion (cS cR v a : Bool)
    (h : revistaInterlocutoria .estrita false cS cR v a = true) : v = true := by
  cases cS <;> cases cR <;> cases v <;> cases a <;> simp_all [revistaInterlocutoria, via629d]

/-- Under the strict reading, the two contradiction routes together cover conflicts with *any*
Relação or the STJ (once the value test passes and there is no conforming AUJ) — the same range as
672 n.º 1 c) for the dupla conforme. -/
theorem contradicao_strict_cover (cS cR : Bool) (h : cS || cR) :
    revistaInterlocutoria .estrita false cS cR true false = true := by
  cases cS <;> cases cR <;> simp_all [revistaInterlocutoria, via629d]

/-- Source: Lei 41/2013 [anexo] art. 672 n.º 2 (vigor 1900-01-01) "O requerente deve indicar, na sua
alegação, sob pena de rejeição: a) As razões pelas quais ...; b) ...; c) Os aspetos de identidade que
determinam a contradição alegada, juntando cópia do acórdão-fundamento". Grounds invoked and the
corresponding indication made. -/
structure PedidoExcecional where
  invA : Bool
  invB : Bool
  invC : Bool
  indA : Bool
  indB : Bool
  indC : Bool
  deriving DecidableEq, Repr

def formalOk (p : PedidoExcecional) : Bool :=
  (p.invA || p.invB || p.invC) && (!p.invA || p.indA) && (!p.invB || p.indB) && (!p.invC || p.indC)

/-- Whether a 672 n.º 2 formal rejection also precludes the 672 n.º 5 referral. -/
inductive Leitura672 | rejeicaoFinal | n5Sempre
  deriving DecidableEq, Repr

inductive Destino | excecional | geral | rejeitado
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 672 n.ºs 1, 3, 5 (vigor 1900-01-01) "Se entender que, apesar de
não se verificarem os pressupostos da revista excecional, nada obsta à admissibilidade da revista
nos termos gerais, a formação prevista no n.º 3 determina que esta seja apresentada ao relator".
`vA vB vC` = the formation verifies the ground. -/
def destino672 (l : Leitura672) (p : PedidoExcecional) (vA vB vC geralAdmissivel : Bool) : Destino :=
  if formalOk p && ((p.invA && vA) || (p.invB && vB) || (p.invC && vC)) then .excecional
  else if geralAdmissivel && (l == .n5Sempre || formalOk p) then .geral else .rejeitado

/-- Under the reading where n.º 5 always applies, asking for the revista excecional never costs a
revista admissible in general terms. -/
theorem excecional_n5_safe (p : PedidoExcecional) (vA vB vC : Bool) :
    destino672 .n5Sempre p vA vB vC true ≠ .rejeitado := by
  simp only [destino672]; split <;> simp

/-- Under the reading where formal rejection is final, a defective request for revista excecional
can make a party lose a revista that was admissible in general terms. -/
theorem excecional_n5_risk :
    destino672 .rejeicaoFinal ⟨true, false, false, false, false, false⟩ true true true true =
      .rejeitado := by decide

/-! ## 7. Uniformização de jurisprudência (688–695) -/

/-- Source: Lei 41/2013 [anexo] art. 688 n.ºs 1, 3 (vigor 1900-01-01) "quando o Supremo Tribunal de
Justiça proferir acórdão que esteja em contradição com outro anteriormente proferido pelo mesmo
tribunal, no domínio da mesma legislação e sobre a mesma questão fundamental de direito";
"O recurso não é admitido se a orientação perfilhada no acórdão recorrido estiver de acordo com
jurisprudência uniformizada". -/
def admUniformizacao (contradizSTJAnterior mesmaQuestao conformeAUJ : Bool) : Bool :=
  contradizSTJAnterior && mesmaQuestao && !conformeAUJ

/-- An STJ acórdão that decides a question against an existing AUJ (itself an earlier STJ acórdão on
the same question, 687 n.º 5): it contradicts an earlier STJ acórdão and is not in accordance with
the AUJ. Other earlier STJ conflicts are `outra`. -/
def situacaoContraAUJ (contraAUJ outra : Bool) : Bool × Bool :=
  (outra || contraAUJ, false)

theorem contra_auj_opens_uniformizacao (outra : Bool) :
    admUniformizacao (situacaoContraAUJ true outra).1 true (situacaoContraAUJ true outra).2 = true := by
  cases outra <;> rfl

/-- Source: Lei 41/2013 [anexo] art. 689 n.ºs 1–2 (vigor 1900-01-01) "interposto no prazo de 30 dias,
contados do trânsito em julgado do acórdão recorrido"; art. 691 (vigor 1900-01-01) the MP's appeal
when not a party "não tem qualquer influência na decisão desta"; art. 695 n.º 2 (vigor 1900-01-01)
"revoga o acórdão recorrido e substitui-o". -/
def tempestivoUniformizacao (transito x : Nat) : Bool := decide (transito ≤ x ∧ x ≤ transito + 30)

def decisaoNaCausaSubstituida (procedente mpNaoParte : Bool) : Bool := procedente && !mpNaoParte

theorem mp_nao_parte_sem_efeito (proc : Bool) : decisaoNaCausaSubstituida proc true = false := by
  cases proc <;> rfl

/-! ## 8. Revisão (696–702) -/

/-- Source: Lei 41/2013 [anexo] art. 696 a)–h) (vigor 2020-01-01). `e1 e2 e3` = sub-alíneas i)–iii). -/
inductive Fund | a | b | c | d | e1 | e2 | e3 | f | g | h
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 696-A n.º 1 (vigor 2020-01-01): ground h) only if the appellant
did not contribute to the defect and exhausted all means of impugnation. -/
def admH (naoContribuiu esgotou : Bool) : Bool := naoContribuiu && esgotou

/-- Abstract calendar: `anos t k` = end of a `k`-year term from day `t` (CC 279), `dias t n` = end
of an `n`-day procedural period from day `t` (CPC 138). Only monotonicity and lower bounds, plus
the fact that 60 days end no later than two years, are assumed. -/
structure Cal where
  anos : Nat → Nat → Nat
  dias : Nat → Nat → Nat
  anos_ge : ∀ t k, t + 365 * k ≤ anos t k
  anos_mono : ∀ t t' k, t ≤ t' → anos t k ≤ anos t' k
  dias_ge : ∀ t n, t + n ≤ dias t n
  dias_le_2anos : ∀ t, dias t 60 ≤ anos t 2

/-- The two readings of "o prazo previsto no n.º 2" in 697 n.º 4. -/
inductive Leitura697 | cincoAnos | sessentaDias
  deriving DecidableEq, Repr

/-- Five-year limit (none = no limit: personality rights).
Source: Lei 41/2013 [anexo] art. 697 n.º 2 (vigor 2020-01-01) "O recurso não pode ser interposto se
tiverem decorrido mais de cinco anos sobre o trânsito em julgado da decisão, salvo se respeitar a
direitos de personalidade"; n.º 4 "Nos casos previstos na segunda parte do n.º 3 do artigo 631.º,
o prazo previsto no n.º 2 não finda antes de decorrido um ano sobre a aquisição da capacidade".
`incap = some c`: appeal by the incapaz of 631 n.º 3 (only for ground g)), `c` = day of acquisition
of capacity or of the change of legal representative (n.º 4 names both; one parameter stands for
whichever applies). -/
def limite5 (C : Cal) (l : Leitura697) (fund : Fund) (transito : Nat) (pers : Bool)
    (incap : Option Nat) : Option Nat :=
  if pers then none else
  match l, (if fund = .g then incap else none) with
  | .cincoAnos, some c => some (max (C.anos transito 5) (C.anos c 1))
  | _, _ => some (C.anos transito 5)

/-- End of the interposition period.
Source: Lei 41/2013 [anexo] art. 697 n.º 2 (vigor 2020-01-01) "o prazo para a interposição é de 60
dias, contados: a) ... do trânsito em julgado da sentença em que se funda a revisão; b) No caso das
alíneas f) e h) ... desde que a decisão ... se tornou definitiva ...; c) Nos outros casos, desde que o
recorrente obteve o documento ou teve conhecimento do facto"; n.º 3 "No caso da alínea g) ... o prazo
para a interposição do recurso é de dois anos, contados desde o conhecimento da sentença". `k` = the
start day of the relevant alínea. -/
def fimInterposicao (C : Cal) (l : Leitura697) (fund : Fund) (k : Nat) (incap : Option Nat) : Nat :=
  if fund = .g then C.anos k 2 else
  match l, (if fund = .g then incap else none) with
  | .sessentaDias, some c => max (C.dias k 60) (C.anos c 1)
  | _, _ => C.dias k 60

/-- Admissibility in time of a revision filed on day `x` (697 n.º 5 allows filing before the start
day `k`, so no lower bound other than the trânsito is imposed). -/
def revisaoTempestiva (C : Cal) (l : Leitura697) (fund : Fund) (transito k x : Nat) (pers : Bool)
    (incap : Option Nat) : Prop :=
  transito ≤ x ∧ x ≤ fimInterposicao C l fund k incap ∧
  (match limite5 C l fund transito pers incap with | some m => x ≤ m | none => True)

/-- Outside personality rights and the incapaz case, no revision is possible after the five-year
limit, whatever the start day of the 60-day/2-year period. -/
theorem revisao_cap5 (C : Cal) (l : Leitura697) (fund : Fund) (t k x : Nat)
    (hx : C.anos t 5 < x) : ¬ revisaoTempestiva C l fund t k x false none := by
  intro ⟨_, _, h⟩
  cases l <;> simp [limite5] at h <;> omega

/-- With personality rights (and ground ≠ g), any start day `k` after the trânsito opens a window:
filing on day `k` itself is always in time. -/
theorem revisao_personalidade_unbounded (C : Cal) (l : Leitura697) (fund : Fund) (t k : Nat)
    (hk : t ≤ k) (hg : fund ≠ .g) : revisaoTempestiva C l fund t k k true none := by
  refine ⟨hk, ?_, by simp [limite5]⟩
  have := C.dias_ge k 60
  cases l <;> simp [fimInterposicao, hg] <;> omega

/-- 697 n.º 4 read as extending the 60-day period: for ground g) (the only case of 631 n.º 3) it has
no effect whatsoever. Note: this holds by construction — `fimInterposicao` returns the n.º 3 term for
g) before the 60-day branch is reached, so that branch's incapaz extension is unreachable; the
theorem records the textual observation rather than discovering it. -/
theorem n4_R60_vacuous_for_g (C : Cal) (t k x : Nat) (pers : Bool) (c : Nat) :
    revisaoTempestiva C .sessentaDias .g t k x pers (some c) ↔
    revisaoTempestiva C .sessentaDias .g t k x pers none := by
  simp [revisaoTempestiva, fimInterposicao, limite5]

/-- 697 n.º 4 read as extending the five-year limit never shortens anything ... -/
theorem n4_R5_never_shortens (C : Cal) (t k x : Nat) (pers : Bool) (c : Nat)
    (h : revisaoTempestiva C .cincoAnos .g t k x pers none) :
    revisaoTempestiva C .cincoAnos .g t k x pers (some c) := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨h1, by simpa [fimInterposicao] using h2, ?_⟩
  cases pers <;> simp_all [limite5] <;> omega

/-- A concrete calendar (365-day years, plain day counting). -/
def calSimples : Cal where
  anos t k := t + 365 * k
  dias t n := t + n
  anos_ge _ _ := Nat.le_refl _
  anos_mono _ _ _ h := by omega
  dias_ge _ _ := Nat.le_refl _
  dias_le_2anos _ := by omega

/-- ... and does have effect: an incapaz who learns of the sentence 1 800 days after the trânsito and
acquires capacity on day 1 900 can still file on day 1 850 (beyond the 1 825-day limit). -/
theorem n4_R5_effective_for_g :
    revisaoTempestiva calSimples .cincoAnos .g 0 1800 1850 false (some 1900) ∧
    ¬ revisaoTempestiva calSimples .cincoAnos .g 0 1800 1850 false none := by
  simp [revisaoTempestiva, fimInterposicao, limite5, calSimples]

/-- For the same start day, the 2-year g) window contains the 60-day window of the other grounds. -/
theorem g_dominates_sixty (C : Cal) (l : Leitura697) (fund : Fund) (t k x : Nat) (pers : Bool)
    (h : revisaoTempestiva C l fund t k x pers none) : revisaoTempestiva C l .g t k x pers none := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨h1, ?_, ?_⟩
  · have := C.dias_le_2anos k
    by_cases hg : fund = .g
    · subst hg; simpa [fimInterposicao] using h2
    · cases l <;> simp [fimInterposicao, hg] at h2 ⊢ <;> omega
  · cases l <;> cases pers <;> simp_all [limite5]

/-- Procedure after admission.
Source: Lei 41/2013 [anexo] art. 700 n.ºs 1–2 (vigor 1900-01-01) "Nos casos das alíneas b), d) e g)
do artigo 696.º, segue-se ... os termos do processo comum declarativo". -/
def processoComum : Fund → Bool
  | .b | .d | .g => true
  | _ => false

/-- Source: Lei 41/2013 [anexo] art. 698 n.º 2 (vigor 1900-01-01) "Nos casos das alíneas a), c), f) e
g) do artigo 696.º, o recorrente ... apresenta certidão". -/
def exigeCertidao : Fund → Bool
  | .a | .c | .f | .g => true
  | _ => false

inductive Consequencia | novaDecisao | novaInstrucao | anulaECita | anulaPosterior
  | indemnizacao | anulaDecisao
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 701 n.º 1 a)–e), n.º 2 (vigor 2020-01-01). -/
def consequencia : Fund → Consequencia
  | .a | .c | .f => .novaDecisao
  | .b | .d => .novaInstrucao
  | .e1 => .anulaECita
  | .e2 | .e3 => .anulaPosterior
  | .h => .indemnizacao
  | .g => .anulaDecisao

/-- 700 n.º 2 is exactly the set of grounds that, when successful, lead to re-instruction or to the
annulment of the decision itself under 701 n.º 2 (not the annulment of later termos, 701 n.º 1 c)–d)). -/
theorem revisao_table_consistent (x : Fund) :
    processoComum x = true ↔ (consequencia x = .novaInstrucao ∨ consequencia x = .anulaDecisao) := by
  cases x <;> decide

/-- Every ground on which the revising court itself gives a new decision (701 n.º 1 a)) must be
documented by a certidão (698 n.º 2); the converse fails only for g). -/
theorem revisao_certidao_iff (x : Fund) :
    exigeCertidao x = true ↔ (consequencia x = .novaDecisao ∨ x = .g) := by
  cases x <;> decide

/-- Periods. Source: Lei 41/2013 [anexo] art. 699 n.º 2 (vigor 1900-01-01) (resposta 20 dias); art.
701 n.º 1 a), e) (vigor 2020-01-01) (20 / 30 dias); art. 701-A n.º 1 (vigor 2020-01-01) (30 dias). -/
def prazoRespostaRevisao : Nat := 20
def prazoAlegarRevisao : Nat := 20
def prazoPedidoIndemnizacao : Nat := 30
def prazoContraditorioIndemnizacao : Nat := 30

/-! ## 9. Eviction: suspension and deferral (863–865) -/

/-- Source: Lei 41/2013 [anexo] art. 728 n.º 1 (vigor 1900-01-01) "O executado pode opor-se à execução
por embargos no prazo de 20 dias a contar da citação." (re-stated) -/
def prazoOposicao : Nat := 20

/-- Source: Lei 41/2013 [anexo] art. 864 n.º 2 a) (vigor 1900-01-01) "a falta do mesmo se deve a
carência de meios do arrendatário, o que se presume relativamente ao beneficiário de subsídio de
desemprego, de valor igual ou inferior à retribuição mínima mensal garantida, ou de rendimento social
de inserção". Amounts in cents; RMMG a parameter. -/
def presumeCarencia (subsidio : Option Nat) (rsi : Bool) (rmmg : Nat) : Bool :=
  rsi || (match subsidio with | some s => decide (s ≤ rmmg) | none => false)

/-- Source: Lei 41/2013 [anexo] art. 864 n.º 2 b) (vigor 1900-01-01) "portador de deficiência com grau
comprovado de incapacidade superior a 60 %" (milli-percent). -/
def fundamentoDeficiencia (incapacidade : Nat) : Bool := decide (incapacidade > 60000)

/-- Source: Lei 41/2013 [anexo] art. 864 n.ºs 1–2 (vigor 1900-01-01); art. 865 n.º 1 a)–b)
(vigor 1900-01-01): in time (within the oposição period) and on one of the grounds. -/
def diferimentoAdmissivel (citacao pedido : Nat) (faltaRendaPorCarencia : Bool) (incap : Nat) : Bool :=
  decide (pedido ≤ citacao + prazoOposicao) &&
  (faltaRendaPorCarencia || fundamentoDeficiencia incap)

theorem deficiencia_cliff :
    fundamentoDeficiencia 60000 = false ∧ fundamentoDeficiencia 60001 = true := by decide

/-- The presumption is antitone in the subsidy and monotone in the RMMG. -/
theorem presuncao_mono (s s' r r' : Nat) (hs : s' ≤ s) (hr : r ≤ r')
    (h : presumeCarencia (some s) false r = true) : presumeCarencia (some s') false r' = true := by
  simp [presumeCarencia] at *; omega

/-- Source: Lei 41/2013 [anexo] art. 865 n.ºs 2–4 (vigor 1900-01-01): contestação 10 dias; decision
"no prazo máximo de 20 dias a contar da sua apresentação"; "O diferimento não pode exceder o prazo de
cinco meses a contar da data do trânsito em julgado". -/
def prazoContestacaoDiferimento : Nat := 10
def prazoDecisaoDiferimento : Nat := 20
def maxMesesDiferimento : Nat := 5

/-- Composition 728 + 864 n.º 1 + 865 n.º 3: the deferral decision falls at most 40 days after the
citation. -/
theorem diferimento_decisao_bound (cit ped dec : Nat) (inc : Nat) (fc : Bool)
    (h : diferimentoAdmissivel cit ped fc inc = true) (hd : dec ≤ ped + prazoDecisaoDiferimento) :
    dec ≤ cit + 40 := by
  simp [diferimentoAdmissivel, prazoOposicao] at h
  simp [prazoDecisaoDiferimento] at hd; omega

/-- 864 n.º 3 + 865 n.º 4: the Fundo de Socorro Social pays the rents of the deferral period, which
is at most five months: its liability is at most five monthly rents. -/
def responsabilidadeFundo (renda meses : Nat) : Nat := renda * min meses maxMesesDiferimento

theorem fundo_liability_bound (renda meses : Nat) :
    responsabilidadeFundo renda meses ≤ 5 * renda := by
  simp only [responsabilidadeFundo, maxMesesDiferimento]
  rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _)

/-- Source: Lei 41/2013 [anexo] art. 863 n.ºs 4–5 (vigor 1900-01-01): the occupant has 10 days to ask
the judge to confirm the suspension, the judge decides within 5 days. -/
def prazoConfirmacao863 : Nat := 10
def prazoJuiz863 : Nat := 5

/-! ## 10. Acompanhamento de maiores (891–904) -/

/-- Source: Lei 41/2013 [anexo] art. 891 n.º 1 (vigor 2019-02-10) "O processo de acompanhamento de
maior tem carácter urgente"; art. 901 (vigor 2019-02-10) "cabe recurso de apelação". Hence the
reduced 638 n.º 1 period. -/
def prazoRecursoAcompanhamento (gravada : Bool) : Nat := prazoRecurso (reduzido true false false) gravada

theorem acompanhamento_recurso (g : Bool) :
    prazoRecursoAcompanhamento g = if g then 25 else 15 := by cases g <;> rfl

/-- Source: Lei 41/2013 [anexo] art. 896 n.º 1 (vigor 2019-02-10) (resposta 10 dias); art. 899 n.º 2
(vigor 2019-02-10) "internamento nunca superior a um mês". -/
def prazoRespostaBeneficiario : Nat := 10
def maxMesesInternamento : Nat := 1

/-- Source: Lei 41/2013 [anexo] art. 901 (vigor 2019-02-10) "tendo legitimidade o requerente, o
acompanhado e, como assistente, o acompanhante". -/
inductive Legitimado | requerente | acompanhado | acompanhanteAssistente
  deriving DecidableEq, Repr

/-- If the acompanhamento is an "ação sobre o estado das pessoas" (647 n.º 3 a), 676 n.º 1), the
final decision is suspended at both levels; otherwise at neither (without caução). -/
theorem acompanhamento_efeitos (estado : Bool) :
    let d : DecisaoApelada := ⟨true, estado, false, false, false, false, false, false⟩
    efeitoApelacao d false false false = efeitoRevista estado := by
  cases estado <;> decide

/-! ## 11. Divisão de coisa comum (925–930) -/

/-- Source: Lei 41/2013 [anexo] art. 926 n.º 1 (vigor 1900-01-01) (contestar 30 dias); art. 927 n.ºs
1–2 (vigor 1900-01-01) (peritos 10 dias; reclamação 10 dias). -/
def prazoContestarDivisao : Nat := 30
def prazoPeritosDivisao : Nat := 10

/-- Tornas, scaled by the common denominator `D = qa + Σ qs` of the quotas.
Source: Lei 41/2013 [anexo] art. 929 n.º 2 (vigor 1900-01-01) "Sendo a coisa indivisível, a
conferência tem em vista o acordo dos interessados na respetiva adjudicação a algum ou a alguns
deles, preenchendo-se em dinheiro as quotas dos restantes." `V` = value of the thing (cents). -/
def tornas (V : Nat) (qs : List Nat) : List Nat := qs.map (V * ·)

theorem sum_map_mul (V : Nat) (qs : List Nat) : (tornas V qs).sum = V * qs.sum := by
  induction qs with
  | nil => simp [tornas]
  | cons q qs ih => simp [tornas] at *; rw [ih, Nat.mul_add]

/-- Total tornas paid by the adjudicatee (with quota `qa`) are the value of the others' quotas. -/
theorem tornas_total (V qa : Nat) (qs : List Nat) :
    (tornas V qs).sum + V * qa = V * (qa + qs.sum) := by
  rw [sum_map_mul, Nat.mul_add, Nat.add_comm]

/-- Net position of the adjudicatee: exactly the value of its quota (scaled by `D`). -/
theorem tornas_net (V qa : Nat) (qs : List Nat) :
    V * (qa + qs.sum) - (tornas V qs).sum = V * qa := by
  rw [sum_map_mul, Nat.mul_add]; omega

/-- Source: Lei 41/2013 [anexo] art. 929 n.º 6 (vigor 1900-01-01): the claimant may ask for the
adjudication "contanto que deposite imediatamente a importância das tornas que ... tenha de pagar";
the deposit (scaled) is the value of the others' quotas: total minus own quota. -/
def depositoReclamante (V D qr : Nat) : Nat := V * (D - qr)

theorem deposito_antitone (V D q q' : Nat) (h : q ≤ q') :
    depositoReclamante V D q' ≤ depositoReclamante V D q := by
  simp only [depositoReclamante]; exact Nat.mul_le_mul_left _ (by omega)

/-! ## 12. Alimentos, herança jacente (936–940) -/

/-- Source: Lei 41/2013 [anexo] art. 936 n.º 3 (vigor 1900-01-01) (conferência dentro de 10 dias;
contestação 10 dias); art. 938 n.ºs 1–2 (vigor 1900-01-01) (habilitação 30 dias após os éditos;
contestação 15 dias); art. 940 n.º 1 (vigor 1900-01-01) (reclamação de créditos 15 dias). -/
def prazoConferenciaAlimentos : Nat := 10
def prazoContestarAlimentos : Nat := 10
def prazoHabilitacao938 : Nat := 30
def prazoContestarHabilitacao : Nat := 15
def prazoReclamarCreditos940 : Nat := 15

/-- Composition 938 n.ºs 1–2: contesting a habilitação ends 45 days after the end of the éditos
period, whatever the éditos period. -/
theorem habilitacao_contestacao (fimEditos : Nat) :
    fimEditos + prazoHabilitacao938 + prazoContestarHabilitacao = fimEditos + 45 := rfl

/-! ## 13. Prestação de contas (941–952) -/

/-- Source: Lei 41/2013 [anexo] art. 941 (vigor 1900-01-01) "o apuramento e aprovação das receitas
obtidas e das despesas realizadas ... e a eventual condenação no pagamento do saldo"; art. 944 n.º 1
(vigor 1900-01-01) "em forma de conta-corrente ... bem como o respetivo saldo". Positive = owed by the
administrator. -/
def saldo (receitas despesas : List Int) : Int := receitas.sum - despesas.sum

theorem sumInt_append (a b : List Int) : (a ++ b).sum = a.sum + b.sum := by
  induction a with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

/-- Additivity: annual accounts (952 n.º 2) and a single final account give the same total balance. -/
theorem saldo_append (r1 r2 d1 d2 : List Int) :
    saldo (r1 ++ r2) (d1 ++ d2) = saldo r1 d1 + saldo r2 d2 := by
  simp only [saldo, sumInt_append]; omega

/-- Source: Lei 41/2013 [anexo] art. 944 n.º 4 (vigor 1900-01-01) "A inscrição nas contas das verbas de
receita faz prova contra o réu": each inscribed receipt can only increase the balance owed. -/
theorem saldo_receita_mono (x : Int) (hx : 0 ≤ x) (r d : List Int) :
    saldo r d ≤ saldo (x :: r) d := by
  simp [saldo]; omega

/-- Source: Lei 41/2013 [anexo] art. 942 n.ºs 1, 5 (vigor 1900-01-01) (30 / 20 dias); art. 943 n.º 1
(vigor 1900-01-01) (autor 30 dias); art. 944 n.º 5 (vigor 1900-01-01) (pagar o saldo em 10 dias);
art. 945 n.º 1, 946 n.º 1 (vigor 1900-01-01) (contestar 30 dias); art. 949 n.º 1 (vigor 2019-02-10)
(tutor ou acompanhante: 30 dias). -/
def prazoApresentarContas : Nat := 30
def prazoAposDecisao942 : Nat := 20
def prazoAutorContas943 : Nat := 30
def prazoPagarSaldo : Nat := 10
def prazoContestarContas : Nat := 30

/-- Worst case for a provoked account when the defendant contests the obligation and then does not
present: citation → 30 → decision `g` days later → 20 → notification of the default `g'` later →
author's 30 days. -/
def fimContasAutor (cit g g' : Nat) : Nat :=
  cit + prazoApresentarContas + g + prazoAposDecisao942 + g' + prazoAutorContas943

theorem contas_autor_80 (cit g g' : Nat) : fimContasAutor cit g g' = cit + 80 + g + g' := by
  simp [fimContasAutor, prazoApresentarContas, prazoAposDecisao942, prazoAutorContas943]; omega

/-! ## 14. Notificação para preferência (1028–1037) -/

/-- Period to conclude the contract after the declaration, for the `k`-th licitant (k = 0 first).
Source: Lei 41/2013 [anexo] art. 1028 n.º 2 (vigor 1900-01-01) "se nos 20 dias seguintes não for
celebrado o contrato, deve o preferente requerer, nos 10 dias subsequentes ..."; art. 1032 n.º 3
(vigor 1900-01-01) "o prazo de 20 dias fixado no artigo 1029.º fica reduzido a metade". -/
def prazoCelebracao (k : Nat) : Nat := if k = 0 then 20 else 20 / 2
def prazoRequerer1028 : Nat := 10

/-- Source: Lei 41/2013 [anexo] art. 1032 n.º 3 (vigor 1900-01-01) "devolve-se ao interessado que
tiver oferecido o lanço imediatamente inferior, e assim sucessivamente": maximal time with `n`
licitants successively losing the right, excluding the notification delays between licitants
(1032 n.º 3 last part) and the 1029 n.º 3 price-determination proceedings. -/
def duracaoPreferencia : Nat → Nat
  | 0 => 0
  | n + 1 => duracaoPreferencia n + prazoCelebracao n + prazoRequerer1028

theorem preferencia_total (n : Nat) (h : 1 ≤ n) : duracaoPreferencia n = 30 + 20 * (n - 1) := by
  induction n with
  | zero => omega
  | succ m ih =>
    cases m with
    | zero => decide
    | succ m' =>
      simp only [duracaoPreferencia] at *
      have := ih (by omega)
      simp [prazoCelebracao, prazoRequerer1028] at *
      omega

/-- Proportional price of the preferred thing.
Source: Lei 41/2013 [anexo] art. 1029 n.º 1 (vigor 1900-01-01) "requerendo logo a determinação do
preço que deve ser atribuído proporcionalmente à coisa" (determined under art. 1004, response 10
dias, art. 1004 n.º 2). -/
-- Modelling choice: integer (floor) division in cents; the statute fixes no rounding.
def precoProporcional (precoGlobal valorCoisa valorTotal : Nat) : Nat :=
  precoGlobal * valorCoisa / valorTotal

def prazoResposta1004 : Nat := 10

theorem preco_proporcional_le (P vc vt : Nat) (h : vc ≤ vt) : precoProporcional P vc vt ≤ P := by
  unfold precoProporcional
  rcases Nat.eq_zero_or_pos vt with h0 | hpos
  · simp [h0]
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm vt P]; exact Nat.mul_le_mul_left _ h

theorem preco_proporcional_mono (P vc vc' vt : Nat) (h : vc ≤ vc') :
    precoProporcional P vc vt ≤ precoProporcional P vc' vt :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Source: Lei 41/2013 [anexo] art. 1037 n.º 1 b)–c) (vigor 1900-01-01): deposit within 20 days;
show within 30 days after the trânsito that the preference action was brought. -/
def prazoDeposito1037 : Nat := 20
def prazoAcao1037 : Nat := 30

/-- Source: Lei 41/2013 [anexo] art. 1036 n.º 2 (vigor 1900-01-01) "é adjudicado a todos, na proporção
das suas quotas": scaled shares sum to the whole. -/
theorem preferencia_concorrente_total (V : Nat) (qs : List Nat) :
    (tornas V qs).sum = V * qs.sum := sum_map_mul V qs

/-! ## 15. Inventário (1104–1120) -/

/-- Source: Lei 41/2013 [anexo] art. 1115 n.º 1 (vigor 2020-01-01) "comproprietário de, pelo menos,
metade do respetivo valor". -/
def podePedirAdjudicacao (quotaValor valor : Nat) : Bool := decide (2 * quotaValor ≥ valor)

/-- Source: Lei 41/2013 [anexo] art. 1119 n.ºs 3–4 (vigor 2020-01-01) "deve restituir a totalidade do
bem, quando a redução exceder metade do seu valor"; "Se, porém, a redução for inferior a metade do
valor do bem, o legatário ou donatário requerido pode optar pela reposição em dinheiro". -/
inductive Regime1119 | restituicaoTotal | opcaoDinheiro | lacuna
  deriving DecidableEq, Repr

def regime1119 (reducao valor : Nat) : Regime1119 :=
  if 2 * reducao > valor then .restituicaoTotal
  else if 2 * reducao < valor then .opcaoDinheiro else .lacuna

/-- The gap occurs exactly at a reduction of half the value. -/
theorem inoficiosa_lacuna_iff (r v : Nat) : regime1119 r v = .lacuna ↔ 2 * r = v := by
  by_cases h1 : 2 * r > v <;> by_cases h2 : 2 * r < v <;> simp [regime1119, h1, h2] <;> omega

/-- At exactly half, 1115 n.º 1 ("pelo menos metade") applies, whereas 1119 says nothing. -/
theorem metade_1115_vs_1119 (v : Nat) :
    podePedirAdjudicacao v (2 * v) = true ∧ regime1119 v (2 * v) = .lacuna := by
  simp [podePedirAdjudicacao, regime1119]

/-- The two ways of closing the gap (inclusive in n.º 3 or in n.º 4) both give total, monotone
rules: more reduction never moves from restitution back to the money option. -/
def regime1119Fechado (inclusivoTotal : Bool) (r v : Nat) : Regime1119 :=
  match regime1119 r v with
  | .lacuna => if inclusivoTotal then .restituicaoTotal else .opcaoDinheiro
  | x => x

theorem regime1119Fechado_mono (b : Bool) (r r' v : Nat) (h : r ≤ r')
    (hr : regime1119Fechado b r v = .restituicaoTotal) :
    regime1119Fechado b r' v = .restituicaoTotal := by
  by_cases h1 : 2 * r > v <;> by_cases h2 : 2 * r < v <;>
    by_cases h3 : 2 * r' > v <;> by_cases h4 : 2 * r' < v <;>
    cases b <;> simp [regime1119Fechado, regime1119, h1, h2, h3, h4] at hr ⊢ <;> omega

/-- Source: Lei 41/2013 [anexo] art. 1116 n.º 1 (vigor 2020-01-01) "licitar numa pluralidade de verbas
ou lotes cujo valor, no seu conjunto, ultrapasse o necessário para o preenchimento da sua quota". -/
def excessoLicitacao (lances : List Nat) (quota : Nat) : Bool := decide (lances.sum > quota)

/-- Monotone in the lots bid: adding a lot can only create an excess. -/
theorem excesso_mono (l : List Nat) (x q : Nat) (h : excessoLicitacao l q = true) :
    excessoLicitacao (x :: l) q = true := by
  simp [excessoLicitacao] at *; omega

/-- Source: Lei 41/2013 [anexo] art. 1104 n.º 1, 1105 n.º 1 (vigor 2020-01-01) (30 / 30 dias); art.
1114 n.º 4 (vigor 2020-01-01) (avaliação 30 dias); art. 1120 n.º 1 (vigor 2020-01-01) (mapa 20 dias). -/
def prazoOposicaoInventario : Nat := 30
def prazoRespostaInventario : Nat := 30
def prazoAvaliacaoInventario : Nat := 30
def prazoMapaPartilha : Nat := 20


end Law.Processo.Recursos
