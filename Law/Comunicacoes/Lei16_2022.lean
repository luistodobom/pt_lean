import Law.Common

/-!
# Lei das Comunicações Eletrónicas (Lei 16/2022, anexo) — spectrum terms, lock-in and
# early-termination charges, device unlocking, outages, suspension timeline, portability,
# coimas, periodic penalties and the ANACOM financial contribution

## What is formalized (source: `Lei 16/2022 [anexo]`, consolidated text in `data/dre.sqlite3`;
vigor 1900-01-01 = original text unless stated)

* Spectrum: art. 40.º n.ºs 4, 5, 6 (≥ 15-year broadband rights, 20-year predictability, evaluation
  at most two years before the term), art. 41.º n.ºs 1, 7 (renewal request 18 months – 5 years before
  the term, answer within 6 months), art. 42.º n.ºs 6–8 (45 working days, tacit non-opposition,
  10-wd extendable opinions), art. 45.º n.ºs 2, 3, 5 (30 months + ≤ 30 months), art. 37.º n.º 5 and
  art. 54.º n.º 8 (decision periods).
* Consumer contracts: art. 131.º n.ºs 2, 3 (lock-in ≤ 24 months), art. 132.º n.º 1, art. 133.º n.ºs
  1 d), 2, 3 (20 % income drop), art. 135.º n.ºs 3, 5, art. 136.º n.ºs 3, 4 a)/b) i)–iii) (cap on
  early-termination charges), art. 137.º n.º 4, art. 138.º n.º 1, art. 139.º n.ºs 1–5 (device
  unlocking), art. 140.º n.º 6, art. 141.º n.ºs 4, 6, 7 (portability).
* Non-payment: art. 127.º n.ºs 2, 5 (non-consumers), art. 128.º n.ºs 1–3, 6, 7, 9 (consumers).
* Outages: art. 129.º n.ºs 1, 5 vs art. 113.º n.º 1 l).
* Sanctions: art. 178.º n.ºs 2 (consumer items bb)–mm)), 3 a), 9, 10–12 (frames), 13, 16;
  art. 179.º n.º 1 (accessory sanctions and their cross-references); art. 180.º n.º 4;
  art. 181.º n.ºs 1, 4, 5; art. 182.º n.º 3; art. 183.º n.ºs 3, 4 (sanção pecuniária compulsória).
  General regime re-stated locally: `Lei 99/2009 [corpo]` art. 4.º (negligence halves the limits),
  art. 7.º n.ºs 2–6, 10 (regime frames, size classes, fallback), art. 33.º.
* Financial contribution: art. 167.º n.ºs 4, 5 with Anexo IV (brackets, vigor 2024-12-21) and
  Anexo V (formula for t2, vigor 2026-01-15); art. 167.º-A n.º 1.

Units: money in integer euros where the statute states euros (frames), in cents elsewhere;
time in months, days or working days exactly as the text says (no calendar conversion of working days).

## FINDINGS (all proved below)
* `cap_le_benefit`, `cap_antitone`, `cap_end_zero`, `cap_nonneg`, `cap_mono_benefit`,
  `cap_mono_fee` (∀): the art. 136.º n.º 4 cap never exceeds the quantified advantage, is
  non-increasing as the lock-in runs (including across the 50 % → 30 % step), vanishes at the end,
  and is monotone in the advantage and in the monthly fee. `subseq_le_initial` (∀): a subsequent
  period without new local loop is never charged more than an initial one.
* `binding_independent_of_time` (∀): which limb of n.º 4 (a) proportional advantage, b) % of
  vincendas) is the binding one does not depend on the elapsed time within a contract year —
  it is fixed by 100·B ≤ L·pct·f; it can only switch at the 12-month step.
  `cap_drop_at_month12` (∀ B, f > 0 with limb b) binding at month 11, 24-month initial lock-in):
  waiting from month 11 to month 12 cuts the cap (the minimum of both limbs) by more than 44 %.
* `literal_total_within_24` / `literal_gap_after_24`: the literal b) i) ("primeiro"/"segundo ano")
  covers every month only because of the 24-month ceiling of art. 131.º n.º 3; for a waived
  (131.º n.º 7) 36-month lock-in it is silent from month 24 on.
* `device_cap_exceeds_advantage`: through art. 136.º n.º 5 → 139.º, the charge for a subsidised
  device can be far above the art. 136.º n.º 4 a) cap computed from the quantified advantage.
* Art. 139.º n.º 2 a)/b)/c) overlap (a) first six months, b) after six months, c) last year):
  `ordered_reading_c_dead` and `max_reading_c_dead` (∀): reading the limbs in order, or taking the
  highest applicable percentage, alínea c) (50 %) is never applied; `min_reading_eq` /
  `min_reading_antitone` (∀): only the "lowest applicable" reading gives c) effect and yields a
  non-increasing schedule; `short_lockin_flat` (∀ L ≤ 12): under that reading a 6- or 12-month
  lock-in is capped at 50 % from day one, so a) (100 %) never applies to it.
* `l113_implies_129_or_exact24` (∀ outage lists), `exact24_conflict`, `accumulated_only_129`:
  art. 113.º n.º 1 l) (≥ 24 h consecutive) and art. 129.º n.º 1 (> 24 h consecutive or accumulated)
  are incomparable: an exactly-24-hour outage triggers only 113.º l); 13 h + 13 h triggers only 129.º;
  apart from the 24-hour edge, 113.º l) ⇒ 129.º.
* `readingA_bounds`, `readingB_bounds`, `readingB_short_notice`, `readingA_full_notice` (∀): under
  art. 128.º the automatic resolution falls between day 60 and day 80 after the invoice due date if
  the 30-day "prazo adicional" runs from the pre-aviso, and between 60 and 70 if it runs from the due
  date; but the latter reading can leave the consumer only 20 days after the notice — exactly the
  non-consumer minimum of art. 127.º n.º 2. `consumer_suspension_later` (∀): under the
  notice-based reading no consumer is ever suspended before day 30, while a non-consumer may be from
  day 20.
* `quebra_iff`, `quebra_mono` (∀) and `quebra_zero_income`: the 20 % income-drop test of art. 133.º
  n.º 3 is 5·cur ≤ 4·prev; literally it is met by a consumer with no income in either month.
* `moldura178_within_99`, `maxima_identicos`, `minimos_superiores` (∀ cells): every frame of art.
  178.º n.ºs 10–12 respects art. 7.º n.º 5 of Lei 99/2009 (higher minima, not higher maxima); the
  maxima coincide in all 15 cells and every minimum is strictly raised.
  `moldura_mono_grav`, `moldura_mono_dim` (∀): frames are monotone in severity and in size;
  `negl_preserves_order` (∀): the art. 4.º halving keeps that order. `frames_not_nested`: a
  large company's *leve* minimum (2 000 €) exceeds an individual's *muito grave* minimum (750 €).
* `classe_none_iff` (∀): art. 7.º n.º 6 of Lei 99/2009 (to which art. 178.º n.º 13 sends) leaves
  exactly three classes of firms without size: exactly 250 workers; > 250 workers with turnover
  ≤ 50 M€ and balance ≤ 43 M€; < 250 workers with turnover > 50 M€ and balance > 43 M€ (the latter
  only if not micro/small). `classes_nested` (∀): micro ⇒ small ⇒ medium as worded, so the
  classification only works as a "first match"; n.º 10 (fallback to medium) fills the gaps.
* `dangling_130_2`: art. 178.º n.º 3 a) punishes non-compliance with ARN decisions in disputes "no
  n.º 2 do artigo 130.º", but art. 130.º has a single unnumbered paragraph.
  `uncovered_consumer_articles`: among arts. 127.º–141.º, only 129.º (outage credits), 134.º and
  137.º (suspension/caducity of the contract, no charges) are sanctioned neither by the explicit
  items bb)–mm) nor through the catch-all 178.º n.º 2 p) via the rights catalogue of art. 113.º
  (134.º is a mere saving clause, so the real gaps are 129.º and 137.º). Caveat: this counts
  cross-references only. The overlapping right of art. 113.º n.º 1 l) (reduction for a suspension of
  ≥ 24 consecutive hours) is itself sanctioned via 178.º n.º 2 p); what is left without a coima is the
  part of 129.º that goes beyond it (accumulated outages, the > 24 h credit, n.ºs 3–5).
  `n131_3_only_via_113` : the 24-month ceiling (131.º n.º 3) is omitted from item ee) and is
  sanctioned only through 113.º n.º 2 a) + 178.º n.º 2 p).
