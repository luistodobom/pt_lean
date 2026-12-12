import Law.Common

/-!
# IRC beyond the rates: loss carry-forward, interest cap, participation exemption, simplified
# regime, autonomous taxation and payments on account (CIRC, `Lei 2/2014 [anexo]`)

## (1) What is formalized (all text from `data/dre.sqlite3`, act key `Lei 2/2014`, ctx `anexo`)
* **art. 15 n.º 1 a)** (vigor 1900-01-01) and **art. 52** (vigor 2023-01-01): matéria coletável =
  lucro tributável − prejuízos; n.º 1 (no time limit any more), n.º 2 (65 % cap per period, the
  remainder carried on), n.º 3 (indirect methods: no deduction, not lost), n.º 8 (change of
  ownership forfeits the earlier losses), as a per-period function and as a multi-period
  simulation (`run`).
* **art. 87 n.os 1, 2, 8** (vigor 2025-11-12) re-stated locally (17 %; 15 % / 12,5 % on the first
  50 000 € for SMEs / startups) to study the 52 + 87 + 88 interaction.
* **art. 88** (vigor 2026-01-01): n.os 1, 2, 3 a)–c), 7, 8, 9, 13 b), 14, 15, 16, 18, 20
  (rates of autonomous taxation; vehicle bands; +10 points with a tax loss; plug-in hybrid / GNV
  and electric-vehicle rates; the bonus rule).
* **art. 67** (vigor 2023-01-01): n.º 1 (net financing costs deductible up to
  max(1 000 000 €, 30 % tax-EBITDA)), n.º 3 (unused capacity), n.º 5 a) (group option), n.º 10
  (proration of the 1 M€ for short periods).
* **art. 51 n.º 1 a)–e), n.º 2** (vigor 2023-12-30) and **art. 51-C n.º 1** (vigor 2017-01-01):
  participation exemption for dividends and for capital gains (the DB text in force requires
  ≥ 10 %, not 5 %; art. 52 n.º 2 says 65 %, not 70 %, and the former time limits are revoked).
* **art. 86-A n.º 1 a)–b)** (vigor 2014-01-21) and **art. 86-B n.os 1, 5** (vigor 2023-01-01):
  eligibility thresholds and coefficients of the simplified regime.
* **art. 90 n.º 2, 9** (vigor 2022-06-28), **art. 104 n.os 2, 4, 7** (vigor 1900-01-01),
  **art. 105 n.os 2–3** (vigor 2015-01-05), **art. 107 n.os 1–2** (vigor 1900-01-01) and the
  (revoked, state 4) **art. 106 n.os 2–3** (text vigor 2022-06-28): payments on account, the
  special payment on account, final settlement and refunds.

Units (Law.Common): money in integer cents, rates in milli-percent (1 % = 1000), so
`rate * cents` is in 10⁻⁵ cent. Coefficients of art. 86-B are in per-mille.

## (2) FINDINGS (all proved below)
* `mc_ge_35pct`, `mc_min_attained`: art. 52 n.º 2 is a *minimum tax base*: matéria coletável
  ≥ 35 % of the lucro tributável whatever the stock of losses, and that bound is attained (up
  to 1 cent) as soon as the loss pool ≥ the profit.  `mc_mono`, `mc_lipschitz`: the base is
  monotone and 1-Lipschitz in the profit (no cliff from the 65 % cap).
* `run_inv`, `run_deducted_le_losses`, `run_mc_ge_35pct`: over any sequence of periods (with
  indirect-method periods and n.º 8 forfeitures) total deductions + forfeitures + remaining pool
  = total losses, and Σ matéria coletável ≥ 35 % Σ profits.
* `absorb_closed_form`: with no time limit (n.º 1 as in force), a pool `P` is consumed at
  exactly `cap = ⌊65 % · lt⌋` per period: pool after `k` periods = max(0, P − k·cap).
* `irc_after_losses_bounds`, `irc_sme_after_losses_lower`: 52 + 87: with any loss pool the
  effective IRC rate on the lucro tributável is between 5,95 % (17 %·35 %) and 17 %, and never
  below 5,25 % for an SME (15 %·35 %); the startup rate gives 4,375 %.
* `conv_mono`, `phev_mono`, `conv_steps_only_at_bands`, `conv_cliff_37500`, `conv_cliff_45000`:
  the vehicle bands of 88 n.º 3 are monotone in acquisition cost with exactly two cliffs: 1 cent
  above 37 499,99 € costs 17 % of *all the car's annual charges*, at 45 000 € a further 7 %.
  The +10 points of n.º 14 leave the cliff size unchanged (`cliff_with_surcharge`).
* `phev_le_conv`: n.º 18 rates are never above n.º 3 rates.
  `ev_beats_conv_iff`: an electric car is taxed *more* than a combustion car of the same cost
  iff the portaria threshold `T` (art. 34 n.º 1 e), not in the DB) is below 37 499,99 €;
  `ev_beats_phev_iff`: more than a plug-in hybrid iff `T` < 44 999,99 €.
* `bonus_incl_imp_excl`, `bonus_readings_differ`, `bonus_incl_iff`: in 88 n.º 13 b) "parcela
  superior a 25 % da remuneração anual" read with the bonus *inside* the annual pay means bonus
  > 1/3 of fixed pay; read with fixed pay only it means > 1/4; the readings genuinely differ.
  `bonus_cliff`: at 27 500 € one more cent of bonus triggers 35 % on the whole bonus (≈ 9 625 €).
* `n16_reference_harmless`: n.º 16 says "o disposto no número anterior" (n.º 15, the start-up
  exemption from the +10 points) where n.º 14 (the +10 points) is meant; since a simplified-regime
  taxpayer can never have a tax loss (`simp_mc_nonneg`), both readings give the same tax.
* `total_tax_nonneg`; `loss_raises_total_tax`, `small_profit_beats_tiny_loss`: 52 + 87 + 88:
  total tax is never negative, but it is *not monotone* in profit: a 1-cent loss costs 10 % of
  all autonomously-taxed charges, so any profit `P` with 17 %·P < 10 %·charges yields strictly
  less total tax than a 1-cent loss.
* `nfc_safe_harbour`, `nfc_mono`, `nfc_kink_iff`: art. 67: net financing costs up to 1 M€ are
  always fully deductible (whatever EBITDA, even negative); the 30 % limit only matters above
  tax-EBITDA 3 333 333,33 €. `fixedLimit_le`, `fixedLimit_mono`: n.º 10 proration.
  `carry_inside_le_add`, `carry_readings_agree_above`, `carry_readings_differ`: n.º 3 read
  literally (unused capacity increases the *b)* limit) is worthless while 30 % EBITDA + carry
  ≤ 1 M€, unlike the additive reading.  `group_cap_le_sum`, `group_option_can_win`,
  `group_option_can_lose`: under n.º 5 a) the group cap never exceeds the sum of individual
  caps, yet the option can raise or lower total deductions.
* `cond_d_iff_17`, `ireland_flip`, `qual51_mono_rate`: art. 51 n.º 1 d) is a *dynamic*
  reference to art. 87 n.º 1: the minimum foreign rate is 60 %·17 % = 10,2 %; a 12,5 % regime
  fails under a 21 % IRC rate and passes under 17 %; lowering 87 n.º 1 only widens the exemption.
  `split_sale_trap`, `split_sale_example`, `gains_need_full_year`: 51-C requires the 10 % holding *at the date of each
  transfer*, so selling a 10 % stake in two tranches exempts only the first.
* `simp_mc_nonneg`, `simp_mc_le_income`, `simp_start_mono`, `trader_all_in_sme_band`: 86-B gives
  a nonnegative base, at most gross income, smaller in start-up periods; for a trader with
  ≤ 200 000 € of current sales (86-A caps the *previous* period) the base is ≤ 8 000 € so (if SME) the whole base is in the 15 % band.
* `refund_unified`, `settle_minus_refund`: art. 104 n.º 2 a) and b) are a single formula
  `refund = max(0, PPC − V)`; `settle_close`: the 25 € de minimis of n.º 7 never moves the net
  position by 25 € or more.  `negative_needs_withholding`: by art. 90 n.º 9 a negative liquidation
  value (104 n.º 2 a)) is only possible through withholdings (90 n.º 2 e)).
