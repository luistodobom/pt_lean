import Law.Common

/-!
# RGICSF — Regime Geral das Instituições de Crédito e Sociedades Financeiras

## What is formalized (sources: `DL 298/1992 [corpo]`, consolidated text of the base act in
`data/dre.sqlite3`; the republications annexed to Lei 23-A/2022 and Lei 35/2018 duplicate this text
and are not used; vigor dates per article in each docstring)

* **Qualifying holdings**: art. 2.º-A kk) (10 % definition), art. 102.º n.ºs 1–2, 7 (prior notice when
  10 %, 20 %, ⅓ or 50 % is reached or crossed; 2 business-day acknowledgement), art. 103.º n.ºs 3–6,
  9–10 (60 business-day assessment; requests until the 50th business day; suspension capped at
  30 / 20 business days; tacit non-opposition; 1-year default completion period), art. 104.º n.ºs
  1–3 (5 % ex-post notice in 15 days; 30-day answer), art. 107.º n.ºs 1–2 (decreases below 20 %, ⅓,
  50 % or ceasing to be qualifying), art. 12.º-A n.ºs 1–3 (30-day Banco de Portugal deadlines
  "interrompem-se" on information requests, at most 60 days in total), art. 101.º n.ºs 1, 4 (25 % /
  3 or 5 years), art. 109.º n.ºs 1–2 (credit to qualifying holders: 10 % / 30 % of own funds).
* **Remuneration**: art. 115.º-F n.ºs 2–4, 6 (variable ≤ 100 % of fixed, ≤ 200 % with shareholder
  approval by ⅔ with a 50 % quorum or ¾ of those present; notional discount on at most ¼ of the
  variable), art. 115.º-E n.ºs 7, 8, 10, 20 b) (deferral ≥ 40 % / ≥ 60 % if "particularmente
  elevado", always so above 1 000 000 €; pro-rata vesting; exemption ≤ 50 000 € and ≤ ⅓ of total).
* **MREL / buffers**: art. 138.º-AZ n.ºs 2–4, 6 c), 7–8 (8 % TLOF subordination; lower floor
  (1 − A/B) × 8 % with A = 3,5 % TREA, B = 18 % TREA + CBR; 27 % TREA cap; 30 % / 20 % head-counts
  rounded up; cap max(8 % TLOF, 2C + 2D + E)), art. 138.º-AW n.º 1 (13,5 % TREA / 5 % LRE above
  100 000 000 000 €), art. 138.º-AB n.º 3 (MDA factors 0 / 0,2 / 0,4 / 0,6 by quartile of the CBR;
  n.º 4 is garbled in the DB as "(ver documento original)").
* **Resolution and bail-in**: art. 145.º-U n.º 4 (own funds written down first), n.º 6 e) (worker
  claims; two readings), n.ºs 12–14 (Resolution Fund support: ≥ 8 % TLOF bail-in, ≤ 5 % TLOF;
  alternative 20 % TREA / 3 % / 900 000 000 000 €), art. 145.º-V n.º 3 (write-down in reverse order
  of the insolvency ranking), art. 145.º-W n.ºs 1, 5–8 (reorganisation-plan deadlines).
* **Creditor hierarchy**: art. 166.º-A n.ºs 1–5 (vigor 2019-03-14) with `DL 53/2004 [anexo]` art. 47.º
  n.º 4 (CIRE classes) and `DL 199/2006 [corpo]` art. 8.º-A n.º 1 (senior non-preferred).
* **Deposit guarantee**: art. 166.º n.ºs 1, 2, 4 d), f) (100 000 € per depositor per institution;
  temporary high balances for one year; equal shares in joint accounts), art. 167.º n.ºs 1, 2, 7 a),
  10 (7 business days; 90 days; 5 business days for the Banco de Portugal's verification; 2
  business days for the depositor list), art. 159.º n.ºs 2–3 (0,8 % target; ⅔ trigger; 6 years).
* **Coimas**: art. 210.º, 211.º n.ºs 1–2 (frames and the 10 % turnover raise), 211.º-A (2 × benefit),
  205.º n.ºs 2–3 (negligence halves the maximum; attempt specially attenuated), 206.º n.º 6 (coima
  should exceed the benefit), 209.º (prescription 5 years; suspension caps 30 months / 5 years,
  doubled with a Constitutional Court appeal), 212.º n.º 3 (inhibition ≤ 3 / 10 years), 223.º n.º 3
  (suspension 2–5 years), 227.º-A n.º 2 (summary process: ≤ 5 × minimum; ≤ 20 × highest minimum in
  concurrence), 225.º n.ºs 3–5 (destination of coimas). General part re-stated locally:
  `DL 433/1982 [corpo]` art. 18.º n.ºs 2–3 (vigor 1995-10-01).

Units: money in cents (ℕ or ℤ); percentages of holdings in **sixtieths** (10 % = 6/60, 20 % = 12/60,
⅓ = 20/60, 50 % = 30/60, 5 % = 3/60) so that the ⅓ threshold is exact; rates in milli-percent
(1 % = 1000) where a product with a money amount is needed (results in 10⁻⁵ cent); deadlines in
days or abstract business-day counts; business days on a day number skip Saturdays and Sundays only
(public holidays are not modelled).

## FINDINGS (all proved below)
* `aviso102_iff_nivel`, `nivel_mono`, `aviso102_split`: prior notice under 102.º n.º 2 is required
  **exactly** when the number of thresholds attained increases; consequently splitting an
  acquisition into several steps never avoids notice — if the whole operation crosses a threshold,
  some step does (the anti-avoidance clause of n.º 3 is implied for sequential steps).
  `aviso107_iff_102`: the downward ladder of 107.º n.º 1 (20 %, ⅓, 50 % + ceasing to be qualifying)
  is exactly the mirror of the upward ladder of 102.º n.º 2 (the "missing" 10 % rung of 107.º is
  supplied by "deixar de deter participação qualificada").
* `termo103_agregado_le`, `termo103_por_pedido_ilimitado`, `termo103_leituras_um_pedido`: art. 103.º
  n.º 5 makes *every* information request suspend the 60 business-day period, and n.º 6 caps "a
  suspensão". If the cap is per request, the period is **unbounded** (repeated requests on the 50th
  business day, which n.º 3 allows); the aggregate reading yields the bound of 90 (80) business
  days (as does the CRD art. 22(3) rule that only the first request suspends, which the Portuguese
  text omits). The readings agree for a single request.
* `prazo12A_suspensao_le`, `prazo12A_interrupcao_ilimitado`: art. 12.º-A n.º 2 says 30-day deadlines
  "interrompem-se". Read as a true interruption (count restarts, CC 326.º), the 60-day cap of n.º 3
  on the *duration* of interruptions does not bound the deadline (zero-length interruptions on day
  29 restart it indefinitely); read as a suspension the deadline is ≤ 90 days.
* `credito109_agregado_redundante`, `credito109_agregado_vincula`: the 30 % aggregate limit of 109.º
  n.º 2 is implied by the 10 % individual limit of n.º 1 whenever there are at most 3 qualifying
  holders (groups); it can bind only with ≥ 4.
* `isencao_implica_115F`: an employee exempted by 115.º-E n.º 20 b) (variable ≤ ⅓ of total) always
  has variable ≤ ½ of fixed, so 115.º-F n.º 2 (≤ 100 %) is automatically met.
* `diferimento_cliff_1M`, `diferimento_cliff_50k`: at the 1 000 000 € line of 115.º-E n.º 10 the
  maximum non-deferred amount *falls* — every variable remuneration in (1 000 000 €, 1 500 000 €)
  can be paid up-front less than exactly 1 000 000 €; similarly one cent above the 50 000 € exemption
  of n.º 20 b) cuts the up-front maximum from 50 000 € to 30 000 €.
* `desconto115F_limite`, `desconto115F_justo`: with the discount of 115.º-F n.º 6 (on at most ¼ of the
  variable, discount rate ≤ 100 %), the nominal variable can reach at most ⁴⁄₃ of the cap, i.e.
  ⁸⁄₃ of fixed with shareholder approval, and that bound is attained.
* `quorum115F_mono`: under 115.º-F n.º 4 b) (votes present used as the proxy for capital present) a
  proposal that passes without the 50 % quorum (¾ of the
  votes present) also passes with it (⅔ of the votes cast): reaching quorum never hurts.
* `piso138AZ_limite`, `piso138AZ_mono`: the lowered subordination amount of 138.º-AZ n.º 3 b) is always
  > ²⁹⁄₃₆ × 8 % TLOF ≈ 6,44 % TLOF whatever the CBR, and a higher CBR can only raise the floor.
  `contagem138AZ`, `contagem138AZ_esgota`: ⌈20 %⌉ ≤ ⌈30 %⌉ always, but for 1, 2, 3 and 6 resolution
  entities the n.º 6 c) cohort alone exhausts the n.º 7 head-count cap.
* `mda_mono`, `mda_leituras_fronteira`: both possible quartile conventions for the garbled 138.º-AB
  n.º 4 give monotone MDA factors and differ only at the three exact quartile boundaries.