* `art179_revoked_ref`, `perda_targets_info_duty`: art. 179.º n.º 1 b) attaches the activity ban
  to 178.º n.º 3 t), which is revoked; 179.º n.º 1 a) (forfeiture of illicit devices) attaches to
  178.º n.º 3 ccc) (information duties of art. 170.º) but not to bbb) (commercial installation /
  promotion of illicit devices, art. 166.º n.º 1 b)–c)).
* `spc_cap_redundant_A` (∀ sequences), `spc_cap_attained`, `spc_cap_binding_B`: if the daily
  amount of art. 183.º stays within 2 000–100 000 € (n.º 3), the 3 000 000 € ceiling of n.º 4 can
  never bind (30 × 100 000 = 3 000 000); it only has effect on the reading where the "variable,
  increasing" amounts of n.º 4 may exceed the daily maximum of n.º 3.
* `escalao_gap_iff`, `escalao_total_whole_euros` (∀): Anexo IV brackets (0–250 000; 250 001–
  1 500 000; 1 500 001–) leave non-whole-euro incomes in (250 000, 250 001) and (1 500 000,
  1 500 001) unclassified. `budget_balance_brackets` (∀ lists of escalão-1 and escalão-2
  incomes): summing `contribScaled` over all entities collects exactly C (`budget_balance` is the
  underlying algebraic identity); `t2_negative` (∀): when C < 2 500 € · n1 the formula yields negative
  contributions (no floor); `contrib_mono_iff` (∀): the contribution is non-decreasing in income
  iff t2 · 1 500 000,01 € ≥ 2 500 € (t2 ≳ 0,1667 %); otherwise crossing into bracket 2 lowers the
  contribution.
* `renewal_answer_before_expiry` (∀): a renewal request within the art. 41.º window is answered
  at least 12 months before the term. `renewal_answer_after_eval_deadline` (∀): on the deadline
  reading of art. 40.º n.º 6 ("no máximo até dois anos antes" = at the latest 24 months before the
  term, as in EECC art. 49.º n.º 2), a request filed 30 months or less ahead may be answered only
  after the prorrogation evaluation must already have been made. `renewal_precedes_prorrog_eval`
  holds only on the alternative "window" reading (evaluation within the last 24 months).

## Deliberately left out
Qualitative duties (transparency, information contents, Anexos I–III), market analysis (arts.
71.º–109.º) except the numbers recorded, the full catalogue of art. 178.º n.ºs 1–7 (only consumer
items and cross-references are formalized), the EU regulations referred to in 178.º n.ºs 4–7,
independence criteria of Lei 99/2009 art. 7.º n.ºs 6–7, reincidence (art. 9.º), and any calendar
conversion of working days. The DB has no "decreto" provision with numeric content in scope.
-/

namespace Law.Comunicacoes.Lei16_2022

/-! ## 1. Spectrum rights (arts. 37.º, 40.º–42.º, 45.º, 54.º) -/

/-- Source: Lei 16/2022 [anexo] art. 40 n.º 4 (vigor 1900-01-01): broadband rights "por um prazo
mínimo de 15 anos" (years). -/
def minDuracaoBandaLarga : Nat := 15

/-- Source: Lei 16/2022 [anexo] art. 40 n.º 5 (vigor 1900-01-01): predictability "durante um
período de, pelo menos, 20 anos" (years). -/
def previsibilidade : Nat := 20

/-- Source: Lei 16/2022 [anexo] art. 40 n.ºs 4, 5, 11 (vigor 1900-01-01): a right of `d` years
needs published prorrogation criteria iff `d < 20`; it is lawful iff `d ≥ 15` or an n.º 11 ground. -/
def duracaoLicita (excecao11 : Bool) (d : Nat) : Bool := excecao11 || decide (minDuracaoBandaLarga ≤ d)
def exigeCriterios (d : Nat) : Bool := decide (d < previsibilidade)

/-- Source: Lei 16/2022 [anexo] art. 40 n.º 6 (vigor 1900-01-01): evaluation "no máximo até dois
anos antes do termo". Primary (deadline) reading, matching art. 49.º n.º 2 of the EECC ("at the
latest two years before expiry"): the evaluation must take place at least 24 months before the term.
`mesesAntes` = months before the term at which the evaluation takes place. -/
def avaliacaoTempestiva (mesesAntes : Int) : Bool := decide (24 ≤ mesesAntes)

/-- Alternative (window) reading of art. 40 n.º 6: the evaluation may take place only within the
last 24 months before the term. Kept for comparison; it is not the EECC reading. -/
def avaliacaoPermitida (mesesAntes : Int) : Bool := decide (0 ≤ mesesAntes ∧ mesesAntes ≤ 24)

/-- Source: Lei 16/2022 [anexo] art. 41 n.º 1 (vigor 1900-01-01): renewal request "com uma
antecedência mínima de 18 meses e máxima de cinco anos" (months before the term). -/
def pedidoRenovacaoTempestivo (m : Int) : Bool := decide (18 ≤ m ∧ m ≤ 60)

/-- Source: Lei 16/2022 [anexo] art. 41 n.º 7 (vigor 1900-01-01): answer "no prazo máximo de seis
meses seguidos" from the request; `m` months before term ⇒ answered at latest `m - 6` before. -/
def respostaRenovacao (m : Int) : Int := m - 6

/-- Source: Lei 16/2022 [anexo] art. 42 n.ºs 6–8 (vigor 1900-01-01): ARN decides within 45 working
days of the request; silence = non-opposition; AdC/ERC opinions due 10 wd after being asked,
"prorrogável" (extension `x` unbounded). Working days counted from the request. -/
def prazoTransmissao : Nat := 45
def parecerDevido (pedidoParecer x : Nat) : Nat := pedidoParecer + 10 + x
def naoOposicaoTacita (decisao : Option Nat) (dia : Nat) : Bool :=
  decisao.isNone && decide (prazoTransmissao < dia)

/-- Source: Lei 16/2022 [anexo] art. 45 n.ºs 2, 5 (vigor 1900-01-01): harmonised broadband spectrum
assigned at most 30 months after the technical measure; n.º 5 extension "até 30 meses";
n.º 3 extensions have no stated bound (only review every two years, n.º 4). -/
def prazoAtribuicao45 (ext5 ext3 : Nat) : Nat := 30 + min ext5 30 + ext3

/-- Source: Lei 16/2022 [anexo] art. 37 n.º 5 a)–b) (vigor 1900-01-01): 30 working days (full
accessibility) / at most eight months (competitive selection). -/
def prazoDecisaoEspectroDU : Nat := 30
def prazoDecisaoEspectroSelecaoMeses : Nat := 8

/-- Source: Lei 16/2022 [anexo] art. 54 n.º 8 a)–b) (vigor 1900-01-01): numbering decisions within
15 / 30 working days. -/
def prazoNumeracao (valorExcecional : Bool) : Nat := if valorExcecional then 30 else 15

theorem renewal_answer_before_expiry (m : Int) (h : pedidoRenovacaoTempestivo m = true) :
    12 ≤ respostaRenovacao m := by
  simp [pedidoRenovacaoTempestivo, respostaRenovacao] at *; omega

/-- Deadline reading of art. 40.º n.º 6: a (timely) renewal request filed 30 months or less before
the term may be answered only after the latest moment (24 months before the term) by which the
prorrogation evaluation must have been made: the answer deadline is at or after every timely
evaluation date. -/
theorem renewal_answer_after_eval_deadline (m : Int) (h30 : m ≤ 30) (t : Int)
    (ht : avaliacaoTempestiva t = true) : respostaRenovacao m ≤ t := by
  simp [respostaRenovacao, avaliacaoTempestiva] at *; omega

