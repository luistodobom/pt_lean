import Law.Common

/-!
# CIVA — special regimes, deduction of mixed-use VAT, regularizations, filing periodicity

All text from `DL 102/2008 [anexo4]` (the Código do IVA as republished; `[anexo12]` is the RITI and
is not used here), read from `data/dre.sqlite3` with `tools/show_article.py`.

## (1) What is formalized
* **Special exemption regime (arts. 52-A, 53, 54, 55, 58)**, vigor 2025-03-29:
  the 15 000 € threshold of art. 53 n.º 1 (previous civil year), the in-year 25 % tolerance of
  art. 58 n.º 2 b) / n.º 4 b) ("excedido em mais de 25 %" → tax due "a partir do momento" the
  tolerance is exceeded), the year-end exit of art. 58 n.º 2 a) / 4 a), re-entry by January
  declaration (art. 54 n.º 2), and the 5-year lock after opting out (art. 55 n.ºs 3–4).
  `exemptPart` splits one year's operations into exempt / taxed under the two readings of
  "a partir do momento"; `step` is the year-to-year state machine.
* **Flat-rate farmers (art. 59-B n.ºs 2, 6)**, vigor 2025-03-29: 6 % compensation, not paid below 10 €.
* **Small retailers (art. 60 n.ºs 1, 2, 6, 7, 8)**, vigor 2025-03-29: 25 % coefficient on input VAT,
  50 000 € purchases, 90 % retail test, 250 € services cap.
* **Deduction (art. 21 n.º 1 b), art. 22 n.ºs 5–7, art. 23 n.ºs 1 b), 4, 8)**: fuel percentages,
  refund thresholds, the *pro rata* percentage "arredondado para a centésima imediatamente superior".
* **Regularizations of capital goods (art. 24 n.ºs 1–4, 7; art. 25 n.º 1; art. 26 n.º 1)**:
  5-pp trigger, the (deduction made − hypothetical deduction)/5 or /20 annual adjustment, the 250 €
  trigger of the real-allocation method, and art. 25's "proportional to the years missing".
* **Filing periodicity and deadlines (art. 41 n.ºs 1, 7, 10)**, vigor 2026-11-06: monthly iff the
  previous year's turnover ≥ 650 000 €; day 20 of the 2.º month after the period; June / Q2 → 20 Sept.
* **Bad debts (art. 78 n.º 8 a), b), d), e); art. 78-A n.º 2 b); art. 78-B n.º 4; art. 78-D n.º 1)**:
  the 750 / 6 000 / 8 000 / 10 000 / 150 000 € thresholds.

Units (Law.Common): money in integer cents, rates in milli-percent. Pro rata percentages are whole
percentage points (art. 23 n.º 8 rounds them to an integer percentage).

## (2) FINDINGS
* **Art. 58 n.º 4 b), "a partir do momento em que esse limiar seja excedido em mais de 25 %"**:
  only the reading in which the operation that crosses 18 750 € is itself taxed makes the tolerance a
  real cap: then exempt turnover in any year is ≤ 18 750 € (`exempt_incl_bound`, for every sequence
  of operations). Under the reading where tax is due only on *later* operations, a single invoice of
  any size is wholly exempt (`exempt_excl_unbounded`). The readings agree whenever the year stays
  within the tolerance (`exempt_readings_agree`). `excede25_iff`: the tolerance is exactly 18 750 €.
* **The regime is memoryless across years** (`step_memoryless`): absent an opt-out lock, whether a
  taxpayer who always claims the exemption is exempt next year depends only on this year's
  turnover (≤ 15 000 €), whatever the current regime — the 25 % tolerance creates no cross-year
  hysteresis, and exit (58 n.º 2 a)) and re-entry (53 n.º 1 + 54 n.º 2) thresholds are exact
  complements. `run_always_exempt`: turnovers ≤ 15 000 € every year keep the exemption forever.
  `lock_blocks`: inside the art. 55 lock, no turnover gives the exemption back.
* **The "five years" lock of art. 55 n.ºs 3–4 is really between 5 and 6 years** (`lock_ge_five_years`,
  `lock_le_six_years`, `lock_jan2_almost_six`, `lock_dec31_five_years_one_day`): because the return
  can only be declared in January of a year *after* the one in which the 5 years end and takes
  effect on 1 January, the actual stay is ≥ 1 826 days for every option date, and opting on
  2 January costs almost a full sixth year while opting on 31 December costs 5 years and 1 day.
* **Flat-rate farmers** (`forfait_paid_iff`): the 10 € floor of 59-B n.º 6 means no compensation
  unless qualifying sales are ≥ 166,67 €; with the 25 % tolerance (inclusive reading) compensation
  is ≤ 1 125 € (`forfait_le_1125`).
* **Small retailers** (`retail_beats_normal_iff`): for a single rate, the art. 60 tax (25 % of input
  VAT) is ≤ the normal-regime tax iff sales ≥ 1,25 × purchases — the regime presumes a 25 % markup
  and favours exactly the retailers whose markup exceeds it. `retail_tax_le`: before n.º 2 credits
  the art. 60 tax never exceeds 2 875 € (50 000 € × 23 % × 25 %).
* **Pro rata, art. 23 n.ºs 4 & 8**: `proRata_spec` (it is the ceiling of 100·num/den),
  `proRata_le_100`, `proRata_ge`, `proRata_lt_add_one` (rounding adds < 1 pp, never removes),
  `proRata_mono_num`, `proRata_anti_den` (more exempt turnover never raises it), `deduction_bounds`
  (the rounded deduction exceeds the exact proportional one by less than 1 % of the VAT).
  "centésima imediatamente superior" read *strictly* (always go to the next hundredth) is incoherent:
  a fully taxed business would deduct 101 % (`strict_full_101`) and one with no deductible operations
  1 % (`strict_zero_1`), contradicting art. 20 n.º 1; so the provision must mean the ceiling.
* **Rounding interacts with art. 24's 5-pp trigger** (`rounding_flips_trigger`): one cent more of
  taxed turnover (80 000 € → 80 000,01 € taxed, of 100 000 € → 100 000,01 €) moves the percentage
  from 80 % to 81 % and fires the trigger against a 76 % acquisition-year percentage.
* **Art. 24 n.º 3 sign** ("o montante assim obtido é subtraído à dedução efectuada"; "a diferença
  positiva ou negativa … a quantia a pagar ou a dedução complementar"): reading A (deduction made −
  hypothetical, positive → pay) makes the net deduction after the period equal to the average of the
  per-year effective percentages (`netA_eq`), hence exactly right for a constant new percentage
  (`netA_constant`) and within 4 pp of the true average (`netA_close`). Reading B (hypothetical −
  made, positive → pay) is wrong for every constant new percentage that triggers the rule
  (`netB_wrong`; non-constant paths are not covered) and can make a business
  deduct 200 % of the VAT (`netB_absurd`).
* **Art. 25 agrees with art. 24** (`art25_eq_art24`): "proportional to the number of years missing
  to complete the 5 (20) years", counting the year of change, is exactly the total that art. 24 n.º 3
  (reading A) would give an asset whose percentage moves from 0 to 100 that year, for every period
  length; the reading that does not count the year of change disagrees (`art25_R2_disagrees`).