* `trabalhador_leituraA_mono`, `trabalhador_leituraB_inversao`: in 145.º-U n.º 6 e) the "salvo" can be
  read as a further exception (BRRD art. 44(2)(g)(i): risk-takers' variable pay is bail-inable) or as
  an exception to the exception (it is shielded). Under reading B a risk-taker's non-CBA variable
  pay is shielded while an ordinary employee's is not — being a material risk-taker *increases*
  protection, contrary to 115.º-E n.º 12; reading A never does.
* `hierarquia_literal_sem_ordem`, `hierarquia_coerente_ordem`, `hierarquia_coerente_cadeia`: read
  literally, 166.º-A creates a cycle (n.º 4 deposits rank above "todos os demais privilégios",
  including the labour/tax/justice privileges that n.º 2 places above covered deposits, which n.º 4
  in turn places above n.º 4 deposits) — no strict order is compatible with it. Reading "demais" as
  excluding the n.º 2 exceptions gives a strict total order, uniquely determined by the statutory
  edges.
* `cascata_soma`, `cascata_prioridade`, `cascata_mono`: the 145.º-V n.º 3 write-down cascade absorbs
  min(loss, total), touches a class only after all junior classes are exhausted, and is monotone in
  the loss.
* `fr145U_excecao_vazia`, `fr145U_excecao_numerica`: the exception in 145.º-U n.º 14 ("depósitos
  garantidos … que não beneficiem do privilégio creditório previsto no artigo 166.º-A") is empty if
  "dentro do limite previsto no artigo 166.º" (166.º-A n.º 1) means the 166.º limit regime (this is
  close to definitional); if it means the 100 000 € figure, the exception is exactly the guaranteed
  temporary high balances of 166.º n.º 2 above 100 000 €.
* `cobertura_subaditiva`, `cobertura_conjunta`, `temporario_leituraB_salto`: coverage is
  subadditive (splitting across institutions never lowers it), a joint account with n holders (no
  other deposits) is covered for at least min(balance, 100 000 €) and at most
  min(balance, n × 100 000 €); reading 166.º n.º 2 as lifting the whole limit creates
  a cliff (1 cent of temporary deposit brings the entire excess above 100 000 € into coverage) while the per-deposit reading is
  1-Lipschitz (`temporario_leituraA_lipschitz`).
* `reembolso167_dias`, `reembolso167_cadeia`: 7 business days are always 9–11 calendar days; the
  chain 167.º n.º 7 a) + n.º 1 (5 + 7 business days) is always 16–18 calendar days, far inside the
  90-day regime of n.º 2.
* `negligencia_ordem_A_falha`, `negligencia_ordem_B_ok`: combining 211.º-A (max raised to 2 × benefit)
  with 205.º n.º 2 (negligence halves the max): raising then halving makes the 206.º n.º 6 goal
  ("exceder o benefício") unattainable whenever the benefit is ≥ half the frame maximum; halving then
  raising always leaves it attainable.
* `art211A_vs_rgco18`: 211.º-A always allows at least the RGCO 18.º n.º 2 raise, strictly more iff
  the benefit exceeds half the maximum.
* `sumarissimo_concurso_ge`, `sumarissimo_concurso_lt`: the 227.º-A n.º 2 concurrence cap
  (20 × highest minimum) is never below the sum of the individual caps (5 × minimum each) for up to 4
  infractions, and can be below it with 5.
* `coimas_esp_domina`: for every subject, turnover and benefit, the especialmente grave frame
  dominates the grave frame (minimum and raised maximum).

## Deliberately left out
Qualitative criteria (103.º n.º 2, 115.º-C n.º 3, 206.º n.ºs 2–4), the reference to EBA guidelines
in 115.º-F n.º 6 (the discount *rate* is a parameter ≤ 100 %), the quartile formula of 138.º-AB n.º 4
(absent from the DB; both conventions modelled), CRR quantities (TREA, LRE, requirements C, D, E are
parameters), public holidays in business-day counts, the internal order of the justice/labour/tax
privileges (outside the RGICSF; lumped as one class), and the list of conduct infractions of 210.º /
211.º (formalized only as frames). Art. 100.º is revoked (DB state 4) and not used.
-/

namespace Law.Financeiro.RGICSF

/-! ## 1. Participações qualificadas (arts. 2.º-A kk), 102.º–109.º, 12.º-A) -/

/-- Thresholds of art. 102.º n.º 2 in sixtieths: 10 % (the definition of qualifying holding),
20 %, um terço, 50 %.
Source: DL 298/1992 [corpo] art. 102 n.º 2 (vigor 2018-08-01); art. 2-A kk) (vigor 2025-03-22) -/
def limiares102 : List Nat := [6, 12, 20, 30]

/-- Thresholds of art. 107.º n.º 1 (decreases): 20 %, um terço, 50 % (sixtieths).
Source: DL 298/1992 [corpo] art. 107 n.º 1 (vigor 2010-05-27) -/
def limiares107 : List Nat := [12, 20, 30]

/-- Holding `a` out of total `b` attains threshold `k`/60. -/
def atinge (a b k : Nat) : Prop := k * b ≤ 60 * a

/-- Number of 102.º thresholds attained by a holding `a`/`b`. -/
def nivel (a b : Nat) : Nat :=
  (if 6 * b ≤ 60 * a then 1 else 0) + (if 12 * b ≤ 60 * a then 1 else 0) +
  (if 20 * b ≤ 60 * a then 1 else 0) + (if 30 * b ≤ 60 * a then 1 else 0)

