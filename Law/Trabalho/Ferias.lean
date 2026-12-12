import Law.Common

/-!
# Código do Trabalho — annual leave arithmetic (arts. 237.º–239.º)

## What is formalized (sources, all `Lei 7/2009 [anexo]`, text read from `data/dre.sqlite3`)
* art. 237.º n.º 1 (vigor 1900-01-01): leave vests on 1 January.
* art. 238.º n.ºs 1, 2, 5 (vigor 2012-08-01): minimum 22 working days (Mon–Fri, holidays excluded);
  days above 20 may be renounced.
* art. 239.º n.ºs 1–4 (vigor 1900-01-01): admission year — 2 working days per month of contract, up to
  20, enjoyable after 6 complete months; if the calendar year ends before that, until 30 June of the
  next year; at most 30 working days in the same calendar year; contracts < 6 months — 2 days per
  *complete* month.

Two readings of 239.º n.º 1 "por cada mês de duração do contrato" (n.º 4 says "mês completo", n.º 1
does not): **started** calendar months vs **complete** months in the admission year. Admission is on
day `dd` of month `k` (1–12).

## FINDINGS
* `adm_lt_annual`: the admission-year entitlement is always < 22 — even someone admitted on 1 January
  gets at most 20 days in that year, 2 less than the annual minimum of 238.º n.º 1.
* `adm_full_iff`: the 20-day cap is reached iff ≥ 10 months are counted.
* `cap30_binds_iff`: the 30-day ceiling of 239.º n.º 3 binds in the following year iff the carried-over
  admission-year entitlement counts ≥ 5 months.
* `cap30_binds_started`, `cap30_binds_complete`: combined with the carry-over condition of n.º 2, the
  ceiling bites only for admissions from 2 July to 31 August (started-months reading) but only from
  2 July to 1 August (complete-months reading) — the two readings of n.º 1 disagree for 2–31 August.
* `cap30_loss_le_4`: the ceiling never removes more than 4 days.
* `short_le_adm`: the n.º 4 rule (complete months) never exceeds the n.º 1 rule (started months).
* `weekdays_29_lt_22`, `weekdays_32_ge_22`: 22 working days (holiday-free) need at least 30 and at most
  32 consecutive calendar days, whatever the starting weekday.

## Left out
* Holidays (238.º n.º 2) except as an upper bound; 238.º n.º 3 (rest days on weekdays); the
  "correspondente proporção" of n.º 5 in the admission year; 239.º n.ºs 5–6; IRCT derogations.
-/

namespace Law.Trabalho.Ferias

/-- Source: Lei 7/2009 [anexo] art. 238 n.º 1 (vigor 2012-08-01)
"O período anual de férias tem a duração mínima de 22 dias úteis." -/
def annualMin : Nat := 22

/-- Source: Lei 7/2009 [anexo] art. 238 n.º 5 (vigor 2012-08-01) "O trabalhador pode renunciar ao gozo
de dias de férias que excedam 20 dias úteis …" -/
def renounceable (days : Nat) : Nat := days - 20

/-- Source: Lei 7/2009 [anexo] art. 239 n.º 1 (vigor 1900-01-01) "No ano da admissão, o trabalhador
tem direito a dois dias úteis de férias por cada mês de duração do contrato, até 20 dias, cujo gozo pode
ter lugar após seis meses completos de execução do contrato." `m` = months counted. -/
def adm (m : Nat) : Nat := min 20 (2 * m)

/-- Source: Lei 7/2009 [anexo] art. 239 n.º 3 (vigor 1900-01-01) "Da aplicação do disposto nos números
anteriores não pode resultar o gozo, no mesmo ano civil, de mais de 30 dias úteis de férias …" -/
def yearCap : Nat := 30

/-- Source: Lei 7/2009 [anexo] art. 239 n.º 4 (vigor 1900-01-01) "No caso de a duração do contrato de
trabalho ser inferior a seis meses, o trabalhador tem direito a dois dias úteis de férias por cada mês
completo de duração do contrato …" -/
def short (completeM : Nat) : Nat := 2 * completeM

/-- Reading S: months started in the admission year (admission in month `k`). -/
def startedMonths (k : Nat) : Nat := 13 - k
/-- Reading C: complete months by 31 December (admission on day `dd` of month `k`). -/
def completeMonths (k dd : Nat) : Nat := if dd = 1 then 13 - k else 12 - k

/-- Six complete months have not elapsed by 31 December ⇒ 239.º n.º 2 carries the admission-year days
into the next year.
Source: Lei 7/2009 [anexo] art. 239 n.º 2 (vigor 1900-01-01) "No caso de o ano civil terminar antes
de decorrido o prazo referido no número anterior, as férias são gozadas até 30 de Junho do ano
subsequente." -/
def carryover (k dd : Nat) : Prop := 7 < k ∨ (k = 7 ∧ 1 < dd)