* **The two regularization triggers of art. 24 are not equivalent** (`trigger_real_weaker`,
  `trigger_real_stronger`, `triggers_agree_band`): 5 pp (n.º 1) vs 250 € of deductible VAT (n.º 4)
  coincide (for whole-point changes) only for assets carrying between 5 000 € and 6 250 € of VAT.
* **Art. 22 n.º 6** (`refund6_readings_agree`): whether "desde que … igual ou superior a 25 €" also
  governs the "crédito exceder 3000 €" branch is harmless — both readings coincide.
  `refund_mono`: refund eligibility is monotone in the credit.
* **Art. 41 deadlines** (`june_july_same_deadline`): n.º 10 moves June to 20 September — the same
  day as July's return; deadlines remain non-decreasing in the period (`deadline_mono`), the
  quarterly deadline is that of the quarter's last month (`deadline_quarter`), and the lag from the
  end of the period ranges from 48 days (January, common year) to 82 days (June)
  (`deadline_lag_bounds`). `annualization_ambiguous`: n.º 7's "convertido num volume de negócios
  anual correspondente" does not say whether by days or months; a business that started on 31 January
  with 600 000 € in that year is monthly the next year if annualized by days or by complete months
  (11), quarterly if January counts as a whole month (12). (In the start year itself n.º 8 uses the
  taxpayer's forecast instead; the example concerns the following year.)
* **Fuel, art. 21 n.º 1 b)** (`gasoline_gap`): the 50 % rule excludes gasoline but the full-deduction
  exception includes it, so gasoline jumps 0 → 100 % with the vehicle class while diesel goes 50 → 100 %.
* **Bad debts**: `smallDebt_redundant` — art. 78 n.º 8 a) and art. 78-A n.º 2 b) state the same
  test (≤ 750 €, more than 6 months, final-consumer debtor); `debt_bands_partition` — 78 n.º 8 a)
  and b)/e) bands tile (0, 8 000 €) with no gap or overlap at 750 €; 8 000 € itself is out.

## (3) Deliberately left out
* The non-monetary conditions (exports, EX numbers, cessation impediments of art. 56, art. 59
  dispensations, art. 64/66 administrative powers); working-day deadlines (15 dias úteis) need a
  holiday calendar; arts. 78-B/78-C procedures beyond the thresholds.
* Rounding of VAT amounts to cents: amounts are kept exact (pro rata deduction in 1/100 cent,
  art. 24 adjustments ×5·100 or ×N·100).
* The definition of turnover (art. 52-B) is taken as an input number.
-/

namespace Law.IVA.Regimes

/-! ## A. Special exemption regime (arts. 53, 54, 55, 58) -/

/-- Source: DL 102/2008 [anexo4] art. 53 n.º 1 (vigor 2025-03-29)
"não tenham atingido, no ano civil anterior, um volume de negócios anual em território nacional
superior a 15 000 (euro)". In cents. -/
def limiar53 : Int := 1500000

/-- Entry condition (turnover of the previous year).
Source: DL 102/2008 [anexo4] art. 53 n.º 1 (vigor 2025-03-29) -/
def elegivel53 (tAnterior : Int) : Bool := decide (tAnterior ≤ limiar53)

/-- Year-end exit. Source: DL 102/2008 [anexo4] art. 58 n.º 2 a) (vigor 2025-03-29)
"No ano civil anterior tiverem atingido um volume de negócios … superior ao limiar de isenção". -/
def sai58a (tAnterior : Int) : Bool := decide (tAnterior > limiar53)

/-- In-year exit. Source: DL 102/2008 [anexo4] art. 58 n.º 2 b) (vigor 2025-03-29)
"No ano civil em curso, o referido limiar de isenção for excedido em mais de 25 %". -/
def excede25 (t : Int) : Bool := decide (t * 100 > limiar53 * 125)

theorem excede25_iff (t : Int) : excede25 t = true ↔ t > 1875000 := by
  simp [excede25, limiar53]; omega

/-- Entry (53 n.º 1) and exit (58 n.º 2 a)) are exact complements: no turnover is both or neither. -/
theorem entry_exit_complement (t : Int) : elegivel53 t = !sai58a t := by
  simp only [elegivel53, sai58a]
  by_cases h : t ≤ limiar53
  · have : ¬ t > limiar53 := by omega
    simp [h, this]
  · have : t > limiar53 := by omega
    simp [h, this]

/-- Exempt part of one year's operations (listed in order), for a taxpayer exempt on 1 January;
`acc` is the turnover already made. Source: DL 102/2008 [anexo4] art. 58 n.º 4 b) (vigor 2025-03-29)
"a partir do momento em que esse limiar de isenção seja excedido em mais de 25 %".
`incl = true`: the operation that crosses the tolerance is already taxed;
`incl = false`: tax is due only on the operations after it. -/
def exemptPart (incl : Bool) : Int → List Int → Int
  | _, [] => 0
  | acc, x :: xs =>
    if excede25 (acc + x) then (if incl then 0 else x) else x + exemptPart incl (acc + x) xs

/-- FINDING (inclusive reading): exempt turnover in a year never exceeds 18 750 €. -/
theorem exempt_incl_bound : ∀ (ops : List Int) (acc : Int), acc ≤ 1875000 →
    acc + exemptPart true acc ops ≤ 1875000 := by
  intro ops
  induction ops with
  | nil => intro acc h; simp [exemptPart]; omega
  | cons x xs ih =>
    intro acc h
    simp only [exemptPart]
    split
    · simp; omega
    · rename_i hx
      have : ¬ (acc + x > 1875000) := by rw [← excede25_iff]; simpa using hx
      have := ih (acc + x) (by omega); omega

/-- FINDING (exclusive reading): a single invoice of any amount is wholly exempt. -/
theorem exempt_excl_unbounded (x : Int) : exemptPart false 0 [x] = x := by
  simp only [exemptPart]; split <;> simp

/-- Sum of a list of operations. -/
def total : List Int → Int
  | [] => 0
  | x :: xs => x + total xs

/-- The readings agree (and everything is exempt) when the year stays within the tolerance. -/
theorem exempt_readings_agree : ∀ (ops : List Int) (acc : Int),
    (∀ x ∈ ops, 0 ≤ x) → acc + total ops ≤ 1875000 →
    exemptPart true acc ops = total ops ∧ exemptPart false acc ops = total ops := by
  intro ops
  induction ops with
  | nil => intro acc _ _; simp [exemptPart, total]
  | cons x xs ih =>
    intro acc hnn h
    have hx : 0 ≤ x := hnn x (by simp)
    have hxs : ∀ y ∈ xs, 0 ≤ y := fun y hy => hnn y (by simp [hy])
    have htot : 0 ≤ total xs := by
      clear ih hnn h
      induction xs with
      | nil => simp [total]
      | cons z zs ihz =>
        simp only [total]
        have := hxs z (by simp); have := ihz (fun y hy => hxs y (by simp [hy])); omega
    simp only [total] at h
    have hne : excede25 (acc + x) = false := by
      cases hc : excede25 (acc + x)
      · rfl
      · have := (excede25_iff _).1 hc; omega
    have := ih (acc + x) hxs (by omega)
    simp only [exemptPart, hne, total]
    simp [this.1, this.2]