* `ppc_bounds`, `ppc_cliff_200`, `ppc_cliff_500k`: art. 105 three instalments rounded up to euros
  over-collect by < 3 €; dispensation (104 n.º 4) creates a ≥ 160 € cliff at 200 € of tax; the
  500 000 € turnover threshold a cliff of ≥ 15 % of tax − 3 €.
* `pp107_B_imp_A`, `pp107_readings_differ`: art. 107 n.º 2 "20 % da que, em condições normais,
  teria sido entregue" measured against the total of payments tolerates 3× the shortfall of the
  reading measured against the 3rd instalment.
* `pecA_le_onePct`, `pecB_gt_onePct`, `pecA_cap_at`, `pec_net_can_be_negative`: old art. 106
  n.º 2: of the two readings of "parte excedente" compared, only the excess of 1 % of turnover
  over 850 € keeps PEC ≤ 1 % of turnover (above the minimum); the other exceeds 1 % from
  85 001 € to 7 M€; the cap of 70 000 € binds from 34 660 000 € of turnover;
  n.º 3 subtraction must be floored at 0.

## (3) Left out
* What counts as a loss/profit (arts. 17–51), group regime details (arts. 69–71), the full
  vintage-by-vintage treatment of art. 52 n.º 8/9 (we wipe the pool) and n.º 4/5/7.
* Art. 67 multi-year FIFO (n.os 2, 4) beyond one step; definitions of n.º 12/13 taken as given.
* Art. 88 n.os 5, 6, 11, 12, 17, 21–23 beyond the remark that no deduction applies (n.º 23).
* The portaria of art. 34 n.º 1 e) (EV threshold `T`) is a parameter.
* Rounding: the statute does not say how to round; only art. 105 does (instalments up to euros).
  Elsewhere we keep exact values or floor to the cent where stated.
-/

namespace Law.IRC.Base

/-! ## Art. 52 — dedução de prejuízos fiscais -/

/-- Largest whole-cent deduction allowed by the 65 % cap.
Source: Lei 2/2014 [anexo] art. 52 n.º 2 (vigor 2023-01-01): "A dedução a efetuar em cada um dos
períodos de tributação não pode exceder o montante correspondente a 65 % do respetivo lucro
tributável" -/
def lossCap (lt : Int) : Int := 65 * lt / 100

theorem lossCap_spec (lt d : Int) : d ≤ lossCap lt ↔ 100 * d ≤ 65 * lt := by
  unfold lossCap; omega

/-- Deduction of losses in one period, from a pool of unused losses.
Source: Lei 2/2014 [anexo] art. 52 n.º 1 (vigor 2023-01-01): "são deduzidos aos lucros tributáveis,
havendo-os, de um ou mais dos períodos de tributação posteriores"; n.º 2 (65 %); n.º 3 "Nos
períodos de tributação em que tiver lugar o apuramento do lucro tributável com base em métodos
indiretos, os prejuízos fiscais não são dedutíveis" -/
def lossDeduction (indirect : Bool) (pool lt : Int) : Int :=
  if indirect then 0 else if lt ≤ 0 then 0 else min (max pool 0) (lossCap lt)

/-- Source: Lei 2/2014 [anexo] art. 15 n.º 1 a) 1) (vigor 1900-01-01): "a matéria coletável
obtém-se pela dedução ao lucro tributável … dos montantes correspondentes a: 1) Prejuízos
fiscais, nos termos do artigo 52.º" (benefits of a) 2) not modelled). -/
def mc (indirect : Bool) (pool lt : Int) : Int := lt - lossDeduction indirect pool lt

theorem ded_bounds (ind : Bool) (pool lt : Int) :
    0 ≤ lossDeduction ind pool lt ∧ lossDeduction ind pool lt ≤ max pool 0 ∧
    100 * lossDeduction ind pool lt ≤ 65 * max lt 0 := by
  unfold lossDeduction lossCap
  cases ind
  · simp only [Bool.false_eq_true, if_false]; split <;> omega
  · simp only [if_true]; omega

theorem ded_zero_of_nonpos (ind : Bool) (pool lt : Int) (h : lt ≤ 0) :
    lossDeduction ind pool lt = 0 := by
  unfold lossDeduction; cases ind <;> simp <;> omega

/-- FINDING: minimum taxable base — at least 35 % of a positive profit is always taxed. -/
theorem mc_ge_35pct (ind : Bool) (pool lt : Int) (h : 0 < lt) :
    35 * lt ≤ 100 * mc ind pool lt := by
  have := ded_bounds ind pool lt; unfold mc; omega

/-- FINDING: the 35 % floor is attained (to within one cent) once the pool covers the profit. -/
theorem mc_min_attained (pool lt : Int) (h : 0 < lt) (hp : lt ≤ pool) :
    100 * mc false pool lt < 35 * lt + 100 := by
  unfold mc lossDeduction lossCap; simp; split <;> omega

/-- FINDING: matéria coletável is monotone in the lucro tributável (for a fixed pool). -/
theorem mc_mono (pool a b : Int) (h : a ≤ b) : mc false pool a ≤ mc false pool b := by
  unfold mc lossDeduction lossCap; simp
  split <;> split <;> omega

/-- FINDING: … and 1-Lipschitz: the 65 % cap creates no cliff. -/
theorem mc_lipschitz (pool a b : Int) (h : a ≤ b) :
    mc false pool b - mc false pool a ≤ b - a := by
  unfold mc lossDeduction lossCap; simp
  split <;> split <;> omega

theorem ded_mono_pool (ind : Bool) (p q lt : Int) (h : p ≤ q) :
    lossDeduction ind p lt ≤ lossDeduction ind q lt := by
  unfold lossDeduction; cases ind <;> simp <;> split <;> omega

/-! ### Multi-period simulation -/

/-- One tax period. `lt < 0` is a prejuízo fiscal of `-lt`.
`indirect`: art. 52 n.º 3; `forfeit`: art. 52 n.º 8 change of ownership of > 50 % not excepted by
n.º 9 (we forfeit the whole pre-existing pool). -/
structure Period where
  lt : Int
  indirect : Bool
  forfeit : Bool

structure LState where
  pool : Int
  deducted : Int
  forfeited : Int
  losses : Int
  mcSum : Int
  profits : Int

/-- Source: Lei 2/2014 [anexo] art. 52 n.os 1, 2, 3, 8 (vigor 2023-01-01): n.º 2 "não ficando,
porém, prejudicada a dedução da parte desses prejuízos que não tenham sido deduzidos … nos
períodos de tributação posteriores"; n.º 8 "O previsto no n.º 1 deixa de ser aplicável quando se
verificar … a alteração da titularidade de mais de 50 % do capital social". -/
def step (s : LState) (p : Period) : LState :=
  let pool0 := if p.forfeit then 0 else s.pool
  let forf := if p.forfeit then s.pool else 0
  let d := lossDeduction p.indirect pool0 p.lt
  let newLoss := if p.lt < 0 then -p.lt else 0
  { pool := pool0 - d + newLoss
    deducted := s.deducted + d
    forfeited := s.forfeited + forf
    losses := s.losses + newLoss
    mcSum := s.mcSum + (if 0 < p.lt then p.lt - d else 0)
    profits := s.profits + max p.lt 0 }

def run (ps : List Period) (s : LState) : LState := ps.foldl step s

def Inv (s : LState) : Prop :=
  0 ≤ s.pool ∧ 0 ≤ s.deducted ∧ 0 ≤ s.forfeited ∧
  s.pool + s.deducted + s.forfeited = s.losses ∧ 35 * s.profits ≤ 100 * s.mcSum

theorem step_inv (s : LState) (p : Period) (h : Inv s) : Inv (step s p) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  have key : ∀ pool0 forf : Int, 0 ≤ pool0 → 0 ≤ forf → pool0 + forf = s.pool →
      let d := lossDeduction p.indirect pool0 p.lt
      Inv { pool := pool0 - d + (if p.lt < 0 then -p.lt else 0)
            deducted := s.deducted + d
            forfeited := s.forfeited + forf
            losses := s.losses + (if p.lt < 0 then -p.lt else 0)
            mcSum := s.mcSum + (if 0 < p.lt then p.lt - d else 0)
            profits := s.profits + max p.lt 0 } := by
    intro pool0 forf hp hf hs
    have hb := ded_bounds p.indirect pool0 p.lt
    have hz := ded_zero_of_nonpos p.indirect pool0 p.lt
    simp only [Inv]
    generalize lossDeduction p.indirect pool0 p.lt = d at *
    by_cases hlt : p.lt < 0
    · have := hz (by omega); simp [hlt, show ¬ (0 < p.lt) by omega]; omega
    · simp [hlt]; split <;> omega
  unfold step
  cases hf : p.forfeit
  · exact key s.pool 0 h1 (by omega) (by omega)
  · exact key 0 s.pool (by omega) h1 (by omega)

