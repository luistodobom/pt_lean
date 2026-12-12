import Law.Common

/-!
# Regime da Gestão de Ativos (RGA) — thresholds, deadlines, concentration and leverage limits

## What is formalized (sources)

The RGA is the annex to `DL 27/2023` (ctx `anexo`, consolidated text; all cited articles have vigor
1900-01-01 = original wording unless stated otherwise, art. 31.º has vigor 2024-11-23), plus the
approving decree (`DL 27/2023 [decreto]`, arts. 5.º, 7.º, 10.º) and the coima frame it plugs into
(`DL 486/1999 [anexo]` = CVM, arts. 388.º n.º 1 and 397.º-B, re-stated locally).

* Manager size classes (art. 7.º n.º 1) and the 30-day duty on crossing them (art. 32.º n.º 5).
* Minimum initial capital and own funds (arts. 30.º, 31.º n.ºs 1, 3, 5).
* Authorisation procedure: completeness check, decision deadlines, silence effects
  (arts. 22.º, 23.º, 26.º, 27.º, 72.º, 106.º, 135.º, 154.º, 161.º, 194.º, 205.º n.º 6, 206.º n.ºs 4
  and 9, 240.º, 246.º, 250.º n.º 15); revocation/lapse (art. 25.º); subscription period (art. 17.º).
* Qualifying holdings: the 10/20/33/50 % ladder (arts. 9.º r), 109.º, 111.º), the 10/20/30/50/75 %
  ladder for unlisted companies (art. 217.º), control (art. 216.º n.º 3), the assessment period and
  its suspension (art. 110.º), post-closing communication (art. 112.º).
* UCITS investment limits: art. 176.º n.º 4, art. 177.º, art. 179.º n.º 1, art. 181.º, Anexo VI
  secções 1–3 (5/10/40, 20 % deposits, OTC counterparty 10/5, sovereign 35 %, covered bonds 25/80,
  20 % aggregate, 35 % non-cumulation cap, 100 % sovereign with 6 issues ≤ 30 %, fund-of-funds
  20/30); master–feeder (arts. 193.º, 196.º, 207.º n.º 4); venture capital (art. 230.º).
* Deadline chains: liquidation and merger/division of a master UCITS (arts. 205.º, 206.º), mergers
  (arts. 240.º, 241.º, 243.º, 244.º, 237.º n.º 3), extension of closed AIFs (art. 215.º), default on
  capital calls (art. 211.º), dissolution and liquidation (arts. 247.º, 250.º, 251.º, 253.º, 254.º),
  reporting (arts. 92.º, 75.º), remuneration deferral (art. 120.º).
* Coimas: classification of RGA breaches in CVM art. 397.º-B (added by `DL 27/2023 [decreto]` art.
  5.º) and the art. 388.º n.º 1 frames; entry into force and transitional deadlines (decreto arts.
  7.º, 10.º).

Units: money in cents (`Int`), portfolio weights in milli-percent of NAV (`Nat`, 100 % = 100000),
time in days, business days or months as stated in each definition. Month-denominated deadlines are
handled either as month indices (order-preserving civil month arithmetic) or with each calendar month
bounded by 28–31 days.

## FINDINGS (all proved below)

* `largeCond_gap`, `largeIncl_mono`, `readings_agree_off_gap`: art. 7.º n.º 1 read literally
  ("100 M€ *e incluam* ativos adquiridos através de alavancagem") leaves unleveraged managers whose
  funds grant redemption rights within 5 years *never* "de grande dimensão", whatever their AuM
  (10 bn€ included). Reading a) as "100 M€, counting leveraged assets" (the AIFMD art. 3(2) wording)
  closes the gap, is monotone in AuM, and agrees with the literal reading everywhere else.
* `supp_mono`, `supp_lipschitz`, `reqA_le_cap`, `supp_saturates_iff`, `saturation_navs`: the art.
  31.º n.º 3 supplementary own funds are monotone and continuous (≤ 0,02 cent per cent of NAV, no
  cliff at 250 M€) and saturate at the 10 M€ cap exactly at NAV = 250 M€ + (10 M€ − capital) / 0,02 %,
  i.e. 49 625 M€ (capital 125 000 €) or 49 500 M€ (150 000 €). `guarantee_floor`: the n.º 5
  guarantee can never take own funds below capital + half the supplement (immediate from the
  definition of `heldWithGuarantee`, which caps the relief at 50 %).
* `ucits_min_issuers`, `ucits_min_issuers_tight`: the Anexo VI 5/10/40 rule forces any fully
  invested ordinary-issuer UCITS to hold ≥ 16 issuers, and 16 is attained (4×10 % + 12×5 %).
  `covered_min_issuers`, `covered_min_issuers_tight`: for a portfolio made *only* of covered-bond
  issuers (25/80) the minimum drops to 8. Mixing buckets lowers it further: since n.º 6 b) takes
  the n.º 5 securities out of the 40 % bucket, 3 × 25 % covered + 10/10/5 % ordinary complies with
  6 issuers (`mixed_covered_ordinary_six`). `fof_min_funds`: a fully invested fund of funds needs ≥ 5 funds, ≥ 4 of them
  UCITS (secção 3). `vc_min_investees`, `vc_three_never`: since art. 230.º n.º 1 a) caps at 33 % (< ⅓) of
  the investable amount, a venture-capital AIF that has invested all of it needs ≥ 4 investees (or
  groups); no three stakes are compliant. Does not apply under the n.º 4 dispensation.
  `sovereign_min_issues`, `sovereign_six_not_implied`: the 30 %-per-issue cap of n.º 8 a) only
  forces 4 issues; the 6-issue requirement is an independent constraint.
* `n7_redundant_ordinary`, `n7_binds_sovereign`, `n7_binds_covered`, `sixA_kills_uplift`: the 35 %
  non-cumulation cap of secção 1 n.º 7 is redundant for ordinary issuers (n.º 6 a) already caps at
  20 %) and only bites for issuers with the n.º 5 uplift; applying n.º 6 a) to those issuers too
  would make the 35 % uplift dead (max 20 %), so the "sem prejuízo do número anterior" carve-out is
  necessary for coherence.
* `ucits_gross_exposure`, `ucits_gross_exposure_tight`, `sic_gross_exposure`: art. 179.º n.º 1
  (derivatives ≤ NAV) plus art. 181.º n.º 1 (borrowing ≤ 10 %) cap gross market exposure at
  exactly 210 % of NAV (exactly 215 % for an investment company using both art. 181.º n.ºs 1–2, by
  n.º 3; `sic_gross_exposure_tight`). Model: assets ≤ NAV + borrowing; derivative exposure counted
  on top (commitment approach).
* `feeder_split`: art. 193.º (≥ 85 % in the master) and art. 196.º n.º 1 (≤ 15 % elsewhere) are the
  same constraint for a fully invested feeder — neither is redundant-with-slack nor inconsistent.
* `cntUp_add`, `no_salami`, `ladders_incomparable`, `fifty_not_control`: threshold notifications are
  additive along any monotone path, so splitting an acquisition never avoids a notification; the
  art. 109.º and art. 217.º ladders are incomparable (30→33 % triggers only 109.º; 29→30 % only
  217.º); reaching exactly 50 % triggers the 50 % notification but is not "controlo" (> 50 %).
* `readingA_no_window`, `readingB_window`: in art. 23.º n.º 1 ("no mesmo prazo"), the reading
  "same 10 days counted from receipt" leaves the applicant zero days whenever the CMVM notifies on
  day 10; only "10 days from the notification" is coherent. (Both theorems are immediate from the
  definitions of the two readings; they illustrate, rather than derive, the ambiguity.)