/-! ### Year-to-year state machine -/

/-- State on 1 January: exempt or not, and the first year in which a return to the exemption may
take effect after an opt-out (0 if no lock). -/
structure St where
  isento : Bool
  regresso : Nat
  deriving DecidableEq, Repr

/-- Transition from year `y` (turnover `t`) to year `y+1`, for a taxpayer who claims the exemption
whenever allowed (`quer`).
Source: DL 102/2008 [anexo4] art. 58 n.º 2 a), n.º 4 a) (exit from 1 Jan of the next year);
art. 53 n.º 1 and art. 54 n.º 2 ("só pode ser apresentada durante o mês de Janeiro do ano seguinte
… produzindo efeitos a partir de 1 de Janeiro do ano da apresentação"); art. 55 n.º 4 (lock)
(vigor 2025-03-29). -/
def step (y : Nat) (s : St) (t : Int) (quer : Bool) : St :=
  if s.isento then (if sai58a t then ⟨false, 0⟩ else s)
  else if quer && elegivel53 t && decide (s.regresso ≤ y + 1) then ⟨true, 0⟩ else s

/-- FINDING: without a lock, next year's status depends only on this year's turnover. -/
theorem step_memoryless (y : Nat) (s : St) (t : Int) (h : s.regresso ≤ y + 1) :
    (step y s t true).isento = decide (t ≤ 1500000) := by
  unfold step
  cases hs : s.isento <;> simp [sai58a, elegivel53, limiar53, h] <;> split <;> simp_all <;> omega

/-- Inside the art. 55 lock, no turnover restores the exemption. -/
theorem lock_blocks (y : Nat) (s : St) (t : Int) (q : Bool) (hn : s.isento = false)
    (h : s.regresso > y + 1) : (step y s t q).isento = false := by
  unfold step
  have : ¬ s.regresso ≤ y + 1 := by omega
  simp [hn, this]

/-- Run the machine from year `y`, returning the status for each following year. -/
def run (y : Nat) (s : St) : List Int → List Bool
  | [] => []
  | t :: ts => let s' := step y s t true; s'.isento :: run (y + 1) s' ts

/-- FINDING: turnover ≤ 15 000 € every year keeps an exempt taxpayer exempt forever. -/
theorem run_always_exempt : ∀ (ts : List Int) (y : Nat) (s : St), s.isento = true →
    (∀ t ∈ ts, t ≤ 1500000) → ∀ b ∈ run y s ts, b = true := by
  intro ts
  induction ts with
  | nil => intro _ _ _ _ b hb; simp [run] at hb
  | cons t ts ih =>
    intro y s hs hall b hb
    have ht := hall t (by simp)
    have hf : sai58a t = false := by simp [sai58a, limiar53]; omega
    have hst : step y s t true = s := by simp [step, hs, hf]
    simp only [run, hst, List.mem_cons] at hb
    rcases hb with hb | hb
    · simp [hb, hs]
    · exact ih (y + 1) s hs (fun t' h' => hall t' (by simp [h'])) b hb

/-- After a year above 15 000 € an exempt taxpayer is taxed next year (whatever it wants). -/
theorem exit_next_year (y : Nat) (s : St) (t : Int) (q : Bool) (hs : s.isento = true)
    (ht : t > 1500000) : (step y s t q).isento = false := by
  have : sai58a t = true := by simp [sai58a, limiar53]; omega
  simp [step, hs, this]

/-! ### The art. 55 lock in days -/

/-- Year whose 1 January is the earliest effective return after opting for taxation on date `d`.
Source: DL 102/2008 [anexo4] art. 55 n.º 3 ("permanecer … durante um período de, pelo menos, cinco
anos") and n.º 4 ("só pode ser apresentada durante o mês de Janeiro de um dos anos seguintes àquele
em que se tiver completado o prazo …, produzindo efeitos a partir de 1 de Janeiro do ano da sua
apresentação") (vigor 2025-03-29). The 5 years run from the option date (n.º 2: effects "a partir
da data da sua apresentação") and are completed in year `d.y + 5` (the anniversary). If instead the
option day itself is counted, an option made on 1 January ends on 31 December of `d.y + 4` and the
return is one year earlier (exactly 5 years); every other option date is unaffected, and the lower
bound `lock_ge_five_years` (1 826 days) still holds for that case. -/
def returnDate (d : Date) : Date := ⟨d.y + 6, 1, 1⟩

/-- Days actually spent in the taxed regime. -/
def lockDays (d : Date) : Nat := (returnDate d).toDays - d.toDays

/-- FINDING: the stay is always at least 5 × 365 + 1 days. -/
theorem lock_ge_five_years (d : Date) (hy : 1 ≤ d.y) (hm1 : 1 ≤ d.m) (hm : d.m ≤ 12)
    (hd : 1 ≤ d.d) (hd2 : d.d ≤ 31) : lockDays d ≥ 1826 := by
  obtain ⟨y, m, dd⟩ := d
  simp only [lockDays, returnDate, Date.toDays] at *
  split <;> split <;> omega

/-- FINDING: and at most 6 × 365 + 2 days. -/
theorem lock_le_six_years (d : Date) (hy : 1 ≤ d.y) (hm1 : 1 ≤ d.m) (hm : d.m ≤ 12)
    (hd : 1 ≤ d.d) : lockDays d ≤ 2192 := by
  obtain ⟨y, m, dd⟩ := d
  simp only [lockDays, returnDate, Date.toDays] at *
  split <;> split <;> omega

theorem lock_jan2_almost_six : lockDays ⟨2026, 1, 2⟩ = 2190 := by decide
theorem lock_dec31_five_years_one_day : lockDays ⟨2026, 12, 31⟩ = 1827 := by decide

/-! ## B. Flat-rate farmers (art. 59-B) -/

/-- Compensation in 10⁻⁵ cent. Source: DL 102/2008 [anexo4] art. 59-B n.º 2 (vigor 2025-03-29)
"aplicação de uma taxa de 6 % sobre o total das transmissões de bens e das prestações de serviços". -/
def forfait (s : Int) : Int := s * 6000

/-- Source: DL 102/2008 [anexo4] art. 59-B n.º 6 (vigor 2025-03-29)
"Não há lugar ao pagamento da compensação quando o montante calculado seja inferior a (euro) 10". -/
def forfaitPaid (s : Int) : Bool := decide (forfait s ≥ 1000 * 100000)

/-- FINDING: compensation is paid iff qualifying sales are at least 166,67 €. -/
theorem forfait_paid_iff (s : Int) : forfaitPaid s = true ↔ s ≥ 16667 := by
  simp [forfaitPaid, forfait]; omega

/-- FINDING: within the exemption regime (inclusive reading of 58 n.º 4 b)), compensation on a
year's exempt sales is at most 1 125 €. -/
theorem forfait_le_1125 (ops : List Int) :
    forfait (exemptPart true 0 ops) ≤ 112500 * 100000 := by
  have := exempt_incl_bound ops 0 (by omega)
  simp [forfait]; omega