/-- Prior notice under art. 102.º n.ºs 1–2: the operation (from `a` to `a'`, capital `b`) makes the
holding attain or exceed a threshold it did not attain before. Not modelled: the "filial" trigger of
n.º 2 and qualifying holdings by significant influence below 10 % (2.º-A kk)).
Source: DL 298/1992 [corpo] art. 102 n.ºs 1–2 (vigor 2018-08-01) -/
def aviso102 (a a' b : Nat) : Prop := ∃ k ∈ limiares102, ¬ atinge a b k ∧ atinge a' b k

/-- Prior information under art. 107.º n.º 1: falling below 20 %, ⅓ or 50 %, or ceasing to hold a
qualifying holding (below 10 %; significant influence not modelled).
Source: DL 298/1992 [corpo] art. 107 n.º 1 (vigor 2010-05-27) -/
def aviso107 (a a' b : Nat) : Prop :=
  (∃ k ∈ limiares107, atinge a b k ∧ ¬ atinge a' b k) ∨ (atinge a b 6 ∧ ¬ atinge a' b 6)

/-- Ex-post notice of art. 104.º n.º 1: 5 % (3/60) is attained; deadline 15 days.
Source: DL 298/1992 [corpo] art. 104 n.ºs 1–3 (vigor 2010-05-27) -/
def aviso104 (a b : Nat) : Prop := atinge a b 3
/-- Source: DL 298/1992 [corpo] art. 104 n.º 1 (vigor 2010-05-27) -/
def prazo104 : Nat := 15
/-- Source: DL 298/1992 [corpo] art. 104 n.º 2; art. 107 n.º 2 (vigor 2010-05-27) -/
def prazoResposta104 : Nat := 30

theorem aviso102_iff_nivel (a a' b : Nat) : aviso102 a a' b ↔ nivel a b < nivel a' b := by
  simp only [aviso102, limiares102, atinge, nivel, List.mem_cons, List.mem_nil_iff, or_false,
    exists_eq_or_imp, exists_eq_left]
  by_cases h1 : 6 * b ≤ 60 * a <;> by_cases h2 : 12 * b ≤ 60 * a <;>
    by_cases h3 : 20 * b ≤ 60 * a <;> by_cases h4 : 30 * b ≤ 60 * a <;>
    by_cases g1 : 6 * b ≤ 60 * a' <;> by_cases g2 : 12 * b ≤ 60 * a' <;>
    by_cases g3 : 20 * b ≤ 60 * a' <;> by_cases g4 : 30 * b ≤ 60 * a' <;>
    simp only [h1, h2, h3, h4, g1, g2, g3, g4, ↓reduceIte, not_true, not_false_eq_true, and_true,
      and_false, or_false, or_true] <;>
    (try simp) <;> omega

theorem nivel_mono {a a' : Nat} (b : Nat) (h : a ≤ a') : nivel a b ≤ nivel a' b := by
  unfold nivel
  by_cases h1 : 6 * b ≤ 60 * a <;> by_cases h2 : 12 * b ≤ 60 * a <;>
    by_cases h3 : 20 * b ≤ 60 * a <;> by_cases h4 : 30 * b ≤ 60 * a <;>
    by_cases g1 : 6 * b ≤ 60 * a' <;> by_cases g2 : 12 * b ≤ 60 * a' <;>
    by_cases g3 : 20 * b ≤ 60 * a' <;> by_cases g4 : 30 * b ≤ 60 * a' <;>
    simp only [h1, h2, h3, h4, g1, g2, g3, g4, ↓reduceIte] <;> omega

/-- Anti-avoidance: splitting an acquisition `a → c` through an intermediate `m` never avoids the
102.º notice. -/
theorem aviso102_split {a m c b : Nat} (h : aviso102 a c b) (h1 : a ≤ m) (h2 : m ≤ c) :
    aviso102 a m b ∨ aviso102 m c b := by
  rw [aviso102_iff_nivel] at h ⊢
  rw [aviso102_iff_nivel]
  have := nivel_mono b h1
  have := nivel_mono b h2
  omega

/-- The 107.º downward ladder (plus ceasing to be qualifying) mirrors the 102.º upward ladder.
NB: near-definitional — `aviso107` already reads "deixar de deter participação qualificada" as
falling below 10 % (significant influence and the "filial" clauses of 102.º n.º 2 / 107.º n.º 1 are
not modelled); the theorem only checks that {20 %, ⅓, 50 %} ∪ {10 %} is the 102.º list. -/
theorem aviso107_iff_102 (a a' b : Nat) : aviso107 a a' b ↔ aviso102 a' a b := by
  simp only [aviso107, aviso102, limiares107, limiares102, atinge, List.mem_cons, List.mem_nil_iff,
    or_false, exists_eq_or_imp, exists_eq_left]
  omega

/-- Assessment period: 60 business days (art. 103.º n.º 4); requests up to the 50th (n.º 3).
Source: DL 298/1992 [corpo] art. 103 n.ºs 3–4 (vigor 2022-12-10) -/
def prazo103 : Nat := 60
/-- Source: DL 298/1992 [corpo] art. 103 n.º 3 (vigor 2022-12-10) -/
def ultimoDiaPedido103 : Nat := 50
/-- Suspension cap: 30 business days (third country / not supervised under the listed
directives), 20 otherwise. Source: DL 298/1992 [corpo] art. 103 n.º 6 a)–b) (vigor 2022-12-10) -/
def limiteSusp103 (terceiro : Bool) : Nat := if terceiro then 30 else 20
/-- Acknowledgement: 2 business days. Source: DL 298/1992 [corpo] art. 102 n.ºs 7–8 (vigor 2018-08-01) -/
def prazoRececao102 : Nat := 2
/-- Default completion period after non-opposition: one year (days).
Source: DL 298/1992 [corpo] art. 103 n.º 10 (vigor 2022-12-10) -/
def prazoRealizacao103 : Nat := 365

/-- Plain list sum (ℕ). -/
def lsum : List Nat → Nat
  | [] => 0
  | x :: xs => x + lsum xs

/-- A request is admissible if made on or before the 50th business day of the (suspended) count.
A request is `(dia, duracao)`: elapsed business day of the count, and length of the suspension. -/
def pedidosValidos (ps : List (Nat × Nat)) : Prop := ∀ p ∈ ps, p.1 ≤ ultimoDiaPedido103

/-- Aggregate reading of 103.º n.º 6: the *total* suspension is capped.
End of the period, in business days after the 102.º n.º 7 acknowledgement. -/
def termo103Agregado (ps : List (Nat × Nat)) (terceiro : Bool) : Nat :=
  prazo103 + min (lsum (ps.map Prod.snd)) (limiteSusp103 terceiro)

/-- Per-request reading of 103.º n.º 6: each request's suspension is capped. -/
def termo103PorPedido (ps : List (Nat × Nat)) (terceiro : Bool) : Nat :=
  prazo103 + lsum (ps.map (fun p => min p.2 (limiteSusp103 terceiro)))

theorem termo103_agregado_le (ps : List (Nat × Nat)) (t : Bool) :
    termo103Agregado ps t ≤ 90 ∧ (t = false → termo103Agregado ps t ≤ 80) := by
  unfold termo103Agregado limiteSusp103 prazo103
  cases t <;> simp <;> omega

theorem lsum_replicate (n x : Nat) : lsum (List.replicate n x) = n * x := by
  induction n with
  | zero => simp [lsum]
  | succ n ih => simp [List.replicate_succ, lsum, ih, Nat.succ_mul]; omega

/-- Per-request reading: the 103.º period has no upper bound. Context: CRD art. 22(3) (Directive
2013/36/EU, which 103.º transposes) says further requests "shall not result in an interruption of the
assessment period"; the Portuguese text omits that sentence, and under the CRD reading only the
first request suspends (bound 90 / 80 as well). The finding concerns the literal Portuguese text. -/
theorem termo103_por_pedido_ilimitado (N : Nat) (t : Bool) :
    ∃ ps, pedidosValidos ps ∧ termo103PorPedido ps t > N := by
  refine ⟨List.replicate (N + 1) (50, 20), ?_, ?_⟩
  · intro p hp
    rw [List.eq_of_mem_replicate hp]; decide
  · unfold termo103PorPedido
    rw [List.map_replicate, lsum_replicate]
    cases t <;> simp [limiteSusp103, prazo103] <;> omega

theorem termo103_leituras_um_pedido (d s : Nat) (t : Bool) :
    termo103Agregado [(d, s)] t = termo103PorPedido [(d, s)] t := by
  simp [termo103Agregado, termo103PorPedido, lsum]

/-- Deadline of a 30-day Banco de Portugal competence (12.º-A n.º 2) and the 60-day cap (n.º 3).
Source: DL 298/1992 [corpo] art. 12-A n.ºs 1–3 (vigor 2022-12-10) -/
def prazo12A : Nat := 30
/-- Source: DL 298/1992 [corpo] art. 12-A n.º 3 (vigor 2022-12-10) -/
def limiteInterr12A : Nat := 60

/-- An interruption episode: days of the count elapsed when the request is made (`< 30`) and
the duration until the answer. Valid if total duration ≤ 60 (n.º 3). -/
def interrValidas (es : List (Nat × Nat)) : Prop :=
  (∀ e ∈ es, e.1 < prazo12A) ∧ lsum (es.map Prod.snd) ≤ limiteInterr12A

/-- Interruption reading (CC 326.º: time elapsed is lost, count restarts): calendar length. -/
def duracaoInterrupcao (es : List (Nat × Nat)) : Nat :=
  lsum (es.map (fun e => e.1 + e.2)) + prazo12A

/-- Suspension reading: the count only pauses; the elapsed days sum to < 30 overall. -/
def duracaoSuspensao (es : List (Nat × Nat)) : Nat :=
  prazo12A + lsum (es.map Prod.snd)

theorem prazo12A_suspensao_le (es : List (Nat × Nat)) (h : interrValidas es) :
    duracaoSuspensao es ≤ 90 := by
  unfold duracaoSuspensao; unfold interrValidas limiteInterr12A at h; simp [prazo12A]; omega

theorem prazo12A_interrupcao_ilimitado (N : Nat) :
    ∃ es, interrValidas es ∧ duracaoInterrupcao es > N := by
  refine ⟨List.replicate (N + 1) (29, 0), ⟨?_, ?_⟩, ?_⟩
  · intro e he; rw [List.eq_of_mem_replicate he]; decide
  · rw [List.map_replicate, lsum_replicate]; simp [limiteInterr12A]
  · unfold duracaoInterrupcao
    rw [List.map_replicate, lsum_replicate]; simp [prazo12A]; omega

/-- Art. 101.º: > 25 % of voting rights in a non-financial company for more than 3 years
(5 years through SCR / SGPS). Holding `a`/`b`, years `t`.
Source: DL 298/1992 [corpo] art. 101 n.ºs 1, 4 (vigor 2009-07-21) -/
def violacao101 (a b t : Nat) (viaSCR : Bool) : Prop :=
  4 * a > b ∧ t > (if viaSCR then 5 else 3)

/-- Art. 109.º n.ºs 1–2: credit to each qualifying holder (with its group) ≤ 10 % of own funds `F`;
aggregate ≤ 30 %. Source: DL 298/1992 [corpo] art. 109 n.ºs 1–2 (vigor 2017-11-25) -/
def limiteIndividual109 (F x : Nat) : Prop := 10 * x ≤ F
/-- Source: DL 298/1992 [corpo] art. 109 n.º 2 (vigor 2017-11-25) -/
def limiteAgregado109 (F : Nat) (xs : List Nat) : Prop := 10 * lsum xs ≤ 3 * F

theorem lsum_le_len_mul (F : Nat) (xs : List Nat) (h : ∀ x ∈ xs, 10 * x ≤ F) :
    10 * lsum xs ≤ xs.length * F := by
  induction xs with
  | nil => simp [lsum]
  | cons x xs ih =>
    simp only [lsum, List.length_cons, Nat.succ_mul]
    have hx := h x (List.mem_cons_self ..)
    have := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    omega

theorem credito109_agregado_redundante (F : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, limiteIndividual109 F x) (hn : xs.length ≤ 3) : limiteAgregado109 F xs := by
  have h1 := lsum_le_len_mul F xs h
  have h2 : xs.length * F ≤ 3 * F := Nat.mul_le_mul_right F hn
  unfold limiteAgregado109; omega

theorem credito109_agregado_vincula (F : Nat) (hF : 0 < F) :
    (∀ x ∈ List.replicate 4 F, limiteIndividual109 (10 * F) x) ∧
      ¬ limiteAgregado109 (10 * F) (List.replicate 4 F) := by
  constructor
  · intro x hx; rw [List.eq_of_mem_replicate hx]; simp [limiteIndividual109]
  · unfold limiteAgregado109; rw [lsum_replicate]; omega

/-! ## 2. Remuneração (arts. 115.º-E, 115.º-F) -/

/-- Cap on the variable component: 100 % of fixed, 200 % with shareholder approval.
Source: DL 298/1992 [corpo] art. 115-F n.ºs 2–3 (vigor 2014-11-23) -/
def tetoVariavel (fixa : Nat) (aprovado : Bool) : Nat := if aprovado then 2 * fixa else fixa

/-- Compliance with 115.º-F n.º 6: a discount rate `r` (milli-percent, ≤ 100 %) applied to a part
`p` of the variable `v` with `4 p ≤ v` (at most one quarter); compared in units of 10⁻⁵ cent.
The condition that `p` be paid in instruments deferred ≥ 5 years is assumed, and the EBA discount
formula is replaced by the bare bound r ≤ 100 % (so ⁴⁄₃ is an upper bound for any EBA rate).
Source: DL 298/1992 [corpo] art. 115-F n.º 6 (vigor 2014-11-23) -/
def conforme115F (v fixa : Nat) (aprovado : Bool) (p r : Nat) : Prop :=
  4 * p ≤ v ∧ r ≤ 100000 ∧ v * 100000 ≤ tetoVariavel fixa aprovado * 100000 + r * p

theorem desconto115F_limite (v fixa p r : Nat) (ap : Bool) (h : conforme115F v fixa ap p r) :
    3 * v ≤ 4 * tetoVariavel fixa ap := by
  obtain ⟨h1, h2, h3⟩ := h
  have : r * p ≤ 100000 * p := Nat.mul_le_mul_right p h2
  omega

theorem desconto115F_justo (fixa k : Nat) (ap : Bool) (h : 3 * k = tetoVariavel fixa ap) :
    conforme115F (4 * k) fixa ap k 100000 ∧ 3 * (4 * k) = 4 * tetoVariavel fixa ap := by
  unfold conforme115F; omega

/-- With approval the nominal variable can reach ⁸⁄₃ of fixed. -/
theorem desconto115F_oito_tercos (v fixa p r : Nat) (h : conforme115F v fixa true p r) :
    3 * v ≤ 8 * fixa := by
  have := desconto115F_limite v fixa p r true h; simp [tetoVariavel] at this; omega

/-- Shareholder vote of 115.º-F n.º 4 b): `f` votes in favour, `e` votes cast, `p` votes present or
represented, `c` share capital (votes). Quorum: half of the capital present.
Source: DL 298/1992 [corpo] art. 115-F n.º 4 b) (vigor 2014-11-23) -/
def aprova115F (f e p c : Nat) : Prop :=
  if c ≤ 2 * p then 2 * e ≤ 3 * f else 3 * p ≤ 4 * f