* `silence_not_threshold`, `feeder_silence_incoherent`: silence effects are not a function of the
  deadline length (15 days: tacit approval in arts. 72.º, 135.º, 206.º; none in arts. 194.º, 205.º
  n.º 6; 30 days: tacit in 106.º, 161.º; none in 23.º n.º 2 b), 26.º n.º 2). In particular the
  feeder's 15-day request after the master's merger (206.º n.º 9) is tacitly granted, the same
  request after the master's liquidation (205.º n.º 6) is not.
* `liq_alt_iff`, `merger_alt_iff`: the 5-month (205.º n.º 4) and 4-month (206.º n.º 7) triggers are
  exactly the points beyond which "até três meses antes" is later than the ordinary 2-month /
  1-month deadline. `liq_chain`, `merger_chain`: the feeder's submission + 15-day CMVM decision
  always lands ≥ 13 days before the master can be liquidated and ≥ 14 days before a merger takes
  effect (assuming the master informs the feeder's manager on the same day as its participants and
  the CMVM, and the ordinary n.º 3 / n.º 5 path rather than the n.º 4 / n.º 7 alternative). `merger_feasible_iff`: the 30-day information + 5-business-day cut-off fit inside the
  90-day lapse window of art. 244.º n.º 4 a) iff 5 business days span ≤ 60 calendar days.
* `prorog_lag`: dissenting participants in a closed-AIF extension (art. 215.º n.º 4) must request
  redemption ≥ 5 months before the reference date of their redemption value (n.º 5 a)).
* `susp_readings`: art. 110.º n.ºs 3/5 — reading "extension up to 30 days total" gives a maximum
  suspension of 30 days, reading "20 + 30" gives 50; the readings differ by 20 days in every case
  where the extension is used (by construction of the two readings).
* `no_menos_grave`, `rga_min_coima`, `rga_breach_min_coima`: CVM art. 397.º-B contains no "menos
  grave" offence, so the 5 000 € frame of art. 388.º n.º 1 c) is unreachable for any offence typified
  in 397.º-B (minimum 12 500 €); every listed RGA limit breach carries at least 25 000 €. Not
  covered: RGA duties *not* typified in 397.º-B fall under the residual CVM art. 400.º, where
  alínea i) (OIC duties: grave) competes with alínea a) (menos grave) — see
  `Law/Financeiro/CVM.lean`; on the reading where a) applies, the 5 000 € frame is reachable.
* `entry_readings`: decree art. 10.º n.º 1 ("30 dias após a sua publicação", published 2023-04-28)
  gives 2023-05-28 if the 30th day counted from the day after publication is the first day of
  vigor and 2023-05-29 if vigor starts the day after; the DRE consolidated vigor of CVM art.
  397.º-B (2023-05-29) follows the second reading, which puts the 180-day adaptation deadline
  (art. 7.º n.º 1) at 2023-11-25.

## Deliberately left out

Qualitative criteria (suitability, conflicts of interest, depositary duties, marketing passport
contents, annex information lists), cross-border cooperation (arts. 33.º–59.º, 149.º–163.º, 255.º–
265.º) beyond their deadlines, EU-delegated parameters (fixed-overheads requirement, professional
liability cover), the definition of "valor líquido global", business-day calendars (holidays are
abstracted into parameters), and the CVM's general coima rules (art. 388.º n.º 2, formalized in
`Law/Financeiro/CVM.lean`).
-/

namespace Law.Financeiro.GestaoAtivos

/-! ## 1. Manager size classes (art. 7.º) -/

/-- Source: DL 27/2023 [anexo] art. 7 n.º 1 a) (vigor 1900-01-01) "(euro) 100 000 000 e incluam
ativos adquiridos através do recurso ao efeito de alavancagem" (cents). -/
def thrLev : Int := 10000000000
/-- Source: DL 27/2023 [anexo] art. 7 n.º 1 b) (vigor 1900-01-01) "(euro) 500 000 000 e não
incluam ativos adquiridos através do recurso ao efeito de alavancagem e em relação aos quais não
existam direitos de reembolso que possam ser exercidos durante um período de cinco anos" (cents). -/
def thrUnlev : Int := 50000000000

/-- Literal reading: large iff a) [> 100 M€ *and* leveraged] or b) [> 500 M€, unleveraged, no
redemption rights within 5 years]. `redeem5` = redemption rights exercisable within 5 years exist.
Source: DL 27/2023 [anexo] art. 7 n.º 1 (vigor 1900-01-01). -/
def largeCond (aum : Int) (lev redeem5 : Bool) : Bool :=
  (decide (aum > thrLev) && lev) || (decide (aum > thrUnlev) && !lev && !redeem5)

/-- AIFMD-consistent reading: 100 M€ is the default threshold (leveraged assets counted), raised to
500 M€ only for unleveraged, 5-year-locked portfolios.
Source: DL 27/2023 [anexo] art. 7 n.º 1 (vigor 1900-01-01). -/
def largeIncl (aum : Int) (lev redeem5 : Bool) : Bool :=
  decide (aum > thrLev) && (lev || redeem5 || decide (aum > thrUnlev))

/-- FINDING: under the literal reading an unleveraged manager with redemption rights is never large. -/
theorem largeCond_gap (aum : Int) : largeCond aum false true = false := by
  simp [largeCond]

theorem largeIncl_gap_closed : largeIncl 1000000000000 false true = true := by decide

theorem largeIncl_mono (a b : Int) (l r : Bool) (h : a ≤ b) (ha : largeIncl a l r = true) :
    largeIncl b l r = true := by
  cases l <;> cases r <;> simp [largeIncl, thrLev, thrUnlev] at * <;> omega

/-- The two readings agree everywhere except on unleveraged managers with redemption rights. -/
theorem readings_agree_off_gap (aum : Int) (l r : Bool) (h : l = true ∨ r = false) :
    largeCond aum l r = largeIncl aum l r := by
  cases l <;> cases r <;> simp [largeCond, largeIncl, thrLev, thrUnlev] at h ⊢ <;> omega

/-- Source: DL 27/2023 [anexo] art. 32 n.º 5 (vigor 1900-01-01) "Em caso de ultrapassagem não
temporária dos limiares referidos no n.º 1 do artigo 7.º, no prazo de 30 dias contados da data da
sua ocorrência". -/
def crossingDays : Nat := 30

/-! ## 2. Initial capital and own funds (arts. 30.º, 31.º) -/

/-- Source: DL 27/2023 [anexo] art. 30 n.º 1 (vigor 1900-01-01) "a) (euro) 125 000; b) (euro)
150 000, caso esteja autorizada a exercer a atividade acessória de registo e depósito". -/
def capIni (registo : Bool) : Int := if registo then 15000000 else 12500000

/-- Source: DL 27/2023 [anexo] art. 31 n.º 3 (vigor 2024-11-23) "Quando o valor líquido global das
carteiras sob gestão exceder (euro) 250 000 000". -/
def navThr : Int := 25000000000
/-- Source: DL 27/2023 [anexo] art. 31 n.º 3 a) (vigor 2024-11-23) "0,02 %" (milli-percent). -/
def suppRate : Int := 20
/-- Source: DL 27/2023 [anexo] art. 31 n.º 3 b) (vigor 2024-11-23) "não pode ser superior a
(euro) 10 000 000". -/
def suppCap : Int := 1000000000

/-- Supplementary own funds in units of 10⁻⁵ cent: 0,02 % of NAV above 250 M€, with capital +
supplement ≤ 10 M€. Source: DL 27/2023 [anexo] art. 31 n.º 3 a)–b) (vigor 2024-11-23). -/
def supp (nav ci : Int) : Int :=
  min (max 0 ((nav - navThr) * suppRate)) ((suppCap - ci) * 100000)

/-- Requirement of n.º 1 a): capital + supplement (10⁻⁵ cent).
Source: DL 27/2023 [anexo] art. 31 n.º 1 a) (vigor 2024-11-23). -/
def reqA (nav ci : Int) : Int := ci * 100000 + supp nav ci