/-! ## C. Small retailers (art. 60) -/

/-- Source: DL 102/2008 [anexo4] art. 60 n.º 1 (vigor 2025-03-29)
"não tenham tido no ano civil anterior um volume de compras superior a (euro) 50 000". -/
def limiar60 : Int := 5000000

/-- Retail test. Source: DL 102/2008 [anexo4] art. 60 n.º 6 (vigor 2025-03-29)
"cujo volume de compras de bens destinados a venda sem transformação atinja pelo menos 90 % do
volume de compras". -/
def retalhista (comprasRevenda comprasTotal : Int) : Bool :=
  decide (comprasRevenda * 100 ≥ comprasTotal * 90)

/-- Eligibility (numeric part). Source: DL 102/2008 [anexo4] art. 60 n.ºs 1, 6, 8 (vigor 2025-03-29)
(n.º 8: "prestações de serviços não isentas de valor anual superior a (euro) 250" exclude). -/
def elegivel60 (comprasRevenda comprasTotal servicos : Int) : Bool :=
  retalhista comprasRevenda comprasTotal && decide (comprasTotal ≤ limiar60) && decide (servicos ≤ 25000)

/-- Tax due, in 10⁻⁵ cent, from the input VAT (in cents) on goods for resale (`ivaRev`), on
materials for transformation (`ivaMat`) and on investment / own-use goods (`ivaInv`).
Source: DL 102/2008 [anexo4] art. 60 n.º 1 ("aplicam um coeficiente de 25 % ao valor do imposto
suportado nas aquisições de bens destinados a vendas sem transformação"), n.º 7 ("acrescem 25 % do
imposto suportado nessa aquisição"), n.º 2 ("é deduzido o valor do imposto suportado na aquisição
… de bens de investimento") (vigor 2025-03-29). -/
def imposto60 (ivaRev ivaMat ivaInv : Int) : Int :=
  ivaRev * 25000 + ivaMat * 25000 - ivaInv * 100000

/-- Normal regime, single rate `r`, sales `s`, purchases `p` (cents): `r·(s − p)` in 10⁻⁵ cent. -/
def impostoNormal (r s p : Int) : Int := r * s - r * p

/-- FINDING: art. 60 is no worse than the normal regime iff sales ≥ 1,25 × purchases.
(Input VAT `r·p` is in 10⁻⁵ cent here, so the art. 60 tax is in 10⁻¹⁰ cent and the normal tax is
scaled by 10⁵ to match.) -/
theorem retail_beats_normal_iff (r s p : Int) (hr : 0 < r) :
    imposto60 (r * p) 0 0 ≤ impostoNormal r s p * 100000 ↔ 5 * p ≤ 4 * s := by
  simp only [imposto60, impostoNormal]
  constructor
  · intro h
    have h2 : r * (5 * p) ≤ r * (4 * s) := by
      have e1 : r * (5 * p) = 5 * (r * p) := by rw [Int.mul_left_comm]
      have e2 : r * (4 * s) = 4 * (r * s) := by rw [Int.mul_left_comm]
      rw [e1, e2]; omega
    exact Int.le_of_mul_le_mul_left h2 hr
  · intro h
    have h2 : r * (5 * p) ≤ r * (4 * s) := Int.mul_le_mul_of_nonneg_left h (by omega)
    have e1 : r * (5 * p) = 5 * (r * p) := by rw [Int.mul_left_comm]
    have e2 : r * (4 * s) = 4 * (r * s) := by rw [Int.mul_left_comm]
    rw [e1, e2] at h2; omega

/-- FINDING: before the n.º 2 credit, the art. 60 tax is at most 2 875 € (all input VAT at ≤ 23 %
on ≤ 50 000 € of purchases). -/
theorem retail_tax_le (cr cm ir im : Int)
    (hcap : cr + cm ≤ limiar60) (hir : ir * 100 ≤ cr * 23) (him : im * 100 ≤ cm * 23) :
    imposto60 ir im 0 ≤ 287500 * 100000 := by
  simp [imposto60, limiar60] at *; omega

/-! ## D. Deduction: fuel (art. 21), refunds (art. 22), pro rata (art. 23) -/

inductive Fuel | gasoleo | gpl | gasNatural | biocombustivel | gasolina
  deriving DecidableEq, Repr

/-- Deductible share (milli-percent) of VAT on fuel.
Source: DL 102/2008 [anexo4] art. 21 n.º 1 b) (vigor 2025-01-01): "com exceção das aquisições de
gasóleo, de gases de petróleo liquefeitos (GPL), gás natural e biocombustíveis, cujo imposto é
dedutível na proporção de 50 %, a menos que se trate dos bens a seguir indicados, caso em que o
imposto relativo aos consumos de gasóleo, gasolina, GPL, gás natural e biocombustíveis é totalmente
dedutível" (i)–v): heavy passenger vehicles, public transport, machines, tractors, > 3 500 kg).
`veiculoListado` abstracts the list; note that item iii) names only machines "consumidoras de
gasóleo, GPL, gás natural ou biocombustíveis" (plus registered machines), so for gasoline the
`true` case is narrower than for diesel — not modelled. -/
def fuelDed (f : Fuel) (veiculoListado : Bool) : Int :=
  if veiculoListado then 100000 else
  match f with
  | .gasolina => 0
  | _ => 50000

/-- FINDING: gasoline jumps 0 → 100 % with the vehicle class, every other fuel 50 → 100 %. -/
theorem gasoline_gap (f : Fuel) :
    fuelDed f true - fuelDed f false = (if f = .gasolina then 100000 else 50000) := by
  cases f <;> decide

/-- Refund after 12 months. Source: DL 102/2008 [anexo4] art. 22 n.º 5 (vigor 2013-01-01)
"Se, passados 12 meses …, persistir crédito a favor do sujeito passivo superior a (euro) 250". -/
def refund5 (cred : Int) (meses : Nat) : Bool := decide (meses ≥ 12) && decide (cred > 25000)

/-- Early refund, reading A: the 25 € floor governs only the special situations.
Source: DL 102/2008 [anexo4] art. 22 n.º 6 (vigor 2013-01-01) "quando se verifique a cessação de
actividade ou passe a enquadrar-se … desde que o valor do reembolso seja igual ou superior a (euro)
25, bem como quando o crédito a seu favor exceder (euro) 3000". -/
def refund6A (cred : Int) (especial : Bool) : Bool :=
  (especial && decide (cred ≥ 2500)) || decide (cred > 300000)

/-- Reading B: the 25 € floor governs both branches. -/
def refund6B (cred : Int) (especial : Bool) : Bool :=
  (especial || decide (cred > 300000)) && decide (cred ≥ 2500)

/-- FINDING: the scope ambiguity of the 25 € floor is harmless. -/
theorem refund6_readings_agree (cred : Int) (e : Bool) : refund6A cred e = refund6B cred e := by
  cases e <;> simp [refund6A, refund6B] <;> omega

def refund (cred : Int) (meses : Nat) (especial : Bool) : Bool :=
  refund5 cred meses || refund6A cred especial

