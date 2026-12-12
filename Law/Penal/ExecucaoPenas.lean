import Law.Common

/-!
# Código da Execução das Penas e Medidas Privativas da Liberdade (CEPMPL) — milestones, leave,
# discipline, expulsion; with Código Penal arts. 61–63 (liberdade condicional)

## What is formalized (sources)
* `Lei 115/2009 [anexo]` (CEPMPL, consolidated text in `data/dre.sqlite3`; vigor dates per def):
  - regime aberto: art. 14 n.ºs 2–4 (≤ 1 year: interior at once; > 1 year: ⅙; exterior: ¼ + prior
    jurisdictional leave);
  - leave from prison: arts. 76–77 (types, which regimes may enjoy which), 79 (jurisdictional leave:
    ⅙ and min. 6 months for sentences ≤ 5 years, ¼ above; 5/7 days every 4 months), 80 (short leave:
    regime aberto + prior jurisdictional leave; 3 days every 3 months), 82 n.º 2 (special leave ≤ 12 h),
    83 (preparation-for-freedom leave ≤ 8 days in the last 3 months, or the 3 months before ⅚ of a
    sentence > 6 years), 84 (renewal after refusal), 85 n.ºs 1, 5 (revocation bars);
  - security: art. 51 n.ºs 1–2 (open air ≥ 2 h, never < 1 h), 92 n.ºs 5, 8 (separation cell: review
    every 72 h, proposal of regime de segurança after 30 days), 93 n.º 4 (security room: 10 days);
  - discipline: arts. 98 n.º 4, 99 (recidivism window 3 months, max +⅓), 100 (concurso), 101
    (continued infraction), 105 (measures a)–g), maxima, g) only for grave infractions, concurso caps
    120/60), 106 (suspension ≤ 3 months, 20–120 h), 109, 110 n.º 3 (procedure ≤ 10 working days),
    111 n.ºs 3, 5 (provisional measures ≤ 60 / confinement ≤ 30 days), 113 n.ºs 3–5 (successive
    disciplinary cell ≤ 30 days, 8-day pause, 24 h interruption), 114 (judicial challenge), 115
    (prescription 4/6 months);
  - release: art. 24 n.ºs 1–4 (weekend/holiday anticipation, 25 December → 23 December, +2 days);
  - expulsion: art. 188-A (in force; ½ / ⅔, anticipation ⅓ / ½, cut at 5 years) and the revoked
    art. 182 n.º 1 (⅔ always) it replaced; art. 188 n.º 1 (request for adaptation 2 months before).
* `DL 48/1995 [corpo]` (Código Penal), re-stated locally: art. 61 n.ºs 2–5 (liberdade condicional at
  ½ and ⅔ "e no mínimo 6 meses", mandatory at ⅚ for > 6 years, duration ≤ 5 years), art. 62
  (adaptation: anticipation of at most one year), art. 63 n.º 3 (successive sentences: ⅚ of the sum).

Time unit for sentences: a *tick* = 1/60 month (1 year = 720 ticks, as in `Law.Penal.Especial`);
fractional milestones are stated multiplicatively ("cumprido um sexto" ⇔ `p ≤ 6 * t`), so no
rounding is introduced. Leave budgets are in days and calendar months; disciplinary measures in days.

## FINDINGS (all proved below)
* `lc_chain`, `lcHalf_leave`, `leave_implies_abertoInt`, `prep_implies_twoThirds`,
  `exp_before_mandatory`, `exp_implies_ant` (∀ sentence p, ∀ time served t): the milestones are
  ordered for every sentence: jurisdictional leave ≤ parole at ½ ≤ ⅔ ≤ mandatory ⅚; regime aberto
  no interior is always open by the time jurisdictional leave is; the expulsion anticipation date
  precedes the expulsion date, which precedes mandatory parole.
* `leave_eq_lcHalf_short`: for every sentence ≤ 1 year, jurisdictional leave eligibility (⅙, min.
  6 months) coincides exactly with parole eligibility at ½ (min. 6 months); `leave_never_short` /
  `lc_never_short`: for sentences ≤ 6 months neither ever arrives before the end of the sentence.
  `leave_strictly_before_lc`: for every sentence > 1 year leave strictly precedes parole.
* `leave_mono_p`, `leave_cliff_5y`: the art. 79 n.º 2 a) threshold is monotone in the sentence, but
  one tick (½ day) above 5 years moves eligibility from 10 months to more than 15 months.
  `abertoExt_iff`, `abertoExt_exact`: art. 14 n.º 4 (¼ + prior jurisdictional leave) collapses, for
  every sentence, to the uniform rule "¼ and (more than) 6 months" (up to one tick of slack for the
  prior leave): the 5-year cliff of art. 79 disappears there.
  `abertoInt_cliff_1y`: regime aberto no interior jumps from "immediately" (1 year) to > 2 months.
* `prep_implies_twoThirds` (∀ p ≥ 9 months): every moment in the art. 83 preparation-leave window
  is already past the ⅔ parole date, so that leave only matters for prisoners denied parole or who
  did not consent (CP 61 n.º 1) — including the "⅚" window, which ends exactly at mandatory parole.
* `fiveSixths_no_extinction` (∀ p ≤ 25 years): parole at ⅚ never leaves more than 4 y 2 m, so the
  "até ao máximo de cinco anos … extinto o excedente" clause of CP 61 n.º 5 never bites there;
  `half_extinction`, `twoThirds_extinction`: it bites only for p > 10 years (½) / > 15 years (⅔);
  `successive_extinction`: under CP 63 n.º 3 (sum of successive sentences, not capped at 25 years)
  a sum > 30 years parolled at ⅚ does lose part of the sentence.
* `adapt_at_entry_iff`, `adapt_at_entry_iff_23`, `request_at_entry_iff`: CP 62 + CEPMPL 188 n.º 1:
  adaptation (anticipation ≤ 1 year of a date meeting CP 61, strictly before the end of the
  sentence) can begin on the first day of the sentence iff 6 months < p ≤ 2 years (anchored at ½) /
  6 months < p ≤ 18 months (anchored at ⅔), and the 188 request window opens before entry iff
  6 months < p ≤ 28 months; so the "no mínimo 6 meses" of CP 61 is no floor for leaving the prison
  under art. 62 (for sentences ≤ 6 months there is no parole date, hence no adaptation at all).