/-- Own funds requirement: the greater of n.º 1 a) and the fixed-overheads amount `oh` (parameter,
EU law). Source: DL 27/2023 [anexo] art. 31 n.º 1 (vigor 2024-11-23) "iguais ou superiores ao
maior dos seguintes montantes". -/
def ownFundsReq (nav ci oh : Int) : Int := max (reqA nav ci) (oh * 100000)

/-- Minimum own funds actually held when a guarantee `g` (cents) covers up to 50 % of the
supplement. Source: DL 27/2023 [anexo] art. 31 n.º 5 (vigor 2024-11-23) "pode não constituir até
50 % do montante suplementar de fundos próprios [...] se beneficiar de uma garantia do mesmo
montante". -/
def heldWithGuarantee (nav ci g : Int) : Int := reqA nav ci - min (g * 100000) (supp nav ci / 2)

theorem supp_mono (a b ci : Int) (h : a ≤ b) : supp a ci ≤ supp b ci := by
  simp only [supp, navThr, suppRate]; omega

/-- No cliff: one extra cent of NAV raises the supplement by at most 0,02 % of a cent. -/
theorem supp_lipschitz (n ci : Int) : supp (n + 1) ci - supp n ci ≤ 20 := by
  simp only [supp, navThr, suppRate]; omega

theorem reqA_le_cap (nav ci : Int) :
    reqA nav ci ≤ suppCap * 100000 := by
  simp only [reqA, supp, navThr, suppRate, suppCap] at *; omega

theorem supp_saturates_iff (nav ci : Int) (h0 : 0 ≤ ci) (h : ci < suppCap) :
    supp nav ci = (suppCap - ci) * 100000 ↔ navThr + (suppCap - ci) * 5000 ≤ nav := by
  simp only [supp, navThr, suppRate, suppCap] at *; omega

/-- Saturation NAVs: 49 625 M€ (capital 125 000 €) and 49 500 M€ (capital 150 000 €). -/
theorem saturation_navs :
    navThr + (suppCap - capIni false) * 5000 = 4962500000000 ∧
    navThr + (suppCap - capIni true) * 5000 = 4950000000000 := by decide

theorem guarantee_floor (nav ci g : Int) :
    ci * 100000 + supp nav ci - supp nav ci / 2 ≤ heldWithGuarantee nav ci g := by
  simp only [heldWithGuarantee, reqA]; omega

theorem ownFunds_floor (nav ci oh : Int) (hs : 0 ≤ supp nav ci) :
    ci * 100000 ≤ ownFundsReq nav ci oh ∧ oh * 100000 ≤ ownFundsReq nav ci oh := by
  simp only [ownFundsReq, reqA]; omega

/-! ## 3. Authorisation: completeness check, decision deadlines, silence -/

/-- Completeness check. Source: DL 27/2023 [anexo] art. 23 n.º 1 (vigor 1900-01-01) "a CMVM notifica
os requerentes no prazo de 10 dias a contar da receção do pedido para estes, no mesmo prazo,
suprirem as insuficiências detetadas". -/
def checkDays : Nat := 10

/-- Reading A: the applicant's 10 days run from receipt (same period). Applicant window when the
CMVM notifies on day `k`. -/
def windowA (k : Nat) : Nat := checkDays - k
/-- Reading B: a new 10-day period runs from the notification. -/
def windowB (k : Nat) : Nat := (k + checkDays) - k

theorem readingA_no_window : windowA checkDays = 0 := by decide
theorem readingB_window (k : Nat) : windowB k = 10 := by simp [windowB, checkDays]

/-- Decision deadlines. Source: DL 27/2023 [anexo] art. 23 n.º 2 (vigor 1900-01-01) "a) No prazo de
três meses, prorrogável por mais um mês [...]; b) No prazo de 30 dias [...]; c) No prazo de 15 dias
para constituição dos demais organismos de investimento coletivo." and n.º 4 "b) O pedido
considera-se deferido no caso da alínea c)". -/
inductive AuthKind | manager | smallManager | otherOIC
  deriving DecidableEq, Repr

/-- Worst-case days from a complete file to deemed approval (reading B of n.º 1): `none` when
silence is not approval. -/
def tacitDay : AuthKind → Option Nat
  | .otherOIC => some 15
  | _ => none

/-- With an incomplete file (reading B), the latest tacit-approval day counted from receipt is
10 + 10 + 15 = 35. -/
theorem otherOIC_latest (k s : Nat) (hk : k ≤ checkDays) (hs : s ≤ 10) :
    k + s + 15 ≤ 35 := by simp [checkDays] at hk; omega

/-- Silence table: (article, deadline in calendar days, silence = approval).
Sources: DL 27/2023 [anexo] (vigor 1900-01-01): art. 23 n.ºs 2 b) c) and 4; art. 26 n.ºs 2–3 ("30
dias"; "pode recorrer aos meios de tutela"); art. 72 n.ºs 2–3 and art. 135 n.ºs 3–4 ("15 dias";
"a autorização considera-se concedida"); art. 106 n.º 2 ("podem ser efetuadas caso a CMVM não se
pronuncie no prazo de 30 dias"); art. 154 n.º 2 ("20 dias"); art. 161 n.ºs 7–8 ("30 dias";
"considera-se deferido"); art. 194 n.º 3 ("15 dias"); art. 205 n.º 6 ("15 dias"); art. 206 n.ºs 4
and 9 ("15 dias, considerando-se o pedido deferido"); art. 240 n.ºs 4 and 6 ("20 dias";
"considera-se deferido"); art. 246 n.º 2 ("60 dias"); art. 250 n.º 15 ("15 dias [...]
considerando-se a autorização concedida"). -/
structure Proc where
  art : String
  days : Nat
  tacit : Bool
  deriving Repr, DecidableEq

def silenceTable : List Proc :=
  [ ⟨"23.2b", 30, false⟩, ⟨"23.2c", 15, true⟩, ⟨"26.2", 30, false⟩, ⟨"72.2", 15, true⟩,
    ⟨"106.2", 30, true⟩, ⟨"135.3", 15, true⟩, ⟨"154.2", 20, false⟩, ⟨"161.7", 30, true⟩,
    ⟨"194.3", 15, false⟩, ⟨"205.6", 15, false⟩, ⟨"206.4", 15, true⟩, ⟨"206.9", 15, true⟩,
    ⟨"240.4", 20, true⟩, ⟨"246.2", 60, false⟩, ⟨"250.15", 15, true⟩ ]

/-- FINDING: no deadline threshold `d` explains which procedures carry tacit approval. -/
theorem silence_not_threshold :
    ¬ ∃ d : Nat, ∀ p ∈ silenceTable, p.tacit = decide (p.days ≤ d) := by
  rintro ⟨d, h⟩
  have h1 := h ⟨"72.2", 15, true⟩ (by simp [silenceTable])
  have h2 := h ⟨"194.3", 15, false⟩ (by simp [silenceTable])
  simp at h1 h2; omega

/-- FINDING: the two 15-day feeder requests triggered by the master's merger (206.º n.º 9) and by
its liquidation (205.º n.º 6) get opposite silence effects. -/
theorem feeder_silence_incoherent :
    (⟨"206.9", 15, true⟩ : Proc) ∈ silenceTable ∧ (⟨"205.6", 15, false⟩ : Proc) ∈ silenceTable := by
  decide

/-! ## 4. Revocation and lapse (art. 25.º), subscription period (art. 17.º), duration (art. 19.º) -/

/-- Months to start subscription / activity. Source: DL 27/2023 [anexo] art. 25 n.º 1 a)–b) "no
prazo de 12 meses" and n.º 6 "são de 24 meses [...] quando se trate de sociedade gestora de pequena
dimensão ou de OIA geridos por estas" (vigor 1900-01-01). -/
def startMonths (small : Bool) : Nat := if small then 24 else 12
/-- Source: DL 27/2023 [anexo] art. 25 n.º 1 b) (vigor 1900-01-01) "tiver cessado há, pelo menos, 6
meses o exercício das referidas atividades". -/
def cessationMonths : Nat := 6
/-- Revocation ground (months since notification `m`, months of CMVM-granted extension `ext`,
n.º 4). Source: DL 27/2023 [anexo] art. 25 n.ºs 1 and 4 (vigor 1900-01-01). -/
def lapseGround (small started : Bool) (m ext : Nat) : Bool :=
  !started && decide (startMonths small + ext < m)