/-- Same votes (`f` for, `e` cast ≤ `p` present): if the proposal passes without the quorum it also
passes with it, i.e. under `aprova115F` the quorum branch is never harder. -/
theorem quorum115F_mono (f e p c c' : Nat) (he : e ≤ p) (hc : ¬ c ≤ 2 * p)
    (h : aprova115F f e p c) (hc' : c' ≤ 2 * p) : aprova115F f e p c' := by
  unfold aprova115F at *
  rw [if_neg hc] at h; rw [if_pos hc']; omega

/-- Minimum deferred share (percent) under 115.º-E n.º 7, with n.º 10: above 1 000 000 € the
variable is always "particularmente elevado"; `elevado` is the institution's own classification.
Source: DL 298/1992 [corpo] art. 115-E n.ºs 7, 10 (vigor 2022-12-10) -/
def diferimentoMin (v : Nat) (elevado : Bool) : Nat :=
  if elevado || decide (v > 100000000) then 60 else 40

/-- Exemption of 115.º-E n.º 20 b): variable ≤ 50 000 € and ≤ ⅓ of total (fixed + variable).
Source: DL 298/1992 [corpo] art. 115-E n.º 20 b) (vigor 2022-12-10) -/
def isento115E (v fixa : Nat) : Prop := v ≤ 5000000 ∧ 3 * v ≤ fixa + v

instance (v fixa : Nat) : Decidable (isento115E v fixa) := by unfold isento115E; infer_instance

/-- Maximum up-front (non-deferred) amount, ×100 (exact). -/
def maxImediato100 (v fixa : Nat) (elevado : Bool) : Nat :=
  if isento115E v fixa then 100 * v else (100 - diferimentoMin v elevado) * v

theorem isencao_implica_115F (v fixa : Nat) (h : isento115E v fixa) :
    2 * v ≤ fixa ∧ v ≤ tetoVariavel fixa false := by
  unfold isento115E at h; simp [tetoVariavel]; omega

/-- Above 1 000 000 € (and below 1 500 000 €) the up-front maximum is smaller than at exactly
1 000 000 € (non-elevated classification below the line, non-exempt). -/
theorem diferimento_cliff_1M (v fixa : Nat) (hv : 100000000 < v) :
    maxImediato100 v fixa false < maxImediato100 100000000 fixa false ↔ v < 150000000 := by
  have h1 : ¬ isento115E v fixa := by unfold isento115E; omega
  have h2 : ¬ isento115E 100000000 fixa := by unfold isento115E; omega
  simp only [maxImediato100, h1, h2, if_false, diferimentoMin]
  simp [hv]; omega

theorem diferimento_cliff_50k (fixa : Nat) (hf : 10000000 ≤ fixa) :
    maxImediato100 5000000 fixa false = 100 * 5000000 ∧
      maxImediato100 5000001 fixa false ≤ 100 * 3000001 := by
  have h1 : isento115E 5000000 fixa := by unfold isento115E; omega
  have h2 : ¬ isento115E 5000001 fixa := by unfold isento115E; omega
  simp only [maxImediato100, h1, h2, if_true, if_false, diferimentoMin]
  simp

/-- Pro-rata vesting (115.º-E n.º 8): after `k` of `N` years the vested amount `c` satisfies
`N c ≤ k T`. Consequence: the last tranche is at least `T / N`.
Source: DL 298/1992 [corpo] art. 115-E n.º 8 (vigor 2022-12-10) -/
def proRata (N k c T : Nat) : Prop := N * c ≤ k * T

theorem proRata_ultima (N c T : Nat) (hN : 1 ≤ N) (hc : c ≤ T) (h : proRata N (N - 1) c T) :
    T ≤ N * (T - c) := by
  unfold proRata at h
  have e1 : N * (T - c) = N * T - N * c := Nat.mul_sub N T c
  have e2 : (N - 1) * T = N * T - T := by rw [Nat.sub_mul, Nat.one_mul]
  have e3 : N * c ≤ N * T := Nat.mul_le_mul_left N hc
  have e4 : T ≤ N * T := Nat.le_mul_of_pos_left T hN
  omega

/-- Deferral periods: 4–5 years (n.º 7), ≥ 5 for top management of significant institutions
(n.º 9); discretionary pension benefits retained 5 years (n.º 18).
Source: DL 298/1992 [corpo] art. 115-E n.ºs 7, 9, 18 (vigor 2022-12-10) -/
def periodoDiferimentoMin (topoSignificativa : Bool) : Nat := if topoSignificativa then 5 else 4

/-- Identified staff by remuneration (115.º-C n.º 2 e)): ≥ 500 000 € and ≥ the board average.
Source: DL 298/1992 [corpo] art. 115-C n.º 2 e) (vigor 2022-12-10) -/
def identificado115C (rem mediaAdm : Nat) : Prop := 50000000 ≤ rem ∧ mediaAdm ≤ rem

/-! ## 3. MREL, montante de subordinação, MDA (arts. 138.º-AZ, 138.º-AW, 138.º-AB) -/

/-- `A` of 138.º-AZ n.º 3 b): 3,5 % of TREA `R` (10⁻⁵ units).
Source: DL 298/1992 [corpo] art. 138-AZ n.º 3 b) (vigor 1900-01-01) -/
def azA (R : Int) : Int := 3500 * R
/-- `B`: 18 % of TREA plus the combined buffer requirement `cbr` (cents).
Source: DL 298/1992 [corpo] art. 138-AZ n.º 3 b) (vigor 1900-01-01) -/
def azB (R cbr : Int) : Int := 18000 * R + 100000 * cbr
/-- 8 % of total liabilities and own funds `T` (10⁻⁵ units).
Source: DL 298/1992 [corpo] art. 138-AZ n.º 2 (vigor 1900-01-01) -/
def az8 (T : Int) : Int := 8000 * T

/-- A lowered amount `M` (cents) is admissible under n.º 3 b): `M > (1 − A/B) × 8 % T`,
cross-multiplied. -/
def pisoAZ (M R cbr T : Int) : Prop :=
  (M * 100000) * azB R cbr > (azB R cbr - azA R) * az8 T

theorem piso_generico (m B A X : Int) (hB : 0 < B) (hX : 0 ≤ X) (h7 : 36 * A ≤ 7 * B)
    (h : m * B > (B - A) * X) : 36 * m > 29 * X := by
  rw [Int.sub_mul] at h
  have k1 : 0 ≤ (7 * B - 36 * A) * X := Int.mul_nonneg (by omega) hX
  rw [Int.sub_mul, Int.mul_assoc, Int.mul_assoc] at k1
  apply Classical.byContradiction
  intro hc
  have k2 : (36 * m) * B ≤ (29 * X) * B := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  rw [Int.mul_assoc, Int.mul_assoc, Int.mul_comm X B] at k2
  omega