theorem refund_mono (c c' : Int) (m : Nat) (e : Bool) (h : c ≤ c') :
    refund c m e = true → refund c' m e = true := by
  cases e <;> simp [refund, refund5, refund6A] <;> omega

/-- Guarantee may be required. Source: DL 102/2008 [anexo4] art. 22 n.º 7 (vigor 2013-01-01)
"quando a quantia a reembolsar exceder (euro) 30 000". -/
def garantia (q : Int) : Bool := decide (q > 3000000)

/-- Pro rata percentage: num/den "arredondado para a centésima imediatamente superior", read as
the ceiling of 100·num/den. Source: DL 102/2008 [anexo4] art. 23 n.º 4 (fraction) and n.º 8
("o quociente da fracção é arredondado para a centésima imediatamente superior") (vigor 1900-01-01). -/
def proRata (n d : Nat) : Nat := (100 * n + d - 1) / d

/-- Strict reading: always the *next* hundredth. -/
def proRataStrict (n d : Nat) : Nat := 100 * n / d + 1

theorem proRata_spec (n d : Nat) (hd : 0 < d) :
    100 * n ≤ d * proRata n d ∧ d * proRata n d < 100 * n + d := by
  have h1 := Nat.div_add_mod (100 * n + d - 1) d
  have h2 := Nat.mod_lt (100 * n + d - 1) hd
  simp only [proRata]; omega

/-- Rounding never lowers the percentage. -/
theorem proRata_ge (n d : Nat) (hd : 0 < d) : 100 * n ≤ d * proRata n d := (proRata_spec n d hd).1

/-- Rounding adds less than one percentage point. -/
theorem proRata_lt_add_one (n d : Nat) (hd : 0 < d) : d * proRata n d < 100 * n + d :=
  (proRata_spec n d hd).2

theorem proRata_le_100 (n d : Nat) (hd : 0 < d) (h : n ≤ d) : proRata n d ≤ 100 := by
  have := (proRata_spec n d hd).2
  have h3 : d * proRata n d < d * 101 := by omega
  have := Nat.lt_of_mul_lt_mul_left h3
  omega

theorem proRata_zero (d : Nat) (hd : 0 < d) : proRata 0 d = 0 := by
  have := (proRata_spec 0 d hd).2
  have h3 : d * proRata 0 d < d * 1 := by omega
  have := Nat.lt_of_mul_lt_mul_left h3
  omega

theorem proRata_full (d : Nat) (hd : 0 < d) : proRata d d = 100 := by
  have := (proRata_spec d d hd).1
  have h1 := proRata_le_100 d d hd (Nat.le_refl d)
  have h3 : d * 100 ≤ d * proRata d d := by omega
  have := Nat.le_of_mul_le_mul_left h3 hd
  omega

theorem proRata_mono_num (n n' d : Nat) (h : n ≤ n') : proRata n d ≤ proRata n' d := by
  unfold proRata; exact Nat.div_le_div_right (by omega)

/-- Adding operations without deduction right (a larger denominator) never raises the percentage. -/
theorem proRata_anti_den (n d d' : Nat) (hd : 0 < d) (h : d ≤ d') :
    proRata n d' ≤ proRata n d := by
  have s1 := proRata_spec n d hd
  have s2 := proRata_spec n d' (by omega)
  generalize proRata n d = p at *
  generalize proRata n d' = p' at *
  apply Classical.byContradiction
  intro hc
  obtain ⟨k, hk⟩ : ∃ k, p' = p + 1 + k := ⟨p' - p - 1, by omega⟩
  subst hk
  have e : d' * (p + 1 + k) = d' * p + d' + d' * k := by
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]
  have m1 : d * p ≤ d' * p := Nat.mul_le_mul_right p h
  omega

/-- Deduction (in 1/100 cent) of VAT `iva` (cents) at the pro rata percentage. -/
def deducao (iva n d : Nat) : Nat := iva * proRata n d

/-- FINDING: the rounded deduction is at least the exact proportional one and exceeds it by less
than 1 % of the VAT: `100·iva·n/d ≤ deducao < 100·iva·n/d + iva`. -/
theorem deduction_bounds (iva n d : Nat) (hd : 0 < d) (h0 : 0 < iva) :
    iva * (100 * n) ≤ d * deducao iva n d ∧ d * deducao iva n d < iva * (100 * n) + iva * d := by
  have ⟨s1, s2⟩ := proRata_spec n d hd
  unfold deducao
  have e : d * (iva * proRata n d) = iva * (d * proRata n d) := Nat.mul_left_comm _ _ _
  rw [e]
  constructor
  · exact Nat.mul_le_mul_left iva s1
  · have := Nat.mul_lt_mul_of_pos_left s2 h0
    rw [Nat.mul_add] at this; exact this

/-- FINDING: the strict reading gives 101 % to a fully taxed business … -/
theorem strict_full_101 (d : Nat) (hd : 0 < d) : proRataStrict d d = 101 := by
  simp [proRataStrict, Nat.mul_div_cancel _ hd]

/-- … and 1 % to a business with no deductible operations. -/
theorem strict_zero_1 (d : Nat) : proRataStrict 0 d = 1 := by simp [proRataStrict]

/-- The strict reading is never below the ceiling reading and exceeds it by at most 1 point. -/
theorem strict_vs_ceiling (n d : Nat) (hd : 0 < d) :
    proRata n d ≤ proRataStrict n d ∧ proRataStrict n d ≤ proRata n d + 1 := by
  have ⟨s1, s2⟩ := proRata_spec n d hd
  have h1 := Nat.div_add_mod (100 * n) d
  have h2 := Nat.mod_lt (100 * n) hd
  simp only [proRataStrict]
  generalize proRata n d = p at *
  generalize 100 * n / d = q at *
  constructor
  · apply Classical.byContradiction; intro hc
    have : d * (q + 2) ≤ d * p := Nat.mul_le_mul_left d (by omega)
    rw [Nat.mul_add] at this; omega
  · apply Classical.byContradiction; intro hc
    have : d * (p + 1) ≤ d * q := Nat.mul_le_mul_left d (by omega)
    rw [Nat.mul_add] at this; omega

/-- Art. 24 n.º 1 trigger: "uma diferença, para mais ou para menos, igual ou superior a cinco
pontos percentuais". Source: DL 102/2008 [anexo4] art. 24 n.º 1 (vigor 2025-03-29) -/
def trig (p0 pt : Int) : Bool := decide (pt - p0 ≥ 5 ∨ p0 - pt ≥ 5)

/-- FINDING: one cent of extra taxed turnover (numerator *and* denominator grow by 1 cent: 80 000 €
of taxed turnover out of 100 000 € → 80 000,01 € out of 100 000,01 €) moves the rounded percentage
from 80 % to 81 % and, for an acquisition-year percentage of 76 %, fires the 5-pp trigger of
art. 24 n.º 1 that did not fire one cent earlier. -/
theorem rounding_flips_trigger :
    proRata 8000000 10000000 = 80 ∧ proRata 8000001 10000001 = 81 ∧
    trig 76 (proRata 8000000 10000000) = false ∧
    trig 76 (proRata 8000001 10000001) = true := by decide

