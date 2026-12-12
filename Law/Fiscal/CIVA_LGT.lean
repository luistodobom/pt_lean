import Law.Common

/-!
# CIVA (remaining articles), regime de IVA de caixa, and LGT procedure / indirect assessment

## (1) What is formalized (all text from `data/dre.sqlite3`, via `tools/show_article.py`)

**Código do IVA** — `DL 102/2008 [anexo4]` (consolidated base text; articles already cited in
`Law/IVA/*` are not re-cited, except art. 23 n.ºs 4/8 and art. 41 n.º 1, which are *re-stated*
locally because the findings below compare them with other articles):
* art. 9 n.ºs 20, 22, 27 e), 29, 39 — the formal (numeric / cross-reference) parts of the exemptions;
* art. 16 n.ºs 2 e), f), 3, 5, 6, 10 — taxable amount (commission, margin, barter, inclusions and
  exclusions, related parties);
* art. 22 n.ºs 8, 14, 15, 17 — refund deadlines and the monthly-refund register;
* art. 27 n.ºs 1, 2, 3, 10 — payment deadlines; art. 28 n.ºs 1, 3 a)/b), 4, 10 b), 11 a)/c);
* art. 29 n.º 1 f), h) — annual declaration and supplier map; art. 40 n.º 1 a)/b) — simplified
  invoices; art. 36 n.ºs 1 a)/b), 2, 3 and art. 38 n.º 1 — invoicing deadlines (business days);
* art. 87 n.º 6, art. 88 n.ºs 1, 2 — corrections and assessment *ex officio*; art. 80-A n.ºs 2–3.

**Regime de IVA de caixa** — `DL 71/2013 [anexo]` arts. 1 n.ºs 1, 3, 4; 2 n.ºs 1–3; 3 n.ºs 1–3;
3-A n.º 1; 4 n.ºs 1–5; 5 n.ºs 1, 3, 4.

**Lei Geral Tributária** — `DL 398/1998 [anexo]`: art. 19 n.ºs 5, 6, 8, 10, 12, 15, 16 (tax domicile,
representative); art. 63-B n.ºs 1, 4, 5, 6 (bank secrecy); art. 68 n.ºs 2, 4, 6, 7, 8, 10, 11, 15,
16, 22 (binding rulings); art. 78 n.ºs 1, 4, 6 (revision); art. 87 n.º 1 c), e), f), n.º 2;
art. 89-A n.ºs 1, 2 a), 4, 5 a) (manifestations of wealth); art. 91 n.ºs 1, 3, 5, 6, 7, 9;
art. 92 n.º 2; art. 93 n.ºs 2, 3; art. 94 n.ºs 1, 3, 6.

Units (`Law.Common`): money in integer cents, rates in milli-percent; day numbers are
`Date.toDays`; months are indexed `12·year + (month − 1)`. "Business day" = Monday–Friday
(public holidays ignored). UC and RMMG are parameters.

**The table of LGT art. 89-A n.º 4 is not in the DB** (the consolidated text, and every amending
act in the DB, reads "(ver documento original)" / "(ver tabela no documento original)"). Its rows are
therefore a *parameter* (threshold, coefficient), and every theorem about it holds for all rows.

## (2) FINDINGS
* **IVA payment vs. filing (41 n.º 1 vs 27 n.º 1, 41 n.º 10 vs 27 n.º 10)**: for every month and
  every quarter the payment deadline falls exactly 5 days after the filing deadline, including the
  June / Q2 extension to 20/25 September (`pay_five_days_after_filing_monthly`,
  `pay_five_days_after_filing_quarterly`) — the two articles were amended consistently. (Once both
  are transcribed this is a transcription check, not a deep fact: the two definitions share their
  case split and differ only in the day, 20 vs 25.)
* **Refunds (22 n.º 8)**: the ordinary deadline ("até ao fim do 2.º mês seguinte") lies between 59 and
  91 days after the request, for every valid request date (`refund_ordinary_bounds`); hence the
  monthly-register deadline (30 days) is always strictly earlier (`monthly_register_faster`).
* **Invoices (36 n.º 1)**: the 5th business day after any day is 5–7 calendar days later
  (`fifth_business_day_bounds`); the intra-EU-services deadline of 36 n.º 1 b) (15th of the next
  month) is always strictly later than the general one of 36 n.º 1 a) (`intraEU_invoice_later`).
* **Art. 9 n.º 22 with art. 23 n.º 8**: although the pro rata is rounded *up* to a whole percentage,
  "não seja superior a 10 %" holds for the rounded figure iff it holds for the exact fraction
  (`grupo_autonomo_rounding_harmless`) — the rounding never excludes a group.
* **Art. 16 n.º 10 (related parties)**: in case b) (exempt operation) and in case c) *for a taxed
  operation*, the substitution of normal value never *raises* the seller's deduction percentage
  (`art16_10b_prorata_not_up`, `art16_10c_prorata_not_up`). But c) does not require the operation
  to be taxed: for an overpriced *exempt* operation of a partial-deduction seller, c) lowers the
  denominator and *raises* the pro rata (`art16_10c_exempt_prorata_up`), so the anti-inflation
  coherence holds only for taxed operations. Modelling choice: the operation enters the art. 23
  n.º 4 fraction at its art. 16 taxable amount. The substituted base always lies between price and
  normal value (`art16_10_between`).
* **Art. 88 n.º 1 vs art. 41 n.º 1**: the *ex officio* minimum doubles at the 650 000 € periodicity
  threshold (`oficiosa_min_cliff`), for every RMMG. Modelling choice: the a)/b) class is read from
  turnover alone; the monthly option of 41 n.º 2 and the forced-monthly cases of 41 n.º 6 (and
  22 n.º 15) are not modelled.
* **Art. 29 n.º 1 h)**: the generic "15.º dia do 7.º mês posterior" rule reproduces 15 July for
  calendar-year taxpayers, for every year (`annual_decl_rules_agree`).
* **IVA de caixa**: (i) the State pre-finances buyers outside the regime for at most 12 months and
  exactly 12 when the invoice is never paid (`caixa_gap_le_12`, `caixa_gap_unpaid`) — whereas a
  buyer inside the regime deducts exactly when the supplier owes (art. 3 n.ºs 1–2 mirror art. 2
  n.ºs 1–3; `caixa_buyer_inside_no_gap` holds by construction, recorded for contrast). Months are
  whole; partial receipts (exigibility "pelo montante recebido") are not modelled; (ii) the two-year
  lock of 4 n.º 2 + "Findo o prazo" of 4 n.º 3 (communication only after the lock) makes the minimum
  *voluntary* stay 25 months for monthly filers and 27 for quarterly filers (`caixa_min_stay`,
  attained: `caixa_min_stay_attained`); forced exits under art. 5 can end the stay earlier; (iii) for the return lock of
  4 n.º 4, the reading that counts the partial year of exit is incoherent with "pelo menos, dois
  anos" — it gives < 24 months whenever the exit is not in January (`reentry_partial_year_short`),
  while counting only complete years always gives ≥ 24 (`reentry_full_years_ok`); (iv) reading
  "ano civil anterior" of 1 n.º 1 relative to the *effect* year makes eligibility undecidable at
  the October option date: two monthly turnover histories identical up to October differ in
  eligibility (`effect_year_reading_undetermined`), while the option-year reading is determined by
  the months before the option (`eligO_determined`); (v) the cross-reference of
  5 n.º 1 b) to "n.º 2 do artigo 1.º" (which excludes no operation) makes that duty trigger only for a
  taxpayer with no operations at all (`caixa_5_1b_literal_vacuous`); the n.º 3 reading is live.
* **LGT 19 (representative)**: n.º 16 protects the "representative or electronic address" invariant
  against the taxpayer cancelling the electronic address (`cancel_preserves`), but the
  representative's own renunciation (n.ºs 9–10) breaks it (`renuncia_breaks`).
* **LGT 63-B**: every LGT 87 n.º 1 f) case (where 89-A n.º 11 *requires* a bank investigation) has a
  bank-secrecy waiver ground under 63-B n.º 1 c) (`art87f_has_bank_ground`). This is a
  cross-reference check, true by construction: 63-B n.º 1 c) names 87 n.º 1 f) expressly and the
  field `acrescimo87f` is set to the 87 f) predicate.
* **LGT 68 (binding rulings)**: if an urgent request is downgraded under n.º 10 and the 150 days run
  from the request, an urgent request is never answered later than an ordinary one
  (`urgent_fallback_A_never_later`, immediate from the definitions); if they run from the downgrade,
  the urgent requester can wait up to 180 days when the downgrade is the n.º 6 refusal of urgency
  (`urgent_fallback_B_later`), 185 days when it follows non-payment of the fee within the 5 days of
  n.º 6 (`urgent_fallback_B_fee_later`); the "especial complexidade técnica" notice of n.º 10 has no
  time limit in art. 68, so under reading B that delay is unbounded. The reduced fee band of n.º 22 is exactly half of the
  n.º 7 band, but overlaps it, so a reduced-band SME may lawfully pay 5× a full-band minimum
  (`fee_band_half`, `fee_bands_overlap`).
* **LGT 78 n.º 4**: "nos três anos posteriores ao do acto" lasts between 1095 and 1460 days
  depending on the date of the act (`injustice_window_bounds`).
* **LGT 87 n.º 1 e)**: the "três anos consecutivos" branch is implied by the "três anos durante um
  período de cinco" branch (`consec_imp_window`); hence if the start-of-activity exception applied
  only to the first branch it would be inert (`startup_exception_inert_if_narrow`) — the coherent
  reading applies it to both (`startup_exception_effective_if_wide`).
* **LGT 89-A n.ºs 1, 4**: taxable income is **non-monotone** in declared income: declaring one cent
  less than ⌈70 % P⌉ raises the taxable income to P (`imputed_cliff`), a jump of more than 30 % of
  P minus one cent; the alternative "relative to the declared income" reading of n.º 1 is strictly
  wider (`trigger_readings`). For every table row the padrão jumps from 0 to coef·threshold at the
  threshold (`row_cliff`, immediate from the row model) and is monotone in the asset value
  (`row_mono`). Modelling choice: a row is a fixed (threshold, coefficient) pair; a row whose
  coefficient varies with the years since acquisition is covered year by year.
  **Double counting (n.º 2 a) × n.º 4)**: if assessments of consecutive years are cumulated, one
  acquisition is counted 4 times in its 4th year and 16 asset-years in total over 7 years
  (`cumulative_mult_peak`, `cumulative_mult_total`, `cumulative_support`).
* **LGT 87 f) / 89-A n.º 5 a)**: cliff at 100 000 €: one cent more makes the whole increase taxable
  when nothing is declared (`art87f_cliff`). (`n2_choice_not_dominant` only shows that the
  difference method of 87 n.º 2 and the table method are not ordered when the table padrão is a free
  parameter — with the table absent from the DB, nothing sharper can be said.)