/-- Days enjoyable in the year after admission, before the 30-day cap: carried-over admission days
plus the full entitlement vesting on 1 January.
Source: Lei 7/2009 [anexo] art. 237 n.º 1 (vigor 1900-01-01) "… um período de férias retribuídas, que
se vence em 1 de Janeiro." -/
def nextYearUncapped (m : Nat) : Nat := adm m + annualMin

theorem adm_lt_annual (m : Nat) : adm m < annualMin := by unfold adm annualMin; omega

theorem adm_mono {m m' : Nat} (h : m ≤ m') : adm m ≤ adm m' := by unfold adm; omega

theorem adm_full_iff (m : Nat) : adm m = 20 ↔ 10 ≤ m := by unfold adm; omega

theorem cap30_binds_iff (m : Nat) : yearCap < nextYearUncapped m ↔ 5 ≤ m := by
  unfold yearCap nextYearUncapped adm annualMin; omega

theorem cap30_binds_started (k dd : Nat) (hk : 1 ≤ k ∧ k ≤ 12) (hc : carryover k dd) :
    yearCap < nextYearUncapped (startedMonths k) ↔ (k = 7 ∨ k = 8) := by
  rw [cap30_binds_iff]; unfold startedMonths; unfold carryover at hc; omega

theorem cap30_binds_complete (k dd : Nat) (hk : 1 ≤ k ∧ k ≤ 12) (hc : carryover k dd) :
    yearCap < nextYearUncapped (completeMonths k dd) ↔ (k = 7 ∨ (k = 8 ∧ dd = 1)) := by
  rw [cap30_binds_iff]; unfold completeMonths; unfold carryover at hc
  by_cases hd : dd = 1
  · rw [if_pos hd]; omega
  · rw [if_neg hd]; omega

/-- The readings disagree on August admissions (after the 1st). -/
theorem readings_disagree_august :
    carryover 8 15 ∧ yearCap < nextYearUncapped (startedMonths 8) ∧
    ¬ yearCap < nextYearUncapped (completeMonths 8 15) :=
  ⟨by unfold carryover; decide, by decide, by decide⟩

theorem cap30_loss_le_4 (k dd : Nat) (hk : 1 ≤ k ∧ k ≤ 12) (hc : carryover k dd) :
    nextYearUncapped (startedMonths k) - yearCap ≤ 4 ∧
    nextYearUncapped (completeMonths k dd) - yearCap ≤ 4 := by
  unfold nextYearUncapped startedMonths completeMonths adm annualMin yearCap
  unfold carryover at hc; constructor <;> (try split) <;> omega

/-- Without carry-over, the admission-year days alone never reach the 30-day cap. -/
theorem no_carry_no_cap (m : Nat) : adm m ≤ yearCap := by unfold adm yearCap; omega

theorem short_le_adm (c s : Nat) (hcs : c ≤ s) (h6 : c < 6) : short c ≤ adm s := by
  unfold short adm; omega

theorem renounce_at_min : renounceable annualMin = 2 := by decide

theorem renounce_keeps_20 (days : Nat) (h : annualMin ≤ days) : days - renounceable days = 20 := by
  unfold renounceable annualMin at *; omega

/-! ### 22 working days in calendar days (238.º n.º 2, holiday-free) -/

/-- Mon–Fri among `n` consecutive days starting on weekday `w` (0 = Monday, as `Law.Date.weekday`).
Source: Lei 7/2009 [anexo] art. 238 n.º 2 (vigor 2012-08-01) "Para efeitos de férias, são úteis os
dias da semana de segunda-feira a sexta-feira, com excepção de feriados." -/
def weekdaysIn (w : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => weekdaysIn w n + (if (w + n) % 7 < 5 then 1 else 0)

theorem weekdaysIn_mono (w : Nat) {n n' : Nat} (h : n ≤ n') : weekdaysIn w n ≤ weekdaysIn w n' := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => simp only [weekdaysIn]; omega

theorem weekdays_29_lt_22 : ∀ w, w < 7 → weekdaysIn w 29 < annualMin := by decide

theorem weekdays_32_ge_22 : ∀ w, w < 7 → annualMin ≤ weekdaysIn w 32 := by decide

/-- Hence for every `n ≤ 29`, `n` consecutive days never contain 22 working days. -/
theorem min_span_30 (w n : Nat) (hw : w < 7) (hn : n ≤ 29) : weekdaysIn w n < annualMin :=
  Nat.lt_of_le_of_lt (weekdaysIn_mono w hn) (weekdays_29_lt_22 w hw)

/-- Leave starting Monday 4 Jan 2027: 22 working days end on day 30 (Tuesday 2 Feb 2027). -/
example : Law.Date.weekday ⟨2027, 1, 4⟩ = 0 ∧ weekdaysIn 0 30 = 22 ∧ weekdaysIn 0 29 = 21 := by decide

end Law.Trabalho.Ferias