* `exp_cliff_5y`, `exp_mono_p`: art. 188-A is monotone but one tick above 5 years moves expulsion
  from 2 y 6 m to more than 3 y 4 m; `exp_old_implies_new`, `exp_new_strictly_earlier`: the 2013
  reform (188-A replacing 182 n.º 1) never delayed expulsion and strictly advanced it for every
  sentence ≤ 5 years; `exp_short_before_lc`: for sentences < 1 year expulsion is ordered before any
  parole is possible (188-A has no 6-month floor); `expAnt_eq_lcHalf_long`: for sentences > 5 years
  the anticipation date is exactly the parole-at-½ date.
* `jur_budget`, `short_budget`, `aberto_annual_budget` (∀ schedules): reading "de quatro em quatro
  meses" as a minimum spacing of starts, any 12 consecutive months contain ≤ 3 jurisdictional leaves
  (≤ 15 / 21 days) and ≤ 4 short leaves (≤ 12 days): ≤ 33 days in regime aberto.
  `readingB_rolling_four`, `readingB_calendar_budget`: under the competing reading "one per 4-month
  block of the calendar year", a calendar year still has ≤ 3, but a rolling 12-month window can
  hold 4 (28 days in regime aberto): the two readings genuinely diverge.
* `reinc_cap_binds_iff` (∀ measure with a cap): with recidivism (+⅓) two measures already exceed
  the art. 105 n.º 4 concurso cap exactly for c), d), f); without recidivism two never exceed it
  (they can reach it exactly for c), d), f)) (`cap_idle_two`). `b_uncapped`: measure b) (privação de objectos, ≤ 60 days) is the only
  duration measure omitted from n.º 4, so its executed total is unbounded in concurso (if same-kind
  measures are executed successively; art. 113 n.º 2 simultaneous execution is not modelled).
  `joint_le_separate`, `joint_separate_diverge`: the "60 dias, no caso das alíneas f) e g)" cap read
  jointly vs per measure differs by up to 60 days of confinement.
* `continuada_le_concurso`: art. 101 (most serious fact) never yields more than art. 100 + 105 n.º 4.
* `fg_coherent`: arts. 109, 111 n.º 5, 113 n.º 5 and 114 single out exactly the same measures {f, g}.
* `procedure_calendar_bounds`, `timely_cautelar_below_g`: a disciplinary procedure finished within
  10 working days (110 n.º 3) ends 12–14 calendar days after it starts (any start day, ignoring
  public holidays), so a provisional confinement in a timely procedure stays below even the
  21-day disciplinary cell, far below the 30-day cap of art. 111 n.º 3.
* `cell_one_interruption`, `cell_elapsed_le`: with the 60-day cap, art. 113 n.ºs 3–4 force at most
  one 8-day pause; a single cell measure (even recidivist, 28 days) never needs one.
* `dec23_weekend_iff`, `dec23_weekend_2028_2029`, `n3_vs_n2_tuesday`: art. 24 n.º 3 ("deve ter
  lugar … no dia 23") orders release on a Saturday or Sunday exactly in the years in which 25
  December is a Monday or Tuesday (e.g. 2028, 2029); when it is a Tuesday n.º 2 alone would give
  Monday 24, so n.º 3 releases *earlier* than the "dia útil imediatamente anterior" and on a
  non-working day. `release_n2_bounds`: n.º 2 alone anticipates by at most 2 days.

## Left out
* Material criteria (arts. 78, 14 n.º 1 a)–b), CP 61 n.º 2 a)–b)), consent, competence, procedure
  details (Regulamento Geral), the catalogue of infractions of arts. 103–104 (only the simple/grave
  classification is used), arts. 107–108 content, 173/181 deadlines, relatively indeterminate
  sentences (79 n.º 3, 180 n.º 2), public holidays other than 25 December (working-day results are
  stated "ignoring holidays"), the "com êxito" condition (modelled only as "prior").
-/

namespace Law.Penal.ExecucaoPenas

/-! ## 1. Liberdade condicional (Código Penal, re-stated locally) -/

/-- Parole at one half, minimum 6 months (360 ticks).
Source: DL 48/1995 [corpo] art. 61 n.º 2 (vigor 2021-12-24)
"quando se encontrar cumprida metade da pena e no mínimo 6 meses" -/
def lcHalf (p t : Nat) : Prop := p ≤ 2 * t ∧ 360 ≤ t

/-- Source: DL 48/1995 [corpo] art. 61 n.º 3 (vigor 2021-12-24)
"quando se encontrarem cumpridos dois terços da pena e no mínimo 6 meses" -/
def lcTwoThirds (p t : Nat) : Prop := 2 * p ≤ 3 * t ∧ 360 ≤ t

/-- Mandatory parole at ⅚ for sentences above 6 years (4320 ticks).
Source: DL 48/1995 [corpo] art. 61 n.º 4 (vigor 2021-12-24)
"o condenado a pena de prisão superior a 6 anos é colocado em liberdade condicional logo que
houver cumprido cinco sextos da pena." -/
def lcFiveSixths (p t : Nat) : Prop := 4320 < p ∧ 5 * p ≤ 6 * t

/-- Successive sentences: ⅚ of the sum when the sum exceeds 6 years.
Source: DL 48/1995 [corpo] art. 63 n.º 3 (vigor 2007-09-15) -/
def lcSuccessive (s t : Nat) : Prop := 4320 < s ∧ 5 * s ≤ 6 * t

/-- Duration of parole: remaining time, at most 5 years (3600 ticks); the excess is extinguished.
Source: DL 48/1995 [corpo] art. 61 n.º 5 (vigor 2021-12-24) -/
def lcDuration (p t : Nat) : Nat := min (p - t) 3600

theorem lc_chain (p t : Nat) :
    (lcFiveSixths p t → lcTwoThirds p t) ∧ (lcTwoThirds p t → lcHalf p t) := by
  unfold lcFiveSixths lcTwoThirds lcHalf; constructor <;> intro h <;> omega

theorem lc_never_short (p t : Nat) (hp : p ≤ 360) (ht : t < p) :
    ¬ lcHalf p t ∧ ¬ lcTwoThirds p t ∧ ¬ lcFiveSixths p t := by
  unfold lcHalf lcTwoThirds lcFiveSixths; omega