theorem lapse_mono (s st : Bool) (m m' e : Nat) (h : m ≤ m') (hl : lapseGround s st m e = true) :
    lapseGround s st m' e = true := by
  cases s <;> cases st <;> simp [lapseGround, startMonths] at * <;> omega

/-- Source: DL 27/2023 [anexo] art. 25 n.º 2 a) "no prazo de 90 dias após o fim do respetivo
período de subscrição inicial" and c) "no prazo de três anos" (vigor 1900-01-01). -/
def admissionRequestDays : Nat := 90
def admissionYears : Nat := 3

/-- Initial subscription period ≤ 25 % of the initial duration of a closed AIF (vacuous for an
indeterminate one). Source: DL 27/2023 [anexo] art. 17 n.º 1 a) (vigor 1900-01-01) "não podendo o
período de subscrição inicial ser superior a 25 % do período inicial de duração do OIA fechado". -/
def subsPeriodOk (duration : Option Nat) (subs : Nat) : Bool :=
  match duration with
  | none => true
  | some d => decide (4 * subs ≤ d)

theorem subsPeriod_mono (d s s' : Nat) (h : s' ≤ s) (hs : subsPeriodOk (some d) s = true) :
    subsPeriodOk (some d) s' = true := by
  simp [subsPeriodOk] at *; omega

/-! ## 5. Qualifying holdings (arts. 9.º r), 109.º–112.º, 216.º, 217.º) -/

/-- Ladder (milli-percent). Source: DL 27/2023 [anexo] art. 9 r) (vigor 1900-01-01) "pelo menos
10 % do capital ou dos direitos de voto" and art. 109 n.º 1 "atinja ou exceda os limiares de 20 %,
33 % ou 50 %". -/
def ladder109 : List Nat := [10000, 20000, 33000, 50000]
/-- Source: DL 27/2023 [anexo] art. 217 n.º 1 (vigor 1900-01-01) "sempre que a percentagem dos
mesmos atinja, ultrapasse ou desça abaixo dos limiares de 10 %, 20 %, 30 %, 50 % e 75 %". -/
def ladder217 : List Nat := [10000, 20000, 30000, 50000, 75000]

/-- Number of thresholds reached going from `a` to `b` ("atinja ou exceda": a < t ≤ b). The
downward count of art. 111.º / 217.º ("desça abaixo") from `b` back to `a` is the same set. -/
def cntUp : List Nat → Nat → Nat → Nat
  | [], _, _ => 0
  | t :: ts, a, b => (if a < t ∧ t ≤ b then 1 else 0) + cntUp ts a b

theorem cntUp_add (L : List Nat) (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) :
    cntUp L a c = cntUp L a b + cntUp L b c := by
  induction L with
  | nil => rfl
  | cons t ts ih =>
    simp only [cntUp]; rw [ih]
    split <;> split <;> split <;> omega

/-- FINDING: splitting an acquisition in two steps never avoids a notification. -/
theorem no_salami (L : List Nat) (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) (h : 0 < cntUp L a c) :
    0 < cntUp L a b ∨ 0 < cntUp L b c := by
  rw [cntUp_add L a b c h1 h2] at h; omega

theorem cntUp_mono (L : List Nat) (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) :
    cntUp L a b ≤ cntUp L a c := by
  rw [cntUp_add L a b c h1 h2]; omega

theorem ladders_sorted : ladder109 = [10000, 20000, 33000, 50000] ∧
    List.Pairwise (· < ·) ladder109 ∧ List.Pairwise (· < ·) ladder217 := by decide

theorem ladders_incomparable :
    cntUp ladder109 30000 33000 = 1 ∧ cntUp ladder217 30000 33000 = 0 ∧
    cntUp ladder109 29000 30000 = 0 ∧ cntUp ladder217 29000 30000 = 1 := by decide

/-- Control of an unlisted company. Source: DL 27/2023 [anexo] art. 216 n.º 3 (vigor 1900-01-01)
"o equivalente a mais de 50 % dos direitos de voto da sociedade". -/
def control (x : Nat) : Bool := decide (50000 < x)

theorem fifty_not_control :
    cntUp ladder217 49000 50000 = 1 ∧ cntUp ladder109 49000 50000 = 1 ∧ control 50000 = false := by
  decide

/-- Assessment period, in business days. Source: DL 27/2023 [anexo] art. 110 n.º 1 (vigor
1900-01-01) "no prazo de 30 dias úteis". -/
def assessBd : Nat := 30
/-- Suspension readings. Source: DL 27/2023 [anexo] art. 110 n.º 3 "por período não superior a 20
dias" and n.º 5 "A CMVM pode prorrogar a suspensão do prazo de decisão até 30 dias" (vigor
1900-01-01). Reading A: 30 is the total cap; reading B: 30 more on top of 20. -/
def maxSuspA (ext : Bool) : Nat := if ext then 30 else 20
def maxSuspB (ext : Bool) : Nat := if ext then 20 + 30 else 20

theorem susp_readings (ext : Bool) :
    maxSuspA ext ≤ maxSuspB ext ∧ (ext = true → maxSuspB ext = maxSuspA ext + 20) := by
  cases ext <;> decide

/-- Post-closing communication. Source: DL 27/2023 [anexo] art. 112 b) (vigor 1900-01-01) "No
prazo de 15 dias, a concretização de aquisições e alienações". Art. 217 n.º 4: "no máximo, no
prazo de 10 dias úteis". -/
def closingDays : Nat := 15
def unlistedNotifyBd : Nat := 10

/-! ## 6. UCITS concentration limits (art. 176.º, 177.º, Anexo VI) -/

/-- Sum of weights above `s` (strictly) and their count; and the remainder. -/
def bigSum (s : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if s < x then x else 0) + bigSum s xs
def bigCnt (s : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if s < x then 1 else 0) + bigCnt s xs
def smallSum (s : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if s < x then 0 else x) + smallSum s xs
def smallCnt (s : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if s < x then 0 else 1) + smallCnt s xs
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

theorem split_total (s : Nat) (l : List Nat) : total l = bigSum s l + smallSum s l := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [total, bigSum, smallSum]; split <;> omega

theorem split_len (s : Nat) (l : List Nat) : l.length = bigCnt s l + smallCnt s l := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.length_cons, bigCnt, smallCnt]; split <;> omega

theorem big_le (s c : Nat) (l : List Nat) (h : ∀ x ∈ l, x ≤ c) : bigSum s l ≤ c * bigCnt s l := by
  induction l with
  | nil => simp [bigSum, bigCnt]
  | cons x xs ih =>
    have hx := h x (by simp)
    have := ih (fun y hy => h y (by simp [hy]))
    simp only [bigSum, bigCnt]; rw [Nat.mul_add]; split <;> omega

theorem small_le (s : Nat) (l : List Nat) : smallSum s l ≤ s * smallCnt s l := by
  induction l with
  | nil => simp [smallSum, smallCnt]
  | cons x xs ih => simp only [smallSum, smallCnt]; rw [Nat.mul_add]; split <;> omega

theorem total_le (c : Nat) (l : List Nat) (h : ∀ x ∈ l, x ≤ c) : total l ≤ c * l.length := by
  induction l with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have := ih (fun y hy => h y (by simp [hy]))
    simp only [total, List.length_cons]; rw [Nat.mul_add]; omega