/-! ## E. Regularization of capital goods (arts. 24, 25) -/

/-- Effective percentage of year `t`: the new one if the trigger fires, else the original. -/
def eff (p0 pt : Int) : Int := if trig p0 pt then pt else p0

/-- Annual payment (positive) or complementary deduction (negative), scaled by `N·100`, reading A:
(deduction made − hypothetical deduction), positive → "quantia a pagar".
Source: DL 102/2008 [anexo4] art. 24 n.º 3 a)–c) (vigor 2025-03-29) "O montante assim obtido é
subtraído à dedução efectuada …; A diferença positiva ou negativa divide-se por 5 ou por 20, …
sendo o resultado a quantia a pagar ou a dedução complementar". -/
def payA (iva p0 pt : Int) : Int := if trig p0 pt then iva * (p0 - pt) else 0

/-- Reading B: (hypothetical − made), positive → pay. -/
def payB (iva p0 pt : Int) : Int := if trig p0 pt then iva * (pt - p0) else 0

def sumL (f : Int → Int) : List Int → Int
  | [] => 0
  | x :: xs => f x + sumL f xs

/-- Net deduction after the period, scaled by `N·100` (`N` = length of the list of years:
5 for movables, n.º 1, 20 for immovables, n.º 2). -/
def netA (iva p0 : Int) (ps : List Int) : Int := (ps.length : Int) * (iva * p0) - sumL (payA iva p0) ps
def netB (iva p0 : Int) (ps : List Int) : Int := (ps.length : Int) * (iva * p0) - sumL (payB iva p0) ps

theorem netA_eq (iva p0 : Int) : ∀ ps : List Int,
    netA iva p0 ps = sumL (fun pt => iva * eff p0 pt) ps := by
  intro ps
  induction ps with
  | nil => simp [netA, sumL]
  | cons x xs ih =>
    simp only [netA, sumL, List.length_cons] at *
    have hx : payA iva p0 x = iva * p0 - iva * eff p0 x := by
      unfold payA eff; split <;> simp [Int.mul_sub]
    rw [hx]
    have : ((xs.length + 1 : Nat) : Int) * (iva * p0) = (xs.length : Int) * (iva * p0) + iva * p0 := by
      push_cast; rw [Int.add_mul, Int.one_mul]
    rw [this]; omega

theorem sumL_replicate (f : Int → Int) (a : Int) : ∀ n : Nat,
    sumL f (List.replicate n a) = (n : Int) * f a := by
  intro n; induction n with
  | zero => simp [sumL]
  | succ k ih => simp only [List.replicate_succ, sumL, ih]; push_cast; rw [Int.add_mul, Int.one_mul]; omega

theorem sumL_append (f : Int → Int) (xs ys : List Int) :
    sumL f (xs ++ ys) = sumL f xs + sumL f ys := by
  induction xs with
  | nil => simp [sumL]
  | cons x xs ih => simp [sumL, ih]; omega