/-- Window reading only (`avaliacaoPermitida`): a renewal request filed more than 30 months ahead
is answered before the earliest moment at which the evaluation may take place. -/
theorem renewal_precedes_prorrog_eval (m : Int) (h : pedidoRenovacaoTempestivo m = true)
    (h30 : 30 < m) (t : Int) (ht : avaliacaoPermitida t = true) : t < respostaRenovacao m := by
  simp [pedidoRenovacaoTempestivo, respostaRenovacao, avaliacaoPermitida] at *; omega

/-- Lawful broadband rights (no n.º 11 ground) need published prorrogation criteria exactly in the
15–19 year band. -/
theorem criterios_band (d : Nat) (h : duracaoLicita false d = true) :
    exigeCriterios d = true ↔ 15 ≤ d ∧ d ≤ 19 := by
  simp [duracaoLicita, exigeCriterios, minDuracaoBandaLarga, previsibilidade] at *; omega

/-- The extendable opinion of art. 42.º n.º 7 can fall after the tacit non-opposition of n.º 8:
whenever it is requested on day `s` and extended by more than `35 - s` working days. -/
theorem opinion_after_tacit (s x : Nat) (h : 35 < s + x) :
    naoOposicaoTacita none (prazoTransmissao + 1) = true ∧ prazoTransmissao < parecerDevido s x := by
  simp [naoOposicaoTacita, parecerDevido, prazoTransmissao]; omega

theorem prazo45_bound_without_n3 (e5 : Nat) : prazoAtribuicao45 e5 0 ≤ 60 := by
  simp [prazoAtribuicao45]; omega

theorem prazo45_unbounded (N : Nat) : ∃ e3, N < prazoAtribuicao45 0 e3 :=
  ⟨N, by unfold prazoAtribuicao45; omega⟩

/-! ## 2. Lock-in and early-termination charges (arts. 131.º, 132.º, 136.º, 138.º) -/

/-- Source: Lei 16/2022 [anexo] art. 131 n.º 3 (vigor 1900-01-01): lock-in "não podem prever um
período de fidelização superior a 24 meses". -/
def maxFidelizacao : Int := 24

/-- Source: Lei 16/2022 [anexo] art. 131 n.º 2 (vigor 1900-01-01): offers "com 6, 12 e 24 meses". -/
def periodosPublicitados : List Int := [6, 12, 24]

theorem publicitados_lawful : ∀ L ∈ periodosPublicitados, 0 < L ∧ L ≤ maxFidelizacao := by decide

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 b) i)–iii) (vigor 1900-01-01). -/
inductive Periodo where
  | inicial | subsequenteSemLacete | subsequenteComLacete
  deriving DecidableEq, Repr

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 b) i)–iii) (vigor 1900-01-01): percentage of the
"mensalidades vincendas"; `e` = whole months elapsed in the lock-in period (first year: e < 12).
iii) "aplicam-se os limites estabelecidos na alínea i)". Year ≥ 3 is mapped to 30 % (see
`pctLiteral` for the literal text). -/
def pctVincendas : Periodo → Int → Int
  | .inicial, e => if e < 12 then 50 else 30
  | .subsequenteSemLacete, _ => 30
  | .subsequenteComLacete, e => if e < 12 then 50 else 30

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 b) i)–iii) (vigor 1900-01-01), literal: only
"primeiro ano" and "segundo ano" are given a percentage. -/
def pctLiteral : Periodo → Int → Option Int
  | .subsequenteSemLacete, _ => some 30
  | _, e => if e < 12 then some 50 else if e < 24 then some 30 else none

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 a) (vigor 1900-01-01): "a vantagem conferida ... de
forma proporcional ao remanescente do período de fidelização" = B·(L−e)/L, here scaled by 100·L. -/
def capA (L e B : Int) : Int := 100 * B * (L - e)

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 b) (vigor 1900-01-01): pct % of the vincendas
f·(L−e), scaled by 100·L. -/
def capB (p : Periodo) (L e f : Int) : Int := L * (pctVincendas p e * (f * (L - e)))

/-- Source: Lei 16/2022 [anexo] art. 136 n.º 4 (vigor 1900-01-01): "não podem exceder o menor dos
seguintes valores". Value × 100·L (cents). -/
def cap136 (p : Periodo) (L e B f : Int) : Int := min (capA L e B) (capB p L e f)

theorem pct_bounds (p : Periodo) (e : Int) : 30 ≤ pctVincendas p e ∧ pctVincendas p e ≤ 50 := by
  cases p <;> simp only [pctVincendas] <;> (try split) <;> omega

theorem pct_antitone (p : Periodo) {e1 e2 : Int} (h : e1 ≤ e2) :
    pctVincendas p e2 ≤ pctVincendas p e1 := by
  cases p <;> simp [pctVincendas] <;> split <;> split <;> omega

theorem cap_le_benefit (p : Periodo) (L e B f : Int) (hB : 0 ≤ B) (he : 0 ≤ e) :
    cap136 p L e B f ≤ 100 * B * L := by
  have h1 : 100 * B * (L - e) ≤ 100 * B * L :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have h2 := Int.min_le_left (capA L e B) (capB p L e f)
  simp only [cap136, capA] at *; omega

theorem capA_antitone {L e1 e2 B : Int} (hB : 0 ≤ B) (h : e1 ≤ e2) : capA L e2 B ≤ capA L e1 B := by
  simp only [capA]; exact Int.mul_le_mul_of_nonneg_left (by omega) (by omega)

theorem capB_antitone (p : Periodo) {L e1 e2 f : Int} (hL : 0 ≤ L) (hf : 0 ≤ f) (h : e1 ≤ e2)
    (h2 : e2 ≤ L) : capB p L e2 f ≤ capB p L e1 f := by
  simp only [capB]
  have hp := pct_antitone p h
  have hp1 := pct_bounds p e1
  have hv : f * (L - e2) ≤ f * (L - e1) := Int.mul_le_mul_of_nonneg_left (by omega) hf
  have hv0 : 0 ≤ f * (L - e2) := Int.mul_nonneg hf (by omega)
  have := Int.mul_le_mul hp hv hv0 (by omega)
  exact Int.mul_le_mul_of_nonneg_left this hL

/-- The cap never increases as the lock-in runs, across the 50 % → 30 % step included. -/
theorem cap_antitone (p : Periodo) {L e1 e2 B f : Int} (hL : 0 ≤ L) (hB : 0 ≤ B) (hf : 0 ≤ f)
    (h : e1 ≤ e2) (h2 : e2 ≤ L) : cap136 p L e2 B f ≤ cap136 p L e1 B f := by
  have hA := capA_antitone (L := L) hB h
  have hB' := capB_antitone p hL hf h h2
  simp only [cap136]
  apply Int.le_min.mpr
  constructor
  · exact Int.le_trans (Int.min_le_left _ _) hA
  · exact Int.le_trans (Int.min_le_right _ _) hB'

theorem cap_end_zero (p : Periodo) (L B f : Int) : cap136 p L L B f = 0 := by
  simp [cap136, capA, capB]

theorem cap_nonneg (p : Periodo) (L e B f : Int) (hL : 0 ≤ L) (hB : 0 ≤ B) (hf : 0 ≤ f)
    (h : e ≤ L) : 0 ≤ cap136 p L e B f := by
  have hp := pct_bounds p e
  have a : 0 ≤ capA L e B := Int.mul_nonneg (by omega) (by omega)
  have b : 0 ≤ capB p L e f :=
    Int.mul_nonneg hL (Int.mul_nonneg (by omega) (Int.mul_nonneg hf (by omega)))
  simp only [cap136]; exact Int.le_min.mpr ⟨a, b⟩