/-- FINDING: the art. 52 bookkeeping invariant holds over any sequence of periods. -/
theorem run_inv (ps : List Period) (s : LState) (h : Inv s) : Inv (run ps s) := by
  induction ps generalizing s with
  | nil => simpa [run] using h
  | cons p ps ih => simp only [run, List.foldl_cons]; exact ih _ (step_inv s p h)

def init : LState := ⟨0, 0, 0, 0, 0, 0⟩

/-- FINDING: total deductions never exceed total losses. -/
theorem run_deducted_le_losses (ps : List Period) :
    (run ps init).deducted ≤ (run ps init).losses := by
  have := run_inv ps init (by simp [Inv, init]); unfold Inv at this; omega

/-- FINDING: over any history, Σ matéria coletável ≥ 35 % Σ positive profits. -/
theorem run_mc_ge_35pct (ps : List Period) :
    35 * (run ps init).profits ≤ 100 * (run ps init).mcSum :=
  (run_inv ps init (by simp [Inv, init])).2.2.2.2

/-- Pool after `k` periods of constant profit `lt` (no time limit: art. 52 n.º 1 in force). -/
def absorb (lt : Int) : Nat → Int → Int
  | 0, P => P
  | k + 1, P => absorb lt k (P - lossDeduction false P lt)

/-- FINDING: closed form of loss absorption: `max 0 (P − k · ⌊0,65·lt⌋)`. -/
theorem absorb_closed_form (lt : Int) (hlt : 0 < lt) (k : Nat) :
    ∀ P : Int, 0 ≤ P → absorb lt k P = max 0 (P - k * lossCap lt) := by
  induction k with
  | zero => intro P hP; simp [absorb]; omega
  | succ k ih =>
    intro P hP
    have hc : 0 ≤ lossCap lt := by unfold lossCap; omega
    simp only [absorb]
    have hd : lossDeduction false P lt = min P (lossCap lt) := by
      unfold lossDeduction; simp; split <;> omega
    rw [hd, ih _ (by omega)]
    have : ((k + 1 : Nat) : Int) * lossCap lt = (k : Int) * lossCap lt + lossCap lt := by
      push_cast; rw [Int.add_mul, Int.one_mul]
    rw [this]
    have hk : 0 ≤ (k : Int) * lossCap lt := Int.mul_nonneg (by omega) hc
    generalize (k : Int) * lossCap lt = m at *
    omega

/-! ### Art. 87 (local restatement) and the 52 + 87 interaction -/

/-- Tax in 10⁻⁵ cent on matéria coletável `x` (negative bases are not taxed).
Source: Lei 2/2014 [anexo] art. 87 n.º 1 (vigor 2025-11-12) "A taxa do IRC é de 17 %"; n.º 2 "a
taxa de IRC aplicável aos primeiros 50 000 € de matéria coletável é de 15 %, aplicando-se a taxa
prevista no número anterior ao excedente"; n.º 8 "reduzida para 12,5 %". `low` = 17000 (general),
15000 (SME) or 12500 (startup). -/
def irc (low x : Int) : Int :=
  let y := max x 0
  low * min y 5000000 + 17000 * (y - min y 5000000)

theorem irc_nonneg (low x : Int) (hl : 0 ≤ low) : 0 ≤ irc low x := by
  unfold irc; simp only
  have h1 : 0 ≤ min (max x 0) 5000000 := by omega
  have h2 : 0 ≤ max x 0 - min (max x 0) 5000000 := by omega
  have := Int.mul_nonneg hl h1
  have := Int.mul_nonneg (show (0:Int) ≤ 17000 by omega) h2
  omega

theorem irc_nonpos (low x : Int) (h : x ≤ 0) : irc low x = 0 := by
  unfold irc; simp only
  have e : max x 0 = 0 := by omega
  rw [e]
  have e2 : min (0:Int) 5000000 = 0 := by decide
  rw [e2]; simp

theorem irc_bounds (low x : Int) (_hl : 0 ≤ low) (hl' : low ≤ 17000) :
    low * max x 0 ≤ irc low x ∧ irc low x ≤ 17000 * max x 0 := by
  unfold irc; simp only
  generalize hm : min (max x 0) 5000000 = m
  generalize hy : max x 0 = y at hm
  have hm0 : 0 ≤ m := by omega
  have hmy : m ≤ y := by omega
  have e1 : low * y = low * m + low * (y - m) := by rw [← Int.mul_add]; congr 1; omega
  have e2 : 17000 * y = 17000 * m + 17000 * (y - m) := by rw [← Int.mul_add]; congr 1; omega
  have a1 : low * (y - m) ≤ 17000 * (y - m) := Int.mul_le_mul_of_nonneg_right hl' (by omega)
  have a2 : low * m ≤ 17000 * m := Int.mul_le_mul_of_nonneg_right hl' hm0
  constructor <;> omega

/-- FINDING (52 + 87): with any loss pool, the effective IRC rate on a positive lucro tributável
is at least 17 % · 35 % = 5,95 % (general rate) and at most 17 %. -/
theorem irc_after_losses_bounds (ind : Bool) (pool lt : Int) (h : 0 < lt) :
    17000 * 35 * lt ≤ 100 * irc 17000 (mc ind pool lt) ∧
    irc 17000 (mc ind pool lt) ≤ 17000 * lt := by
  have hm := mc_ge_35pct ind pool lt h
  have hb := ded_bounds ind pool lt
  have hi := irc_bounds 17000 (mc ind pool lt) (by omega) (by omega)
  unfold mc at *
  constructor <;> omega

/-- FINDING (52 + 87 n.º 2/8): an SME never pays less than 5,25 % (15 %·35 %) of a positive profit,
a startup never less than 4,375 % (12,5 %·35 %). -/
theorem irc_sme_after_losses_lower (low : Int) (hl : 0 ≤ low) (hl' : low ≤ 17000)
    (ind : Bool) (pool lt : Int) (h : 0 < lt) :
    low * 35 * lt ≤ 100 * irc low (mc ind pool lt) := by
  have hm := mc_ge_35pct ind pool lt h
  have hi := (irc_bounds low (mc ind pool lt) hl hl').1
  have hpos : max (mc ind pool lt) 0 = mc ind pool lt := by omega
  rw [hpos] at hi
  have : low * (35 * lt) ≤ low * (100 * mc ind pool lt) := Int.mul_le_mul_of_nonneg_left hm hl
  rw [Int.mul_assoc]
  have e : low * (100 * mc ind pool lt) = 100 * (low * mc ind pool lt) := by
    rw [← Int.mul_assoc, Int.mul_comm low 100, Int.mul_assoc]
  omega

/-! ## Art. 88 — tributações autónomas -/

/-- Source: Lei 2/2014 [anexo] art. 88 n.º 3 (vigor 2026-01-01): "a) 8 % no caso de viaturas com um
custo de aquisição inferior a 37 500 €; b) 25 % … igual ou superior a 37 500 € e inferior a
45 000 €; c) 32 % … igual ou superior a 45 000 €." (cost in cents) -/
def convRate (c : Int) : Int :=
  if c < 3750000 then 8000 else if c < 4500000 then 25000 else 32000

/-- Source: Lei 2/2014 [anexo] art. 88 n.º 18 (vigor 2026-01-01): plug-in hybrids (≥ 50 km,
< 50 gCO2/km or < 80 gCO2/km Euro 6e-bis) and GNV: "as taxas referidas nas alíneas a), b) e c) do
n.º 3 são, respetivamente, de 2,5 %, 7,5 % e 15 %." -/
def phevRate (c : Int) : Int :=
  if c < 3750000 then 2500 else if c < 4500000 then 7500 else 15000

/-- Source: Lei 2/2014 [anexo] art. 88 n.º 20 (vigor 2026-01-01): "Os encargos relacionados com
veículos movidos exclusivamente a energia elétrica apenas são sujeitos a tributação, à taxa
autónoma de 10 %, caso o custo de aquisição destes veículos exceda o definido na portaria a que se
refere a alínea e) do n.º 1 do artigo 34.º" — `T` is that portaria value (parameter). -/
def evRate (T c : Int) : Int := if T < c then 10000 else 0

