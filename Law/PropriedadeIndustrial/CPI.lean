import Law.Common

/-!
# Código da Propriedade Industrial — terms, renewals, fees and grace periods, procedural deadlines,
# non-use of marks, crimes and contraordenações

## What is formalized (sources: `DL 110/2018 [anexo]`, the CPI as consolidated in `data/dre.sqlite3`;
## one fragment per article, no republication duplicates; vigor per docstring)
* Terms and renewals: arts. 100 (patent 20 y), 63–64 (provisional application: 10-month search,
  12-month conversion, 18-month publication, term counted from the provisional date), 50 n.ºs 5–7 /
  119 n.ºs 4–6 (dual patent + UM protection within one year), 142 (UM 6 + 2 + 2, cap 10), 155 n.º 5,
  162, 172 (topographies), 195 (designs 5-year renewals to 25), 247 (marks), 291 (logos), 304 (DO/IG
  unlimited, mentioned), 36 n.º 1 (lapse on expiry). A generic renewal-process model (`Scheme`) runs
  arbitrary request sequences.
* Fees: arts. 367 n.ºs 1–2, 368 n.ºs 1–7 (exigible annuities/quinquennia, six-month payment window,
  six-month surcharge period, CCP annuities, grant fees, first annuity of EP/PCT rights), 369
  (revalidation: 1 year, triple fees), 370 (80 % reduction to the 7th annuity / 2nd quinquennium),
  372 (suspension while litigation pending). Restoration of rights, art. 8 n.ºs 2–4.
* Procedure: art. 27 (continuous deadlines), a 39-row table of administrative deadlines with their
  extensions (arts. 8, 10, 14, 17, 22, 41, 56, 62, 67, 70, 88, 97, 112, 113, 118, 126, 129, 132, 179,
  187, 204, 205, 227, 229, 230, 239, 262, 263, 264, 269, 369), arts. 22/26/41 (modification, title
  delivery, appeal), 69/131/190 (publication and deferral), 70 n.º 2, 13 n.º 7 + 8 n.º 3 (priority
  declaration), 56/179 (grace for disclosures), 82/95 (translations with surcharge), 117 n.ºs 2, 7
  (paediatric CCP extension), 42–43, 48, 207, 266, 312, 341, 360 (court/customs day deadlines).
* Substantive rules with deadlines: 107 n.º 2 / 109 n.º 2 (exploitation duty), 58 n.º 3 b)–c), n.º 5,
  59 n.º 2 (employee and public-research inventions), 213 (free mark), marks: 227, 230, 263 (proof of
  use for marks registered ≥ 5 y), 267 n.º 4, 268 n.ºs 1, 4–7 (non-use lapse), 261 (tolerance),
  34 n.º 7 (5-year annulment), 32 n.º 2, 4 n.º 5, 353 (trade-secret prescription).
* Crimes arts. 318–327 and 328 (queixa) measured against the Código Penal general part (`DL 48/1995
  [corpo]` arts. 23 n.º 1, 41 n.ºs 1–2, 47 n.ºs 1–2, 90-B n.ºs 2, 3, 5, 115 n.º 1, 118 n.ºs 1, 4) and,
  via CPI art. 316, `DL 28/1984 [corpo]` art. 7 n.º 4.
* Contraordenações arts. 317 n.º 2, 330–336 with the RJCE frames, size classes and crime/coima
  concurrence (`DL 9/2021 [decreto]` art. 167 — the DB fragment that embeds the annexed RJCE, arts. 18,
  19 n.º 1, 27).

Units: months (ℕ) unless stated; days for CP fines and court deadlines; euros (ℕ) for the RJCE table;
cents for CP daily rates. Paris-Convention priority periods and the PTE/EUR rate are parameters.

## FINDINGS (all proved below)
* `um_cap_redundant`, `um_cap_reached`, `um_cap_allows_exactly_two`: art. 142 n.º 4's 10-year cap is
  never binding on top of n.ºs 1–3, and conversely the cap alone allows exactly two 2-year extensions —
  n.º 3's "último" and n.º 4 are mutually redundant. `um_terms` (∀ request sequences, the cap-only
  renewal process yields exactly a term 6 + 2k, k ≤ 2, of n.ºs 1–3); `um_validity_le` (holds by
  construction, the scheme embeds the cap) / `um_validity_max` / `um_early_request_void`.
* `design_terms` (∀ request sequences: term = 5(k+1) years, k ≤ 4), `design_fifth_refused`;
  `mark_unbounded`, `logo_unbounded` (∀ horizon, in-time renewals exceed it).
* `dual_span_le`, `dual_span_attained`: with the one-year window of arts. 50 n.º 6 / 119 n.º 5 an
  invention can be covered for at most 21 years from the first filing (UM first, patent 12 months
  later), one year beyond art. 100's 20 years (national filings only; Paris priority and CCPs are
  outside the model). `provisional_term_window`: a provisional application
  costs 0–11 months of term measured from the definitive application, never adds any.
* `topo_172a_idle`, `topo_172a_equal_iff`: the art. 172 a) lapse (10 years from 31 December of the
  start year) is never earlier than the art. 162 term (10 years from the start date) and coincides only
  for a 31-December start — since art. 36 n.º 1 a) already extinguishes the right at the end of its term,
  **art. 172 a) can never be the operative ground of lapse**. `topo_172b_bites_iff`: art. 172 b) cuts
  the term of an unexploited topography iff it was filed > 5 years after fixation;
  `topo_latest_filing_zero`: filed on the last day art. 155 n.º 5 allows, it lapses the day it is
  filed (zero protection). `topo_min_after_filing`: an exploited one always gets ≥ 8 years after filing.
* `payStatus_mono`, `payable_iff`: the art. 368 payment regime is a gap-free, forward-only sequence
  (normal six months before the due date, surcharge six months after, then lapse), total window 12 months.
  `patent_grace_inside_term`: even the 20th annuity's surcharge period ends 6 months before expiry.
  `um_annuity7_alignment`: the UM's 7th annuity falls due exactly at the end of the 6-year base term;
  every effective art. 142 n.º 2 extension request lies in its normal window (they coincide except
  for the due date itself), and during its surcharge period an extension request has no effect. `design_quinq_renewal`, `design_quinq_due_at_period_end`: exigible
  quinquennia 2–5 ↔ the four renewals of art. 195.
* `um_base_all_reduced`, `patent_reduced_count`: art. 370's reduction covers every annuity exigible in
  a UM's base term but only 5 of a patent's 18 annuities and 1 design quinquennium.
* `restore13_readings_agree`, `restore13_within_general`: the two readings of art. 8 n.º 3 (replacing
  only the one-year cap vs replacing n.º 2 entirely) coincide whenever the impediment lasted until the
  missed deadline. `act_readings_differ_iff`: art. 8 n.º 4 read literally lets the omitted act be
  performed after the absolute one-year limit exactly when the impediment ceased > 10 months after the
  deadline. `reval_outlasts_restore`: for non-payment, revalidation (art. 369) always outlasts
  restoration (art. 8). `reval_dearer_iff`, `suspended_no_lapse`.
* `ccp_cliff`, `ccp_mono`: art. 368 n.º 4 — a CCP valid 5 months pays no annuity, one valid 6 months
  pays a full one.
* `prazos_ext_le_base`, `prazos_three_month_base`, `proof_of_use_symmetry`: across the 39 selected
  party deadlines of the `prazos` table no extension exceeds its base and no total exceeds 3 months;
  within the table the only 3-month base is the compulsory-licence appeal (art. 113 n.º 2), longer than
  the general appeal (art. 41). The table is a curated selection: deadlines modelled elsewhere (art. 82
  n.ºs 1, 3: 3 + 1 months with surcharge; art. 13 n.º 7: 4 months; art. 58 n.º 3 b), e): 3 months) and
  INPI's own deadlines (e.g. art. 118 n.º 1, 12 months) are not in it.
  `modif_after_appeal_iff`: the ex officio modification window (art. 22, 2 months from publication)
  outlasts the appeal deadline (art. 41) exactly when the appellant's certificate predates publication;
  `title_before_modif_iff`: a title (art. 26) can then even be delivered while the decision is still
  modifiable. `um_deferral_equals_patent`: under maximal deferral the "accelerated" UM is published
  exactly when a patent is. `ep_vs_fee_grace`: 1-month surcharge period for EP translations vs 6 for fees.
* `exploit_grant_governs_iff`, `exploit_after_expiry_iff`: art. 107 n.º 2's grant-based limb governs
  iff grant ≥ 12 months after filing (the limbs tie at exactly 12); with grant ≥ 17 years after
  filing the exploitation deadline is not before expiry, so the duty never bites.
  `inform_le`, `inform_extended`: art. 58 n.º 3 c) can push the employee's information deadline one
  month beyond the 3 months of b), never more.
* Marks: `national_nonuse_coherent`, `national_threshold_tight`: the 5-year "registada há pelo menos
  cinco anos" threshold of arts. 227/230/263 is exactly the earliest moment non-use lapse is possible
  for national marks; `intl_gap`: for international marks (268 n.ºs 6–7) the two come apart.
  `r267_agree_iff`, `r267_readingII_incoherent`, `r267_readingIII_sub_I`: art. 267 n.º 4's garbled
  "contados a partir do fim do período" — reading II (3 months from the end of the non-use period,
  dropping "imediatamente anteriores à apresentação") and the EU-style reading I (last 3 months before
  the request, after that end) agree iff the request comes within 3 months of the end; reading II
  disregards a resumption followed by 10 years of genuine use, contradicting 268 n.º 4. The conjunctive
  reading III (both anchors) is never wider than I, so it shares I's coherence; only II is incoherent.
  `tolerance_idle_readingA`, `tolerance_disjoint_readingA`, `tolerance_bites_readingB`: if tolerance
  (art. 261) runs only from knowledge of use of the *registered* later mark, it bars an annulment that
  art. 34 n.º 7's 5-year limit still allows only at the single boundary instant t = g + 60 with
  knowledge on the grant date (never if knowledge is later; 261 matters essentially only for opposing
  use); it bites on a non-degenerate interval iff knowledge may precede registration.