/-- Under the 25-year cap (18000 ticks) parole at ⅚ leaves at most 4 y 2 m (3000 ticks). -/
theorem fiveSixths_no_extinction (p t : Nat) (hp : p ≤ 18000) (h : lcFiveSixths p t) :
    p - t ≤ 3000 ∧ lcDuration p t = p - t := by
  unfold lcFiveSixths at h; unfold lcDuration; omega

theorem half_extinction (p t : Nat) (h : lcHalf p t) (hx : 3600 < p - t) : 7200 < p := by
  unfold lcHalf at h; omega

theorem half_extinction_witness : lcHalf 7202 3601 ∧ lcDuration 7202 3601 < 7202 - 3601 := by
  unfold lcHalf lcDuration; omega

theorem twoThirds_extinction (p t : Nat) (h : lcTwoThirds p t) (hx : 3600 < p - t) :
    10800 < p := by
  unfold lcTwoThirds at h; omega

/-- CP 63 n.º 3: a sum of successive sentences above 30 years parolled at exactly ⅚ loses time. -/
theorem successive_extinction (s t : Nat) (h6 : 6 * t = 5 * s) (hs : 21600 < s) :
    lcSuccessive s t ∧ lcDuration s t < s - t := by
  unfold lcSuccessive lcDuration; omega

/-! ### Adaptation to parole (CP 62, CEPMPL 188 n.º 1) -/

/-- Adaptation may start at `s` if some date `t` meeting CP 61 (anchored at ½), strictly before the
end of the sentence (`t < p`: parole must leave something to serve), is at most one year
(720 ticks) after `s`.
Source: DL 48/1995 [corpo] art. 62 (vigor 2007-09-15) "pode ser antecipada pelo tribunal, por um
período máximo de um ano" -/
def adaptAt (p s : Nat) : Prop := ∃ t, t < p ∧ lcHalf p t ∧ t ≤ s + 720

/-- Competing anchor: the ⅔ date. Source: DL 48/1995 [corpo] art. 62 (vigor 2007-09-15). -/
def adaptAt23 (p s : Nat) : Prop := ∃ t, t < p ∧ lcTwoThirds p t ∧ t ≤ s + 720

/-- The request may be filed "a partir de dois meses antes do período máximo previsto para esse
efeito no artigo 62.º" (2 months = 120 ticks).
Source: Lei 115/2009 [anexo] art. 188 n.º 1 (vigor 1900-01-01) -/
def requestAt (p s : Nat) : Prop := ∃ t, t < p ∧ lcHalf p t ∧ t ≤ s + 840

theorem adapt_at_entry_iff (p : Nat) : adaptAt p 0 ↔ 360 < p ∧ p ≤ 1440 := by
  unfold adaptAt lcHalf
  constructor
  · rintro ⟨t, h0, h1, h2⟩; omega
  · intro h
    by_cases h7 : p ≤ 720
    · exact ⟨360, by omega, by omega, by omega⟩
    · exact ⟨(p + 1) / 2, by omega, by omega, by omega⟩

theorem adapt_at_entry_iff_23 (p : Nat) : adaptAt23 p 0 ↔ 360 < p ∧ p ≤ 1080 := by
  unfold adaptAt23 lcTwoThirds
  constructor
  · rintro ⟨t, h0, h1, h2⟩; omega
  · intro h
    by_cases h5 : p ≤ 540
    · exact ⟨360, by omega, by omega, by omega⟩
    · exact ⟨(2 * p + 2) / 3, by omega, by omega, by omega⟩

theorem request_at_entry_iff (p : Nat) : requestAt p 0 ↔ 360 < p ∧ p ≤ 1680 := by
  unfold requestAt lcHalf
  constructor
  · rintro ⟨t, h0, h1, h2⟩; omega
  · intro h
    by_cases h7 : p ≤ 720
    · exact ⟨360, by omega, by omega, by omega⟩
    · exact ⟨(p + 1) / 2, by omega, by omega, by omega⟩

/-! ## 2. Regime aberto and leave from prison -/

/-- Jurisdictional leave: "O cumprimento de um sexto da pena e no mínimo seis meses, tratando-se de
pena não superior a cinco anos, ou o cumprimento de um quarto da pena, tratando-se de pena
superior a cinco anos" (5 years = 3600 ticks).
Source: Lei 115/2009 [anexo] art. 79 n.º 2 a) (vigor 1900-01-01) -/
def leaveJur (p t : Nat) : Prop :=
  (p ≤ 3600 ∧ p ≤ 6 * t ∧ 360 ≤ t) ∨ (3600 < p ∧ p ≤ 4 * t)

/-- Regime aberto no interior: immediately for sentences ≤ 1 year, after ⅙ otherwise.
Source: Lei 115/2009 [anexo] art. 14 n.ºs 2–3 (vigor 2010-10-03) -/
def abertoInt (p t : Nat) : Prop := p ≤ 720 ∨ p ≤ 6 * t

/-- Regime aberto no exterior: "cumprimento de um quarto da pena, do gozo prévio de uma licença de
saída jurisdicional com êxito" (time conditions only).
Source: Lei 115/2009 [anexo] art. 14 n.º 4 (vigor 2010-10-03) -/
def abertoExt (p t : Nat) : Prop := p ≤ 4 * t ∧ ∃ s, s < t ∧ leaveJur p s

/-- Preparation-for-freedom leave window: last 3 months (180 ticks) of the sentence, or the 3 months
before ⅚ of a sentence above 6 years.
Source: Lei 115/2009 [anexo] art. 83 (vigor 1900-01-01) -/
def prepWindow (p t : Nat) : Prop :=
  (p ≤ t + 180 ∧ t ≤ p) ∨ (4320 < p ∧ 5 * p ≤ 6 * (t + 180) ∧ 6 * t ≤ 5 * p)

theorem leave_mono_t (p t t' : Nat) (h : leaveJur p t) (ht : t ≤ t') : leaveJur p t' := by
  unfold leaveJur at *; omega