/-- Source: Lei 2/2014 [anexo] art. 88 n.º 14 (vigor 2026-01-01): "As taxas de tributação autónoma
previstas no presente artigo são elevadas em 10 pontos percentuais quanto aos sujeitos passivos
que apresentem prejuízo fiscal"; n.º 15: "não é aplicável no período de tributação de início de
atividade e no seguinte." A zero rate (untaxed EV) is not "elevated". -/
def withSurcharge (loss start : Bool) (r : Int) : Int :=
  if r = 0 then 0 else if loss && !start then r + 10000 else r

/-- FINDING: band rates are monotone in acquisition cost. -/
theorem conv_mono (a b : Int) (h : a ≤ b) : convRate a ≤ convRate b := by
  unfold convRate; split <;> split <;> (try split) <;> (try split) <;> omega

theorem phev_mono (a b : Int) (h : a ≤ b) : phevRate a ≤ phevRate b := by
  unfold phevRate; split <;> split <;> (try split) <;> (try split) <;> omega

/-- FINDING: the rate changes only at 37 500 € and 45 000 €. -/
theorem conv_steps_only_at_bands (c : Int) (h1 : c ≠ 3750000) (h2 : c ≠ 4500000) :
    convRate c = convRate (c - 1) := by
  unfold convRate; split <;> split <;> (try split) <;> (try split) <;> omega

/-- FINDING: the 37 500 € cliff: one cent of acquisition cost raises the autonomous tax by 17 % of
all the year's charges `E` with the car (e.g. 1 700 € on 10 000 € of charges). -/
theorem conv_cliff_37500 (E : Int) :
    convRate 3750000 * E - convRate 3749999 * E = 17000 * E := by
  simp [convRate]; omega

theorem conv_cliff_45000 (E : Int) :
    convRate 4500000 * E - convRate 4499999 * E = 7000 * E := by
  simp [convRate]; omega

/-- FINDING: the +10 points of n.º 14 shift all bands equally, so cliff sizes are unchanged. -/
theorem cliff_with_surcharge (loss start : Bool) (a b : Int) (ha : convRate a ≠ 0) :
    withSurcharge loss start (convRate b) - withSurcharge loss start (convRate a) =
      convRate b - convRate a := by
  have hb : convRate b ≠ 0 := by unfold convRate; split <;> (try split) <;> omega
  unfold withSurcharge; simp [ha, hb]; split <;> omega

/-- FINDING: n.º 18 rates never exceed n.º 3 rates. -/
theorem phev_le_conv (c : Int) : phevRate c ≤ convRate c := by
  unfold phevRate convRate; split <;> (try split) <;> omega

/-- FINDING: an electric car can be taxed more than a combustion car of the same cost iff the
portaria threshold is below 37 499,99 €. -/
theorem ev_beats_conv_iff (T : Int) :
    (∃ c, convRate c < evRate T c) ↔ T < 3749999 := by
  constructor
  · rintro ⟨c, hc⟩
    unfold convRate evRate at hc; split at hc <;> split at hc <;> (try split at hc) <;> omega
  · intro h; exact ⟨3749999, by unfold convRate evRate; simp; omega⟩

/-- FINDING: … and more than a plug-in hybrid of the same cost iff the threshold is below
44 999,99 €. -/
theorem ev_beats_phev_iff (T : Int) :
    (∃ c, phevRate c < evRate T c) ↔ T < 4499999 := by
  constructor
  · rintro ⟨c, hc⟩
    unfold phevRate evRate at hc; split at hc <;> split at hc <;> (try split at hc) <;> omega
  · intro h
    refine ⟨4499999, ?_⟩
    unfold phevRate evRate; simp; split <;> omega

/-! ### Art. 88 n.º 13 b) — bonuses -/

/-- Reading (incl): the 25 % share is of the annual pay *including* the bonus `B` (fixed `F`).
Source: Lei 2/2014 [anexo] art. 88 n.º 13 b) (vigor 2026-01-01): "bónus e outras remunerações
variáveis pagas a gestores … quando estas representem uma parcela superior a 25 % da remuneração
anual e possuam valor superior a (euro) 27 500, salvo se o seu pagamento estiver subordinado ao
diferimento de uma parte não inferior a 50 % por um período mínimo de três anos …" -/
def bonusIncl (F B : Int) (deferred : Bool) : Bool :=
  decide (4 * B > F + B) && decide (B > 2750000) && !deferred

/-- Reading (excl): the share is of the fixed annual pay only. -/
def bonusExcl (F B : Int) (deferred : Bool) : Bool :=
  decide (4 * B > F) && decide (B > 2750000) && !deferred

/-- Tax (10⁻⁵ cent) at 35 % on the whole bonus. Source: Lei 2/2014 [anexo] art. 88 n.º 13 proémio
(vigor 2026-01-01): "São tributados autonomamente, à taxa de 35 %". -/
def bonusTA (taxed : Bool) (B : Int) : Int := if taxed then 35000 * B else 0

theorem bonus_incl_imp_excl (F B : Int) (d : Bool)
    (h : bonusIncl F B d = true) : bonusExcl F B d = true := by
  cases d <;> simp [bonusIncl, bonusExcl] at * <;> omega

/-- FINDING: the inclusive reading is "bonus > 1/3 of fixed pay". -/
theorem bonus_incl_iff (F B : Int) (d : Bool) :
    bonusIncl F B d = true ↔ (3 * B > F ∧ B > 2750000 ∧ d = false) := by
  cases d <;> simp [bonusIncl] <;> omega

/-- FINDING: the readings differ (fixed pay 120 000 €, bonus 35 000 €: 29 % of fixed pay, 22,6 % of
total pay). -/
theorem bonus_readings_differ :
    bonusExcl 12000000 3500000 false = true ∧ bonusIncl 12000000 3500000 false = false := by
  decide

/-- FINDING: the 27 500 € cliff — one more cent of bonus costs 35 % of the whole bonus. -/
theorem bonus_cliff (F : Int) (hF : F < 3 * 2750001) :
    bonusTA (bonusIncl F 2750001 false) 2750001 - bonusTA (bonusIncl F 2750000 false) 2750000
      = 35000 * 2750001 := by
  simp [bonusTA, bonusIncl]; omega

/-! ### The other autonomous-taxation rates -/

/-- Source: Lei 2/2014 [anexo] art. 88 n.º 1 (50 %), n.º 2 (70 % for exempt / non-commercial),
n.º 8 (35 % / 55 % for payments to clearly-more-favourable regimes), n.º 7 (representation 10 %),
n.º 9 (ajudas de custo 5 %), n.º 11 (23 %), n.º 13 (35 %) (vigor 2026-01-01). -/
inductive Item
  | undocumented (exemptOrNonCommercial : Bool)
  | havenPayment (exemptOrNonCommercial : Bool)
  | vehicle (fuel : Nat) (cost : Int)   -- fuel: 0 conventional, 1 PHEV/GNV (n.º 18), 2 electric
  | representation
  | allowances
  | dividendsShortHolding
  | managerCompensation

def Item.rate (T : Int) : Item → Int
  | .undocumented b => if b then 70000 else 50000
  | .havenPayment b => if b then 55000 else 35000
  | .vehicle 0 c => convRate c
  | .vehicle 1 c => phevRate c
  | .vehicle _ c => evRate T c
  | .representation => 10000
  | .allowances => 5000
  | .dividendsShortHolding => 23000
  | .managerCompensation => 35000

/-- Simplified-regime taxpayers are outside n.os 7, 9, 11, 13 (documentation only: not used by
`taTotal`, which models the general regime).
Source: Lei 2/2014 [anexo] art. 88 n.º 16 (vigor 2026-01-01): "As taxas de tributação autónoma
previstas nos n.os 7, 9, 11 e 13 … não são aplicáveis aos sujeitos passivos a que se aplique o
regime simplificado". -/
def Item.inSimplified : Item → Bool
  | .representation | .allowances | .dividendsShortHolding | .managerCompensation => false
  | _ => true