* **LGT 91–92 (revision of indirect assessment)**: with an 8-day notice from the designation, the
  "15 dias" of 91 n.º 3 counted from the request leaves the AT only 7 of its 8 days
  (`meeting_from_request_needs_7`); counted from designation and with 92 n.º 2's 30 days counted
  from the request, the worst lawful path (second meeting + 5 days for written observations)
  overruns (`revision_overrun_if_start_request`); counting the 30 days from the first meeting
  always fits (`revision_fits_if_start_meeting`). The 8-day notice of 91 n.º 5 cannot apply to the
  5th-day second meeting of n.º 6: the notice would have to precede the absence that causes it
  (`second_meeting_notice_impossible`).

## (3) Deliberately left out
The qualitative exemptions of CIVA art. 9 (the activity lists), art. 16 n.ºs 4, 7–9, 11–15 (except
as noted), art. 36 n.ºs 4–17 (invoice contents), art. 37, 80-B (no numeric content; of 80-A only
the 30 days of n.º 3 are modelled), 81–83 (cross-references only); public
holidays; rounding of cents (the statutes do not say how); LGT 90 (qualitative criteria); the
89-A n.º 4 table values (absent from the DB); CPPT deadlines referred to by LGT 78 n.º 1
(reclamação: a parameter).
-/

namespace Law.Fiscal.CIVA_LGT
open Law Law.Date

/-! ## 0. Calendar helpers (business days, months) -/

/-- Monday–Friday (weekday `(n + 2) % 7` as in `Law.Common`). -/
def isBiz (n : Nat) : Bool := (n + 2) % 7 < 5
def nextBiz (n : Nat) : Nat := if isBiz (n + 1) then n + 1 else if isBiz (n + 2) then n + 2 else n + 3
/-- The `k`-th business day after day number `n`. -/
def bizAfter (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextBiz (bizAfter n k)

theorem nextBiz_add7 (n : Nat) : nextBiz (n + 7) = nextBiz n + 7 := by
  unfold nextBiz isBiz
  have h1 : (n + 7 + 1 + 2) % 7 = (n + 1 + 2) % 7 := by omega
  have h2 : (n + 7 + 2 + 2) % 7 = (n + 2 + 2) % 7 := by omega
  simp only [h1, h2]; split <;> (try split) <;> omega

theorem bizAfter_add7 (n k : Nat) : bizAfter (n + 7) k = bizAfter n k + 7 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [bizAfter, ih, nextBiz_add7]

theorem bizAfter_shift (r q k : Nat) : bizAfter (r + 7 * q) k = bizAfter r k + 7 * q := by
  induction q with
  | zero => simp
  | succ q ih => rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega, bizAfter_add7, ih]; omega

theorem fifth_small : ∀ r, r < 7 → r + 5 ≤ bizAfter r 5 ∧ bizAfter r 5 ≤ r + 7 := by decide

/-- FINDING: the 5th business day after any day is 5 to 7 calendar days later. -/
theorem fifth_business_day_bounds (n : Nat) : n + 5 ≤ bizAfter n 5 ∧ bizAfter n 5 ≤ n + 7 := by
  have hn : n = n % 7 + 7 * (n / 7) := by omega
  rw [hn, bizAfter_shift]
  have := fifth_small (n % 7) (Nat.mod_lt _ (by decide))
  omega

/-- The result is always a business day. -/
theorem bizAfter_isBiz (n k : Nat) (hk : 0 < k) : isBiz (bizAfter n k) = true := by
  cases k with
  | zero => omega
  | succ k =>
    simp only [bizAfter, nextBiz]
    generalize bizAfter n k = m
    unfold isBiz
    split <;> (try split) <;> simp_all <;> omega

/-- Month `m` plus two (year rollover). -/
def plus2 (y m : Nat) : Nat × Nat := if m + 2 ≤ 12 then (y, m + 2) else (y + 1, m + 2 - 12)
/-- Month `m` plus one. -/
def plus1 (y m : Nat) : Nat × Nat := if m + 1 ≤ 12 then (y, m + 1) else (y + 1, m + 1 - 12)

theorem toDays_hi (y m d : Nat) (h : 3 ≤ m) :
    toDays ⟨y, m, d⟩ = 365 * y + y / 4 - y / 100 + y / 400 + (153 * (m - 3) + 2) / 5 + (d - 1) := by
  simp only [toDays]; rw [if_neg (by omega), if_neg (by omega)]
theorem toDays_lo (y m d : Nat) (h : m ≤ 2) :
    toDays ⟨y, m, d⟩ = 365 * (y - 1) + (y - 1) / 4 - (y - 1) / 100 + (y - 1) / 400
      + (153 * (m + 9) + 2) / 5 + (d - 1) := by
  simp only [toDays]; rw [if_pos h, if_pos h]
theorem feb_len (y : Nat) (hy : 1 ≤ y) :
    toDays ⟨y, 3, 1⟩ = toDays ⟨y, 2, 1⟩ + daysInMonth y 2 := by
  rw [toDays_hi _ _ _ (by omega), toDays_lo _ _ _ (by omega)]
  simp only [Nat.reduceSub, Nat.reduceMul, Nat.reduceAdd, Nat.reduceDiv, daysInMonth, isLeap]
  obtain ⟨k, rfl⟩ : ∃ k, y = k + 1 := ⟨y - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have a4 : (k + 1) / 4 = k / 4 + (if (k + 1) % 4 = 0 then 1 else 0) := by split <;> omega
  have a100 : (k + 1) / 100 = k / 100 + (if (k + 1) % 100 = 0 then 1 else 0) := by split <;> omega
  have a400 : (k + 1) / 400 = k / 400 + (if (k + 1) % 400 = 0 then 1 else 0) := by split <;> omega
  have : k / 100 ≤ k / 4 := by omega
  rw [a4, a100, a400]
  by_cases h4 : (k + 1) % 4 = 0 <;> by_cases h100 : (k + 1) % 100 = 0 <;>
    by_cases h400 : (k + 1) % 400 = 0 <;> simp [h4, h100, h400] <;> omega
theorem month_step (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (hy : 1 ≤ y) :
    toDays ⟨(plus1 y m).1, (plus1 y m).2, 1⟩ = toDays ⟨y, m, 1⟩ + daysInMonth y m := by
  by_cases h : m = 2
  · subst h; simp only [plus1]; simp only [Nat.reduceAdd, Nat.reduceLeDiff, if_true]; exact feb_len y hy
  by_cases h12 : m = 12
  · subst h12; simp only [plus1, daysInMonth]; simp only [Nat.reduceAdd, Nat.reduceLeDiff, if_false]
    rw [toDays_lo _ _ _ (by omega), toDays_hi _ _ _ (by omega)]; simp
  by_cases h1' : m = 1
  · subst h1'; simp only [plus1, daysInMonth]; simp only [Nat.reduceAdd, Nat.reduceLeDiff, if_true]
    rw [toDays_lo _ _ _ (by omega), toDays_lo _ _ _ (by omega)]
  have hle : m + 1 ≤ 12 := by omega
  simp only [plus1, hle, if_true]
  rw [toDays_hi _ _ _ (by omega), toDays_hi _ _ _ (by omega)]
  have : m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 := by omega
  rcases this with h | h | h | h | h | h | h | h | h <;> subst h <;> simp [daysInMonth] <;> omega
theorem toDays_d (y m d : Nat) : toDays ⟨y, m, d⟩ = toDays ⟨y, m, 1⟩ + (d - 1) := by
  by_cases h : m ≤ 2
  · rw [toDays_lo _ _ _ h, toDays_lo _ _ _ h]; omega
  · rw [toDays_hi _ _ _ (by omega), toDays_hi _ _ _ (by omega)]; omega
theorem plus1_valid (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (hy : 1 ≤ y) :
    1 ≤ (plus1 y m).2 ∧ (plus1 y m).2 ≤ 12 ∧ 1 ≤ (plus1 y m).1 := by
  unfold plus1; split <;> simp <;> omega
theorem three_months (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    59 ≤ daysInMonth (plus1 y m).1 (plus1 y m).2 +
      daysInMonth (plus1 (plus1 y m).1 (plus1 y m).2).1 (plus1 (plus1 y m).1 (plus1 y m).2).2 ∧
    daysInMonth y m + daysInMonth (plus1 y m).1 (plus1 y m).2 +
      daysInMonth (plus1 (plus1 y m).1 (plus1 y m).2).1 (plus1 (plus1 y m).1 (plus1 y m).2).2 ≤ 92 := by
  have : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
    m = 11 ∨ m = 12 := by omega
  rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp [plus1, daysInMonth] <;> (try split) <;> omega
theorem toDays_3years (y m d : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (h3 : 1 ≤ d) (h4 : d ≤ 31) (hy : 1 ≤ y) :
    toDays ⟨y, m, d⟩ + 1095 ≤ toDays ⟨y + 3, 12, 31⟩ ∧ toDays ⟨y + 3, 12, 31⟩ ≤ toDays ⟨y, m, d⟩ + 1460 := by
  rw [toDays_hi (y+3) 12 31 (by omega)]
  by_cases h : m ≤ 2
  · rw [toDays_lo _ _ _ h]
    have : (153 * (m + 9) + 2) / 5 ≥ 306 := by omega
    have : (153 * (m + 9) + 2) / 5 ≤ 337 := by omega
    omega
  · rw [toDays_hi _ _ _ (by omega)]
    have : (153 * (m - 3) + 2) / 5 ≤ 275 := by omega
    omega

/-! ## 1. CIVA art. 9 — formal parts of the exemptions -/

/-- Pro rata (re-stated locally): the fraction of art. 23 n.º 4 "arredondado para a centésima
imediatamente superior" = ⌈100·num/den⌉ in whole percent.
Source: DL 102/2008 [anexo4] art. 23 n.º 4 and n.º 8 (vigor 1900-01-01). -/
def proRata (num den : Nat) : Nat := (100 * num + den - 1) / den

/-- "considera-se que os membros do grupo autónomo ainda exercem uma actividade isenta, desde que a
percentagem de dedução determinada nos termos do artigo 23.º não seja superior a 10 %".
Source: DL 102/2008 [anexo4] art. 9 n.º 22 (vigor 2024-01-01). -/
def grupoAutonomoIsento (num den : Nat) : Bool := decide (proRata num den ≤ 10)

/-- FINDING: the upward rounding of art. 23 n.º 8 never excludes a group whose exact percentage is
≤ 10 %, nor admits one above it. -/
theorem grupo_autonomo_rounding_harmless (num den : Nat) (hd : 0 < den) :
    grupoAutonomoIsento num den = true ↔ 100 * num ≤ 10 * den := by
  unfold grupoAutonomoIsento proRata
  simp only [decide_eq_true_eq]
  constructor
  · intro h
    have := Nat.div_lt_iff_lt_mul hd |>.mp (show (100 * num + den - 1) / den < 11 by omega)
    omega
  · intro h
    apply Nat.lt_succ_iff.mp
    apply (Nat.div_lt_iff_lt_mul hd).mpr
    omega

/-- Truncation would be a different rule: it admits 10.5 %. -/
theorem grupo_truncation_differs : (100 * 21) / 200 ≤ 10 ∧ grupoAutonomoIsento 21 200 = false := by
  decide

/-- Exemption numbers whose regular activity allows occasional fund-raising exemption.
Source: DL 102/2008 [anexo4] art. 9 n.º 20 (vigor 2024-01-01) "nos termos dos n.os 2), 6), 7), 8),
9), 10), 12), 13), 14) e 19) deste artigo". -/
def fundraisingRefs : List Nat := [2, 6, 7, 8, 9, 10, 12, 13, 14, 19]
/-- Revoked numbers of art. 9 in the consolidated text: "25) (Revogada.)", "33) (Revogada.)".
Source: DL 102/2008 [anexo4] art. 9 n.ºs 25, 33 (vigor 2024-01-01). -/
def art9Revoked : List Nat := [25, 33]