* Crimes: `crimes_within_cp`, `crimes_attempt_never`, `crimes_on_threshold`: no CPI crime exceeds 3
  years and the CPI has no attempt clause, so attempt is never punishable; 8 of 10 frames sit exactly on
  the art. 23 threshold. `crimes_prescription`, `prescription_mono`: all prescribe in 5 years, 325 on
  the 1-year edge. `lp_readings_differ_only_321`: CP art. 90-B n.º 2 (10 days per month) and n.º 3
  (same fine days) give the same legal-person maximum for every CPI crime except art. 321 (180 vs 120
  days) — 321 is the only frame off the 10-days-per-month ratio. `sale_milder`.
  `dl28_reading_inverts` (∀ days): if art. 316 imported DL 28/84 art. 7 n.º 4's daily rates
  (1 000$00–100 000$00), a legal person's fine would be capped below a natural person's (498,80 € vs
  500 €/day); the coherent reading is CP art. 90-B (`cp90B_dominates`).
* Coimas: `rjce_gravity_mono`, `rjce_size_mono`, `sizeOf_mono`. `prep_floor_inversion` (∀ offender
  class): the coima floor for merely *preparing* the crimes of arts. 322–324 (art. 333, grave: 650 € …
  12 000 €) exceeds the criminal-fine floor of the consummated crime (50 € / 1 000 €); with RJCE art.
  27 ("o mesmo facto" punished only as a crime) preparing and committing can cost less than preparing.
  `prep_ceiling_ok`; `prep_asymmetry` (preparatory acts for marks are the crime of 320 a), for
  names/logos/DO only a contraordenação).

## Deliberately left out
Fee amounts (portaria, art. 365), patentability/registrability criteria and grounds of refusal
(qualitative), the Paris-Convention priority periods (parameter `P`), EU-regulation CCP durations,
infringement remedies (arts. 337–352) without numeric content, partial renewals, Boletim provisions
(374–375). Deadlines measured in whole months; day-level calendar effects only for art. 172 a).
-/

namespace Law.PropriedadeIndustrial.CPI

/-! ## 0. Time

Time is counted in whole **months** (ℕ) from a reference date (usually the filing date, "data do
pedido"). Art. 27 makes every CPI deadline continuous, so month arithmetic is exact. Day-based
deadlines are kept in days; calendar dates (`Law.Date`) are used only for the topography rule of
art. 172 a), which is calendar-year based. -/

/-- Source: DL 110/2018 [anexo] art. 27 (vigor 1900-01-01): "Os prazos estabelecidos no presente
Código são contínuos." (Hence plain addition of months.) -/
def continuous : Bool := true

/-! ## 1. Durations of the rights -/

/-- Source: DL 110/2018 [anexo] art. 100 (vigor 1900-01-01): "A duração da patente é de 20 anos
contados da data do respetivo pedido." (months) -/
def patentTerm : Nat := 20 * 12

/-- Source: DL 110/2018 [anexo] art. 142 n.º 1 (vigor 1900-01-01): "A duração do modelo de utilidade
é de seis anos a contar da data da apresentação do pedido." -/
def umBase : Nat := 6 * 12

/-- Source: DL 110/2018 [anexo] art. 142 n.ºs 2–3 (vigor 1900-01-01): "prorrogação por um período de
dois anos" / "segundo e último pedido de prorrogação ... por novo período de dois anos". -/
def umExt : Nat := 2 * 12

/-- Source: DL 110/2018 [anexo] art. 142 n.º 3 (vigor 1900-01-01): "um segundo e último pedido". -/
def umMaxExt : Nat := 2

/-- Source: DL 110/2018 [anexo] art. 142 n.º 4 (vigor 1900-01-01): "A duração do modelo de utilidade
não pode exceder 10 anos a contar da data da apresentação do respetivo pedido." -/
def umCap : Nat := 10 * 12

/-- Source: DL 110/2018 [anexo] art. 142 n.ºs 2–3, art. 195 n.º 2, art. 368 n.ºs 2 e 6 (vigor 1900-01-01):
requests/payments "nos últimos seis meses" of validity. -/
def lastSix : Nat := 6

/-- Literal reading of art. 142 n.ºs 1–3 after `k` granted extensions (only two are possible). -/
def umTermLit (k : Nat) : Nat := umBase + umExt * min k umMaxExt

/-- With the cap of art. 142 n.º 4 applied on top. -/
def umTerm (k : Nat) : Nat := min (umTermLit k) umCap

/-- The n.º 4 cap is never binding on top of n.ºs 1–3 (it is redundant). -/
theorem um_cap_redundant (k : Nat) : umTerm k = umTermLit k := by
  simp only [umTerm, umTermLit, umBase, umExt, umMaxExt, umCap]; omega

/-- ... and n.ºs 1–3 exhaust it exactly: two extensions reach the 10-year cap. -/
theorem um_cap_reached : umTermLit 2 = umCap := by decide

/-- Conversely, without the word "último" of n.º 3, the cap n.º 4 alone would allow exactly two
extensions: the two limits are mutually redundant. -/
theorem um_cap_allows_exactly_two (k : Nat) : umBase + umExt * k ≤ umCap ↔ k ≤ 2 := by
  simp only [umBase, umExt, umCap]; omega

/-! ### Generic renewal schemes (arts. 142, 195, 247, 291) -/

/-- A renewable right: first term, renewal period, request window ("últimos seis meses"), cap. -/
structure Scheme where
  first : Nat
  period : Nat
  window : Nat
  cap : Option Nat
  deriving Repr

/-- The renewal stays within the cap (if any). -/
def Scheme.capOk (s : Scheme) (V : Nat) : Bool :=
  match s.cap with
  | none => true
  | some c => decide (V + s.period ≤ c)

/-- One renewal request at month `t` while the right is valid until `V`. -/
def Scheme.step (s : Scheme) (V t : Nat) : Nat :=
  if V ≤ t + s.window ∧ t < V ∧ s.capOk V = true then V + s.period else V

/-- Validity after a sequence of renewal requests. -/
def Scheme.go (s : Scheme) : Nat → List Nat → Nat
  | V, [] => V
  | V, t :: ts => s.go (s.step V t) ts

def Scheme.validity (s : Scheme) (reqs : List Nat) : Nat := s.go s.first reqs

/-- Source: DL 110/2018 [anexo] art. 142 n.ºs 1–4 (vigor 1900-01-01). Utility model as a scheme. -/
def umScheme : Scheme := ⟨umBase, umExt, lastSix, some umCap⟩

/-- Source: DL 110/2018 [anexo] art. 195 n.ºs 1–2 (vigor 1900-01-01): "5 anos a contar da data do
pedido, podendo ser renovada ... por períodos iguais, até ao limite de 25 anos"; renewals "nos últimos
seis meses da validade do registo". -/
def designScheme : Scheme := ⟨5 * 12, 5 * 12, lastSix, some (25 * 12)⟩

/-- Source: DL 110/2018 [anexo] art. 247 (vigor 1900-01-01): "10 anos ... podendo ser indefinidamente
renovado ... por iguais períodos"; window from art. 368 n.º 6 ("últimos seis meses de validade"). -/
def markScheme : Scheme := ⟨10 * 12, 10 * 12, lastSix, none⟩

/-- Source: DL 110/2018 [anexo] art. 291 (vigor 1900-01-01): logótipo, "10 anos ... indefinidamente
renovado por iguais períodos". -/
def logoScheme : Scheme := ⟨10 * 12, 10 * 12, lastSix, none⟩

theorem step_le_cap (s : Scheme) (c : Nat) (hc : s.cap = some c) (V t : Nat) (h : V ≤ c) :
    s.step V t ≤ c := by
  unfold Scheme.step
  by_cases hh : V ≤ t + s.window ∧ t < V ∧ s.capOk V = true
  · rw [if_pos hh]
    have := hh.2.2
    simp only [Scheme.capOk, hc, decide_eq_true_eq] at this
    exact this
  · rw [if_neg hh]; exact h

theorem go_le_cap (s : Scheme) (c : Nat) (hc : s.cap = some c) :
    ∀ (reqs : List Nat) (V : Nat), V ≤ c → s.go V reqs ≤ c := by
  intro reqs
  induction reqs with
  | nil => intro V h; simpa [Scheme.go] using h
  | cons t ts ih =>
    intro V h
    simp only [Scheme.go]
    exact ih _ (step_le_cap s c hc V t h)

theorem go_form (s : Scheme) :
    ∀ (reqs : List Nat) (V : Nat), ∃ k, s.go V reqs = V + s.period * k := by
  intro reqs
  induction reqs with
  | nil => intro V; exact ⟨0, by simp [Scheme.go]⟩
  | cons t ts ih =>
    intro V
    simp only [Scheme.go, Scheme.step]
    split
    · obtain ⟨k, hk⟩ := ih (V + s.period)
      exact ⟨k + 1, by rw [hk, Nat.mul_succ]; omega⟩
    · exact ih V

/-- Every request sequence keeps a utility model within the 10-year cap. NB: `umScheme` enforces only
the n.º 4 cap (it has no extension counter), so this bound holds by construction; the content is in
`um_terms` below: the cap-only process yields exactly the "segundo e último" outcomes of n.ºs 1–3. -/
theorem um_validity_le (reqs : List Nat) : umScheme.validity reqs ≤ umCap :=
  go_le_cap umScheme umCap rfl reqs _ (by decide)

/-- ∀ request sequences, the cap-only process yields 6 + 2k years with k ≤ 2 = `umMaxExt`, i.e. one of
the terms `umTermLit k` of n.ºs 1–3: modelling n.º 4 alone already reproduces n.º 3's "último". -/
theorem um_terms (reqs : List Nat) :
    ∃ k, k ≤ umMaxExt ∧ umScheme.validity reqs = umTermLit k := by
  obtain ⟨k, hk⟩ := go_form umScheme reqs umBase
  have hle : umScheme.go umBase reqs ≤ 120 := go_le_cap umScheme 120 rfl reqs umBase (by decide)
  have hp : umScheme.period = 24 := rfl
  rw [hp] at hk
  show ∃ k, k ≤ umMaxExt ∧ umScheme.go umBase reqs = umTermLit k
  refine ⟨k, ?_, ?_⟩
  · simp only [umBase, umMaxExt] at *; omega
  · simp only [umTermLit, umBase, umExt, umMaxExt] at *; omega