theorem cap_mono_benefit (p : Periodo) {L e B1 B2 f : Int} (h : B1 ≤ B2) (he : e ≤ L) :
    cap136 p L e B1 f ≤ cap136 p L e B2 f := by
  have : capA L e B1 ≤ capA L e B2 := by
    simp only [capA]; exact Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  simp only [cap136]
  exact Int.le_min.mpr ⟨Int.le_trans (Int.min_le_left _ _) this, Int.min_le_right _ _⟩

theorem cap_mono_fee (p : Periodo) {L e B f1 f2 : Int} (hL : 0 ≤ L) (h : f1 ≤ f2) (he : e ≤ L) :
    cap136 p L e B f1 ≤ cap136 p L e B f2 := by
  have hp := pct_bounds p e
  have : capB p L e f1 ≤ capB p L e f2 := by
    simp only [capB]
    apply Int.mul_le_mul_of_nonneg_left _ hL
    apply Int.mul_le_mul_of_nonneg_left _ (by omega)
    exact Int.mul_le_mul_of_nonneg_right h (by omega)
  simp only [cap136]
  exact Int.le_min.mpr ⟨Int.min_le_left _ _, Int.le_trans (Int.min_le_right _ _) this⟩

theorem subseq_le_initial (L e B f : Int) (hL : 0 ≤ L) (hf : 0 ≤ f) (he : e ≤ L) :
    cap136 .subsequenteSemLacete L e B f ≤ cap136 .inicial L e B f := by
  have : capB .subsequenteSemLacete L e f ≤ capB .inicial L e f := by
    simp only [capB]
    apply Int.mul_le_mul_of_nonneg_left _ hL
    apply Int.mul_le_mul_of_nonneg_right _ (Int.mul_nonneg hf (by omega))
    simp [pctVincendas]; split <;> omega
  simp only [cap136]
  exact Int.le_min.mpr ⟨Int.min_le_left _ _, Int.le_trans (Int.min_le_right _ _) this⟩

/-- Which limb binds is independent of the remaining time (for a fixed percentage). -/
theorem binding_independent_of_time (p : Periodo) (L e B f : Int) (hr : 0 < L - e) :
    capA L e B ≤ capB p L e f ↔ 100 * B ≤ L * pctVincendas p e * f := by
  have e1 : capB p L e f = (L * pctVincendas p e * f) * (L - e) := by
    simp only [capB, Int.mul_assoc]
  rw [e1]; simp only [capA]
  exact Int.mul_le_mul_right hr

/-- Limb b) alone, 24-month initial lock-in: its value at month 12 is less than 5/9 of its value
at month 11 (a > 44 % fall in one month). -/
theorem capB_drop_at_month12 (f : Int) (hf : 0 < f) :
    9 * capB .inicial 24 12 f < 5 * capB .inicial 24 11 f := by
  simp [capB, pctVincendas]; omega

/-- The actual cap (the lower of a) and b)) on a 24-month initial lock-in where limb b) binds at
month 11 (24·50·f ≤ 100·B, which by `binding_independent_of_time` also makes b) bind at month 12):
the cap at month 12 is less than 5/9 of the cap at month 11. -/
theorem cap_drop_at_month12 (B f : Int) (hf : 0 < f) (hb : 24 * 50 * f ≤ 100 * B) :
    9 * cap136 .inicial 24 12 B f < 5 * cap136 .inicial 24 11 B f := by
  simp [cap136, capA, capB, pctVincendas]; omega

theorem literal_total_within_24 (p : Periodo) (L e : Int) (hL : L ≤ maxFidelizacao)
    (he : e < L) : pctLiteral p e = some (pctVincendas p e) := by
  simp [maxFidelizacao] at hL
  cases p <;> simp [pctLiteral, pctVincendas] <;> split <;> (try split) <;> first | rfl | omega

theorem literal_gap_after_24 : pctLiteral .inicial 24 = none ∧ pctLiteral .subsequenteComLacete 30 = none := by
  decide

/-- Source: Lei 16/2022 [anexo] art. 132 n.º 1 (vigor 1900-01-01): after automatic extension,
termination "em qualquer momento, com um pré-aviso máximo de um mês, sem incorrer em quaisquer
custos". Charge for leaving after an automatic extension. -/
def encargoAposProrrogacao : Int := 0
/-- Source: Lei 16/2022 [anexo] art. 132 n.º 1 (vigor 1900-01-01): maximum notice, months. -/
def preAvisoMax132 : Nat := 1

/-! ## 3. Device unlocking (art. 139.º) -/

/-- Source: Lei 16/2022 [anexo] art. 139 n.º 2 a)–c) (vigor 1900-01-01): the percentages whose
limb applies at elapsed month `e` of a lock-in of `L` months: a) "primeiros seis meses" 100 %;
b) "após os primeiros seis meses" 80 %; c) "no último ano do período de fidelização" 50 %. -/
def aplicaveis139 (L e : Int) : List Int :=
  (if e < 6 then [100] else []) ++ (if 6 ≤ e then [80] else []) ++ (if L - 12 ≤ e then [50] else [])

/-- Reading 1: limbs in the order written (first applicable). -/
def pctOrdem (L e : Int) : Option Int := (aplicaveis139 L e).head?
/-- Reading 2: the highest applicable percentage. -/
def pctMax (L e : Int) : Int := (aplicaveis139 L e).foldl max 0
/-- Reading 3: the lowest applicable percentage (the most specific / consumer-favourable). -/
def pctMin (L e : Int) : Int := if L - 12 ≤ e then 50 else if e < 6 then 100 else 80

theorem ordered_reading_c_dead (L e : Int) : pctOrdem L e ≠ some 50 := by
  simp only [pctOrdem, aplicaveis139]
  by_cases h : e < 6
  · simp [h]
  · simp [h, show 6 ≤ e by omega]

theorem max_reading_c_dead (L e : Int) : pctMax L e ≠ 50 := by
  simp only [pctMax, aplicaveis139]
  by_cases h : e < 6
  · by_cases h2 : L - 12 ≤ e <;> simp [h, h2, show ¬ 6 ≤ e by omega] <;> decide
  · by_cases h2 : L - 12 ≤ e <;> simp [h, h2, show 6 ≤ e by omega] <;> decide

theorem min_reading_eq (L e : Int) : (aplicaveis139 L e).foldl min 1000 = pctMin L e := by
  simp only [aplicaveis139, pctMin]
  by_cases h : e < 6
  · by_cases h2 : L - 12 ≤ e <;> simp [h, h2, show ¬ 6 ≤ e by omega] <;> decide
  · by_cases h2 : L - 12 ≤ e <;> simp [h, h2, show 6 ≤ e by omega] <;> decide

theorem min_reading_antitone (L : Int) {e1 e2 : Int} (h : e1 ≤ e2) : pctMin L e2 ≤ pctMin L e1 := by
  simp only [pctMin]; split <;> split <;> (try split) <;> (try split) <;> omega

theorem short_lockin_flat (L e : Int) (hL : L ≤ 12) (he : 0 ≤ e) : pctMin L e = 50 := by
  simp only [pctMin]; split <;> omega

/-- 24-month lock-in under reading 3: 100 % for months 0–5, 80 % for 6–11, 50 % for 12–23. -/
theorem schedule_24 (e : Int) (h0 : 0 ≤ e) (h : e < 24) :
    pctMin 24 e = if e < 6 then 100 else if e < 12 then 80 else 50 := by
  simp only [pctMin]; split <;> split <;> (try split) <;> omega

/-- Source: Lei 16/2022 [anexo] art. 139 n.º 2 (vigor 1900-01-01): pct % of the unsubsidised
device value V "deduzido do valor já pago ... bem como de eventual crédito"; × 100 (cents·100). -/
def capDesbloqueio (pct V pago credito : Int) : Int := max 0 (pct * V - 100 * (pago + credito))

/-- Source: Lei 16/2022 [anexo] art. 139 n.º 1 (vigor 1900-01-01): after the lock-in, no charge. -/
def capDesbloqueioFinal : Int := 0

/-- Source: Lei 16/2022 [anexo] art. 139 n.º 4 (vigor 1900-01-01): without lock-in, reference
"duração máxima do período de fidelização legalmente admitida" = 24 (art. 131.º n.º 3). -/
def LReferenciaSemFidelizacao : Int := maxFidelizacao