/-- Every cross-reference of n.º 20 (and n.º 39 → n.º 13) points to a number in force. -/
theorem art9_refs_live : (13 :: fundraisingRefs).all (fun n => n ≤ 39 && !art9Revoked.contains n) := by
  decide

/-- Source: DL 102/2008 [anexo4] art. 9 n.º 27 e) (vigor 2024-01-01): titles representing operations
on immovables are excluded "quando efectuadas por um prazo inferior a 20 anos". -/
def tituloImovelIsento (prazoAnos : Nat) : Bool := decide (prazoAnos ≥ 20)

/-- Source: DL 102/2008 [anexo4] art. 9 n.º 39 (vigor 2024-01-01): free admission of companions of a
person with "grau de incapacidade permanente ... igual ou superior a 60 %" (milli-percent). -/
def acompanhanteIsento (gratuito : Bool) (incapacidade : Int) : Bool :=
  gratuito && decide (incapacidade ≥ 60000)

/-- Lease of immovables: exempt unless one of the five exceptions a)–e).
Source: DL 102/2008 [anexo4] art. 9 n.º 29 (vigor 2024-01-01). -/
def locacaoIsenta (alojamento estacionamento equipamento cofres exposicoes : Bool) : Bool :=
  !(alojamento || estacionamento || equipamento || cofres || exposicoes)

theorem locacao_exception_decisive (a b c d e : Bool) :
    locacaoIsenta a b c d e = true ↔ (a = false ∧ b = false ∧ c = false ∧ d = false ∧ e = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-! ## 2. CIVA art. 16 — taxable amount -/

/-- Commission: "o preço de venda acordado pelo comissário, diminuído da comissão, e o preço de
compra acordado pelo comissário, aumentado da comissão".
Source: DL 102/2008 [anexo4] art. 16 n.º 2 e) (vigor 2019-01-01). -/
def baseComitenteComissario (precoVenda comissao : Int) : Int := precoVenda - comissao
def baseComissarioComitente (precoCompra comissao : Int) : Int := precoCompra + comissao

/-- In both directions the commission agent's taxable margin is exactly the commission. -/
theorem commission_margin (p c : Int) :
    p - baseComitenteComissario p c = c ∧ baseComissarioComitente p c - p = c := by
  unfold baseComitenteComissario baseComissarioComitente; omega

/-- Margin scheme: "a diferença ... entre o preço de venda e o preço de compra".
Source: DL 102/2008 [anexo4] art. 16 n.º 2 f) (vigor 2019-01-01). Reading *per item, floored at 0*
(a negative margin owes nothing). -/
def margemItem (venda compra : Int) : Int := max 0 (venda - compra)

def margemTotal : List (Int × Int) → Int
  | [] => 0
  | (v, c) :: r => margemItem v c + margemTotal r
def margemGlobal : List (Int × Int) → Int
  | [] => 0
  | (v, c) :: r => (v - c) + margemGlobal r

/-- Per-item flooring never taxes less than global netting (losses on one item cannot offset
gains on another). -/
theorem margem_item_ge_global (l : List (Int × Int)) : margemGlobal l ≤ margemTotal l := by
  induction l with
  | nil => simp [margemGlobal, margemTotal]
  | cons x r ih =>
    obtain ⟨v, c⟩ := x
    simp only [margemGlobal, margemTotal, margemItem]
    have : v - c ≤ max 0 (v - c) := Int.le_max_right _ _
    omega

/-- Barter: "o montante recebido ou a receber, acrescido do valor normal dos bens ou serviços dados
em troca". Source: DL 102/2008 [anexo4] art. 16 n.º 3 (vigor 2019-01-01). -/
def baseTroca (dinheiro valorNormalEmTroca : Int) : Int := dinheiro + valorNormalEmTroca

/-- Inclusions (n.º 5 a)–c)) and exclusions (n.º 6 a)–c)) around the consideration.
Source: DL 102/2008 [anexo4] art. 16 n.ºs 5 and 6 (vigor 2019-01-01). -/
def baseGeral (contraprestacao impostosNaoIVA despesasAcessorias subvencoes
    juros descontos quantiasPorConta : Int) : Int :=
  contraprestacao + impostosNaoIVA + despesasAcessorias + subvencoes
    - juros - descontos - quantiasPorConta

theorem baseGeral_mono_discount (a b c d e x x' g : Int) (h : x ≤ x') :
    baseGeral a b c d e x' g ≤ baseGeral a b c d e x g := by unfold baseGeral; omega

/-- Related parties: normal value replaces the consideration when
a) price < normal ∧ buyer lacks full deduction; b) price < normal ∧ seller lacks full deduction ∧
exempt under art. 9; c) price > normal ∧ seller lacks full deduction.
Source: DL 102/2008 [anexo4] art. 16 n.º 10 (vigor 2019-01-01). -/
def base16_10 (preco normal : Int) (adqNaoDeduzTudo transmNaoDeduzTudo isentaArt9 : Bool) : Int :=
  if (preco < normal ∧ adqNaoDeduzTudo = true) ∨
     (preco < normal ∧ transmNaoDeduzTudo = true ∧ isentaArt9 = true) ∨
     (preco > normal ∧ transmNaoDeduzTudo = true) then normal else preco

/-- FINDING (sanity of n.º 10): the substituted base always lies between price and normal value. -/
theorem art16_10_between (p v : Int) (a t e : Bool) :
    min p v ≤ base16_10 p v a t e ∧ base16_10 p v a t e ≤ max p v := by
  unfold base16_10
  split <;> constructor <;> omega

/-- FINDING: case b) — raising an exempt operation's base from price `p` to the n.º 10 base (normal
value `v`) never raises the seller's deduction percentage `T/(T+E+b)` (cross-multiplied).
Modelling choice: the operation enters the art. 23 n.º 4 fraction at its art. 16 taxable amount. -/
theorem art16_10b_prorata_not_up (T E p v : Int) (a : Bool) (hT : 0 ≤ T) (hp : p < v) :
    T * (T + E + p) ≤ T * (T + E + base16_10 p v a true true) := by
  have hb : base16_10 p v a true true = v := by
    unfold base16_10; rw [if_pos (Or.inr (Or.inl ⟨hp, rfl, rfl⟩))]
  rw [hb]
  have : T * p ≤ T * v := Int.mul_le_mul_of_nonneg_left (by omega) hT
  have e1 : T * (T + E + p) = T * T + T * E + T * p := by grind
  have e2 : T * (T + E + v) = T * T + T * E + T * v := by grind
  omega

/-- FINDING: case c) — when the operation is *taxed*, lowering its base from price `p` to the n.º 10
base (normal `v < p`) never raises the deduction percentage `(T+b)/(T+E+b)`. -/
theorem art16_10c_prorata_not_up (T E p v : Int) (a e : Bool) (hE : 0 ≤ E) (hv : v < p) :
    (T + base16_10 p v a true e) * (T + E + p) ≤ (T + p) * (T + E + base16_10 p v a true e) := by
  have hb : base16_10 p v a true e = v := by
    unfold base16_10; rw [if_pos (Or.inr (Or.inr ⟨by omega, rfl⟩))]
  rw [hb]
  have h1 : E * v ≤ E * p := Int.mul_le_mul_of_nonneg_left (by omega) hE
  have e : (T + p) * (T + E + v) - (T + v) * (T + E + p) = E * p - E * v := by grind
  omega

/-- FINDING (limit of the previous one): case c) does not require the operation to be taxed. When it
is *exempt* (art. 9) and overpriced, lowering its base to the normal value *raises* the seller's
deduction percentage `T/(T+E+b)`: e.g. T = 50, other exempt E = 0, price 50 → normal 25 moves the
pro rata from 50/100 to 50/75. -/
theorem art16_10c_exempt_prorata_up :
    base16_10 50 25 false true true = 25 ∧
    ¬ ((50 : Int) * (50 + 0 + 50) ≤ 50 * (50 + 0 + base16_10 50 25 false true true)) := by decide

/-! ## 3. Payment and filing deadlines (CIVA arts. 27, 28, 29, 41, 88) -/

/-- Filing deadline, monthly (re-stated). Source: DL 102/2008 [anexo4] art. 41 n.º 1 a) and
n.º 10 (vigor 2026-11-06) "Até ao dia 20 do 2.º mês seguinte" / "relativas ao mês de junho ... até
20 de setembro". -/
def declMensal (y m : Nat) : Date :=
  if m = 6 then ⟨y, 9, 20⟩ else ⟨(plus2 y m).1, (plus2 y m).2, 20⟩

/-- Payment deadline, monthly: "Até ao dia 25 do 2.º mês seguinte àquele a que respeitam as
operações" and "relativo ao mês de junho ... é prolongado até 25 de setembro".
Source: DL 102/2008 [anexo4] art. 27 n.º 1 a) and n.º 10 (vigor 2026-05-25). -/
def pagMensal (y m : Nat) : Date :=
  if m = 6 then ⟨y, 9, 25⟩ else ⟨(plus2 y m).1, (plus2 y m).2, 25⟩

/-- Quarterly filing (re-stated). Source: DL 102/2008 [anexo4] art. 41 n.º 1 b), n.º 10
(vigor 2026-11-06). -/
def declTrim (y q : Nat) : Date :=
  if q = 2 then ⟨y, 9, 20⟩ else ⟨(plus2 y (3 * q)).1, (plus2 y (3 * q)).2, 20⟩