/-- The lowered subordination amount is always above ²⁹⁄₃₆ × 8 % of TLOF (≈ 6,44 %). -/
theorem piso138AZ_limite (M R cbr T : Int) (hR : 0 < R) (hc : 0 ≤ cbr) (hT : 0 ≤ T)
    (h : pisoAZ M R cbr T) : 36 * (M * 100000) > 29 * az8 T := by
  unfold pisoAZ at h
  exact piso_generico _ _ _ _ (by unfold azB; omega) (by unfold az8; omega)
    (by unfold azA azB; omega) h

theorem piso_generico_mono (m A X B1 B2 : Int) (hB : 0 < B1) (h12 : B1 ≤ B2) (hA : 0 ≤ A)
    (hX : 0 ≤ X) (h : m * B2 > (B2 - A) * X) : m * B1 > (B1 - A) * X := by
  rw [Int.sub_mul] at h ⊢
  have kA : 0 ≤ A * X := Int.mul_nonneg hA hX
  by_cases hm : X < m
  · have : X * B1 < m * B1 := Int.mul_lt_mul_of_pos_right hm hB
    rw [Int.mul_comm X B1] at this; omega
  · have k : (X - m) * B1 ≤ (X - m) * B2 := Int.mul_le_mul_of_nonneg_left h12 (by omega)
    rw [Int.sub_mul, Int.sub_mul, Int.mul_comm X B1, Int.mul_comm X B2] at k
    omega

/-- A higher combined buffer requirement can only raise the 138.º-AZ n.º 3 b) floor. -/
theorem piso138AZ_mono (M R c1 c2 T : Int) (hR : 0 < R) (hc : 0 ≤ c1) (h12 : c1 ≤ c2)
    (hT : 0 ≤ T) (h : pisoAZ M R c2 T) : pisoAZ M R c1 T := by
  unfold pisoAZ at *
  exact piso_generico_mono _ _ _ _ _ (by unfold azB; omega) (by unfold azB; omega)
    (by unfold azA; omega) (by unfold az8; omega) h

/-- 27 % TREA cap of 138.º-AZ n.º 4 (10⁻⁵ units). Source: DL 298/1992 [corpo] art. 138-AZ n.º 4
(vigor 1900-01-01) -/
def tetoAZ27 (R : Int) : Int := 27000 * R

/-- Cap of 138.º-AZ n.º 8: max(8 % TLOF, 2C + 2D + E) (all in the same units).
Source: DL 298/1992 [corpo] art. 138-AZ n.º 8 (vigor 1900-01-01) -/
def tetoAZ8 (oitoT C D E : Int) : Int := max oitoT (2 * C + 2 * D + E)

/-- Head-counts rounded up: n.º 7 (30 %) and n.º 6 c) (20 %).
Source: DL 298/1992 [corpo] art. 138-AZ n.ºs 6 c), 7 (vigor 1900-01-01) -/
def contagem30 (n : Nat) : Nat := (3 * n + 9) / 10
/-- Source: DL 298/1992 [corpo] art. 138-AZ n.º 6 c) (vigor 1900-01-01) -/
def contagem20 (n : Nat) : Nat := (n + 4) / 5

theorem contagem138AZ (n : Nat) : contagem20 n ≤ contagem30 n ∧ contagem30 n ≤ n ∧
    (1 ≤ n → 1 ≤ contagem30 n) := by
  unfold contagem20 contagem30; omega

/-- For 1, 2, 3 and 6 entities the 20 % cohort exhausts the 30 % cap; for no other number. -/
theorem contagem138AZ_esgota (n : Nat) (hn : 1 ≤ n) :
    contagem20 n = contagem30 n ↔ (n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 6) := by
  by_cases h7 : n < 7
  · have key : ∀ m < 7, 1 ≤ m →
        (contagem20 m = contagem30 m ↔ (m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 6)) := by decide
    exact key n h7 hn
  · have : contagem20 n < contagem30 n := by
      unfold contagem20 contagem30
      have := Nat.div_add_mod (3 * n + 9) 10
      have := Nat.mod_lt (3 * n + 9) (show 10 > 0 by decide)
      have := Nat.div_add_mod (n + 4) 5
      by_cases h9 : n < 9
      · have key : ∀ m < 9, 7 ≤ m → (m + 4) / 5 < (3 * m + 9) / 10 := by decide
        exact key n h9 (by omega)
      · omega
    constructor
    · intro h; omega
    · intro h; omega

/-- 138.º-AW n.º 1: minima for resolution groups above 100 000 000 000 € (TREA `R`, LRE `L`).
Source: DL 298/1992 [corpo] art. 138-AW n.º 1 (vigor 1900-01-01) -/
def minimoAW (ativos R L : Int) : Int × Int :=
  if ativos > 10000000000000 then (13500 * R, 5000 * L) else (0, 0)

/-- MDA factor (per mille) by quartile of the combined buffer requirement `C`, for CET1 excess `x`
below `C`. Lower-closed quartiles `[(q−1)C/4, qC/4)`.
Source: DL 298/1992 [corpo] art. 138-AB n.ºs 3–4 (vigor 2022-12-10; n.º 4 formula absent) -/
def fatorMDA_LC (x C : Nat) : Nat :=
  if 4 * x < C then 0 else if 4 * x < 2 * C then 200 else if 4 * x < 3 * C then 400 else 600

/-- Upper-closed quartiles `((q−1)C/4, qC/4]`. -/
def fatorMDA_UC (x C : Nat) : Nat :=
  if 4 * x ≤ C then 0 else if 4 * x ≤ 2 * C then 200 else if 4 * x ≤ 3 * C then 400 else 600

theorem mda_mono (x y C : Nat) (h : x ≤ y) :
    fatorMDA_LC x C ≤ fatorMDA_LC y C ∧ fatorMDA_UC x C ≤ fatorMDA_UC y C := by
  unfold fatorMDA_LC fatorMDA_UC
  constructor <;> (repeat' split) <;> omega

theorem mda_leituras_fronteira (x C : Nat) :
    fatorMDA_UC x C ≤ fatorMDA_LC x C ∧
      (fatorMDA_LC x C ≠ fatorMDA_UC x C → 4 * x = C ∨ 4 * x = 2 * C ∨ 4 * x = 3 * C) := by
  unfold fatorMDA_LC fatorMDA_UC
  constructor <;> (repeat' split) <;> omega

/-! ## 4. Resolução e recapitalização interna (arts. 145.º-U, 145.º-V, 145.º-W) -/

/-- The write-down cascade of 145.º-V n.º 3: classes listed from the most junior (own funds first,
145.º-U n.º 4) to the most senior; each absorbs what it can of the remaining loss.
Source: DL 298/1992 [corpo] art. 145-V n.º 3 (vigor 1900-01-01); art. 145-U n.º 4 (vigor 2022-12-10) -/
def cascata : Nat → List Nat → List Nat
  | _, [] => []
  | L, c :: cs => min L c :: cascata (L - c) cs

theorem cascata_soma (L : Nat) (cs : List Nat) : lsum (cascata L cs) = min L (lsum cs) := by
  induction cs generalizing L with
  | nil => simp [cascata, lsum]
  | cons c cs ih => simp only [cascata, lsum, ih]; omega

/-- Strict priority: a class is touched only if every more junior class is fully written down. -/
def prioridade : List Nat → List Nat → Prop
  | w :: ws, c :: cs => (w < c → lsum ws = 0) ∧ prioridade ws cs
  | _, _ => True

theorem cascata_zero (cs : List Nat) : lsum (cascata 0 cs) = 0 := by
  rw [cascata_soma]; simp

theorem cascata_prioridade (L : Nat) (cs : List Nat) : prioridade (cascata L cs) cs := by
  induction cs generalizing L with
  | nil => simp [cascata, prioridade]
  | cons c cs ih =>
    simp only [cascata, prioridade]
    refine ⟨fun h => ?_, ih _⟩
    have : L - c = 0 := by omega
    rw [this, cascata_zero]

/-- Pointwise order on lists. -/
def leL : List Nat → List Nat → Prop
  | x :: xs, y :: ys => x ≤ y ∧ leL xs ys
  | [], [] => True
  | _, _ => False

theorem cascata_mono (L L' : Nat) (cs : List Nat) (h : L ≤ L') :
    leL (cascata L cs) (cascata L' cs) := by
  induction cs generalizing L L' with
  | nil => simp [cascata, leL]
  | cons c cs ih => simp only [cascata, leL]; exact ⟨by omega, ih _ _ (by omega)⟩

/-- Worker claims (145.º-U n.º 6 e)): component variable?, regulated by a collective agreement?,
holder identified as material risk-taker (115.º-C)? -/
structure CreditoTrab where
  variavel : Bool
  cct : Bool
  riskTaker : Bool
  deriving DecidableEq, Repr

/-- Reading A (BRRD art. 44(2)(g)(i)): both exceptions remove protection; excluded from bail-in iff
fixed, or variable under a CBA and not a risk-taker.
Source: DL 298/1992 [corpo] art. 145-U n.º 6 e) (vigor 2022-12-10) -/
def excluidoA (c : CreditoTrab) : Bool := !c.variavel || (c.cct && !c.riskTaker)

/-- Reading B ("salvo" as an exception to the exception): risk-takers' variable pay is shielded.
Source: DL 298/1992 [corpo] art. 145-U n.º 6 e) (vigor 2022-12-10) -/
def excluidoB (c : CreditoTrab) : Bool := !c.variavel || c.cct || c.riskTaker