theorem desbloqueio_antitone_pago (pct V p1 p2 c : Int) (h : p1 ≤ p2) :
    capDesbloqueio pct V p2 c ≤ capDesbloqueio pct V p1 c := by
  simp only [capDesbloqueio]; omega

/-- Art. 136.º n.º 5 sends subsidised devices to art. 139.º: with an 800 € device subsidised by
200 € (the quantified advantage) on a 24-month lock-in, a consumer leaving at month 6 having paid
120 € faces a 139.º cap of 520 €, while the 136.º n.º 4 a) cap is 150 €. (× 100 · L, cents.) -/
theorem device_cap_exceeds_advantage :
    capDesbloqueio (pctMin 24 6) 80000 12000 0 * 24 > capA 24 6 20000 := by decide

/-! ## 4. Outages (arts. 113.º n.º 1 l), 129.º) -/

/-- Source: Lei 16/2022 [anexo] art. 129 n.º 1 (vigor 1900-01-01): credit when services remain
unavailable "por um período superior a 24 horas, consecutivas ou acumuladas por período de
faturação". `os` = durations (hours) of the outage episodes in one billing period, each counted
from the moment the company knew of it or was told (n.º 2); not imputable to the end user. -/
def gatilho129 (os : List Nat) : Bool := decide (24 < os.sum)

/-- Source: Lei 16/2022 [anexo] art. 113 n.º 1 l) (vigor 1900-01-01): reduction "em caso de
suspensão dos serviços por período igual ou superior a 24 horas consecutivas". -/
def gatilho113l (os : List Nat) : Bool := os.any (fun o => decide (24 ≤ o))

/-- Source: Lei 16/2022 [anexo] art. 129 n.º 5 (vigor 1900-01-01): free termination when the
reported unavailability lasts "por um período superior a 15 dias". -/
def resolucaoGratuita129 (dias : Nat) : Bool := decide (15 < dias)

theorem mem_le_sum (os : List Nat) (o : Nat) (h : o ∈ os) : o ≤ os.sum := by
  induction os with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.sum_cons]
    rcases List.mem_cons.mp h with h | h
    · omega
    · have := ih h; omega

theorem l113_implies_129_or_exact24 (os : List Nat) (h : gatilho113l os = true) :
    gatilho129 os = true ∨ os.sum = 24 := by
  simp only [gatilho113l, List.any_eq_true, decide_eq_true_eq] at h
  obtain ⟨o, ho, h24⟩ := h
  have := mem_le_sum os o ho
  simp only [gatilho129, decide_eq_true_eq]; omega

theorem exact24_conflict : gatilho113l [24] = true ∧ gatilho129 [24] = false := by decide
theorem accumulated_only_129 : gatilho129 [13, 13] = true ∧ gatilho113l [13, 13] = false := by decide

/-! ## 5. Non-payment: suspension and automatic resolution (arts. 127.º, 128.º) -/

/-- Days counted from the invoice due date. -/
structure Sched128 where
  aviso : Nat
  susp : Nat
  deriving Repr

/-- Source: Lei 16/2022 [anexo] art. 128 n.ºs 1–3 (vigor 1900-01-01): pré-aviso "no prazo de 10
dias após a data de vencimento"; "prazo adicional de 30 dias"; suspension "no prazo de 10 dias após
o fim do prazo adicional". Reading A: the 30 days run from the pré-aviso. -/
def validA (s : Sched128) : Prop := s.aviso ≤ 10 ∧ s.aviso + 30 ≤ s.susp ∧ s.susp ≤ s.aviso + 40
/-- Reading B: the 30 additional days run from the due date. -/
def validB (s : Sched128) : Prop := s.aviso ≤ 10 ∧ 30 ≤ s.susp ∧ s.susp ≤ 40

/-- Source: Lei 16/2022 [anexo] art. 128 n.ºs 3, 7 (vigor 1900-01-01): suspension "por um período
de 30 dias", then "o contrato considera-se automaticamente resolvido". -/
def resolucao (s : Sched128) : Nat := s.susp + 30

/-- Source: Lei 16/2022 [anexo] art. 127 n.º 2 (vigor 1900-01-01): non-consumers: suspension only
after written warning "com a antecedência mínima de 20 dias" (no maximum, no duty to suspend). -/
def validNaoConsumidor (aviso susp : Nat) : Prop := aviso + 20 ≤ susp

/-- Source: Lei 16/2022 [anexo] art. 127 n.º 5 / 128 n.º 6 (vigor 1900-01-01): extinction notice
"com oito dias de antecedência"; restoration "no prazo de cinco dias úteis". -/
def avisoExtincao127 : Nat := 8
def reposicao128 : Nat := 5

theorem readingA_bounds (s : Sched128) (h : validA s) : 60 ≤ resolucao s ∧ resolucao s ≤ 80 := by
  simp [validA, resolucao] at *; omega
theorem readingB_bounds (s : Sched128) (h : validB s) : 60 ≤ resolucao s ∧ resolucao s ≤ 70 := by
  simp [validB, resolucao] at *; omega
theorem readingA_full_notice (s : Sched128) (h : validA s) : 30 ≤ s.susp - s.aviso := by
  simp [validA] at h; omega
theorem readingB_short_notice : validB ⟨10, 30⟩ ∧ (⟨10, 30⟩ : Sched128).susp - (⟨10, 30⟩ : Sched128).aviso = 20 ∧
    validNaoConsumidor 10 30 := by
  simp [validB, validNaoConsumidor]
theorem consumer_suspension_later (s : Sched128) (h : validA s) :
    30 ≤ s.susp ∧ validNaoConsumidor 0 20 := by
  simp [validA, validNaoConsumidor] at *; omega

/-! ## 6. Charge-free exits (arts. 133.º, 135.º, 137.º, 140.º, 141.º) -/

/-- Source: Lei 16/2022 [anexo] art. 133 n.º 3 (vigor 1900-01-01): "diminuição de rendimentos
igual ou superior a 20 %", comparing the month of the cause with the previous month. -/
def quebra (prev cur : Int) : Bool := decide (20 * prev ≤ 100 * (prev - cur))

/-- Source: Lei 16/2022 [anexo] art. 133 n.ºs 1 d), 2 (vigor 1900-01-01): incapacity "de duração
superior a 60 dias"; notice "com uma antecedência mínima de 30 dias". -/
def incapacidadeRelevante (dias : Nat) : Bool := decide (60 < dias)
def preAviso133 : Nat := 30

/-- Source: Lei 16/2022 [anexo] art. 135 n.ºs 3, 5 (vigor 1900-01-01): notice of changes "com pelo
menos um mês de antecedência"; resolution "no prazo de trinta dias após a notificação". -/
def avisoAlteracaoMeses : Nat := 1
def prazoResolucao135 : Nat := 30

/-- Source: Lei 16/2022 [anexo] art. 137 n.º 4 (vigor 1900-01-01): suspension "que se prolongar
por mais de 180 dias origina a caducidade", on request. -/
def caducidade137 (dias : Nat) (requerida : Bool) : Bool := requerida && decide (180 < dias)

/-- Source: Lei 16/2022 [anexo] arts. 140 n.º 6, 141 n.ºs 4, 6, 7 (vigor 1900-01-01): switching /
porting interruption at most one working day; porting "até um dia útil" from the agreed date; right
to port kept "no mínimo, um mês após a data da cessação". -/
def interrupcaoMaxDU : Nat := 1
def portabilidadeMaxDU : Nat := 1
def portarAposCessacaoMinMeses : Nat := 1

theorem quebra_iff (prev cur : Int) : quebra prev cur = true ↔ 5 * cur ≤ 4 * prev := by
  simp [quebra]; omega

theorem quebra_mono (prev c1 c2 : Int) (h : c2 ≤ c1) (hq : quebra prev c1 = true) :
    quebra prev c2 = true := by
  simp [quebra] at *; omega

theorem quebra_zero_income : quebra 0 0 = true := by decide