theorem item_rate_nonneg (T : Int) (i : Item) : 0 ≤ i.rate T := by
  cases i with
  | undocumented b => cases b <;> simp [Item.rate]
  | havenPayment b => cases b <;> simp [Item.rate]
  | vehicle f c =>
    rcases f with _ | _ | f <;> simp [Item.rate, convRate, phevRate, evRate] <;>
      (try split) <;> (try split) <;> omega
  | _ => simp [Item.rate]

/-- Total autonomous taxation (10⁻⁵ cent) on a list of (item, charges in cents).
Source: Lei 2/2014 [anexo] art. 88 n.º 23 (vigor 2026-01-01): "não sendo efetuadas quaisquer
deduções ao montante global apurado". -/
def taTotal (T : Int) (loss start : Bool) : List (Item × Int) → Int
  | [] => 0
  | (i, e) :: rest => withSurcharge loss start (i.rate T) * e + taTotal T loss start rest

/-- Charges that bear a nonzero autonomous rate. -/
def taxedBase (T : Int) : List (Item × Int) → Int
  | [] => 0
  | (i, e) :: rest => (if i.rate T = 0 then 0 else e) + taxedBase T rest

def AllNonneg : List (Item × Int) → Prop
  | [] => True
  | (_, e) :: rest => 0 ≤ e ∧ AllNonneg rest

theorem taTotal_nonneg (T : Int) (loss start : Bool) (l : List (Item × Int)) (h : AllNonneg l) :
    0 ≤ taTotal T loss start l := by
  induction l with
  | nil => simp [taTotal]
  | cons p rest ih =>
    obtain ⟨i, e⟩ := p
    obtain ⟨he, hr⟩ := h
    have hr' := ih hr
    have hi := item_rate_nonneg T i
    have : 0 ≤ withSurcharge loss start (i.rate T) := by
      unfold withSurcharge; split <;> (try split) <;> omega
    simp only [taTotal]
    have := Int.mul_nonneg this he
    omega

/-- FINDING: a tax loss (n.º 14) raises total autonomous taxation by exactly 10 % of the taxed
charges. -/
theorem loss_surcharge_exact (T : Int) (l : List (Item × Int)) :
    taTotal T true false l = taTotal T false false l + 10000 * taxedBase T l := by
  induction l with
  | nil => simp [taTotal, taxedBase]
  | cons p rest ih =>
    obtain ⟨i, e⟩ := p
    simp only [taTotal, taxedBase, withSurcharge, ih]
    split
    · simp
    · simp; rw [Int.add_mul, Int.mul_add]; omega

/-! ### Total tax: 52 + 87 + 88 -/

/-- Total tax (10⁻⁵ cent): IRC on the matéria coletável after losses plus autonomous taxation,
the latter elevated when the period shows a tax loss (`lt < 0`). -/
def totalTax (T low pool lt : Int) (start : Bool) (l : List (Item × Int)) : Int :=
  irc low (mc false pool lt) + taTotal T (decide (lt < 0)) start l

/-- FINDING: total tax is never negative (no negative tax from losses or deductions). -/
theorem total_tax_nonneg (T low pool lt : Int) (start : Bool) (l : List (Item × Int))
    (hl : 0 ≤ low) (h : AllNonneg l) : 0 ≤ totalTax T low pool lt start l := by
  have := irc_nonneg low (mc false pool lt) hl
  have := taTotal_nonneg T (decide (lt < 0)) start l h
  unfold totalTax; omega

/-- FINDING: total tax is not monotone in profit: a 1-cent loss costs more than breaking even
whenever some charge is autonomously taxed. -/
theorem loss_raises_total_tax (T low pool : Int) (l : List (Item × Int))
    (hpos : 0 < taxedBase T l) :
    totalTax T low pool 0 false l < totalTax T low pool (-1) false l := by
  unfold totalTax
  have hs := loss_surcharge_exact T l
  have h0 : mc false pool 0 = 0 := by simp [mc, lossDeduction]
  have h1 : mc false pool (-1) = -1 := by simp [mc, lossDeduction]
  rw [h0, h1, irc_nonpos low 0 (by omega), irc_nonpos low (-1) (by omega)]
  have : decide ((0:Int) < 0) = false := by decide
  have : decide ((-1:Int) < 0) = true := by decide
  simp only [*]
  omega

/-- FINDING: any profit `P` with 17 %·P < 10 % of the taxed charges gives strictly less total tax
than a 1-cent loss (any loss pool, any of the 87 rate schedules). -/
theorem small_profit_beats_tiny_loss (T low pool P : Int) (l : List (Item × Int))
    (hl : 0 ≤ low) (hl' : low ≤ 17000) (hP : 0 ≤ P)
    (hsmall : 17000 * P < 10000 * taxedBase T l) :
    totalTax T low pool P false l < totalTax T low pool (-1) false l := by
  unfold totalTax
  have hs := loss_surcharge_exact T l
  have hb := (irc_bounds low (mc false pool P) hl hl').2
  have hd := ded_bounds false pool P
  have h1 : mc false pool (-1) = -1 := by simp [mc, lossDeduction]
  rw [h1]
  have hP' : decide (P < 0) = false := by simp; omega
  rw [hP']
  have hm : max (mc false pool P) 0 ≤ P := by unfold mc; omega
  have : 17000 * max (mc false pool P) 0 ≤ 17000 * P := Int.mul_le_mul_of_nonneg_left hm (by omega)
  rw [irc_nonpos low (-1) (by omega)]
  have : decide ((-1:Int) < 0) = true := by decide
  simp only [*]
  omega

/-! ### Art. 86-B (simplified regime) and the n.º 16 cross-reference of art. 88 -/

/-- Gross income by alínea of art. 86-B n.º 1 (cents). -/
structure SimpIncome where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  i : Int

def SimpIncome.Nonneg (x : SimpIncome) : Prop :=
  0 ≤ x.a ∧ 0 ≤ x.b ∧ 0 ≤ x.c ∧ 0 ≤ x.d ∧ 0 ≤ x.e ∧ 0 ≤ x.f ∧ 0 ≤ x.g ∧ 0 ≤ x.h ∧ 0 ≤ x.i

def SimpIncome.total (x : SimpIncome) : Int := x.a + x.b + x.c + x.d + x.e + x.f + x.g + x.h + x.i

/-- 0: period of start of activity; 1: the following one; 2: later.
Source: Lei 2/2014 [anexo] art. 86-B n.º 5 (vigor 2023-01-01): "Os coeficientes previstos nas
alíneas a) e c) do n.º 1 … são reduzidos em 50 % e 25 % no período de tributação do início da
atividade e no período de tributação seguinte, respetivamente." -/
def coefA : Nat → Int | 0 => 20 | 1 => 30 | _ => 40
def coefC : Nat → Int | 0 => 50 | 1 => 75 | _ => 100

/-- Matéria coletável ×1000 (coefficients in per-mille).
Source: Lei 2/2014 [anexo] art. 86-B n.º 1 a)–i) (vigor 2023-01-01): a) 0,04; b) 0,75; c) 0,10;
d) 0,30; e) 0,95; f) 1,00; g) 0,50; h) 0,35; i) 0,15. -/
def simpMC1000 (ph : Nat) (x : SimpIncome) : Int :=
  coefA ph * x.a + 750 * x.b + coefC ph * x.c + 300 * x.d + 950 * x.e + 1000 * x.f +
    500 * x.g + 350 * x.h + 150 * x.i

theorem coefA_bounds (ph : Nat) : 20 ≤ coefA ph ∧ coefA ph ≤ 40 := by
  rcases ph with _ | _ | n <;> simp [coefA]
theorem coefC_bounds (ph : Nat) : 50 ≤ coefC ph ∧ coefC ph ≤ 100 := by
  rcases ph with _ | _ | n <;> simp [coefC]

/-- FINDING: the simplified base is never negative — the regime cannot generate a tax loss. -/
theorem simp_mc_nonneg (ph : Nat) (x : SimpIncome) (h : x.Nonneg) : 0 ≤ simpMC1000 ph x := by
  obtain ⟨ha, hb, hc, hd, he, hf, hg, hh, hi⟩ := h
  have := coefA_bounds ph; have := coefC_bounds ph
  have := Int.mul_nonneg (show 0 ≤ coefA ph by omega) ha
  have := Int.mul_nonneg (show 0 ≤ coefC ph by omega) hc
  unfold simpMC1000; omega