theorem trabalhador_leituraA_mono (c : CreditoTrab) :
    excluidoA { c with riskTaker := true } = true → excluidoA c = true := by
  cases c with
  | mk v k r => cases v <;> cases k <;> cases r <;> decide

theorem trabalhador_leituraB_inversao :
    excluidoB ⟨true, false, true⟩ = true ∧ excluidoB ⟨true, false, false⟩ = false ∧
      excluidoA ⟨true, false, true⟩ = false := by decide

/-- Resolution Fund support under 145.º-U n.ºs 12–13 (amounts in cents; TLOF `T`, TREA `R`,
FR resources `fr`, covered deposits `dep`, assets `ativos`).
Source: DL 298/1992 [corpo] art. 145-U n.ºs 12–13 (vigor 2022-12-10) -/
def apoioFR (bailin apoio T R perdas fr dep ativos : Nat) : Prop :=
  100 * apoio ≤ 5 * T ∧
    (100 * bailin ≥ 8 * T ∨
      (100 * perdas ≥ 20 * R ∧ 100 * fr ≥ 3 * dep ∧ ativos < 90000000000000))

/-- Guarantee limit, 100 000 € (cents), per depositor and institution.
Source: DL 298/1992 [corpo] art. 166 n.º 1 (vigor 2015-03-31) -/
def limite166 : Nat := 10000000
/-- Source: DL 298/1992 [corpo] art. 166 n.º 1 (vigor 2015-03-31) -/
def garantido (saldo : Nat) : Nat := min saldo limite166
/-- Amount guaranteed by the Fund for a depositor with `regular` ordinary balance and `temp`
temporary high balances of 166.º n.º 2 (to which the 100 000 € limit does not apply for one year),
unless excluded under 165.º. Source: DL 298/1992 [corpo] art. 166 n.ºs 1–2 (vigor 2015-03-31) -/
def garantidoFGD (regular temp : Nat) (excluido165 : Bool) : Nat :=
  if excluido165 then 0 else garantido regular + temp
/-- Privileged amount under 166.º-A n.º 1 ("dentro do limite previsto no artigo 166.º"). Two readings
of "limite": `numerico = false` — the limit *regime* of 166.º, including the n.º 2 lifting (so the
privileged amount is the guaranteed amount); `numerico = true` — the 100 000 € figure of n.º 1.
Source: DL 298/1992 [corpo] art. 166-A n.º 1 (vigor 2019-03-14) -/
def privilegiado166A1 (regular temp : Nat) (excluido165 numerico : Bool) : Nat :=
  if excluido165 then 0 else if numerico then min (regular + temp) limite166
  else garantido regular + temp

/-- The carve-out of 145.º-U n.º 14 ("depósitos garantidos … que não beneficiem do privilégio
creditório previsto no artigo 166.º-A") is empty under the regime reading of "limite" in 166.º-A
n.º 1. NB: this is close to definitional — 166.º-A n.º 1 attaches the privilege to exactly the
guaranteed deposits within the 166.º limit, and the model encodes that.
Source: DL 298/1992 [corpo] art. 145-U n.º 14 (vigor 2022-12-10) -/
theorem fr145U_excecao_vazia (regular temp : Nat) (ex : Bool) :
    garantidoFGD regular temp ex - privilegiado166A1 regular temp ex false = 0 := by
  cases ex <;> simp [garantidoFGD, privilegiado166A1]

/-- Under the numeric reading (privilege only up to 100 000 €) the carve-out is non-empty exactly
for temporary high balances of 166.º n.º 2 that push the guaranteed amount above 100 000 €. -/
theorem fr145U_excecao_numerica (regular temp : Nat) :
    garantidoFGD regular temp false - privilegiado166A1 regular temp false true
      = garantido regular + temp - min (regular + temp) limite166 ∧
    (garantidoFGD regular temp false - privilegiado166A1 regular temp false true > 0 ↔
      limite166 < garantido regular + temp) := by
  simp only [garantidoFGD, privilegiado166A1, garantido, limite166]
  simp; omega

/-- Reorganisation plan (145.º-W): 30 days (extendable to 60), assessment 30 days, new plan 15
days, decision 7 days; progress reports every 180 days.
Source: DL 298/1992 [corpo] art. 145-W n.ºs 1, 5–9 (vigor 2022-02-01) -/
def prazosPlano145W : Nat × Nat × Nat × Nat × Nat := (60, 30, 15, 7, 180)

theorem plano145W_le (a b c d : Nat) (ha : a ≤ prazosPlano145W.1)
    (hb : b ≤ prazosPlano145W.2.1) (hc : c ≤ prazosPlano145W.2.2.1)
    (hd : d ≤ prazosPlano145W.2.2.2.1) : a + b + c + d ≤ 112 := by
  simp [prazosPlano145W] at *; omega

/-! ## 5. Graduação de créditos (art. 166.º-A; CIRE 47.º; DL 199/2006 8.º-A) -/

/-- Classes of claims, from the top. `excetuados`: the privileges excepted in 166.º-A n.º 2 (justice
costs, labour claims of the institution's workers, tax / social security), lumped. -/
inductive Classe
  | excetuados | cobertos | pessoaPME | outrosDep | outrosPriv | comuns | naoPreferentes
  | subordinados | fundosProprios
  deriving DecidableEq, Repr

open Classe

/-- Privileged classes (general movable privilege). -/
def privilegiada : Classe → Bool
  | excetuados | cobertos | pessoaPME | outrosDep | outrosPriv => true
  | _ => false

/-- Statutory precedence edges `a ≻ b`. `literal` decides how "todos os demais privilégios" in
n.ºs 2, 4 and 5 is read: literally (all other privileges) or excluding the n.º 2 exceptions.
Source: DL 298/1992 [corpo] art. 166-A n.ºs 1–5 (vigor 2019-03-14); DL 53/2004 [anexo] art. 47
n.º 4 (vigor 1900-01-01); DL 199/2006 [corpo] art. 8-A n.º 1 (vigor 2022-12-10); DL 298/1992
[corpo] art. 145-U n.º 4 (vigor 2022-12-10) -/
def prefere (literal : Bool) (a b : Classe) : Bool :=
  match a, b with
  -- n.º 2: the exceptions rank above covered deposits
  | excetuados, cobertos => true
  -- n.º 2: covered deposits above all other privileges (except the exceptions)
  | cobertos, pessoaPME | cobertos, outrosDep | cobertos, outrosPriv => true
  -- n.º 4: "subordinados aos privilégios … previstos nos números anteriores"; above all others
  | pessoaPME, outrosDep | pessoaPME, outrosPriv => true
  | pessoaPME, excetuados => literal
  -- n.º 5
  | outrosDep, outrosPriv => true
  | outrosDep, excetuados => literal
  -- CIRE 47.º n.º 4 / DL 199/2006 8.º-A / 145.º-U n.º 4
  | outrosPriv, comuns | comuns, naoPreferentes | naoPreferentes, subordinados
  | subordinados, fundosProprios => true
  | _, _ => false

/-- Rank under the coherent reading (0 = most senior). -/
def rank : Classe → Nat
  | excetuados => 0 | cobertos => 1 | pessoaPME => 2 | outrosDep => 3 | outrosPriv => 4
  | comuns => 5 | naoPreferentes => 6 | subordinados => 7 | fundosProprios => 8

def todas : List Classe :=
  [excetuados, cobertos, pessoaPME, outrosDep, outrosPriv, comuns, naoPreferentes, subordinados,
    fundosProprios]

theorem todas_completa (c : Classe) : c ∈ todas := by cases c <;> decide

/-- Literal reading: no strict (irreflexive, transitive) relation contains the statutory edges. -/
theorem hierarquia_literal_sem_ordem (r : Classe → Classe → Prop)
    (hext : ∀ a b, prefere true a b = true → r a b)
    (htr : ∀ a b c, r a b → r b c → r a c) : ¬ (∀ a, ¬ r a a) := by
  intro hirr
  have h1 := hext excetuados cobertos rfl
  have h2 := hext cobertos pessoaPME rfl
  have h3 := hext pessoaPME excetuados rfl
  exact hirr _ (htr _ _ _ (htr _ _ _ h1 h2) h3)

/-- Coherent reading: every statutory edge goes strictly down the rank, and `rank` is injective,
so the induced order is a strict total order. -/
theorem hierarquia_coerente_ordem :
    (∀ a b, prefere false a b = true → rank a < rank b) ∧
      (∀ a b, rank a = rank b → a = b) := by
  constructor
  · intro a b; cases a <;> cases b <;> decide
  · intro a b; cases a <;> cases b <;> decide

/-- …and the edges already chain all consecutive ranks, so the order is uniquely determined. -/
theorem hierarquia_coerente_cadeia :
    prefere false excetuados cobertos ∧ prefere false cobertos pessoaPME ∧
      prefere false pessoaPME outrosDep ∧ prefere false outrosDep outrosPriv ∧
      prefere false outrosPriv comuns ∧ prefere false comuns naoPreferentes ∧
      prefere false naoPreferentes subordinados ∧ prefere false subordinados fundosProprios := by
  decide

/-- Privileged classes all rank above non-privileged ones (CIRE 47.º n.º 4 consistency). -/
theorem privilegiadas_primeiro (a b : Classe) (ha : privilegiada a = true)
    (hb : privilegiada b = false) : rank a < rank b := by
  cases a <;> cases b <;> simp_all [privilegiada, rank]

/-- Tranches of a deposit under 166.º-A: covered part (n.º 1) and excess (n.º 4 for natural persons
and SMEs, n.º 5 otherwise). Source: DL 298/1992 [corpo] art. 166-A n.ºs 1, 4, 5 (vigor 2019-03-14) -/
def tranches (saldo : Nat) (pessoaOuPME : Bool) : List (Classe × Nat) :=
  [(cobertos, garantido saldo), (if pessoaOuPME then pessoaPME else outrosDep, saldo - garantido saldo)]

theorem tranches_soma (s : Nat) (p : Bool) :
    lsum ((tranches s p).map Prod.snd) = s := by
  simp [tranches, lsum, garantido]; omega

/-! ## 6. Garantia de depósitos (arts. 159.º, 166.º, 167.º) -/

/-- Coverage of an aggregate balance. Source: DL 298/1992 [corpo] art. 166 n.ºs 1, 4 a)
(vigor 2015-03-31) -/
def cobertura (s : Nat) : Nat := min s limite166

theorem cobertura_subaditiva (a b : Nat) : cobertura (a + b) ≤ cobertura a + cobertura b := by
  unfold cobertura; omega

theorem cobertura_mono (a b : Nat) (h : a ≤ b) : cobertura a ≤ cobertura b := by
  unfold cobertura; omega

/-- Joint account of `n` holders, equal shares `s` (166.º n.º 4 d), f)): each covered up to the
limit. Modelling choice: the holders have no other deposits at the institution (otherwise each
share is aggregated with them under n.º 4 a) before the limit is applied). Source: DL 298/1992 [corpo] art. 166 n.º 4 d), f) (vigor 2015-03-31) -/
def coberturaConjunta (n s : Nat) : Nat := n * cobertura s

