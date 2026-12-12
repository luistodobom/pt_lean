import Law.Common

/-!
# Código dos Contratos Públicos (CCP) — value thresholds, repetition limits, deadlines, modifications

All sources: `DL 18/2008 [anexo]` (the CCP is the annex of DL 18/2008), text read from
`data/dre.sqlite3`, consolidated version in force from 2026-10-01 (DL 177/2026), unless stated.

## What is formalized
* arts. 16, 18, 19, 20, 21, 23 — choice of procedure by estimated value and contract type:
  works (19: ajuste direto < 150 000 €, consulta prévia < 1 000 000 €, concurso without JOUE below
  the EU threshold), goods/services (20: < 75 000 €, < 130 000 €, EU threshold of 474 n.º 3 b)/c)),
  other contracts (21: < 75 000 €, < 130 000 €, concurso *without* JOUE at any value).
  NB: the 20 000 € / 30 000 € and 75 000 € / 150 000 € figures of earlier versions are *not* the law in
  force; the DB text (vigor 2026-10-01) has 150 000 / 1 000 000 € (works) and 75 000 / 130 000 € (goods).
* art. 474 n.ºs 2–4 — EU thresholds (5 404 000 €, 139 000 €, 216 000 €, 750 000 €, 432 000 €).
* art. 27 n.º 1 b), j) + n.º 3 — ajuste direto on material grounds for services below the EU threshold.
* art. 17-B n.ºs 3–4 — aggregation of contracts of the same type and the 80 000 € / 1 000 000 € / 20 %
  exemption.
* arts. 113 n.º 2 — the "3 economic years" repetition bar for ajuste direto / consulta prévia, as a
  predicate over award histories, under competing readings.
* arts. 128 n.º 1, 129 — simplified ajuste direto (≤ 5 000 € goods / ≤ 10 000 € works, ≤ 3 years).
* art. 95 n.º 1 a), d) — no written contract up to 30 000 € (goods) / 75 000 € (simple works).
* arts. 88 n.º 2 a), 89 n.ºs 1, 2, 5, 6 — caução: dispensable < 1 000 000 €; max 5 % / 10 %; the
  "first third of the duration" rule for contracts > 5 years.
* art. 312 n.º 1 a), c), d), 313 n.º 4 — limits on contract modifications.
* art. 381 n.º 1 — indemnity when executed works fall more than 20 % short of the initial price.
* arts. 329 n.ºs 2–3, 403 n.ºs 1–2 — daily delay penalties (1 ‰, up to 2 ‰; half for partial deadlines)
  against the 20 % / 30 % cumulative caps.
* arts. 135, 136, 174 n.º 4, 64 n.º 2 — minimum deadlines for proposals in concurso público.
* art. 299 n.ºs 1, 3, 4 — payment deadlines (30 days; contractual ≤ 60 days).
* arts. 456–459 — coima frames and halving for negligence, against `DL 433/1982 [corpo] art. 17`.

Units: money in integer cents (ℕ); percentages are written as exact integer inequalities.

## FINDINGS
* `minProc_admissible`, `minProc_least`, `minProc_mono`, `admissible_down`, `admissible_up`:
  choice of procedure (arts. 19–21) is a total function of value per contract type; the least
  competitive admissible procedure is monotone in the value; the admissible set is downward closed in
  the value and upward closed in competitiveness. Upward closure is *not* definitional: it holds only
  because each table is strictly ordered `AD < CP < EU threshold` (`thresholds_chain`), which
  for goods by the State is tight: 130 000 € < 139 000 €.
* `goods_gap_nonState`: for goods/services awarded by non-State entities, every value in
  [130 000 €, 216 000 €) forces a concurso but *forbids nothing* about JOUE — a 86 000 € band where
  consulta prévia is excluded yet EU publicity is optional; for the State the band is only 9 000 €.
* `art27_inverts_ladder`: with the material ground of art. 27 n.º 1 b)/j) (services, value below the
  art. 20 n.º 1 b) EU threshold), ajuste direto is available for every value in [130 000 €, 139 000 €)
  (State) / [130 000 €, 216 000 €) (others) where consulta prévia is *not* — the ladder
  "a more competitive procedure is always allowed" breaks once material criteria are added
  (art. 27-A, which imposed consulta prévia on material grounds when possible, was revoked by
  Lei 30/2021; `ad27` does not distinguish services from goods — 27 covers services only).
* `simplified_sub_AD`, `simplified_sub_noWriting`: the 128 n.º 1 simplified regime always lies inside
  the value-based ajuste direto band and inside the *value* limb of the 95 n.º 1 no-written-contract
  band (for works 95 n.º 1 d) also requires "complexidade técnica muito reduzida", not modelled).
* `cp_caucao_dispensable`: every contract that may be formed by consulta prévia or ajuste direto on
  value grounds (any type) may dispense caução under 88 n.º 2 a) (if price ≤ estimated value); for
  works the two 1 000 000 € figures (19 c) and 88/2 a)) coincide exactly.
* `exempt_cp_eligible`, `exempt_not_ad`, `exempt_crossover`: a set of contracts exempted from
  aggregation by 17-B n.º 4 is always consulta-prévia-eligible on its own value (so the exemption never
  forces a concurso) but, for goods, not necessarily AD-eligible (80 000 € > 75 000 €); for goods the
  20 % limb is the only binding one below a 400 000 € total and the 80 000 € limb the only one above.
* Art. 113 n.º 2 (`literalOK`, `inclusiveOK`):
  - `literal_window_bound`: under the literal reading (bar iff *past* accumulated ≥ limit) one supplier
    gets at most `2L − 2` cents in any 3 consecutive economic years; `literal_bound_tight` shows it is
    reached with just **two** contracts, so splitting into more contracts never helps
    (`splitting_useless`).
  - `inclusive_window_bound`: under the reading that counts the new contract too, the bound is `L − 1`.
  - `calendar_loophole`: because the window is made of *economic (calendar) years*, a supplier can
    lawfully receive `4L − 4` (≈ 600 000 € in works ajuste direto) within 732 days
    (31-12-2026 … 01-01-2029), i.e. twice the 3-year bound.
  - `sep_reading_exceeds`: if AD and CP accumulations are counted separately (each against its own
    alínea), a works supplier can get `2·150 000 + 2·1 000 000 € − 4` cents, more than the
    `2·1 000 000 € − 2` that `cur_window_bound` proves for the joint-accumulation reading.
* `modA_threshold_redundant`, `modA_threshold_binds`: in 312 n.º 1 a) the EU-threshold condition is
  redundant iff the initial price is ≤ 10× (goods) or ≤ 100/15× (works) the threshold, i.e. it only
  matters for goods > 1 390 000 € (State), > 2 160 000 € (others) and works ≥ 36 026 666,67 €
  (i.e. > 100/15 × 5 404 000 €). For `outros` (art. 21) no 474 threshold fits; `euThr .outros = 0`
  would make 312/1 a) never available, so those theorems exclude `outros`.
* `modA_unbounded`, `modD_unbounded`, `modD_not_modC`: 313 n.º 4 makes the 50 % limit of
  312 n.º 1 c) cumulative but that of d) per modification, and 312 n.º 1 a) has no aggregation rule
  at all: successive a)- or d)-modifications reach any multiple of the initial price, while
  c)-modifications never exceed 50 % (the 312 n.º 1 e)/313 n.º 1 "substantial" limits are qualitative
  and not modelled).
