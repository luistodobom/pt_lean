import Law.Common

/-!
# Código das Sociedades Comerciais — capital, reserves, distributions, loss of capital, majorities

## What is formalized (all `DL 262/1986 [anexo]`, text read from `data/dre.sqlite3`)
* Capital: art. 201.º (Lda capital = sum of quotas), 219.º n.º 3 (quota ≥ 1 €), 270.º-A n.º 1
  (single-member Lda), 276.º n.ºs 3, 5 (SA: nominal ≥ 1 cent, minimum capital "50 000"),
  277.º n.º 2 (SA: at most 70 % of cash contributions may be deferred), 384.º n.º 2 a)
  (one vote per group of shares, at least one vote per 1000 € of capital).
* Legal reserve: art. 295.º n.º 1 (≥ 1/20 of profits until the reserve is 1/5 of capital),
  218.º n.º 2 (Lda: the minimum is never below 2500 €), 296.º (uses of the legal reserve).
* Distributions: art. 32.º n.º 1 (net-equity test before and after), 33.º n.ºs 1–2 (profits needed
  for losses / legal reserves; unamortized set-up and R&D expenses), 294.º n.º 1 (SA: half of the
  distributable profit must be paid unless 3/4 of the capital votes otherwise), 317.º n.ºs 2, 4 and
  220.º n.º 2 (own shares / quotas: 10 % cap; "dobro" cover), 349.º n.º 1 (bond issue: autonomy
  ratio ≥ 35 % after the issue).
* Loss of half the capital: art. 35.º n.ºs 1–3, together with art. 95.º n.º 1 (capital reduction:
  net worth must exceed the new capital by ≥ 20 %).
* Majorities: Lda art. 250.º n.ºs 1–3 (one vote per cent; double votes for ≤ 20 % of capital;
  simple majority of votes cast), 265.º n.ºs 1, 3 (3/4 of the votes corresponding to the capital for
  amendments, mergers, divisions, transformations), 248.º n.º 1 (SA rules apply subsidiarily);
  SA art. 383.º n.ºs 1–4 (quorum: 1/3 of capital on first call for qualified matters, none on second
  call; second date > 15 days later), 386.º n.ºs 1, 3, 4 (majority of votes cast; 2/3 for qualified
  matters; simple majority on second call if ≥ 1/2 of capital present).
* Pre-emption in cash capital increases: art. 266.º n.º 2 (Lda) = 458.º n.º 2 (SA), two-member
  version of the "proporcional + rateio" allocation.
* Deadlines: art. 230.º n.º 4 (60 days for consent to a quota assignment), 240.º n.ºs 3–4 (90 + 30
  days for exit), 294.º n.º 2 (dividend due after 30 days, extendable by ≤ 60), 383.º n.º 4.

Units: cents (`Int`/`Nat`); votes and shares are natural numbers.

## FINDINGS
* `art35b_conflicts_art95_A`, `art35b_conflicts_art95_B`, `art35b_conflicts_art95_minCapital`:
  art. 35.º n.º 3 b) lets the meeting reduce the capital "para montante não inferior ao capital
  próprio", but art. 95.º n.º 1 forbids any reduction unless net worth exceeds the new capital by
  ≥ 20 %. Under either reading of "exceder em, pelo menos, 20 %" the two conditions are jointly
  satisfiable only when the new capital is ≤ 0 — i.e. never for a company respecting any minimum
  capital (Lda ≥ 1 €, SA ≥ 50 000). The option listed by 35.º n.º 3 b) is, read literally, always
  unlawful under 95.º n.º 1 (35.º refers to 96.º n.º 1, not to 95.º). Assumes the reduction leaves
  net worth unchanged (nominal reduction), so the same `CP` enters both conditions.