theorem cobertura_conjunta (n s : Nat) (hn : 1 ≤ n) :
    min (n * s) limite166 ≤ coberturaConjunta n s ∧ coberturaConjunta n s ≤ n * limite166 ∧
      coberturaConjunta n s ≤ n * s := by
  unfold coberturaConjunta cobertura
  refine ⟨?_, ?_, Nat.mul_le_mul_left n (Nat.min_le_left _ _)⟩
  · by_cases h : s ≤ limite166
    · rw [Nat.min_eq_left h]; exact Nat.min_le_left _ _
    · have hm : min s limite166 = limite166 := Nat.min_eq_right (by omega)
      rw [hm]
      have : limite166 ≤ n * limite166 := Nat.le_mul_of_pos_left _ hn
      exact Nat.le_trans (Nat.min_le_right _ _) this
  · exact Nat.mul_le_mul_left n (Nat.min_le_right _ _)

/-- 166.º n.º 2 (temporary high balances, one year). Reading A: only those deposits escape the
limit. Source: DL 298/1992 [corpo] art. 166 n.º 2 (vigor 2015-03-31) -/
def coberturaTempA (regular temp : Nat) : Nat := cobertura regular + temp
/-- Reading B: the presence of such a deposit lifts the limit for the whole balance. -/
def coberturaTempB (regular temp : Nat) : Nat :=
  if temp > 0 then regular + temp else cobertura regular

theorem temporario_leituraA_lipschitz (r t r' t' : Nat) (h1 : r ≤ r') (h2 : t ≤ t') :
    coberturaTempA r t ≤ coberturaTempA r' t' ∧
      coberturaTempA r' t' - coberturaTempA r t ≤ (r' - r) + (t' - t) := by
  unfold coberturaTempA cobertura; omega

theorem temporario_leituraB_salto (r : Nat) (h : limite166 < r) :
    coberturaTempB r 1 - coberturaTempB r 0 = r + 1 - limite166 := by
  unfold coberturaTempB cobertura; simp; omega

/-- Fund target level 0,8 % of covered deposits; replenishment trigger at ⅔ (10⁻⁵ units).
Source: DL 298/1992 [corpo] art. 159 n.ºs 2–3 (vigor 2015-03-31) -/
def nivelMinimoFGD (dep : Nat) : Nat := 800 * dep
/-- Source: DL 298/1992 [corpo] art. 159 n.º 3 (vigor 2015-03-31) -/
def gatilhoFGD (recursos dep : Nat) : Prop := 3 * (recursos * 100000) < 2 * nivelMinimoFGD dep

/-- Business day test on a day number (`Date.toDays` convention: weekday = (n + 2) % 7, 0 = Monday). -/
def util (n : Nat) : Bool := decide ((n + 2) % 7 < 5)

/-- Next business day on or after `n`. -/
def proxUtil (n : Nat) : Nat := if util n then n else if util (n + 1) then n + 1 else n + 2

/-- `k` business days after day `n` (counting from the following day). -/
def somaUteis (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => somaUteis (proxUtil (n + 1)) k

theorem proxUtil_shift (n : Nat) : proxUtil (n + 7) = proxUtil n + 7 := by
  unfold proxUtil util
  have e1 : (n + 7 + 2) % 7 = (n + 2) % 7 := by omega
  have e2 : (n + 7 + 1 + 2) % 7 = (n + 1 + 2) % 7 := by omega
  rw [e1, e2]
  by_cases h1 : (n + 2) % 7 < 5 <;> by_cases h2 : (n + 1 + 2) % 7 < 5 <;> simp [h1, h2] <;> omega

theorem somaUteis_shift (n k : Nat) : somaUteis (n + 7) k = somaUteis n k + 7 := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    simp only [somaUteis]
    have : proxUtil (n + 7 + 1) = proxUtil (n + 1) + 7 := by
      rw [show n + 7 + 1 = (n + 1) + 7 by omega, proxUtil_shift]
    rw [this, ih]

theorem somaUteis_mod (n k : Nat) : somaUteis n k = somaUteis (n % 7) k + 7 * (n / 7) := by
  have : ∀ q r, somaUteis (r + 7 * q) k = somaUteis r k + 7 * q := by
    intro q r
    induction q with
    | zero => rfl
    | succ q ih =>
      rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega, somaUteis_shift, ih]; omega
  have h := this (n / 7) (n % 7)
  rw [show n % 7 + 7 * (n / 7) = n by omega] at h
  exact h

/-- Reimbursement deadlines. Source: DL 298/1992 [corpo] art. 167 n.ºs 1, 2, 7 a), 10
(vigor 2015-03-31) -/
def prazoReembolso167 : Nat := 7
/-- Source: DL 298/1992 [corpo] art. 167 n.º 2 (vigor 2015-03-31) -/
def prazoReembolso167Especial : Nat := 90
/-- Source: DL 298/1992 [corpo] art. 167 n.º 7 a) (vigor 2015-03-31) -/
def prazoVerificacaoBdP : Nat := 5

theorem reembolso167_dias (n : Nat) :
    n + 9 ≤ somaUteis n prazoReembolso167 ∧ somaUteis n prazoReembolso167 ≤ n + 11 := by
  rw [somaUteis_mod]
  have hr : n % 7 < 7 := Nat.mod_lt _ (by decide)
  have key : ∀ r < 7, r + 9 ≤ somaUteis r 7 ∧ somaUteis r 7 ≤ r + 11 := by decide
  have := key (n % 7) hr
  unfold prazoReembolso167
  omega

theorem reembolso167_cadeia (n : Nat) :
    n + 16 ≤ somaUteis (somaUteis n prazoVerificacaoBdP) prazoReembolso167 ∧
      somaUteis (somaUteis n prazoVerificacaoBdP) prazoReembolso167 ≤ n + 18 := by
  have hr : n % 7 < 7 := Nat.mod_lt _ (by decide)
  have key : ∀ r < 7, r + 16 ≤ somaUteis (somaUteis r 5) 7 ∧ somaUteis (somaUteis r 5) 7 ≤ r + 18 :=
    by decide
  have k := key (n % 7) hr
  unfold prazoVerificacaoBdP prazoReembolso167
  rw [somaUteis_mod n 5, somaUteis_shift_many]
  omega
where
  somaUteis_shift_many (m q k : Nat) : somaUteis (m + 7 * q) k = somaUteis m k + 7 * q := by
    induction q with
    | zero => rfl
    | succ q ih => rw [show m + 7 * (q + 1) = (m + 7 * q) + 7 by omega, somaUteis_shift, ih]; omega

/-- On calendar dates. -/
theorem reembolso167_datas (t : Date) :
    t.toDays + 9 ≤ somaUteis t.toDays 7 ∧ somaUteis t.toDays 7 ≤ t.toDays + 11 :=
  reembolso167_dias t.toDays

/-! ## 7. Contraordenações (arts. 205.º–227.º-A) -/

/-- A coima frame in cents. -/
structure Moldura where
  min : Nat
  max : Nat
  deriving DecidableEq, Repr

/-- Source: DL 298/1992 [corpo] art. 210 (vigor 2022-12-10) -/
def grave (coletivo : Bool) : Moldura :=
  if coletivo then ⟨300000, 150000000⟩ else ⟨100000, 50000000⟩