/-- Source: DL 27/2023 [anexo] Anexo VI secção 1 n.º 1 a) (vigor 1900-01-01) "10 % do seu valor
líquido global em valores mobiliários e instrumentos do mercado monetário emitidos por uma mesma
entidade" and n.º 3 "O conjunto dos valores mobiliários e instrumentos do mercado monetário que,
por emitente, representem mais de 5 % do valor líquido global [...] não pode ultrapassar 40 %". -/
def issuerCap : Nat := 10000
def bigThr : Nat := 5000
def bigCap : Nat := 40000
/-- Source: DL 27/2023 [anexo] Anexo VI secção 1 n.º 5 b) (vigor 1900-01-01) "são, respetivamente,
elevados para 25 % e 80 %, no caso de obrigações cobertas". -/
def coveredCap : Nat := 25000
def coveredBigCap : Nat := 80000

/-- Per-issuer weights `l` of a securities portfolio (milli-percent of NAV) satisfy 5/10/40. -/
def fiveTenForty (cap bc : Nat) (l : List Nat) : Bool :=
  l.all (· ≤ cap) && decide (bigSum bigThr l ≤ bc)

theorem ucits_min_issuers (l : List Nat) (hcap : ∀ x ∈ l, x ≤ issuerCap)
    (h40 : bigSum bigThr l ≤ bigCap) (htot : total l = 100000) : 16 ≤ l.length := by
  have := big_le bigThr issuerCap l hcap
  have := small_le bigThr l
  have := split_total bigThr l
  have := split_len bigThr l
  simp only [issuerCap, bigThr, bigCap] at *; omega

theorem ucits_min_issuers_tight :
    let l := List.replicate 4 10000 ++ List.replicate 12 5000
    fiveTenForty issuerCap bigCap l = true ∧ total l = 100000 ∧ l.length = 16 := by decide

theorem covered_min_issuers (l : List Nat) (hcap : ∀ x ∈ l, x ≤ coveredCap)
    (h80 : bigSum bigThr l ≤ coveredBigCap) (htot : total l = 100000) : 8 ≤ l.length := by
  have := big_le bigThr coveredCap l hcap
  have := small_le bigThr l
  have := split_total bigThr l
  have := split_len bigThr l
  simp only [coveredCap, bigThr, coveredBigCap] at *; omega

theorem covered_min_issuers_tight :
    let l := List.replicate 3 25000 ++ List.replicate 5 5000
    fiveTenForty coveredCap coveredBigCap l = true ∧ total l = 100000 ∧ l.length = 8 := by decide

/-- Mixed portfolio: n.º 6 b) removes the n.º 5 b) covered bonds from the 40 % bucket, so three
covered-bond issuers at 25 % (80 % bucket) plus ordinary issuers at 10/10/5 % (40 % bucket) give a
fully invested, compliant UCITS with only 6 issuers. -/
theorem mixed_covered_ordinary_six :
    let c := [25000, 25000, 25000]
    let o := [10000, 10000, 5000]
    fiveTenForty coveredCap coveredBigCap c = true ∧ fiveTenForty issuerCap bigCap o = true ∧
      total c + total o = 100000 ∧ c.length + o.length = 6 := by decide

/-- Exposure of a UCITS to one entity (milli-percent of NAV). -/
structure Expo where
  sec : Nat
  dep : Nat
  otc : Nat

def Expo.sum (e : Expo) : Nat := e.sec + e.dep + e.otc

/-- Ordinary entity. Source: DL 27/2023 [anexo] Anexo VI secção 1 (vigor 1900-01-01) n.º 1 a)–b)
"10 %"; "20 % [...] em depósitos"; n.º 2 "a) 10 % [...] quando a contraparte for uma instituição
de crédito [...] b) 5 % [...] nos outros casos"; n.º 6 a) "não pode acumular um valor superior a
20 % [...] junto da mesma entidade". -/
def ordOk (credInst : Bool) (e : Expo) : Prop :=
  e.sec ≤ 10000 ∧ e.dep ≤ 20000 ∧ e.otc ≤ (if credInst then 10000 else 5000) ∧ e.sum ≤ 20000

/-- Source: DL 27/2023 [anexo] Anexo VI secção 1 n.º 7 (vigor 1900-01-01) "não podem exceder, na
sua totalidade, 35 % dos ativos do OICVM". -/
def n7 (e : Expo) : Prop := e.sum ≤ 35000

/-- Entity with an n.º 5 uplift (`secCap` = 35000 sovereign, 25000 covered bonds); `apply6a` =
whether n.º 6 a) also applies (the "sem prejuízo do disposto no número anterior" question).
Source: DL 27/2023 [anexo] Anexo VI secção 1 n.ºs 5–7 (vigor 1900-01-01). -/
def upliftOk (secCap : Nat) (apply6a : Bool) (e : Expo) : Prop :=
  e.sec ≤ secCap ∧ e.dep ≤ 20000 ∧ e.otc ≤ 10000 ∧ (apply6a = true → e.sum ≤ 20000) ∧ n7 e

theorem n7_redundant_ordinary (c : Bool) (e : Expo) (h : ordOk c e) : n7 e := by
  unfold ordOk at h; unfold n7; omega

theorem n7_binds_sovereign :
    ∃ e : Expo, e.sec ≤ 35000 ∧ e.dep ≤ 20000 ∧ e.otc ≤ 10000 ∧ ¬ n7 e :=
  ⟨⟨35000, 20000, 0⟩, by decide, by decide, by decide, by unfold n7 Expo.sum; decide⟩

theorem n7_binds_covered :
    ∃ e : Expo, e.sec ≤ 25000 ∧ e.dep ≤ 20000 ∧ e.otc ≤ 10000 ∧ ¬ n7 e :=
  ⟨⟨25000, 20000, 0⟩, by decide, by decide, by decide, by unfold n7 Expo.sum; decide⟩

/-- FINDING: if n.º 6 a) also governed n.º 5 issuers, the 35 % / 25 % uplifts would be dead. -/
theorem sixA_kills_uplift (cap : Nat) (e : Expo) (h : upliftOk cap true e) : e.sec ≤ 20000 := by
  have h6 := h.2.2.2.1 rfl
  unfold Expo.sum at h6; omega

theorem uplift_live : upliftOk 35000 false ⟨35000, 0, 0⟩ := by
  unfold upliftOk n7 Expo.sum; decide

/-- Source: DL 27/2023 [anexo] Anexo VI secção 1 n.º 8 a) (vigor 1900-01-01) "100 % [...] desde que
respeitem, pelo menos, a 6 emissões diferentes e que os valores pertencentes a cada emissão não
excedam 30 % dos ativos do OICVM". -/
def sovereignOk (issues : List Nat) : Bool :=
  decide (6 ≤ issues.length) && issues.all (· ≤ 30000)

theorem sovereign_min_issues (l : List Nat) (h : ∀ x ∈ l, x ≤ 30000) (ht : total l = 100000) :
    4 ≤ l.length := by
  have := total_le 30000 l h; omega

theorem sovereign_six_not_implied :
    let l := [30000, 30000, 30000, 10000]
    l.all (· ≤ 30000) = true ∧ total l = 100000 ∧ sovereignOk l = false := by decide

/-- Source: DL 27/2023 [anexo] Anexo VI secção 3 n.º 1 (vigor 1900-01-01) "a) 20 % [...] em
unidades de participação de um único organismo de investimento coletivo; b) 30 %, no total, [...]
de outros organismos de investimento coletivo que não sejam OICVM". `u` = UCITS holdings, `n` =
non-UCITS holdings. -/
theorem fof_min_funds (u n : List Nat) (hu : ∀ x ∈ u, x ≤ 20000) (hn : ∀ x ∈ n, x ≤ 20000)
    (h30 : total n ≤ 30000) (ht : total u + total n = 100000) :
    5 ≤ u.length + n.length ∧ 4 ≤ u.length := by
  have := total_le 20000 u hu
  have := total_le 20000 n hn
  omega