* `art95_B_implies_A`, `art95_readings_differ`: the "20 % of the new capital" reading (CP ≥ 1,2·C')
  is strictly weaker than the "20 % of net worth" reading (CP ≥ 1,25·C').
* `art95_reduction_cures_art35`: any positive reduction lawful under 95.º n.º 1 takes the company
  out of the art. 35.º zone.
* `cure_by_capital_increase`, `cure_by_contribution`, `capital_increase_costs_double`: to leave
  the art. 35.º zone (CP ≤ C/2), a cash capital increase must exceed `C − 2·CP`, while a
  contribution that does not increase capital (35.º n.º 3 c) need only exceed `C/2 − CP`: the
  capital-increase route costs exactly twice as much (subscription at par assumed).
* `art35_n2_implies_lossReading`, `lossReading_not_n2`: the n.º 2 definition (CP ≤ C/2) implies the
  literal n.º 1 reading "accumulated losses ≥ half the capital", but not conversely — reserves act as
  a buffer under n.º 2.
* `art35_blocks_distribution`, `art32_lock_without_art35`: in the art. 35.º zone no distribution is
  possible under art. 32.º; the converse fails (there is a band C/2 < CP < C + reserves where
  distributions are barred but there is no duty to convene).
* `reserve_step_le_target`, `reserve_run_le_target`, `reserve_run_mono`, `reserve_run_const`,
  `reserve_converges`: the art. 295.º process (allocate ⌈P/20⌉ capped by the gap) never exceeds the
  target, is non-decreasing, and with constant profit `P > 0` reaches the target after
  ⌈gap / ⌈P/20⌉⌉ years; `reserve_step_legal`: while not full the whole 1/20 is allocated.
  `readingB_overshoot`, `readingB_overshoot_bound`: the "allocate 1/20 while below target" reading
  overshoots, but (for P > 0) by less than one annual allocation.
* `lda_target_floor`, `lda_target_ratio`: by art. 218.º n.º 2 the Lda reserve target is 2500 € for
  every capital ≤ 12 500 €; for a minimum-capital Lda (1 € per sole quota) the reserve target is
  2500 × the capital.
* `lda_double_vote_blocks`, `lda_block_iff`, `lda_amend_needs_70pct`, `lda_80pct_cannot_amend`:
  with art. 250.º n.º 2 double votes, a member holding just over 1/7 (≈ 14,3 %) of the capital can
  block every amendment under 265.º, and an amendment needs at least 70 % of the capital (80 % of
  the capital without double votes cannot amend alone when the remaining 20 % carries double votes).
* `lda265_implies_sa386`, `lda265_implies_quorum383`: the Lda 3/4-of-capital rule implies the SA
  2/3-of-votes-cast rule and makes the 383.º n.º 2 quorum (applicable via 248.º n.º 1) redundant.
* `sa_no_votes_can_help`, `sa_no_votes_help_only_crossing`: on second call (386.º n.ºs 3–4) adding
  votes *against* a qualified resolution can make it pass (crossing the 50 % attendance threshold
  replaces 2/3 by simple majority); it can happen only by crossing that threshold.
  `sa_first_call_no_votes_never_help`, `sa_approve_mono_yes`: on first call, with attendance fixed,
  extra "no" votes never help; extra "yes" voters never hurt on either call. But on first call new
  attendees voting "no" CAN help by completing the 1/3 quorum (`sa_first_call_no_votes_can_help_quorum`).
* `sa_amend_tiny`: an SA amendment can pass on second call with a single share voting (no quorum,
  abstentions not counted), whereas an Lda amendment needs ≥ 70 % of capital.
* `art294_waiver_harder_than_amend`, `art294_bypass`: under single votes, waiving the mandatory
  half-dividend by 3/4 of the capital (294.º n.º 1) always also satisfies the 2/3 amendment rule,
  while there are meetings that can amend the articles (inserting the "diferente cláusula
  contratual" 294.º allows) but cannot waive under 294.º — the 3/4 protection can be bypassed.
* `sa_min_votes_euros`: with capital ≥ 50 000 € and the 384.º n.º 2 a) grouping limit, an SA always
  has ≥ 50 votes; under the cents reading of the garbled 276.º n.º 5 ("50 000" without unit) the bound
  would only be 1 vote (`sa_min_votes_cents`).
* `sa_min_paid_in`: an SA with minimum capital has at least 15 000 € paid in at constitution
  (277.º n.º 2), against 0 € for an Lda (202.º n.º 4 allows deferral of the whole cash contribution).
* `own_shares_margin`: the "dobro" requirement of 317.º n.º 4 / 220.º n.º 2 leaves the art. 32.º test
  satisfied after paying for own shares with margin at least the price.
* `bond_issue_max`, `bond_issue_mono`: 349.º n.º 1 caps a cash-raising bond issue at
  `CP/0,35 − AL`, monotone in equity and antitone in assets.
* `preempt_le_request`, `preempt_le_issue`, `preempt_small_request_full`, `preempt_ge_base`:
  the 266.º/458.º allocation never gives more than requested nor more than issued, guarantees the
  pro-rata base, and fully satisfies anyone asking at most their pro-rata share.

## Left out
* Accounting content of "capital próprio" (fair-value increments, equity method, 32.º n.ºs 2–3) —
  CP is a parameter. The art. 295.º n.º 2 assimilated reserves (share premiums etc.) and n.º 4.
* Multi-round rateios with more than two members; categories of shares (458.º n.º 4); limitation of
  pre-emption (460.º).
* Vote prohibitions for conflicts of interest (384.º n.º 6), vote caps (384.º n.º 2 b), and their
  effect under 386.º n.º 5; month-based convocation periods (377.º n.º 4 "um mês").
* Liability and procedure (31.º, 34.º), registration formalities, transfer consent procedure details
  beyond the 60-day deadline.
-/

namespace Law.Societario.CSC

/-! ## 1. Capital (arts. 201, 219, 270-A, 276, 277, 384) -/

/-- Source: DL 262/1986 [anexo] art. 219 n.º 3 (vigor 2011-04-06): no quota below 1 € (100 cents). -/
def minQuota : Int := 100

/-- Source: DL 262/1986 [anexo] art. 201 (vigor 2011-04-06): capital = sum of the quotas. -/
def ldaCapital : List Int → Int
  | [] => 0
  | q :: qs => q + ldaCapital qs

/-- Source: DL 262/1986 [anexo] art. 219 n.º 3 (vigor 2011-04-06) and art. 270-A n.º 1 (vigor 2006-06-30). -/
def ldaValid (qs : List Int) : Prop := qs ≠ [] ∧ ∀ q ∈ qs, minQuota ≤ q

theorem lda_capital_ge_members (qs : List Int) (h : ∀ q ∈ qs, minQuota ≤ q) :
    100 * (qs.length : Int) ≤ ldaCapital qs := by
  induction qs with
  | nil => simp [ldaCapital]
  | cons q qs ih =>
    have hq := h q (by simp)
    have := ih (fun x hx => h x (by simp [hx]))
    simp only [ldaCapital, List.length_cons, minQuota] at *
    push_cast; omega

/-- Minimum Lda capital is 1 € (single-member Lda with a 1 € quota is valid). -/
theorem lda_min_capital (qs : List Int) (h : ldaValid qs) : 100 ≤ ldaCapital qs := by
  have := lda_capital_ge_members qs h.2
  have : 1 ≤ qs.length := by
    cases qs with
    | nil => exact absurd rfl h.1
    | cons _ _ => simp
  omega

example : ldaValid [100] := by
  refine ⟨by simp, ?_⟩; intro q hq; simp at hq; subst hq; decide

/-- Source: DL 262/1986 [anexo] art. 276 n.º 5 (vigor 2010-05-24): "O montante mínimo do capital
social é de 50 000" — the unit is missing in the DB text. Reading E: euros (5 000 000 cents). -/
def saMinCapitalE : Int := 5000000
/-- Reading C of the same garbled text: 50 000 cents. -/
def saMinCapitalC : Int := 50000

/-- Source: DL 262/1986 [anexo] art. 276 n.º 3 (vigor 2010-05-24): nominal (or issue) value ≥ 1 cent. -/
def saMinNominal : Int := 1

/-- Source: DL 262/1986 [anexo] art. 277 n.º 2 (vigor 2010-05-24): at most 70 % of cash contributions deferred. -/
def saDeferralOk (nominal paid : Int) : Prop := 0 ≤ paid ∧ paid ≤ nominal ∧ 100 * (nominal - paid) ≤ 70 * nominal

theorem sa_min_paid_in (C paid : Int) (hC : saMinCapitalE ≤ C) (h : saDeferralOk C paid) :
    1500000 ≤ paid := by
  unfold saDeferralOk saMinCapitalE at *; omega

theorem sa_paid_ge_30pct (C paid : Int) (h : saDeferralOk C paid) : 30 * C ≤ 100 * paid := by
  unfold saDeferralOk at h; omega

/-- Source: DL 262/1986 [anexo] art. 384 n.º 2 a) (vigor 2010-05-24): one vote per group of `g`
shares, with at least one vote per 1000 € (100 000 cents) of capital; `v` = nominal per share. -/
def groupingOk (g v : Nat) : Prop := 0 < g ∧ g * v ≤ 100000

/-- With `k` voting groups of `g` shares of nominal `v`, capital ≤ 100 000 · votes. -/
theorem votes_cover_capital (k g v : Nat) (h : groupingOk g v) : k * (g * v) ≤ k * 100000 :=
  Nat.mul_le_mul_left k h.2

theorem sa_min_votes_euros (k g v : Nat) (h : groupingOk g v)
    (hC : 5000000 ≤ k * (g * v)) : 50 ≤ k := by
  have := votes_cover_capital k g v h; omega

theorem sa_min_votes_cents (k g v : Nat) (h : groupingOk g v)
    (hC : 50000 ≤ k * (g * v)) : 1 ≤ k := by
  have := votes_cover_capital k g v h; omega

/-- The cents reading allows a one-vote SA (500 € capital in one group). -/
example : groupingOk 50000 1 ∧ 50000 ≤ 1 * (50000 * 1) := by unfold groupingOk; decide

/-! ## 2. Legal reserve (arts. 295, 218, 296) -/

/-- Annual minimum allocation: 1/20 of the profit, rounded up so it is "não inferior".
Source: DL 262/1986 [anexo] art. 295 n.º 1 (vigor 2015-06-07). -/
def twentieth (P : Nat) : Nat := (P + 19) / 20

/-- SA reserve target: one fifth of the capital (rounded up).
Source: DL 262/1986 [anexo] art. 295 n.º 1 (vigor 2015-06-07). -/
def saTarget (C : Nat) : Nat := (C + 4) / 5

/-- Lda reserve target: the 295.º target, but never below 2500 € (250 000 cents).
Source: DL 262/1986 [anexo] art. 218 n.º 2 (vigor 1998-11-11). -/
def ldaTarget (C : Nat) : Nat := max (saTarget C) 250000

/-- Reading A of 295.º n.º 1: allocate 1/20 "até que" the target is reached — never past it. -/
def reserveStep (T P r : Nat) : Nat := r + min (T - r) (twentieth P)

/-- Reading B: allocate the full 1/20 as long as the reserve is below the target. -/
def reserveStepB (T P r : Nat) : Nat := if r < T then r + twentieth P else r

def reserveRun (T : Nat) : Nat → List Nat → Nat
  | r, [] => r
  | r, P :: ps => reserveRun T (reserveStep T P r) ps

theorem reserve_step_le_target (T P r : Nat) (h : r ≤ T) : reserveStep T P r ≤ T := by
  unfold reserveStep; omega

theorem reserve_step_ge (T P r : Nat) : r ≤ reserveStep T P r := by
  unfold reserveStep; omega

/-- While the target is not reached, the whole (rounded-up) 1/20 is allocated: 20 × allocation ≥ P. -/
theorem reserve_step_legal (T P r : Nat) (h : reserveStep T P r < T) :
    P ≤ 20 * (reserveStep T P r - r) := by
  unfold reserveStep twentieth at *; omega

theorem reserve_run_le_target (T r : Nat) (ps : List Nat) (h : r ≤ T) : reserveRun T r ps ≤ T := by
  induction ps generalizing r with
  | nil => simpa [reserveRun]
  | cons P ps ih => exact ih _ (reserve_step_le_target T P r h)

theorem reserve_run_ge (T r : Nat) (ps : List Nat) : r ≤ reserveRun T r ps := by
  induction ps generalizing r with
  | nil => simp [reserveRun]
  | cons P ps ih => exact Nat.le_trans (reserve_step_ge T P r) (ih _)

theorem reserve_step_mono (T P r s : Nat) (h : r ≤ s) : reserveStep T P r ≤ reserveStep T P s := by
  unfold reserveStep; omega

/-- A larger starting reserve never ends lower. -/
theorem reserve_run_mono (T r s : Nat) (ps : List Nat) (h : r ≤ s) :
    reserveRun T r ps ≤ reserveRun T s ps := by
  induction ps generalizing r s with
  | nil => simpa [reserveRun]
  | cons P ps ih => exact ih _ _ (reserve_step_mono T P r s h)

/-- Closed form with constant profit. -/
theorem reserve_run_const (T P r n : Nat) (h : r ≤ T) :
    reserveRun T r (List.replicate n P) = min T (r + n * twentieth P) := by
  induction n generalizing r with
  | zero => simp [reserveRun]; omega
  | succ n ih =>
    rw [List.replicate_succ, reserveRun, ih _ (reserve_step_le_target T P r h)]
    unfold reserveStep
    rw [Nat.succ_mul]; omega

theorem reserve_converges (T P r n : Nat) (h : r ≤ T) (hn : T - r ≤ n * twentieth P) :
    reserveRun T r (List.replicate n P) = T := by
  rw [reserve_run_const T P r n h]; omega

/-- Reading B overshoots… -/
theorem readingB_overshoot : reserveStepB 100 1000 90 = 140 := by decide

/-- …but by less than one annual allocation, and agrees with reading A when the gap is large. -/
theorem readingB_overshoot_bound (T P r : Nat) (h : r ≤ T) :
    (0 < P → reserveStepB T P r < T + twentieth P) ∧
    (twentieth P ≤ T - r → reserveStepB T P r = reserveStep T P r) := by
  unfold reserveStepB reserveStep twentieth; constructor <;> split <;> omega

theorem lda_target_ge_sa (C : Nat) : saTarget C ≤ ldaTarget C := by
  unfold ldaTarget; omega

theorem lda_target_floor (C : Nat) (h : C ≤ 1250000) : ldaTarget C = 250000 := by
  unfold ldaTarget saTarget; omega

theorem lda_target_above (C : Nat) (h : 1250000 ≤ C) : ldaTarget C = saTarget C := by
  unfold ldaTarget saTarget; omega

/-- Minimum-capital Lda (1 € = 100 cents): reserve target is 2500 × the capital. -/
theorem lda_target_ratio : ldaTarget 100 = 2500 * 100 := by decide

/-- Source: DL 262/1986 [anexo] art. 296 (vigor 1900-01-01): the legal reserve covers only the part of
the loss not covered by other reserves (a) / by profit and other reserves (b). -/
def legalReserveUse (loss otherRes profit legal : Nat) : Nat := min legal (loss - profit - otherRes)

theorem legalReserveUse_le (loss o p l : Nat) : legalReserveUse loss o p l ≤ l ∧
    legalReserveUse loss o p l + p + o ≤ max loss (p + o) := by
  unfold legalReserveUse; omega

/-- After using the reserve, the 295.º process refills it ("reintegração") back to the target. -/
theorem reserve_reintegration (T P r u n : Nat) (h : r ≤ T) (hn : T - (r - u) ≤ n * twentieth P) :
    reserveRun T (r - u) (List.replicate n P) = T :=
  reserve_converges T P (r - u) n (by omega) hn

/-! ## 3. Distributions (arts. 32, 33, 294, 317, 220, 349) -/

/-- Source: DL 262/1986 [anexo] art. 32 n.º 1 (vigor 2015-06-07): a distribution `d` is barred if net
equity `CP` is below capital + non-distributable reserves `R`, or would become so. -/
def art32Allowed (CP C R d : Int) : Prop := ¬ (CP < C + R) ∧ ¬ (CP - d < C + R)

theorem art32_iff (CP C R d : Int) (hd : 0 ≤ d) : art32Allowed CP C R d ↔ d ≤ CP - C - R := by
  unfold art32Allowed; omega

/-- Source: DL 262/1986 [anexo] art. 33 n.ºs 1–2 (vigor 1900-01-01): distributable profit of the year:
profit `P` minus carried losses `L` and the reserve allocation `a`; nil if unamortized set-up/R&D
expenses `D` exceed free reserves + retained earnings `F`. -/
def art33Profit (P L a D F : Int) : Int :=
  if 0 < D ∧ F < D then 0 else max 0 (P - L - a)

/-- Distributable profit "nos termos desta lei" = art. 33 profit capped by the art. 32 margin. -/
def distributableProfit (CP C R P L a D F : Int) : Int := max 0 (min (art33Profit P L a D F) (CP - C - R))

/-- Source: DL 262/1986 [anexo] art. 294 n.º 1 (vigor 2006-06-30): half of the distributable profit
(rounded up, so "metade" is reached). -/
def mandatoryDividend (dp : Int) : Int := (dp + 1) / 2

theorem mandatory_dividend_respects_art32 (CP C R P L a D F : Int) :
    art32Allowed CP C R (mandatoryDividend (distributableProfit CP C R P L a D F)) ∨ CP < C + R := by
  unfold art32Allowed mandatoryDividend distributableProfit; omega

theorem mandatory_dividend_half (dp : Int) (h : 0 ≤ dp) :
    dp ≤ 2 * mandatoryDividend dp ∧ mandatoryDividend dp ≤ dp := by
  unfold mandatoryDividend; omega

/-- Source: DL 262/1986 [anexo] art. 317 n.º 2 (vigor 1987-07-13): own shares ≤ 10 % of capital. -/
def ownSharesCapOk (own C : Int) : Prop := 10 * own ≤ C

/-- Source: DL 262/1986 [anexo] art. 317 n.º 4 (vigor 1987-07-13) and art. 220 n.º 2 (vigor
1987-07-13): distributable assets (free reserves) at least twice the price. -/
def doubleCover (dist price : Int) : Prop := 2 * price ≤ dist

theorem own_shares_margin (CP C R price : Int) (hp : 0 ≤ price) (h : doubleCover (CP - C - R) price) :
    art32Allowed CP C R price ∧ art32Allowed (CP - price) C R price := by
  unfold doubleCover art32Allowed at *; omega

/-- Source: DL 262/1986 [anexo] art. 349 n.º 1 (vigor 2015-03-02): CP/AL × 100 ≥ 35 after the issue;
a cash-raising issue `B` increases assets by `B`. -/
def bondOk (CP AL B : Int) : Prop := 35 * (AL + B) ≤ 100 * CP

theorem bond_issue_max (CP AL B : Int) : bondOk CP AL B ↔ 35 * B ≤ 100 * CP - 35 * AL := by
  unfold bondOk; omega

theorem bond_issue_mono (CP CP' AL AL' B B' : Int) (h1 : CP ≤ CP') (h2 : AL' ≤ AL) (h3 : B' ≤ B)
    (h : bondOk CP AL B) : bondOk CP' AL' B' := by
  unfold bondOk at *; omega

/-! ## 4. Loss of half the capital (art. 35) and capital reduction (art. 95) -/

/-- Source: DL 262/1986 [anexo] art. 35 n.º 2 (vigor 2024-01-04): half the capital is lost when net
equity is ≤ half the share capital. -/
def lostHalf (CP C : Int) : Prop := 2 * CP ≤ C

/-- Literal n.º 1 reading: accumulated losses `Lo` amount to half the capital (`CP = C + R − Lo`). -/
def lossReading (Lo C : Int) : Prop := C ≤ 2 * Lo

theorem art35_n2_implies_lossReading (C R Lo : Int) (hR : 0 ≤ R) (h : lostHalf (C + R - Lo) C) :
    lossReading Lo C := by
  unfold lostHalf lossReading at *; omega

theorem lossReading_not_n2 : lossReading 50 100 ∧ ¬ lostHalf (100 + 30 - 50) 100 := by
  unfold lossReading lostHalf; omega

theorem lostHalf_anti_CP (CP CP' C : Int) (h : CP' ≤ CP) : lostHalf CP C → lostHalf CP' C := by
  unfold lostHalf; omega

/-- Cash capital increase `x` raises both CP and C (subscription at par: no share premium; with a
premium the capital-increase route is cheaper than modelled). -/
theorem cure_by_capital_increase (CP C x : Int) : ¬ lostHalf (CP + x) (C + x) ↔ C - 2 * CP < x := by
  unfold lostHalf; omega

/-- Contribution not increasing capital (35.º n.º 3 c) raises CP only. -/
theorem cure_by_contribution (CP C x : Int) : ¬ lostHalf (CP + x) C ↔ C - 2 * CP < 2 * x := by
  unfold lostHalf; omega

/-- Exactly double: `x` cures by contribution iff `2x` cures by capital increase. -/
theorem capital_increase_costs_double (CP C x : Int) :
    ¬ lostHalf (CP + x) C ↔ ¬ lostHalf (CP + 2 * x) (C + 2 * x) := by
  unfold lostHalf; omega

theorem art35_blocks_distribution (CP C R d : Int) (hC : 0 < C) (hR : 0 ≤ R) (h : lostHalf CP C) :
    ¬ art32Allowed CP C R d := by
  unfold lostHalf art32Allowed at *; omega

theorem art32_lock_without_art35 : ¬ lostHalf 60 100 ∧ ∀ d, ¬ art32Allowed 60 100 0 d := by
  unfold lostHalf art32Allowed; constructor <;> omega

/-- Source: DL 262/1986 [anexo] art. 95 n.º 1 (vigor 2024-01-04), reading A: net worth ≥ 120 % of
the new capital `C'` ("exceder … em 20 %" of the new capital). -/
def art95A (CP C' : Int) : Prop := 120 * C' ≤ 100 * CP
/-- Reading B: the excess `CP − C'` is at least 20 % of net worth. -/
def art95B (CP C' : Int) : Prop := 5 * (CP - C') ≥ CP

/-- Source: DL 262/1986 [anexo] art. 35 n.º 3 b) (vigor 2024-01-04): reduce to a capital "não
inferior ao capital próprio". -/
def art35b (CP C' : Int) : Prop := CP ≤ C'

/-! Modelling choice (disclosed): in `art95A`/`art95B` the "situação líquida" after the reduction is
the same `CP` as in `art35b` — a nominal reduction to cover losses moves amounts between capital and
losses but does not change net worth. A reduction that returns assets to members would only lower it. -/

theorem art35b_conflicts_art95_A (CP C' : Int) (h1 : art35b CP C') (h2 : art95A CP C') : C' ≤ 0 := by
  unfold art35b art95A at *; omega

theorem art35b_conflicts_art95_B (CP C' : Int) (h1 : art35b CP C') (h2 : art95B CP C') : C' ≤ 0 := by
  unfold art35b art95B at *; omega

theorem art35b_conflicts_art95_minCapital (CP C' : Int) (hmin : minQuota ≤ C') :
    ¬ (art35b CP C' ∧ (art95A CP C' ∨ art95B CP C')) := by
  unfold minQuota at hmin; unfold art35b art95A art95B; omega

theorem art95_B_implies_A (CP C' : Int) (h0 : 0 ≤ C') (h : art95B CP C') : art95A CP C' := by
  unfold art95A art95B at *; omega

theorem art95_readings_differ : art95A 120 100 ∧ ¬ art95B 120 100 := by
  unfold art95A art95B; omega

theorem art95_reduction_cures_art35 (CP C' : Int) (h0 : 0 < C') (h : art95A CP C') : ¬ lostHalf CP C' := by
  unfold art95A lostHalf at *; omega

/-! ## 5. Majorities and quorum -/

/-- Lda votes (art. 250 n.ºs 1–2): one vote per cent; `X` = capital of the quotas with double votes.
Source: DL 262/1986 [anexo] art. 250 n.º 2 (vigor 1998-11-11): X ≤ 20 % of capital. -/
def doubleOk (C X : Int) : Prop := 0 ≤ X ∧ 5 * X ≤ C

/-- Total votes "correspondentes ao capital social". -/
def ldaTotalVotes (C X : Int) : Int := C + X

/-- Source: DL 262/1986 [anexo] art. 265 n.º 1 (vigor 2007-11-05): ≥ 3/4 of the votes of the capital. -/
def lda265 (yes total : Int) : Prop := 3 * total ≤ 4 * yes

/-- Source: DL 262/1986 [anexo] art. 250 n.º 3 (vigor 1998-11-11): majority of votes cast, abstentions excluded. -/
def simpleMaj (yes no : Int) : Prop := no < yes

/-- A member with double-vote quota `x` (all other votes in favour) blocks an amendment. -/
theorem lda_block_iff (C X x : Int) :
    ¬ lda265 (ldaTotalVotes C X - 2 * x) (ldaTotalVotes C X) ↔ C + X < 8 * x := by
  unfold lda265 ldaTotalVotes; omega

theorem lda_double_vote_blocks (C x : Int) (hx : 7 * x > C) :
    ¬ lda265 (ldaTotalVotes C x - 2 * x) (ldaTotalVotes C x) := by
  unfold lda265 ldaTotalVotes; omega

/-- Without double votes the blocking share is > 1/4. -/
theorem lda_block_single (C x : Int) : ¬ lda265 (C - x) C ↔ C < 4 * x := by
  unfold lda265; omega

/-- A coalition of capital `y`, of which `z` carries double votes, needs y ≥ 70 % of capital. -/
theorem lda_amend_needs_70pct (C X y z : Int) (hX : doubleOk C X) (hz : 0 ≤ z ∧ z ≤ X)
    (h : lda265 (y + z) (ldaTotalVotes C X)) : 7 * C ≤ 10 * y := by
  unfold doubleOk lda265 ldaTotalVotes at *; omega

theorem lda_70pct_tight : doubleOk 100 20 ∧ lda265 (70 + 20) (ldaTotalVotes 100 20) := by
  unfold doubleOk lda265 ldaTotalVotes; omega

/-- Only when the other 20 % carries double votes (X = 20): with X = 0, 80 % of the capital can amend
(`lda_block_single`). -/
theorem lda_80pct_cannot_amend : ¬ lda265 80 (ldaTotalVotes 100 20) := by
  unfold lda265 ldaTotalVotes; omega

/-- SA qualified quorum, first call. Source: DL 262/1986 [anexo] art. 383 n.º 2 (vigor 1900-01-01). -/
def quorum383 (present C : Int) : Prop := C ≤ 3 * present

/-- Two-thirds of votes cast. Source: DL 262/1986 [anexo] art. 386 n.º 3 (vigor 1900-01-01). -/
def twoThirds (yes no : Int) : Prop := 0 < yes ∧ 2 * (yes + no) ≤ 3 * yes

/-- Qualified resolution in an SA (one vote per share, `present` shares, `yes`/`no` cast).
Source: DL 262/1986 [anexo] art. 383 n.ºs 2–3, art. 386 n.ºs 3–4 (vigor 1900-01-01). -/
def saQualified (second : Bool) (C present yes no : Int) : Prop :=
  if second then (if C ≤ 2 * present then simpleMaj yes no else twoThirds yes no)
  else quorum383 present C ∧ twoThirds yes no

instance (s : Bool) (C p y n : Int) : Decidable (saQualified s C p y n) := by
  unfold saQualified simpleMaj twoThirds quorum383; cases s <;> simp <;> infer_instance

theorem lda265_implies_sa386 (yes no total : Int) (hy : 0 ≤ yes) (ht : 0 < total)
    (hcast : yes + no ≤ total) (h : lda265 yes total) : twoThirds yes no := by
  unfold lda265 twoThirds at *; omega

/-- With present capital `p` (of which `z` double-vote), yes ≤ p + z: the 3/4 rule forces quorum. -/
theorem lda265_implies_quorum383 (C X p z yes : Int) (hX : doubleOk C X) (hz : 0 ≤ z ∧ z ≤ X)
    (hy : yes ≤ p + z) (h : lda265 yes (ldaTotalVotes C X)) : quorum383 p C := by
  unfold doubleOk lda265 ldaTotalVotes quorum383 at *; omega

/-- Adding 1 % of attendance, all voting NO, turns a rejected resolution into an approved one. -/
theorem sa_no_votes_can_help :
    ¬ saQualified true 100 49 30 19 ∧ saQualified true 100 50 30 20 := by decide

theorem sa_no_votes_help_only_crossing (C p y n k : Int) (hk : 0 ≤ k)
    (hfail : ¬ saQualified true C p y n) (hpass : saQualified true C (p + k) y (n + k)) :
    2 * p < C ∧ C ≤ 2 * (p + k) := by
  unfold saQualified simpleMaj twoThirds at *; simp at *; split at hfail <;> split at hpass <;> omega

/-- Attendance fixed: members already present switching from abstention to NO never helps on first
call. (Adding *new* attendees voting NO can help, by completing the quorum — see
`sa_first_call_no_votes_can_help_quorum`.) -/
theorem sa_first_call_no_votes_never_help (C p y n k : Int) (hk : 0 ≤ k)
    (h : saQualified false C (p + k) y (n + k)) : saQualified false C (p + k) y n := by
  unfold saQualified quorum383 twoThirds at *; simp at *; omega

/-- Counterpart of `sa_no_votes_can_help` on FIRST call: 4 % more attendance, all voting NO, completes
the 383.º n.º 2 quorum (1/3) and the resolution passes (30 yes vs 4 no is still ≥ 2/3). -/
theorem sa_first_call_no_votes_can_help_quorum :
    ¬ saQualified false 100 30 30 0 ∧ saQualified false 100 34 30 4 := by decide

theorem sa_approve_mono_yes (s : Bool) (C p y n k : Int) (hk : 0 ≤ k)
    (h : saQualified s C p y n) : saQualified s C (p + k) (y + k) n := by
  unfold saQualified quorum383 twoThirds simpleMaj at *
  cases s <;> simp at * <;> (try split at h) <;> (try split) <;> omega

theorem sa_amend_tiny (C : Int) : saQualified true C 1 1 0 := by
  unfold saQualified twoThirds simpleMaj; simp

/-- 294.º n.º 1 waiver: 3/4 of the votes corresponding to the capital (single votes). -/
def art294Waiver (C yes : Int) : Prop := lda265 yes C

theorem art294_waiver_harder_than_amend (C p yes no : Int) (hC : 0 < C) (hy : 0 ≤ yes) (hn : 0 ≤ no)
    (hp : yes + no ≤ p) (hpC : p ≤ C) (h : art294Waiver C yes) : saQualified false C p yes no := by
  unfold art294Waiver lda265 saQualified quorum383 twoThirds at *; simp; omega

theorem art294_bypass : saQualified false 100 40 30 10 ∧ ¬ art294Waiver 100 30 := by
  unfold art294Waiver lda265; decide

/-! ## 6. Pre-emption in cash capital increases (arts. 266 n.º 2, 458 n.º 2), two members -/

/-- Pro-rata base, then one rateio of the remainder in proportion to excess requests.
Source: DL 262/1986 [anexo] art. 266 n.º 2 (vigor 2006-06-30); art. 458 n.º 2 (vigor 1900-01-01). -/
def preempt (A s1 s2 r1 r2 : Nat) : Nat × Nat :=
  let b1 := min r1 (A * s1 / (s1 + s2))
  let b2 := min r2 (A * s2 / (s1 + s2))
  let L := A - b1 - b2
  let e1 := r1 - b1
  let e2 := r2 - b2
  if e1 + e2 ≤ L then (r1, r2) else (b1 + L * e1 / (e1 + e2), b2 + L * e2 / (e1 + e2))

theorem add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with h | h
  · simp [h]
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    have := Nat.div_mul_le_self a c
    have := Nat.div_mul_le_self b c
    omega

theorem prorata_sum_le (A s1 s2 : Nat) : A * s1 / (s1 + s2) + A * s2 / (s1 + s2) ≤ A := by
  rcases Nat.eq_zero_or_pos (s1 + s2) with h | h
  · simp [h]
  · calc A * s1 / (s1 + s2) + A * s2 / (s1 + s2) ≤ (A * s1 + A * s2) / (s1 + s2) :=
          add_div_le _ _ _
      _ = A := by rw [← Nat.mul_add, Nat.mul_div_cancel _ h]

theorem share_le (L e E : Nat) (h : L < E) : L * e / E ≤ e := by
  apply Nat.div_le_of_le_mul
  calc L * e ≤ E * e := Nat.mul_le_mul_right _ (Nat.le_of_lt h)
    _ = E * e := rfl

theorem preempt_le_request (A s1 s2 r1 r2 : Nat) :
    (preempt A s1 s2 r1 r2).1 ≤ r1 ∧ (preempt A s1 s2 r1 r2).2 ≤ r2 := by
  unfold preempt
  simp only
  split
  · omega
  · rename_i h
    constructor
    · have := share_le (A - min r1 (A * s1 / (s1 + s2)) - min r2 (A * s2 / (s1 + s2)))
        (r1 - min r1 (A * s1 / (s1 + s2)))
        ((r1 - min r1 (A * s1 / (s1 + s2))) + (r2 - min r2 (A * s2 / (s1 + s2)))) (by omega)
      omega
    · have := share_le (A - min r1 (A * s1 / (s1 + s2)) - min r2 (A * s2 / (s1 + s2)))
        (r2 - min r2 (A * s2 / (s1 + s2)))
        ((r1 - min r1 (A * s1 / (s1 + s2))) + (r2 - min r2 (A * s2 / (s1 + s2)))) (by omega)
      omega

theorem preempt_le_issue (A s1 s2 r1 r2 : Nat) :
    (preempt A s1 s2 r1 r2).1 + (preempt A s1 s2 r1 r2).2 ≤ A := by
  have hp := prorata_sum_le A s1 s2
  unfold preempt
  simp only
  split
  · omega
  · rename_i h
    generalize hb1 : min r1 (A * s1 / (s1 + s2)) = b1 at *
    generalize hb2 : min r2 (A * s2 / (s1 + s2)) = b2 at *
    have hb : b1 + b2 ≤ A := by omega
    have h1 := add_div_le ((A - b1 - b2) * (r1 - b1)) ((A - b1 - b2) * (r2 - b2))
      ((r1 - b1) + (r2 - b2))
    rw [← Nat.mul_add] at h1
    have h2 : (A - b1 - b2) * ((r1 - b1) + (r2 - b2)) / ((r1 - b1) + (r2 - b2)) = A - b1 - b2 :=
      Nat.mul_div_cancel _ (by omega)
    omega

theorem preempt_ge_base (A s1 s2 r1 r2 : Nat) :
    min r1 (A * s1 / (s1 + s2)) ≤ (preempt A s1 s2 r1 r2).1 ∧
    min r2 (A * s2 / (s1 + s2)) ≤ (preempt A s1 s2 r1 r2).2 := by
  unfold preempt; simp only; split
  · omega
  · exact ⟨Nat.le_add_right _ _, Nat.le_add_right _ _⟩

theorem preempt_small_request_full (A s1 s2 r1 r2 : Nat) (h : r1 ≤ A * s1 / (s1 + s2)) :
    (preempt A s1 s2 r1 r2).1 = r1 := by
  unfold preempt; simp only
  have : min r1 (A * s1 / (s1 + s2)) = r1 := by omega
  rw [this]; split
  · rfl
  · simp

example : preempt 100 60 40 80 50 = (60, 40) := by decide
example : preempt 100 60 40 30 50 = (30, 50) := by decide

/-! ## 7. Deadlines -/

open Law.Date in
/-- Source: DL 262/1986 [anexo] art. 230 n.º 4 (vigor 2006-06-30): no deliberation within 60 days
of receipt ⇒ the assignment no longer depends on consent. -/
def consentLapse (receipt : Date) : Date := addDays receipt 60

open Law.Date in
/-- Source: DL 262/1986 [anexo] art. 294 n.º 2 (vigor 2006-06-30): dividend credit due 30 days
after the deliberation, extendable by at most 60 more (unlisted shares). -/
def dividendDue (delib : Date) (ext : Nat) : Date := addDays delib (30 + min ext 60)

/-- Source: DL 262/1986 [anexo] art. 383 n.º 4 (vigor 1900-01-01): more than 15 days between the two dates. -/
def secondDateOk (d1 d2 : Date) : Prop := d1.toDays + 15 < d2.toDays
-- Modelling choice: "medeiem mais de quinze dias" read as d2 − d1 > 15; if only days strictly
-- between the two dates count, the condition would be d2 − d1 > 16.

/-- Source: DL 262/1986 [anexo] art. 240 n.ºs 3–4 (vigor 2006-06-30): 90 days to declare exit,
then 30 days for the company to amortize/acquire. Latest day the company can still comply. -/
def exitCompanyDeadline (knowledge : Nat) (declDelay : Nat) : Nat := knowledge + min declDelay 90 + 30

theorem exit_deadline_le (k d : Nat) : exitCompanyDeadline k d ≤ k + 120 := by
  unfold exitCompanyDeadline; omega

example : dividendDue ⟨2026, 12, 9⟩ 100 = ⟨2027, 3, 9⟩ := by decide +kernel

example : consentLapse ⟨2026, 12, 9⟩ = ⟨2027, 2, 7⟩ := by decide +kernel
example : secondDateOk ⟨2026, 1, 1⟩ ⟨2026, 1, 17⟩ ∧ ¬ secondDateOk ⟨2026, 1, 1⟩ ⟨2026, 1, 16⟩ := by
  unfold secondDateOk; decide

end Law.Societario.CSC