/-- FINDING: the base never exceeds gross income (all coefficients ≤ 1). -/
theorem simp_mc_le_income (ph : Nat) (x : SimpIncome) (h : x.Nonneg) :
    simpMC1000 ph x ≤ 1000 * x.total := by
  obtain ⟨ha, hb, hc, hd, he, hf, hg, hh, hi⟩ := h
  have := coefA_bounds ph; have := coefC_bounds ph
  have := Int.mul_le_mul_of_nonneg_right (show coefA ph ≤ 1000 by omega) ha
  have := Int.mul_le_mul_of_nonneg_right (show coefC ph ≤ 1000 by omega) hc
  unfold simpMC1000 SimpIncome.total; omega

/-- FINDING: start-up reductions only lower the base: first ≤ second ≤ later periods. -/
theorem simp_start_mono (x : SimpIncome) (h : x.Nonneg) :
    simpMC1000 0 x ≤ simpMC1000 1 x ∧ simpMC1000 1 x ≤ simpMC1000 2 x := by
  obtain ⟨ha, hb, hc, hd, he, hf, hg, hh, hi⟩ := h
  simp [simpMC1000, coefA, coefC]; omega

/-- Source: Lei 2/2014 [anexo] art. 86-A n.º 1 a) (vigor 2014-01-21): "um montante anual ilíquido de
rendimentos não superior a (euro) 200 000"; b) "O total do seu balanço … não exceda (euro)
500 000". -/
def eligible86A (grossPrev balancePrev : Int) : Bool :=
  decide (grossPrev ≤ 20000000) && decide (balancePrev ≤ 50000000)

/-- FINDING: a pure trader (alínea a) only) whose *current-period* sales are ≤ 200 000 € has a base
≤ 8 000 €, so an SME's whole base falls in the 15 % band of art. 87 n.º 2.
Modelling note: the 86-A n.º 1 a) ceiling is on the *previous* period's gross income; the hypothesis
`hcap` bounds the current period's sales, which the regime itself does not cap. -/
theorem trader_all_in_sme_band (ph : Nat) (x : SimpIncome) (h : x.Nonneg)
    (hpure : x.b = 0 ∧ x.c = 0 ∧ x.d = 0 ∧ x.e = 0 ∧ x.f = 0 ∧ x.g = 0 ∧ x.h = 0 ∧ x.i = 0)
    (hcap : x.a ≤ 20000000) :
    simpMC1000 ph x ≤ 1000 * 800000 ∧ irc 15000 (simpMC1000 ph x / 1000) =
      15000 * (simpMC1000 ph x / 1000) := by
  obtain ⟨hb, hc, hd, he, hf, hg, hh, hi⟩ := hpure
  have ha := h.1
  have := coefA_bounds ph
  have h1 : coefA ph * x.a ≤ 40 * x.a := Int.mul_le_mul_of_nonneg_right (by omega) ha
  have h2 : 0 ≤ coefA ph * x.a := Int.mul_nonneg (by omega) ha
  have hm : simpMC1000 ph x = coefA ph * x.a := by
    simp [simpMC1000, hb, hc, hd, he, hf, hg, hh, hi]
  rw [hm]
  refine ⟨by omega, ?_⟩
  unfold irc; simp only
  have e1 : max (coefA ph * x.a / 1000) 0 = coefA ph * x.a / 1000 := by omega
  have e2 : min (coefA ph * x.a / 1000) 5000000 = coefA ph * x.a / 1000 := by omega
  rw [e1, e2]; simp

/-- Literal reading of art. 88 n.º 16 ("bem como o disposto no número anterior" = n.º 15):
simplified-regime taxpayers lose the start-up exemption from the +10 points. -/
def surchargeR15 (loss start simplified : Bool) (r : Int) : Int :=
  withSurcharge loss (start && !simplified) r

/-- Intended reading (n.º 16 disapplies n.º 14 to simplified-regime taxpayers). -/
def surchargeR14 (loss start simplified : Bool) (r : Int) : Int :=
  if simplified then r else withSurcharge loss start r

/-- FINDING: the n.º 16 cross-reference is harmless: for a simplified-regime taxpayer (base
computed by art. 86-B, hence never a loss) both readings give the unsurcharged rate. -/
theorem n16_reference_harmless (ph : Nat) (x : SimpIncome) (h : x.Nonneg) (start : Bool)
    (r : Int) :
    surchargeR15 (decide (simpMC1000 ph x < 0)) start true r =
      surchargeR14 (decide (simpMC1000 ph x < 0)) start true r := by
  have := simp_mc_nonneg ph x h
  have hl : decide (simpMC1000 ph x < 0) = false := by simp; omega
  rw [hl]; simp [surchargeR15, surchargeR14, withSurcharge] <;> intro h <;> omega

/-! ## Art. 67 — limitação à dedutibilidade de gastos de financiamento -/

/-- Source: Lei 2/2014 [anexo] art. 67 n.º 1 a) (vigor 2023-01-01) "(euro) 1 000 000"; n.º 10:
"Sempre que o período de tributação tenha duração inferior a um ano, o limite previsto na alínea a)
do n.º 1 é determinado proporcionalmente ao número de meses desse período". -/
def fixedLimit (months : Int) : Int := 100000000 * months / 12

/-- The limit ×100 (exact): max(100·fixed, 30·EBITDA).
Source: Lei 2/2014 [anexo] art. 67 n.º 1 (vigor 2023-01-01): "até ao maior dos seguintes limites:
a) (euro) 1 000 000; ou b) 30 % do resultado antes de depreciações, amortizações, gastos de
financiamento líquidos e impostos." -/
def cap100 (months ebitda : Int) : Int := max (100 * fixedLimit months) (30 * ebitda)

def deductibleNFC (months ebitda nfc : Int) : Int := min (max nfc 0) (cap100 months ebitda / 100)

theorem nfc_le (m e n : Int) (hm : 0 ≤ m) : deductibleNFC m e n ≤ max n 0 ∧ 0 ≤ deductibleNFC m e n := by
  unfold deductibleNFC cap100 fixedLimit; omega

/-- FINDING: up to 1 M€ of net financing costs are deductible whatever the EBITDA (even negative). -/
theorem nfc_safe_harbour (e n : Int) (h0 : 0 ≤ n) (h : n ≤ 100000000) :
    deductibleNFC 12 e n = n := by
  unfold deductibleNFC cap100 fixedLimit; omega

/-- FINDING: monotone in EBITDA and in the financing costs. -/
theorem nfc_mono (m e e' n n' : Int) (he : e ≤ e') (hn : n ≤ n') :
    deductibleNFC m e n ≤ deductibleNFC m e' n' := by
  unfold deductibleNFC cap100; omega

/-- FINDING: the 30 % limit exceeds the 1 M€ floor iff tax-EBITDA > 3 333 333,33 €. -/
theorem nfc_kink_iff (e : Int) : cap100 12 e = 100 * 100000000 ↔ e ≤ 333333333 := by
  unfold cap100 fixedLimit; omega

theorem fixedLimit_le (m : Int) (h : m ≤ 12) (h0 : 0 ≤ m) : fixedLimit m ≤ 100000000 := by
  unfold fixedLimit; omega

theorem fixedLimit_mono (m m' : Int) (h : m ≤ m') : fixedLimit m ≤ fixedLimit m' := by
  unfold fixedLimit; omega

/-- Literal reading of n.º 3: carried unused capacity `k` "acresce ao montante máximo dedutível,
nos termos da alínea b) do n.º 1" — it is added to the b) limit inside the max.
Source: Lei 2/2014 [anexo] art. 67 n.º 3 (vigor 2023-01-01). -/
def capInside (e k : Int) : Int := max (100 * 100000000) (30 * e + 100 * k)
/-- Additive reading: carried capacity is added on top of the max. -/
def capAdd (e k : Int) : Int := max (100 * 100000000) (30 * e) + 100 * k

theorem carry_inside_le_add (e k : Int) (hk : 0 ≤ k) : capInside e k ≤ capAdd e k := by
  unfold capInside capAdd; omega