/-- A longer sentence never makes jurisdictional leave available earlier. -/
theorem leave_mono_p (p p' t : Nat) (hp : p ≤ p') (h : leaveJur p' t) : leaveJur p t := by
  unfold leaveJur at *; omega

theorem leave_cliff_5y : leaveJur 3600 600 ∧ ∀ t, leaveJur 3601 t → 900 < t := by
  unfold leaveJur; constructor
  · omega
  · intro t h; omega

theorem lcHalf_leave (p t : Nat) (h : lcHalf p t) : leaveJur p t := by
  unfold lcHalf at h; unfold leaveJur; omega

theorem leave_eq_lcHalf_short (p t : Nat) (hp : p ≤ 720) : leaveJur p t ↔ lcHalf p t := by
  unfold leaveJur lcHalf; omega

theorem leave_never_short (p t : Nat) (hp : p ≤ 360) (ht : t < p) : ¬ leaveJur p t := by
  unfold leaveJur; omega

theorem leave_strictly_before_lc (p : Nat) (hp : 720 < p) :
    ∃ t, leaveJur p t ∧ ¬ lcHalf p t := by
  unfold leaveJur lcHalf
  by_cases h : p ≤ 2160
  · exact ⟨360, by omega, by omega⟩
  · by_cases h' : p ≤ 3600
    · exact ⟨(p + 5) / 6, by omega, by omega⟩
    · exact ⟨(p + 3) / 4, by omega, by omega⟩

theorem leave_implies_abertoInt (p t : Nat) (h : leaveJur p t) : abertoInt p t := by
  unfold leaveJur at h; unfold abertoInt; omega

theorem abertoInt_cliff_1y : abertoInt 720 0 ∧ ∀ t, abertoInt 721 t → 120 < t := by
  unfold abertoInt; constructor
  · omega
  · intro t h; omega

/-- ¼ together with *eligibility* for jurisdictional leave at the same instant = "¼ and at least
6 months", for every sentence (the 5-year cliff of art. 79 disappears). For the literal "gozo
prévio" (a leave strictly earlier) see `abertoExt_exact`. -/
theorem abertoExt_iff (p t : Nat) : (p ≤ 4 * t ∧ leaveJur p t) ↔ (p ≤ 4 * t ∧ 360 ≤ t) := by
  unfold leaveJur; omega

/-- Exact time condition of art. 14 n.º 4 with a strictly *prior* leave: "¼ and more than 6 months",
plus, for sentences above 5 years only, one tick of slack after the ¼ date (the leave itself must
fit before it): a discretisation artefact, not a legal cliff. -/
theorem abertoExt_exact (p t : Nat) :
    abertoExt p t ↔ (p ≤ 4 * t ∧ 360 < t ∧ (3600 < p → p + 4 ≤ 4 * t)) := by
  unfold abertoExt leaveJur
  constructor
  · rintro ⟨h1, s, hs, hl⟩; omega
  · intro h; exact ⟨h.1, t - 1, by omega, by omega⟩

theorem abertoExt_time (p t : Nat) (h : abertoExt p t) : p ≤ 4 * t ∧ 360 < t := by
  obtain ⟨h1, s, hs, hl⟩ := h
  unfold leaveJur at hl; omega

/-- Short leave (art. 80 n.º 1 b)) presupposes a prior jurisdictional leave, hence comes strictly
after jurisdictional-leave eligibility. Source: Lei 115/2009 [anexo] art. 80 n.º 1 (vigor 1900-01-01) -/
theorem short_after_leave (p t s : Nat) (hs : s < t) (hl : leaveJur p s) :
    leaveJur p t ∧ 360 < t := by
  unfold leaveJur at *; omega

theorem prep_implies_twoThirds (p t : Nat) (hp : 540 ≤ p) (h : prepWindow p t) :
    lcTwoThirds p t := by
  unfold prepWindow at h; unfold lcTwoThirds; omega

/-- The ⅚ window of art. 83 ends exactly at mandatory parole: the only instants at which the ⅚
branch of the window and mandatory parole hold together are those with `6 t = 5 p`. (Close to
definitional; recorded for the ordering.) -/
theorem prep_window_ends_at_mandatory (p t : Nat) (hp : 4320 < p) :
    ((lcFiveSixths p t ∧ 5 * p ≤ 6 * (t + 180) ∧ 6 * t ≤ 5 * p) ↔ 6 * t = 5 * p) ∧
    (6 * t = 5 * p → prepWindow p t) := by
  unfold lcFiveSixths prepWindow; omega

/-! ### Leave types per regime (art. 77 n.ºs 4–5) -/

/-- Leave kinds: jurisdictional, short (76 n.º 3 a)), activities (b)), special (c)), preparation
(d)), custodied exits (76 n.º 4). Source: Lei 115/2009 [anexo] art. 76 (vigor 1900-01-01) -/
inductive Saida | jur | curta | atividades | especial | preparacao | custodiada
  deriving DecidableEq, Repr

/-- Source: Lei 115/2009 [anexo] art. 77 n.º 4 (vigor 1900-01-01) -/
def segurancaOK : Saida → Bool
  | .especial | .custodiada => true
  | _ => false

/-- Source: Lei 115/2009 [anexo] art. 77 n.º 5 (vigor 1900-01-01) -/
def preventivoOK : Saida → Bool
  | .atividades | .especial | .custodiada => true
  | _ => false

/-- Kinds that "não podem ser gozadas consecutivamente".
Source: Lei 115/2009 [anexo] art. 77 n.º 7 (vigor 1900-01-01) -/
def noConsecutive : Saida → Bool
  | .jur | .curta | .preparacao => true
  | _ => false

/-- Regime de segurança is the most restricted: everything it allows, a preventive detainee gets;
and none of the non-consecutive kinds is available to either. -/
theorem seguranca_sub_preventivo :
    ∀ s : Saida, (segurancaOK s → preventivoOK s) ∧ (noConsecutive s → !preventivoOK s) := by
  intro s; cases s <;> decide

/-! ### Leave budgets (arts. 79 n.º 4, 80 n.º 2, 82 n.º 2, 83) -/

/-- Source: Lei 115/2009 [anexo] art. 79 n.º 4 (vigor 1900-01-01) "cinco ou sete dias seguidos,
consoante a execução da pena decorra em regime comum ou aberto, a gozar de quatro em quatro meses" -/
def jurDays (aberto : Bool) : Nat := if aberto then 7 else 5
/-- Source: Lei 115/2009 [anexo] art. 80 n.º 2 (vigor 1900-01-01) "de três em três meses, até ao
máximo de três dias seguidos" -/
def curtaDays : Nat := 3
/-- Source: Lei 115/2009 [anexo] art. 82 n.º 2 (vigor 1900-01-01) "não podendo exceder doze horas" -/
def especialHours : Nat := 12
/-- Source: Lei 115/2009 [anexo] art. 83 (vigor 1900-01-01) "até ao máximo de oito dias" -/
def prepDays : Nat := 8