/-- FINDING: reading A is exact for a constant new percentage over the whole period. -/
theorem netA_constant (iva p0 p' : Int) (N : Nat) :
    netA iva p0 (List.replicate N p') = (N : Int) * (iva * eff p0 p') := by
  rw [netA_eq, sumL_replicate]

/-- FINDING: for a constant new percentage over the whole period, reading B misses the correct net
deduction whenever the rule triggers and there is VAT at stake. (Only constant paths are covered.) -/
theorem netB_wrong (iva p0 p' : Int) (N : Nat) (hN : 0 < N) (hiva : iva ≠ 0)
    (ht : trig p0 p' = true) :
    netB iva p0 (List.replicate N p') ≠ (N : Int) * (iva * p') := by
  simp only [netB, sumL_replicate, List.length_replicate, payB, ht, if_true]
  intro h
  have hN' : (N : Int) ≠ 0 := by omega
  have h2 : (N : Int) * (iva * p0 - iva * (p' - p0)) = (N : Int) * (iva * p') := by
    rw [Int.mul_sub]; exact h
  have h3 := Int.eq_of_mul_eq_mul_left hN' h2
  rw [Int.mul_sub] at h3
  have h4 : iva * (p0 - p') = 0 := by rw [Int.mul_sub]; omega
  rcases Int.mul_eq_zero.1 h4 with h5 | h5
  · exact hiva h5
  · simp [trig] at ht; omega

/-- FINDING: under reading B a business going from 100 % to 0 % ends up deducting 200 % of the VAT
(net scaled by 5·100 = 500). -/
theorem netB_absurd (iva : Int) :
    netB iva 100 (List.replicate 5 0) = 2 * (5 * (iva * 100)) := by
  simp only [netB, sumL_replicate, List.length_replicate, payB]
  simp [trig]; omega

/-- FINDING: reading A ends within 4 pp of the true average percentage (VAT ≥ 0). -/
theorem netA_close (iva p0 : Int) (hiva : 0 ≤ iva) : ∀ ps : List Int,
    netA iva p0 ps - sumL (fun pt => iva * pt) ps ≤ (ps.length : Int) * (4 * iva) ∧
    sumL (fun pt => iva * pt) ps - netA iva p0 ps ≤ (ps.length : Int) * (4 * iva) := by
  intro ps
  rw [netA_eq]
  induction ps with
  | nil => simp [sumL]
  | cons x xs ih =>
    simp only [sumL, List.length_cons]
    have : ((xs.length + 1 : Nat) : Int) * (4 * iva) = (xs.length : Int) * (4 * iva) + 4 * iva := by
      push_cast; rw [Int.add_mul, Int.one_mul]
    rw [this]
    have hx : iva * eff p0 x - iva * x ≤ 4 * iva ∧ iva * x - iva * eff p0 x ≤ 4 * iva := by
      unfold eff; split
      · omega
      · rename_i h
        simp [trig] at h
        rw [← Int.mul_sub, ← Int.mul_sub]
        have a1 : iva * (p0 - x) ≤ iva * 4 := Int.mul_le_mul_of_nonneg_left (by omega) hiva
        have a2 : iva * (x - p0) ≤ iva * 4 := Int.mul_le_mul_of_nonneg_left (by omega) hiva
        rw [Int.mul_comm iva 4] at a1 a2; exact ⟨a1, a2⟩
    omega

/-- Art. 25 n.º 1 a)/b), scaled by `N·100`: the deduction of VAT `iva` on a capital good whose
period is `N` years (5 or 20), when the change happens `k` years after the start of use, is
"proporcional ao número de anos que faltem para completar o período" — reading R1 counts the year
of change: `(N − k)/N`. Source: DL 102/2008 [anexo4] art. 25 n.º 1 a), b) (vigor 1900-01-01) -/
def art25R1 (iva : Int) (N k : Nat) : Int := iva * 100 * ((N : Int) - k)

/-- Reading R2: the year of change is not counted, `(N − k − 1)/N`. -/
def art25R2 (iva : Int) (N k : Nat) : Int := iva * 100 * ((N : Int) - k - 1)

/-- The percentage path of a good used in exempt operations (0 %) for `k` years and in taxed
operations (100 %) from the year of change on. -/
def path (N k : Nat) : List Int := List.replicate k 0 ++ List.replicate (N - k) 100

/-- FINDING: art. 25 (reading R1) gives exactly what art. 24 n.º 3 (reading A) would give. -/
theorem art25_eq_art24 (iva : Int) (N k : Nat) (hk : k ≤ N) :
    netA iva 0 (path N k) = art25R1 iva N k := by
  rw [netA_eq, path, sumL_append, sumL_replicate, sumL_replicate]
  simp only [eff, trig, art25R1]
  simp
  have : ((N - k : Nat) : Int) = (N : Int) - k := by omega
  rw [this, Int.mul_comm (iva * 100)]

theorem art25_R2_disagrees (iva : Int) (N k : Nat) (hiva : iva ≠ 0) :
    art25R1 iva N k ≠ art25R2 iva N k := by
  simp only [art25R1, art25R2]
  intro h
  have h2 : iva * 100 * ((N : Int) - k) - iva * 100 * ((N : Int) - k - 1) = 0 := by omega
  rw [← Int.mul_sub] at h2
  have : (N : Int) - k - ((N : Int) - k - 1) = 1 := by omega
  rw [this, Int.mul_one] at h2; omega

/-- Real-allocation trigger: "alteração do IVA dedutível … igual ou superior a (euro) 250"
for VAT `v` (cents) and change `Δ` in whole percentage points.
Source: DL 102/2008 [anexo4] art. 24 n.º 4 (vigor 2025-03-29) -/
def trigReal (v Δ : Int) : Bool := decide (v * Δ ≥ 2500000 ∨ v * Δ ≤ -2500000)

def trigPR (Δ : Int) : Bool := decide (Δ ≥ 5 ∨ Δ ≤ -5)

/-- Exclusion. Source: DL 102/2008 [anexo4] art. 24 n.º 7 (vigor 2025-03-29)
"não são aplicáveis aos bens do activo imobilizado de valor unitário inferior a (euro) 2500". -/
def regularizavel (valor : Int) : Bool := decide (valor ≥ 250000)

/-- FINDING: for assets with less than 5 000 € of VAT, a 5-pp change triggers under n.º 1 but not
under n.º 4. -/
theorem trigger_real_weaker (v : Int) (hv0 : 0 ≤ v) (hv : v < 500000) :
    trigPR 5 = true ∧ trigReal v 5 = false := by
  simp [trigPR, trigReal]; omega

/-- … and for assets with ≥ 6 250 € of VAT a 4-pp change triggers under n.º 4 but not under n.º 1. -/
theorem trigger_real_stronger (v : Int) (hv : 625000 ≤ v) :
    trigPR 4 = false ∧ trigReal v 4 = true := by
  simp [trigPR, trigReal]; omega

/-- For whole-point changes the triggers agree exactly on the band [5 000 €, 6 250 €). -/
theorem triggers_agree_band (v : Int) (hv0 : 0 ≤ v) :
    (∀ Δ : Int, trigPR Δ = trigReal v Δ) ↔ (500000 ≤ v ∧ v < 625000) := by
  constructor
  · intro h
    have h5 := h 5; have h4 := h 4
    simp [trigPR, trigReal] at h5 h4; omega
  · intro ⟨h1, h2⟩ Δ
    simp only [trigPR, trigReal, decide_eq_decide]
    by_cases hp : Δ ≥ 5
    · have : v * 5 ≤ v * Δ := Int.mul_le_mul_of_nonneg_left hp hv0
      omega
    by_cases hn : Δ ≤ -5
    · have : v * Δ ≤ v * (-5) := Int.mul_le_mul_of_nonneg_left hn hv0
      omega
    have a : v * Δ ≤ v * 4 := Int.mul_le_mul_of_nonneg_left (by omega) hv0
    have b : v * (-4) ≤ v * Δ := Int.mul_le_mul_of_nonneg_left (by omega) hv0
    omega

/-- Art. 26 n.º 1: annual 1/20 of the deduction made, for immovables not used for business.
Source: DL 102/2008 [anexo4] art. 26 n.º 1 (vigor 1900-01-01) "dá lugar à regularização anual de
1/20 da dedução efectuada". Scaled by 20. -/
def reg26 (ded : Int) (anosNaoUso : Nat) : Int := ded * anosNaoUso

/-- Over the 20-year period art. 26 can never claw back more than the deduction made. -/
theorem reg26_le (ded : Int) (a : Nat) (h : 0 ≤ ded) (ha : a ≤ 20) : reg26 ded a ≤ 20 * ded := by
  unfold reg26
  have : ded * (a : Int) ≤ ded * 20 := Int.mul_le_mul_of_nonneg_left (by omega) h
  rw [Int.mul_comm ded 20] at this; exact this

/-! ## F. Periodicity and deadlines (art. 41) -/

/-- Source: DL 102/2008 [anexo4] art. 41 n.º 1 a)/b), n.º 2, n.º 6 (vigor 2026-11-06):
monthly if "volume de negócios igual ou superior a 650 000 (euro) no ano civil anterior", by option,
for the monthly-refund register, or for fuel sellers. -/
def mensal (vnAnterior : Int) (opcao registoReembolso combustiveis : Bool) : Bool :=
  decide (vnAnterior ≥ 65000000) || opcao || registoReembolso || combustiveis

theorem mensal_mono (v v' : Int) (o r c : Bool) (h : v ≤ v') :
    mensal v o r c = true → mensal v' o r c = true := by
  unfold mensal
  by_cases hv : v ≥ 65000000
  · have : v' ≥ 65000000 := by omega
    simp [this]
  · have e : decide (v ≥ 65000000) = false := by simp [hv]
    rw [e]; intro h'; simp at h'; simp
    rcases h' with (h' | h') | h' <;> simp [h']

/-- Deadline of the monthly return for month `m` of year `y`.
Source: DL 102/2008 [anexo4] art. 41 n.º 1 a) ("Até ao dia 20 do 2.º mês seguinte àquele a que
respeitam as operações") and n.º 10 ("relativas ao mês de junho … devem ser enviadas até 20 de
setembro") (vigor 2026-11-06). -/
def prazoMensal (y m : Nat) : Date :=
  if m = 6 then ⟨y, 9, 20⟩ else if m + 2 ≤ 12 then ⟨y, m + 2, 20⟩ else ⟨y + 1, m + 2 - 12, 20⟩

/-- Quarterly return, quarter `q ∈ {1..4}`.
Source: DL 102/2008 [anexo4] art. 41 n.º 1 b) ("Até ao dia 20 do 2.º mês seguinte ao trimestre")
and n.º 10 ("relativas ao segundo trimestre, devem ser enviadas até 20 de setembro"). -/
def prazoTrimestral (y q : Nat) : Date :=
  if q = 2 then ⟨y, 9, 20⟩ else if 3 * q + 2 ≤ 12 then ⟨y, 3 * q + 2, 20⟩ else ⟨y + 1, 3 * q + 2 - 12, 20⟩