/-- FINDING: the readings agree once 30 % EBITDA ≥ 1 M€ … -/
theorem carry_readings_agree_above (e k : Int) (hk : 0 ≤ k) (he : 100 * 100000000 ≤ 30 * e) :
    capInside e k = capAdd e k := by
  unfold capInside capAdd; omega

/-- FINDING: … but below that, under the literal reading carried capacity is worthless while
30 % EBITDA + carry ≤ 1 M€. -/
theorem carry_readings_differ (e k : Int) (hk : 0 < k) (h : 30 * e + 100 * k ≤ 100 * 100000000) :
    capInside e k = 100 * 100000000 ∧ capInside e k < capAdd e k := by
  unfold capInside capAdd; omega

/-- Source: Lei 2/2014 [anexo] art. 67 n.º 5 a) (vigor 2023-01-01): group limit "corresponde ao
valor previsto na alínea a) do n.º 1, independentemente do número de sociedades … ou, quando
superior, ao previsto na alínea b) … calculado com base na soma algébrica" of the EBITDAs. -/
def groupCap100 (e1 e2 : Int) : Int := max (100 * 100000000) (30 * (e1 + e2))

/-- FINDING: the group cap never exceeds the sum of the individual caps. -/
theorem group_cap_le_sum (e1 e2 : Int) : groupCap100 e1 e2 ≤ cap100 12 e1 + cap100 12 e2 := by
  unfold groupCap100 cap100 fixedLimit; omega

def groupDeductible (e1 e2 n1 n2 : Int) : Int := min (max n1 0 + max n2 0) (groupCap100 e1 e2 / 100)

/-- FINDING: the group option can increase total deductions (pooling spare capacity) … -/
theorem group_option_can_win :
    deductibleNFC 12 2000000000 0 + deductibleNFC 12 0 700000000 <
      groupDeductible 2000000000 0 0 700000000 := by decide

/-- … and can decrease them (losing one 1 M€ floor). -/
theorem group_option_can_lose :
    groupDeductible 0 0 100000000 100000000 <
      deductibleNFC 12 0 100000000 + deductibleNFC 12 0 100000000 := by decide

/-! ## Arts. 51 and 51-C — participation exemption -/

structure Holding where
  pct : Int                -- milli-percent of capital / votes
  monthsHeld : Nat
  willComplete : Bool      -- will be kept until 12 months are completed (n.º 1 b) in fine)
  transparent : Bool       -- c)
  distributorRate : Int    -- legal rate of the distributing entity (milli-percent), d)
  waiverN2 : Bool          -- n.º 2 (conditions of art. 66 n.º 7)
  blacklisted : Bool       -- e)

/-- Source: Lei 2/2014 [anexo] art. 51 n.º 1 a)–e), n.º 2 (vigor 2023-12-30): a) "participação não
inferior a 10 %"; b) "detida, de modo ininterrupto, durante o ano anterior à distribuição ou, se
detida há menos tempo, seja mantida durante o tempo necessário para completar aquele período";
c) not transparent; d) "a taxa legal aplicável à entidade não seja inferior a 60 % da taxa do IRC
prevista no n.º 1 do artigo 87.º" (waived by n.º 2); e) not in the blacklist.
`rate87` is the art. 87 n.º 1 rate (17000 in force). -/
def qual51 (rate87 : Int) (h : Holding) : Bool :=
  decide (10000 ≤ h.pct) && (decide (12 ≤ h.monthsHeld) || h.willComplete) && !h.transparent &&
    (decide (60 * rate87 ≤ 100 * h.distributorRate) || h.waiverN2) && !h.blacklisted

/-- FINDING: with the 17 % rate of art. 87 n.º 1, condition d) means a foreign rate ≥ 10,2 %:
for a holding meeting a), b), c), e) and without the n.º 2 waiver, `qual51 17000` holds iff the
distributor's legal rate is ≥ 10,2 %. -/
theorem cond_d_iff_17 (h : Holding) (ha : 10000 ≤ h.pct) (hb : 12 ≤ h.monthsHeld)
    (hc : h.transparent = false) (hw : h.waiverN2 = false) (he : h.blacklisted = false) :
    qual51 17000 h = true ↔ 10200 ≤ h.distributorRate := by
  simp [qual51, hc, hw, he, ha, hb]; omega

/-- FINDING: the dynamic reference flips a 12,5 % regime: excluded under a 21 % IRC rate (bar
12,6 %), admitted under 17 %. -/
theorem ireland_flip :
    let h : Holding := ⟨10000, 12, false, false, 12500, false, false⟩
    qual51 21000 h = false ∧ qual51 17000 h = true := by decide

/-- FINDING: lowering the art. 87 n.º 1 rate can only widen the exemption. -/
theorem qual51_mono_rate (r r' : Int) (hr : r ≤ r') (h : Holding) (hq : qual51 r' h = true) :
    qual51 r h = true := by
  cases hw : h.waiverN2 <;> cases ht : h.transparent <;> cases hb : h.blacklisted <;>
    cases hc : h.willComplete <;> simp [qual51, hw, ht, hb, hc] at * <;> omega

/-- Source: Lei 2/2014 [anexo] art. 51-C n.º 1 (vigor 2017-01-01): gains on "partes sociais detidas
ininterruptamente por um período não inferior a um ano, desde que, na data da respetiva
transmissão, se mostrem cumpridos os requisitos previstos nas alíneas a), c) e e) do n.º 1 do
artigo 51.º, bem como o requisito previsto na alínea d) do n.º 1 ou no n.º 2", "independentemente
da percentagem da participação transmitida". `h.pct` = holding at the transfer date (immediately before it). -/
def qual51C (rate87 : Int) (h : Holding) : Bool :=
  decide (10000 ≤ h.pct) && decide (12 ≤ h.monthsHeld) && !h.transparent &&
    (decide (60 * rate87 ≤ 100 * h.distributorRate) || h.waiverN2) && !h.blacklisted

/-- FINDING: 51-C is strictly narrower than 51 on the holding period (no "completion"). -/
theorem gains_need_full_year (r : Int) (h : Holding) (hq : qual51C r h = true) :
    qual51 r h = true := by
  cases hw : h.waiverN2 <;> cases ht : h.transparent <;> cases hb : h.blacklisted <;>
    cases hc : h.willComplete <;> simp [qual51C, qual51, hw, ht, hb, hc] at * <;> omega

theorem dividend_ok_gain_not :
    let h : Holding := ⟨10000, 0, true, false, 17000, false, false⟩
    qual51 17000 h = true ∧ qual51C 17000 h = false := by decide

/-- FINDING: the split-sale trap — if a first tranche `x` of a qualifying stake leaves less than
10 %, the first tranche is exempt but the second is not (all other facts unchanged), whereas a
single sale of the whole stake would have been fully exempt. -/
theorem split_sale_trap (h : Holding) (x : Int) (hq : qual51C 17000 h = true)
    (hx : h.pct - x < 10000) :
    qual51C 17000 h = true ∧ qual51C 17000 { h with pct := h.pct - x } = false := by
  refine ⟨hq, ?_⟩
  simp [qual51C]; omega

/-- Concrete instance: a 10 % stake held for years, sold 5 % + 5 %. -/
theorem split_sale_example :
    let h : Holding := ⟨10000, 60, false, false, 17000, false, false⟩
    qual51C 17000 h = true ∧ qual51C 17000 { h with pct := 5000 } = false := by decide

/-! ## Art. 90 n.º 9 and art. 104 n.º 2 / n.º 7 — settlement and refund -/

/-- Source: Lei 2/2014 [anexo] art. 90 n.º 2 a)–c), e) and n.º 9 (vigor 2022-06-28): "Das deduções
efetuadas nos termos das alíneas a) a d) do n.º 2 não pode resultar valor negativo." -/
def liquidValue (coleta a b c e : Int) : Int := max 0 (coleta - a - b - c) - e

/-- FINDING: a negative value (art. 104 n.º 2 a)) can only arise from withholdings (90 n.º 2 e)). -/
theorem negative_needs_withholding (coleta a b c e : Int) (h : liquidValue coleta a b c e < 0) :
    0 < e := by unfold liquidValue at h; omega

/-- Source: Lei 2/2014 [anexo] art. 104 n.º 2 (vigor 1900-01-01): refund "a) … negativo, pela
importância resultante da soma do correspondente valor absoluto com o montante dos pagamentos por
conta; b) … não sendo negativo, for inferior ao valor dos pagamentos por conta, pela respetiva
diferença." -/
def refund (V ppc : Int) : Int :=
  if V < 0 then -V + ppc else if V < ppc then ppc - V else 0