/-- Start months (absolute month numbers) at least `g` apart. -/
def Spaced (g : Nat) : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: rest => x + g ≤ y ∧ Spaced g (y :: rest)

theorem spaced_window (g b : Nat) :
    ∀ (x : Nat) (xs : List Nat), Spaced g (x :: xs) → (∀ y ∈ x :: xs, y < b) →
      x + g * xs.length < b
  | x, [], _, hb => by simpa using hb x (by simp)
  | x, y :: ys, ⟨hxy, hs⟩, hb => by
      have ih := spaced_window g b y ys hs (fun z hz => hb z (List.mem_cons_of_mem _ hz))
      simp only [List.length_cons, Nat.mul_succ]; omega

theorem sum_le_len_mul (c : Nat) :
    ∀ (l : List (Nat × Nat)), (∀ e ∈ l, e.2 ≤ c) → (l.map Prod.snd).sum ≤ l.length * c
  | [], _ => by simp
  | e :: l, h => by
      have ih := sum_le_len_mul c l (fun x hx => h x (List.mem_cons_of_mem _ hx))
      have he := h e (by simp)
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]; omega

/-- In a window of `w` months, leaves spaced ≥ `g` months apart number at most `k` when
`g * k ≥ w`, and their days total ≤ `k * c`. Modelling choice: a leave is an entry
(start month, days), counted wholly in the window containing its start month (a leave starting
just before the window but running into it is not counted). -/
theorem budget (g w k c a : Nat) (hk : w ≤ g * k) (l : List (Nat × Nat))
    (hs : Spaced g (l.map Prod.fst)) (hw : ∀ e ∈ l, a ≤ e.1 ∧ e.1 < a + w)
    (hc : ∀ e ∈ l, e.2 ≤ c) : (l.map Prod.snd).sum ≤ k * c := by
  have hsum := sum_le_len_mul c l hc
  cases l with
  | nil => simp
  | cons e l =>
    have hwin := spaced_window g (e.1 + w) e.1 (l.map Prod.fst) (by simpa using hs)
      (by
        intro y hy
        simp only [List.mem_cons, List.mem_map] at hy
        rcases hy with rfl | ⟨e', he', rfl⟩
        · have := hw e (by simp); omega
        · have h1 := hw e (by simp); have h2 := hw e' (List.mem_cons_of_mem _ he'); omega)
    simp only [List.length_map] at hwin
    have hlen : l.length + 1 ≤ k := by
      rcases Nat.lt_or_ge (l.length + 1) (k + 1) with h | h
      · omega
      · have : g * k ≤ g * l.length := Nat.mul_le_mul_left g (by omega)
        omega
    have : (l.length + 1) * c ≤ k * c := Nat.mul_le_mul_right c hlen
    simp only [List.length_cons] at hsum; omega

/-- Reading A of "de quatro em quatro meses" (starts ≥ 4 months apart): ≤ 15 / 21 days of
jurisdictional leave in any 12 consecutive months. -/
theorem jur_budget (aberto : Bool) (a : Nat) (l : List (Nat × Nat))
    (hs : Spaced 4 (l.map Prod.fst)) (hw : ∀ e ∈ l, a ≤ e.1 ∧ e.1 < a + 12)
    (hc : ∀ e ∈ l, e.2 ≤ jurDays aberto) : (l.map Prod.snd).sum ≤ 3 * jurDays aberto :=
  budget 4 12 3 _ a (by decide) l hs hw hc

theorem short_budget (a : Nat) (l : List (Nat × Nat))
    (hs : Spaced 3 (l.map Prod.fst)) (hw : ∀ e ∈ l, a ≤ e.1 ∧ e.1 < a + 12)
    (hc : ∀ e ∈ l, e.2 ≤ curtaDays) : (l.map Prod.snd).sum ≤ 12 :=
  budget 3 12 4 _ a (by decide) l hs hw hc

/-- Regime aberto, any 12 consecutive months: ≤ 33 days of jurisdictional + short leave. -/
theorem aberto_annual_budget (a : Nat) (lj ls : List (Nat × Nat))
    (hsj : Spaced 4 (lj.map Prod.fst)) (hwj : ∀ e ∈ lj, a ≤ e.1 ∧ e.1 < a + 12)
    (hcj : ∀ e ∈ lj, e.2 ≤ jurDays true)
    (hss : Spaced 3 (ls.map Prod.fst)) (hws : ∀ e ∈ ls, a ≤ e.1 ∧ e.1 < a + 12)
    (hcs : ∀ e ∈ ls, e.2 ≤ curtaDays) :
    (lj.map Prod.snd).sum + (ls.map Prod.snd).sum ≤ 33 := by
  have h1 := jur_budget true a lj hsj hwj hcj
  have h2 := short_budget a ls hss hws hcs
  simp [jurDays] at h1; omega