/-- Source: DL 298/1992 [corpo] art. 211 n.º 1 (vigor 2022-12-10) -/
def especialmenteGrave (coletivo : Bool) : Moldura :=
  if coletivo then ⟨1000000, 500000000⟩ else ⟨400000, 500000000⟩

/-- Base maximum, raised for legal persons in especially serious cases to 10 % of turnover `vn`
(211.º n.º 2), then to twice the benefit `b` (211.º-A).
Source: DL 298/1992 [corpo] art. 211 n.º 2 (vigor 2022-12-10); art. 211-A (vigor 2014-11-23) -/
def maxElevado (esp coletivo : Bool) (vn b : Nat) : Nat :=
  let m := if esp then (especialmenteGrave coletivo).max else (grave coletivo).max
  let m := if esp && coletivo then max m (vn / 10) else m
  max m (2 * b)

/-- Source: DL 298/1992 [corpo] arts. 210, 211 n.º 1 (vigor 2022-12-10) -/
def moldura (esp coletivo : Bool) : Moldura :=
  if esp then especialmenteGrave coletivo else grave coletivo

theorem coimas_esp_domina (col : Bool) (vn b : Nat) :
    (grave col).min ≤ (especialmenteGrave col).min ∧
      maxElevado false col vn b ≤ maxElevado true col vn b := by
  cases col <;> simp [grave, especialmenteGrave, maxElevado] <;> omega

theorem coimas_coletivo_domina (esp : Bool) (vn b : Nat) :
    (moldura esp false).min ≤ (moldura esp true).min ∧
      maxElevado esp false vn b ≤ maxElevado esp true vn b := by
  cases esp <;> simp [moldura, grave, especialmenteGrave, maxElevado] <;> omega

/-- 206.º n.º 6 ("a coima deve, sempre que possível, exceder o benefício"): attainable iff the frame
contains a value `> b`. Negligence (205.º n.º 2) combined with 211.º-A in two orders.
Source: DL 298/1992 [corpo] art. 205 n.º 2, art. 206 n.º 6 (vigor 2014-11-23) -/
def tetoNegA (M b : Nat) : Nat := max M (2 * b) / 2   -- raise, then halve
/-- Source: DL 298/1992 [corpo] art. 205 n.º 2 (vigor 2014-11-23); art. 211-A (vigor 2014-11-23) -/
def tetoNegB (M b : Nat) : Nat := max (M / 2) (2 * b) -- halve, then raise

theorem negligencia_ordem_A_falha (M b : Nat) (h : M ≤ 2 * b) : tetoNegA M b ≤ b := by
  unfold tetoNegA; omega

theorem negligencia_ordem_B_ok (M b mn : Nat) (hmn : 0 < mn) (hM : 2 * mn ≤ M) :
    mn ≤ tetoNegB M b ∧ b < tetoNegB M b := by
  unfold tetoNegB; omega

/-- RGCO 18.º n.º 2: if the benefit exceeds the max, the max may rise up to the benefit, by at most
one third. Source: DL 433/1982 [corpo] art. 18 n.º 2 (vigor 1995-10-01) -/
def elevacaoRGCO (M b : Nat) : Nat := if b > M then min b (M + M / 3) else M
/-- Source: DL 298/1992 [corpo] art. 211-A (vigor 2014-11-23) -/
def elevacao211A (M b : Nat) : Nat := max M (2 * b)

theorem art211A_vs_rgco18 (M b : Nat) :
    elevacaoRGCO M b ≤ elevacao211A M b ∧ (elevacaoRGCO M b < elevacao211A M b ↔ M < 2 * b) := by
  unfold elevacaoRGCO elevacao211A; split <;> omega

/-- Attempt (205.º n.º 3 + RGCO 18.º n.º 3): both limits halved.
Source: DL 298/1992 [corpo] art. 205 n.º 3 (vigor 2014-11-23); DL 433/1982 [corpo] art. 18 n.º 3
(vigor 1995-10-01) -/
def tentativa (m : Moldura) : Moldura := ⟨m.min / 2, m.max / 2⟩

/-- Summary process caps (227.º-A n.º 2). Source: DL 298/1992 [corpo] art. 227-A n.º 2
(vigor 1900-01-01) -/
def tetoSumarissimo (mn : Nat) : Nat := 5 * mn
/-- Maximum of a list. -/
def maxL : List Nat → Nat
  | [] => 0
  | x :: xs => max x (maxL xs)
/-- Source: DL 298/1992 [corpo] art. 227-A n.º 2 (vigor 1900-01-01) -/
def tetoSumarissimoConcurso (mins : List Nat) : Nat := 20 * maxL mins

theorem lsum_le_len_maxL (xs : List Nat) : lsum xs ≤ xs.length * maxL xs := by
  induction xs with
  | nil => simp [lsum, maxL]
  | cons x xs ih =>
    simp only [lsum, maxL, List.length_cons, Nat.succ_mul]
    have : xs.length * maxL xs ≤ xs.length * max x (maxL xs) :=
      Nat.mul_le_mul_left _ (Nat.le_max_right _ _)
    omega

theorem sumarissimo_concurso_ge (mins : List Nat) (h : mins.length ≤ 4) :
    lsum (mins.map tetoSumarissimo) ≤ tetoSumarissimoConcurso mins := by
  have e : lsum (mins.map tetoSumarissimo) = 5 * lsum mins := by
    induction mins with
    | nil => simp [lsum]
    | cons x xs ih => simp [lsum, tetoSumarissimo] at *; rw [ih (by omega)]; omega
  have h1 := lsum_le_len_maxL mins
  have h2 : mins.length * maxL mins ≤ 4 * maxL mins := Nat.mul_le_mul_right _ h
  unfold tetoSumarissimoConcurso; omega

theorem sumarissimo_concurso_lt :
    tetoSumarissimoConcurso (List.replicate 5 300000) <
      lsum ((List.replicate 5 300000).map tetoSumarissimo) := by decide

/-- Every frame admits the summary-process cap and is non-empty after negligence or attempt. -/
theorem molduras_coerentes (esp col : Bool) :
    tetoSumarissimo (moldura esp col).min ≤ (moldura esp col).max / 2 ∧
      (tentativa (moldura esp col)).min ≤ (tentativa (moldura esp col)).max := by
  cases esp <;> cases col <;> decide

/-- Prescription (209.º): 5 years; suspension during appeal capped at 30 months (grave) or 5 years
(especialmente grave), doubled with an appeal to the Constitutional Court. Months.
Source: DL 298/1992 [corpo] art. 209 n.ºs 1, 4–7 (vigor 2022-12-10) -/
def limiteSuspensao209 (esp tc : Bool) : Nat :=
  (if esp then 60 else 30) * (if tc then 2 else 1)
/-- Source: DL 298/1992 [corpo] art. 209 n.ºs 1, 4–7 (vigor 2022-12-10) -/
def horizonte209 (esp tc : Bool) (susp : Nat) : Nat := 60 + min susp (limiteSuspensao209 esp tc)

theorem horizonte209_mono (e1 e2 t1 t2 : Bool) (s : Nat) (he : e1 = true → e2 = true)
    (ht : t1 = true → t2 = true) : horizonte209 e1 t1 s ≤ horizonte209 e2 t2 s := by
  cases e1 <;> cases e2 <;> cases t1 <;> cases t2 <;> simp_all [horizonte209, limiteSuspensao209]
    <;> omega

/-- Inhibition (212.º n.º 3) ≤ 3 / 10 years; voting suspension 1–10 years (n.º 1 e)); suspension
of the sanction 2–5 years (223.º n.º 3).
Source: DL 298/1992 [corpo] art. 212 n.ºs 1 e), 3 (vigor 2025-01-11); art. 223 n.º 3 (vigor 1900-01-01) -/
def inibicaoMax212 (esp : Bool) : Nat := if esp then 10 else 3
/-- Source: DL 298/1992 [corpo] art. 212 n.º 1 e) (vigor 2025-01-11) -/
def suspensaoVoto212 : Nat × Nat := (1, 10)
/-- Source: DL 298/1992 [corpo] art. 223 n.º 3 (vigor 1900-01-01) -/
def suspensao223 : Nat × Nat := (2, 5)

/-- Destination of coimas (225.º n.ºs 3–5). -/
inductive Destino | estado | fgd | sii deriving DecidableEq, Repr

/-- Source: DL 298/1992 [corpo] art. 225 n.ºs 3–5 (vigor 2020-01-01) -/
def destino225 (instCredito empInvSII : Bool) : Destino :=
  if instCredito then .fgd else if empInvSII then .sii else .estado

/-- Proof of payment to the Banco de Portugal within 8 business days (225.º n.º 2); acceptance in
the summary process within 10 business days (227.º-A n.º 5).
Source: DL 298/1992 [corpo] art. 225 n.º 2 (vigor 2020-01-01); art. 227-A n.º 5 (vigor 1900-01-01) -/
def prazo225 : Nat := 8
/-- Source: DL 298/1992 [corpo] art. 227-A n.º 5 (vigor 1900-01-01) -/
def prazo227A : Nat := 10

end Law.Financeiro.RGICSF