/-- The cap is reachable: requests at months 70 and 94 (inside each last-six-months window). -/
theorem um_validity_max : umScheme.validity [70, 94] = umCap := by decide

/-- A request outside the last six months has no effect. -/
theorem um_early_request_void : umScheme.validity [60] = umBase := by decide

/-- Designs: every reachable term is 5·(k+1) years with at most 4 renewals (art. 195 n.º 1). -/
theorem design_terms (reqs : List Nat) :
    ∃ k, k ≤ 4 ∧ designScheme.validity reqs = 60 + 60 * k := by
  obtain ⟨k, hk⟩ := go_form designScheme reqs 60
  have hle := go_le_cap designScheme 300 rfl reqs 60 (by decide)
  have hp : designScheme.period = 60 := rfl
  rw [hp] at hk
  exact ⟨k, by omega, hk⟩

theorem design_max : designScheme.validity [59, 119, 179, 239] = 25 * 12 := by decide

/-- A fifth renewal request (inside the window) is refused by the 25-year limit. -/
theorem design_fifth_refused : designScheme.validity [59, 119, 179, 239, 299] = 25 * 12 := by decide

/-- Chain of in-time requests, one month before each expiry. -/
def chainFrom (p : Nat) : Nat → Nat → List Nat
  | _, 0 => []
  | V, n + 1 => (V - 1) :: chainFrom p (V + p) n

theorem go_chain (s : Scheme) (hcap : s.cap = none) (hw : 1 ≤ s.window) :
    ∀ n V, 1 ≤ V → s.go V (chainFrom s.period V n) = V + s.period * n := by
  intro n
  induction n with
  | zero => intro V _; simp [chainFrom, Scheme.go]
  | succ n ih =>
    intro V hV
    have hc : s.capOk V = true := by simp [Scheme.capOk, hcap]
    have hs : s.step V (V - 1) = V + s.period := by
      unfold Scheme.step; rw [if_pos ⟨by omega, by omega, hc⟩]
    simp only [chainFrom, Scheme.go]
    rw [hs, ih (V + s.period) (by omega), Nat.mul_succ]; omega

/-- Marks (art. 247) and logos (art. 291) are perpetual: any horizon is exceeded by in-time renewals. -/
theorem mark_unbounded (N : Nat) : ∃ reqs, N < markScheme.validity reqs := by
  refine ⟨chainFrom 120 120 N, ?_⟩
  have := go_chain markScheme rfl (by decide) N 120 (by decide)
  show N < markScheme.go 120 (chainFrom markScheme.period 120 N)
  rw [this]; show N < 120 + 120 * N; omega

theorem logo_unbounded (N : Nat) : ∃ reqs, N < logoScheme.validity reqs := by
  refine ⟨chainFrom 120 120 N, ?_⟩
  have := go_chain logoScheme rfl (by decide) N 120 (by decide)
  show N < logoScheme.go 120 (chainFrom logoScheme.period 120 N)
  rw [this]; show N < 120 + 120 * N; omega

/-- Maximum protection terms (months): patent 240, UM 120, design 300, topography 120
(art. 162, no renewal); marks/logos unbounded; DO/IG "duração ilimitada" (art. 304). -/
theorem max_terms_order : umCap < patentTerm ∧ patentTerm < 25 * 12 ∧ umCap = 10 * 12 := by decide

/-! ### Provisional patent application (arts. 63–64) -/

/-- Source: DL 110/2018 [anexo] art. 64 n.º 1 (vigor 1900-01-01): conversion "antes de expirado o
prazo de 12 meses a contar da apresentação do pedido provisório"; n.º 5: "a duração da patente ...
conta-se da data do pedido provisório". `p` provisional date, `c` conversion date. -/
def provisionalOk (p c : Nat) : Prop := p ≤ c ∧ c < p + 12

/-- Source: DL 110/2018 [anexo] art. 64 n.º 5 (vigor 1900-01-01). -/
def patentEndProvisional (p : Nat) : Nat := p + patentTerm

/-- Measured from the definitive (converted) application, a provisional costs between 0 and 11
months of term (and never adds any): the patent ends in (c + 228, c + 240]. -/
theorem provisional_term_window (p c : Nat) (h : provisionalOk p c) :
    c + 228 < patentEndProvisional p ∧ patentEndProvisional p ≤ c + patentTerm := by
  simp only [provisionalOk, patentEndProvisional, patentTerm] at *; omega

/-- Source: DL 110/2018 [anexo] art. 63 n.º 5 (vigor 1900-01-01): search "até um prazo máximo de 10
meses a contar da data do pedido provisório"; art. 64 n.º 4: publication "decorridos 18 meses". -/
def provSearchMax : Nat := 10
def provPublication : Nat := 18

/-- The optional search always lands before the conversion deadline and publication after it. -/
theorem provisional_pipeline (p s c : Nat) (hs : s ≤ p + provSearchMax) (hc : provisionalOk p c) :
    s < p + 12 ∧ c < p + provPublication := by
  simp only [provisionalOk, provSearchMax, provPublication] at *; omega

/-! ### Dual protection patent + utility model (arts. 50 n.ºs 5–7, 119 n.ºs 4–6) -/

/-- Source: DL 110/2018 [anexo] art. 50 n.º 6 / art. 119 n.º 5 (vigor 1900-01-01): both applications
"apenas pode ser admitida no período de um ano a contar da data da apresentação do primeiro pedido". -/
def dualOk (u p : Nat) : Prop := p ≤ u + 12 ∧ u ≤ p + 12

/-- Latest end of protection of an invention protected by a UM filed at `u` (max 10 y) and a patent
filed at `p` (20 y); art. 50 n.º 7 (UM lapses on grant of the patent) only shortens the UM part. -/
def dualEnd (u p : Nat) : Nat := max (u + umCap) (p + patentTerm)

/-- From the first filing, an invention can be protected for at most 21 years ... -/
theorem dual_span_le (u p : Nat) (h : dualOk u p) : dualEnd u p ≤ min u p + 252 := by
  simp only [dualOk, dualEnd, umCap, patentTerm] at *; omega

/-- ... and 21 years are attained (UM first, patent filed 12 months later), one year beyond art. 100. -/
theorem dual_span_attained : dualOk 0 12 ∧ dualEnd 0 12 = 252 := by
  simp only [dualOk, dualEnd, umCap, patentTerm]; omega

/-! ### Topographies of semiconductor products (arts. 155, 162, 172) -/

/-- Same calendar day `n` years later (CC art. 279 c) style). MODELLING: a 29 February start maps to an
invalid 29 February in a common year; the key-based comparisons below are unaffected. -/
def addYears (t : Law.Date) (n : Nat) : Law.Date := ⟨t.y + n, t.m, t.d⟩

/-- Source: DL 110/2018 [anexo] art. 162 (vigor 1900-01-01): "A duração do registo é de 10 anos,
contados da data do respetivo pedido, ou da data em que a topografia foi, pela primeira vez, explorada
em qualquer lugar, se esta for anterior." (`s` = the earlier of the two dates.) -/
def topoEnd162 (s : Law.Date) : Law.Date := addYears s 10

/-- Source: DL 110/2018 [anexo] art. 172 a) (vigor 1900-01-01): caduca "Decorridos 10 anos a contar do
último dia do ano civil em que o pedido de registo foi formalmente apresentado, ou do último dia do ano
civil em que a topografia foi explorada comercialmente ... se este for anterior". -/
def topoEnd172a (s : Law.Date) : Law.Date := ⟨s.y + 10, 12, 31⟩

/-- Art. 162's term always ends no later than art. 172 a)'s, and strictly earlier except for a
start on 31 December. Since art. 36 n.º 1 a) already makes the right lapse when its duration
expires, **art. 172 a) can never be the operative ground of lapse**. -/
theorem topo_172a_idle (s : Law.Date) (hm : s.m ≤ 12) (hd : s.d ≤ 31) :
    topoEnd162 s ≤ topoEnd172a s := by
  show (addYears s 10).key ≤ (topoEnd172a s).key
  simp only [addYears, topoEnd172a, Law.Date.key]; omega

theorem topo_172a_equal_iff (s : Law.Date) (hd : s.d ≤ 31) :
    (topoEnd162 s).key = (topoEnd172a s).key ↔ s.m = 12 ∧ s.d = 31 := by
  simp only [topoEnd162, addYears, topoEnd172a, Law.Date.key]; omega

/-- Example: filed 2 January 2026, art. 162 ends 2 January 2036; art. 172 a) 364 days later. -/
example : (topoEnd172a ⟨2026, 1, 2⟩).toDays - (topoEnd162 ⟨2026, 1, 2⟩).toDays = 364 := by decide

/-- Source: DL 110/2018 [anexo] art. 155 n.º 5 (vigor 1900-01-01): registration impossible "decorridos 2
anos a contar da primeira exploração comercial ... nem após o prazo de 15 anos a contar da data em que
esta tenha sido fixada, ou codificada, pela primeira vez, se nunca tiver sido explorada". Months:
`x` fixation, `f` filing (never exploited). -/
def topoFilingOkUnexploited (x f : Nat) : Prop := x ≤ f ∧ f ≤ x + 180

/-- Source: DL 110/2018 [anexo] art. 172 b) (vigor 1900-01-01): caduca "Se a topografia não tiver sido
explorada comercialmente, 15 anos após a data em que esta tinha sido fixada". Combined end with art. 162. -/
def topoEndUnexploited (x f : Nat) : Nat := min (f + 120) (x + 180)

/-- Art. 172 b) cuts the art. 162 term iff the filing came more than 5 years after fixation. -/
theorem topo_172b_bites_iff (x f : Nat) : topoEndUnexploited x f < f + 120 ↔ x + 60 < f := by
  simp only [topoEndUnexploited]; omega

/-- Cliff: an unexploited topography filed on the last admissible day of art. 155 n.º 5 lapses on
the very day it is filed — a registration with zero protection. -/
theorem topo_latest_filing_zero (x : Nat) :
    topoFilingOkUnexploited x (x + 180) ∧ topoEndUnexploited x (x + 180) = x + 180 := by
  simp only [topoFilingOkUnexploited, topoEndUnexploited]; omega