/-- Source: DL 27/2023 [anexo] art. 176 n.º 4 (vigor 1900-01-01) "até 10 % do seu valor líquido
global em valores mobiliários e instrumentos do mercado monetário diferentes"; art. 177 n.º 1 "a)
10 % das ações sem direito de voto [...] b) 10 % dos títulos de dívida [...] c) 25 % das unidades
de participação de um mesmo OICVM; d) 10 % dos instrumentos do mercado monetário" and n.º 6 "mais
de 20 % dos direitos de voto numa entidade" (milli-percent of the *issuer's* instruments). -/
def otherSecCap : Nat := 10000
inductive HoldingKind | nonVoting | debt | ucitsUnits | mmi
  deriving DecidableEq, Repr
def holdingCap : HoldingKind → Nat
  | .nonVoting => 10000
  | .debt => 10000
  | .ucitsUnits => 25000
  | .mmi => 10000
def managerVotingCap : Nat := 20000

/-- Number of UCITS under one manager needed to absorb a full issue of UCITS units at the 25 %
per-fund cap: at least 4. -/
theorem ucitsUnits_spread (l : List Nat) (h : ∀ x ∈ l, x ≤ holdingCap .ucitsUnits)
    (ht : total l = 100000) : 4 ≤ l.length := by
  have := total_le 25000 l h; omega

/-! ## 7. Leverage (arts. 179.º, 181.º) -/

/-- Source: DL 27/2023 [anexo] art. 181 n.º 1 (vigor 1900-01-01) "com a duração máxima de 120 dias,
seguidos ou interpolados, num período de um ano e até ao limite de 10 % do valor líquido global";
n.º 2 "até 10 %"; n.º 3 "não podem ultrapassar em conjunto 15 %". -/
def borrowDays : Nat := 120
def borrowCap : Nat := 10000
def sicJointCap : Nat := 15000

/-- Borrowing spells within a year (days each) comply with the 120-day aggregate. -/
def spellsOk (spells : List Nat) : Bool := decide (total spells ≤ borrowDays)

/-- Gross exposure. Source: DL 27/2023 [anexo] art. 179 n.º 1 (vigor 1900-01-01) "A exposição global
de cada OICVM em instrumentos financeiros derivados não pode exceder o seu valor líquido global".
Assets ≤ NAV + borrowing (borrowing ≤ 10 % NAV by art. 181 n.º 1). -/
theorem ucits_gross_exposure (nav assets borrow deriv : Int) (hb : 10 * borrow ≤ nav)
    (ha : assets ≤ nav + borrow) (hd : deriv ≤ nav) : 10 * (assets + deriv) ≤ 21 * nav := by
  omega

theorem ucits_gross_exposure_tight :
    ∃ nav assets borrow deriv : Int, 10 * borrow ≤ nav ∧ assets ≤ nav + borrow ∧ deriv ≤ nav ∧
      10 * (assets + deriv) = 21 * nav :=
  ⟨10, 11, 1, 10, by decide⟩

theorem sic_gross_exposure (nav assets b1 b2 deriv : Int)
    (h3 : 100 * (b1 + b2) ≤ 15 * nav) (ha : assets ≤ nav + b1 + b2) (hd : deriv ≤ nav) :
    20 * (assets + deriv) ≤ 43 * nav := by
  omega

theorem sic_gross_exposure_tight :
    ∃ nav assets b1 b2 deriv : Int, 100 * (b1 + b2) ≤ 15 * nav ∧ 10 * b1 ≤ nav ∧ 10 * b2 ≤ nav ∧
      assets ≤ nav + b1 + b2 ∧ deriv ≤ nav ∧ 20 * (assets + deriv) = 43 * nav :=
  ⟨20, 23, 2, 1, 20, by decide⟩

/-- The joint 15 % cap of n.º 3 is not implied by the two 10 % caps. -/
theorem sic_joint_binds : ∃ b1 b2 : Nat, b1 ≤ borrowCap ∧ b2 ≤ borrowCap ∧ sicJointCap < b1 + b2 :=
  ⟨10000, 10000, by decide, by decide, by decide⟩

/-! ## 8. Master–feeder (arts. 193.º, 196.º, 207.º) and venture capital (art. 230.º) -/

/-- Source: DL 27/2023 [anexo] art. 193 n.º 1 (vigor 1900-01-01) "investir, pelo menos, 85 % do seu
valor líquido global em unidades de participação de outro OICVM" and art. 196 n.º 1 "pode deter
até 15 % do valor líquido global num ou mais dos seguintes elementos". -/
def feederMin : Nat := 85000
def feederOther : Nat := 15000

theorem feeder_split (m o : Nat) (h : m + o = 100000) : feederMin ≤ m ↔ o ≤ feederOther := by
  simp only [feederMin, feederOther]; omega

/-- Before the master–feeder agreement / during the 30-day notice the feeder is limited to the
20 % single-fund cap. Source: DL 27/2023 [anexo] art. 196 n.º 3 and art. 207 n.º 4 (vigor
1900-01-01) "antes do termo do período de 30 dias referido no n.º 1". -/
def feederPreCap : Nat := 20000

/-- Source: DL 27/2023 [anexo] art. 230 n.º 1 a) (vigor 1900-01-01) "Investir mais de 33 % do valor
disponível para investimento, aplicado ou não, numa sociedade ou grupo de sociedades", b) "mais de
33 % do seu ativo noutro OIA de capital de risco", n.º 4 dispensation "valor mínimo de subscrição
igual ou superior a (euro) 100 000" (cents). -/
def vcCap : Nat := 33000
def vcDispensationMin : Int := 10000000

/-- Ignores the n.º 4 dispensation; `total l = 100000` = the whole "valor disponível para
investimento" is invested (in companies or groups, each group counted once). -/
theorem vc_min_investees (l : List Nat) (h : ∀ x ∈ l, x ≤ vcCap) (ht : total l = 100000) :
    4 ≤ l.length := by
  have := total_le 33000 l h; simp only [vcCap] at *; omega

theorem vc_three_never (x y z : Nat) (hx : x ≤ vcCap) (hy : y ≤ vcCap) (hz : z ≤ vcCap) :
    x + y + z < 100000 := by simp only [vcCap] at *; omega

/-! ## 9. Deadline chains: master liquidation and merger, mergers, extensions -/

/-- Months. Source: DL 27/2023 [anexo] art. 205 n.º 2 "pelo menos, três meses", n.º 3 "No prazo
máximo de dois meses", n.º 4 "antecedência superior a cinco meses [...] até três meses antes dessa
data", n.º 6 "no prazo de 15 dias" (vigor 1900-01-01). With `t` the information date and `E` the
effect date (month indices), the n.º 4 deadline is later than the n.º 3 one iff E − t > 5. -/
theorem liq_alt_iff (t E : Nat) (hE : 3 ≤ E) : t + 2 < E - 3 ↔ t + 5 < E := by omega

/-- Source: DL 27/2023 [anexo] art. 206 n.º 5 "No prazo máximo de um mês" and n.º 7 "antecedência
superior a quatro meses [...] até três meses antes da data efetiva" (vigor 1900-01-01). -/
theorem merger_alt_iff (t E : Nat) (hE : 3 ≤ E) : t + 1 < E - 3 ↔ t + 4 < E := by omega