/-- Reading B: at most one leave per calendar 4-month block (block index `m / 4`), blocks strictly
increasing. Within one calendar year (months `12y … 12y+11`) still ≤ 3 leaves. -/
theorem readingB_calendar_budget (y : Nat) (x : Nat) (xs : List Nat)
    (hs : Spaced 1 ((x :: xs).map (· / 4))) (hy : ∀ m ∈ x :: xs, 12 * y ≤ m ∧ m < 12 * y + 12) :
    (x :: xs).length ≤ 3 := by
  have hx := hy x (by simp)
  have := spaced_window 1 (x / 4 + 3) (x / 4) (xs.map (· / 4)) (by simpa using hs)
    (by
      intro z hz
      simp only [List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | ⟨m, hm, rfl⟩
      · omega
      · have := hy m (List.mem_cons_of_mem _ hm); omega)
  simp only [List.length_map] at this; simp only [List.length_cons]; omega

/-- …but a rolling 12-month window (months 3–14) can hold 4 leaves under reading B (28 days in
regime aberto, against 21 under reading A), which reading A forbids. -/
theorem readingB_rolling_four :
    Spaced 1 ([3, 4, 8, 12].map (· / 4)) ∧ (∀ m ∈ [3, 4, 8, 12], 3 ≤ m ∧ m < 3 + 12) ∧
    ¬ Spaced 4 [3, 4, 8, 12] ∧ 4 * jurDays true = 28 := by
  refine ⟨by simp [Spaced], by decide, ?_, by decide⟩
  simp [Spaced]

/-- Renewal after refusal: 4 / 3 months. Source: Lei 115/2009 [anexo] art. 84 (vigor 1900-01-01) -/
def renewalMonths (jurisdicional : Bool) : Nat := if jurisdicional then 4 else 3
/-- Bar after revocation: between 6 and 12 months.
Source: Lei 115/2009 [anexo] art. 85 n.º 5 (vigor 1900-01-01) -/
def revocationBarOK (m : Nat) : Prop := 6 ≤ m ∧ m ≤ 12

/-! ## 3. Expulsion (art. 188-A; revoked art. 182 n.º 1) -/

/-- Source: Lei 115/2009 [anexo] art. 188-A n.º 1 (vigor 2013-03-23)
"Cumprida metade da pena, nos casos de condenação em pena igual ou inferior a 5 anos …
Cumpridos dois terços da pena, nos casos de condenação em pena superior a 5 anos" -/
def expulsion (p t : Nat) : Prop := (p ≤ 3600 ∧ p ≤ 2 * t) ∨ (3600 < p ∧ 2 * p ≤ 3 * t)

/-- Source: Lei 115/2009 [anexo] art. 188-A n.º 2 (vigor 2013-03-23) (⅓ / ½) -/
def expulsionAnt (p t : Nat) : Prop := (p ≤ 3600 ∧ p ≤ 3 * t) ∨ (3600 < p ∧ p ≤ 2 * t)

/-- Source: Lei 115/2009 [anexo] art. 182 n.º 1 (vigor 2013-03-23, revoked) "logo que estejam
cumpridos dois terços da pena de prisão" -/
def expulsionOld (p t : Nat) : Prop := 2 * p ≤ 3 * t

theorem exp_mono_p (p p' t : Nat) (hp : p ≤ p') (h : expulsion p' t) : expulsion p t := by
  unfold expulsion at *; omega

theorem exp_cliff_5y : expulsion 3600 1800 ∧ ∀ t, expulsion 3601 t → 2400 < t := by
  unfold expulsion; constructor
  · omega
  · intro t h; omega

theorem exp_old_implies_new (p t : Nat) (h : expulsionOld p t) : expulsion p t := by
  unfold expulsionOld at h; unfold expulsion; omega

/-- For every sentence from 2 ticks to 5 years, except the tick artefact p = 3 (1½ days), the ½ date
strictly precedes the ⅔ date; stated for 4 ≤ p ≤ 3600. -/
theorem exp_new_strictly_earlier (p : Nat) (h4 : 4 ≤ p) (hp : p ≤ 3600) :
    ∃ t, expulsion p t ∧ ¬ expulsionOld p t := by
  unfold expulsion expulsionOld; exact ⟨(p + 1) / 2, by omega, by omega⟩

theorem exp_implies_ant (p t : Nat) (h : expulsion p t) : expulsionAnt p t := by
  unfold expulsion at h; unfold expulsionAnt; omega

theorem exp_before_mandatory (p t : Nat) (h : lcFiveSixths p t) : expulsion p t := by
  unfold lcFiveSixths at h; unfold expulsion; omega

theorem exp_short_before_lc (p : Nat) (hp : p ≤ 718) :
    expulsion p ((p + 1) / 2) ∧ ¬ lcHalf p ((p + 1) / 2) := by
  unfold expulsion lcHalf; omega

theorem expAnt_eq_lcHalf_long (p t : Nat) (hp : 3600 < p) : expulsionAnt p t ↔ lcHalf p t := by
  unfold expulsionAnt lcHalf; omega

/-! ## 4. Discipline (arts. 98–115) -/

/-- Measures a)–g). Source: Lei 115/2009 [anexo] art. 105 n.º 1 (vigor 1900-01-01) -/
inductive Medida | a | b | c | d | e | f | g
  deriving DecidableEq, Repr

/-- Maximum days (a) repreensão escrita has no duration).
Source: Lei 115/2009 [anexo] art. 105 n.º 1 a)–g) (vigor 1900-01-01) -/
def maxDays : Medida → Nat
  | .a => 0 | .b => 60 | .c => 60 | .d => 60 | .e => 30 | .f => 30 | .g => 21

/-- Recidivism: "o limite temporal máximo da medida disciplinar é elevado de um terço".
Source: Lei 115/2009 [anexo] art. 99 n.º 2 (vigor 1900-01-01) -/
def reinc (n : Nat) : Nat := n + n / 3

/-- Concurso cap on the executed measure: "120 dias, no caso das alíneas c), d) e e), ou 60 dias,
no caso das alíneas f) e g)". Source: Lei 115/2009 [anexo] art. 105 n.º 4 (vigor 1900-01-01) -/
def cap : Medida → Option Nat
  | .c | .d | .e => some 120
  | .f | .g => some 60
  | _ => none

/-- Executed duration in concurso (art. 100: each infraction gets its measure; art. 105 n.º 4),
assuming successive execution (art. 113 n.º 2 simultaneity not modelled). -/
def executed (m : Medida) (ds : List Nat) : Nat :=
  match cap m with
  | none => ds.sum
  | some k => min ds.sum k

/-- g) only for grave infractions. Source: Lei 115/2009 [anexo] art. 105 n.º 2 (vigor 1900-01-01) -/
def graveOnly (m : Medida) : Bool := m == .g
/-- Source: Lei 115/2009 [anexo] art. 109 n.º 1 (vigor 1900-01-01) -/
def clinical (m : Medida) : Bool := m == .f || m == .g
/-- Source: Lei 115/2009 [anexo] art. 114 n.º 1 (vigor 1900-01-01) -/
def challengeable (m : Medida) : Bool := m == .f || m == .g
/-- Source: Lei 115/2009 [anexo] art. 113 n.º 5 (vigor 1900-01-01) -/
def interruptible (m : Medida) : Bool := m == .f || m == .g
/-- Source: Lei 115/2009 [anexo] art. 111 n.º 5 (vigor 1900-01-01) -/
def cautelarCredit (m : Medida) : Bool := m == .f || m == .g
/-- Measures with a duration. -/
def hasDuration (m : Medida) : Bool := m != .a