/-- Source: DL 110/2018 [anexo] art. 162 (vigor 1900-01-01), in months: 10 years from the filing `f`
or from the first exploitation `e`, whichever is earlier (art. 172 a) ends no earlier, `topo_172a_idle`). -/
def topoEndExploited (f e : Nat) : Nat := min f e + 120

/-- Source: DL 110/2018 [anexo] art. 155 n.º 5 (vigor 1900-01-01): no registration "decorridos 2 anos a
contar da primeira exploração comercial". -/
def topoFilingOkExploited (f e : Nat) : Prop := f ≤ e + 24

/-- For an exploited topography, art. 155 n.º 5 (filing ≤ 2 years after first exploitation `e`)
guarantees at least 8 years of protection after filing (attained when filed on the last day). -/
theorem topo_min_after_filing (f e : Nat) (h : topoFilingOkExploited f e) :
    f + 96 ≤ topoEndExploited f e := by
  simp only [topoFilingOkExploited, topoEndExploited] at *; omega

theorem topo_min_after_filing_tight (e : Nat) :
    topoFilingOkExploited (e + 24) e ∧ topoEndExploited (e + 24) e = (e + 24) + 96 := by
  simp only [topoFilingOkExploited, topoEndExploited]; omega

/-! ## 2. Fees, grace periods, revalidation, restoration (arts. 8, 367–372) -/

/-- Source: DL 110/2018 [anexo] art. 367 n.º 1 (vigor 1900-01-01): annuities "contam-se a partir das
datas dos respetivos pedidos". Annuity `n` (n ≥ 1) is due at the start of year `n`. -/
def annuityDue (f n : Nat) : Nat := f + 12 * (n - 1)

/-- Quinquennium `q` of a design is due at the start of the q-th five-year period. -/
def quinqDue (f q : Nat) : Nat := f + 60 * (q - 1)

/-- Source: DL 110/2018 [anexo] art. 368 n.º 1 (vigor 1900-01-01): "Apenas são exigíveis as anuidades
correspondentes ao 3.º ano de vigência e seguintes ... bem como o 2.º quinquénio e seguintes". -/
def annuityExigible (n : Nat) : Bool := 3 ≤ n
def quinqExigible (q : Nat) : Bool := 2 ≤ q

inductive PayStatus | tooEarly | normal | surcharge | lapsed
  deriving DecidableEq, Repr

/-- Source: DL 110/2018 [anexo] art. 368 n.º 2 (vigor 1900-01-01): paid "nos seis meses que antecipam
os respetivos vencimentos"; n.º 7: "podem, ainda, ser pagas com sobretaxa, no prazo de seis meses a
contar do termo da sua validade, sob pena de caducidade". -/
def payStatus (due t : Nat) : PayStatus :=
  if t + 6 < due then .tooEarly
  else if t ≤ due then .normal
  else if t ≤ due + 6 then .surcharge
  else .lapsed

def PayStatus.rank : PayStatus → Nat
  | .tooEarly => 0 | .normal => 1 | .surcharge => 2 | .lapsed => 3

/-- The payment regime only moves forward in time (no gaps, no returns). -/
theorem payStatus_mono (due t t' : Nat) (h : t ≤ t') :
    (payStatus due t).rank ≤ (payStatus due t').rank := by
  unfold payStatus
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    simp [PayStatus.rank] <;> omega

/-- The whole payment window (normal + surcharge) is exactly 12 months long. -/
theorem payable_iff (due t : Nat) :
    (payStatus due t = .normal ∨ payStatus due t = .surcharge) ↔ (due ≤ t + 6 ∧ t ≤ due + 6) := by
  unfold payStatus
  split <;> (try split) <;> (try split) <;> simp <;> omega

/-- Even the 20th annuity's surcharge period ends 6 months before the patent expires. -/
theorem patent_grace_inside_term (f n : Nat) (h3 : 3 ≤ n) (h20 : n ≤ 20) :
    annuityDue f n + 6 < f + patentTerm := by
  simp only [annuityDue, patentTerm]; omega

/-- Number of exigible annuities in the life of a patent (3rd…20th). -/
theorem patent_annuity_count :
    ((List.range 21).filter (fun n => annuityExigible n && n ≥ 1)).length = 18 := by decide

/-- UM (times from filing, as in `umScheme`): the 7th annuity falls due exactly when the base term of
6 years ends; every request time at which the art. 142 n.º 2 extension is effective lies in the 7th
annuity's normal payment window (the two windows coincide except for the due date itself, which this
model counts as a normal-payment day but not as "validity"); and during its surcharge period an
extension request has no effect. -/
theorem um_annuity7_alignment (t : Nat) :
    annuityDue 0 7 = umBase ∧
    (umScheme.step umBase t ≠ umBase → payStatus (annuityDue 0 7) t = .normal) ∧
    (payStatus (annuityDue 0 7) t = .surcharge → umScheme.step umBase t = umBase) := by
  have hs : umScheme.step umBase t = if 72 ≤ t + 6 ∧ t < 72 then 96 else 72 := by
    simp [Scheme.step, umScheme, Scheme.capOk, umBase, umExt, umCap, lastSix]
  have hd : annuityDue 0 7 = 72 := rfl
  refine ⟨rfl, ?_, ?_⟩
  · intro h; rw [hs] at h; rw [hd]; unfold payStatus
    split at h
    · rw [if_neg (by omega), if_pos (by omega)]
    · exact absurd rfl h
  · intro h; rw [hs]; rw [hd] at h; unfold payStatus at h
    have hn : ¬ (72 ≤ t + 6 ∧ t < 72) := by
      intro hc; rw [if_neg (by omega), if_pos (by omega)] at h; exact PayStatus.noConfusion h
    rw [if_neg hn]; rfl

/-- Designs: the exigible quinquennia (2nd…5th) correspond one-to-one to the 4 possible renewals,
and each is due exactly at the end of the period being renewed. -/
theorem design_quinq_renewal (f q : Nat) :
    (quinqExigible q = true ∧ quinqDue f q < f + 300) ↔ (2 ≤ q ∧ q ≤ 5) := by
  simp only [quinqExigible, quinqDue, decide_eq_true_eq]; omega

theorem design_quinq_due_at_period_end (f k : Nat) : quinqDue f (k + 2) = f + (60 + 60 * k) := by
  simp only [quinqDue]; omega

/-- Source: DL 110/2018 [anexo] art. 370 n.º 1 (vigor 1900-01-01): exemption "do pagamento de 80 % de
todas as taxas, até à 7.ª anuidade e até ao 2.º quinquénio". (fee in cents → reduced fee) -/
def reducedFee (F : Nat) : Nat := F * 20 / 100
def annuityReduced (n : Nat) : Bool := n ≤ 7
def quinqReduced (q : Nat) : Bool := q ≤ 2

/-- Every annuity exigible during a UM's base term (3rd–6th) is reduced; for patents only 5 of the
18 exigible annuities are. -/
theorem um_base_all_reduced (f n : Nat) (_h3 : annuityExigible n = true)
    (hin : annuityDue f n < f + umBase) : annuityReduced n = true := by
  simp only [annuityExigible, annuityReduced, annuityDue, umBase, decide_eq_true_eq] at *; omega

theorem patent_reduced_count :
    ((List.range 21).filter (fun n => annuityExigible n && annuityReduced n)).length = 5 ∧
    ((List.range 6).filter (fun q => quinqExigible q && quinqReduced q)).length = 1 := by decide

theorem reducedFee_le (F : Nat) : reducedFee F ≤ F := by simp only [reducedFee]; omega

/-- Source: DL 110/2018 [anexo] art. 369 n.ºs 1–2 (vigor 1900-01-01): revalidation "dentro do prazo
de um ano a contar da data de publicação do aviso de caducidade", "com o pagamento do triplo das taxas
em dívida". -/
def revalWindowEnd (pub : Nat) : Nat := pub + 12
def revalCost (F : Nat) : Nat := 3 * F

/-- Revalidation (3×) is dearer than the surcharge route iff the surcharge `S` is below twice the fee. -/
theorem reval_dearer_iff (F S : Nat) : F + S < revalCost F ↔ S < 2 * F := by
  simp only [revalCost]; omega

/-- Source: DL 110/2018 [anexo] art. 8 n.º 2 (vigor 1900-01-01): restoration request "no prazo de dois
meses a contar da cessação do facto que impediu o cumprimento do prazo, sendo apenas admitido, em
qualquer caso, no período de um ano a contar do termo do prazo não observado". `d` missed deadline,
`c` cessation of the impediment, `t` request. -/
def restoreOk (d c t : Nat) : Prop := t ≤ c + 2 ∧ t ≤ d + 12

/-- Source: DL 110/2018 [anexo] art. 8 n.º 3 (vigor 1900-01-01): for the deadlines of art. 13 "o
requerimento é apenas admitido no período de dois meses a contar do termo do prazo não observado".
Reading A: n.º 3 replaces only the one-year outer limit (n.º 2's two months from cessation still
apply). Reading B: n.º 3 replaces n.º 2 entirely. -/
def restore13A (d c t : Nat) : Prop := t ≤ c + 2 ∧ t ≤ d + 2
def restore13B (d _c t : Nat) : Prop := t ≤ d + 2

/-- The two readings of n.º 3 coincide whenever the impediment lasted until the missed deadline
(the only case in which it can have caused the failure, n.º 1). -/
theorem restore13_readings_agree (d c t : Nat) (h : d ≤ c) : restore13A d c t ↔ restore13B d c t := by
  simp only [restore13A, restore13B]; omega

/-- The n.º 3 window is always contained in n.º 2's when the impediment lasted to the deadline. -/
theorem restore13_within_general (d c t : Nat) (h : d ≤ c) (h3 : restore13B d c t) :
    restoreOk d c t := by
  simp only [restore13B, restoreOk] at *; omega

/-- Art. 8 n.º 4: the omitted act "deve ser cumprido no decurso do prazo de dois meses referido no
n.º 2" — literal: by `c + 2`; capped reading: also within the one-year limit. They differ exactly when
the impediment ceased more than 10 months after the missed deadline: then the literal reading lets the
act be performed after the absolute one-year limit of n.º 2. -/
def actDeadlineLit (_d c : Nat) : Nat := c + 2
def actDeadlineCap (d c : Nat) : Nat := min (c + 2) (d + 12)