/-- Quarterly payment. Source: DL 102/2008 [anexo4] art. 27 n.º 1 b), n.º 10 (vigor 2026-05-25). -/
def pagTrim (y q : Nat) : Date :=
  if q = 2 then ⟨y, 9, 25⟩ else ⟨(plus2 y (3 * q)).1, (plus2 y (3 * q)).2, 25⟩

theorem toDays_day_shift (y m : Nat) : toDays ⟨y, m, 25⟩ = toDays ⟨y, m, 20⟩ + 5 := by
  rw [toDays_d y m 25, toDays_d y m 20]

/-- FINDING: payment is due exactly 5 days after filing, for every month (incl. June). -/
theorem pay_five_days_after_filing_monthly (y m : Nat) :
    (pagMensal y m).toDays = (declMensal y m).toDays + 5 := by
  unfold pagMensal declMensal; split <;> exact toDays_day_shift _ _

/-- FINDING: …and for every quarter (incl. Q2). -/
theorem pay_five_days_after_filing_quarterly (y q : Nat) :
    (pagTrim y q).toDays = (declTrim y q).toDays + 5 := by
  unfold pagTrim declTrim; split <;> exact toDays_day_shift _ _

/-- Occasional operations: "20 dias a contar da emissão da fatura" (art. 2 n.º 1 c) persons) and
"até ao final do mês seguinte ao da conclusão da operação" (single operation).
Source: DL 102/2008 [anexo4] art. 27 n.º 2 (vigor 2026-05-25). -/
def pagOcasionalFatura (emissao : Nat) : Nat := emissao + 20
def pagOperacaoUnica (y m : Nat) : Date := ⟨(plus1 y m).1, (plus1 y m).2, daysInMonth (plus1 y m).1 (plus1 y m).2⟩

/-- Source: DL 102/2008 [anexo4] art. 27 n.º 3 (vigor 2026-05-25) "até ao final do mês seguinte
àquele em que se torna exigível" — the same deadline as the single operation of n.º 2. -/
def pagArt27_3 (y m : Nat) : Date := pagOperacaoUnica y m

/-- Notified assessment: "não podendo este ser inferior a 30 dias".
Source: DL 102/2008 [anexo4] art. 28 n.º 1 (vigor 2021-01-01). -/
def prazoPagLiqAT_ok (prazo : Nat) : Bool := decide (prazo ≥ 30)
/-- Ex officio assessment: "não pode ser inferior a 90 dias".
Source: DL 102/2008 [anexo4] art. 88 n.º 2 (vigor 2013-01-01). -/
def prazoPagOficiosa_ok (prazo : Nat) : Bool := decide (prazo ≥ 90)

/-- Suspensive procedures after a 28 notification: "no prazo de 30 dias a contar da data da
notificação". Source: DL 102/2008 [anexo4] art. 87 n.º 6 (vigor 1900-01-01). -/
def prazoSuspensivo87 : Nat := 30

/-- The 87 n.º 6 window never outlasts any lawful 28 n.º 1 payment term. -/
theorem suspensive_within_payment (prazo : Nat) (h : prazoPagLiqAT_ok prazo = true) :
    prazoSuspensivo87 ≤ prazo := by
  simp [prazoPagLiqAT_ok, prazoSuspensivo87] at *; omega

/-- Ex officio minimum (a/b class read from turnover only; 41 n.ºs 2, 6 not modelled): "um valor anual igual a seis ou três vezes a retribuição mínima mensal
garantida, respectivamente, para os sujeitos passivos a que se referem as alíneas a) e b) do n.º 1"
of art. 41, i.e. monthly (turnover ≥ 650 000 €) or quarterly filers.
Source: DL 102/2008 [anexo4] art. 88 n.º 1 (vigor 2013-01-01) and art. 41 n.º 1 (vigor 2026-11-06). -/
def minOficiosa (rmmg vnAnterior : Int) : Int := if vnAnterior ≥ 65000000 then 6 * rmmg else 3 * rmmg

/-- FINDING: one cent of prior-year turnover doubles the annual ex officio minimum. -/
theorem oficiosa_min_cliff (r : Int) (hr : 0 < r) :
    minOficiosa r 65000000 = 2 * minOficiosa r 64999999 ∧
    minOficiosa r 64999999 < minOficiosa r 65000000 := by
  simp [minOficiosa]; omega

theorem oficiosa_min_mono (r v v' : Int) (hr : 0 ≤ r) (h : v ≤ v') :
    minOficiosa r v ≤ minOficiosa r v' := by
  unfold minOficiosa; split <;> split <;> omega

/-- Import deferral: "No prazo de 60 dias contados da data do registo de liquidação" or "Até ao
15.º dia do 2.º mês seguinte aos períodos de globalização"; guarantee "20 % do imposto devido".
Source: DL 102/2008 [anexo4] art. 28 n.º 3 a), b) and n.º 4 (vigor 2021-01-01). -/
def importDeferA (registo : Nat) : Nat := registo + 60
def importDeferB (y m : Nat) : Date := ⟨(plus2 y m).1, (plus2 y m).2, 15⟩
def garantiaImport (imposto : Int) : Int := imposto * 20000   -- 10⁻⁵ units

/-- Low-value imports: "remessas de valor intrínseco não superior a 150 (euro)"; declaration "até ao
dia 10 do mês seguinte"; records kept "pelo prazo de cinco anos a contar do final do ano".
Source: DL 102/2008 [anexo4] art. 28 n.º 10 b), n.º 11 a), c) (vigor 2021-01-01). -/
def remessaBaixoValor (valor : Int) : Bool := decide (valor ≤ 15000)
def declImport (y m : Nat) : Date := ⟨(plus1 y m).1, (plus1 y m).2, 10⟩
def fimConservacao (anoImport : Nat) : Date := ⟨anoImport + 5, 12, 31⟩

/-- Annual declaration: "até ao dia 15 de julho ou, em caso de adoção de um período de tributação
em sede de IRC diferente do ano civil, até ao 15.º dia do 7.º mês posterior à data do termo desse
período". Source: DL 102/2008 [anexo4] art. 29 n.º 1 h) (vigor 2025-07-01). -/
def declAnualCivil (y : Nat) : Date := ⟨y + 1, 7, 15⟩
def declAnualGenerico (yFim mFim : Nat) : Date :=
  if mFim + 7 ≤ 12 then ⟨yFim, mFim + 7, 15⟩ else ⟨yFim + 1, mFim + 7 - 12, 15⟩

/-- FINDING: the two branches of 29 n.º 1 h) agree for calendar-year taxpayers. -/
theorem annual_decl_rules_agree (y : Nat) : declAnualGenerico y 12 = declAnualCivil y := by
  simp [declAnualGenerico, declAnualCivil]

/-- Supplier map: only suppliers with yearly total "superior a (euro) 25 000".
Source: DL 102/2008 [anexo4] art. 29 n.º 1 f) (vigor 2025-07-01). -/
def mapaFornecedor (total : Int) : Bool := decide (total > 2500000)

/-- Simplified invoices: retail to non-taxable persons "não for superior a (euro) 1000", other
"não seja superior a (euro) 100". Source: DL 102/2008 [anexo4] art. 40 n.º 1 a), b)
(vigor 2025-03-29). -/
def faturaSimplificada (retalhoParticular : Bool) (valor : Int) : Bool :=
  if retalhoParticular then decide (valor ≤ 100000) else decide (valor ≤ 10000)

theorem simplificada_mono (r : Bool) (v v' : Int) (h : v' ≤ v) :
    faturaSimplificada r v = true → faturaSimplificada r v' = true := by
  cases r <;> simp [faturaSimplificada] <;> omega

/-- Electronic interfaces escape joint liability if, "no prazo de 30 dias" after notification, they act.
Source: DL 102/2008 [anexo4] art. 80-A n.ºs 2, 3 (vigor 2021-01-01). -/
def interfaceIsenta (notificacao diligencia : Option Nat) : Bool :=
  match notificacao, diligencia with
  | some n, some d => decide (n ≤ d ∧ d ≤ n + 30)
  | _, _ => false

/-- Liability is only triggered by a notification ("a partir da data em que ... seja notificado"). -/
theorem interface_needs_notification (d : Option Nat) : interfaceIsenta none d = false := by
  cases d <;> rfl

/-! ## 4. Invoicing deadlines (arts. 36, 38) -/

/-- "O mais tardar no 5.º dia útil seguinte ao do momento em que o imposto é devido".
Source: DL 102/2008 [anexo4] art. 36 n.º 1 a) (vigor 1900-01-01); same count for global invoices
(n.º 2, "cinco dias úteis do termo do período"), return notes (n.º 3) and consignment (art. 38
n.º 1, "no prazo de cinco dias úteis a contar"). -/
def prazoFatura (devido : Nat) : Nat := bizAfter devido 5

/-- Intra-EU services: "O mais tardar no 15.º dia do mês seguinte".
Source: DL 102/2008 [anexo4] art. 36 n.º 1 b) (vigor 1900-01-01). -/
def prazoFaturaIntraUE (t : Date) : Date := ⟨(plus1 t.y t.m).1, (plus1 t.y t.m).2, 15⟩

theorem next15_gap (t : Date) (hv : t.valid = true) (hy : 1 ≤ t.y) :
    t.toDays + 15 ≤ (prazoFaturaIntraUE t).toDays := by
  obtain ⟨y, m, d⟩ := t
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hv
  simp only [prazoFaturaIntraUE] at hy ⊢
  rw [toDays_d _ _ 15, month_step y m h1 h2 hy, toDays_d y m d]
  omega

/-- FINDING: the 36 n.º 1 b) deadline is always strictly later than the 36 n.º 1 a) one. -/
theorem intraEU_invoice_later (t : Date) (hv : t.valid = true) (hy : 1 ≤ t.y) :
    prazoFatura t.toDays < (prazoFaturaIntraUE t).toDays := by
  have := fifth_business_day_bounds t.toDays
  have := next15_gap t hv hy
  unfold prazoFatura; omega

/-! ## 5. Refunds (art. 22 n.ºs 8, 14–17) -/

/-- Ordinary refund deadline: "até ao fim do 2.º mês seguinte ao da apresentação do pedido".
Source: DL 102/2008 [anexo4] art. 22 n.º 8 (vigor 2013-01-01). -/
def refundOrdinary (t : Date) : Date :=
  let p := plus1 (plus1 t.y t.m).1 (plus1 t.y t.m).2
  ⟨p.1, p.2, daysInMonth p.1 p.2⟩
/-- Monthly-refund register: "até aos 30 dias posteriores ao da apresentação" (day number).
Source: DL 102/2008 [anexo4] art. 22 n.º 8 (vigor 2013-01-01). -/
def refundMonthlyRegister (t : Date) : Nat := t.toDays + 30