/-! ## 7. Coimas (art. 178.º) and the general regime of Lei 99/2009 -/

inductive Gravidade where
  | leve | grave | muitoGrave
  deriving DecidableEq, Repr

inductive Dimensao where
  | singular | micro | pequena | media | grande
  deriving DecidableEq, Repr

def Gravidade.rank : Gravidade → Nat
  | .leve => 0 | .grave => 1 | .muitoGrave => 2

def Dimensao.rank : Dimensao → Nat
  | .singular => 0 | .micro => 1 | .pequena => 2 | .media => 3 | .grande => 4

/-- Source: Lei 16/2022 [anexo] art. 178 n.ºs 10–12 (vigor 2026-04-03): (min, max) in euros. -/
def moldura178 : Gravidade → Dimensao → Int × Int
  | .leve, .singular => (100, 2500)
  | .leve, .micro => (200, 5000)
  | .leve, .pequena => (500, 10000)
  | .leve, .media => (1000, 20000)
  | .leve, .grande => (2000, 100000)
  | .grave, .singular => (250, 7500)
  | .grave, .micro => (1000, 10000)
  | .grave, .pequena => (2000, 25000)
  | .grave, .media => (4000, 50000)
  | .grave, .grande => (10000, 1000000)
  | .muitoGrave, .singular => (750, 20000)
  | .muitoGrave, .micro => (2000, 50000)
  | .muitoGrave, .pequena => (6000, 150000)
  | .muitoGrave, .media => (10000, 450000)
  | .muitoGrave, .grande => (20000, 5000000)

/-- Source: Lei 99/2009 [corpo] art. 7 n.ºs 2–4 (vigor 2022-11-14): regime frames, euros. -/
def moldura99 : Gravidade → Dimensao → Int × Int
  | .leve, .singular => (50, 2500)
  | .leve, .micro => (100, 5000)
  | .leve, .pequena => (250, 10000)
  | .leve, .media => (500, 20000)
  | .leve, .grande => (1000, 100000)
  | .grave, .singular => (100, 7500)
  | .grave, .micro => (200, 10000)
  | .grave, .pequena => (500, 25000)
  | .grave, .media => (1000, 50000)
  | .grave, .grande => (2500, 1000000)
  | .muitoGrave, .singular => (250, 20000)
  | .muitoGrave, .micro => (500, 50000)
  | .muitoGrave, .pequena => (1250, 150000)
  | .muitoGrave, .media => (2500, 450000)
  | .muitoGrave, .grande => (5000, 5000000)

/-- Source: Lei 99/2009 [corpo] art. 4 (vigor 1900-01-01): negligence: "os limites mínimos e
máximos da respectiva coima reduzidos a metade" (cents, exact since frames are in whole euros). -/
def molduraNegligenteCents (g : Gravidade) (d : Dimensao) : Int × Int :=
  ((moldura178 g d).1 * 50, (moldura178 g d).2 * 50)

/-- Source: Lei 16/2022 [anexo] art. 178 n.º 9 (vigor 2026-04-03): the n.º 8 offence (habitual
practices) is "muito grave sempre que da sua prática resulte ou possa resultar infração grave ou muito
grave, sendo grave nos restantes casos". -/
def gravidade178_9 (resultante : Option Gravidade) : Gravidade :=
  match resultante with
  | some .grave | some .muitoGrave => .muitoGrave
  | _ => .grave

/-- Source: Lei 16/2022 [anexo] art. 180 n.º 4 (vigor 1900-01-01) = Lei 99/2009 art. 33:
60 % State / 40 % ARN (percent). -/
def repartoEstado : Int := 60
def repartoARN : Int := 40

theorem moldura178_within_99 (g : Gravidade) (d : Dimensao) :
    (moldura99 g d).1 ≤ (moldura178 g d).1 ∧ (moldura178 g d).2 ≤ (moldura99 g d).2 := by
  cases g <;> cases d <;> decide

theorem maxima_identicos (g : Gravidade) (d : Dimensao) : (moldura178 g d).2 = (moldura99 g d).2 := by
  cases g <;> cases d <;> decide

theorem minimos_superiores (g : Gravidade) (d : Dimensao) : (moldura99 g d).1 < (moldura178 g d).1 := by
  cases g <;> cases d <;> decide

theorem moldura_wf (g : Gravidade) (d : Dimensao) : 0 < (moldura178 g d).1 ∧ (moldura178 g d).1 < (moldura178 g d).2 := by
  cases g <;> cases d <;> decide

theorem moldura_mono_grav (g g' : Gravidade) (d : Dimensao) (h : g.rank ≤ g'.rank) :
    (moldura178 g d).1 ≤ (moldura178 g' d).1 ∧ (moldura178 g d).2 ≤ (moldura178 g' d).2 := by
  cases g <;> cases g' <;> cases d <;> simp_all [Gravidade.rank, moldura178]

theorem moldura_mono_dim (g : Gravidade) (d d' : Dimensao) (h : d.rank ≤ d'.rank) :
    (moldura178 g d).1 ≤ (moldura178 g d').1 ∧ (moldura178 g d).2 ≤ (moldura178 g d').2 := by
  cases g <;> cases d <;> cases d' <;> simp_all [Dimensao.rank, moldura178]

theorem negl_preserves_order (g g' : Gravidade) (d d' : Dimensao) (h1 : g.rank ≤ g'.rank)
    (h2 : d.rank ≤ d'.rank) :
    (molduraNegligenteCents g d).1 ≤ (molduraNegligenteCents g' d').1 ∧
    (molduraNegligenteCents g d).2 ≤ (molduraNegligenteCents g' d').2 := by
  have a := moldura_mono_grav g g' d h1
  have b := moldura_mono_dim g' d d' h2
  simp only [molduraNegligenteCents]; omega

theorem frames_not_nested :
    (moldura178 .muitoGrave .singular).1 < (moldura178 .leve .grande).1 ∧
    (moldura178 .muitoGrave .singular).2 < (moldura178 .leve .grande).2 := by decide

theorem gravidade178_9_never_leve (r : Option Gravidade) : gravidade178_9 r ≠ .leve := by
  cases r with
  | none => simp [gravidade178_9]
  | some g => cases g <;> simp [gravidade178_9]

/-- Firm data for the size classes (independence criteria omitted). Money in euros. -/
structure Empresa where
  trab : Nat
  vn : Int
  bal : Int
  deriving Repr

/-- Source: Lei 99/2009 [corpo] art. 7 n.º 6 a)–d) (vigor 2022-11-14), economic criteria only. -/
def isMicro (e : Empresa) : Bool := decide (e.trab < 10 ∧ (e.vn ≤ 2000000 ∨ e.bal ≤ 2000000))
def isPequena (e : Empresa) : Bool := decide (e.trab < 50 ∧ (e.vn ≤ 10000000 ∨ e.bal ≤ 10000000))
def isMedia (e : Empresa) : Bool := decide (e.trab < 250 ∧ (e.vn ≤ 50000000 ∨ e.bal ≤ 43000000))
def isGrande (e : Empresa) : Bool := decide (250 < e.trab ∧ (50000000 < e.vn ∨ 43000000 < e.bal))

/-- First-match classification; `none` = not classifiable under n.º 6. -/
def classe (e : Empresa) : Option Dimensao :=
  if isMicro e then some .micro else if isPequena e then some .pequena
  else if isMedia e then some .media else if isGrande e then some .grande else none

/-- Source: Lei 99/2009 [corpo] art. 7 n.º 10 (vigor 2022-11-14): "não sendo possível determinar a
dimensão ... aplica-se a moldura ... prevista para as médias empresas". -/
def classeFinal (e : Empresa) : Dimensao := (classe e).getD .media

theorem classes_nested (e : Empresa) :
    (isMicro e = true → isPequena e = true) ∧ (isPequena e = true → isMedia e = true) := by
  simp [isMicro, isPequena, isMedia]; omega

theorem media_grande_disjoint (e : Empresa) : ¬ (isMedia e = true ∧ isGrande e = true) := by
  simp [isMedia, isGrande]; omega