theorem act_readings_differ_iff (d c : Nat) : actDeadlineLit d c ≠ actDeadlineCap d c ↔ d + 10 < c := by
  simp only [actDeadlineLit, actDeadlineCap]; omega

/-- For a right lost for non-payment (missed deadline = end of the surcharge period `due + 6`),
revalidation (art. 369, from publication `pub` of the lapse, which cannot precede it) always
outlasts restoration (art. 8: at most one year from the missed deadline). -/
theorem reval_outlasts_restore (due pub c t : Nat) (hpub : due + 6 ≤ pub)
    (hr : restoreOk (due + 6) c t) : t ≤ revalWindowEnd pub := by
  simp only [restoreOk, revalWindowEnd] at *; omega

/-- Source: DL 110/2018 [anexo] art. 372 n.ºs 1, 3–4 (vigor 1900-01-01): while a nullity/annulment case,
court action, arrest or seizure is pending, no lapse for non-payment; afterwards "Todas as taxas em
dívida devem ser pagas, sem qualquer sobretaxa, no prazo de um ano a contar da data de publicação do
aviso". -/
def suspendedLapse (pending : Bool) (notice t : Nat) : Bool := !pending && notice + 12 < t

/-- During a pending case the right never lapses for non-payment, whatever the time. -/
theorem suspended_no_lapse (n t : Nat) : suspendedLapse true n t = false := by
  simp [suspendedLapse]

/-- The post-suspension window (12 months, no surcharge) is twice the ordinary surcharge window. -/
theorem suspension_window_vs_grace (due notice t : Nat) (h : payStatus due t = .surcharge) :
    t - due ≤ 6 ∧ suspendedLapse false notice (notice + 12) = false := by
  refine ⟨?_, by simp [suspendedLapse]⟩
  unfold payStatus at h
  split at h <;> (try split at h) <;> (try split at h) <;> simp_all <;> omega

/-- Source: DL 110/2018 [anexo] art. 368 n.º 4 (vigor 1900-01-01): CCP annuities: the first "nos
últimos seis meses de validade da respetiva patente, não havendo lugar a esse pagamento quando o
período de validade do certificado for inferior a seis meses"; art. 367 n.º 2: counted from the day
after the patent's expiry. `v` = certificate validity in months. -/
def ccpPayments (v : Nat) : Nat := if v < 6 then 0 else (v + 11) / 12

theorem ccp_cliff : ccpPayments 5 = 0 ∧ ccpPayments 6 = 1 ∧ ccpPayments 12 = 1 ∧ ccpPayments 13 = 2 := by
  decide

theorem ccp_mono (v w : Nat) (h : v ≤ w) : ccpPayments v ≤ ccpPayments w := by
  unfold ccpPayments
  split <;> split <;> omega

/-- Source: DL 110/2018 [anexo] art. 368 n.º 5 (vigor 1900-01-01): grant fees "após a data da concessão
e até ao prazo máximo de seis meses a contar da data da publicação"; n.º 3: first annuity of
European/international/transformed rights "num prazo que não deve exceder três meses após a data do
primeiro aniversário que se seguir à data da validação ou da transformação". -/
def grantFeeOk (grant pub t : Nat) : Prop := grant ≤ t ∧ t ≤ pub + 6
def firstAnnivPayEnd (firstAnniv : Nat) : Nat := firstAnniv + 3

/-! ## 3. Procedural deadlines -/

/-- A procedural deadline (months): base, length of the single extension (0 = improrrogável). -/
structure Prazo where
  art : Nat
  num : Nat
  base : Nat
  ext : Nat
  deriving Repr, DecidableEq

/-- Source: DL 110/2018 [anexo] (vigor 1900-01-01), each row art./n.º as labelled:
10/8 (1, improrrogável); 14/1–2 (2 + 1); 17/1,4 (2 + 1); 17/2,4 (2 + 1); 22/3 (1 + 1); 56/2–3 (1 + 1);
62/7 (1 + 1); 67/2 (2, improrrogável); 67/3 (1, improrrogável); 70/5 (2); 88/6 (2); 97/3 (2);
112/3 (2); 113/2 (3); 118/3 (2); 126/4 (1 + 1); 129/2 (2, improrrogável); 129/3 (1, improrrogável);
132/5 (2); 179/3,6 (1 + 1); 179/5,6 (1 + 1); 187/3–4 (1 + 1); 204/6–7 (2 + 1); 204/8 (2, improrrogável);
204/9 (1, improrrogável); 205/1 (1, improrrogável); 227/2 (1 + 1); 229/5 (1 + 1); 230/1 (1 + 1);
239/2 (2); 262/6–7 (2 + 1); 262/8 (2); 262/9 (1); 263/4 (1 + 1); 264/1 (1); 269/3–4 (1 + 1);
8/7 (2); 369/4 (2); 41 (2). -/
def prazos : List Prazo :=
  [⟨10, 8, 1, 0⟩, ⟨14, 1, 2, 1⟩, ⟨17, 1, 2, 1⟩, ⟨17, 2, 2, 1⟩, ⟨22, 3, 1, 1⟩, ⟨56, 2, 1, 1⟩,
   ⟨62, 7, 1, 1⟩, ⟨67, 2, 2, 0⟩, ⟨67, 3, 1, 0⟩, ⟨70, 5, 2, 0⟩, ⟨88, 6, 2, 0⟩, ⟨97, 3, 2, 0⟩,
   ⟨112, 3, 2, 0⟩, ⟨113, 2, 3, 0⟩, ⟨118, 3, 2, 0⟩, ⟨126, 4, 1, 1⟩, ⟨129, 2, 2, 0⟩, ⟨129, 3, 1, 0⟩,
   ⟨132, 5, 2, 0⟩, ⟨179, 3, 1, 1⟩, ⟨179, 5, 1, 1⟩, ⟨187, 3, 1, 1⟩, ⟨204, 6, 2, 1⟩, ⟨204, 8, 2, 0⟩,
   ⟨204, 9, 1, 0⟩, ⟨205, 1, 1, 0⟩, ⟨227, 2, 1, 1⟩, ⟨229, 5, 1, 1⟩, ⟨230, 1, 1, 1⟩, ⟨239, 2, 2, 0⟩,
   ⟨262, 6, 2, 1⟩, ⟨262, 8, 2, 0⟩, ⟨262, 9, 1, 0⟩, ⟨263, 4, 1, 1⟩, ⟨264, 1, 1, 0⟩, ⟨269, 3, 1, 1⟩,
   ⟨8, 7, 2, 0⟩, ⟨369, 4, 2, 0⟩, ⟨41, 0, 2, 0⟩]

def Prazo.total (p : Prazo) : Nat := p.base + p.ext

/-- Within this table, no extension exceeds its base period and no deadline exceeds 3 months in total.
(The table is a selection: arts. 82 n.ºs 1, 3 (3 + 1), 13 n.º 7 (4) and 58 n.º 3 (3) are outside it.) -/
theorem prazos_ext_le_base : prazos.all (fun p => p.ext ≤ p.base && p.total ≤ 3) = true := by decide

/-- Within the table, the only base deadline of 3 months is the appeal against a compulsory licence
(art. 113 n.º 2), one month longer than the general appeal deadline of art. 41. -/
theorem prazos_three_month_base :
    (prazos.filter (fun p => p.base = 3)).map (·.art) = [113] := by decide

/-- The "one month, extendable by one" pattern of the proof-of-use incidents (227, 230, 263) is the
same as the caducidade answer (269); the nullity/annulment answer (204, 262) is 2 + 1. -/
theorem proof_of_use_symmetry :
    (prazos.filter (fun p => p.art = 227 || p.art = 230 || p.art = 263 || p.art = 269)).all
      (fun p => p.base = 1 && p.ext = 1) = true ∧
    (prazos.filter (fun p => (p.art = 204 || p.art = 262) && p.ext > 0)).all
      (fun p => p.base = 2 && p.ext = 1) = true := by decide

/-- Source: DL 110/2018 [anexo] art. 41 (vigor 1900-01-01): appeal "no prazo de dois meses a contar
da publicação ... ou da data da emissão das respetivas certidões, pedidas pelo recorrente, quando
forem anteriores". -/
def appealEnd (pub cert : Nat) : Nat := min pub cert + 2

/-- Source: DL 110/2018 [anexo] art. 22 n.º 1 (vigor 1900-01-01): modification "no prazo de dois meses
após a publicação de um despacho". -/
def modifEnd (pub : Nat) : Nat := pub + 2

/-- Source: DL 110/2018 [anexo] art. 26 (vigor 1900-01-01): titles delivered "decorrido um mês sobre o
termo do prazo de recurso". -/
def titleEarliest (pub cert : Nat) : Nat := appealEnd pub cert + 1

/-- The ex officio modification window (art. 22) outlasts the appeal deadline (art. 41) exactly when
the appellant's certificate predates publication: a decision can then be revoked after it can no
longer be appealed by that party. -/
theorem modif_after_appeal_iff (pub cert : Nat) : appealEnd pub cert < modifEnd pub ↔ cert < pub := by
  simp only [appealEnd, modifEnd]; omega

/-- The title (at the earliest one month after the appeal term, art. 26) can be delivered while the
ex officio modification window of art. 22 is still open iff the appellant's certificate predates the
publication by more than one month. -/
theorem title_before_modif_iff (pub cert : Nat) : titleEarliest pub cert < modifEnd pub ↔ cert + 1 < pub := by
  simp only [titleEarliest, appealEnd, modifEnd]; omega

/-- Source: DL 110/2018 [anexo] art. 69 n.º 2 (vigor 1900-01-01): patent application published
"decorridos 18 meses"; art. 131 n.ºs 2–3: UM published after 6 months, deferrable "por um período não
superior a 18 meses"; art. 190 n.ºs 1, 4: designs deferrable up to 30 months, notice at 4 months. -/
def patentPub : Nat := 18
def umPub : Nat := 6
def umPubMaxDefer : Nat := 18
def designDeferMax : Nat := 30
def designDeferNotice : Nat := 4

/-- The "more accelerated" UM (art. 119 n.º 2) loses its publication advantage entirely under maximal
deferral: it is then published exactly when a patent would be. -/
theorem um_deferral_equals_patent : umPub < patentPub ∧ umPubMaxDefer = patentPub := by decide