theorem fg_coherent : ∀ m : Medida,
    clinical m = challengeable m ∧ challengeable m = interruptible m ∧
    interruptible m = cautelarCredit m ∧ (graveOnly m → clinical m) := by
  intro m; cases m <;> decide

/-- The +⅓ of art. 99 n.º 2 is exact on every statutory maximum. -/
theorem reinc_exact : ∀ m : Medida, maxDays m % 3 = 0 := by
  intro m; cases m <;> decide

theorem two_le_cap (m : Medida) (k : Nat) (h : cap m = some k) : 2 * maxDays m ≤ k := by
  cases m <;> simp [cap, maxDays] at h ⊢ <;> omega

theorem sum_le_len_mul' (c : Nat) : ∀ (l : List Nat), (∀ d ∈ l, d ≤ c) → l.sum ≤ l.length * c
  | [], _ => by simp
  | d :: l, h => by
      have ih := sum_le_len_mul' c l (fun x hx => h x (List.mem_cons_of_mem _ hx))
      have hd := h d (by simp)
      simp only [List.sum_cons, List.length_cons, Nat.succ_mul]; omega

/-- Without recidivism, two measures never exceed the concurso cap (c), d), f) can reach it). -/
theorem cap_idle_two (m : Medida) (k : Nat) (h : cap m = some k) (ds : List Nat)
    (hl : ds.length ≤ 2) (hd : ∀ d ∈ ds, d ≤ maxDays m) : ds.sum ≤ k := by
  have h1 := sum_le_len_mul' _ ds hd
  have h2 := two_le_cap m k h
  have : ds.length * maxDays m ≤ 2 * maxDays m := Nat.mul_le_mul_right _ hl
  omega

/-- With recidivism, two maximal measures exceed the cap exactly for c), d), f). -/
theorem reinc_cap_binds_iff (m : Medida) (k : Nat) (h : cap m = some k) :
    k < 2 * reinc (maxDays m) ↔ (m = .c ∨ m = .d ∨ m = .f) := by
  cases m <;> simp [cap, maxDays, reinc] at h ⊢ <;> omega

theorem sum_replicate60 (n : Nat) : (List.replicate n 60).sum = 60 * n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.replicate_succ, List.sum_cons, ih]; omega

/-- b) is the only duration measure without a concurso cap: its executed total is unbounded.
Modelling choice: `executed` sums the measures (successive execution); art. 113 n.º 2 (simultaneous
execution of "concretamente compatíveis" measures) is not modelled, and might make b) run
concurrently. -/
theorem b_uncapped (N : Nat) :
    ∃ ds : List Nat, (∀ d ∈ ds, d ≤ maxDays .b) ∧ N < executed .b ds := by
  refine ⟨List.replicate (N + 1) 60, ?_, ?_⟩
  · intro d hd; rw [List.mem_replicate] at hd; simp [maxDays, hd.2]
  · simp only [executed, cap, sum_replicate60]; omega

theorem b_only_uncapped : ∀ m : Medida, (cap m = none ∧ hasDuration m) ↔ m = .b := by
  intro m; cases m <;> decide

/-- "60 dias, no caso das alíneas f) e g)" read jointly (one cap on f + g) or per measure. -/
def execJoint (fs gs : List Nat) : Nat := min (fs.sum + gs.sum) 60
def execSeparate (fs gs : List Nat) : Nat := min fs.sum 60 + min gs.sum 60

theorem joint_le_separate (fs gs : List Nat) :
    execJoint fs gs ≤ execSeparate fs gs ∧ execSeparate fs gs ≤ execJoint fs gs + 60 := by
  unfold execJoint execSeparate; omega

theorem joint_separate_diverge :
    execJoint [30, 30] [21, 21, 21] = 60 ∧ execSeparate [30, 30] [21, 21, 21] = 120 := by decide

theorem foldr_max_le_sum : ∀ (l : List Nat), l.foldr max 0 ≤ l.sum
  | [] => by simp
  | d :: l => by have := foldr_max_le_sum l; simp only [List.foldr_cons, List.sum_cons]; omega

theorem foldr_max_le (c : Nat) : ∀ (l : List Nat), (∀ d ∈ l, d ≤ c) → l.foldr max 0 ≤ c
  | [], _ => by simp
  | d :: l, h => by
      have := foldr_max_le c l (fun x hx => h x (List.mem_cons_of_mem _ hx))
      have hd := h d (by simp)
      simp only [List.foldr_cons]; omega

/-- Art. 101 n.º 2 (measure of the most serious fact) never exceeds art. 100 + 105 n.º 4. -/
theorem continuada_le_concurso (m : Medida) (ds : List Nat) (hd : ∀ d ∈ ds, d ≤ maxDays m) :
    ds.foldr max 0 ≤ executed m ds := by
  have h1 := foldr_max_le_sum ds
  have h2 := foldr_max_le _ ds hd
  unfold executed
  cases hc : cap m with
  | none => simpa using h1
  | some k => have := two_le_cap m k hc; simp only; omega

/-- Successive disciplinary cell: blocks of ≤ 30 days separated by 8-day pauses; elapsed days for
`D` days of measure. Source: Lei 115/2009 [anexo] art. 113 n.ºs 3–4 (vigor 1900-01-01) -/
def cellElapsed (D : Nat) : Nat := D + 8 * ((D - 1) / 30)

theorem cell_one_interruption (D : Nat) (h : D ≤ 60) : (D - 1) / 30 ≤ 1 ∧ cellElapsed D ≤ 68 := by
  unfold cellElapsed; omega

theorem cell_elapsed_le (D : Nat) (h : D ≤ reinc (maxDays .g)) : cellElapsed D = D := by
  simp [cellElapsed, reinc, maxDays] at *; omega

/-- Provisional measures: ≤ 60 days, confinement ≤ 30.
Source: Lei 115/2009 [anexo] art. 111 n.º 3 (vigor 1900-01-01) -/
def cautelarMax (confinamento : Bool) : Nat := if confinamento then 30 else 60

/-! ### Working days (art. 110 n.º 3: "concluído no prazo máximo de 10 dias úteis") -/

/-- Day numbers as in `Law.Date.toDays`; weekday `(n + 2) % 7`, 5 = Saturday, 6 = Sunday. -/
def nextWork (m : Nat) : Nat :=
  if (m + 3) % 7 < 5 then m + 1 else if (m + 4) % 7 < 5 then m + 2 else m + 3