theorem classe_none_iff (e : Empresa) :
    classe e = none ↔
      (e.trab = 250 ∨ (250 < e.trab ∧ e.vn ≤ 50000000 ∧ e.bal ≤ 43000000) ∨
       (e.trab < 250 ∧ 50000000 < e.vn ∧ 43000000 < e.bal)) := by
  simp only [classe, isMicro, isPequena, isMedia, isGrande]
  by_cases h1 : e.trab < 10 ∧ (e.vn ≤ 2000000 ∨ e.bal ≤ 2000000)
  · simp [h1]; omega
  · by_cases h2 : e.trab < 50 ∧ (e.vn ≤ 10000000 ∨ e.bal ≤ 10000000)
    · simp [h1, h2]; omega
    · by_cases h3 : e.trab < 250 ∧ (e.vn ≤ 50000000 ∨ e.bal ≤ 43000000)
      · simp [h1, h2, h3]; omega
      · by_cases h4 : 250 < e.trab ∧ (50000000 < e.vn ∨ 43000000 < e.bal)
        · simp [h1, h2, h3, h4]; omega
        · simp [h1, h2, h3, h4]; omega

theorem gap_250_to_media (vn bal : Int) : classeFinal ⟨250, vn, bal⟩ = .media := by
  have : classe ⟨250, vn, bal⟩ = none := (classe_none_iff _).mpr (Or.inl rfl)
  simp [classeFinal, this]

/-! ### Cross-references of art. 178.º (consumer chapter) and art. 179.º -/

/-- Number of numbered paragraphs (0 = single unnumbered paragraph) of arts. 127.º–141.º.
Source: Lei 16/2022 [anexo] arts. 127–141 (vigor 1900-01-01; 138 vigor 2022-11-14), counted in the DB. -/
def nNumeros : Nat → Nat
  | 127 => 5 | 128 => 13 | 129 => 5 | 130 => 0 | 131 => 7 | 132 => 3 | 133 => 7 | 134 => 0
  | 135 => 6 | 136 => 7 | 137 => 5 | 138 => 6 | 139 => 6 | 140 => 11 | 141 => 12 | _ => 0

/-- Source: Lei 16/2022 [anexo] art. 178 n.º 2 bb)–mm) and n.º 3 a) (vigor 2026-04-03): explicit
references (article, n.º; 0 = the whole article) to the consumer chapter. -/
def refs178 : List (Nat × Nat) :=
  [(127,1),(127,2),(127,3),(127,4),(127,5)] ++ (List.range 13).map (fun k => (128, k+1)) ++
  [(130,0), (131,1),(131,2),(131,4),(131,5), (132,1),(132,2),(132,3), (133,1),(133,4),
   (135,1),(135,5),(135,3),(135,4), (136,2),(136,4),(136,6),(136,7),(136,3), (138,1),(138,2),
   (139,2),(139,3), (140,1)] ++ (List.range 8).map (fun k => (140, k+3)) ++
  [(141,1),(141,7),(141,3),(141,4),(141,5),(141,6),(141,8),(141,9),(141,10),(141,11),(141,12),
   (130,2)]

/-- Source: Lei 16/2022 [anexo] art. 113 n.ºs 1–2 (vigor 1900-01-01), whose violation is grave
under art. 178 n.º 2 p): the articles in 127–141 to which a listed right refers
(n.º 1 n), o)–r); n.º 2 a) "artigos 120.º e 131.º a 133.º", c) 136, d) 130). -/
def via113 : List Nat := [127, 128, 138, 139, 140, 141, 131, 132, 133, 136, 130]

def sancionado (a n : Nat) : Bool := refs178.contains (a, n) || refs178.contains (a, 0) || via113.contains a

theorem dangling_130_2 : (130, 2) ∈ refs178 ∧ nNumeros 130 < 2 := by decide

theorem refs_valid_except_130_2 :
    refs178.all (fun r => r = (130, 2) || r.2 ≤ nNumeros r.1) = true := by decide

/-- Cross-references only: art. 113.º n.º 1 l) (sanctioned via 178.º n.º 2 p)) covers the
consecutive-outage part of 129.º in substance, without citing it. -/
theorem uncovered_consumer_articles :
    ((List.range 15).map (· + 127)).filter
      (fun a => (List.range (nNumeros a + 1)).all (fun n => !sancionado a n)) = [129, 134, 137] := by
  decide

theorem n131_3_only_via_113 : (131, 3) ∉ refs178 ∧ sancionado 131 3 = true := by decide

/-- Source: Lei 16/2022 [anexo] art. 178 n.º 3 m)–t) (vigor 2026-04-03): "[Revogada.]".
Items are indexed by alphabetical position (a = 1, …, t = 20; aa = 27, bbb = 54, ccc = 55). -/
def revogadas178_3 : List Nat := (List.range 8).map (· + 13)

/-- Source: Lei 16/2022 [anexo] art. 179 n.º 1 a)–c) (vigor 1900-01-01): referenced items
(n.º of art. 178, item index). -/
def perda179a : List (Nat × Nat) := [(2, 46), (2, 47), (3, 55)]  -- tt), uu) of n.º 2; ccc) of n.º 3
def interdicao179b : List (Nat × Nat) := [(2, 7), (3, 1), (3, 2), (3, 4), (3, 5), (3, 8), (3, 11), (3, 20), (3, 54)]

/-- Target article of the referenced items. Source: Lei 16/2022 [anexo] art. 178 n.º 2 tt) (164),
uu) (166 n.º 1 d)), n.º 3 bbb) (166 n.º 1 b)–c)), ccc) (170). -/
def alvo : Nat × Nat → Nat
  | (2, 46) => 164 | (2, 47) => 166 | (3, 54) => 166 | (3, 55) => 170 | _ => 0

theorem art179_revoked_ref : ∃ r ∈ interdicao179b, r.1 = 3 ∧ r.2 ∈ revogadas178_3 := ⟨(3, 20), by decide, rfl, by decide⟩

theorem perda_targets_info_duty : perda179a.map alvo = [164, 166, 170] ∧ (3, 54) ∉ perda179a := by decide

/-! ## 8. Sanções pecuniárias compulsórias (art. 183.º) and other sanction limits -/

/-- Source: Lei 16/2022 [anexo] art. 183 n.º 3 (vigor 1900-01-01): daily amount "entre 2000 (euro)
e 100 000 (euro)". -/
def spcDiaMin : Int := 2000
def spcDiaMax : Int := 100000
/-- Source: Lei 16/2022 [anexo] art. 183 n.º 4 (vigor 1900-01-01): "montante máximo de 3 000 000
(euro) e um período máximo de 30 dias seguidos". -/
def spcTotalMax : Int := 3000000
def spcDiasMax : Nat := 30

/-- Reading A: every daily amount within the n.º 3 band. -/
def spcValidaA (ds : List Int) : Prop := ds.length ≤ spcDiasMax ∧ ∀ d ∈ ds, spcDiaMin ≤ d ∧ d ≤ spcDiaMax
/-- Reading B: n.º 4 "variáveis ... no sentido crescente" amounts bounded only by the total. -/
def spcValidaB (ds : List Int) : Prop := ds.length ≤ spcDiasMax ∧ (∀ d ∈ ds, spcDiaMin ≤ d) ∧ ds.sum ≤ spcTotalMax

theorem sum_le_len_mul (ds : List Int) (M : Int) (h : ∀ d ∈ ds, d ≤ M) : ds.sum ≤ ds.length * M := by
  induction ds with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons]
    have hx := h x (List.mem_cons_self ..)
    have := ih (fun d hd => h d (List.mem_cons_of_mem _ hd))
    rw [Int.natCast_add, Int.add_mul]; omega

theorem spc_cap_redundant_A (ds : List Int) (h : spcValidaA ds) : ds.sum ≤ spcTotalMax := by
  obtain ⟨hl, hd⟩ := h
  have := sum_le_len_mul ds spcDiaMax (fun d hm => (hd d hm).2)
  simp only [spcDiaMax, spcTotalMax, spcDiasMax] at *
  have : (ds.length : Int) ≤ 30 := by omega
  omega