/-- Days: feeder submits within two calendar months (`m1 + m2` days) of the master's notice, the
CMVM decides within 15 days; the master cannot be liquidated before three months (`m1+m2+m3`).
Modelling choice: the n.º 2 period (from informing participants and the CMVM) and the n.º 3 period
(from informing the feeder's manager) start on the same day. -/
theorem liq_chain (s m1 m2 m3 : Nat) (hm3 : 28 ≤ m3) (hs : s ≤ m1 + m2) :
    s + 15 + 13 ≤ m1 + m2 + m3 := by omega

/-- Source: DL 27/2023 [anexo] art. 206 n.º 2 "com, pelo menos, 60 dias de antecedência" and n.ºs 5,
9 (vigor 1900-01-01). Feeder submits within one month (≤ 31 days), CMVM decides in 15 days.
Modelling choice: the master informs the feeder's manager (n.º 5) on the day it gives the n.º 2
information, i.e. at least 60 days before the effect date. -/
theorem merger_chain (s m : Nat) (hm : m ≤ 31) (hs : s ≤ m) : s + 15 + 14 ≤ 60 := by omega

/-- Source: DL 27/2023 [anexo] art. 241 n.º 1 "com, pelo menos, 30 dias de antecedência face à
data-limite para requerer o resgate", art. 243 n.º 2 "extingue-se cinco dias úteis antes da data
fixada para o cálculo dos termos de troca", art. 244 n.º 4 "a) No prazo máximo de 90 dias após a
notificação da autorização pela CMVM, sob pena de caducidade desta; b) Na data da subscrição [...]
sendo igualmente essa a data relevante para o cálculo dos termos de troca" (vigor 1900-01-01).
`A` = authorisation notice, `I` = information, `R` = redemption cut-off, `E` = effect date, `w` =
calendar span of 5 business days. -/
def mergerSchedule (A I R E w : Nat) : Prop :=
  A ≤ I ∧ I + 30 ≤ R ∧ R + w = E ∧ E ≤ A + 90

theorem merger_feasible_iff (A w : Nat) : (∃ I R E, mergerSchedule A I R E w) ↔ w ≤ 60 := by
  constructor
  · rintro ⟨I, R, E, h1, h2, h3, h4⟩; omega
  · intro h; exact ⟨A, A + 30, A + 30 + w, by unfold mergerSchedule; omega⟩

/-- Source: DL 27/2023 [anexo] art. 215 n.º 1 "com uma antecedência de seis meses em relação ao
termo da duração do OIA", n.º 4 "no prazo de um mês a contar da data da deliberação", n.º 5 a)
"Ao último dia do período de duração inicialmente previsto" (vigor 1900-01-01). Months. -/
theorem prorog_lag (D T : Nat) (h : D + 6 ≤ T) : D + 1 + 5 ≤ T := by omega

/-- Source: DL 27/2023 [anexo] art. 215 n.º 2 "no prazo de 15 dias", n.º 3 c) "no prazo máximo de
90 dias", n.º 6 "no prazo de 10 dias" (vigor 1900-01-01). -/
def prorogCommDays : Nat := 15
def conversionAdmissionDays : Nat := 90
def auditorOpinionDays : Nat := 10

/-- Source: DL 27/2023 [anexo] art. 211 n.º 2 "fixando um prazo entre 15 e 60 dias para o
cumprimento" and n.º 4 "nos 90 dias seguintes ao início da mora implica a perda" (vigor
1900-01-01). Forfeiture day counted from the notification. -/
def forfeitDay (p : Nat) : Nat := p + 90

theorem forfeit_window (p : Nat) (h1 : 15 ≤ p) (h2 : p ≤ 60) :
    105 ≤ forfeitDay p ∧ forfeitDay p ≤ 150 := by simp only [forfeitDay]; omega

/-- Source: DL 27/2023 [anexo] art. 237 n.º 3 (vigor 1900-01-01) "até cinco dias úteis antes da
produção de efeitos da operação"; art. 237 n.º 2 "diste mais de seis meses". -/
def oiaMergerCutoffBd : Nat := 5

/-! ## 10. Dissolution and liquidation (arts. 247.º–254.º) -/

/-- Source: DL 27/2023 [anexo] art. 250 n.º 13 (vigor 1900-01-01) "a) 15 dias úteis, no caso de
OICVM; b) Um ano, nos restantes casos"; n.º 5 "nos cinco dias úteis subsequentes"; n.º 6 "acrescido
de até cinco dias úteis"; n.º 8 a) "No prazo de cinco dias úteis". Liquidation period in business
days (UCITS) or years (others). -/
inductive LiqPeriod | bd (n : Nat) | years (n : Nat)
  deriving DecidableEq, Repr
def liqPeriod (ucits : Bool) : LiqPeriod := if ucits then .bd 15 else .years 1
def finalValueBd : Nat := 5
def paymentExtraBd : Nat := 5
def accountsBd : Nat := 5

/-- Latest payment day (business days after determination of the final value), given the
redemption period `r` of the constitutive documents. -/
def latestPayment (r : Nat) : Nat := r + paymentExtraBd

theorem latestPayment_mono (r r' : Nat) (h : r ≤ r') : latestPayment r ≤ latestPayment r' := by
  simp only [latestPayment]; omega

/-- Source: DL 27/2023 [anexo] art. 247 g) (vigor 1900-01-01) "se, nos 30 dias subsequentes ao facto,
a CMVM declarar a impossibilidade de substituição"; art. 251 n.º 3 "no prazo de 10 dias úteis após
a dissolução"; art. 253 "com a antecedência mínima de 90 dias"; art. 254 n.º 4 a) "no prazo máximo
de 60 dias"; art. 254 n.º 5 "no prazo de 10 dias úteis". -/
def replaceDeclDays : Nat := 30
def judicialLiqBd : Nat := 10
def voluntaryDissolutionNotice : Nat := 90
def insolvencyReplaceDays : Nat := 60

/-- Revocation-driven judicial liquidation (247 g), 251 n.º 3): the CMVM must file within 30 days
+ 10 business days of the triggering fact; with business-day span `w` of 10 business days. -/
theorem judicial_chain (w : Nat) (hw : w ≤ 16) : replaceDeclDays + w ≤ 46 := by
  simp only [replaceDeclDays]; omega

/-! ## 11. Reporting, valuation, remuneration -/

/-- Months after period end. Source: DL 27/2023 [anexo] art. 92 n.º 2 (vigor 1900-01-01) "a) Quatro
meses, para o relatório e contas relativos ao exercício económico anual de OICVM; b) Cinco meses
[...] de OIA; c) Dois meses, para o relatório e contas relativos ao primeiro semestre." -/
def reportMonths : (annual : Bool) → (ucits : Bool) → Nat
  | true, true => 4
  | true, false => 5
  | false, _ => 2

/-- Month index (1–12) of the report deadline for a calendar-year fund. -/
def reportDueMonth (annual ucits : Bool) : Nat := (if annual then 12 else 6) + reportMonths annual ucits - (if annual then 12 else 0)

/-- For a calendar-year UCITS the half-year report (end of August) and the annual report (end of
April) never coincide; the AIF annual report is due one month later. -/
theorem report_calendar :
    reportDueMonth true true = 4 ∧ reportDueMonth true false = 5 ∧ reportDueMonth false true = 8 := by
  decide

/-- Maximum days between NAV calculations. Source: DL 27/2023 [anexo] art. 75 n.º 2 (vigor
1900-01-01) "a) Todos os dias úteis para os OICVM, salvo se a CMVM autorizar outra periodicidade até
ao limite de um mês; b) Mensalmente, para os OIA abertos; c) Trimestralmente, para OIA imobiliários
fechados; d) Semestralmente, para os demais OIA fechados" (in months, 0 = daily). -/
inductive FundType | ucits | oiaOpen | oiaRealEstateClosed | oiaClosedOther
  deriving DecidableEq, Repr
def navPeriodMonths : FundType → Nat
  | .ucits => 0
  | .oiaOpen => 1
  | .oiaRealEstateClosed => 3
  | .oiaClosedOther => 6

/-- Source: DL 27/2023 [anexo] art. 120 n.º 1 (vigor 1900-01-01) "pelo menos metade do montante da
componente variável da remuneração [...] consiste em unidades de participação" and n.º 5
"diferido durante um período adequado de, no mínimo, três anos [...] a) 40 % [...] b) 60 %, no
caso de uma componente variável da remuneração de montante particularmente elevado". -/
def deferredMin (high : Bool) : Nat := if high then 60000 else 40000
def instrumentMin : Nat := 50000
def deferralYears : Nat := 3