/-- FINDING: the ordinary deadline is 59 to 91 days after the request, for every valid date. -/
theorem refund_ordinary_bounds (t : Date) (hv : t.valid = true) (hy : 1 ≤ t.y) :
    t.toDays + 59 ≤ (refundOrdinary t).toDays ∧ (refundOrdinary t).toDays ≤ t.toDays + 91 := by
  obtain ⟨y, m, d⟩ := t
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hv
  simp only [refundOrdinary] at hy ⊢
  obtain ⟨a1, a2, a3⟩ := plus1_valid y m h1 h2 hy
  have b := plus1_valid _ _ a1 a2 a3
  have e1 := month_step y m h1 h2 hy
  have e2 := month_step _ _ a1 a2 a3
  have hd := three_months y m h1 h2
  have : 1 ≤ daysInMonth (plus1 (plus1 y m).1 (plus1 y m).2).1 (plus1 (plus1 y m).1 (plus1 y m).2).2 := by
    unfold daysInMonth; split <;> (try split) <;> omega
  rw [toDays_d _ _ (daysInMonth _ _), e2, e1, toDays_d y m d]
  omega

/-- FINDING: the monthly register is always strictly faster. -/
theorem monthly_register_faster (t : Date) (hv : t.valid = true) (hy : 1 ≤ t.y) :
    refundMonthlyRegister t < (refundOrdinary t).toDays := by
  have := (refund_ordinary_bounds t hv hy).1; unfold refundMonthlyRegister; omega

/-- Register: request "até ao final do mês de novembro do ano anterior"; stay "durante um ano";
exclusion bars "inscrição durante os três anos seguintes".
Source: DL 102/2008 [anexo4] art. 22 n.ºs 14, 15, 17 (vigor 2013-01-01). -/
def registoPedidoOk (mesPedido anoPedido anoEfeito : Nat) : Bool :=
  decide (anoPedido + 1 = anoEfeito ∧ mesPedido ≤ 11)
def registoReadmissivel (anoExclusao ano : Nat) : Bool := decide (ano > anoExclusao + 3)

/-- A register member is monthly (22 n.º 15 / 41 n.º 6); an excluded one cannot re-enter for
three years, and the earliest effect of a new registration is the 5th year counted from exclusion. -/
theorem registo_readmission (x a : Nat) (h : registoReadmissivel x a = true) : x + 4 ≤ a := by
  simp [registoReadmissivel] at h; omega

/-! ## 6. Regime de IVA de caixa (DL 71/2013) -/

/-- Eligibility: turnover of the previous civil year not "superior a 2 000 000,00 EUR", not exclusively
art. 9, not art. 53 nor art. 60, registered "há, pelo menos, doze meses", regularized.
Source: DL 71/2013 [anexo] art. 1 n.ºs 1, 4 (vigor 2025-03-29). -/
def caixaElegivel (vnAnterior : Int) (soArt9 art53 art60 : Bool) (mesesRegisto : Nat)
    (regularizado : Bool) : Bool :=
  decide (vnAnterior ≤ 200000000) && !soArt9 && !art53 && !art60 &&
    decide (mesesRegisto ≥ 12) && regularizado

/-- Forced exit duty: "Tenha sido atingido no ano civil um volume de negócios ... superior a
2 000 000,00 EUR". Source: DL 71/2013 [anexo] art. 5 n.º 1 a) (vigor 1900-01-01). -/
def caixaSaida (vnAno : Int) : Bool := decide (vnAno > 200000000)

/-- Entry and exit thresholds are exact complements (no tolerance band). -/
theorem caixa_threshold_complement (v : Int) :
    caixaSaida v = !(decide (v ≤ 200000000)) := by
  unfold caixaSaida; by_cases h : v > 200000000 <;> simp [h] <;> omega

/-- Exigibility month: receipt (n.ºs 1, 2), else the "12.º mês posterior à data de emissão da
fatura", or cessation (n.º 3 b), c)), whichever is first. Months are indices.
Source: DL 71/2013 [anexo] art. 2 n.ºs 1–3 (vigor 1900-01-01). -/
def caixaExig (emissao : Nat) (recebimento cessacao : Option Nat) : Nat :=
  let a := match recebimento with | some r => min r (emissao + 12) | none => emissao + 12
  match cessacao with | some c => min a c | none => a

/-- Buyer *inside* the regime: deduction at payment (receipt of the receipt) or in the 12th month,
or n.º 3 b)/c) events. Source: DL 71/2013 [anexo] art. 3 n.ºs 1, 2 (vigor 1900-01-01). -/
def caixaDedDentro (emissao : Nat) (pagamento cessacao : Option Nat) : Nat :=
  caixaExig emissao pagamento cessacao

/-- Buyer *outside* the regime: the right to deduct "nasce na data de emissão da fatura".
Source: DL 71/2013 [anexo] art. 3-A n.º 1 (vigor 2014-01-01). -/
def caixaDedFora (emissao : Nat) : Nat := emissao

theorem caixaExig_le (e : Nat) (r c : Option Nat) : caixaExig e r c ≤ e + 12 := by
  unfold caixaExig; cases r <;> cases c <;> simp <;> omega

/-- FINDING: the State pre-finances buyers outside the regime for at most 12 months… -/
theorem caixa_gap_le_12 (e : Nat) (r c : Option Nat) (hr : ∀ x, r = some x → e ≤ x)
    (hc : ∀ x, c = some x → e ≤ x) :
    caixaDedFora e ≤ caixaExig e r c ∧ caixaExig e r c - caixaDedFora e ≤ 12 := by
  have := caixaExig_le e r c
  unfold caixaExig caixaDedFora at *
  cases r with
  | none => cases c with
    | none => simp
    | some c' => have := hc c' rfl; simp; omega
  | some r' =>
    have := hr r' rfl
    cases c with
    | none => simp; omega
    | some c' => have := hc c' rfl; simp; omega

/-- …and exactly 12 when the invoice is never paid and the supplier stays in the regime. -/
theorem caixa_gap_unpaid (e : Nat) : caixaExig e none none - caixaDedFora e = 12 := by
  simp [caixaExig, caixaDedFora]

/-- General rule (re-stated): "O direito à dedução nasce no momento em que o imposto dedutível se
torna exigível". Source: DL 102/2008 [anexo4] art. 22 n.º 1 (vigor 2013-01-01). Inside the regime the
buyer's deduction coincides with the supplier's exigibility for every payment history. -/
theorem caixa_buyer_inside_no_gap (e : Nat) (p c : Option Nat) :
    caixaDedDentro e p c = caixaExig e p c := rfl

/-- Option "durante o mês de outubro" takes effect "no mês de janeiro do ano seguinte"; stay "pelo
menos, dois anos civis consecutivos"; exit communication after the term ("Findo o prazo") takes
effect "no período de imposto seguinte". Month indices; `periodo` = 1 (monthly) or 3 (quarterly),
quarters aligned on January. Source: DL 71/2013 [anexo] art. 4 n.ºs 1, 2, 3, 5 a), b)
(vigor 2015-01-01). -/
def caixaEntrada (anoOpcao : Nat) : Nat := 12 * (anoOpcao + 1)
def lockFim (anoOpcao : Nat) : Nat := 12 * (anoOpcao + 3)   -- first month after the 2 civil years
def proximoPeriodo (periodo mes : Nat) : Nat := (mes / periodo + 1) * periodo

/-- FINDING: under the literal "Findo o prazo ... deverão comunicar" (communication only once the
lock is over), nobody leaves *voluntarily* after exactly two years: the minimum voluntary stay is 25
months (monthly filers) or 27 months (quarterly filers). Forced exits (art. 5) are not covered. -/
theorem caixa_min_stay (c com : Nat) (h : lockFim c ≤ com) :
    25 ≤ proximoPeriodo 1 com - caixaEntrada c ∧ 27 ≤ proximoPeriodo 3 com - caixaEntrada c := by
  unfold proximoPeriodo lockFim caixaEntrada at *; omega

theorem caixa_min_stay_attained (c : Nat) :
    proximoPeriodo 1 (lockFim c) - caixaEntrada c = 25 ∧
    proximoPeriodo 3 (lockFim c) - caixaEntrada c = 27 := by
  unfold proximoPeriodo lockFim caixaEntrada; omega

/-- Return lock of 4 n.º 4 ("permanecer neste regime durante um período de, pelo menos, dois anos
civis consecutivos"), exit effective in month `e`; re-entry is possible only from a January
(4 n.º 5 a)). Reading P: the partial year of exit counts as the first civil year. Reading F: only
complete civil years count. Source: DL 71/2013 [anexo] art. 4 n.ºs 4, 5 (vigor 2015-01-01). -/
def reentryP (e : Nat) : Nat := 12 * (e / 12 + 2)
def reentryF (e : Nat) : Nat := if e % 12 = 0 then 12 * (e / 12 + 2) else 12 * (e / 12 + 3)

/-- FINDING: reading P gives less than two years in the general regime whenever exit is not in
January… -/
theorem reentry_partial_year_short (e : Nat) (h : e % 12 ≠ 0) : reentryP e - e < 24 := by
  unfold reentryP; omega

/-- …which happens: a monthly filer communicating in any month exits the next month. -/
theorem exit_not_january_possible (com : Nat) (h : com % 12 ≠ 11) :
    proximoPeriodo 1 com % 12 ≠ 0 := by unfold proximoPeriodo; omega

/-- FINDING: reading F always respects "pelo menos, dois anos". -/
theorem reentry_full_years_ok (e : Nat) : 24 ≤ reentryF e - e := by
  unfold reentryF; split <;> omega

/-- "não tendo atingido no ano civil anterior" read relative to the October option year (O) or to
the year in which the option takes effect (F). A history `h y m` gives the turnover of month `m`
(1–12) of year `y`; the annual turnover is the sum of the 12 months.
Source: DL 71/2013 [anexo] art. 1 n.º 1 (vigor 2025-03-29), art. 4 n.ºs 1, 5 a) (vigor 2015-01-01). -/
def vnAnualDe (h : Nat → Nat → Int) (y : Nat) : Int :=
  h y 1 + h y 2 + h y 3 + h y 4 + h y 5 + h y 6 + h y 7 + h y 8 + h y 9 + h y 10 + h y 11 + h y 12
def eligO (vnAnual : Nat → Int) (anoOpcao : Nat) : Bool := decide (vnAnual (anoOpcao - 1) ≤ 200000000)
def eligF (vnAnual : Nat → Int) (anoOpcao : Nat) : Bool := decide (vnAnual anoOpcao ≤ 200000000)

/-- Two histories that coincide on every month up to and including October of year `c`. -/
def agreeUpToOct (h1 h2 : Nat → Nat → Int) (c : Nat) : Prop :=
  ∀ y m, (y < c ∨ (y = c ∧ m ≤ 10)) → h1 y m = h2 y m