theorem spc_cap_attained : spcValidaA (List.replicate 30 100000) ∧ (List.replicate 30 (100000 : Int)).sum = spcTotalMax := by
  refine ⟨⟨by simp [spcDiasMax], ?_⟩, by decide⟩
  intro d hd
  rw [List.eq_of_mem_replicate hd]; decide

theorem spc_cap_binding_B : spcValidaB [2000, 2998000] ∧ ¬ spcValidaA [2000, 2998000] := by
  refine ⟨⟨by decide, by decide, by decide⟩, ?_⟩
  intro ⟨_, h⟩
  have := (h 2998000 (by simp)).2
  simp [spcDiaMax] at this

/-- Source: Lei 16/2022 [anexo] art. 179 n.º 1 b)–c), art. 181 n.º 5 (vigor 1900-01-01): bans and
suspensions "até ao máximo de dois anos"; art. 181 n.ºs 1, 4: hearing "não inferior a 10 dias úteis",
communication "no prazo de dois dias úteis"; art. 182 n.º 3: provisional measures "prorrogada por mais
66 dias úteis"; art. 179 n.º 2: delivery "no prazo de 30 dias úteis". -/
def maxInterdicaoAnos : Nat := 2
def audiencia181DU : Nat := 10
def comunicacao181DU : Nat := 2
def prorrogacao182DU : Nat := 66
def entrega179DU : Nat := 30

/-! ## 9. Financial contribution (art. 167.º, Anexos IV and V) -/

/-- Source: Lei 16/2022 [anexo] Anexo IV (vigor 2024-12-21): brackets "De … a …" in whole euros:
0: 0–250 000; 1: 250 001–1 500 000; 2: 1 500 001–"Sem limite". Income `r` in cents. -/
def escalao (r : Int) : Option Nat :=
  if 0 ≤ r ∧ r ≤ 25000000 then some 0
  else if 25000100 ≤ r ∧ r ≤ 150000000 then some 1
  else if 150000100 ≤ r then some 2 else none

/-- Source: Lei 16/2022 [anexo] Anexo IV (vigor 2024-12-21): "T1 = 2 500" euros (cents). -/
def T1 : Int := 250000

/-- Source: Lei 16/2022 [anexo] Anexo V (vigor 2026-01-15): "t2 = (C − T1·n1)/∑R2", "T2 = t2 × R2".
Scaled by S = ∑R2: contribution × S. Bracket boundaries read as upper limits (gap closed). -/
def contribScaled (C : Int) (n1 : Int) (S r : Int) : Int :=
  if r ≤ 25000000 then 0 else if r ≤ 150000000 then T1 * S else (C - T1 * n1) * r

theorem escalao_gap_iff (r : Int) (h : 0 ≤ r) :
    escalao r = none ↔ (25000000 < r ∧ r < 25000100) ∨ (150000000 < r ∧ r < 150000100) := by
  simp only [escalao]; split
  · simp; omega
  · split
    · simp; omega
    · split <;> simp <;> omega

theorem escalao_total_whole_euros (r : Int) (h : 0 ≤ r) (he : r % 100 = 0) : (escalao r).isSome := by
  simp only [escalao]; split
  · rfl
  · split
    · rfl
    · split
      · rfl
      · omega

theorem sum_scaled (k : Int) (rs : List Int) : (rs.map (fun r => k * r)).sum = k * rs.sum := by
  induction rs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, Int.mul_add]

/-- Budget balance: escalão-1 flat fees plus the escalão-2 contributions equal C exactly. -/
theorem budget_balance (C n1 : Int) (rs : List Int) :
    T1 * n1 * rs.sum + (rs.map (fun r => (C - T1 * n1) * r)).sum = C * rs.sum := by
  rw [sum_scaled, ← Int.add_mul]; congr 1; omega

theorem sum_map_eq_const (k : Int) (f : Int → Int) (l : List Int) (h : ∀ r ∈ l, f r = k) :
    (l.map f).sum = l.length * k := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [h x (List.mem_cons_self ..), ih (fun r hr => h r (List.mem_cons_of_mem _ hr)),
      Int.natCast_add, Int.add_mul]; omega

theorem sum_map_eq_on (f g : Int → Int) (l : List Int) (h : ∀ r ∈ l, f r = g r) :
    (l.map f).sum = (l.map g).sum := by
  rw [List.map_congr_left h]

/-- Budget balance stated on `contribScaled` itself: with `r1s` the incomes of the escalão-1
entities (n1 = their number) and `r2s` those of escalão 2 (S = ∑R2), the escalão-1 flat fees plus
the escalão-2 contributions equal C exactly (both sides × S). Escalão-0 entities pay 0. -/
theorem budget_balance_brackets (C : Int) (r1s r2s : List Int)
    (h1 : ∀ r ∈ r1s, 25000000 < r ∧ r ≤ 150000000) (h2 : ∀ r ∈ r2s, 150000000 < r) :
    (r1s.map (contribScaled C r1s.length r2s.sum)).sum +
      (r2s.map (contribScaled C r1s.length r2s.sum)).sum = C * r2s.sum := by
  have e1 := sum_map_eq_const (T1 * r2s.sum) (contribScaled C r1s.length r2s.sum) r1s
    (fun r hr => by
      have := h1 r hr
      simp only [contribScaled, show ¬ r ≤ 25000000 by omega, show r ≤ 150000000 by omega, if_false,
        if_true])
  have e2 := sum_map_eq_on (contribScaled C r1s.length r2s.sum)
    (fun r => (C - T1 * r1s.length) * r) r2s
    (fun r hr => by
      have := h2 r hr
      simp only [contribScaled, show ¬ r ≤ 25000000 by omega, show ¬ r ≤ 150000000 by omega,
        if_false])
  rw [e1, e2, sum_scaled]
  have := budget_balance C r1s.length r2s
  rw [sum_scaled] at this
  rw [← this, Int.mul_comm (r1s.length : Int) (T1 * r2s.sum), Int.mul_assoc, Int.mul_assoc,
    Int.mul_comm (List.sum r2s) (r1s.length : Int)]

theorem t2_negative (C n1 S r : Int) (hC : C < T1 * n1) (hr : 150000000 < r) :
    contribScaled C n1 S r < 0 := by
  simp only [contribScaled, show ¬ r ≤ 25000000 by omega, show ¬ r ≤ 150000000 by omega, if_false]
  exact Int.mul_neg_of_neg_of_pos (by omega) (by omega)

/-- The contribution is non-decreasing in income (cents) iff t2 · 1 500 000,01 € ≥ 2 500 €
(C ≥ T1·n1), i.e. iff t2 ≳ 0,1667 %. -/
theorem contrib_mono_iff (C n1 S : Int) (hS : 0 < S) (hC : T1 * n1 ≤ C) :
    (∀ r1 r2, 0 ≤ r1 → r1 ≤ r2 → contribScaled C n1 S r1 ≤ contribScaled C n1 S r2) ↔
      T1 * S ≤ (C - T1 * n1) * 150000001 := by
  constructor
  · intro h
    have := h 150000000 150000001 (by omega) (by omega)
    simpa [contribScaled] using this
  · intro hb r1 r2 h0 h12
    have hT : 0 ≤ T1 * S := Int.mul_nonneg (by decide) (by omega)
    have hk : 0 ≤ C - T1 * n1 := by omega
    simp only [contribScaled]
    split <;> split <;> (try split) <;> (try split)
    all_goals first
      | omega
      | (have := Int.mul_le_mul_of_nonneg_left (show 150000001 ≤ r2 by omega) hk; omega)
      | exact Int.mul_le_mul_of_nonneg_left h12 hk

/-- Source: Lei 16/2022 [anexo] art. 167-A n.º 1 a)–b), n.º 2 (vigor 2026-01-15): payment on
account in December of year n, then the difference (negative = refund) by 30 November of n+1. -/
def acerto167A (liquidada porConta : Int) : Int := liquidada - porConta

end Law.Comunicacoes.Lei16_2022