/-- A deferred design publication always ends before the first renewal window (last six months of the
first 5-year period) opens. -/
theorem design_deferral_before_renewal (d : Nat) (h : d ≤ designDeferMax) :
    d < designScheme.first - designScheme.window := by
  simp only [designDeferMax, designScheme, lastSix] at *; omega

/-- Source: DL 110/2018 [anexo] art. 17 n.ºs 1, 4 (vigor 1900-01-01) and art. 70 n.º 2: opposition
within 2 months of publication (one extension of 1 month); exam report "no prazo de um mês" after the
opposition period. Latest unopposed report for a patent, from filing `f`. -/
def patentReportLatest (f : Nat) (extended : Bool) : Nat :=
  f + patentPub + 2 + (if extended then 1 else 0) + 1

theorem patent_report_bounds (f : Nat) (b : Bool) :
    f + 21 ≤ patentReportLatest f b ∧ patentReportLatest f b ≤ f + 22 := by
  cases b <;> simp [patentReportLatest, patentPub] <;> omega

/-! ## 4. Exploitation of patents (arts. 107, 109) -/

/-- Source: DL 110/2018 [anexo] art. 107 n.º 2 (vigor 1900-01-01): "A exploração deve ter início no
prazo de quatro anos a contar da data do pedido de patente, ou no prazo de três anos a contar da data
da concessão, aplicando-se o prazo mais longo." -/
def exploitDeadline (f g : Nat) : Nat := max (f + 48) (g + 36)

/-- The grant-based term governs iff the grant came at least 12 months after filing (at exactly
12 months both limbs give the same date; strictly more than 12, the grant limb is strictly longer). -/
theorem exploit_grant_governs_iff (f g : Nat) : exploitDeadline f g = g + 36 ↔ f + 12 ≤ g := by
  simp only [exploitDeadline]; omega

/-- If the grant takes 17 years or more, the exploitation duty (and with it art. 109 n.º 1's
compulsory licence for non-exploitation) never bites before the patent expires. -/
theorem exploit_after_expiry_iff (f g : Nat) :
    f + patentTerm ≤ exploitDeadline f g ↔ f + 204 ≤ g := by
  simp only [exploitDeadline, patentTerm]; omega

/-- Source: DL 110/2018 [anexo] art. 109 n.º 2 (vigor 1900-01-01): compulsory licence for the holder
who "durante três anos consecutivos ... deixar de fazer a sua exploração". -/
def nonExploitLicence (stop t : Nat) : Prop := stop + 36 ≤ t

/-! ## 5. Employee and public-research inventions (arts. 58–59) -/

/-- Source: DL 110/2018 [anexo] art. 58 n.º 3 b)–c) (vigor 1900-01-01): inform the company "no prazo de
três meses a partir da data em que esta for considerada concluída"; if during that period the inventor
applies for a patent, "o prazo ... é de um mês a partir da apresentação do respetivo pedido".
`c` completion, `a` application (if any). -/
def informDeadline (c : Nat) : Option Nat → Nat
  | some a => if c ≤ a ∧ a ≤ c + 3 then a + 1 else c + 3
  | none => c + 3

/-- Filing during the 3-month period can extend the deadline by up to one month, never more. -/
theorem inform_le (c : Nat) (a : Option Nat) : informDeadline c a ≤ c + 4 := by
  cases a <;> simp only [informDeadline] <;> (try split) <;> omega

theorem inform_extended : informDeadline 0 (some 3) = 4 ∧ informDeadline 0 none = 3 := by decide

/-- Source: DL 110/2018 [anexo] art. 58 n.º 5 (vigor 1900-01-01): "As invenções cuja patente tenha sido
pedida durante o ano seguinte à data em que o inventor deixar a empresa consideram-se feitas durante a
execução do contrato de trabalho." -/
def deemedEmployeeInvention (leave app : Nat) : Prop := leave ≤ app ∧ app < leave + 12

/-- Source: DL 110/2018 [anexo] art. 59 n.º 2 (vigor 1900-01-01): public-research inventions notified
"no prazo de três dias". -/
def publicResearchNotifyDays : Nat := 3

/-! ## 6. Marks: non-use, proof of use, tolerance, annulment (arts. 34, 227, 230, 261, 263, 267, 268) -/

/-- Source: DL 110/2018 [anexo] art. 268 n.ºs 1, 5 (vigor 1900-01-01): caducidade "se a marca não tiver
sido objeto de uso sério durante cinco anos consecutivos"; "O prazo referido no n.º 1 inicia-se com o
registo da marca". Non-use interval `[a, a + 60)` with `start ≤ a`; request at `t`. -/
def nonUseLapsable (start a t : Nat) : Prop := start ≤ a ∧ a + 60 ≤ t

/-- Source: DL 110/2018 [anexo] art. 227 n.º 1, 230 n.º 1, 263 n.º 1 (vigor 1900-01-01): proof of use
may be demanded of an earlier mark "registada há pelo menos cinco anos". -/
def proofThreshold (reg t : Nat) : Prop := reg + 60 ≤ t

/-- National marks: the 5-year threshold of the proof-of-use defence is exactly the earliest moment at
which non-use lapse could be declared (coherent design of 227/263 with 268 n.º 5). -/
theorem national_nonuse_coherent (reg a t : Nat) (h : nonUseLapsable reg a t) : proofThreshold reg t := by
  simp only [nonUseLapsable, proofThreshold] at *; omega

theorem national_threshold_tight (reg : Nat) : nonUseLapsable reg reg (reg + 60) := by
  simp only [nonUseLapsable]; omega

/-- International marks (art. 268 n.ºs 6–7): the non-use period starts only when the mark can no
longer be refused or opposed (`s`), possibly after its registration date `reg`. Then there is a window
in which proof of use can be demanded (registered ≥ 5 years) although lapse for non-use is not yet
possible — the two rules come apart exactly when `reg < s`. -/
theorem intl_gap (reg s : Nat) (h : reg < s) :
    ∃ t, proofThreshold reg t ∧ ∀ a, ¬ nonUseLapsable s a t :=
  ⟨reg + 60, by simp only [proofThreshold]; omega, by
    intro a ha; simp only [nonUseLapsable] at ha; omega⟩

/-- Source: DL 110/2018 [anexo] art. 267 n.º 4 (vigor 1900-01-01): "O início ou o reatamento do uso
sério nos três meses imediatamente anteriores à apresentação de um pedido de declaração de caducidade,
contados a partir do fim do período ininterrupto de cinco anos de não uso, não é, contudo, tomado em
consideração se as diligências ... só ocorrerem depois de o titular tomar conhecimento ...".
`e` end of the 5-year non-use period, `r` request, `u` resumption (with late diligences).
Reading I (EU-directive style): disregarded iff `e ≤ u`, `r ≤ u + 3`, `u < r`.
Reading II ("contados a partir do fim" as the sole anchor, ignoring "imediatamente anteriores à
apresentação"): disregarded iff `e ≤ u < e + 3` and `u < r`.
Reading III (conjunctive, both anchors of the text): `ignoredI ∧ u < e + 3`. -/
def ignoredI (e r u : Nat) : Prop := e ≤ u ∧ r ≤ u + 3 ∧ u < r
def ignoredII (e r u : Nat) : Prop := e ≤ u ∧ u < e + 3 ∧ u < r
def ignoredIII (e r u : Nat) : Prop := ignoredI e r u ∧ u < e + 3

/-- The conjunctive reading never disregards more than reading I (in particular, never a resumption
older than 3 months before the request). -/
theorem r267_readingIII_sub_I (e r u : Nat) (h : ignoredIII e r u) : ignoredI e r u ∧ r ≤ u + 3 :=
  ⟨h.1, h.1.2.1⟩

/-- The two readings agree for every resumption date iff the request comes within 3 months of the end
of the non-use period. -/
theorem r267_agree_iff (e r : Nat) (her : e ≤ r) :
    (∀ u, ignoredI e r u ↔ ignoredII e r u) ↔ r ≤ e + 3 := by
  constructor
  · intro h
    rcases Nat.lt_or_ge (e + 3) r with hc | hc
    · exfalso
      have := (h e).2 (by simp only [ignoredII]; omega)
      simp only [ignoredI] at this; omega
    · exact hc
  · intro h u; simp only [ignoredI, ignoredII]; omega

/-- Reading II is incoherent: a holder who resumed use right after the 5-year period and then used the
mark seriously for 10 years before the request would still have the resumption disregarded and the
mark declared lapsed, although art. 268 n.º 4 says "O registo não caduca se, antes de requerida a
declaração de caducidade, já tiver sido iniciado ou reatado o uso sério". Reading I never disregards
a resumption older than 3 months. -/
theorem r267_readingII_incoherent :
    ∃ e r u, ignoredII e r u ∧ u + 120 ≤ r ∧ ¬ ignoredI e r u :=
  ⟨0, 121, 1, by simp only [ignoredII, ignoredI]; omega⟩

/-- Source: DL 110/2018 [anexo] art. 34 n.º 7 (vigor 1900-01-01): annulment actions/requests "no prazo
de cinco anos a contar do despacho de concessão". `g` grant of the later mark. -/
def annulTimely (g t : Nat) : Prop := t ≤ g + 60

/-- Source: DL 110/2018 [anexo] art. 261 n.ºs 1–2 (vigor 1900-01-01): an earlier-mark holder who
"tiver tolerado, durante um período de cinco anos consecutivos, o uso de uma marca registada
posterior" loses the right to annul; counted "a partir do momento em que o titular teve conhecimento".
`k` knowledge. -/
def toleranceBars (k t : Nat) : Prop := k + 60 ≤ t

/-- Reading A (knowledge of use *of a registered* mark, so `g ≤ k`): preclusion by tolerance bars an
annulment that art. 34 n.º 7 still allows only at the single boundary instant `t = g + 60` with `k = g`
(both limits are modelled inclusively) — art. 261 is essentially idle for annulment (it keeps effect
for opposing *use*). -/
theorem tolerance_idle_readingA (g k t : Nat) (hk : g ≤ k) (ht : annulTimely g t) (hb : toleranceBars k t) :
    t = g + 60 ∧ k = g := by
  simp only [annulTimely, toleranceBars] at *; omega

/-- Strict version: with knowledge after grant, the two never overlap. -/
theorem tolerance_disjoint_readingA (g k t : Nat) (hk : g < k) : ¬ (annulTimely g t ∧ toleranceBars k t) := by
  simp only [annulTimely, toleranceBars]; omega

/-- Reading B (knowledge may predate registration): tolerance bars annulment within art. 34's window
exactly for `t ∈ [k + 60, g + 60]`, non-empty iff `k ≤ g`. -/
theorem tolerance_bites_readingB (g k : Nat) :
    (∃ t, annulTimely g t ∧ toleranceBars k t) ↔ k ≤ g := by
  constructor
  · rintro ⟨t, h1, h2⟩; simp only [annulTimely, toleranceBars] at *; omega
  · intro h; exact ⟨g + 60, by simp only [annulTimely, toleranceBars]; omega⟩

/-- Source: DL 110/2018 [anexo] art. 213 n.º 1 (vigor 1900-01-01): unregistered mark used "por prazo não
superior a seis meses" has priority to register. -/
def freeMarkPriority (useStart filing : Nat) : Prop := filing ≤ useStart + 6

/-- Source: DL 110/2018 [anexo] art. 56 n.º 1 a) (vigor 1900-01-01): exhibition disclosure not opposable
if the patent application is filed "dentro do prazo de seis meses"; art. 179 n.º 1 b) designs: "período
de 12 meses que antecede a data de apresentação do pedido". -/
def patentExhibitionGrace : Nat := 6
def designDisclosureGrace : Nat := 12