/-- Reading O is determined at the option date: it only uses months before the option. -/
theorem eligO_determined (h1 h2 : Nat → Nat → Int) (c : Nat) (hc : 1 ≤ c)
    (h : agreeUpToOct h1 h2 c) : eligO (vnAnualDe h1) c = eligO (vnAnualDe h2) c := by
  have e : ∀ m, h1 (c - 1) m = h2 (c - 1) m := fun m => h _ _ (Or.inl (by omega))
  simp only [eligO, vnAnualDe, e]

/-- FINDING: under reading F eligibility depends on November–December turnover, unknown at the
October option: two histories identical on every month up to October 2027 differ in eligibility
(while reading O gives the same answer for both). -/
theorem effect_year_reading_undetermined :
    ∃ h1 h2 : Nat → Nat → Int, agreeUpToOct h1 h2 2027 ∧
      eligF (vnAnualDe h1) 2027 = false ∧ eligF (vnAnualDe h2) 2027 = true ∧
      eligO (vnAnualDe h1) 2027 = true ∧ eligO (vnAnualDe h2) 2027 = true :=
  ⟨fun y m => if m ≤ 10 then 18000000 else if y = 2027 then 25000000 else 5000000,
   fun _ m => if m ≤ 10 then 18000000 else 5000000,
   fun y m hm => by
     by_cases h : m ≤ 10
     · simp [h]
     · have : y ≠ 2027 := by omega
       simp [h, this],
   by decide, by decide, by decide, by decide⟩

/-- Operations listed by DL 71/2013 art. 1 n.º 3 a)–e) (excluded from the regime). -/
inductive Op | importExport | intraUEBens | intraUEServ | autoliquidacao | relacaoEspecial | interna
  deriving DecidableEq, Repr

/-- Literal reading of "operações excluídas pelo n.º 2 do artigo 1.º" (n.º 2 only fixes how
turnover is computed: it excludes nothing). -/
def excluidaN2 (_ : Op) : Bool := false
/-- Corrected reading: the exclusions of n.º 3 a)–e). (Operations with non-taxable recipients, also
outside the regime under the opening words of n.º 3, are not represented in `Op`.) -/
def excluidaN3 (o : Op) : Bool := o != .interna

/-- "Sempre que os sujeitos passivos passem a efetuar exclusivamente operações excluídas".
Source: DL 71/2013 [anexo] art. 5 n.º 1 b) (vigor 1900-01-01); art. 1 n.ºs 2, 3 (vigor 2025-03-29). -/
def dever5_1b (excl : Op → Bool) (ops : List Op) : Bool := ops.all excl

/-- FINDING: literally, the duty arises only for a taxpayer with no operations at all. -/
theorem caixa_5_1b_literal_vacuous (ops : List Op) : dever5_1b excluidaN2 ops = true ↔ ops = [] := by
  cases ops <;> simp [dever5_1b, excluidaN2]

theorem caixa_5_1b_n3_live : dever5_1b excluidaN3 [.importExport, .intraUEServ] = true ∧
    dever5_1b excluidaN3 [.importExport, .interna] = false := by decide

/-- Bar after an irregular situation: no option "sem que esteja decorrido um ano desde a
regularização". Source: DL 71/2013 [anexo] art. 5 n.º 4 (vigor 1900-01-01). -/
def podeReoptar (mesRegularizacao mesOpcao : Nat) : Bool := decide (mesOpcao ≥ mesRegularizacao + 12)

/-! ## 7. LGT art. 19 — tax domicile and representative -/

/-- "comunicar, no prazo de 60 dias" a change of residence status; absence "por período superior a
seis meses"; e-box "no prazo de 30 dias". Source: DL 398/1998 [anexo] art. 19 n.ºs 5, 6, 12
(vigor 2022-07-09). -/
def prazoResidencia (alteracao : Nat) : Nat := alteracao + 60
def ausenciaRelevante (meses : Nat) (diasExtra : Nat) : Bool := decide (meses > 6 ∨ (meses = 6 ∧ diasExtra > 0))
def prazoCaixaPostal (inicio : Nat) : Nat := inicio + 30

/-- State of a non-resident: representative designated, electronic notification address. -/
structure RepState where
  rep : Bool
  eAdesao : Bool
  deriving DecidableEq, Repr

/-- Compliance with n.º 6 (representative) as relaxed by n.º 8 (EU/EEA: optional) and n.º 15
(electronic adherence replaces the representative). Source: DL 398/1998 [anexo] art. 19 n.ºs 6, 8, 15
(vigor 2022-07-09). -/
def cumpre (foraUE : Bool) (s : RepState) : Bool := !foraUE || s.rep || s.eAdesao

/-- Cancelling the electronic adherence: for residents outside EU/EEA it "só produz efeitos após a
prévia designação de representante fiscal". Source: DL 398/1998 [anexo] art. 19 n.º 16. -/
def cancelarAdesao (foraUE : Bool) (s : RepState) : RepState :=
  if foraUE && !s.rep then s else { s with eAdesao := false }

/-- Representative's renunciation: effective towards the AT "desde que tenha decorrido pelo menos um
ano desde a nomeação ou tenha sido nomeado novo representante fiscal" (`novo` = a new one).
Source: DL 398/1998 [anexo] art. 19 n.ºs 9, 10 (vigor 2022-07-09). -/
def renuncia (anosDesdeNomeacao : Nat) (novo : Bool) (s : RepState) : RepState :=
  if novo then s else if anosDesdeNomeacao ≥ 1 then { s with rep := false } else s

/-- FINDING: n.º 16 makes the taxpayer's own cancellation compliance-preserving… -/
theorem cancel_preserves (f : Bool) (s : RepState) (h : cumpre f s = true) :
    cumpre f (cancelarAdesao f s) = true := by
  cases f <;> cases s with | mk r e => cases r <;> cases e <;> simp_all [cumpre, cancelarAdesao]

/-- FINDING: …but the representative's renunciation after one year is not guarded: a compliant
non-EU taxpayer without electronic address becomes non-compliant through no act of their own. -/
theorem renuncia_breaks :
    cumpre true ⟨true, false⟩ = true ∧ cumpre true (renuncia 1 false ⟨true, false⟩) = false := by
  decide

/-! ## 8. LGT art. 63-B — bank secrecy -/

/-- Grounds a)–i) of n.º 1 (only c) is given structure here).
Source: DL 398/1998 [anexo] art. 63-B n.º 1 (vigor 2018-01-01). -/
structure Fundamentos where
  crime : Bool        -- a)
  falsidade : Bool    -- b)
  acrescimo87f : Bool -- c) "nos termos da alínea f) do n.º 1 do artigo 87.º"
  contabilidadeOuCaixa : Bool -- d) incl. "regime de IVA de caixa"
  privilegiados : Bool -- e)
  avaliacaoIndireta : Bool -- f)
  dividas : Bool      -- g)
  convencoes : Bool   -- h)
  branqueamento : Bool -- i)

def acessoN1 (g : Fundamentos) : Bool :=
  g.crime || g.falsidade || g.acrescimo87f || g.contabilidadeOuCaixa || g.privilegiados ||
  g.avaliacaoIndireta || g.dividas || g.convencoes || g.branqueamento

/-- LGT 87 n.º 1 f): "Acréscimo de património ou despesa efectuada ... de valor superior a (euro)
100 000, verificados simultaneamente com a falta de declaração de rendimentos ou com ... uma
divergência não justificada". Source: DL 398/1998 [anexo] art. 87 n.º 1 f) (vigor 2009-09-06). -/
def art87f (acrescimo : Int) (faltaDecl divergencia : Bool) : Bool :=
  decide (acrescimo > 10000000) && (faltaDecl || divergencia)

/-- Cross-reference check (true by construction, since 63-B n.º 1 c) names 87 n.º 1 f)): wherever
89-A n.º 11 requires a bank investigation (the 87 f) case), 63-B n.º 1 c) lifts the secrecy. -/
theorem art87f_has_bank_ground (a : Int) (fd dv : Bool) (g : Fundamentos)
    (h : art87f a fd dv = true) : acessoN1 { g with acrescimo87f := art87f a fd dv } = true := by
  simp [acessoN1, h]

/-- Notification "no prazo de 30 dias após a sua emissão", except ground h) when urgent / prejudicial
(n.º 13). Source: DL 398/1998 [anexo] art. 63-B n.ºs 4, 13 (vigor 2018-01-01). -/
def notificacao63B (emissao : Nat) (hUrgente : Bool) : Option Nat :=
  if hUrgente then none else some (emissao + 30)

/-- Evidence obtained is unusable against the taxpayer when the appeal is upheld; n.º 1 appeals are
devolutive (access may precede the decision), n.º 2 appeals suspensive.
Source: DL 398/1998 [anexo] art. 63-B n.ºs 5, 6 (vigor 2018-01-01). -/
def acessoAntesDecisao (n2 : Bool) : Bool := !n2
def provaUtilizavel (recursoProcedente : Bool) : Bool := !recursoProcedente

/-! ## 9. LGT art. 68 — binding rulings -/

/-- Day counts from the request; `susp` = suspension days (n.ºs 11, 13).
Ordinary: "no prazo máximo de 150 dias"; urgent: "no prazo de 75 dias"; urgency decision "no prazo
máximo de 30 dias" and fee "paga no prazo de 5 dias".
Source: DL 398/1998 [anexo] art. 68 n.ºs 2, 4, 6, 11, 13 (vigor 2021-07-01). -/
def prazoNormal (susp : Nat) : Nat := 150 + susp
def prazoUrgente (susp : Nat) : Nat := 75 + susp

/-- Downgrade under n.º 10 ("o pedido segue o regime regra") notified on day `r ≤ 30`.
Reading A: the 150 days run from the request. Reading B: from the downgrade.
Source: DL 398/1998 [anexo] art. 68 n.º 10 (vigor 2021-07-01). -/
def fallbackA (_r susp : Nat) : Nat := prazoNormal susp
def fallbackB (r susp : Nat) : Nat := r + prazoNormal susp

/-- Final deadline of an urgent request: accepted → 75; downgraded at `r` → fallback. -/
def prazoPedidoUrgente (fallback : Nat → Nat → Nat) (aceite : Bool) (r susp : Nat) : Nat :=
  if aceite then prazoUrgente susp else fallback r susp

/-- FINDING: under reading A asking for urgency never delays the answer… -/
theorem urgent_fallback_A_never_later (a : Bool) (r s : Nat) :
    prazoPedidoUrgente fallbackA a r s ≤ prazoNormal s := by
  unfold prazoPedidoUrgente fallbackA prazoUrgente prazoNormal; split <;> omega

/-- …under reading B a refusal of urgency (notified within the 30 days of n.º 6) can delay it by up
to 30 days. -/
theorem urgent_fallback_B_later (r s : Nat) (hr : r ≤ 30) :
    prazoPedidoUrgente fallbackB false r s ≤ prazoNormal s + 30 ∧
    prazoPedidoUrgente fallbackB false 30 s = prazoNormal s + 30 := by
  unfold prazoPedidoUrgente fallbackB prazoNormal; simp; omega