/-- The day on which the `k`-th working day after day `n` falls (public holidays ignored).
Source: Lei 115/2009 [anexo] art. 110 n.º 3 (vigor 1900-01-01) -/
def endW (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextWork (endW n k)

theorem nextWork_add7 (m : Nat) : nextWork (m + 7) = nextWork m + 7 := by
  unfold nextWork
  have h1 : (m + 7 + 3) % 7 = (m + 3) % 7 := by omega
  have h2 : (m + 7 + 4) % 7 = (m + 4) % 7 := by omega
  rw [h1, h2]; split <;> (try split) <;> omega

theorem endW_add7 (n k : Nat) : endW (n + 7) k = endW n k + 7 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [endW, ih, nextWork_add7]

theorem endW_addq (n q k : Nat) : endW (n + 7 * q) k = endW n k + 7 * q := by
  induction q with
  | zero => rfl
  | succ q ih =>
    have : n + 7 * (q + 1) = (n + 7 * q) + 7 := by omega
    rw [this, endW_add7, ih]; omega

theorem endW_small : ∀ r, r < 7 → endW r 10 ≤ r + 14 ∧ r + 12 ≤ endW r 10 := by decide

theorem procedure_calendar_bounds (n : Nat) : n + 12 ≤ endW n 10 ∧ endW n 10 ≤ n + 14 := by
  have h := endW_small (n % 7) (Nat.mod_lt _ (by decide))
  have e : n = n % 7 + 7 * (n / 7) := by omega
  rw [e, endW_addq]; omega

/-- A provisional confinement lasting no longer than a timely procedure (started on day `n`) is
shorter than the maximum disciplinary cell and than the 30-day cap of art. 111 n.º 3. -/
theorem timely_cautelar_below_g (n c : Nat) (hc : n + c ≤ endW n 10) :
    c < maxDays .g ∧ c < cautelarMax true := by
  have := procedure_calendar_bounds n
  simp [maxDays, cautelarMax]; omega

/-- Other disciplinary periods (recorded, no theorem): recidivism window 3 months (art. 99 n.º 1),
suspension ≤ 3 months, tasks 20–120 h (art. 106 n.ºs 1, 2 d)), prescription 4 / 6 months
(art. 115 n.ºs 1, 3). Source: Lei 115/2009 [anexo] arts. 99, 106, 115 (vigor 1900-01-01) -/
def prescriptionMonths (grave : Bool) : Nat := if grave then 6 else 4
/-- Source: Lei 115/2009 [anexo] art. 106 n.º 1 (vigor 1900-01-01): only simple infractions. -/
def suspendable (grave : Bool) : Bool := !grave

/-! ## 5. Security measures (arts. 51, 92, 93) -/

/-- Open air: ≥ 2 h, reducible "nunca podendo ser inferior a uma hora por dia".
Source: Lei 115/2009 [anexo] art. 51 n.ºs 1–2 (vigor 1900-01-01) -/
def openAirOK (reduced : Bool) (h : Nat) : Prop := if reduced then 1 ≤ h else 2 ≤ h

/-- Separation cell: review every 72 h, proposal of regime de segurança after 30 days.
Source: Lei 115/2009 [anexo] art. 92 n.ºs 5, 8 (vigor 1900-01-01) -/
def reviewsBy (hours : Nat) : Nat := hours / 72

/-- A separation lasting at least as long as a recidivist disciplinary cell (28 days = 672 h) has had
at least 9 reviews of 72 h each. -/
theorem separation_reviews (h : Nat) (hh : 672 ≤ h) : 9 ≤ reviewsBy h := by
  unfold reviewsBy; omega

/-- Source: Lei 115/2009 [anexo] art. 93 n.º 4 (vigor 1900-01-01) "Decorridos 10 dias" -/
def quartoDays : Nat := 10

/-! ## 6. Release day (art. 24) -/

/-- Art. 24 n.º 2 alone (holidays ignored): Saturday → Friday, Sunday → Friday.
Source: Lei 115/2009 [anexo] art. 24 n.º 2 (vigor 1900-01-01) -/
def releaseN2 (n : Nat) : Nat :=
  if (n + 2) % 7 = 5 then n - 1 else if (n + 2) % 7 = 6 then n - 2 else n

theorem release_n2_bounds (n : Nat) (hn : 2 ≤ n) :
    n - 2 ≤ releaseN2 n ∧ releaseN2 n ≤ n ∧ (releaseN2 n + 2) % 7 < 5 := by
  unfold releaseN2; split <;> (try split) <;> omega

theorem toDays_dec (y : Nat) :
    Date.toDays ⟨y, 12, 25⟩ = Date.toDays ⟨y, 12, 23⟩ + 2 ∧
    Date.toDays ⟨y, 12, 24⟩ = Date.toDays ⟨y, 12, 23⟩ + 1 := by
  refine ⟨?_, ?_⟩ <;> simp [Date.toDays] <;> omega

/-- Art. 24 n.º 3 "o feriado nacional for o 25 de Dezembro, a libertação deve ter lugar durante a
manhã do dia 23" falls on a weekend iff 25 December is a Monday (0) or Tuesday (1).
Source: Lei 115/2009 [anexo] art. 24 n.º 3 (vigor 1900-01-01) -/
theorem dec23_weekend_iff (y : Nat) :
    5 ≤ Date.weekday ⟨y, 12, 23⟩ ↔ Date.weekday ⟨y, 12, 25⟩ ≤ 1 := by
  have := toDays_dec y
  simp only [Date.weekday]; omega

theorem dec23_weekend_2028_2029 :
    Date.weekday ⟨2028, 12, 23⟩ = 5 ∧ Date.weekday ⟨2029, 12, 23⟩ = 6 := by decide

/-- When 25 December is a Tuesday, 24 December is a Monday (n.º 2's working day) but n.º 3 orders
release on Sunday 23. -/
theorem n3_vs_n2_tuesday (y : Nat) (h : Date.weekday ⟨y, 12, 25⟩ = 1) :
    Date.weekday ⟨y, 12, 24⟩ = 0 ∧ Date.weekday ⟨y, 12, 23⟩ = 6 := by
  have := toDays_dec y
  simp only [Date.weekday] at *; omega

end Law.Penal.ExecucaoPenas