/-- Source: DL 110/2018 [anexo] art. 13 n.º 7 (vigor 1900-01-01): priority declaration "no prazo de um
mês a contar do termo do prazo de prioridade, se se tratar de um pedido de registo, ou no prazo de
quatro meses ... pedido de patente ou de modelo de utilidade"; Paris priority period `P` is a parameter
(Convention art. 4, not in the DB). With art. 8 n.º 3 (+2 months). -/
def priorityDeclLatest (P : Nat) (isPatent : Bool) : Nat := P + (if isPatent then 4 else 1)
def priorityDeclRestored (P : Nat) (isPatent : Bool) : Nat := priorityDeclLatest P isPatent + 2

theorem priority_decl_gap (P : Nat) :
    priorityDeclRestored P false < priorityDeclLatest P true ∧
    priorityDeclRestored P true = P + 6 := by
  simp [priorityDeclRestored, priorityDeclLatest]

/-! ## 7. Crimes (arts. 318–328) against the Código Penal general part -/

/-- A CPI crime frame: max prison (months) alternative to max fine (days). -/
structure Crime where
  art : Nat
  prisonMax : Nat
  fineMax : Nat
  deriving Repr, DecidableEq

/-- Source: DL 110/2018 [anexo] arts. 318–327 (vigor 1900-01-01): 318, 319, 320, 322, 323, 324, 326,
327 "pena de prisão até três anos ou com pena de multa até 360 dias"; 321 "prisão até 18 meses ou com
pena de multa até 120 dias"; 325 n.º 1 "prisão até um ano ou com pena de multa até 120 dias". -/
def crimes : List Crime :=
  [⟨318, 36, 360⟩, ⟨319, 36, 360⟩, ⟨320, 36, 360⟩, ⟨321, 18, 120⟩, ⟨322, 36, 360⟩,
   ⟨323, 36, 360⟩, ⟨324, 36, 360⟩, ⟨325, 12, 120⟩, ⟨326, 36, 360⟩, ⟨327, 36, 360⟩]

/-- Source: DL 48/1995 [corpo] art. 41 n.ºs 1–2 (vigor 2007-09-15): prison 1 month … 20 (25) years;
art. 47 n.º 1: fine "em regra, o limite mínimo de 10 dias e o máximo de 360". -/
def cpPrisonMin : Nat := 1
def cpPrisonMax : Nat := 20 * 12
def cpFineMinDays : Nat := 10
def cpFineMaxDays : Nat := 360

/-- Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01): "Salvo disposição em contrário, a
tentativa só é punível se ao crime consumado respectivo corresponder pena superior a 3 anos de prisão." -/
def attemptPunishable (c : Crime) : Bool := c.prisonMax > 36

/-- Source: DL 48/1995 [corpo] art. 118 n.º 1 b)–d), n.º 4 (vigor 2024-02-14): prescription (years) by
prison maximum (alternative fine ignored, n.º 4). -/
def prescriptionYears (prisonMaxMonths : Nat) : Nat :=
  if prisonMaxMonths > 120 then 15
  else if prisonMaxMonths ≥ 60 then 10
  else if prisonMaxMonths ≥ 12 then 5
  else 2

/-- Every CPI frame lies within the general limits of CP arts. 41 and 47. -/
theorem crimes_within_cp :
    crimes.all (fun c => cpPrisonMin ≤ c.prisonMax && c.prisonMax ≤ cpPrisonMax &&
      cpFineMinDays ≤ c.fineMax && c.fineMax ≤ cpFineMaxDays) = true := by decide

/-- The CPI contains no attempt clause (no fragment of the annex mentions "tentativa"), and no CPI
crime exceeds 3 years: **attempt is never punishable** for any CPI crime. -/
theorem crimes_attempt_never : crimes.all (fun c => !attemptPunishable c) = true := by decide

/-- Eight of the ten frames sit exactly on the CP art. 23 threshold (3 years, not "superior"). -/
theorem crimes_on_threshold :
    (crimes.filter (fun c => c.prisonMax = 36)).map (·.art) = [318, 319, 320, 322, 323, 324, 326, 327] := by
  decide

/-- All CPI crimes prescribe in 5 years; art. 325 sits exactly on the 1-year lower edge of CP art. 118
n.º 1 c) (one month less and it would prescribe in 2 years). -/
theorem crimes_prescription :
    crimes.all (fun c => prescriptionYears c.prisonMax = 5) = true ∧ prescriptionYears 11 = 2 := by decide

/-- Generic: prescription is monotone in the prison maximum. -/
theorem prescription_mono (a b : Nat) (h : a ≤ b) : prescriptionYears a ≤ prescriptionYears b := by
  unfold prescriptionYears
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Source: DL 48/1995 [corpo] art. 90-B n.º 2 (vigor 2022-03-21): "Um mês de prisão corresponde, para
as pessoas colectivas ..., a 10 dias de multa."; n.º 3: "Sempre que a pena aplicável às pessoas
singulares estiver determinada exclusiva ou alternativamente em multa, são aplicáveis às pessoas
colectivas ... os mesmos dias de multa." -/
def lpDaysN2 (c : Crime) : Nat := 10 * c.prisonMax
def lpDaysN3 (c : Crime) : Nat := c.fineMax

/-- The two routes of art. 90-B give the same legal-person fine maximum for every CPI crime except
art. 321 (180 vs 120 days): 321 is the only CPI crime whose prison/fine alternative departs from the
10-days-per-month ratio. -/
theorem lp_readings_differ_only_321 :
    (crimes.filter (fun c => lpDaysN2 c ≠ lpDaysN3 c)).map (·.art) = [321] := by decide

/-- Art. 321 (selling the infringing products) is milder than each of its source crimes 318–320 in
both components. -/
theorem sale_milder :
    (crimes.filter (fun c => c.art = 318 || c.art = 319 || c.art = 320)).all
      (fun c => 18 < c.prisonMax && 120 < c.fineMax) = true := by decide

/-- Source: DL 48/1995 [corpo] art. 47 n.º 2 (vigor 2007-09-15): daily rate 5 € … 500 € (cents);
art. 90-B n.º 5 (vigor 2022-03-21): legal persons 100 € … 10 000 €. -/
def cpRateMin : Nat := 500
def cpRateMax : Nat := 50000
def lpRateMin : Nat := 10000
def lpRateMax : Nat := 1000000

/-- Source: DL 28/1984 [corpo] art. 7 n.º 4 (vigor 1984-03-31): legal persons "Cada dia de multa
corresponde a uma quantia entre 1000$00 e 100000$00" (escudos). Art. 316 n.º 1 of the CPI makes DL
28/84 subsidiary "designadamente no que respeita à responsabilidade criminal ... das pessoas
coletivas". Conversion rate 1 € = 200,482 PTE (Reg. (CE) 2866/98, a fixed parameter, not in the DB).
`x` escudos is below `c` cents iff `x · 100 000 < c · 200 482`. -/
def dl28RateMinPTE : Nat := 1000
def dl28RateMaxPTE : Nat := 100000
def pteBelowCents (x c : Nat) : Prop := x * 100000 < c * 200482

/-- If art. 316 imported DL 28/84's daily rates for legal persons, a legal person's maximum fine would
be below a natural person's for the same number of days (498,80 € < 500 € per day), and its minimum
below the natural-person minimum (4,99 € < 5 €). The coherent reading applies CP art. 90-B. -/
theorem dl28_reading_inverts (d : Nat) (hd : 1 ≤ d) :
    pteBelowCents (d * dl28RateMaxPTE) (d * cpRateMax) ∧
    pteBelowCents (d * dl28RateMinPTE) (d * cpRateMin) := by
  simp only [pteBelowCents, dl28RateMaxPTE, cpRateMax, dl28RateMinPTE, cpRateMin]
  constructor <;> omega

/-- Under art. 90-B the legal-person range dominates the natural-person range at both ends. -/
theorem cp90B_dominates : cpRateMin < lpRateMin ∧ cpRateMax < lpRateMax := by decide

/-- Source: DL 110/2018 [anexo] art. 328 n.ºs 1–2 (vigor 1900-01-01): crimes "depende de queixa"; police
must inform the holder "no prazo de 10 dias". DL 48/1995 [corpo] art. 115 n.º 1 (vigor 2023-10-01):
queixa "no prazo de seis meses a contar da data em que o titular tiver tido conhecimento do facto e dos
seus autores". Days. MODELLING: the six-month queixa period is approximated as 180 days (calendar
months vary between 181 and 184 days per half-year), so the bound below is approximate by up to 4 days. -/
def policeInformDays : Nat := 10
def queixaDays : Nat := 6 * 30