* `art381_cliff`, `art381_receipts_nonmonotone`: the 381 indemnity jumps from 0 to > 2 % of the
  initial price at the 80 % line, and the contractor's total receipts are *higher* when the work
  executed is anywhere in (77,8 %, 80 %) of the initial price than when it is exactly 80 %.
* `penalty_days_to_cap`: with the 1 ‰/day sanction (403) the 20 % cap (329 n.º 2) is reached after
  exactly 200 days (100 at 2 ‰; 400 for partial deadlines), the 30 % cap after 300 (150; 600);
  `penalty_cap_modified_price`: since 403 uses the *initial* and 329 the *current* price, upward
  modifications postpone the cap.
* `caucao_nonmonotone_duration`: by 89 n.º 5 the maximum caução for a contract of 61–179 months is
  *lower* than for a 60-month contract at the same monthly price (cliff of −2/3 at 5 years).
* `national_lt_JOUE`: the longest national minimum deadline (14 days, 135) is below the shortest
  JOUE minimum (15 days, 136 n.ºs 2–3), so crossing the EU threshold always lengthens the minimum;
  `deadline_mono_value`: so the minimum deadline is monotone in the contract value;
  `urgency_absorbs_restricted`: in both 136 n.º 5 and 174 n.º 4 the +5 days for restricted documents
  do not apply to the urgency-reduced deadline (the two articles are coherent on this).
* `coimas_within_RGCO`, `coimas_negligence_within_RGCO`, `coima456_margin`: all CCP coima maxima
  (and their 459 n.º 2 halves) respect the RGCO general-part caps (art. 17), the 456 collective maximum
  by only 91,81 €; `coimas_overlap`: adjacent severity classes overlap, and for legal persons even
  "simples" (458, up to 20 000 €) overlaps "muito graves" (456, from 7 500 €).
* `readings_differ_iff`: the two readings of 136 n.º 5 differ exactly for JOUE + urgency +
  restricted documents (15 vs 20 days).

## Left out
* Material (non-value) grounds of arts. 24–30-A other than 27 n.º 1 b)/j); concessions (31) and
  special sectors (11–15, 474 n.º 4 as used by them); the qualitative conditions (fraud, related
  entities, 113 n.ºs 3–6, 114); the 17-B n.º 5 12-month rule for recurring purchases.
* Art. 71 has no numerical test in force (the entity defines it); only its link to 89 n.º 2 is used.
* Rounding of percentages: the statute does not say; all comparisons are exact.
* Art. 113 n.º 2 refers only to arts. 19/20 c)–d); `lim113` is defined for every `Tipo` but is only
  meaningful for works and goods/services. Award histories are assumed to contain only AD/CP awards
  (`sumWin` does not filter by tag). The bar is checked at award, not invitation, time.
-/

namespace Law.Publico.Contratos

/-! ## 1. Choice of procedure by value (arts. 16, 18–21, 474) -/

/-- Contracting entity relevant to 474 n.º 3 b)/c). -/
inductive Entidade | estado | outra
  deriving DecidableEq, Repr

/-- Contract types of arts. 19, 20, 21. -/
inductive Tipo
  | obras                  -- art. 19: empreitada de obras públicas
  | bens (e : Entidade)    -- art. 20: locação/aquisição de bens móveis, aquisição de serviços
  | outros                 -- art. 21: other contracts
  deriving DecidableEq, Repr

/-- Procedures ordered by competitiveness (concurso público and concurso limitado por prévia
qualificação are grouped, as 19/20 a)–b) treat them together).
Source: DL 18/2008 [anexo] art. 16 n.º 1 (vigor 2026-10-01). -/
inductive Proc
  | ad        -- ajuste direto
  | cp        -- consulta prévia
  | concNac   -- concurso sem anúncio no JOUE
  | concJOUE  -- concurso com anúncio no JOUE
  deriving DecidableEq, Repr

def Proc.rank : Proc → Nat
  | .ad => 0 | .cp => 1 | .concNac => 2 | .concJOUE => 3

/-- EU thresholds.
Source: DL 18/2008 [anexo] art. 474 n.º 3 a)–c) (vigor 2026-10-01)
"a) 5 404 000,00 €, para os contratos de empreitada de obras públicas; b) 139 000 €, … adjudicados
pelo Estado; c) 216 000,00 €, … adjudicados por outras entidades adjudicantes". -/
def euThr : Tipo → Nat
  | .obras => 540400000
  | .bens .estado => 13900000
  | .bens .outra => 21600000
  | .outros => 0   -- unused: art. 21 never refers to an EU threshold

/-- Source: DL 18/2008 [anexo] art. 474 n.º 2 (vigor 2026-10-01) — concessions: 5 404 000 €. -/
def euThrConcessao : Nat := 540400000
/-- Source: DL 18/2008 [anexo] art. 474 n.º 3 d) (vigor 2026-10-01) — social services: 750 000 €. -/
def euThrSocial : Nat := 75000000
/-- Source: DL 18/2008 [anexo] art. 474 n.º 4 b) (vigor 2026-10-01) — special sectors: 432 000 €. -/
def euThrSectorBens : Nat := 43200000

/-- Ajuste direto ceiling (strict: "inferior a").
Source: DL 18/2008 [anexo] art. 19 d) (vigor 2026-10-01) "inferior a 150 000 €";
art. 20 n.º 1 d) (vigor 2026-10-01) "inferior a 75 000 €"; art. 21 n.º 1 c) "inferior a 75 000 €". -/
def adThr : Tipo → Nat
  | .obras => 15000000
  | .bens _ => 7500000
  | .outros => 7500000

/-- Consulta prévia ceiling.
Source: DL 18/2008 [anexo] art. 19 c) (vigor 2026-10-01) "inferior a 1 000 000 €";
art. 20 n.º 1 c) (vigor 2026-10-01) "inferior a 130 000 €"; art. 21 n.º 1 b) "inferior a 130 000 €". -/
def cpThr : Tipo → Nat
  | .obras => 100000000
  | .bens _ => 13000000
  | .outros => 13000000

/-- Is procedure `p` admissible, on value grounds alone, for a contract of type `k` and estimated
value `v`?
Source: DL 18/2008 [anexo] art. 19 a)–d), art. 20 n.º 1 a)–d), art. 21 n.º 1 a)–c) (vigor 2026-10-01)
19 a) / 20 n.º 1 a): concurso "com publicação de anúncio no JOUE, qualquer que seja o valor";
21 n.º 1 a): concurso "sem publicação de anúncio no JOUE, qualquer que seja o valor". -/
def admissible : Tipo → Nat → Proc → Bool
  | .outros, _, .concJOUE => false
  | _, _, .concJOUE => true
  | .outros, _, .concNac => true
  | k, v, .concNac => decide (v < euThr k)
  | k, v, .cp => decide (v < cpThr k)
  | k, v, .ad => decide (v < adThr k)

/-- Least competitive admissible procedure (value criteria only). -/
def minProc : Tipo → Nat → Proc
  | .outros, v => if v < adThr .outros then .ad else if v < cpThr .outros then .cp else .concNac
  | k, v => if v < adThr k then .ad else if v < cpThr k then .cp
            else if v < euThr k then .concNac else .concJOUE