/-- Source: Lei 2/2014 [anexo] art. 104 n.º 1 b) (vigor 1900-01-01): "pela diferença que existir
entre o imposto total aí calculado e as importâncias entregues por conta". -/
def payment (V ppc : Int) : Int := max 0 (V - ppc)

/-- FINDING: alíneas a) and b) of n.º 2 are one formula. -/
theorem refund_unified (V ppc : Int) (h : 0 ≤ ppc) : refund V ppc = max 0 (ppc - V) := by
  unfold refund; split <;> (try split) <;> omega

theorem settle_minus_refund (V ppc : Int) (h : 0 ≤ ppc) :
    payment V ppc - refund V ppc = V - ppc := by
  unfold refund payment; split <;> (try split) <;> omega

/-- Source: Lei 2/2014 [anexo] art. 104 n.º 7 (vigor 1900-01-01): "Não há lugar ao pagamento … nem
ao reembolso … quando o seu montante for inferior a (euro) 25." Net settlement (+ pay, − refund). -/
def netSettle (V ppc : Int) : Int :=
  let p := payment V ppc
  let r := refund V ppc
  (if p < 2500 then 0 else p) - (if r < 2500 then 0 else r)

/-- FINDING: the de minimis never moves the net position by 25 € or more. -/
theorem settle_close (V ppc : Int) (h : 0 ≤ ppc) :
    netSettle V ppc - (V - ppc) < 2500 ∧ (V - ppc) - netSettle V ppc < 2500 := by
  unfold netSettle refund payment; simp only
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-! ## Arts. 104 n.º 4 and 105 — pagamentos por conta -/

/-- Source: Lei 2/2014 [anexo] art. 105 n.º 2 (vigor 2015-01-05) "volume de negócios … igual ou
inferior a (euro) 500 000 correspondem a 80 %"; n.º 3 "superior a (euro) 500 000 correspondem a
95 %". -/
def ppcPct (vnPrev : Int) : Int := if vnPrev ≤ 50000000 then 80 else 95

/-- One instalment in cents, "repartido por três montantes iguais, arredondados, por excesso, para
euros" (art. 105 n.os 2–3); tax `t` ≥ 0 in cents. -/
def instalment (vnPrev t : Int) : Int := 100 * ((ppcPct vnPrev * t + 29999) / 30000)

/-- Source: Lei 2/2014 [anexo] art. 104 n.º 4 (vigor 1900-01-01): "dispensados de efetuar pagamentos
por conta quando o imposto do período de tributação de referência … for inferior a (euro) 200." -/
def ppcTotal (vnPrev t : Int) : Int := if t < 20000 then 0 else 3 * instalment vnPrev t

/-- FINDING: rounding up over-collects by less than 3 €. -/
theorem ppc_bounds (v t : Int) (ht : 20000 ≤ t) :
    ppcPct v * t ≤ 100 * ppcTotal v t ∧ 100 * ppcTotal v t < ppcPct v * t + 30000 := by
  unfold ppcTotal instalment ppcPct
  split <;> (try split) <;> omega

/-- FINDING: dispensation creates a cliff of at least 160 € at 200 € of reference tax. -/
theorem ppc_cliff_200 (v : Int) : ppcTotal v 19999 = 0 ∧ 16000 ≤ ppcTotal v 20000 := by
  refine ⟨by simp [ppcTotal], ?_⟩
  unfold ppcTotal instalment ppcPct
  simp only [show ¬ ((20000:Int) < 20000) by decide, if_false]
  split <;> omega

/-- FINDING: crossing 500 000 € of turnover raises payments by more than 15 % of tax minus 3 €. -/
theorem ppc_cliff_500k (t : Int) (ht : 20000 ≤ t) :
    15 * t - 30000 < 100 * (ppcTotal 50000001 t - ppcTotal 50000000 t) := by
  unfold ppcTotal instalment ppcPct; simp; split <;> omega

/-! ## Art. 107 — limitação dos pagamentos por conta -/

/-- Amount left unpaid because of suspending the 3rd instalment `p3`, given final tax `T` and the
instalments already paid `p12`. Source: Lei 2/2014 [anexo] art. 107 n.os 1–2 (vigor 1900-01-01). -/
def shortfall (T p12 p3 : Int) : Int := min p3 (max 0 (T - p12))

/-- Reading A: "20 % da que, em condições normais, teria sido entregue" = 20 % of the 3rd instalment. -/
def interestA (T p12 p3 : Int) : Bool := decide (5 * shortfall T p12 p3 > p3)
/-- Reading B: 20 % of all payments on account normally due. -/
def interestB (T p12 p3 : Int) : Bool := decide (5 * shortfall T p12 p3 > p12 + p3)

theorem pp107_B_imp_A (T p12 p3 : Int) (h : 0 ≤ p12) (hB : interestB T p12 p3 = true) :
    interestA T p12 p3 = true := by
  simp [interestA, interestB] at *; omega

/-- FINDING: with three equal instalments `p`, reading B tolerates a shortfall up to 60 % of the
3rd instalment, reading A only 20 %. -/
theorem pp107_readings_differ (p u : Int) (hp : 0 < p) (hu1 : p < 5 * u) (hu2 : 5 * u ≤ 3 * p) :
    interestA (2 * p + u) (2 * p) p = true ∧ interestB (2 * p + u) (2 * p) p = false := by
  simp [interestA, interestB, shortfall]; omega

/-! ## Old art. 106 — pagamento especial por conta (revoked; text in DB, vigor 2022-06-28) -/

/-- Reading A: "parte excedente" = excess of 1 % of turnover over 850 €; cap 70 000 €.
Source: Lei 2/2014 [anexo] art. 106 n.º 2 (vigor 2022-06-28, revoked): "igual a 1 % do volume de
negócios relativo ao período de tributação anterior, com o limite mínimo de (euro) 850, e, quando
superior, é igual a este limite acrescido de 20 % da parte excedente, com o limite máximo de
(euro) 70 000." (cents, floored) -/
def pecA (vn : Int) : Int :=
  if vn / 100 ≤ 85000 then 85000 else min 7000000 (85000 + (vn / 100 - 85000) / 5)

/-- Reading B: "parte excedente" = excess of turnover over 85 000 €. -/
def pecB (vn : Int) : Int :=
  if vn / 100 ≤ 85000 then 85000 else min 7000000 (85000 + (vn - 8500000) / 5)

/-- FINDING: under reading A the PEC never exceeds 1 % of turnover once above the minimum. -/
theorem pecA_le_onePct (vn : Int) (h : 8500000 ≤ vn) : pecA vn ≤ vn / 100 := by
  unfold pecA; split <;> omega

/-- FINDING: under reading B it exceeds 1 % of turnover everywhere from 85 001 € up to (excl.)
7 000 000 € of turnover — well past the point (430 750 €) where its 70 000 € cap binds. -/
theorem pecB_gt_onePct (vn : Int) (h : 8500100 ≤ vn) (hc : vn < 700000000) : vn / 100 < pecB vn := by
  unfold pecB; split <;> omega

/-- FINDING: under reading A the 70 000 € cap binds exactly from 34 660 000 € of turnover. -/
theorem pecA_cap_at (vn : Int) : pecA vn = 7000000 ↔ 3466000000 ≤ vn := by
  unfold pecA; split <;> omega

theorem pecA_mono (a b : Int) (h : a ≤ b) : pecA a ≤ pecA b := by
  unfold pecA; split <;> split <;> omega

/-- Source: Lei 2/2014 [anexo] art. 106 n.º 3 (vigor 2022-06-28, revoked): "Ao montante apurado nos
termos do número anterior deduzem-se os pagamentos por conta … efetuados no período de
tributação anterior." -/
def pecNet (vn ppcPrev : Int) : Int := pecA vn - ppcPrev

/-- FINDING (definitional): the literal n.º 3 subtraction is negative whenever the previous
payments on account exceed the PEC, so it must be read with a floor at zero. -/
theorem pec_net_can_be_negative (vn ppcPrev : Int) (h : pecA vn < ppcPrev) : pecNet vn ppcPrev < 0 := by
  unfold pecNet; omega

end Law.IRC.Base