/-- Upfront share (non-deferred) of variable pay is at most 60 % (40 % if particularly high), and
the cash part of the whole variable pay at most 50 %. -/
theorem upfront_bounds (high : Bool) (deferred instr : Nat) (hd : deferredMin high ≤ deferred)
    (hi : instrumentMin ≤ instr) :
    100000 - deferred ≤ (if high then 40000 else 60000) ∧ 100000 - instr ≤ 50000 := by
  cases high <;> simp [deferredMin, instrumentMin] at * <;> omega

/-! ## 12. Other formally expressible deadlines -/

/-- Source: DL 27/2023 [anexo] (vigor 1900-01-01): art. 26 n.º 4 "antecedência mínima de 30 dias";
n.º 5 b) "no prazo de 15 dias"; n.ºs 6–7 "15 dias úteis"; art. 27 n.ºs 1 and 3 "15 dias úteis",
n.º 5 "até 10 dias úteis", n.º 6 "até 40 dias após"; art. 106 n.ºs 2–3 "30 dias" + "30 dias";
art. 107 n.º 1 "cinco dias úteis", n.º 4 c) "30 dias"; art. 172 n.º 2 "cinco anos"; art. 219 n.º 1
"24 meses"; art. 232 "quatro meses"; art. 145 n.º 3 "18 meses"; art. 156 n.º 4 "36 meses". -/
def renunciationNotice : Nat := 30
def substantialOppositionDays : Nat := 15
def nonSubstantialBd : Nat := 15
def participantsInfoBd : Nat := 10
def feeFreeRedemptionDays : Nat := 40
def boardChangeDays (extended : Bool) : Nat := if extended then 60 else 30
def provisionalSuspensionDays : Nat := 30
def recordYears : Nat := 5
def capitalConservationMonths : Nat := 24
def annualMeetingMonths : Nat := 4

/-- Art. 27: worst-case lag between the communication of a substantial change and the end of the
fee-free redemption window (business-day spans `w15`, `w10` in calendar days). -/
theorem change_window (w15 w10 : Nat) (h15 : w15 ≤ 25) (h10 : w10 ≤ 18) :
    w15 + w10 + feeFreeRedemptionDays ≤ 83 := by simp only [feeFreeRedemptionDays]; omega

/-! ## 13. Coimas (CVM art. 397.º-B, art. 388.º n.º 1) -/

inductive Sev | muitoGrave | grave | menosGrave
  deriving DecidableEq, Repr

/-- Source: DL 27/2023 [decreto] art. 5 = DL 486/1999 [anexo] art. 397-B (vigor 2023-05-29): n.º 1
(acts without authorisation), n.º 2 a)–h), n.º 3 a)–k), n.º 4 a)–k) "Constitui contraordenação muito
grave"; n.º 5 a)–e) "Constitui contraordenação grave". One constructor per alínea. -/
inductive Breach
  | n1_semAutorizacao
  | n2a_capitalFundosProprios | n2b_elegibilidade | n2c_limitesInvestimentoEndividamento
  | n2d_gestaoRiscos | n2e_avaliacao | n2f_autonomiaPatrimonial | n2g_guarda | n2h_reutilizacao
  | n3a_independencia | n3b_tratamentoEquitativo | n3c_pagamentos | n3d_deveresParticipantes
  | n3e_conflitosResolucao | n3f_conflitosDemais | n3g_execucao | n3h_ordens | n3i_custos
  | n3j_compartimentos | n3k_semAssembleia
  | n4a_falsasDeclaracoes | n4b_documentosConstitutivos | n4c_sanacao | n4d_subcontratacao
  | n4e_relatorioContas | n4f_alteracoesEstatutarias | n4g_fusaoSemAutorizacao
  | n4h_medidasCorretivas | n4i_orgaosSociais | n4j_qpComOposicao | n4k_qpSemNotificacao
  | n5a_denominacao | n5b_idioma | n5c_conservacao | n5d_publicidade | n5e_firmaObjeto
  deriving DecidableEq, Repr

def sev : Breach → Sev
  | .n5a_denominacao | .n5b_idioma | .n5c_conservacao | .n5d_publicidade | .n5e_firmaObjeto => .grave
  | _ => .muitoGrave

theorem no_menos_grave (b : Breach) : sev b ≠ .menosGrave := by
  cases b <;> decide

/-- Source: DL 486/1999 [anexo] art. 388 n.º 1 (vigor 2026-09-01) "a) Entre (euro) 25 000 e (euro)
5 000 000, quando sejam qualificadas como muito graves; b) Entre (euro) 12 500 e (euro) 2 500 000
[...] graves; c) Entre (euro) 5 000 e (euro) 1 000 000 [...] menos graves" (cents). -/
def coimaMin : Sev → Int
  | .muitoGrave => 2500000
  | .grave => 1250000
  | .menosGrave => 500000
def coimaMax : Sev → Int
  | .muitoGrave => 500000000
  | .grave => 250000000
  | .menosGrave => 100000000

/-- Every offence typified in CVM art. 397-B carries at least 12 500 €. (Residual RGA violations
under CVM art. 400 are not modelled here.) -/
theorem rga_min_coima (b : Breach) : coimaMin (sev b) ≥ 1250000 := by
  cases b <;> decide

/-- RGA provisions whose breach is classified by 397-B n.º 2 c) / a) / n.º 4 j)–k). -/
inductive RgaRule
  | anexoVI | art177 | art181 | art230 | art30 | art31 | art109notify | art110oppose
  deriving DecidableEq, Repr
def ruleBreach : RgaRule → Breach
  | .anexoVI | .art177 | .art181 | .art230 => .n2c_limitesInvestimentoEndividamento
  | .art30 | .art31 => .n2a_capitalFundosProprios
  | .art109notify => .n4k_qpSemNotificacao
  | .art110oppose => .n4j_qpComOposicao

theorem rga_breach_min_coima (r : RgaRule) :
    sev (ruleBreach r) = .muitoGrave ∧ coimaMin (sev (ruleBreach r)) = 2500000 := by
  cases r <;> decide

/-! ## 14. Entry into force and transitional deadlines (decreto arts. 7.º, 10.º) -/

/-- Source: DL 27/2023 [decreto] art. 10 n.º 1 (vigor 1900-01-01) "O presente decreto-lei entra em
vigor 30 dias após a sua publicação" (published in DR n.º 83/2023 of 2023-04-28). -/
def publication : Date := ⟨2023, 4, 28⟩
/-- Reading A: vigor on the 30th day counted from the day after publication. -/
def entryA : Date := publication.addDays 30
/-- Reading B: vigor on the day after that 30th day. -/
def entryB : Date := publication.addDays 31
/-- DRE consolidated vigor of CVM art. 397-B (added by decreto art. 5). -/
def dbVigor397B : Date := ⟨2023, 5, 29⟩

/-- Source: DL 27/2023 [decreto] art. 7 n.º 1 "prazo de 180 dias após a data da entrada em vigor",
n.ºs 6 and 8 "num prazo de 90 dias", n.ºs 10–11 "no prazo de um ano" (vigor 1900-01-01). -/
def adaptationDeadline (entry : Date) : Date := entry.addDays 180
def smallOptOutDeadline (entry : Date) : Date := entry.addDays 90

theorem entry_readings :
    entryA = ⟨2023, 5, 28⟩ ∧ entryB = ⟨2023, 5, 29⟩ ∧ entryB = dbVigor397B ∧
    adaptationDeadline entryB = ⟨2023, 11, 25⟩ ∧ smallOptOutDeadline entryB = ⟨2023, 8, 27⟩ ∧
    adaptationDeadline entryA = ⟨2023, 11, 24⟩ :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
   by decide +kernel⟩

end Law.Financeiro.GestaoAtivos