/-- …and by up to 35 days when the downgrade follows non-payment of the fee: urgency accepted on
day `x ≤ 30`, fee unpaid at the end of the 5 days of n.º 6. -/
theorem urgent_fallback_B_fee_later (x s : Nat) (hx : x ≤ 30) :
    prazoPedidoUrgente fallbackB false (x + 5) s ≤ prazoNormal s + 35 ∧
    prazoPedidoUrgente fallbackB false (30 + 5) s = prazoNormal s + 35 := by
  unfold prazoPedidoUrgente fallbackB prazoNormal; simp; omega

/-- The urgency decision + fee window always closes before the 75-day tacit approval of n.º 8. -/
theorem fee_window_before_tacit (x s : Nat) (hx : x ≤ 30) : x + 5 < prazoUrgente s := by
  unfold prazoUrgente; omega

/-- Tacit approval: the proposal "considera-se tacitamente sancionada ... se o pedido não for
respondido no prazo previsto no n.º 2". Source: DL 398/1998 [anexo] art. 68 n.º 8 (vigor 2021-07-01). -/
def tacita (aceite : Bool) (resposta : Option Nat) (susp : Nat) : Bool :=
  aceite && match resposta with | none => true | some d => decide (d > prazoUrgente susp)

theorem tacita_mono_susp (a : Bool) (r : Option Nat) (s s' : Nat) (h : s ≤ s') :
    tacita a r s' = true → tacita a r s = true := by
  cases a <;> cases r <;> simp [tacita, prazoUrgente] <;> omega

/-- Fees in tenths of UC times the UC (cents): "entre 25 unidades de conta e 250 unidades de conta"
(n.º 7); "entre 12,5 unidades de conta e 125 unidades de conta" for qualifying individuals and SMEs
(n.º 22). Source: DL 398/1998 [anexo] art. 68 n.ºs 7, 22 (vigor 2021-07-01). -/
def feeFullMin (uc : Int) : Int := 250 * uc
def feeFullMax (uc : Int) : Int := 2500 * uc
def feeRedMin (uc : Int) : Int := 125 * uc
def feeRedMax (uc : Int) : Int := 1250 * uc

/-- FINDING: the reduced band is exactly half the full band… -/
theorem fee_band_half (uc : Int) :
    2 * feeRedMin uc = feeFullMin uc ∧ 2 * feeRedMax uc = feeFullMax uc := by
  unfold feeRedMin feeFullMin feeRedMax feeFullMax; omega

/-- …but the bands overlap on [25, 125] UC: the maximum reduced fee is 5× the minimum full fee. -/
theorem fee_bands_overlap (uc : Int) (h : 0 < uc) :
    feeFullMin uc < feeRedMax uc ∧ feeRedMax uc = 5 * feeFullMin uc := by
  unfold feeFullMin feeRedMax; omega

/-- Validity: caducity "no prazo de quatro anos após a data da respetiva emissão"; revocation "após
um ano a contar da sua prestação". Years since issue. Source: DL 398/1998 [anexo] art. 68 n.ºs 15, 16
(vigor 2021-07-01). -/
def vigente (anos : Nat) : Bool := decide (anos < 4)
def revogavel (anos : Nat) : Bool := decide (anos ≥ 1) && vigente anos

/-! ## 10. LGT art. 78 — revision of tax acts -/

/-- "nos três anos posteriores ao do acto tributário": until 31 December of year + 3.
Source: DL 398/1998 [anexo] art. 78 n.º 4 (vigor 2016-03-31). -/
def fimRevisaoInjustica (t : Date) : Date := ⟨t.y + 3, 12, 31⟩
/-- AT initiative: "no prazo de quatro anos após a liquidação ou a todo o tempo se o tributo ainda
não tiver sido pago"; duplication: "no prazo de quatro anos" (years). `none` = no limit.
Source: DL 398/1998 [anexo] art. 78 n.ºs 1, 6 (vigor 2016-03-31). -/
def prazoRevisaoAT (pago : Bool) : Option Nat := if pago then some 4 else none

/-- FINDING: the "three years" of n.º 4 last between 1095 and 1460 days, by date of the act. -/
theorem injustice_window_bounds (t : Date) (hv : t.valid = true) (hy : 1 ≤ t.y) :
    t.toDays + 1095 ≤ (fimRevisaoInjustica t).toDays ∧
    (fimRevisaoInjustica t).toDays ≤ t.toDays + 1460 := by
  obtain ⟨y, m, d⟩ := t
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hv
  have : daysInMonth y m ≤ 31 := by unfold daysInMonth; split <;> (try split) <;> omega
  exact toDays_3years y m d h1 h2 h3 (by omega) hy

theorem injustice_window_extremes :
    (fimRevisaoInjustica ⟨2027, 1, 1⟩).toDays - toDays ⟨2027, 1, 1⟩ = 1460 ∧
    (fimRevisaoInjustica ⟨2027, 12, 31⟩).toDays - toDays ⟨2027, 12, 31⟩ = 1096 := by decide

/-! ## 11. LGT arts. 87, 89-A — indirect assessment, manifestations of wealth -/

/-- 87 n.º 1 c): deviation "mais de 30% para menos" or "durante três anos seguidos, mais de 15% para
menos" from the objective indicators. `mt i`, `ind i` = taxable matter and indicator in year i.
Source: DL 398/1998 [anexo] art. 87 n.º 1 c) (vigor 2009-09-06). -/
def dev (pct : Int) (mt ind : Int) : Bool := decide (100 * mt < (100 - pct) * ind)
def art87c (mt ind : Nat → Int) (i : Nat) : Bool :=
  dev 30 (mt i) (ind i) ||
  (2 ≤ i && dev 15 (mt i) (ind i) && dev 15 (mt (i-1)) (ind (i-1)) && dev 15 (mt (i-2)) (ind (i-2)))

theorem dev30_imp_dev15 (a b : Int) (hb : 0 ≤ b) : dev 30 a b = true → dev 15 a b = true := by
  simp [dev]; omega

/-- 87 n.º 1 e): losses "durante três anos consecutivos ... ou em três anos durante um período de
cinco"; for start-ups "a contagem deste prazo se faz do termo do terceiro ano".
Source: DL 398/1998 [anexo] art. 87 n.º 1 e) (vigor 2009-09-06). -/
def b2n (b : Bool) : Nat := if b then 1 else 0
def consec3 (f : Nat → Bool) (i : Nat) : Prop := f i = true ∧ f (i+1) = true ∧ f (i+2) = true
def in5 (f : Nat → Bool) (i : Nat) : Prop :=
  3 ≤ b2n (f i) + b2n (f (i+1)) + b2n (f (i+2)) + b2n (f (i+3)) + b2n (f (i+4))

/-- FINDING: three consecutive loss years are always three years within a five-year period. -/
theorem consec_imp_window (f : Nat → Bool) (i : Nat) : consec3 f i → in5 f i := by
  intro ⟨h0, h1, h2⟩
  unfold in5 b2n; rw [h0, h1, h2]; simp <;> omega

/-- No exception. -/
def trig (f : Nat → Bool) : Prop := (∃ i, consec3 f i) ∨ (∃ i, in5 f i)
/-- Narrow reading: start-up count from year 3 only for the consecutive branch. -/
def trigNarrow (f : Nat → Bool) : Prop := (∃ i, 3 ≤ i ∧ consec3 f i) ∨ (∃ i, in5 f i)
/-- Wide reading: for both branches. -/
def trigWide (f : Nat → Bool) : Prop := (∃ i, 3 ≤ i ∧ consec3 f i) ∨ (∃ i, 3 ≤ i ∧ in5 f i)

/-- FINDING: the narrow reading makes the start-up exception inert. -/
theorem startup_exception_inert_if_narrow (f : Nat → Bool) : trigNarrow f ↔ trig f := by
  constructor
  · rintro (⟨i, _, h⟩ | h)
    · exact Or.inl ⟨i, h⟩
    · exact Or.inr h
  · rintro (⟨i, h⟩ | h)
    · exact Or.inr ⟨i, consec_imp_window f i h⟩
    · exact Or.inr h

/-- …while the wide reading protects a start-up whose only losses are its first three years. -/
theorem startup_exception_effective_if_wide :
    let f : Nat → Bool := fun i => decide (i < 3)
    trig f ∧ ¬ trigWide f := by
  intro f
  refine ⟨Or.inl ⟨0, by decide, by decide, by decide⟩, ?_⟩
  rintro (⟨i, hi, h0, _, _⟩ | ⟨i, hi, h⟩)
  · simp [f] at h0; omega
  · simp only [in5, b2n, f] at h
    have : ¬ i < 3 := by omega
    simp [this, show ¬ i + 1 < 3 by omega, show ¬ i + 2 < 3 by omega,
      show ¬ i + 3 < 3 by omega, show ¬ i + 4 < 3 by omega] at h