/-- If the holder first learns of the facts from the art. 328 n.º 2 notice (day `n`, at most 10 days
after police knowledge `p`), the queixa deadline is at most `p + 10 + 6 months`; the notice can never
eat into the queixa period because it starts it. -/
theorem queixa_after_notice (p n : Nat) (h : n ≤ p + policeInformDays) :
    n + queixaDays ≤ p + 190 := by simp only [policeInformDays, queixaDays] at *; omega

/-! ## 8. Contraordenações (arts. 317, 330–336; RJCE) -/

inductive Grav | leve | grave | muitoGrave deriving DecidableEq, Repr
inductive Size | singular | micro | pequena | media | grande deriving DecidableEq, Repr

/-- Source: DL 9/2021 [decreto] art. 167 (vigor 2021-01-29) — the DB fragment embeds the annexed RJCE,
whose art. 18 reads: leve 150–500 / 250–1 500 / 600–4 000 / 1 250–8 000 / 1 500–12 000; grave 650–1 500 /
1 700–3 000 / 4 000–8 000 / 8 000–16 000 / 12 000–24 000; muito grave 2 000–7 500 / 3 000–11 500 /
8 000–30 000 / 16 000–60 000 / 24 000–90 000 (euros; singular, micro, pequena, média, grande). -/
def rjce : Grav → Size → Nat × Nat
  | .leve, .singular => (150, 500) | .leve, .micro => (250, 1500) | .leve, .pequena => (600, 4000)
  | .leve, .media => (1250, 8000) | .leve, .grande => (1500, 12000)
  | .grave, .singular => (650, 1500) | .grave, .micro => (1700, 3000) | .grave, .pequena => (4000, 8000)
  | .grave, .media => (8000, 16000) | .grave, .grande => (12000, 24000)
  | .muitoGrave, .singular => (2000, 7500) | .muitoGrave, .micro => (3000, 11500)
  | .muitoGrave, .pequena => (8000, 30000) | .muitoGrave, .media => (16000, 60000)
  | .muitoGrave, .grande => (24000, 90000)

/-- Source: DL 9/2021 [decreto] art. 167 (vigor 2021-01-29), embedded RJCE art. 19 n.º 1: "Microempresa"
< 10 workers, "Pequena" 10–49, "Média" 50–249, "Grande" ≥ 250. -/
def sizeOf (workers : Nat) : Size :=
  if workers < 10 then .micro else if workers < 50 then .pequena
  else if workers < 250 then .media else .grande

/-- Source: DL 110/2018 [anexo] arts. 330–336 (vigor 2021-07-28): 330 (concorrência desleal) and 331
(segredo comercial) "muito grave"; 332–336 "grave". -/
def coimaClass : Nat → Option Grav
  | 330 => some .muitoGrave | 331 => some .muitoGrave
  | 332 => some .grave | 333 => some .grave | 334 => some .grave | 335 => some .grave
  | 336 => some .grave | _ => none

def Size.rank : Size → Nat
  | .singular => 0 | .micro => 1 | .pequena => 2 | .media => 3 | .grande => 4

/-- RJCE frames are well-formed and non-decreasing in gravity for every size; consecutive gravity
classes touch (max of one = min of the next) for every size except where strictly separated. -/
theorem rjce_gravity_mono (s : Size) :
    (rjce .leve s).1 < (rjce .leve s).2 ∧ (rjce .grave s).1 < (rjce .grave s).2 ∧
    (rjce .muitoGrave s).1 < (rjce .muitoGrave s).2 ∧
    (rjce .leve s).2 ≤ (rjce .grave s).1 ∧ (rjce .grave s).2 ≤ (rjce .muitoGrave s).1 := by
  cases s <;> decide

/-- ... and non-decreasing in company size for every gravity. -/
theorem rjce_size_mono (g : Grav) (s t : Size) (h : s.rank ≤ t.rank) :
    (rjce g s).1 ≤ (rjce g t).1 ∧ (rjce g s).2 ≤ (rjce g t).2 := by
  cases g <;> cases s <;> cases t <;> revert h <;> decide

/-- Size classification is monotone in headcount. -/
theorem sizeOf_mono (a b : Nat) (h : a ≤ b) : (sizeOf a).rank ≤ (sizeOf b).rank := by
  unfold sizeOf
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    simp [Size.rank] <;> omega

/-- Minimum criminal fine for the consummated crime (euros): natural persons 10 days × 5 € (CP art.
47); legal persons 10 days × 100 € (CP art. 90-B n.ºs 3, 5). -/
def crimeFineMinEur : Size → Nat
  | .singular => 10 * 5
  | _ => 10 * 100

def crimeFineMaxEur : Size → Nat
  | .singular => 360 * 500
  | _ => 360 * 10000

/-- Art. 333 punishes as a *grave* contraordenação the preparatory acts for the crimes of arts. 322–324.
For every kind of offender the coima floor for merely preparing exceeds the criminal-fine floor of the
consummated crime (650 € vs 50 €; 1 700 € vs 1 000 € for a micro-company …); since RJCE art. 27
punishes "o mesmo facto" only as a crime, preparing **and** committing can be cheaper than preparing. -/
theorem prep_floor_inversion (s : Size) : crimeFineMinEur s < (rjce .grave s).1 := by
  cases s <;> decide

/-- The ceiling is not inverted: the crime's maximum dominates the preparatory coima's. -/
theorem prep_ceiling_ok (s : Size) : (rjce .grave s).2 < crimeFineMaxEur s := by
  cases s <;> decide

/-- Asymmetry of preparatory acts: for marks, making/keeping supports that reproduce a registered mark
is itself the crime of art. 320 a) (3 years / 360 days), while the same acts for names, insígnias,
logos, DO/IG are only a grave contraordenação (art. 333). -/
theorem prep_asymmetry : (⟨320, 36, 360⟩ : Crime) ∈ crimes ∧ coimaClass 333 = some .grave := by decide

/-- Source: DL 110/2018 [anexo] art. 317 n.º 2 (vigor 2021-07-28): for contraordenações the accessory
sanctions b) to d) "têm a duração máxima de dois anos, contados a partir da decisão condenatória
definitiva" (months). -/
def accessoryMax : Nat := 24
def accessoryOk (decision t : Nat) : Prop := t ≤ decision + accessoryMax

/-- Source: DL 110/2018 [anexo] art. 353 n.º 1 (vigor 1900-01-01): trade-secret claims prescribe in 5
years from when the right could be exercised (months). -/
def secretPrescription : Nat := 60

/-- Source: DL 110/2018 [anexo] art. 312 n.ºs 4–5 (vigor 1900-01-01): customs intervention lapses if no
proceedings within "10 dias úteis", extendable "por igual período" (working days). -/
def customsDays (extended : Bool) : Nat := if extended then 20 else 10

/-- Source: DL 110/2018 [anexo] art. 4 n.º 5 (vigor 1900-01-01): annulment of company-name acts "no prazo
de 10 anos"; art. 34 n.º 7: annulment of IP rights 5 years; art. 32 n.º 2: nullity "a todo o tempo". -/
def companyNameAnnul : Nat := 120
def ipAnnul : Nat := 60

theorem annul_terms : ipAnnul < companyNameAnnul ∧ ipAnnul = secretPrescription := by decide

/-! ## 9. Other day-counted court deadlines (arts. 42, 43, 48, 207, 266, 341, 360) -/

/-- Source: DL 110/2018 [anexo] art. 42 n.ºs 2–3 (vigor 1900-01-01): INPI sends the file "no prazo de
10 dias" or, with an answer, "no prazo de 20 dias"; art. 43 n.ºs 1, 3: answer 30 days, decision 30 days. -/
def appealCourtDays (inpiAnswers : Bool) : Nat := (if inpiAnswers then 20 else 10) + 30 + 30

theorem appeal_court_bounds (b : Bool) : 70 ≤ appealCourtDays b ∧ appealCourtDays b ≤ 80 := by
  cases b <;> decide

/-- Source: DL 110/2018 [anexo] art. 360 n.º 6 (vigor 1900-01-01): consent presumed "se este nada disser
no prazo de 10 dias"; art. 341 n.º 3: revision "no prazo de 10 dias"; arts. 207 n.º 5 / 266 n.º 5:
INPI request "no prazo de 10 dias"; art. 48 n.º 3: arbitration order "no prazo de 30 dias". -/
def courtShortDays : Nat := 10
def arbitrationOrderDays : Nat := 30

/-- Source: DL 110/2018 [anexo] art. 117 n.º 2 (vigor 1900-01-01): paediatric extension of a granted
CCP requested "até dois anos antes do termo da sua validade"; n.º 7: examined "no prazo de seis meses".
`T` CCP expiry, `r` request (months). -/
def pedExtOk (T r : Nat) : Prop := r + 24 ≤ T
def pedExamEnd (r : Nat) : Nat := r + 6

/-- The INPI decision on a timely paediatric extension always comes at least 18 months before the
certificate would expire. -/
theorem ped_decided_before_expiry (T r : Nat) (h : pedExtOk T r) : pedExamEnd r + 18 ≤ T := by
  simp only [pedExtOk, pedExamEnd] at *; omega

/-- Source: DL 110/2018 [anexo] art. 82 n.ºs 1, 3 (vigor 1900-01-01): European-patent translation "no
prazo de três meses" from the grant notice, or "no prazo de um mês a contar do seu termo, mediante o
pagamento de uma sobretaxa"; art. 95 n.º 2: same one-month surcharge period for PCT national phase. -/
def epTranslationStatus (notice t : Nat) : PayStatus :=
  if t ≤ notice + 3 then .normal else if t ≤ notice + 4 then .surcharge else .lapsed

/-- The surcharge period for translations (1 month, art. 82 n.º 3) is one sixth of the fee one
(6 months, art. 368 n.º 7): a late translation and a late fee for the same European patent are
treated very differently. -/
theorem ep_vs_fee_grace (n : Nat) :
    epTranslationStatus n (n + 5) = .lapsed ∧ payStatus (n + 3) (n + 5) = .surcharge := by
  simp only [epTranslationStatus, payStatus]
  refine ⟨?_, ?_⟩
  · rw [if_neg (by omega), if_neg (by omega)]
  · rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]

end Law.PropriedadeIndustrial.CPI