theorem deadline_quarter (y q : Nat) (h1 : 1 ≤ q) (h4 : q ≤ 4) :
    prazoTrimestral y q = prazoMensal y (3 * q) := by
  unfold prazoTrimestral prazoMensal
  by_cases hq : q = 2
  · subst hq; simp
  · have : 3 * q ≠ 6 := by omega
    simp [hq, this]

/-- FINDING: June and July returns share the deadline (20 September). -/
theorem june_july_same_deadline (y : Nat) : prazoMensal y 6 = prazoMensal y 7 := by
  simp [prazoMensal]

theorem deadline_mono (y m m' : Nat) (h1 : 1 ≤ m) (h : m ≤ m') (h12 : m' ≤ 12) :
    (prazoMensal y m).key ≤ (prazoMensal y m').key := by
  unfold prazoMensal Date.key
  split <;> split <;> (try split) <;> (try split) <;> simp_all <;> omega

/-- Last day of month `m` of year `y`. -/
def fimMes (y m : Nat) : Date := ⟨y, m, Date.daysInMonth y m⟩

/-- FINDING: the lag between the end of the month and the deadline is between 48 and 82 days. -/
theorem deadline_lag_bounds (y m : Nat) (hy : 1 ≤ y) (h1 : 1 ≤ m) (h12 : m ≤ 12) :
    48 ≤ (prazoMensal y m).toDays - (fimMes y m).toDays ∧
    (prazoMensal y m).toDays - (fimMes y m).toDays ≤ 82 := by
  have : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
    m = 11 ∨ m = 12 := by omega
  rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp [prazoMensal, fimMes, Date.toDays, Date.daysInMonth] <;> (try split) <;> omega

theorem lag_extremes : (prazoMensal 2027 1).toDays - (fimMes 2027 1).toDays = 48 ∧
    (prazoMensal 2027 6).toDays - (fimMes 2027 6).toDays = 82 := by decide

/-- Annualization by days. Source: DL 102/2008 [anexo4] art. 41 n.º 7 (vigor 2026-11-06)
"sempre que o volume de negócios respeitar a uma fracção do ano, é convertido num volume de
negócios anual correspondente". -/
def anualDias (vn : Int) (dias : Nat) : Int := vn * 365 / dias
/-- Annualization by months, counting the month of start as a whole month. -/
def anualMesesInc (vn : Int) (mesInicio : Nat) : Int := vn * 12 / (13 - mesInicio)
/-- Annualization by months, counting only complete months. -/
def anualMesesExc (vn : Int) (mesInicio : Nat) : Int := vn * 12 / (12 - mesInicio)

/-- FINDING: start on 31 January (335 days left in 2027), 600 000 € turnover: monthly by days and
by complete months, quarterly when January counts as a month. -/
theorem annualization_ambiguous :
    (Date.toDays ⟨2027, 12, 31⟩ + 1 - Date.toDays ⟨2027, 1, 31⟩ = 335) ∧
    anualDias 60000000 335 ≥ 65000000 ∧ anualMesesExc 60000000 1 ≥ 65000000 ∧
    anualMesesInc 60000000 1 < 65000000 := by decide

/-! ## G. Bad debts (arts. 78, 78-A, 78-B, 78-D) -/

/-- Source: DL 102/2008 [anexo4] art. 78 n.º 8 a) (vigor 2015-01-01) "O valor do crédito não seja
superior a (euro) 750, IVA incluído, a mora do pagamento se prolongue para além de seis meses e o
devedor seja particular ou sujeito passivo que realize exclusivamente operações isentas". -/
def a78_8a (cred : Int) (moraMeses : Nat) (devedorFinal : Bool) : Bool :=
  decide (cred ≤ 75000) && decide (moraMeses > 6) && devedorFinal

/-- Source: DL 102/2008 [anexo4] art. 78-A n.º 2 b) (vigor 2020-04-01) "O crédito esteja em mora há
mais de seis meses …, o valor do mesmo não seja superior a (euro) 750, IVA incluído, e o devedor
seja particular ou sujeito passivo que realize exclusivamente operações isentas". -/
def a78A_2b (cred : Int) (moraMeses : Nat) (devedorFinal : Bool) : Bool :=
  decide (moraMeses > 6) && decide (cred ≤ 75000) && devedorFinal

theorem smallDebt_redundant (c : Int) (m : Nat) (f : Bool) : a78_8a c m f = a78A_2b c m f := by
  unfold a78_8a a78A_2b
  generalize decide (c ≤ 75000) = a
  generalize decide (m > 6) = b
  cases a <;> cases b <;> rfl

/-- Band of 78 n.º 8 b) and e): "superiores a (euro) 750 e inferiores a (euro) 8000, IVA incluído".
Source: DL 102/2008 [anexo4] art. 78 n.º 8 b), e) (vigor 2015-01-01) -/
def banda78be (cred : Int) : Bool := decide (75000 < cred ∧ cred < 800000)

/-- Source: DL 102/2008 [anexo4] art. 78 n.º 8 d) (vigor 2015-01-01) "inferiores a (euro) 6000". -/
def banda78d (cred : Int) : Bool := decide (cred < 600000)

/-- The a) and b)/e) bands tile (0, 8 000 €) without gap or overlap; 8 000 € itself is excluded. -/
theorem debt_bands_partition (c : Int) (h : 0 < c) :
    (decide (c ≤ 75000) && banda78be c) = false ∧
    (decide (c < 800000) = (decide (c ≤ 75000) || banda78be c)) := by
  unfold banda78be
  by_cases h1 : c ≤ 75000
  · have : ¬ (75000 < c ∧ c < 800000) := by omega
    have h2 : c < 800000 := by omega
    simp [h1, h2]
  · by_cases h2 : c < 800000
    · have : 75000 < c ∧ c < 800000 := by omega
      simp [h1, h2, this]
    · simp [h1, h2]

/-- Tacit outcome of a prior-authorization request after four months of silence.
Source: DL 102/2008 [anexo4] art. 78-B n.º 2 ("findo o qual se considera indeferido") and n.º 4
("créditos … inferiores a (euro) 150 000, IVA incluído, por fatura, … considerado deferido")
(vigor 2020-04-01). -/
def tacitoDeferido (credPorFatura : Int) : Bool := decide (credPorFatura < 15000000)

/-- Who may certify. Source: DL 102/2008 [anexo4] art. 78-D n.º 1 a)/b) (vigor 2021-01-01):
ROC or independent certified accountant when the regularization "não exceda 10 000 (euro) por
pedido", otherwise ROC only. -/
def ccPodeCertificar (regularizacao : Int) : Bool := decide (regularizacao ≤ 1000000)

/-- Silence is consent below 150 000 € per invoice and refusal from 150 000 € up: the AT's inaction
flips at exactly that point, and the certification rule (10 000 € of *VAT*) is a different
threshold on a different quantity — at 23 % VAT a 150 000 € invoice carries ≈ 28 049 € of VAT. -/
theorem thresholds_78B_78D (c : Int) :
    (tacitoDeferido c = true ↔ c < 15000000) ∧
    (ccPodeCertificar (c * 23 / 123) = true → c < 5347832) := by
  simp [tacitoDeferido, ccPodeCertificar]; omega

end Law.IVA.Regimes