/-- The three tables are strictly ordered (works, State goods, other goods, "outros"). -/
theorem thresholds_chain :
    adThr .obras < cpThr .obras ∧ cpThr .obras < euThr .obras ∧
    adThr (.bens .estado) < cpThr (.bens .estado) ∧ cpThr (.bens .estado) < euThr (.bens .estado) ∧
    adThr (.bens .outra) < cpThr (.bens .outra) ∧ cpThr (.bens .outra) < euThr (.bens .outra) ∧
    adThr .outros < cpThr .outros := by decide

/-- Case-split on the type and on the value against that type's thresholds. -/
local macro "thr_cases " v:term : tactic => `(tactic| (
  first
  | (by_cases _h1 : $v < 7500000 <;> by_cases _h2 : $v < 13000000 <;>
     by_cases _h3 : $v < 13900000 <;> by_cases _h5 : $v < 21600000 <;>
     simp [minProc, admissible, adThr, cpThr, euThr, Proc.rank, *] <;> omega)
  | (by_cases _h1 : $v < 15000000 <;> by_cases _h2 : $v < 100000000 <;>
     by_cases _h3 : $v < 540400000 <;>
     simp [minProc, admissible, adThr, cpThr, euThr, Proc.rank, *] <;> omega)))

theorem minProc_admissible (k : Tipo) (v : Nat) : admissible k v (minProc k v) = true := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> thr_cases v

theorem minProc_least (k : Tipo) (v : Nat) (p : Proc) (h : admissible k v p = true) :
    (minProc k v).rank ≤ p.rank := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> cases p <;> revert h <;> thr_cases v

/-- Admissibility is downward closed in the value. -/
theorem admissible_down (k : Tipo) (p : Proc) {v w : Nat} (hvw : v ≤ w)
    (h : admissible k w p = true) : admissible k v p = true := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> cases p <;> simp_all [admissible, adThr, cpThr, euThr] <;> omega

/-- The least admissible procedure is monotone in the value. -/
theorem minProc_mono (k : Tipo) {v w : Nat} (hvw : v ≤ w) :
    (minProc k v).rank ≤ (minProc k w).rank :=
  minProc_least k v _ (admissible_down k _ hvw (minProc_admissible k w))

/-- Upward closure in competitiveness: whenever a procedure is admissible, every more competitive
one is too (except JOUE publicity for art. 21 contracts, which 21 n.º 1 a) excludes). This depends on
`thresholds_chain`. -/
theorem admissible_up (k : Tipo) (v : Nat) (p q : Proc) (h : admissible k v p = true)
    (hpq : p.rank ≤ q.rank) : admissible k v q = true ∨ (k = .outros ∧ q = .concJOUE) := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> cases p <;> cases q <;> revert h hpq <;> thr_cases v

/-- `minProc` characterizes the admissible set: `p` is admissible iff it is at least as competitive
as `minProc` (modulo the JOUE exclusion of art. 21). -/
theorem admissible_iff (k : Tipo) (v : Nat) (p : Proc) (hk : k = .outros → p ≠ .concJOUE) :
    admissible k v p = true ↔ (minProc k v).rank ≤ p.rank := by
  refine ⟨minProc_least k v p, fun h => ?_⟩
  rcases admissible_up k v _ p (minProc_admissible k v) h with h' | ⟨h1, h2⟩
  · exact h'
  · exact absurd h2 (hk h1)

/-- Under art. 21 n.º 1 a) JOUE publicity is never one of the options. -/
theorem outros_no_JOUE (v : Nat) : admissible .outros v .concJOUE = false := rfl

/-- Threshold cliffs: one cent decides between ajuste direto and consulta prévia, and between
consulta prévia and concurso ("inferior a" is strict). -/
theorem cliffs :
    minProc .obras 14999999 = .ad ∧ minProc .obras 15000000 = .cp ∧
    minProc .obras 99999999 = .cp ∧ minProc .obras 100000000 = .concNac ∧
    minProc .obras 540399999 = .concNac ∧ minProc .obras 540400000 = .concJOUE ∧
    minProc (.bens .estado) 7499999 = .ad ∧ minProc (.bens .estado) 7500000 = .cp ∧
    minProc (.bens .estado) 12999999 = .cp ∧ minProc (.bens .estado) 13000000 = .concNac ∧
    minProc (.bens .estado) 13900000 = .concJOUE ∧ minProc (.bens .outra) 13900000 = .concNac := by
  decide

/-- The band where consulta prévia is excluded but JOUE publicity is optional: 9 000 € wide for the
State, 86 000 € wide for other entities. -/
theorem goods_gap_nonState (e : Entidade) (v : Nat) :
    minProc (.bens e) v = .concNac ↔ cpThr (.bens e) ≤ v ∧ v < euThr (.bens e) := by
  cases e <;> thr_cases v

theorem goods_gap_width :
    euThr (.bens .estado) - cpThr (.bens .estado) = 900000 ∧
    euThr (.bens .outra) - cpThr (.bens .outra) = 8600000 := by decide

/-! ### Material ground of art. 27 n.º 1 b), j) and n.º 3 -/

/-- Ajuste direto for services on the material grounds b) (intellectual services that cannot be
specified) or j) (off-the-shelf software subscriptions), capped by n.º 3.
Source: DL 18/2008 [anexo] art. 27 n.º 3 (vigor 2026-10-01) "Só pode ser adotado o ajuste direto ao
abrigo do disposto nas alíneas b) e j) do n.º 1 quando o valor estimado do contrato seja inferior aos
valores resultantes da aplicação da alínea b) do n.º 1 do artigo 20.º" (= the EU thresholds). -/
def ad27 (e : Entidade) (v : Nat) : Bool := decide (v < euThr (.bens e))

/-- With art. 27, ajuste direto is available where consulta prévia is not: the competitiveness
ladder of arts. 19–21 is inverted on [130 000 €, EU threshold). -/
theorem art27_inverts_ladder (e : Entidade) (v : Nat) (h1 : cpThr (.bens e) ≤ v)
    (h2 : v < euThr (.bens e)) :
    ad27 e v = true ∧ admissible (.bens e) v .cp = false ∧ admissible (.bens e) v .ad = false := by
  cases e <;> simp_all [ad27, admissible, cpThr, euThr, adThr] <;> omega

theorem art27_witness : ad27 .estado 13500000 = true ∧ admissible (.bens .estado) 13500000 .cp = false :=
  by decide

/-- Value-based AD ⊆ art. 27 AD: the material ground's ceiling always dominates. -/
theorem ad_sub_ad27 (e : Entidade) (v : Nat) (h : admissible (.bens e) v .ad = true) : ad27 e v = true := by
  cases e <;> simp_all [ad27, admissible, adThr, euThr] <;> omega

/-! ## 2. Simplified ajuste direto (128–129), written form (95), caução (88–89) -/

/-- Source: DL 18/2008 [anexo] art. 128 n.º 1 (vigor 1900-01-01) "preço contratual não seja
superior a (euro) 5 000, ou no caso de empreitadas de obras públicas, a (euro) 10 000". -/
def simplifiedCap : Tipo → Nat
  | .obras => 1000000
  | .bens _ => 500000
  | .outros => 0      -- art. 128 does not cover art. 21 contracts

def simplified (k : Tipo) (price : Nat) : Bool :=
  match k with
  | .outros => false
  | _ => decide (price ≤ simplifiedCap k)

/-- Source: DL 18/2008 [anexo] art. 129 a) (vigor 1900-01-01) "O prazo de vigência não pode ter
duração superior a três anos a contar da decisão de adjudicação nem pode ser prorrogado". -/
def simplifiedMaxYears : Nat := 3

/-- No written contract required.
Source: DL 18/2008 [anexo] art. 95 n.º 1 a) (vigor 2026-10-01) "preço contratual não exceda 30 000 €";
d) "empreitada de obras públicas de complexidade técnica muito reduzida e cujo preço contratual não
exceda 75 000 €". -/
def noWritingCap : Tipo → Nat
  | .obras => 7500000
  | .bens _ => 3000000
  | .outros => 0

theorem simplified_sub_AD (k : Tipo) (price : Nat) (h : simplified k price = true) :
    admissible k price .ad = true := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> simp_all [simplified, simplifiedCap, admissible, adThr] <;> omega

/-- Value limb only: for works, 95 n.º 1 d) also requires very reduced technical complexity. -/
theorem simplified_sub_noWriting (k : Tipo) (price : Nat) (h : simplified k price = true) :
    price ≤ noWritingCap k := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> simp_all [simplified, simplifiedCap, noWritingCap] <;> omega

/-- Not every value-based AD is free of written form: for goods the AD band (< 75 000 €) exceeds the
95 n.º 1 a) band (≤ 30 000 €), for works (< 150 000 €) the 95 n.º 1 d) band (≤ 75 000 €). -/
theorem ad_needs_writing_band (k : Tipo) (hk : k ≠ .outros) :
    ∃ v, admissible k v .ad = true ∧ noWritingCap k < v := by
  rcases k with _ | ⟨_ | _⟩ | _
  · exact ⟨7500001, by decide⟩
  · exact ⟨3000001, by decide⟩
  · exact ⟨3000001, by decide⟩
  · exact absurd rfl hk

/-- Source: DL 18/2008 [anexo] art. 88 n.º 2 a) (vigor 2026-10-01) "Pode não ser exigida prestação
de caução: a) Quando o preço contratual for inferior a 1 000 000 €". -/
def caucaoDispensable (price : Nat) : Bool := decide (price < 100000000)

/-- Every contract formable by consulta prévia on value grounds (hence every AD one too, by
`admissible_up`) may dispense caução, provided the price does not exceed the estimated value. -/
theorem cp_caucao_dispensable (k : Tipo) (v price : Nat) (h : admissible k v .cp = true)
    (hp : price ≤ v) : caucaoDispensable price = true := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> simp_all [admissible, cpThr, caucaoDispensable] <;> omega

/-- …and the works figure coincides exactly: 19 c) and 88/2 a) cut at the same cent. -/
theorem cp_works_eq_caucao : ∀ v, admissible .obras v .cp = caucaoDispensable v := by
  intro v; simp [admissible, cpThr, caucaoDispensable]

/-- Maximum caução, ×3 to stay exact (unit: cents·percent·3, i.e. divide by 300 for cents).
`low71` = the price was found abnormally low under art. 71 n.º 1. Durations in months; the price is
assumed to accrue uniformly so that "o primeiro terço da duração" is a third of the price.
Source: DL 18/2008 [anexo] art. 89 n.º 1 (vigor 2026-10-01) "no máximo, de 5 % do preço contratual";
n.º 2 "no máximo, de 10 % do preço contratual"; n.º 5 "contratos de execução duradoura superior a cinco
anos, o valor de referência … limita-se ao primeiro terço da duração do contrato". -/
def caucaoMax3 (low71 : Bool) (months price : Nat) : Nat :=
  let pct := if low71 then 10 else 5
  if 60 < months then pct * price else pct * (3 * price)

/-- The 89 n.º 5 cliff: with the same monthly price `p`, every contract of 61–179 months may carry a
*smaller* maximum caução than a 60-month contract. -/
theorem caucao_nonmonotone_duration (low : Bool) (p n : Nat) (hp : 0 < p) (h1 : 60 < n) (h2 : n < 180) :
    caucaoMax3 low n (p * n) < caucaoMax3 low 60 (p * 60) := by
  unfold caucaoMax3
  have : p * n < 3 * (p * 60) := by
    have := Nat.mul_lt_mul_of_pos_left h2 hp; omega
  cases low <;> simp [h1] <;> omega

/-- Beyond the cliff, the cap recovers only at 180 months (15 years). -/
theorem caucao_recovers (low : Bool) (p n : Nat) (h1 : 180 ≤ n) :
    caucaoMax3 low 60 (p * 60) ≤ caucaoMax3 low n (p * n) := by
  unfold caucaoMax3
  have : 3 * (p * 60) ≤ p * n := by
    have := Nat.mul_le_mul_left p h1; omega
  have h60 : 60 < n := by omega
  cases low <;> simp [h60] <;> omega

/-! ## 3. Aggregation of contracts of the same type (art. 17-B n.ºs 3–4) -/

/-- Source: DL 18/2008 [anexo] art. 17-B n.º 4 (vigor 2026-10-01) "dispensadas do disposto no número
anterior relativamente à formação de contrato ou de um conjunto de contratos cujo valor estimado seja
inferior a 80 000 €, no caso de bens e serviços, ou a 1 000 000 €, no caso de empreitadas de obras
públicas, se o valor estimado daquele contrato ou daquele conjunto de contratos não exceder 20 % do
somatório calculado nos termos do número anterior". (`outros`: not covered → cap 0.) -/
def aggCap : Tipo → Nat
  | .obras => 100000000
  | .bens _ => 8000000
  | .outros => 0

/-- `part` (a contract or set of contracts) is exempt from aggregation within a total `total`
(the n.º 3 sum). 20 % of total, exactly: `100·part ≤ 20·total`. -/
def exempt (k : Tipo) (part total : Nat) : Bool :=
  decide (part < aggCap k) && decide (100 * part ≤ 20 * total)

/-- Value used to choose the procedure for `part`: its own value if exempt, otherwise the n.º 3 sum.
Source: DL 18/2008 [anexo] art. 17-B n.º 3 (vigor 2026-10-01) "o valor estimado a considerar para a
escolha de cada procedimento é o do somatório dos valores estimados dos vários contratos". -/
def choiceValue (k : Tipo) (part total : Nat) : Nat := if exempt k part total then part else total

/-- An exempted part is always consulta-prévia-eligible on its own value (80 000 € < 130 000 €; for
works the two 1 000 000 € figures coincide): the exemption never forces a concurso. -/
theorem exempt_cp_eligible (k : Tipo) (part total : Nat) (h : exempt k part total = true) :
    admissible k part .cp = true := by
  rcases k with _ | ⟨_ | _⟩ | _ <;> simp_all [exempt, aggCap, admissible, cpThr] <;> omega

/-- …but, for goods, not necessarily AD-eligible: the 80 000 € exemption cap exceeds the 75 000 € AD
ceiling, while for works it vastly exceeds the 150 000 € ceiling. -/
theorem exempt_not_ad (e : Entidade) :
    exempt (.bens e) 7900000 39500000 = true ∧ admissible (.bens e) 7900000 .ad = false := by
  cases e <;> decide

/-- Which limb of 17-B n.º 4 binds (goods): below a 400 000 € total only the 20 % limb matters,
above it only the 80 000 € limb. -/
theorem exempt_crossover (e : Entidade) (part total : Nat) :
    (total < 40000000 → (exempt (.bens e) part total = true ↔ 5 * part ≤ total)) ∧
    (40000000 ≤ total → (exempt (.bens e) part total = true ↔ part < 8000000)) := by
  cases e <;> simp [exempt, aggCap] <;> constructor <;> intro h <;> omega

/-- Using the aggregate never makes the choice less competitive than the exempt part's own value. -/
theorem choiceValue_le (k : Tipo) (part total : Nat) (hp : part ≤ total) :
    (minProc k (choiceValue k part total)).rank ≤ (minProc k total).rank := by
  unfold choiceValue; split
  · exact minProc_mono k hp
  · exact Nat.le_refl _

/-! ## 4. The repetition bar of art. 113 n.º 2 as a predicate over award histories -/

/-- An award to one fixed supplier by one adjudicating entity (as delimited by 113 n.º 3). -/
structure Award where
  date : Date
  price : Nat
  tag : Proc       -- the procedure (ajuste direto or consulta prévia under 19/20 c), d))
  deriving Repr

/-- "no ano económico em curso e nos dois anos económicos anteriores": economic year = civil year. -/
def inWin (y : Nat) (a : Award) : Bool := decide (y ≤ a.date.y + 2) && decide (a.date.y ≤ y)

/-- Accumulated price of the awards in the 3-economic-year window ending in year `y`. -/
def sumWin (y : Nat) : List Award → Nat
  | [] => 0
  | a :: t => (if inWin y a then a.price else 0) + sumWin y t

/-- Same, counting only awards of procedure `q`. -/
def sumWinTag (q : Proc) (y : Nat) : List Award → Nat
  | [] => 0
  | a :: t => (if inWin y a && a.tag == q then a.price else 0) + sumWinTag q y t

def total : List Award → Nat
  | [] => 0
  | a :: t => a.price + total t

/-- Histories are newest-first; this says the head is not earlier (by economic year) than the rest. -/
def latest (a : Award) (t : List Award) : Prop := ∀ b ∈ t, b.date.y ≤ a.date.y

/-- **Literal reading** of 113 n.º 2 with a single limit `L`: an invitation is barred iff the price
*already* accumulated in the window is ≥ `L`; the new contract itself must be below `L` (19/20 d)).
Source: DL 18/2008 [anexo] art. 113 n.º 2 (vigor 2026-10-01) "Não podem ser convidadas a apresentar
propostas, entidades às quais a entidade adjudicante já tenha adjudicado, no ano económico em curso e
nos dois anos económicos anteriores, na sequência de consulta prévia ou ajuste direto adotados nos
termos do disposto nas alíneas c) e d) do artigo 19.º e alíneas c) e d) do n.º 1 do artigo 20.º …
propostas para a celebração de contratos cujo preço contratual acumulado seja igual ou superior aos
limites referidos naquelas alíneas." -/
def literalOK (L : Nat) : List Award → Prop
  | [] => True
  | a :: t => literalOK L t ∧ latest a t ∧ a.price < L ∧ sumWin a.date.y t < L

/-- **Inclusive reading**: the new contract counts towards the accumulated price. -/
def inclusiveOK (L : Nat) : List Award → Prop
  | [] => True
  | a :: t => inclusiveOK L t ∧ latest a t ∧ sumWin a.date.y t + a.price < L

/-- 113 limit for procedure `q` ("os limites referidos naquelas alíneas"). -/
def lim113 (k : Tipo) : Proc → Nat
  | .ad => adThr k
  | .cp => cpThr k
  | _ => 0

/-- **Joint reading**: AD and CP awards accumulate together, compared with the limit of the
procedure now being used. -/
def curOK (k : Tipo) : List Award → Prop
  | [] => True
  | a :: t => curOK k t ∧ latest a t ∧ a.price < lim113 k a.tag ∧ sumWin a.date.y t < lim113 k a.tag

/-- **Separate reading**: each procedure accumulates only its own awards against its own limit. -/
def sepOK (k : Tipo) : List Award → Prop
  | [] => True
  | a :: t => sepOK k t ∧ latest a t ∧ a.price < lim113 k a.tag ∧
      sumWinTag a.tag a.date.y t < lim113 k a.tag

/-- A window ending later than the newest award, but containing it, contains no more than that
award's own window. -/
theorem sumWin_le_of_latest (a : Award) (t : List Award) (Y : Nat) (hl : latest a t)
    (hY : a.date.y ≤ Y) : sumWin Y t ≤ sumWin a.date.y t := by
  induction t with
  | nil => simp [sumWin]
  | cons b t ih =>
    have hb : b.date.y ≤ a.date.y := hl b (by simp)
    have ht : latest a t := fun c hc => hl c (by simp [hc])
    have := ih ht
    simp only [sumWin, inWin]
    by_cases h1 : Y ≤ b.date.y + 2 <;> by_cases h2 : b.date.y ≤ Y <;>
      by_cases h3 : a.date.y ≤ b.date.y + 2 <;> simp [h1, h2, h3, hb] <;> omega

/-- Literal reading: in any 3 consecutive economic years one supplier receives at most `2L − 2`
cents. -/
theorem literal_window_bound (L Y : Nat) (hL : 0 < L) :
    ∀ h, literalOK L h → sumWin Y h + 2 ≤ 2 * L := by
  intro h
  induction h with
  | nil => intro _; simp [sumWin]; omega
  | cons a t ih =>
    intro ⟨ht, hl, hp, hs⟩
    have := ih ht
    simp only [sumWin]
    by_cases hw : inWin Y a = true
    · have hY : a.date.y ≤ Y := by simp [inWin] at hw; omega
      have := sumWin_le_of_latest a t Y hl hY
      simp [hw]; omega
    · simp [hw]; omega

/-- Inclusive reading: at most `L − 1`. -/
theorem inclusive_window_bound (L Y : Nat) :
    ∀ h, inclusiveOK L h → (h = [] ∨ sumWin Y h < L) := by
  intro h
  induction h with
  | nil => intro _; simp
  | cons a t ih =>
    intro ⟨ht, hl, hs⟩
    right
    simp only [sumWin]
    by_cases hw : inWin Y a = true
    · have hY : a.date.y ≤ Y := by simp [inWin] at hw; omega
      have := sumWin_le_of_latest a t Y hl hY
      simp [hw]; omega
    · simp only [hw]
      rcases ih ht with h0 | h1
      · subst h0; simp [sumWin]; omega
      · simp; omega

/-- Two awards of `L − 1` the same day: the literal bound is attained. -/
def twoAwards (d : Date) (L : Nat) : List Award := [⟨d, L - 1, .ad⟩, ⟨d, L - 1, .ad⟩]

theorem literal_bound_tight (L : Nat) (d : Date) (hL : 0 < L) :
    literalOK L (twoAwards d L) ∧ sumWin d.y (twoAwards d L) + 2 = 2 * L := by
  simp [twoAwards, literalOK, latest, sumWin, inWin]; omega

/-- Splitting does not help: no admissible history, however many contracts, beats two contracts. -/
theorem splitting_useless (L : Nat) (d : Date) (hL : 0 < L) (h : List Award) (hok : literalOK L h) :
    sumWin d.y h ≤ sumWin d.y (twoAwards d L) := by
  have := literal_window_bound L d.y hL h hok
  have := (literal_bound_tight L d hL).2
  omega

def dEnd2026 : Date := ⟨2026, 12, 31⟩
def dStart2029 : Date := ⟨2029, 1, 1⟩

/-- The calendar-year loophole: `4L − 4` to one supplier within 732 days, all lawful under the
literal reading (each window 2027–2029 no longer sees 2026). -/
def loopholeHist (L : Nat) : List Award :=
  [⟨dStart2029, L - 1, .ad⟩, ⟨dStart2029, L - 1, .ad⟩, ⟨dEnd2026, L - 1, .ad⟩, ⟨dEnd2026, L - 1, .ad⟩]

theorem calendar_loophole (L : Nat) (hL : 0 < L) :
    literalOK L (loopholeHist L) ∧ total (loopholeHist L) + 4 = 4 * L ∧
    dStart2029.toDays - dEnd2026.toDays = 732 := by
  refine ⟨?_, ?_, by decide⟩
  · simp [loopholeHist, literalOK, latest, sumWin, inWin, dStart2029, dEnd2026]; omega
  · simp [loopholeHist, total]; omega

/-- Joint reading ⇒ literal reading with the largest limit (consulta prévia's). -/
theorem cur_to_literal (k : Tipo) : ∀ h, curOK k h → literalOK (cpThr k) h := by
  intro h
  induction h with
  | nil => intro _; trivial
  | cons a t ih =>
    intro ⟨ht, hl, hp, hs⟩
    have hle : lim113 k a.tag ≤ cpThr k := by
      rcases k with _ | ⟨_ | _⟩ | _ <;> cases a.tag <;> simp [lim113, adThr, cpThr]
    exact ⟨ih ht, hl, by omega, by omega⟩

/-- Joint reading, works: at most `2 · 1 000 000 € − 2` cents in any window. -/
theorem cur_window_bound (Y : Nat) (h : List Award) (hok : curOK .obras h) :
    sumWin Y h + 2 ≤ 2 * 100000000 :=
  literal_window_bound _ Y (by decide) h (cur_to_literal .obras h hok)

/-- Separate reading, works: AD twice then CP twice in the same year. -/
def sepHist : List Award :=
  [⟨dEnd2026, 99999999, .cp⟩, ⟨dEnd2026, 99999999, .cp⟩,
   ⟨dEnd2026, 14999999, .ad⟩, ⟨dEnd2026, 14999999, .ad⟩]

theorem sep_reading_exceeds :
    sepOK .obras sepHist ∧ ¬ curOK .obras sepHist ∧
    sumWin 2026 sepHist = 2 * 15000000 + 2 * 100000000 - 4 ∧
    2 * 100000000 < sumWin 2026 sepHist + 2 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · simp [sepHist, sepOK, latest, sumWinTag, inWin, lim113, adThr, cpThr, dEnd2026]
  · simp [sepHist, curOK, latest, sumWin, inWin, lim113, adThr, cpThr, dEnd2026]

/-! ## 5. Contract modifications (arts. 312–313) -/

/-- Percentage of 312 n.º 1 a): 10 %, 15 % for works. -/
def pctA : Tipo → Nat
  | .obras => 15
  | _ => 10

/-- Modification of value `m` to a contract of initial price `P` allowed under 312 n.º 1 a).
Source: DL 18/2008 [anexo] art. 312 n.º 1 a) (vigor 1900-01-01; retificado DR 39-A/2026)
"Se o respetivo valor for inferior aos limiares referidos nos n.ºs 2, 3 e 4 do artigo 474.º,
consoante o caso, e inferior a 10 % ou, em contratos de empreitada de obras públicas, a 15 % do preço
contratual inicial". NB: for `.outros` the placeholder `euThr .outros = 0` makes this always
`false`; no finding below relies on that case. -/
def modA (k : Tipo) (P m : Nat) : Bool := decide (m < euThr k) && decide (100 * m < pctA k * P)

/-- 312 n.º 1 c) with 313 n.º 4: complementary works, cumulative ≤ 50 %.
Source: DL 18/2008 [anexo] art. 312 n.º 1 c) "desde que o valor da modificação não exceda 50 % do
preço contratual inicial"; art. 313 n.º 4 (vigor 2026-10-01) "o valor a considerar … é, no caso da
alínea c), o do acumulado das modificações e, no caso da alínea d), o de cada modificação". -/
def sumL : List Nat → Nat
  | [] => 0
  | m :: t => m + sumL t

def modC (P : Nat) (ms : List Nat) : Prop := 2 * sumL ms ≤ P

/-- 312 n.º 1 d) with 313 n.º 4: unforeseeable circumstances, each modification ≤ 50 %. -/
def modD (P : Nat) (ms : List Nat) : Prop := ∀ m ∈ ms, 2 * m ≤ P

/-- The EU-threshold condition of 312/1 a) is redundant exactly up to `P = 100·thr / pct`. -/
theorem modA_threshold_redundant (k : Tipo) (P m : Nat) (hP : pctA k * P ≤ 100 * euThr k)
    (h : 100 * m < pctA k * P) : m < euThr k := by omega

/-- Above the crossover the threshold limb excludes some modifications the percentage allows
(`outros` excluded: `euThr .outros = 0` is a placeholder, not a 474 threshold). -/
theorem modA_threshold_binds (k : Tipo) (_hk : k ≠ .outros) (P : Nat)
    (hP : 100 * euThr k < pctA k * P) :
    ∃ m, 100 * m < pctA k * P ∧ modA k P m = false :=
  ⟨euThr k, hP, by simp [modA]⟩

/-- The crossover prices: 1 390 000 € (goods, State), 2 160 000 € (goods, others); works: the
condition is redundant up to 36 026 666,66 € and binds from 36 026 666,67 €. -/
theorem modA_crossovers :
    pctA (.bens .estado) * 139000000 = 100 * euThr (.bens .estado) ∧
    pctA (.bens .outra) * 216000000 = 100 * euThr (.bens .outra) ∧
    pctA .obras * 3602666666 ≤ 100 * euThr .obras ∧
    100 * euThr .obras < pctA .obras * 3602666667 := by decide

theorem sumL_append (a b : List Nat) : sumL (a ++ b) = sumL a + sumL b := by
  induction a with
  | nil => simp [sumL]
  | cons x t ih => simp [sumL, ih]; omega

/-- 312/1 d) has no aggregate cap: any multiple of the initial price is reachable. -/
theorem modD_unbounded (P : Nat) (hP : 2 ≤ P) :
    ∀ T, ∃ ms, modD P ms ∧ T * P ≤ sumL ms := by
  intro T
  induction T with
  | zero => exact ⟨[], by simp [modD], by simp [sumL]⟩
  | succ n ih =>
    obtain ⟨ms, hd, hs⟩ := ih
    refine ⟨[P / 2, P / 2, P / 2] ++ ms, ?_, ?_⟩
    · intro m hm
      simp at hm
      rcases hm with h | h
      · omega
      · exact hd m h
    · rw [sumL_append]; simp [sumL]; rw [Nat.succ_mul]; omega

/-- …whereas a c)-sequence never exceeds half the price, so some d)-admissible sequences are not
c)-admissible. -/
theorem modD_not_modC (P : Nat) (hP : 2 ≤ P) : ∃ ms, modD P ms ∧ ¬ modC P ms := by
  obtain ⟨ms, hd, hs⟩ := modD_unbounded P hP 1
  exact ⟨ms, hd, by unfold modC; omega⟩

/-- 312/1 a) has no aggregation rule at all: successive a)-modifications are also unbounded. -/
theorem modA_unbounded (k : Tipo) (P : Nat) (hP : 11 ≤ P) (hthr : P < euThr k) :
    ∀ T, ∃ ms : List Nat, (∀ m ∈ ms, modA k P m = true) ∧ T * P ≤ sumL ms := by
  have hpct : 10 ≤ pctA k := by cases k <;> simp [pctA]
  have hm : modA k P (P / 11) = true := by
    simp [modA]; constructor
    · omega
    · have : 10 * P ≤ pctA k * P := Nat.mul_le_mul_right P hpct
      omega
  intro T
  induction T with
  | zero => exact ⟨[], by simp, by simp [sumL]⟩
  | succ n ih =>
    obtain ⟨ms, hd, hs⟩ := ih
    refine ⟨List.replicate 22 (P / 11) ++ ms, ?_, ?_⟩
    · intro m hm'
      rcases List.mem_append.mp hm' with h | h
      · rw [List.eq_of_mem_replicate h]; exact hm
      · exact hd m h
    · rw [sumL_append]; simp [sumL, List.replicate]; rw [Nat.succ_mul]; omega

/-! ## 6. Indemnity for price reduction (art. 381) -/

/-- Indemnity, in tenths of a cent (10 % of the difference, exact).
Source: DL 18/2008 [anexo] art. 381 n.º 1 (vigor 2021-06-20) "os trabalhos executados pelo
empreiteiro tenham um valor inferior em mais de 20 % ao preço contratual inicial, este tem direito a
uma indemnização correspondente a 10 % do valor da diferença verificada". -/
def indem10 (P E : Nat) : Nat := if 100 * E < 80 * P then P - E else 0

/-- Contractor's receipts (executed works + indemnity), in tenths of a cent. -/
def receipts10 (P E : Nat) : Nat := 10 * E + indem10 P E

/-- The cliff: just below the 80 % line the indemnity exceeds 2 % of the initial price; at or above
it, it is zero. -/
theorem art381_cliff (P E : Nat) :
    (100 * E < 80 * P → 20 * P < 100 * indem10 P E) ∧ (80 * P ≤ 100 * E → indem10 P E = 0) := by
  unfold indem10; constructor <;> intro h
  · simp [h]; omega
  · have : ¬ 100 * E < 80 * P := by omega
    simp [this]

/-- Executing *less* pays more: every executed value strictly between 7/9 (≈ 77,8 %) and 80 % of the
initial price yields higher receipts than executing exactly 80 % (receipts `8P` tenths). -/
theorem art381_receipts_nonmonotone (P E : Nat) (h1 : 7 * P < 9 * E) (h2 : 100 * E < 80 * P) :
    8 * P < receipts10 P E := by
  unfold receipts10 indem10; simp [h2]; omega

theorem art381_at80 (P : Nat) : receipts10 (5 * P) (4 * P) = 8 * (5 * P) := by
  unfold receipts10 indem10
  have : ¬ 100 * (4 * P) < 80 * (5 * P) := by omega
  simp [this]; omega

/-- Above the line receipts are increasing in work done, so the only non-monotonicity is the cliff. -/
theorem art381_mono_above (P E E' : Nat) (h : 80 * P ≤ 100 * E) (hE : E ≤ E') :
    receipts10 P E ≤ receipts10 P E' := by
  have h1 := (art381_cliff P E).2 h
  have h2 := (art381_cliff P E').2 (by omega)
  unfold receipts10; omega

/-! ## 7. Delay penalties (art. 403) against the cumulative caps (art. 329) -/

/-- Penalty after `d` days at rate `h` half-per-mil of the *initial* price `P0`
(h = 2: 1 ‰ base; h = 4: contractual maximum "até ao dobro"; h = 1: partial deadlines, "reduzido a
metade"), compared with `pct` % of the *current* price `P`: reached iff `d·h·P0/2000 ≥ pct·P/100`.
Source: DL 18/2008 [anexo] art. 403 n.ºs 1–2 (vigor 2021-06-20) "por cada dia de atraso, em valor
correspondente a 1 (por mil) do preço contratual inicial, sem prejuízo de o contrato poder prever valor
mais elevado, até ao dobro daquele valor"; art. 329 n.º 2 (vigor 2026-10-01) "o respectivo valor
acumulado não pode exceder 20 % do preço contratual"; n.º 3 "aquele limite é elevado para 30 %". -/
def capReached (pct P0 P d h : Nat) : Prop := 20 * pct * P ≤ d * h * P0

theorem capReached_iff (pct P d h : Nat) (hP : 0 < P) :
    capReached pct P P d h ↔ 20 * pct ≤ d * h := by
  unfold capReached
  constructor
  · intro h1; exact Nat.le_of_mul_le_mul_right (by rw [Nat.mul_assoc] at h1 ⊢; exact h1) hP
  · intro h1; exact Nat.mul_le_mul_right P h1

theorem penalty_days_to_cap (P d : Nat) (hP : 0 < P) :
    (capReached 20 P P d 2 ↔ 200 ≤ d) ∧ (capReached 20 P P d 4 ↔ 100 ≤ d) ∧
    (capReached 20 P P d 1 ↔ 400 ≤ d) ∧ (capReached 30 P P d 2 ↔ 300 ≤ d) ∧
    (capReached 30 P P d 4 ↔ 150 ≤ d) ∧ (capReached 30 P P d 1 ↔ 600 ≤ d) := by
  simp only [capReached_iff _ _ _ _ hP]; omega

/-- 403 counts on the initial price, 329 caps on the current price: an upward modification
(P0 < P) postpones the cap beyond 200 days. -/
theorem penalty_cap_modified_price (P0 P : Nat) (hP : P0 < P) :
    capReached 20 P0 P0 200 2 ∧ ¬ capReached 20 P0 P 200 2 := by
  unfold capReached; constructor <;> omega

/-! ## 8. Minimum deadlines for proposals (arts. 135, 136, 174 n.º 4, 64 n.º 2) -/

/-- Minimum deadline (days) for proposals in a concurso público, reading R1 (literal: the +5 days of
136 n.º 5 apply to "os prazos mínimos referidos nos n.os 1 e 2", not to the urgency reduction of n.º 3).
Source: DL 18/2008 [anexo] art. 135 n.ºs 1–2 (vigor 2018-01-01) "inferior a seis dias ou, no caso de …
empreitada de obras públicas, a 14 dias"; "manifesta simplicidade … reduzido até … seis dias";
art. 136 n.ºs 1, 2, 3, 5 (vigor 2021-06-20) "inferior a 30 dias"; "é de 15 dias" (pré-informação);
"pode ser reduzido para 15 dias" (urgência); "prorrogados por cinco dias". -/
def minDeadline (obras simples joue preinfo urgente restrito : Bool) : Nat :=
  if !joue then (if obras && !simples then 14 else 6)
  else
    let ext := if restrito then 5 else 0
    let n1 := 30 + ext
    let n2 := if preinfo then 15 + ext else n1
    let n3 := if urgente then 15 else n1
    min n2 n3

/-- Reading R2: the +5 days also extend the urgency deadline. -/
def minDeadlineR2 (obras simples joue preinfo urgente restrito : Bool) : Nat :=
  if !joue then (if obras && !simples then 14 else 6)
  else (if preinfo || urgente then 15 else 30) + (if restrito then 5 else 0)

/-- Minimum deadline for applications in a CLPQ with JOUE publicity (non-special sectors).
Source: DL 18/2008 [anexo] art. 174 n.ºs 1, 2, 4 (vigor 2021-06-20) "30 dias"; "reduzido para 15
dias" (urgência); "os prazos mínimos previstos nos n.os 1 e 3 … prorrogados por cinco dias". -/
def minCand174 (urgente restrito : Bool) : Nat :=
  min (30 + if restrito then 5 else 0) (if urgente then 15 else 1000)

/-- The longest national minimum is below the shortest JOUE minimum (both readings). -/
theorem national_lt_JOUE :
    ∀ o s p u r o' s' p' u' r' : Bool,
      minDeadline o s false p u r < minDeadline o' s' true p' u' r' ∧
      minDeadlineR2 o s false p u r < minDeadlineR2 o' s' true p' u' r' := by decide

/-- Hence the minimum deadline is monotone in the contract value, assuming JOUE publicity is used
exactly from the EU threshold on (compulsory there by 19 b), 20/1 b); optional below). `outros`
excluded: art. 21 never uses JOUE, while `euThr .outros = 0` would make `joue` constantly true. -/
theorem deadline_mono_value (k : Tipo) (_hk : k ≠ .outros) (o s p u r : Bool) {v w : Nat}
    (hvw : v ≤ w) :
    minDeadline o s (decide (euThr k ≤ v)) p u r ≤ minDeadline o s (decide (euThr k ≤ w)) p u r := by
  by_cases h1 : euThr k ≤ v
  · have h2 : euThr k ≤ w := by omega
    simp [h1, h2]
  · by_cases h2 : euThr k ≤ w
    · simp [h1, h2]; exact Nat.le_of_lt (national_lt_JOUE o s p u r o s p u r).1
    · simp [h1, h2]

/-- Under R1, in both 136 and 174 the restricted-access extension vanishes under urgency: the two
articles are coherent. Under R2 136 would diverge from 174. -/
theorem urgency_absorbs_restricted :
    (∀ o s p : Bool, minDeadline o s true p true true = minDeadline o s true p true false) ∧
    minCand174 true true = minCand174 true false ∧
    (∀ o s p : Bool, minDeadlineR2 o s true p true true = minDeadlineR2 o s true p true false + 5) := by
  decide

/-- The two readings differ exactly in the urgent + restricted case. -/
theorem readings_differ_iff :
    ∀ o s j p u r : Bool, minDeadline o s j p u r ≠ minDeadlineR2 o s j p u r ↔ (j && u && r) = true := by
  decide

/-- Example: a JOUE notice sent on 2026-12-09 without reductions; proposals can close no earlier than
2027-01-08. -/
example : Date.addDays ⟨2026, 12, 9⟩ (minDeadline false false true false false false) = ⟨2027, 1, 8⟩ := by
  decide +kernel

/-- Extension of the proposals deadline for late clarifications.
Source: DL 18/2008 [anexo] art. 64 n.ºs 1–2 (vigor 2026-10-01) "prorrogado, no mínimo, por período
equivalente ao do atraso verificado"; "não pode ser inferior a seis dias ou, nas situações previstas
no n.º 3 do artigo 136.º …, a quatro dias". -/
def minExtension (delay : Nat) (joue urgente : Bool) : Nat :=
  if joue then max delay (if urgente then 4 else 6) else delay

theorem minExtension_ge (delay : Nat) (j u : Bool) : delay ≤ minExtension delay j u := by
  unfold minExtension; split <;> omega

/-! ## 9. Payment deadlines (art. 299) -/

/-- Source: DL 18/2008 [anexo] art. 299 n.º 1 a) (vigor 1900-01-01) "30 dias após a data em que o
contraente público tiver recebido a factura"; n.º 4 "não devendo este exceder, em qualquer caso, 60
dias". -/
def payDue (invoice : Date) (contractual : Option Nat) : Date :=
  invoice.addDays (match contractual with | none => 30 | some t => min t 60)

/-- Example: an invoice received on 2026-12-09, no contractual term → due 2027-01-08; a contractual
term of 90 days is cut to the 60-day maximum → 2027-02-07. -/
example : payDue ⟨2026, 12, 9⟩ none = ⟨2027, 1, 8⟩ ∧ payDue ⟨2026, 12, 9⟩ (some 90) = ⟨2027, 2, 7⟩ := by
  decide +kernel

/-! ## 10. Coimas (arts. 456–459) vs RGCO art. 17 -/

/-- (min natural, max natural, min collective, max collective), cents.
Source: DL 18/2008 [anexo] art. 456 (vigor 2026-10-01) "(euro) 2000 a (euro) 3700 ou de (euro) 7500
a (euro) 44 800"; art. 457 (vigor 2022-12-02) "(euro) 1000 a (euro) 3000 ou de (euro) 5000 a (euro)
30 000"; art. 458 (vigor 1900-01-01) "(euro) 500 a (euro) 1500, ou de (euro) 3000 a (euro) 20 000". -/
def frames : List (Nat × Nat × Nat × Nat) :=
  [(200000, 370000, 750000, 4480000), (100000, 300000, 500000, 3000000),
   (50000, 150000, 300000, 2000000)]

/-- Source: DL 433/1982 [corpo] art. 17 n.ºs 1–3 (vigor 2002-01-01) "(euro) 3,74 e o máximo de
(euro) 3740,98"; "(euro) 44891,81"; negligence "(euro) 1870,49 e de (euro) 22445,91". -/
def rgcoMinNat : Nat := 374
def rgcoMaxNat : Nat := 374098
def rgcoMaxColl : Nat := 4489181
def rgcoNegNat : Nat := 187049
def rgcoNegColl : Nat := 2244591

theorem coimas_within_RGCO :
    ∀ f ∈ frames, rgcoMinNat ≤ f.1 ∧ f.1 ≤ f.2.1 ∧ f.2.1 ≤ rgcoMaxNat ∧
      f.2.2.1 ≤ f.2.2.2 ∧ f.2.2.2 ≤ rgcoMaxColl := by decide

/-- 459 n.º 2: negligence halves both limits; the halved maxima respect RGCO 17 n.º 3. -/
theorem coimas_negligence_within_RGCO :
    ∀ f ∈ frames, f.2.1 / 2 ≤ rgcoNegNat ∧ f.2.2.2 / 2 ≤ rgcoNegColl := by decide

theorem coima456_margin : rgcoMaxColl - 4480000 = 9181 := by decide

/-- Adjacent severity classes overlap (456/457 and 457/458), for natural and legal persons; the
extreme classes 456/458 are disjoint for natural persons (1 500 € < 2 000 €) but still overlap for
legal persons (7 500 € min of 456 < 20 000 € max of 458). -/
def overlaps (f g : Nat × Nat × Nat × Nat) : Bool :=
  decide (g.1 < f.2.1 ∧ f.1 < g.2.1) && decide (g.2.2.1 < f.2.2.2 ∧ f.2.2.1 < g.2.2.2)

theorem coimas_overlap :
    overlaps frames[0]! frames[1]! = true ∧ overlaps frames[1]! frames[2]! = true ∧
    decide (frames[2]!.2.1 < frames[0]!.1) = true ∧
    decide (frames[0]!.2.2.1 < frames[2]!.2.2.2) = true := by decide

end Law.Publico.Contratos