/-- 89-A n.º 1, reading R (text: "desproporção superior a 30 %, para menos, em relação ao rendimento
padrão"): declared < 70 % of P. Reading D (relative to the declared income): P > 130 % of declared.
Source: DL 398/1998 [anexo] art. 89-A n.º 1 (vigor 1900-01-01). -/
def trigR (decl P : Int) : Bool := decide (100 * decl < 70 * P)
def trigD (decl P : Int) : Bool := decide (130 * decl < 100 * P)

/-- FINDING: reading D is strictly wider than R for every padrão ≥ 1 € (non-negative declared). -/
theorem trigger_readings (decl P : Int) (hd : 0 ≤ decl) :
    (trigR decl P = true → trigD decl P = true) ∧
    (100 ≤ P → ∃ d, trigR d P = false ∧ trigD d P = true) := by
  refine ⟨by simp [trigR, trigD]; omega, fun hP => ⟨(70 * P + 99) / 100, ?_, ?_⟩⟩ <;>
    simp [trigR, trigD] <;> omega

/-- Taxable income under n.º 4: without proof the padrão "considera-se como rendimento tributável".
Source: DL 398/1998 [anexo] art. 89-A n.ºs 1, 4 (vigor 1900-01-01). -/
def imputado (decl P : Int) : Int := if trigR decl P then P else decl

/-- The smallest declared income that escapes n.º 1 (⌈70 % P⌉). -/
def limiar (P : Int) : Int := (70 * P + 99) / 100

/-- FINDING: non-monotone taxable income: declaring 1 cent below ⌈0,7 P⌉ makes P taxable, more
than 30 % of P minus a cent above what declaring ⌈0,7 P⌉ gives. -/
theorem imputed_cliff (P : Int) (hP : 4 ≤ P) :
    imputado (limiar P - 1) P = P ∧ imputado (limiar P) P = limiar P ∧
    imputado (limiar P) P < imputado (limiar P - 1) P ∧
    30 * P ≤ 100 * (imputado (limiar P - 1) P - imputado (limiar P) P) + 100 := by
  unfold imputado limiar trigR
  have h1 : 100 * ((70 * P + 99) / 100 - 1) < 70 * P := by omega
  have h2 : ¬ (100 * ((70 * P + 99) / 100) < 70 * P) := by omega
  simp [h1, h2]; omega

/-- Taxable income is at least the declared income (n.º 4 never lowers what was declared). -/
theorem imputed_ge (d P : Int) (hd : 0 ≤ d) : d ≤ imputado d P := by
  unfold imputado trigR; split <;> simp_all; omega

/-- A table row (threshold, coefficient in milli-percent): the row contributes `coef·v` when the
value reaches the threshold. Source: DL 398/1998 [anexo] art. 89-A n.º 4 (table not in DB; row
values are parameters) and n.º 9 (market value). -/
def rowPadrao (thr coef v : Int) : Int := if v ≥ thr then coef * v else 0

/-- For every row, a cliff of `coef·thr` at the threshold (immediate from the row model)… -/
theorem row_cliff (thr coef : Int) : rowPadrao thr coef (thr - 1) = 0 ∧
    rowPadrao thr coef thr = coef * thr := by
  unfold rowPadrao; constructor <;> (split <;> omega)

/-- …and monotone in the asset value (non-negative coefficient and threshold). -/
theorem row_mono (thr coef v v' : Int) (hc : 0 ≤ coef) (ht : 0 ≤ thr) (h : v ≤ v') :
    rowPadrao thr coef v ≤ rowPadrao thr coef v' := by
  unfold rowPadrao
  split <;> split
  · exact Int.mul_le_mul_of_nonneg_left h hc
  · omega
  · exact Int.mul_nonneg hc (by omega)
  · omega

/-- Cumulative reading of n.º 2 a) ("bens adquiridos no ano em causa ou nos três anos anteriores")
and n.º 4 ("no ano em causa, e no caso das alíneas a) e b) do n.º 2, nos três anos seguintes"):
number of yearly assessments `t ∈ [a, a+3]` that impute an asset acquired in year `a` to year `s`.
Source: DL 398/1998 [anexo] art. 89-A n.ºs 2 a), 4 (vigor 1900-01-01). -/
def mult (a s : Nat) : Nat :=
  b2n (decide (a ≤ s ∧ s ≤ a + 3)) + b2n (decide (a + 1 ≤ s ∧ s ≤ a + 4)) +
  b2n (decide (a + 2 ≤ s ∧ s ≤ a + 5)) + b2n (decide (a + 3 ≤ s ∧ s ≤ a + 6))

theorem mult_at (a k c : Nat) (h : c = (if k = 0 ∨ k = 6 then 1 else if k = 1 ∨ k = 5 then 2 else
    if k = 2 ∨ k = 4 then 3 else if k = 3 then 4 else 0)) : mult a (a + k) = c := by
  subst h; simp only [mult, b2n, decide_eq_true_eq]
  repeat' split
  all_goals omega
/-- FINDING: one acquisition is imputed four times in year a+3… -/
theorem cumulative_mult_peak (a : Nat) : mult a (a + 3) = 4 ∧ ∀ s, mult a s ≤ 4 := by
  refine ⟨by simp [mult, b2n], fun s => ?_⟩
  simp only [mult, b2n]; split <;> split <;> split <;> split <;> omega

/-- …over exactly the seven years a … a+6… -/
theorem cumulative_support (a s : Nat) : 0 < mult a s ↔ a ≤ s ∧ s ≤ a + 6 := by
  simp only [mult, b2n]; split <;> split <;> split <;> split <;> simp_all <;> omega

/-- …totalling 16 asset-years (1+2+3+4+3+2+1), against 7 if each year counts it once. -/
theorem cumulative_mult_total (a : Nat) :
    mult a a + mult a (a+1) + mult a (a+2) + mult a (a+3) + mult a (a+4) + mult a (a+5) +
      mult a (a+6) = 16 := by
  have h0 := mult_at a 0 1 rfl; simp only [Nat.add_zero] at h0
  rw [h0, mult_at a 1 2 rfl, mult_at a 2 3 rfl, mult_at a 3 4 rfl, mult_at a 4 3 rfl,
    mult_at a 5 2 rfl, mult_at a 6 1 rfl]

/-- 89-A n.º 5 a): taxable (category G) = "a diferença entre o acréscimo de património ou a despesa
efectuada, e os rendimentos declarados" in the 87 f) case.
Source: DL 398/1998 [anexo] art. 89-A n.º 5 a) (vigor 1900-01-01). -/
def imputado87f (acrescimo decl : Int) (faltaDecl div : Bool) : Int :=
  if art87f acrescimo faltaDecl div then max 0 (acrescimo - decl) else 0

/-- FINDING: the 100 000 € cliff: one cent more makes the whole increase taxable. -/
theorem art87f_cliff : imputado87f 10000000 0 true false = 0 ∧
    imputado87f 10000001 0 true false = 10000001 := by decide

/-- 87 n.º 2: when d) and f) both apply, "a avaliação indirecta deve ser efectuada nos termos dos
n.os 3 e 5 do artigo 89.º-A" (difference method) instead of the table.
Source: DL 398/1998 [anexo] art. 87 n.º 2 (vigor 2009-09-06). -/
def metodoN2 (acrescimo decl : Int) : Int := decl + max 0 (acrescimo - decl)

/-- The n.º 2 choice is not "the higher of the two" nor "the lower" — shown with the table padrão as
a free parameter unrelated to the acquisition (the table is not in the DB), so this is weak. -/
theorem n2_choice_not_dominant :
    (metodoN2 20000000 0 > imputado 0 15000000) ∧ (metodoN2 11000000 0 < imputado 0 30000000) := by
  decide

/-! ## 12. LGT arts. 91–94 — revision of indirectly assessed taxable matter -/

/-- Request "no prazo de 30 dias contados a partir da data da notificação"; aggravation "até 5% da
colecta reclamada" (milli-percent cap). Source: DL 398/1998 [anexo] art. 91 n.ºs 1, 9
(vigor 2003-01-01). -/
def pedidoTempestivo (notif pedido : Nat) : Bool := decide (pedido ≤ notif + 30)
def agravamentoMax (colecta : Int) : Int := colecta * 5000

/-- A schedule (days counted from receipt of the request): designation `des` ("no prazo de 8 dias"),
convocation `conv` (not before designation, "antecedência não inferior a oito dias"), first meeting
`m1`. Reading R: meeting "no prazo máximo de 15 dias" from receipt; reading D: from designation.
Source: DL 398/1998 [anexo] art. 91 n.ºs 3, 5 (vigor 2003-01-01). -/
def agendaOk (fromDesignation : Bool) (des conv m1 : Nat) : Prop :=
  des ≤ 8 ∧ des ≤ conv ∧ conv + 8 ≤ m1 ∧ m1 ≤ (if fromDesignation then des + 15 else 15)

/-- FINDING: under reading R the AT really has only 7 of its 8 days to designate. -/
theorem meeting_from_request_needs_7 (des conv m1 : Nat) (h : agendaOk false des conv m1) : des ≤ 7 := by
  unfold agendaOk at h; simp at h; omega

theorem meeting_from_designation_feasible (des : Nat) (h : des ≤ 8) : agendaOk true des des (des + 8) := by
  unfold agendaOk; simp; omega

/-- Second meeting "para o 5.º dia subsequente"; independent expert's written observations "no prazo
de cinco dias a seguir à reunião"; procedure "concluído no prazo de 30 dias contados do seu início".
Source: DL 398/1998 [anexo] art. 91 n.ºs 6, 7 (vigor 2003-01-01); art. 92 n.º 2 (vigor 1900-01-01). -/
def fimPiorCaso (m1 : Nat) : Nat := m1 + 5 + 5
def prazo92 (inicio : Nat) : Nat := inicio + 30

/-- FINDING: with reading D and the 30 days of 92 n.º 2 counted from the request, a lawful schedule
overruns… -/
theorem revision_overrun_if_start_request :
    agendaOk true 8 8 23 ∧ prazo92 0 < fimPiorCaso 23 := by
  unfold agendaOk prazo92 fimPiorCaso; decide

/-- …while counting the 30 days from the first meeting always fits. -/
theorem revision_fits_if_start_meeting (fd : Bool) (des conv m1 : Nat) (_h : agendaOk fd des conv m1) :
    fimPiorCaso m1 ≤ prazo92 m1 := by unfold fimPiorCaso prazo92; omega

/-- Reading R with start at the request also fits. -/
theorem revision_fits_R (des conv m1 : Nat) (h : agendaOk false des conv m1) :
    fimPiorCaso m1 ≤ prazo92 0 := by unfold agendaOk at h; simp at h; unfold fimPiorCaso prazo92; omega

/-- FINDING: an 8-day notice (n.º 5) for the second meeting on the 5th day (n.º 6) would have to be
sent at least 3 days *before* the missed first meeting that triggers it. -/
theorem second_meeting_notice_impossible (m1 notice : Nat) (h : notice + 8 ≤ m1 + 5) :
    notice < m1 := by omega

/-- Independent experts: no public financial office "nos últimos três anos", activity "há mais de 10
anos", no services to the taxpayer "há menos de três anos". Commission: lists "trienal", members
"por um período de seis anos", fiscalists out of the AT "nos últimos cinco anos".
Source: DL 398/1998 [anexo] art. 93 n.ºs 2, 3 (vigor 2000-01-01); art. 94 n.ºs 1, 3, 6
(vigor 2021-02-27). -/
def peritoElegivel (anosDesdeCargo anosAtividade anosDesdeServico : Nat) : Bool :=
  decide (anosDesdeCargo ≥ 3) && decide (anosAtividade > 10) && decide (anosDesdeServico ≥ 3)
def fiscalistaElegivel (anosForaAT : Nat) : Bool := decide (anosForaAT ≥ 5)

/-- Eligibility only improves with time when no new office or service intervenes. -/
theorem perito_mono (a b c k : Nat) :
    peritoElegivel a b c = true → peritoElegivel (a + k) (b + k) (c + k) = true := by
  simp [peritoElegivel]; omega

/-- A fiscalist eligible for the Commission (5-year cooling-off) also meets the independent expert's
3-year cooling-off conditions (given the 10-year activity requirement). -/
theorem commission_cooling_stricter (n : Nat) :
    fiscalistaElegivel n = true → peritoElegivel n 11 n = true := by
  simp [fiscalistaElegivel, peritoElegivel]; omega

end Law.Fiscal.CIVA_LGT
