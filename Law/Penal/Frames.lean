import Law.Common

/-!
# Criminal penalty frames: the Código Penal general part on penalties, and every prison / fine
# frame of the in-force DRE corpus checked against it

## (1) What is formalized (all text read from `data/dre.sqlite3`)
The Código Penal lives in `DL 48/1995 [corpo]` (path `… > CÓDIGO PENAL > …`; the diploma's own
arts. 1–13 share the ctx and are distinguished by path). General-part articles formalized:
* art. 41 n.ºs 1–3 (vigor 2007-09-15): prison 1 month – 20 years "em regra", 25 years "nos casos
  previstos na lei", never above 25 years.
* art. 47 n.ºs 1–3 (vigor 2007-09-15): fine 10–360 days "em regra", 5 €–500 € per day, payment
  term ≤ 1 year / instalments ≤ 2 years.
* arts. 43 n.º 1, 45 n.º 1, 46 n.º 1, 50 n.ºs 1 & 5, 58 n.ºs 1 & 3, 59 n.ºs 1, 5, 6, 60 n.º 1:
  substitution / suspension thresholds (2 y, 1 y, 3 y, 5 y, 2 y + 480 h, 30 months, 72 h, 240 days).
* art. 49 n.ºs 1, 3 (vigor 1995-10-01): subsidiary prison = 2/3 of the fine days, art. 41 minimum
  disapplied.
* arts. 72–73 (vigor 1900-01-01 / 2017-11-21): special attenuation — max −1/3; min → 1/5 if
  ≥ 3 years, else → legal minimum; fines likewise; (d) substitution by fine if max ≤ 3 years.
* art. 23 n.ºs 1–2: attempt punishable (by default) iff the consummated crime's max > 3 years, with
  the specially attenuated frame.
* arts. 75 n.º 1, 76 n.º 1: recidivism — min raised by 1/3, max unchanged, the raise capped by the
  heaviest previous penalty; prerequisite previous and present prison > 6 months.
* art. 77 n.º 2 (vigor 1900-01-01): concurso — single frame [max of penalties, min(sum, 25 y | 900 d)].
* art. 90-B n.ºs 2, 5 (vigor 2022-03-21): legal-person fines (1 month of prison ↦ 10 days; 100 €–10 000 €
  per day); RGIT `Lei 15/2001 [anexo]` art. 12 n.ºs 1–3, 97, 105 n.º 5 for comparison.
* art. 80 n.º 2: discount ≥ 1 fine day per day of detention.
* art. 118 n.ºs 1, 4 (vigor 2024-02-14), 121 n.º 3, 122 n.º 1: prescription periods as functions of
  the frame maximum / the concrete penalty, and the absolute limit of art. 121 n.º 3.
* **Corpus**: `tools/gen_penal_frames.py` extracts every frame "prisão de X a Y", "prisão até X",
  "prisão: a) De X a Y …", with alternative / cumulative fines ("ou (com) (pena de) multa …",
  "e multa …"), and stand-alone day fines, from every fragment with `revoked = 0`, with
  act / ctx / article / n.º / alínea / vigor provenance (`frames`, generated section below).

Units: durations in **days, with 1 month = 30 days and 1 year = 360 days** (`month`, `year`). This
is a modelling convention (art. 41 n.º 4 sends counting to procedural/civil law, i.e. calendar
counting); it makes every 1/3 and 1/5 of a statutory frame stated in years/months a whole number of
days and preserves every comparison between thresholds stated in the same unit (all thresholds of
the code are whole months or years). Attenuated limits are kept exact by scaling by 15
(`attHi15`, `attLo15`). Money in cents.

## (2) FINDINGS (proved; universally quantified unless stated)
General part:
* `att_coherent_iff`: art. 73 a)+b) yields a non-empty frame iff the maximum is ≥ 45 days; for a
  frame "até 1 mês" / "até 30 dias" (17 occurrences in the corpus, all pre-1983) the attenuated maximum
  (20 days) falls below the art. 41 minimum. `att_hi_le_20y`: an attenuated frame never needs the 25-year exception
  of art. 41 n.º 2 (2/3·25 y < 20 y). `att_lo_cliff`: the attenuated minimum jumps from 1 month to
  7 months 6 days when the original minimum crosses 3 years (monotone, `attLo_mono`, but
  discontinuous). `att_lo_le_5y`: after special attenuation the minimum is ≤ 5 years for *every*
  frame allowed by art. 41 — suspension (art. 50) always becomes reachable.
* `d73_readings`, `d73_diverge_iff`: art. 73 n.º 1 d) "se o limite máximo da pena de prisão não for
  superior a 3 anos" is ambiguous (original vs. already-reduced maximum); the readings differ exactly
  for maxima in (3 y, 4 y 6 m]; the corpus count of such frames is `d73_divergent_count`.
* `fineAtt_coherent_iff`: art. 73 c) on fines is coherent iff the fine maximum is ≥ 15 days.
* `rein_coherent_iff`, `rein_cap_inert`: art. 76 raises the minimum to 4/3; coherent iff
  4·min ≤ 3·max. The cap "a agravação não pode exceder a medida da pena mais grave aplicada nas
  condenações anteriores" is inert for every frame whose minimum is ≤ 18 months, because art. 75
  already requires the previous prison to exceed 6 months.
* `attempt_max_gt_2y`: every attempt punishable under art. 23 n.º 1 has an attenuated maximum
  > 2 years.
* `sub49_ge_min41_iff`, `sub49_max`: subsidiary prison reaches the art. 41 minimum only for fines
  ≥ 45 days — the art. 49 n.º 1 disapplication of art. 41 n.º 1 is needed exactly below that; the
  longest subsidiary prison is 240 days for a "regra" fine, 400 days for a 600-day fine and 600 days
  for a 900-day concurso fine.
* `tfc_plateau`, `tfc_not_injective`: art. 58 n.º 3 (1 hour per day, max 480 hours) maps every
  prison term from 480 days up to the 2-year threshold of n.º 1 to the same 480 hours.
* `conc_nonempty`, `conc_hi_mono`, `conc_fine_can_exceed_47`: the art. 77 single frame is never
  empty when each penalty respects art. 41 n.º 3 / the 900-day cap; adding a crime never lowers
  either limit; a concurso fine can exceed the art. 47 "regra" maximum (up to 900 days, 450 000 €).
* `presc118_partition`, `presc118_mono`: the art. 118 n.º 1 a)i)–d) brackets partition all maxima
  and are monotone. `limit121_nonmono`: art. 121 n.º 3 (limit = 1,5 × the period, but **2 ×** when a
  special period is < 2 years) is *not monotone*: a special period of 23 months has an absolute limit
  of 46 months, longer than the 36 months of the ordinary 2-year period; `limit121_double_inert`:
  the doubling clause never applies to art. 118 periods themselves.
* `presc122_mono`, `presc122_lt_118_iff`: art. 122 penalty prescription is monotone in the concrete
  penalty, and is never shorter than the art. 118 period for a crime with that maximum *except* for
  penalties in [1 year, 2 years): 4 years (art. 122 d) against 5 years (art. 118 c).
* `regimes_nested`: the substitution thresholds of arts. 45 (1 y), 43 = 58 (2 y), 46 (3 y), 50 (5 y)
  are nested.
Corpus (kernel-checked by `decide +kernel` over the 3 825 generated frames; exact id lists with
provenance are in the docstrings of the generated theorems):
* `cp_over20y`, `current_over20y_count`, `current_over20y_exactly25`: in the current CP exactly two
  frames exceed 20 years (art. 132 n.º 1 homicídio qualificado and art. 239 n.º 1 genocídio, both
  12–25 y); corpus-wide 25 current frames rely on art. 41 n.º 2 and every one has maximum exactly
  25 years; `current_within41abs`: no current frame exceeds 25 years.
* `legacy_over25y`: 14 frames of DL 141/1977 (the 1977 Código de Justiça Militar, "prisão maior de
  vinte e quatro a vinte e oito anos"), still flagged in force in the DB, exceed the absolute art. 41
  n.º 3 limit; `att_incoherent_all`: 36 frames (35 legacy, 1 amend-class copy; all from 1962–1982
  acts, "até 30 dias", "de 1 a 10 dias", …) become empty under art. 73;
  `rein_incoherent_all`: 52 frames (51 legacy, 1 amend) have 4·min > 3·max, but none is
  unconditionally empty under art. 76 (`rein_incoherent_conditional`): 24 have maximum ≤ 6 months,
  so art. 75 n.º 1 excludes recidivism, and 28 have minimum > 18 months, where the art. 76 cap can
  keep the frame non-empty (`rein_capped_nonempty`; e.g. DL 141/1977 24–28 y stays non-empty for a
  previous penalty ≤ 4 years);
  `sub_month_minimum`: 28 legacy frames have a stated minimum below 1 month, for which art. 73 b)
  "reduced to the legal minimum" would actually *raise* the minimum (`att_lo_raises_sub_month`).
* `cp_fine_over360`, `current_fine_over360_count`: 19 CP frames (the 600-day property / economic
  crimes: arts. 204 n.º 1, 205 n.º 4, 213, 218, 219, 221, 222, 225, 226, 227, 231, 235, 256 n.º 3,
  279 n.º 3, 279-A, 295, 360 n.º 3, 372 n.º 1, 374-A n.º 6) and 101 current frames in total exceed
  the art. 47 "regra" maximum of 360 days.
* **Conflict with art. 77** (`current_fine_le_1440`, `current_fine_over900_breaks_77`,
  `conc_empty_of_over_cap`, `conc_nonempty_iff`): the art. 77 n.º 2 concurso frame
  [heaviest penalty, min(sum, 900 days)] is non-empty iff no concrete fine exceeds 900 days. Six
  current frames allow a single fine above 900 days — natural persons: Lei 37/2011 art. 34 n.ºs 1, 3
  (up to 1 200 / 1 440 days) and DL 130/2015 art. 21 n.ºs 1–2 (1 200 days); legal persons: RGIT
  (Lei 15/2001 [anexo]) arts. 97 and 105 n.º 5 (240–1 200 days). A concurso involving any such
  fine at its upper range yields min > max under the literal art. 77 n.º 2.
* `lp90B_limits`, `rgit_coherent`, `rgit_97_105_is_doubled_90B`: art. 90-B n.º 2 (1 month ↦ 10
  fine days) maps the art. 41 general minimum exactly onto the art. 47 general minimum and 25 years
  onto 3 000 days (30 M€ at most, `lp_max_amount`); the RGIT legal-person limits (20–1 920 days,
  and 240–1 200 days for 1–5 years) are exactly the RGIT art. 12 n.º 3 doubling of the 90-B
  conversion. The "1 year ↔ 120 days" alternative-fine pattern below is the same 90-B ratio, and
  `ratio120_within47_iff` explains the 600-day fines: under that pattern the alternative fine stays
  within art. 47's 360 days iff the prison maximum is ≤ 3 years (5 years ↦ 600 days).
* `current_ordered`, `current_att_coherent`, `current_rein_coherent`: every current frame has
  min ≤ max, keeps a non-empty frame under art. 73 attenuation, and under art. 76 recidivism.
* `cp_presc_hist`: the CP frames fall in the art. 118 brackets 2 / 5 / 10 / 15 years as
  25 / 205 / 184 / 29 (frame maximum only; the art. 118 n.º 1 a) ii) catalogue of 15-year crimes is not
  applied). `cp_attempt_count`: attempt is punishable by default for 217 of 436 CP frames with prison. `cp_minOver5y`: 10 CP frames have minimum > 5 years (no suspension unless
  specially attenuated — which by `att_lo_le_5y` always restores it).
* `d73_divergent_count`: the two readings of art. 73 n.º 1 d) give different results for 64 current
  frames, 4 of them in the CP (arts. 143 n.º 2, 145 n.º 1 a), 146 b), 215 n.º 3 — all with a 4-year
  maximum).
* `ratio120_counts`, `ratio120_cp_deviations`: of 564 current "prisão até X ou multa até Y" frames,
  440 follow the "1 year ↔ 120 fine days" correspondence; 27 CP frames deviate (e.g. arts. 180,
  185, 187: 6 months ↔ 240 days; art. 369 n.º 1: 2 years ↔ 120 days).

## (3) Deliberately left out / caveats
* Frame *modifiers* ("agravada de um terço nos seus limites", "elevados ao dobro", "a pena que ao
  caso caberia") are not extracted: only literal numeric frames. Frames stated in money (escudos /
  euros) are recorded as `.money` and not checked against art. 47.
* The DB `revoked` flag is not reliable for historical acts: the 1982 Código Penal (DL 400/1982),
  the 2007 republication (Lei 59/2007 [anexo]), authorisation / amending laws and pre-1983 acts are
  all flagged in force. Every frame carries a `src` class (`cp`, `cpCopy`, `amend`, `legacy`,
  `other`); "current" = `cp` ∪ `other`. Classification is heuristic (see generator). Resolutions
  (regional-assembly "Resolução" carrying a draft law, RCM, RAR) cannot enact crimes and are put in
  `amend` (quoted wording).
* RGIT art. 105 n.º 5 ("prisão de um a cinco anos e de multa de 240 a 1200 dias para as pessoas
  colectivas") is extracted as one cumulative frame (`conj = .cum`); in the text the prison applies
  to natural persons and the fine to legal persons. Only the fine limits are used in the findings.
* Extraction quality (manual check; audit 2026-12: 40 further random current frames / stand-alone fines
  all matched their DB text; the unaccented "prisão ate" of CP art. 338 n.º 2 and Lei 15-A/1998 art. 222,
  previously read as fine-only, is now matched): a random sample of 50 current frames (seed 2026) had 50/50
  prison frames correct and 2 fine components mis-typed ("multa não inferior a N dias", since
  fixed); a sample of 40 earlier had 1 false positive (a reference "condenem … em pena de prisão
  até 1 ano", since filtered). Article-level recall on CP Livro II: 207 of 208 articles mentioning
  prison with a year/month duration yield a frame (the miss, art. 274-A, is not a frame). Frames in
  republished / consolidated copies of the same law (e.g. Lei 7/2008 and DL 221/2015 art. 30) are
  counted once per act, so counts are per textual occurrence, not per distinct crime.
* Arts. 43–46, 50, 58 substitution regimes are modelled only through their thresholds; the
  material conditions (prevention needs, consent) are not.
-/

namespace Law.Penal.Frames

/-! ## Units -/

/-- One month in days (convention). -/
def month : Nat := 30
/-- One year in days (convention: 12 months of 30 days). -/
def year : Nat := 360

/-! ## Art. 41 — prison limits -/

/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15)
"A pena de prisão tem, em regra, a duração mínima de 1 mês e a duração máxima de 20 anos." -/
def prisonMin : Nat := 1 * month
/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15) -/
def prisonMaxRegra : Nat := 20 * year
/-- Source: DL 48/1995 [corpo] art. 41 n.ºs 2–3 (vigor 2007-09-15)
"O limite máximo da pena de prisão é de 25 anos nos casos previstos na lei." /
"Em caso algum pode ser excedido o limite máximo referido no número anterior." -/
def prisonMaxAbs : Nat := 25 * year

/-- Effective minimum of a frame: a frame "até X" (stored `lo = 0`) has the general minimum. -/
def effLo (lo : Nat) : Nat := if lo = 0 then prisonMin else lo

/-! ## Art. 47 — fine -/

/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15)
"sendo, em regra, o limite mínimo de 10 dias e o máximo de 360." -/
def fineMin : Nat := 10
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15) -/
def fineMax : Nat := 360
/-- Source: DL 48/1995 [corpo] art. 47 n.º 2 (vigor 2007-09-15)
"Cada dia de multa corresponde a uma quantia entre (euro) 5 e (euro) 500" (in cents). -/
def dailyMin : Nat := 500
/-- Source: DL 48/1995 [corpo] art. 47 n.º 2 (vigor 2007-09-15) -/
def dailyMax : Nat := 50000
/-- Fine amount in cents. -/
def fineAmount (days daily : Nat) : Nat := days * daily
/-- Source: DL 48/1995 [corpo] art. 47 n.º 3 (vigor 2007-09-15): deferral ≤ 1 year, last
instalment ≤ 2 years after the judgment becomes final. -/
def payDeferMax : Nat := 1 * year
/-- Source: DL 48/1995 [corpo] art. 47 n.º 3 (vigor 2007-09-15) -/
def payInstalMax : Nat := 2 * year

/-- A fine admissible under art. 47 n.ºs 1–2 "em regra". -/
def fineOk (days daily : Nat) : Prop :=
  fineMin ≤ days ∧ days ≤ fineMax ∧ dailyMin ≤ daily ∧ daily ≤ dailyMax

theorem fineAmount_range (d e : Nat) (h : fineOk d e) :
    5000 ≤ fineAmount d e ∧ fineAmount d e ≤ 18000000 := by
  unfold fineOk fineMin fineMax dailyMin dailyMax at h
  unfold fineAmount
  obtain ⟨h1, h2, h3, h4⟩ := h
  constructor
  · exact Nat.mul_le_mul h1 h3
  · exact Nat.mul_le_mul h2 h4

theorem fineAmount_mono (d d' e e' : Nat) (hd : d ≤ d') (he : e ≤ e') :
    fineAmount d e ≤ fineAmount d' e' := Nat.mul_le_mul hd he

/-! ## Substitution / suspension thresholds (arts. 43, 45, 46, 50, 58, 59, 60) -/

/-- Source: DL 48/1995 [corpo] art. 45 n.º 1 (vigor 2017-11-21) "pena de prisão aplicada em medida
não superior a um ano é substituída por pena de multa". -/
def subst45 : Nat := 1 * year
/-- Source: DL 48/1995 [corpo] art. 43 n.º 1 a) (vigor 2017-11-21) "não superior a dois anos". -/
def home43 : Nat := 2 * year
/-- Source: DL 48/1995 [corpo] art. 46 n.º 1 (vigor 2022-03-21) "não superior a 3 anos". -/
def prohib46 : Nat := 3 * year
/-- Source: DL 48/1995 [corpo] art. 50 n.º 1 (vigor 2017-11-21) "não superior a cinco anos". -/
def susp50 : Nat := 5 * year
/-- Source: DL 48/1995 [corpo] art. 50 n.º 5 (vigor 2017-11-21) "entre um e cinco anos". -/
def suspPeriodOk (p : Nat) : Prop := 1 * year ≤ p ∧ p ≤ 5 * year
/-- Source: DL 48/1995 [corpo] art. 58 n.º 1 (vigor 2017-11-21) "não superior a dois anos". -/
def tfc58 : Nat := 2 * year
/-- Source: DL 48/1995 [corpo] art. 58 n.º 3 (vigor 2017-11-21) "cada dia de prisão … é substituído
por uma hora de trabalho, no máximo de 480 horas". -/
def tfcHours (days : Nat) : Nat := min days 480
/-- Source: DL 48/1995 [corpo] art. 60 n.º 1 (vigor 2007-09-15) "multa em medida não superior a
240 dias". -/
def admoest60 : Nat := 240

/-- Which substitution regimes are available for a concrete prison term `d` (thresholds only). -/
structure Regimes where
  fine45 : Bool
  home43 : Bool
  tfc58 : Bool
  prohib46 : Bool
  susp50 : Bool
  deriving DecidableEq, Repr

def regimes (d : Nat) : Regimes :=
  ⟨d ≤ subst45, d ≤ home43, d ≤ tfc58, d ≤ prohib46, d ≤ susp50⟩

/-- The thresholds are nested: any regime available at `d` stays available at every `d' ≤ d`, and
availability is ordered fine45 ⇒ home43 = tfc58 ⇒ prohib46 ⇒ susp50. -/
theorem regimes_nested (d : Nat) :
    ((regimes d).fine45 → (regimes d).home43) ∧ ((regimes d).home43 = (regimes d).tfc58) ∧
    ((regimes d).tfc58 → (regimes d).prohib46) ∧ ((regimes d).prohib46 → (regimes d).susp50) := by
  simp [regimes, subst45, home43, tfc58, prohib46, susp50, year]
  omega

theorem tfc_plateau (d : Nat) (h1 : 480 ≤ d) (_h2 : d ≤ tfc58) : tfcHours d = 480 := by
  unfold tfcHours; omega

/-- Art. 58 n.º 3: two different prison terms both eligible under n.º 1 give the same hours. -/
theorem tfc_not_injective : ∃ d d', d < d' ∧ d' ≤ tfc58 ∧ tfcHours d = tfcHours d' :=
  ⟨480, 720, by decide, by decide, by decide⟩

/-- Below 480 days the conversion is exact and strictly monotone. -/
theorem tfc_exact (d : Nat) (h : d ≤ 480) : tfcHours d = d := by unfold tfcHours; omega

/-- Source: DL 48/1995 [corpo] art. 59 n.º 5 (vigor 2017-11-21): extinction possible for a penalty
"não inferior a setenta e duas horas, uma vez cumpridos dois terços". Hours served needed (×3). -/
def tfcExtinctAfter3 (h : Nat) : Nat := 2 * h

/-- With the 480-hour cap, at most 320 hours ever need to be served before art. 59 n.º 5
extinction; the 72-hour floor corresponds to 72 days of prison. -/
theorem tfc_extinct_bound (d : Nat) : tfcExtinctAfter3 (tfcHours d) ≤ 3 * 320 := by
  unfold tfcExtinctAfter3 tfcHours; omega

/-! ## Art. 49 — subsidiary prison -/

/-- Source: DL 48/1995 [corpo] art. 49 n.º 1 (vigor 1995-10-01) "é cumprida prisão subsidiária pelo
tempo correspondente reduzido a dois terços … não se aplicando … o limite mínimo dos dias de prisão
constante do n.º 1 do artigo 41.º". Exact value ×3 (days). -/
def sub49x3 (fineDays : Nat) : Nat := 2 * fineDays

/-- The disapplication of the art. 41 minimum is needed exactly for fines below 45 days. -/
theorem sub49_ge_min41_iff (f : Nat) : 3 * prisonMin ≤ sub49x3 f ↔ 45 ≤ f := by
  unfold sub49x3 prisonMin month; omega

/-- Maximal subsidiary prison: 240 days ("regra" fine), 400 (600-day fine), 600 (900-day concurso). -/
theorem sub49_max : sub49x3 fineMax = 3 * 240 ∧ sub49x3 600 = 3 * 400 ∧ sub49x3 900 = 3 * 600 := by
  decide

/-- Every subsidiary prison from a "regra" fine is below the art. 45 one-year threshold. -/
theorem sub49_regra_lt_1y (f : Nat) (h : f ≤ fineMax) : sub49x3 f < 3 * subst45 := by
  unfold sub49x3 fineMax subst45 year at *; omega

/-! ## Art. 80 n.º 2 — discount of detention on a fine -/

/-- Source: DL 48/1995 [corpo] art. 80 n.º 2 (vigor 2007-09-15) "à razão de 1 dia de privação da
liberdade por, pelo menos, 1 dia de multa". Remaining fine days for ratio `r ≥ 1`. -/
def fineAfterDiscount (fineDays detained r : Nat) : Nat := fineDays - detained * r

theorem discount_at_least_one_for_one (f det r : Nat) (hr : 1 ≤ r) :
    fineAfterDiscount f det r ≤ f - det := by
  unfold fineAfterDiscount
  have : det ≤ det * r := by
    calc det = det * 1 := (Nat.mul_one det).symm
      _ ≤ det * r := Nat.mul_le_mul_left det hr
  omega

/-! ## Arts. 72–73 — special attenuation (all limits ×15, exact) -/

/-- Source: DL 48/1995 [corpo] art. 73 n.º 1 a) (vigor 2017-11-21)
"O limite máximo da pena de prisão é reduzido de um terço" — value ×15. -/
def attHi15 (hi : Nat) : Nat := 10 * hi

/-- Source: DL 48/1995 [corpo] art. 73 n.º 1 b) (vigor 2017-11-21)
"O limite mínimo da pena de prisão é reduzido a um quinto se for igual ou superior a 3 anos e ao
mínimo legal se for inferior" — value ×15. -/
def attLo15 (lo : Nat) : Nat := if 3 * year ≤ effLo lo then 3 * effLo lo else 15 * prisonMin

/-- Source: DL 48/1995 [corpo] art. 73 n.º 1 c) (vigor 2017-11-21)
"O limite máximo da pena de multa é reduzido de um terço e o limite mínimo reduzido ao mínimo
legal" — fine max ×3, min = 10 days. -/
def fineAttHi3 (fhi : Nat) : Nat := 2 * fhi

theorem att_hi_lt (hi : Nat) (h : 0 < hi) : attHi15 hi < 15 * hi := by unfold attHi15; omega
theorem att_lo_le (lo : Nat) (h : prisonMin ≤ effLo lo) : attLo15 lo ≤ 15 * effLo lo := by
  by_cases h0 : lo = 0 <;> simp [attLo15, effLo, h0, prisonMin, month, year] at * <;>
    (repeat' split) <;> omega

/-- "reduzido … ao mínimo legal" *raises* a statutory minimum below one month (only legacy frames
such as "prisão de 10 a 40 dias" have one). -/
theorem att_lo_raises_sub_month (lo : Nat) (h0 : 0 < lo) (h : lo < prisonMin) :
    15 * effLo lo < attLo15 lo := by
  have h0' : lo ≠ 0 := by omega
  simp [attLo15, effLo, h0', prisonMin, month, year] at *
  (repeat' split) <;> omega
theorem att_lo_ge_min (lo : Nat) : 15 * prisonMin ≤ attLo15 lo := by
  unfold attLo15 effLo prisonMin month year; (repeat' split) <;> omega

/-- Attenuation yields a non-empty frame within the art. 41 minimum iff max ≥ 45 days. -/
theorem att_coherent_iff (lo hi : Nat) (hle : effLo lo ≤ hi) :
    (attLo15 lo ≤ attHi15 hi ∧ 15 * prisonMin ≤ attHi15 hi) ↔ 45 ≤ hi := by
  by_cases h0 : lo = 0 <;> simp [attLo15, attHi15, effLo, h0, prisonMin, month, year] at * <;>
    (repeat' split) <;> omega

theorem att_hi_mono (a b : Nat) (h : a ≤ b) : attHi15 a ≤ attHi15 b := by unfold attHi15; omega

theorem attLo_mono (a b : Nat) (ha : 0 < a) (h : a ≤ b) : attLo15 a ≤ attLo15 b := by
  unfold attLo15 effLo prisonMin month year; (repeat' split) <;> omega

/-- The cliff of art. 73 b) at 3 years: one more day of original minimum moves the attenuated
minimum from 30 days to 216 days. -/
theorem att_lo_cliff : attLo15 (3 * year - 1) = 15 * 30 ∧ attLo15 (3 * year) = 15 * 216 := by decide

/-- An attenuated maximum never exceeds 20 years (the 25-year exception becomes irrelevant). -/
theorem att_hi_le_20y (hi : Nat) (h : hi ≤ prisonMaxAbs) : attHi15 hi ≤ 15 * prisonMaxRegra := by
  unfold attHi15 prisonMaxAbs prisonMaxRegra year at *; omega

/-- After special attenuation the minimum is ≤ 5 years for every frame within art. 41 n.º 3:
suspension of art. 50 becomes reachable; tight at a 25-year minimum. -/
theorem att_lo_le_5y (lo : Nat) (h : lo ≤ prisonMaxAbs) : attLo15 lo ≤ 15 * susp50 := by
  unfold attLo15 effLo prisonMaxAbs susp50 prisonMin month year at *
  (repeat' split) <;> omega

theorem att_lo_5y_tight : attLo15 prisonMaxAbs = 15 * susp50 := by decide

/-- Art. 73 c) on fines: non-empty iff the fine max is ≥ 15 days. -/
theorem fineAtt_coherent_iff (fhi : Nat) : 3 * fineMin ≤ fineAttHi3 fhi ↔ 15 ≤ fhi := by
  unfold fineAttHi3 fineMin; omega

/-- Art. 73 n.º 1 d), reading O: the *original* maximum is ≤ 3 years.
Source: DL 48/1995 [corpo] art. 73 n.º 1 d) (vigor 2017-11-21) "Se o limite máximo da pena de prisão
não for superior a 3 anos pode a mesma ser substituída por multa, dentro dos limites gerais." -/
def d73Orig (hi : Nat) : Prop := hi ≤ 3 * year
/-- Reading A: the maximum *already reduced by a)* is ≤ 3 years. -/
def d73Att (hi : Nat) : Prop := attHi15 hi ≤ 15 * (3 * year)

theorem d73_readings (hi : Nat) : d73Orig hi → d73Att hi := by
  unfold d73Orig d73Att attHi15 year; omega

theorem d73_diverge_iff (hi : Nat) : (d73Att hi ∧ ¬ d73Orig hi) ↔ (1080 < hi ∧ hi ≤ 1620) := by
  unfold d73Orig d73Att attHi15 year; omega

/-! ## Art. 23 — attempt -/

/-- Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01) "a tentativa só é punível se ao
crime consumado respectivo corresponder pena superior a 3 anos de prisão". -/
def attemptPunishable (hi : Nat) : Prop := 3 * year < hi

/-- Source: DL 48/1995 [corpo] art. 23 n.º 2: the attempt frame is the specially attenuated one. -/
theorem attempt_max_gt_2y (hi : Nat) (h : attemptPunishable hi) : 15 * (2 * year) < attHi15 hi := by
  unfold attemptPunishable attHi15 year at *; omega

/-! ## Arts. 75–76 — recidivism (minimum ×3) -/

/-- Source: DL 48/1995 [corpo] art. 76 n.º 1 (vigor 1900-01-01) "o limite mínimo da pena aplicável
ao crime é elevado de um terço e o limite máximo permanece inalterado. A agravação não pode exceder a
medida da pena mais grave aplicada nas condenações anteriores." `prev` = heaviest previous penalty
(days); value ×3. -/
def reinLo3 (lo prev : Nat) : Nat := 3 * effLo lo + min (effLo lo) (3 * prev)

/-- Source: DL 48/1995 [corpo] art. 75 n.º 1 (vigor 1900-01-01): previous and present prison
"superior a 6 meses". -/
def reinPrereq (prev : Nat) : Prop := 6 * month < prev

/-- The art. 76 cap is inert whenever the frame minimum is ≤ 18 months. -/
theorem rein_cap_inert (lo prev : Nat) (hp : reinPrereq prev) (hlo : effLo lo ≤ 18 * month) :
    reinLo3 lo prev = 4 * effLo lo := by
  unfold reinLo3 reinPrereq month at *; omega

/-- The cap can bite for higher minima (e.g. min 2 years, previous penalty 7 months). -/
theorem rein_cap_bites : reinLo3 (2 * year) (7 * month) < 4 * effLo (2 * year) := by decide

theorem rein_coherent_iff (lo hi prev : Nat) (hp : reinPrereq prev) (hlo : effLo lo ≤ 18 * month) :
    reinLo3 lo prev ≤ 3 * hi ↔ 4 * effLo lo ≤ 3 * hi := by
  rw [rein_cap_inert lo prev hp hlo]

/-- With the cap, the art. 76 frame stays non-empty whenever minimum + heaviest previous penalty
≤ maximum (the cap rescues frames with 4·min > 3·max for light enough previous penalties). -/
theorem rein_capped_nonempty (lo hi prev : Nat) (h : effLo lo + prev ≤ hi) :
    reinLo3 lo prev ≤ 3 * hi := by
  unfold reinLo3; omega

/-- E.g. the DL 141/1977 frame of 24–28 years with a previous penalty of 4 years. -/
example : reinLo3 (24 * year) (4 * year) ≤ 3 * (28 * year) ∧
    ¬ (4 * effLo (24 * year) ≤ 3 * (28 * year)) := by decide

/-- In general (any `prev`), the recidivism minimum is ≤ 4/3 of the original, and ≥ original. -/
theorem rein_bounds (lo prev : Nat) :
    3 * effLo lo ≤ reinLo3 lo prev ∧ reinLo3 lo prev ≤ 4 * effLo lo := by
  unfold reinLo3; omega

/-! ## Art. 77 — concurso -/

/-- Source: DL 48/1995 [corpo] art. 77 n.º 2 (vigor 1900-01-01) "como limite mínimo a mais elevada
das penas concretamente aplicadas". -/
def concLo : List Nat → Nat
  | [] => 0
  | p :: ps => max p (concLo ps)

/-- Source: DL 48/1995 [corpo] art. 77 n.º 2 (vigor 1900-01-01) "limite máximo a soma das penas …
não podendo ultrapassar 25 anos tratando-se de pena de prisão e 900 dias tratando-se de pena de
multa". -/
def concHi (cap : Nat) (ps : List Nat) : Nat := min ps.sum cap

def concPrisonCap : Nat := 25 * year
def concFineCap : Nat := 900

theorem concLo_le_sum (ps : List Nat) : concLo ps ≤ ps.sum := by
  induction ps with
  | nil => simp [concLo]
  | cons p ps ih => simp [concLo, List.sum_cons]; omega

theorem concLo_le_cap (cap : Nat) (ps : List Nat) (h : ∀ p ∈ ps, p ≤ cap) : concLo ps ≤ cap := by
  induction ps with
  | nil => simp [concLo]
  | cons p ps ih =>
    simp only [concLo]
    have h1 := h p (by simp)
    have h2 := ih (fun q hq => h q (by simp [hq]))
    omega

/-- The single frame is never empty if every penalty respects the cap. -/
theorem conc_nonempty (cap : Nat) (ps : List Nat) (h : ∀ p ∈ ps, p ≤ cap) :
    concLo ps ≤ concHi cap ps := by
  unfold concHi
  have := concLo_le_sum ps
  have := concLo_le_cap cap ps h
  omega

theorem conc_hi_mono (cap p : Nat) (ps : List Nat) : concHi cap ps ≤ concHi cap (p :: ps) := by
  unfold concHi; simp [List.sum_cons]; omega

theorem conc_lo_mono (p : Nat) (ps : List Nat) : concLo ps ≤ concLo (p :: ps) :=
  Nat.le_max_right _ _

theorem conc_ge_each (cap : Nat) (ps : List Nat) (h : ∀ p ∈ ps, p ≤ cap) (q : Nat) (hq : q ∈ ps) :
    q ≤ concHi cap ps := by
  have h1 : q ≤ concLo ps := by
    induction ps with
    | nil => simp at hq
    | cons p ps ih =>
      simp only [concLo]
      rcases List.mem_cons.mp hq with rfl | hq'
      · omega
      · have := ih (fun r hr => h r (by simp [hr])) hq'; omega
  have := conc_nonempty cap ps h
  omega

/-- If one concrete penalty exceeds the cap, the art. 77 n.º 2 frame is *empty* (its minimum, the
heaviest penalty, exceeds its maximum, the capped sum). -/
theorem conc_empty_of_over_cap (cap : Nat) (ps : List Nat) (q : Nat) (hq : q ∈ ps) (h : cap < q) :
    concHi cap ps < concLo ps := by
  have h1 : q ≤ concLo ps := by
    induction ps with
    | nil => simp at hq
    | cons p ps ih =>
      simp only [concLo]
      rcases List.mem_cons.mp hq with rfl | hq'
      · omega
      · have := ih hq'; omega
  unfold concHi; omega

/-- Conversely the frame is non-empty iff no penalty exceeds the cap. -/
theorem conc_nonempty_iff (cap : Nat) (ps : List Nat) :
    concLo ps ≤ concHi cap ps ↔ ∀ p ∈ ps, p ≤ cap := by
  constructor
  · intro h p hp
    by_cases hc : p ≤ cap
    · exact hc
    · have := conc_empty_of_over_cap cap ps p hp (by omega); omega
  · exact conc_nonempty cap ps

/-- A concurso fine may exceed the art. 47 regra (e.g. three 360-day fines → up to 900 days,
450 000 € at the maximum daily rate). -/
theorem conc_fine_can_exceed_47 :
    concHi concFineCap [360, 360, 360] = 900 ∧ fineMax < 900 ∧
    fineAmount (concHi concFineCap [360, 360, 360]) dailyMax = 45000000 := by decide

/-! ## Art. 90-B — fines for legal persons -/

/-- Source: DL 48/1995 [corpo] art. 90-B n.º 2 (vigor 2022-03-21) "Um mês de prisão corresponde,
para as pessoas colectivas e entidades equiparadas, a 10 dias de multa." Legal-person fine days ×3
for a prison duration `d` in days (30 days ↦ 10 fine days). -/
def lp90Bx3 (d : Nat) : Nat := d
/-- Source: DL 48/1995 [corpo] art. 90-B n.º 5 (vigor 2022-03-21) "entre (euro) 100 e (euro)
10 000" per day, in cents. -/
def lpDailyMin : Nat := 10000
/-- Source: DL 48/1995 [corpo] art. 90-B n.º 5 (vigor 2022-03-21) -/
def lpDailyMax : Nat := 1000000

/-- The art. 90-B conversion maps the art. 41 general limits onto 10 / 2 400 / 3 000 fine days: the
general prison minimum lands *exactly* on the art. 47 general fine minimum. -/
theorem lp90B_limits : lp90Bx3 prisonMin = 3 * fineMin ∧ lp90Bx3 prisonMaxRegra = 3 * 2400 ∧
    lp90Bx3 prisonMaxAbs = 3 * 3000 := by decide

/-- Largest legal-person fine under the CP: 3 000 days × 10 000 € = 30 000 000 €. -/
theorem lp_max_amount : fineAmount 3000 lpDailyMax = 3000000000 := by decide

/-- The 90-B conversion is monotone and maps a non-empty prison frame to a non-empty fine frame. -/
theorem lp90B_mono (a b : Nat) (h : a ≤ b) : lp90Bx3 a ≤ lp90Bx3 b := by unfold lp90Bx3; omega

/-- Source: Lei 15/2001 [anexo] art. 12 n.ºs 1–3 (vigor 1900-01-01) (RGIT): individuals "prisão até
oito anos ou a multa de 10 até 600 dias"; legal persons "multa de 20 até 1920 dias"; fine limits
"elevados para o dobro" for legal persons. -/
def rgitLpFine (fineDays : Nat) : Nat := 2 * fineDays

/-- RGIT art. 12 n.º 2 is the doubling of n.º 1 (20 = 2·10) and coincides with the doubled CP 90-B
conversion of the RGIT prison maximum of 8 years (1 920 = 2 · 960). -/
theorem rgit_coherent : rgitLpFine 10 = 20 ∧ 3 * rgitLpFine 960 = 2 * lp90Bx3 (8 * year) ∧
    rgitLpFine 960 = 1920 := by decide

/-- Source: Lei 15/2001 [anexo] arts. 97 (vigor 2021-02-27) and 105 n.º 5 (vigor 2009-01-01):
"prisão de um a cinco anos … multa de 240 a 1200 dias para as pessoas colectivas" — exactly the
RGIT doubling of the CP 90-B conversion of 1–5 years (120–600 days). -/
theorem rgit_97_105_is_doubled_90B :
    3 * 240 = 2 * lp90Bx3 (1 * year) ∧ 3 * 1200 = 2 * lp90Bx3 (5 * year) := by decide

/-! ## Arts. 118, 121, 122 — prescription -/

/-- Source: DL 48/1995 [corpo] art. 118 n.º 1 a) i), b), c), d) (vigor 2024-02-14). Prescription of
criminal proceedings in years as a function of the frame maximum `hi` (days); for an alternative
prison/fine frame only the prison counts (n.º 4); fine-only crimes fall in d). The catalogue of
a) ii)–viii) (specific crimes with 15 years) is not modelled here. -/
def presc118 (hi : Nat) : Nat :=
  if 10 * year < hi then 15
  else if 5 * year ≤ hi then 10
  else if 1 * year ≤ hi then 5
  else 2

theorem presc118_partition (hi : Nat) :
    (10 * year < hi ∧ presc118 hi = 15) ∨ (5 * year ≤ hi ∧ hi ≤ 10 * year ∧ presc118 hi = 10) ∨
    (1 * year ≤ hi ∧ hi < 5 * year ∧ presc118 hi = 5) ∨ (hi < 1 * year ∧ presc118 hi = 2) := by
  unfold presc118 year; (repeat' split) <;> omega

theorem presc118_mono (a b : Nat) (h : a ≤ b) : presc118 a ≤ presc118 b := by
  unfold presc118 year; split <;> (repeat' split) <;> omega

/-- Source: DL 48/1995 [corpo] art. 121 n.º 3 (vigor 2007-09-15) "o prazo normal de prescrição
acrescido de metade. Quando, por força de disposição especial, o prazo de prescrição for inferior a
dois anos o limite máximo da prescrição corresponde ao dobro desse prazo." Period and result in
months; result ×2 (half-months). -/
def limit121x2 (pMonths : Nat) : Nat := if pMonths < 24 then 4 * pMonths else 3 * pMonths

theorem limit121_nonmono : limit121x2 23 > limit121x2 24 := by decide

/-- Every special period strictly between 18 and 24 months has a longer absolute limit than the
ordinary 2-year period. -/
theorem limit121_inversion (p : Nat) (h1 : 18 < p) (h2 : p < 24) : limit121x2 24 < limit121x2 p := by
  unfold limit121x2; split <;> omega

/-- The doubling clause never applies to an art. 118 period (all ≥ 2 years). -/
theorem limit121_double_inert (hi : Nat) : limit121x2 (12 * presc118 hi) = 3 * (12 * presc118 hi) := by
  unfold limit121x2 presc118 year; (repeat' split) <;> omega

/-- Source: DL 48/1995 [corpo] art. 122 n.º 1 (vigor 2007-09-15): prescription of penalties
(years) as a function of the concrete prison term `d` (days). -/
def presc122 (d : Nat) : Nat :=
  if 10 * year < d then 20
  else if 5 * year ≤ d then 15
  else if 2 * year ≤ d then 10
  else 4

theorem presc122_mono (a b : Nat) (h : a ≤ b) : presc122 a ≤ presc122 b := by
  unfold presc122 year; split <;> (repeat' split) <;> omega

/-- A penalty prescribes no sooner than proceedings for a crime whose maximum equals it — *except*
for penalties in [1 year, 2 years): 4 years (art. 122 d) against 5 years (art. 118 c). -/
theorem presc122_lt_118_iff (d : Nat) : presc122 d < presc118 d ↔ (360 ≤ d ∧ d < 720) := by
  unfold presc118 presc122 year; split <;> (repeat' split) <;> omega

/-! ## Corpus frames -/

/-- Source class of an extracted frame (heuristic, see `tools/gen_penal_frames.py`). -/
inductive Src
  | cp      -- DL 48/1995, Código Penal path
  | cpCopy  -- other copies of the CP text (DL 400/1982, Lei 59/2007 [anexo])
  | amend   -- amending / authorisation laws quoting new wording; resolutions (draft laws, RCM)
  | legacy  -- acts ≤ 1982, "prisão maior", escudo fines
  | other   -- extravagant criminal law in force
  deriving DecidableEq, Repr

/-- How the fine attaches to the prison frame. -/
inductive Conj
  | none | alt | cum | cumOpt
  deriving DecidableEq, Repr

/-- Kind of fine: none, in days (`fmin`/`fmax`; `fmin = 0` = "até"), unspecified (general limits of
art. 47), or a money amount. -/
inductive FineK
  | none | days | general | money
  deriving DecidableEq, Repr

structure Frame where
  id : Nat
  act : String
  ctx : String
  art : String
  num : String
  al : String
  vigor : String
  src : Src
  pmin : Nat   -- days; 0 = "até" (general minimum)
  pmax : Nat   -- days; 0 = no prison
  maior : Bool
  conj : Conj
  fk : FineK
  fmin : Nat
  fmax : Nat
  deriving Repr

namespace Frame

def current (f : Frame) : Bool := f.src == .cp || f.src == .other
def hasPrison (f : Frame) : Bool := f.pmax != 0
def ordered (f : Frame) : Bool :=
  (f.pmax == 0 || f.pmin ≤ f.pmax) && (f.fk != .days || f.fmin ≤ f.fmax)
def within41regra (f : Frame) : Bool :=
  f.pmax == 0 || (prisonMin ≤ effLo f.pmin && f.pmax ≤ prisonMaxRegra)
def within41abs (f : Frame) : Bool := f.pmax ≤ prisonMaxAbs
def within47 (f : Frame) : Bool :=
  f.fk != .days || ((f.fmin == 0 || fineMin ≤ f.fmin) && f.fmax ≤ fineMax)
def attCoherent (f : Frame) : Bool :=
  f.pmax == 0 || (attLo15 f.pmin ≤ attHi15 f.pmax && 15 * prisonMin ≤ attHi15 f.pmax)
def reinCoherent (f : Frame) : Bool := f.pmax == 0 || 4 * effLo f.pmin ≤ 3 * f.pmax
def presc (f : Frame) : Nat := if f.pmax == 0 then 2 else presc118 f.pmax
def d73Diverge (f : Frame) : Bool := 1080 < f.pmax && f.pmax ≤ 1620
def minOver5y (f : Frame) : Bool := f.pmax != 0 && susp50 < effLo f.pmin
/-- Alternative "prisão até X ou multa até Y" frame. -/
def altUpto (f : Frame) : Bool := f.conj == .alt && f.fk == .days && f.pmin == 0 && f.fmin == 0
/-- The 1 year ↔ 120 fine-days correspondence (`pmax` days ↔ `pmax / 3` fine days): the alternative
fine equals the art. 90-B n.º 2 legal-person conversion of the prison maximum. -/
def ratio120 (f : Frame) : Bool := f.altUpto && 3 * f.fmax == lp90Bx3 f.pmax

/-- Every corpus check is an instance of a general rule: a frame passing `attCoherent` has a
non-empty attenuated frame within the art. 41 minimum. -/
theorem attCoherent_spec (f : Frame) (h : f.attCoherent = true) (hp : f.pmax ≠ 0) :
    attLo15 f.pmin ≤ attHi15 f.pmax ∧ 15 * prisonMin ≤ attHi15 f.pmax := by
  simp [attCoherent, hp] at h; exact ⟨h.1, h.2⟩

theorem attCoherent_of (f : Frame) (h1 : effLo f.pmin ≤ f.pmax) (h2 : 45 ≤ f.pmax) :
    f.attCoherent = true := by
  have := (att_coherent_iff f.pmin f.pmax h1).2 h2
  simp [attCoherent, this.1, this.2]

theorem reinCoherent_of (f : Frame) (h : 4 * effLo f.pmin ≤ 3 * f.pmax) : f.reinCoherent = true := by
  simp [reinCoherent, h]

/-- A frame within art. 41 n.º 3 keeps its attenuated maximum within the art. 41 n.º 1 regra. -/
theorem within41abs_att (f : Frame) (h : f.within41abs = true) : attHi15 f.pmax ≤ 15 * prisonMaxRegra := by
  simp [within41abs] at h; exact att_hi_le_20y _ h

/-- Every frame passing `ratio120` has its alternative fine within the art. 47 regra iff its prison
maximum is ≤ 3 years. -/
theorem ratio120_within47_iff (f : Frame) (h : f.ratio120 = true) :
    f.fmax ≤ fineMax ↔ f.pmax ≤ 3 * year := by
  simp [ratio120, lp90Bx3] at h
  unfold fineMax year; omega

end Frame

-- BEGIN GENERATED
/-! ### Generated data (tools/gen_penal_frames.py) — do not edit by hand.

Extraction statistics: class_references_excluded = 21, exact_duplicates_dropped = 322, fine_match = 127, frames = 3825, keyed = 4208, legislative = 4168, list_item_match = 18, prison_match = 4122, raw = 4267 -/

def frames0 : List Frame := [
  ⟨0, "DL 31095/1940", "anexo2", "460", "", "", "1900-01-01", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1, "DL 254/1976", "corpo", "6", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2, "DL 254/1976", "corpo", "6", "", "", "1900-01-01", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨3, "DL 319-A/1976", "decreto", "118", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨4, "DL 319-A/1976", "decreto", "119", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨5, "DL 319-A/1976", "decreto", "119", "", "", "1900-01-01", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨6, "DL 319-A/1976", "decreto", "120", "", "", "1900-01-01", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨7, "DL 319-A/1976", "decreto", "121", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨8, "DL 319-A/1976", "decreto", "124", "", "", "1900-01-01", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨9, "DL 319-A/1976", "decreto", "125", "", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨10, "DL 319-A/1976", "decreto", "126", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨11, "DL 319-A/1976", "decreto", "127", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨12, "DL 319-A/1976", "decreto", "128", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨13, "DL 319-A/1976", "decreto", "129", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨14, "DL 319-A/1976", "decreto", "130", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨15, "DL 319-A/1976", "decreto", "131", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨16, "DL 319-A/1976", "decreto", "132", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨17, "DL 319-A/1976", "decreto", "133", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨18, "DL 319-A/1976", "decreto", "134", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨19, "DL 319-A/1976", "decreto", "135", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨20, "DL 319-A/1976", "decreto", "136", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨21, "DL 319-A/1976", "decreto", "137", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨22, "DL 319-A/1976", "decreto", "138", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨23, "DL 319-A/1976", "decreto", "139", "", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨24, "DL 319-A/1976", "decreto", "140", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨25, "DL 319-A/1976", "decreto", "141", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨26, "DL 319-A/1976", "decreto", "142", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨27, "DL 319-A/1976", "decreto", "143", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨28, "DL 319-A/1976", "decreto", "144", "", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨29, "DL 319-A/1976", "decreto", "145", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨30, "DL 319-A/1976", "decreto", "146", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨31, "DL 319-A/1976", "decreto", "147", "", "", "1900-01-01", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨32, "DL 319-A/1976", "decreto", "147", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨33, "DL 319-A/1976", "decreto", "148", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨34, "DL 319-A/1976", "decreto", "149", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨35, "DL 319-A/1976", "decreto", "150", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨36, "DL 319-A/1976", "decreto", "150", "", "", "1900-01-01", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨37, "DL 319-A/1976", "decreto", "151", "", "", "1900-01-01", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨38, "DL 319-A/1976", "decreto", "153", "", "", "1900-01-01", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨39, "DL 267/1980", "decreto", "130", "", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨40, "DL 267/1980", "decreto", "131", "", "", "2006-09-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨41, "DL 267/1980", "decreto", "132", "", "", "2006-09-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨42, "DL 267/1980", "decreto", "137", "", "", "2006-09-01", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨43, "DL 267/1980", "decreto", "138", "", "", "2006-09-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨44, "DL 267/1980", "decreto", "139", "", "", "2006-09-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨45, "DL 267/1980", "decreto", "141", "1", "", "2006-09-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨46, "DL 267/1980", "decreto", "142", "", "", "2006-09-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨47, "DL 267/1980", "decreto", "143", "1", "", "2006-09-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨48, "DL 267/1980", "decreto", "143", "2", "", "2006-09-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨49, "DL 267/1980", "decreto", "144", "2", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨50, "DL 267/1980", "decreto", "144", "3", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨51, "DL 267/1980", "decreto", "145", "", "", "2006-09-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨52, "DL 267/1980", "decreto", "146", "", "", "2006-09-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨53, "DL 267/1980", "decreto", "147", "", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨54, "DL 267/1980", "decreto", "148", "", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨55, "DL 267/1980", "decreto", "149", "2", "", "2006-09-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨56, "DL 267/1980", "decreto", "150", "", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨57, "DL 267/1980", "decreto", "151", "", "", "2006-09-01", .legacy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨58, "DL 267/1980", "decreto", "152", "1", "", "2006-09-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨59, "DL 267/1980", "decreto", "154", "", "", "2006-09-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨60, "DL 267/1980", "decreto", "155", "", "", "2006-09-01", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨61, "DL 28/1984", "corpo", "Diploma", "", "", "2008-04-26", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨62, "DL 28/1984", "corpo", "22", "1", "", "1984-03-31", .other, 0, 1080, false, .cum, .general, 100, 0⟩,
  ⟨63, "DL 28/1984", "corpo", "22", "3", "", "1984-03-31", .other, 0, 360, false, .cum, .general, 50, 0⟩,
  ⟨64, "DL 28/1984", "corpo", "23", "1", "b", "1999-02-02", .other, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨65, "DL 28/1984", "corpo", "23", "2", "", "1999-02-02", .other, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨66, "DL 28/1984", "corpo", "24", "1", "a", "1900-01-01", .other, 90, 1080, false, .cum, .general, 100, 0⟩,
  ⟨67, "DL 28/1984", "corpo", "24", "1", "b", "1900-01-01", .other, 0, 720, false, .cum, .general, 100, 0⟩,
  ⟨68, "DL 28/1984", "corpo", "24", "1", "c", "1900-01-01", .other, 0, 540, false, .cum, .general, 50, 0⟩,
  ⟨69, "DL 28/1984", "corpo", "25", "1", "a", "1900-01-01", .other, 0, 360, false, .cum, .general, 100, 0⟩,
  ⟨70, "DL 28/1984", "corpo", "25", "1", "b", "1900-01-01", .other, 0, 180, false, .cum, .general, 50, 0⟩,
  ⟨71, "DL 28/1984", "corpo", "25", "2", "", "1900-01-01", .other, 0, 180, false, .cum, .general, 50, 0⟩,
  ⟨72, "DL 28/1984", "corpo", "25", "2", "", "1900-01-01", .other, 0, 90, false, .cum, .general, 30, 0⟩,
  ⟨73, "DL 28/1984", "corpo", "28", "1", "", "1900-01-01", .other, 180, 1080, false, .cum, .general, 100, 0⟩,
  ⟨74, "DL 28/1984", "corpo", "28", "3", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 40, 0⟩,
  ⟨75, "DL 28/1984", "corpo", "29", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 50, 100⟩,
  ⟨76, "DL 28/1984", "corpo", "30", "1", "", "1900-01-01", .other, 180, 1080, false, .cum, .general, 150, 0⟩,
  ⟨77, "DL 28/1984", "corpo", "30", "2", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 50, 0⟩,
  ⟨78, "DL 28/1984", "corpo", "31", "1", "", "1900-01-01", .other, 0, 720, false, .cum, .general, 100, 0⟩,
  ⟨79, "DL 28/1984", "corpo", "31", "2", "", "1900-01-01", .other, 0, 180, false, .cum, .general, 50, 0⟩,
  ⟨80, "DL 28/1984", "corpo", "32", "1", "", "1900-01-01", .other, 0, 720, false, .cum, .days, 0, 150⟩,
  ⟨81, "DL 28/1984", "corpo", "32", "2", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 30, 0⟩,
  ⟨82, "DL 28/1984", "corpo", "33", "1", "", "1900-01-01", .other, 0, 720, false, .cum, .general, 100, 0⟩,
  ⟨83, "DL 28/1984", "corpo", "33", "2", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 50, 0⟩,
  ⟨84, "DL 28/1984", "corpo", "34", "1", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 40, 0⟩,
  ⟨85, "DL 28/1984", "corpo", "35", "1", "", "1900-01-01", .other, 180, 1080, false, .cum, .general, 100, 0⟩,
  ⟨86, "DL 28/1984", "corpo", "35", "3", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 40, 0⟩,
  ⟨87, "DL 28/1984", "corpo", "36", "1", "", "1900-01-01", .other, 360, 1800, false, .cum, .days, 50, 150⟩,
  ⟨88, "DL 28/1984", "corpo", "36", "2", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨89, "DL 28/1984", "corpo", "36", "6", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨90, "DL 28/1984", "corpo", "37", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .general, 100, 0⟩,
  ⟨91, "DL 28/1984", "corpo", "37", "3", "", "1900-01-01", .other, 180, 2160, false, .cum, .days, 0, 200⟩,
  ⟨92, "DL 28/1984", "corpo", "37-A", "1", "", "2024-02-14", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨93, "DL 28/1984", "corpo", "37-A", "2", "", "2024-02-14", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨94, "DL 28/1984", "corpo", "38", "1", "", "1900-01-01", .other, 0, 1080, false, .cum, .days, 0, 150⟩,
  ⟨95, "DL 28/1984", "corpo", "40", "1", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 50, 0⟩,
  ⟨96, "DL 28/1984", "corpo", "41", "1", "", "1900-01-01", .other, 0, 360, false, .cum, .general, 50, 0⟩,
  ⟨97, "DL 28/1984", "corpo", "41-A", "1", "", "1900-01-01", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨98, "DL 28/1984", "corpo", "41-B", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨99, "DL 28/1984", "corpo", "42", "", "", "1900-01-01", .other, 0, 1080, false, .cum, .general, 0, 0⟩,
  ⟨100, "DL 63/1985", "anexo", "197", "1", "", "1991-09-08", .other, 0, 1080, false, .cum, .days, 150, 250⟩,
  ⟨101, "DL 63/1985", "anexo", "197", "2", "", "1991-09-08", .other, 0, 0, false, .none, .days, 50, 150⟩,
  ⟨102, "DL 63/1985", "anexo", "199", "2", "", "1985-09-22", .other, 0, 0, false, .none, .days, 0, 50⟩,
  ⟨103, "DL 63/1985", "anexo", "218", "1", "", "2004-09-23", .other, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨104, "DL 63/1985", "anexo", "218", "2", "", "2004-09-23", .other, 0, 0, false, .none, .days, 0, 25⟩,
  ⟨105, "DL 63/1985", "anexo", "219", "", "", "2004-09-23", .other, 0, 180, false, .alt, .days, 0, 20⟩,
  ⟨106, "DL 63/1985", "anexo", "224", "1", "", "2004-09-23", .other, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨107, "DL 63/1985", "anexo", "224", "2", "", "2004-09-23", .other, 0, 0, false, .none, .days, 0, 25⟩,
  ⟨108, "DL 262/1986", "anexo", "509", "2", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨109, "DL 262/1986", "anexo", "509", "3", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨110, "DL 262/1986", "anexo", "510", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨111, "DL 262/1986", "anexo", "510", "2", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨112, "DL 262/1986", "anexo", "511", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨113, "DL 262/1986", "anexo", "511", "2", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨114, "DL 262/1986", "anexo", "512", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨115, "DL 262/1986", "anexo", "512", "3", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨116, "DL 262/1986", "anexo", "513", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨117, "DL 262/1986", "anexo", "513", "2", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨118, "DL 262/1986", "anexo", "513", "3", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨119, "DL 262/1986", "anexo", "514", "1", "", "2022-03-21", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨120, "DL 262/1986", "anexo", "514", "2", "", "2022-03-21", .other, 0, 540, false, .alt, .general, 0, 0⟩,
  ⟨121, "DL 262/1986", "anexo", "514", "3", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨122, "DL 262/1986", "anexo", "514", "4", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨123, "DL 262/1986", "anexo", "514", "5", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨124, "DL 262/1986", "anexo", "515", "3", "", "2022-03-21", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨125, "DL 262/1986", "anexo", "515", "1", "", "2022-03-21", .other, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨126, "DL 262/1986", "anexo", "516", "1", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨127, "DL 262/1986", "anexo", "517", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨128, "DL 262/1986", "anexo", "518", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨129, "DL 262/1986", "anexo", "518", "2", "", "2022-03-21", .other, 0, 540, false, .alt, .general, 0, 0⟩,
  ⟨130, "DL 262/1986", "anexo", "518", "3", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨131, "DL 262/1986", "anexo", "519", "1", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨132, "DL 262/1986", "anexo", "519", "3", "", "2022-03-21", .other, 0, 900, false, .alt, .general, 0, 0⟩,
  ⟨133, "DL 262/1986", "anexo", "519", "4", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨134, "DL 262/1986", "anexo", "519-A", "", "", "2022-03-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨135, "DL 262/1986", "anexo", "520", "1", "", "2022-03-21", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨136, "DL 262/1986", "anexo", "520", "3", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨137, "DL 262/1986", "anexo", "521", "", "", "2022-03-21", .other, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨138, "DL 262/1986", "anexo", "522", "", "", "2022-03-21", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨139, "DL 262/1986", "anexo", "523", "", "", "2022-03-21", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨140, "DL 262/1986", "anexo", "526", "", "", "2006-06-30", .other, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨141, "DL 422/1989", "corpo", "108", "1", "", "1900-01-01", .other, 0, 720, false, .cum, .days, 0, 200⟩,
  ⟨142, "DL 422/1989", "corpo", "110", "", "", "1900-01-01", .other, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨143, "DL 422/1989", "corpo", "115", "", "", "1900-01-01", .other, 0, 720, false, .cum, .days, 0, 200⟩,
  ⟨144, "DL 294/1990", "decreto", "Diploma", "", "", "1900-01-01", .other, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨145, "DL 454/1991", "corpo", "11", "1", "", "2005-09-28", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨146, "DL 454/1991", "corpo", "11", "1", "", "2005-09-28", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨147, "DL 298/1992", "corpo", "Diploma", "", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨148, "DL 298/1992", "corpo", "200", "", "", "2009-06-20", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨149, "DL 15/1993", "decreto", "21", "1", "", "1900-01-01", .other, 1440, 4320, false, .none, .none, 0, 0⟩,
  ⟨150, "DL 15/1993", "decreto", "21", "2", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨151, "DL 15/1993", "decreto", "21", "4", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨152, "DL 15/1993", "decreto", "22", "1", "", "1900-01-01", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨153, "DL 15/1993", "decreto", "22", "2", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨154, "DL 15/1993", "decreto", "22", "3", "a", "1900-01-01", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨155, "DL 15/1993", "decreto", "22", "3", "b", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨156, "DL 15/1993", "decreto", "26", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨157, "DL 15/1993", "decreto", "26", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨158, "DL 15/1993", "decreto", "28", "1", "", "2020-09-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨159, "DL 15/1993", "decreto", "28", "2", "", "2020-09-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨160, "DL 15/1993", "decreto", "28", "4", "a", "2020-09-01", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨161, "DL 15/1993", "decreto", "28", "4", "b", "2020-09-01", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨162, "DL 15/1993", "decreto", "29", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨163, "DL 15/1993", "decreto", "29", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨164, "DL 15/1993", "decreto", "30", "1", "", "2011-01-01", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨165, "DL 15/1993", "decreto", "30", "2", "", "2011-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨166, "DL 15/1993", "decreto", "30", "3", "", "2011-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨167, "DL 15/1993", "decreto", "32", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨168, "DL 15/1993", "decreto", "40", "1", "", "2023-10-01", .other, 0, 90, false, .alt, .days, 0, 30⟩,
  ⟨169, "DL 15/1993", "decreto", "53", "4", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨170, "DL 48/1995", "corpo", "Diploma", "", "", "1995-10-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨171, "DL 48/1995", "corpo", "Diploma", "", "", "1995-10-01", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨172, "DL 48/1995", "corpo", "131", "", "", "1900-01-01", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨173, "DL 48/1995", "corpo", "132", "1", "", "2025-04-18", .cp, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨174, "DL 48/1995", "corpo", "133", "", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨175, "DL 48/1995", "corpo", "134", "1", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨176, "DL 48/1995", "corpo", "135", "1", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨177, "DL 48/1995", "corpo", "135", "2", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨178, "DL 48/1995", "corpo", "136", "", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨179, "DL 48/1995", "corpo", "137", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨180, "DL 48/1995", "corpo", "137", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨181, "DL 48/1995", "corpo", "138", "1", "", "1998-09-07", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨182, "DL 48/1995", "corpo", "138", "2", "", "1998-09-07", .cp, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨183, "DL 48/1995", "corpo", "138", "3", "a", "1998-09-07", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨184, "DL 48/1995", "corpo", "138", "3", "b", "1998-09-07", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨185, "DL 48/1995", "corpo", "139", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨186, "DL 48/1995", "corpo", "140", "1", "", "1900-01-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨187, "DL 48/1995", "corpo", "140", "2", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨188, "DL 48/1995", "corpo", "140", "3", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨189, "DL 48/1995", "corpo", "143", "1", "", "2025-04-18", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨190, "DL 48/1995", "corpo", "143", "2", "", "2025-04-18", .cp, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨191, "DL 48/1995", "corpo", "144", "", "", "2007-09-15", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨192, "DL 48/1995", "corpo", "144-A", "1", "", "2015-09-04", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨193, "DL 48/1995", "corpo", "144-A", "2", "", "2015-09-04", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨194, "DL 48/1995", "corpo", "144-B", "1", "", "2019-09-07", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨195, "DL 48/1995", "corpo", "144-B", "3", "", "2019-09-07", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨196, "DL 48/1995", "corpo", "144-B", "4", "", "2019-09-07", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨197, "DL 48/1995", "corpo", "145", "1", "a", "2025-04-18", .cp, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨198, "DL 48/1995", "corpo", "145", "1", "b", "2025-04-18", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨199, "DL 48/1995", "corpo", "145", "1", "c", "2025-04-18", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨200, "DL 48/1995", "corpo", "146", "", "a", "1900-01-01", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨201, "DL 48/1995", "corpo", "146", "", "b", "1900-01-01", .cp, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨202, "DL 48/1995", "corpo", "148", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨203, "DL 48/1995", "corpo", "148", "3", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨204, "DL 48/1995", "corpo", "150", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨205, "DL 48/1995", "corpo", "151", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨206, "DL 48/1995", "corpo", "152", "1", "", "2021-08-17", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨207, "DL 48/1995", "corpo", "152", "2", "", "2021-08-17", .cp, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨208, "DL 48/1995", "corpo", "152", "3", "a", "2021-08-17", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨209, "DL 48/1995", "corpo", "152", "3", "b", "2021-08-17", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨210, "DL 48/1995", "corpo", "152-A", "1", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨211, "DL 48/1995", "corpo", "152-A", "2", "a", "1900-01-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨212, "DL 48/1995", "corpo", "152-A", "2", "b", "1900-01-01", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨213, "DL 48/1995", "corpo", "152-B", "1", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨214, "DL 48/1995", "corpo", "152-B", "2", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨215, "DL 48/1995", "corpo", "152-B", "3", "a", "1900-01-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨216, "DL 48/1995", "corpo", "152-B", "3", "b", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨217, "DL 48/1995", "corpo", "152-B", "4", "a", "1900-01-01", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨218, "DL 48/1995", "corpo", "152-B", "4", "b", "1900-01-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨219, "DL 48/1995", "corpo", "153", "1", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨220, "DL 48/1995", "corpo", "154", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨221, "DL 48/1995", "corpo", "154-A", "1", "", "2015-09-04", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨222, "DL 48/1995", "corpo", "154-B", "", "", "2015-09-04", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨223, "DL 48/1995", "corpo", "154-C", "", "", "2015-09-04", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨224, "DL 48/1995", "corpo", "155", "1", "", "2015-09-04", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨225, "DL 48/1995", "corpo", "155", "1", "", "2015-09-04", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨226, "DL 48/1995", "corpo", "155", "1", "", "2015-09-04", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨227, "DL 48/1995", "corpo", "156", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨228, "DL 48/1995", "corpo", "156", "3", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨229, "DL 48/1995", "corpo", "158", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨230, "DL 48/1995", "corpo", "158", "2", "", "1900-01-01", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨231, "DL 48/1995", "corpo", "158", "3", "", "1900-01-01", .cp, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨232, "DL 48/1995", "corpo", "161", "1", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨233, "DL 48/1995", "corpo", "161", "2", "a", "2007-09-15", .cp, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨234, "DL 48/1995", "corpo", "161", "2", "b", "2007-09-15", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨235, "DL 48/1995", "corpo", "159", "", "", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨236, "DL 48/1995", "corpo", "160", "1", "", "2026-08-24", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨237, "DL 48/1995", "corpo", "160", "3", "", "2026-08-24", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨238, "DL 48/1995", "corpo", "160", "6", "", "2026-08-24", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨239, "DL 48/1995", "corpo", "160", "7", "", "2026-08-24", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨240, "DL 48/1995", "corpo", "162", "1", "", "1900-01-01", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨241, "DL 48/1995", "corpo", "163", "1", "", "2023-10-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨242, "DL 48/1995", "corpo", "163", "2", "", "2023-10-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨243, "DL 48/1995", "corpo", "164", "1", "", "2023-10-01", .cp, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨244, "DL 48/1995", "corpo", "164", "2", "", "2023-10-01", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨245, "DL 48/1995", "corpo", "165", "1", "", "2007-09-15", .cp, 180, 2880, false, .none, .none, 0, 0⟩,
  ⟨246, "DL 48/1995", "corpo", "165", "2", "", "2007-09-15", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨247, "DL 48/1995", "corpo", "166", "1", "", "2010-10-01", .cp, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨248, "DL 48/1995", "corpo", "166", "2", "", "2010-10-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨249, "DL 48/1995", "corpo", "167", "1", "", "2007-09-15", .cp, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨250, "DL 48/1995", "corpo", "167", "2", "", "2007-09-15", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨251, "DL 48/1995", "corpo", "168", "", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨252, "DL 48/1995", "corpo", "169", "1", "", "2007-09-15", .cp, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨253, "DL 48/1995", "corpo", "169", "2", "", "2007-09-15", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨254, "DL 48/1995", "corpo", "170", "", "", "2015-09-04", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨255, "DL 48/1995", "corpo", "171", "1", "", "2015-09-23", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨256, "DL 48/1995", "corpo", "171", "2", "", "2015-09-23", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨257, "DL 48/1995", "corpo", "171", "3", "", "2015-09-23", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨258, "DL 48/1995", "corpo", "171", "4", "", "2015-09-23", .cp, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨259, "DL 48/1995", "corpo", "172", "1", "", "2020-09-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨260, "DL 48/1995", "corpo", "172", "2", "", "2020-09-01", .cp, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨261, "DL 48/1995", "corpo", "172", "3", "", "2020-09-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨262, "DL 48/1995", "corpo", "173", "1", "", "2015-09-23", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨263, "DL 48/1995", "corpo", "173", "2", "", "2015-09-23", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨264, "DL 48/1995", "corpo", "174", "1", "", "2015-09-23", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨265, "DL 48/1995", "corpo", "174", "2", "", "2015-09-23", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨266, "DL 48/1995", "corpo", "175", "1", "", "2015-09-23", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨267, "DL 48/1995", "corpo", "175", "2", "", "2015-09-23", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨268, "DL 48/1995", "corpo", "176", "1", "d", "2024-02-14", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨269, "DL 48/1995", "corpo", "176", "2", "", "2024-02-14", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨270, "DL 48/1995", "corpo", "176", "3", "", "2024-02-14", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨271, "DL 48/1995", "corpo", "176", "4", "", "2024-02-14", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨272, "DL 48/1995", "corpo", "176", "5", "", "2024-02-14", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨273, "DL 48/1995", "corpo", "176", "6", "", "2024-02-14", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨274, "DL 48/1995", "corpo", "176", "7", "", "2024-02-14", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨275, "DL 48/1995", "corpo", "176-A", "1", "", "2015-09-23", .cp, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨276, "DL 48/1995", "corpo", "176-A", "2", "", "2015-09-23", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨277, "DL 48/1995", "corpo", "176-B", "1", "", "2024-02-14", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨278, "DL 48/1995", "corpo", "176-B", "2", "", "2024-02-14", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨279, "DL 48/1995", "corpo", "176-C", "1", "", "2024-03-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨280, "DL 48/1995", "corpo", "176-C", "3", "", "2024-03-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨281, "DL 48/1995", "corpo", "180", "1", "", "1998-09-07", .cp, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨282, "DL 48/1995", "corpo", "181", "1", "", "1998-09-07", .cp, 0, 90, false, .alt, .days, 0, 120⟩,
  ⟨283, "DL 48/1995", "corpo", "183", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .general, 120, 0⟩,
  ⟨284, "DL 48/1995", "corpo", "185", "1", "", "1998-09-07", .cp, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨285, "DL 48/1995", "corpo", "187", "1", "", "2007-09-15", .cp, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨286, "DL 48/1995", "corpo", "190", "1", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨287, "DL 48/1995", "corpo", "190", "3", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨288, "DL 48/1995", "corpo", "191", "", "", "1900-01-01", .cp, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨289, "DL 48/1995", "corpo", "192", "1", "", "2023-06-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨290, "DL 48/1995", "corpo", "192", "1", "", "2023-06-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨291, "DL 48/1995", "corpo", "193", "", "", "2023-06-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨292, "DL 48/1995", "corpo", "194", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨293, "DL 48/1995", "corpo", "194", "3", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨294, "DL 48/1995", "corpo", "195", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨295, "DL 48/1995", "corpo", "196", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨296, "DL 48/1995", "corpo", "199", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨297, "DL 48/1995", "corpo", "200", "1", "", "1995-10-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨298, "DL 48/1995", "corpo", "200", "2", "", "1995-10-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨299, "DL 48/1995", "corpo", "201", "1", "", "1900-01-01", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨300, "DL 48/1995", "corpo", "203", "1", "", "2017-05-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨301, "DL 48/1995", "corpo", "204", "1", "", "2017-05-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨302, "DL 48/1995", "corpo", "204", "2", "", "2017-05-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨303, "DL 48/1995", "corpo", "205", "1", "", "2017-05-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨304, "DL 48/1995", "corpo", "205", "4", "a", "2017-05-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨305, "DL 48/1995", "corpo", "205", "4", "b", "2017-05-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨306, "DL 48/1995", "corpo", "205", "5", "", "2017-05-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨307, "DL 48/1995", "corpo", "208", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨308, "DL 48/1995", "corpo", "209", "1", "", "2017-05-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨309, "DL 48/1995", "corpo", "210", "1", "", "2017-05-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨310, "DL 48/1995", "corpo", "210", "2", "", "2017-05-01", .cp, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨311, "DL 48/1995", "corpo", "210", "3", "", "2017-05-01", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨312, "DL 48/1995", "corpo", "212", "1", "", "2017-05-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨313, "DL 48/1995", "corpo", "213", "1", "", "2017-05-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨314, "DL 48/1995", "corpo", "213", "2", "", "2017-05-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨315, "DL 48/1995", "corpo", "214", "1", "a", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨316, "DL 48/1995", "corpo", "214", "1", "b", "1900-01-01", .cp, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨317, "DL 48/1995", "corpo", "214", "1", "c", "1900-01-01", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨318, "DL 48/1995", "corpo", "215", "1", "", "2025-11-25", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨319, "DL 48/1995", "corpo", "215", "2", "", "2025-11-25", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨320, "DL 48/1995", "corpo", "215", "3", "", "2025-11-25", .cp, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨321, "DL 48/1995", "corpo", "216", "1", "", "2007-09-15", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨322, "DL 48/1995", "corpo", "217", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨323, "DL 48/1995", "corpo", "218", "1", "", "2007-09-15", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨324, "DL 48/1995", "corpo", "218", "2", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨325, "DL 48/1995", "corpo", "219", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨326, "DL 48/1995", "corpo", "219", "4", "a", "1900-01-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨327, "DL 48/1995", "corpo", "219", "4", "b", "1900-01-01", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨328, "DL 48/1995", "corpo", "220", "1", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨329, "DL 48/1995", "corpo", "221", "1", "", "2021-12-24", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨330, "DL 48/1995", "corpo", "221", "5", "a", "2021-12-24", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨331, "DL 48/1995", "corpo", "221", "5", "b", "2021-12-24", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨332, "DL 48/1995", "corpo", "222", "1", "", "2007-09-15", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨333, "DL 48/1995", "corpo", "223", "1", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨334, "DL 48/1995", "corpo", "223", "2", "", "1900-01-01", .cp, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨335, "DL 48/1995", "corpo", "223", "3", "a", "1900-01-01", .cp, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨336, "DL 48/1995", "corpo", "223", "3", "b", "1900-01-01", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨337, "DL 48/1995", "corpo", "223", "4", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨338, "DL 48/1995", "corpo", "224", "1", "", "2013-03-23", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨339, "DL 48/1995", "corpo", "225", "1", "", "2021-12-24", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨340, "DL 48/1995", "corpo", "225", "5", "a", "2021-12-24", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨341, "DL 48/1995", "corpo", "225", "5", "b", "2021-12-24", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨342, "DL 48/1995", "corpo", "226", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨343, "DL 48/1995", "corpo", "226", "4", "", "1900-01-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨344, "DL 48/1995", "corpo", "227", "1", "", "2017-05-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨345, "DL 48/1995", "corpo", "227-A", "1", "", "2004-09-14", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨346, "DL 48/1995", "corpo", "228", "1", "", "2004-09-14", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨347, "DL 48/1995", "corpo", "229", "1", "", "2004-09-14", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨348, "DL 48/1995", "corpo", "230", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨349, "DL 48/1995", "corpo", "231", "1", "", "2017-05-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨350, "DL 48/1995", "corpo", "231", "2", "", "2017-05-01", .cp, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨351, "DL 48/1995", "corpo", "231", "4", "", "2017-05-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨352, "DL 48/1995", "corpo", "232", "1", "", "2017-05-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨353, "DL 48/1995", "corpo", "235", "1", "", "1900-01-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨354, "DL 48/1995", "corpo", "236", "", "", "2007-09-15", .cp, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨355, "DL 48/1995", "corpo", "237", "", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨356, "DL 48/1995", "corpo", "238", "1", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨357, "DL 48/1995", "corpo", "239", "1", "", "2007-09-15", .cp, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨358, "DL 48/1995", "corpo", "239", "2", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨359, "DL 48/1995", "corpo", "239", "3", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨360, "DL 48/1995", "corpo", "240", "1", "", "2024-02-14", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨361, "DL 48/1995", "corpo", "240", "2", "", "2024-02-14", .cp, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨362, "DL 48/1995", "corpo", "241", "1", "", "2007-09-15", .cp, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨363, "DL 48/1995", "corpo", "242", "", "", "2007-09-15", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨364, "DL 48/1995", "corpo", "243", "1", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨365, "DL 48/1995", "corpo", "244", "1", "", "2007-09-15", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨366, "DL 48/1995", "corpo", "244", "2", "", "2007-09-15", .cp, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨367, "DL 48/1995", "corpo", "245", "", "", "2007-09-15", .cp, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨368, "DL 48/1995", "corpo", "247", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨369, "DL 48/1995", "corpo", "248", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨370, "DL 48/1995", "corpo", "249", "1", "", "2008-11-30", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨371, "DL 48/1995", "corpo", "250", "2", "", "2008-11-30", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨372, "DL 48/1995", "corpo", "250", "3", "", "2008-11-30", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨373, "DL 48/1995", "corpo", "250", "4", "", "2008-11-30", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨374, "DL 48/1995", "corpo", "250", "1", "", "2008-11-30", .cp, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨375, "DL 48/1995", "corpo", "251", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨376, "DL 48/1995", "corpo", "252", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨377, "DL 48/1995", "corpo", "253", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨378, "DL 48/1995", "corpo", "254", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨379, "DL 48/1995", "corpo", "256", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨380, "DL 48/1995", "corpo", "256", "3", "", "2007-09-15", .cp, 180, 1800, false, .alt, .days, 60, 600⟩,
  ⟨381, "DL 48/1995", "corpo", "256", "4", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨382, "DL 48/1995", "corpo", "257", "", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨383, "DL 48/1995", "corpo", "258", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨384, "DL 48/1995", "corpo", "259", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨385, "DL 48/1995", "corpo", "260", "1", "", "2007-09-15", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨386, "DL 48/1995", "corpo", "260", "5", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨387, "DL 48/1995", "corpo", "261", "1", "", "2007-09-15", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨388, "DL 48/1995", "corpo", "262", "1", "", "2001-08-30", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨389, "DL 48/1995", "corpo", "262", "2", "", "2001-08-30", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨390, "DL 48/1995", "corpo", "263", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨391, "DL 48/1995", "corpo", "265", "1", "", "2021-12-24", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨392, "DL 48/1995", "corpo", "265", "1", "", "2021-12-24", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨393, "DL 48/1995", "corpo", "265", "2", "a", "2021-12-24", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨394, "DL 48/1995", "corpo", "265", "2", "b", "2021-12-24", .cp, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨395, "DL 48/1995", "corpo", "266", "1", "", "2016-12-24", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨396, "DL 48/1995", "corpo", "266", "1", "", "2016-12-24", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨397, "DL 48/1995", "corpo", "268", "1", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨398, "DL 48/1995", "corpo", "268", "2", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨399, "DL 48/1995", "corpo", "268", "3", "", "1900-01-01", .cp, 0, 0, false, .none, .days, 0, 90⟩
]

def frames1 : List Frame := [
  ⟨400, "DL 48/1995", "corpo", "268", "4", "", "1900-01-01", .cp, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨401, "DL 48/1995", "corpo", "269", "1", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨402, "DL 48/1995", "corpo", "269", "2", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨403, "DL 48/1995", "corpo", "269", "3", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨404, "DL 48/1995", "corpo", "270", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨405, "DL 48/1995", "corpo", "271", "1", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨406, "DL 48/1995", "corpo", "272", "1", "", "2007-09-15", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨407, "DL 48/1995", "corpo", "272", "2", "", "2007-09-15", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨408, "DL 48/1995", "corpo", "272", "3", "", "2007-09-15", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨409, "DL 48/1995", "corpo", "273", "", "a", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨410, "DL 48/1995", "corpo", "273", "", "b", "1900-01-01", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨411, "DL 48/1995", "corpo", "273", "", "c", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨412, "DL 48/1995", "corpo", "274", "1", "", "2017-11-21", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨413, "DL 48/1995", "corpo", "274", "2", "", "2017-11-21", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨414, "DL 48/1995", "corpo", "274", "3", "", "2017-11-21", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨415, "DL 48/1995", "corpo", "274", "4", "", "2017-11-21", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨416, "DL 48/1995", "corpo", "274", "5", "", "2017-11-21", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨417, "DL 48/1995", "corpo", "274", "6", "", "2017-11-21", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨418, "DL 48/1995", "corpo", "274", "7", "", "2017-11-21", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨419, "DL 48/1995", "corpo", "275", "", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨420, "DL 48/1995", "corpo", "276", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨421, "DL 48/1995", "corpo", "277", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨422, "DL 48/1995", "corpo", "277", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨423, "DL 48/1995", "corpo", "277", "3", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨424, "DL 48/1995", "corpo", "278", "1", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨425, "DL 48/1995", "corpo", "278", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨426, "DL 48/1995", "corpo", "278", "3", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨427, "DL 48/1995", "corpo", "278", "5", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨428, "DL 48/1995", "corpo", "278", "6", "", "1900-01-01", .cp, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨429, "DL 48/1995", "corpo", "278-A", "1", "", "2021-12-24", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨430, "DL 48/1995", "corpo", "279", "1", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨431, "DL 48/1995", "corpo", "279", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨432, "DL 48/1995", "corpo", "279", "3", "", "1900-01-01", .cp, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨433, "DL 48/1995", "corpo", "279", "4", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨434, "DL 48/1995", "corpo", "279", "5", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨435, "DL 48/1995", "corpo", "279", "7", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨436, "DL 48/1995", "corpo", "279", "8", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨437, "DL 48/1995", "corpo", "279-A", "1", "", "2011-12-15", .cp, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨438, "DL 48/1995", "corpo", "279-A", "2", "", "2011-12-15", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨439, "DL 48/1995", "corpo", "279-A", "3", "", "2011-12-15", .cp, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨440, "DL 48/1995", "corpo", "279-A", "3", "", "2011-12-15", .cp, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨441, "DL 48/1995", "corpo", "280", "", "a", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨442, "DL 48/1995", "corpo", "280", "", "b", "1900-01-01", .cp, 0, 2160, false, .none, .none, 0, 0⟩,
  ⟨443, "DL 48/1995", "corpo", "281", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨444, "DL 48/1995", "corpo", "281", "2", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨445, "DL 48/1995", "corpo", "281", "3", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨446, "DL 48/1995", "corpo", "282", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨447, "DL 48/1995", "corpo", "282", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨448, "DL 48/1995", "corpo", "282", "3", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨449, "DL 48/1995", "corpo", "283", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨450, "DL 48/1995", "corpo", "283", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨451, "DL 48/1995", "corpo", "283", "3", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨452, "DL 48/1995", "corpo", "284", "", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨453, "DL 48/1995", "corpo", "287", "1", "", "1998-09-07", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨454, "DL 48/1995", "corpo", "287", "2", "", "1998-09-07", .cp, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨455, "DL 48/1995", "corpo", "287", "3", "", "1998-09-07", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨456, "DL 48/1995", "corpo", "288", "1", "", "2007-09-15", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨457, "DL 48/1995", "corpo", "288", "2", "", "2007-09-15", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨458, "DL 48/1995", "corpo", "288", "3", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨459, "DL 48/1995", "corpo", "288", "4", "", "2007-09-15", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨460, "DL 48/1995", "corpo", "289", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨461, "DL 48/1995", "corpo", "289", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨462, "DL 48/1995", "corpo", "289", "3", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨463, "DL 48/1995", "corpo", "290", "1", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨464, "DL 48/1995", "corpo", "290", "2", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨465, "DL 48/1995", "corpo", "290", "3", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨466, "DL 48/1995", "corpo", "290", "4", "", "2007-09-15", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨467, "DL 48/1995", "corpo", "291", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨468, "DL 48/1995", "corpo", "291", "2", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨469, "DL 48/1995", "corpo", "291", "3", "", "2007-09-15", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨470, "DL 48/1995", "corpo", "291", "4", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨471, "DL 48/1995", "corpo", "292", "1", "", "2001-07-18", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨472, "DL 48/1995", "corpo", "292-A", "1", "", "2023-09-05", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨473, "DL 48/1995", "corpo", "293", "1", "", "2025-04-18", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨474, "DL 48/1995", "corpo", "293", "2", "", "2025-04-18", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨475, "DL 48/1995", "corpo", "295", "1", "", "1900-01-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨476, "DL 48/1995", "corpo", "296", "", "", "2007-09-15", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨477, "DL 48/1995", "corpo", "297", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨478, "DL 48/1995", "corpo", "298", "1", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨479, "DL 48/1995", "corpo", "299", "1", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨480, "DL 48/1995", "corpo", "299", "3", "", "2007-09-15", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨481, "DL 48/1995", "corpo", "302", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨482, "DL 48/1995", "corpo", "302", "2", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨483, "DL 48/1995", "corpo", "304", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨484, "DL 48/1995", "corpo", "304", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨485, "DL 48/1995", "corpo", "305", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨486, "DL 48/1995", "corpo", "306", "", "", "1995-10-01", .cp, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨487, "DL 48/1995", "corpo", "307", "1", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨488, "DL 48/1995", "corpo", "307", "2", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨489, "DL 48/1995", "corpo", "308", "", "", "1900-01-01", .cp, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨490, "DL 48/1995", "corpo", "316", "1", "", "2015-08-09", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨491, "DL 48/1995", "corpo", "316", "2", "", "2015-08-09", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨492, "DL 48/1995", "corpo", "316", "3", "", "2015-08-09", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨493, "DL 48/1995", "corpo", "316", "4", "", "2015-08-09", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨494, "DL 48/1995", "corpo", "316", "5", "", "2015-08-09", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨495, "DL 48/1995", "corpo", "317", "1", "", "1900-01-01", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨496, "DL 48/1995", "corpo", "317", "2", "", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨497, "DL 48/1995", "corpo", "318", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨498, "DL 48/1995", "corpo", "318", "2", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨499, "DL 48/1995", "corpo", "319", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨500, "DL 48/1995", "corpo", "320", "", "", "1998-09-07", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨501, "DL 48/1995", "corpo", "321", "", "", "1998-09-07", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨502, "DL 48/1995", "corpo", "322", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨503, "DL 48/1995", "corpo", "322", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨504, "DL 48/1995", "corpo", "323", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨505, "DL 48/1995", "corpo", "325", "1", "", "1900-01-01", .cp, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨506, "DL 48/1995", "corpo", "325", "2", "", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨507, "DL 48/1995", "corpo", "326", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨508, "DL 48/1995", "corpo", "326", "2", "", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨509, "DL 48/1995", "corpo", "327", "1", "", "1900-01-01", .cp, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨510, "DL 48/1995", "corpo", "328", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨511, "DL 48/1995", "corpo", "328", "2", "", "1900-01-01", .cp, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨512, "DL 48/1995", "corpo", "329", "", "", "2007-09-15", .cp, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨513, "DL 48/1995", "corpo", "330", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨514, "DL 48/1995", "corpo", "331", "", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨515, "DL 48/1995", "corpo", "332", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨516, "DL 48/1995", "corpo", "332", "2", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨517, "DL 48/1995", "corpo", "333", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨518, "DL 48/1995", "corpo", "333", "2", "", "1900-01-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨519, "DL 48/1995", "corpo", "333", "3", "", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨520, "DL 48/1995", "corpo", "333", "4", "a", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨521, "DL 48/1995", "corpo", "333", "4", "b", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨522, "DL 48/1995", "corpo", "333", "4", "c", "1900-01-01", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨523, "DL 48/1995", "corpo", "334", "", "a", "1900-01-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨524, "DL 48/1995", "corpo", "334", "", "a", "1900-01-01", .cp, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨525, "DL 48/1995", "corpo", "334", "", "b", "1900-01-01", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨526, "DL 48/1995", "corpo", "334", "", "b", "1900-01-01", .cp, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨527, "DL 48/1995", "corpo", "335", "1", "a", "2022-03-21", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨528, "DL 48/1995", "corpo", "335", "1", "b", "2022-03-21", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨529, "DL 48/1995", "corpo", "335", "2", "a", "2022-03-21", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨530, "DL 48/1995", "corpo", "335", "2", "b", "2022-03-21", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨531, "DL 48/1995", "corpo", "336", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨532, "DL 48/1995", "corpo", "336", "2", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨533, "DL 48/1995", "corpo", "337", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨534, "DL 48/1995", "corpo", "338", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨535, "DL 48/1995", "corpo", "338", "2", "", "2007-09-15", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨536, "DL 48/1995", "corpo", "339", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨537, "DL 48/1995", "corpo", "340", "", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨538, "DL 48/1995", "corpo", "341", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨539, "DL 48/1995", "corpo", "342", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨540, "DL 48/1995", "corpo", "344", "", "", "1998-09-07", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨541, "DL 48/1995", "corpo", "347", "1", "", "2025-04-18", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨542, "DL 48/1995", "corpo", "348", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨543, "DL 48/1995", "corpo", "348", "2", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨544, "DL 48/1995", "corpo", "348-A", "1", "", "2013-03-23", .cp, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨545, "DL 48/1995", "corpo", "348-A", "2", "", "2013-03-23", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨546, "DL 48/1995", "corpo", "349", "", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨547, "DL 48/1995", "corpo", "350", "1", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨548, "DL 48/1995", "corpo", "350", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨549, "DL 48/1995", "corpo", "351", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨550, "DL 48/1995", "corpo", "352", "1", "", "1900-01-01", .cp, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨551, "DL 48/1995", "corpo", "353", "", "", "2007-09-15", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨552, "DL 48/1995", "corpo", "354", "", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨553, "DL 48/1995", "corpo", "355", "", "", "2017-05-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨554, "DL 48/1995", "corpo", "356", "", "", "2017-05-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨555, "DL 48/1995", "corpo", "357", "", "", "1995-10-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨556, "DL 48/1995", "corpo", "358", "", "", "1998-09-07", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨557, "DL 48/1995", "corpo", "359", "1", "", "2026-09-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨558, "DL 48/1995", "corpo", "359", "3", "", "2026-09-01", .cp, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨559, "DL 48/1995", "corpo", "360", "1", "", "1900-01-01", .cp, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨560, "DL 48/1995", "corpo", "360", "3", "", "1900-01-01", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨561, "DL 48/1995", "corpo", "361", "2", "", "1995-10-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨562, "DL 48/1995", "corpo", "363", "", "", "2022-03-21", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨563, "DL 48/1995", "corpo", "365", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨564, "DL 48/1995", "corpo", "365", "2", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨565, "DL 48/1995", "corpo", "365", "3", "a", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨566, "DL 48/1995", "corpo", "365", "3", "b", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨567, "DL 48/1995", "corpo", "365", "4", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨568, "DL 48/1995", "corpo", "366", "1", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨569, "DL 48/1995", "corpo", "366", "2", "", "1900-01-01", .cp, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨570, "DL 48/1995", "corpo", "367", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨571, "DL 48/1995", "corpo", "368", "", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨572, "DL 48/1995", "corpo", "368-A", "3", "", "2025-12-24", .cp, 0, 4320, false, .none, .none, 0, 0⟩,
  ⟨573, "DL 48/1995", "corpo", "369", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 120⟩,
  ⟨574, "DL 48/1995", "corpo", "369", "2", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨575, "DL 48/1995", "corpo", "369", "3", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨576, "DL 48/1995", "corpo", "369", "5", "", "1900-01-01", .cp, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨577, "DL 48/1995", "corpo", "370", "1", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨578, "DL 48/1995", "corpo", "371", "1", "", "2007-09-15", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨579, "DL 48/1995", "corpo", "371", "2", "", "2007-09-15", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨580, "DL 48/1995", "corpo", "372", "1", "", "2022-03-21", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨581, "DL 48/1995", "corpo", "372", "2", "", "2022-03-21", .cp, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨582, "DL 48/1995", "corpo", "373", "1", "", "2011-03-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨583, "DL 48/1995", "corpo", "373", "2", "", "2011-03-01", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨584, "DL 48/1995", "corpo", "374", "1", "", "2015-04-27", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨585, "DL 48/1995", "corpo", "374", "2", "", "2015-04-27", .cp, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨586, "DL 48/1995", "corpo", "374-A", "5", "a", "2022-03-21", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨587, "DL 48/1995", "corpo", "374-A", "5", "b", "2022-03-21", .cp, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨588, "DL 48/1995", "corpo", "374-A", "5", "c", "2022-03-21", .cp, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨589, "DL 48/1995", "corpo", "374-A", "6", "a", "2022-03-21", .cp, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨590, "DL 48/1995", "corpo", "374-A", "6", "b", "2022-03-21", .cp, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨591, "DL 48/1995", "corpo", "374-A", "6", "c", "2022-03-21", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨592, "DL 48/1995", "corpo", "375", "1", "", "2017-05-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨593, "DL 48/1995", "corpo", "375", "2", "", "2017-05-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨594, "DL 48/1995", "corpo", "375", "3", "", "2017-05-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨595, "DL 48/1995", "corpo", "376", "1", "", "2017-05-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨596, "DL 48/1995", "corpo", "376", "2", "", "2017-05-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨597, "DL 48/1995", "corpo", "377", "1", "", "1900-01-01", .cp, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨598, "DL 48/1995", "corpo", "377", "2", "", "1900-01-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨599, "DL 48/1995", "corpo", "378", "", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨600, "DL 48/1995", "corpo", "379", "1", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨601, "DL 48/1995", "corpo", "379", "2", "", "1900-01-01", .cp, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨602, "DL 48/1995", "corpo", "380", "", "", "1900-01-01", .cp, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨603, "DL 48/1995", "corpo", "381", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨604, "DL 48/1995", "corpo", "382", "", "", "1900-01-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨605, "DL 48/1995", "corpo", "382-A", "1", "", "2011-03-01", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨606, "DL 48/1995", "corpo", "382-A", "2", "", "2011-03-01", .cp, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨607, "DL 48/1995", "corpo", "383", "1", "", "2007-09-15", .cp, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨608, "DL 48/1995", "corpo", "383", "2", "", "2007-09-15", .cp, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨609, "DL 48/1995", "corpo", "384", "", "", "1900-01-01", .cp, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨610, "DL 48/1995", "corpo", "385", "", "", "1900-01-01", .cp, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨611, "DL 48/1995", "corpo", "387", "1", "", "2020-10-01", .cp, 180, 720, false, .alt, .days, 60, 240⟩,
  ⟨612, "DL 48/1995", "corpo", "387", "3", "", "2020-10-01", .cp, 180, 360, false, .alt, .days, 60, 120⟩,
  ⟨613, "DL 48/1995", "corpo", "387", "4", "", "2020-10-01", .cp, 180, 720, false, .alt, .days, 60, 240⟩,
  ⟨614, "DL 48/1995", "corpo", "388", "", "", "2020-10-01", .cp, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨615, "DL 2/1998", "decreto", "3", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨616, "DL 2/1998", "decreto", "3", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨617, "DL 104/1998", "anexo", "66", "2", "b", "2024-04-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨618, "DL 486/1999", "anexo", "378", "1", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨619, "DL 486/1999", "anexo", "378", "2", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨620, "DL 486/1999", "anexo", "378", "3", "", "2017-05-31", .other, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨621, "DL 486/1999", "anexo", "378-A", "1", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨622, "DL 486/1999", "anexo", "378-A", "2", "", "2017-05-31", .other, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨623, "DL 486/1999", "anexo", "379", "1", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨624, "DL 486/1999", "anexo", "379", "2", "", "2017-05-31", .other, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨625, "DL 486/1999", "anexo", "379", "5", "", "2017-05-31", .other, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨626, "DL 486/1999", "anexo", "379-A", "1", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨627, "DL 486/1999", "anexo", "379-A", "2", "", "2017-05-31", .other, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨628, "DL 486/1999", "anexo", "379-B", "1", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨629, "DL 486/1999", "anexo", "379-C", "", "", "2017-05-31", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨630, "DL 486/1999", "anexo", "379-E", "", "", "2017-05-31", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨631, "DL 486/1999", "anexo", "379-E", "2", "", "2017-05-31", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨632, "DL 122/2000", "corpo", "11", "", "", "2023-07-04", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨633, "DL 254/2003", "corpo", "4", "3", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨634, "DL 254/2003", "corpo", "4", "4", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨635, "DL 213/2004", "corpo", "7", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 150⟩,
  ⟨636, "DL 213/2004", "corpo", "8", "1", "", "1900-01-01", .other, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨637, "DL 213/2004", "corpo", "8", "1", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨638, "DL 213/2004", "corpo", "8", "2", "", "1900-01-01", .other, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨639, "DL 213/2004", "corpo", "8", "3", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨640, "DL 213/2004", "corpo", "8", "4", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨641, "DL 213/2004", "corpo", "9", "1", "", "1900-01-01", .other, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨642, "DL 213/2004", "corpo", "9", "2", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨643, "DL 53/2004", "decreto", "2", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨644, "DL 53/2004", "decreto", "2", "1", "", "1900-01-01", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨645, "DL 53/2004", "decreto", "2", "1", "", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨646, "DL 76-A/2006", "decreto", "2", "1", "", "2006-06-30", .amend, 0, 90, false, .cum, .days, 0, 60⟩,
  ⟨647, "DL 76-A/2006", "decreto", "2", "4", "", "2006-06-30", .amend, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨648, "DL 76-A/2006", "decreto", "2", "4", "", "2006-06-30", .amend, 0, 90, false, .cum, .days, 0, 90⟩,
  ⟨649, "DL 76-A/2006", "decreto", "2", "4", "", "2006-06-30", .amend, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨650, "DL 76-A/2006", "decreto", "2", "1", "", "2006-06-30", .amend, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨651, "DL 76-A/2006", "decreto", "2", "1", "", "2006-06-30", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨652, "DL 76-A/2006", "decreto", "2", "2", "", "2006-06-30", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨653, "DL 76-A/2006", "decreto", "2", "4", "", "2006-06-30", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨654, "DL 76-A/2006", "decreto", "2", "2", "", "2006-06-30", .amend, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨655, "DL 76-A/2006", "anexo", "509", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨656, "DL 76-A/2006", "anexo", "510", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨657, "DL 76-A/2006", "anexo", "510", "2", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨658, "DL 76-A/2006", "anexo", "511", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨659, "DL 76-A/2006", "anexo", "512", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨660, "DL 76-A/2006", "anexo", "513", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨661, "DL 76-A/2006", "anexo", "513", "2", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨662, "DL 76-A/2006", "anexo", "514", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨663, "DL 76-A/2006", "anexo", "514", "4", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨664, "DL 76-A/2006", "anexo", "515", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨665, "DL 76-A/2006", "anexo", "516", "1", "", "1900-01-01", .other, 0, 720, false, .cum, .days, 0, 180⟩,
  ⟨666, "DL 76-A/2006", "anexo", "517", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨667, "DL 76-A/2006", "anexo", "517", "2", "", "1900-01-01", .other, 90, 360, false, .cum, .days, 0, 120⟩,
  ⟨668, "DL 76-A/2006", "anexo", "518", "1", "", "1900-01-01", .other, 0, 90, false, .cum, .days, 0, 60⟩,
  ⟨669, "DL 76-A/2006", "anexo", "518", "2", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨670, "DL 76-A/2006", "anexo", "519", "1", "", "1900-01-01", .other, 0, 90, false, .cum, .days, 0, 60⟩,
  ⟨671, "DL 76-A/2006", "anexo", "519", "3", "", "1900-01-01", .other, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨672, "DL 76-A/2006", "anexo", "519", "4", "", "1900-01-01", .other, 0, 360, false, .cum, .days, 0, 120⟩,
  ⟨673, "DL 76-A/2006", "anexo", "520", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .days, 0, 150⟩,
  ⟨674, "DL 76-A/2006", "anexo", "520", "3", "", "1900-01-01", .other, 0, 360, false, .cum, .days, 0, 180⟩,
  ⟨675, "DL 76-A/2006", "anexo", "521", "", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨676, "DL 76-A/2006", "anexo", "522", "", "", "1900-01-01", .other, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨677, "DL 76-A/2006", "anexo", "523", "", "", "1900-01-01", .other, 0, 90, false, .cum, .days, 0, 90⟩,
  ⟨678, "DL 76-A/2006", "anexo", "526", "", "", "1900-01-01", .other, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨679, "DL 315/2009", "decreto", "31", "1", "", "2013-08-03", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨680, "DL 315/2009", "decreto", "31", "2", "", "2013-08-03", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨681, "DL 315/2009", "decreto", "32", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨682, "DL 315/2009", "decreto", "33", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨683, "DL 315/2009", "decreto", "33-A", "1", "", "2013-08-03", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨684, "DL 260/2009", "corpo", "28-A", "1", "", "2014-03-13", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨685, "DL 260/2009", "corpo", "28-A", "2", "", "2014-03-13", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨686, "DL 260/2009", "corpo", "28-A", "3", "a", "2014-03-13", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨687, "DL 260/2009", "corpo", "28-A", "3", "b", "2014-03-13", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨688, "DL 260/2009", "corpo", "28-A", "4", "a", "2014-03-13", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨689, "DL 260/2009", "corpo", "28-A", "4", "b", "2014-03-13", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨690, "DL 242/2012", "decreto", "6", "1", "", "1900-01-01", .amend, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨691, "DL 68/2015", "anexo", "17", "", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 500⟩,
  ⟨692, "DL 68/2015", "anexo", "18", "", "", "1900-01-01", .other, 1080, 2880, false, .alt, .days, 0, 600⟩,
  ⟨693, "DL 66/2015", "anexo", "49", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 500⟩,
  ⟨694, "DL 66/2015", "anexo", "50", "1", "", "1900-01-01", .other, 1080, 2880, false, .alt, .days, 0, 600⟩,
  ⟨695, "DL 67/2015", "anexo", "15", "", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 500⟩,
  ⟨696, "DL 110/2018", "anexo", "318", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨697, "DL 110/2018", "anexo", "319", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨698, "DL 110/2018", "anexo", "320", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨699, "DL 110/2018", "anexo", "321", "", "", "1900-01-01", .other, 0, 540, false, .alt, .days, 0, 120⟩,
  ⟨700, "DL 110/2018", "anexo", "322", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨701, "DL 110/2018", "anexo", "323", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨702, "DL 110/2018", "anexo", "324", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨703, "DL 110/2018", "anexo", "325", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨704, "DL 110/2018", "anexo", "326", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨705, "DL 110/2018", "anexo", "327", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨706, "Lei 14/1979", "decreto", "128", "", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨707, "Lei 14/1979", "decreto", "129", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨708, "Lei 14/1979", "decreto", "130", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨709, "Lei 14/1979", "decreto", "135", "", "", "1900-01-01", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨710, "Lei 14/1979", "decreto", "136", "", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨711, "Lei 14/1979", "decreto", "137", "", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨712, "Lei 14/1979", "decreto", "139", "1", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨713, "Lei 14/1979", "decreto", "140", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨714, "Lei 14/1979", "decreto", "141", "1", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨715, "Lei 14/1979", "decreto", "141", "2", "", "1900-01-01", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨716, "Lei 14/1979", "decreto", "142", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨717, "Lei 14/1979", "decreto", "149", "", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨718, "Lei 14/1979", "decreto", "150", "", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨719, "Lei 14/1979", "decreto", "151", "1", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨720, "Lei 14/1979", "decreto", "152", "1", "", "1900-01-01", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨721, "Lei 14/1979", "decreto", "152", "2", "", "1900-01-01", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨722, "Lei 14/1979", "decreto", "153", "", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨723, "Lei 14/1979", "decreto", "154", "", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨724, "Lei 14/1979", "decreto", "155", "1", "", "1900-01-01", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨725, "Lei 14/1979", "decreto", "156", "2", "", "1900-01-01", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨726, "Lei 14/1979", "decreto", "157", "", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨727, "Lei 14/1979", "decreto", "158", "1", "", "1900-01-01", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨728, "Lei 14/1979", "decreto", "160", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨729, "Lei 14/1979", "decreto", "161", "", "", "1900-01-01", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨730, "Lei 14/1979", "decreto", "163", "", "", "1900-01-01", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨731, "Lei 30/1984", "corpo", "5", "2", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨732, "Lei 30/1984", "corpo", "28", "4", "", "2014-09-12", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨733, "Lei 45/1985", "decreto", "83", "", "", "1900-01-01", .amend, 0, 1080, false, .cum, .days, 50, 150⟩,
  ⟨734, "Lei 45/1985", "decreto", "84", "2", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 50⟩,
  ⟨735, "Lei 45/1985", "anexo", "197", "", "", "1900-01-01", .other, 0, 1080, false, .cum, .days, 50, 150⟩,
  ⟨736, "Lei 45/1985", "anexo", "199", "2", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 50⟩,
  ⟨737, "Lei 34/1987", "corpo", "7", "", "", "1900-01-01", .other, 3600, 5400, false, .none, .none, 0, 0⟩,
  ⟨738, "Lei 34/1987", "corpo", "8", "", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨739, "Lei 34/1987", "corpo", "9", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨740, "Lei 34/1987", "corpo", "10", "1", "", "2015-04-27", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨741, "Lei 34/1987", "corpo", "10", "2", "", "2015-04-27", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨742, "Lei 34/1987", "corpo", "11", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨743, "Lei 34/1987", "corpo", "12", "", "", "1900-01-01", .other, 0, 540, false, .cum, .days, 0, 50⟩,
  ⟨744, "Lei 34/1987", "corpo", "13", "", "", "1900-01-01", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨745, "Lei 34/1987", "corpo", "14", "", "", "1900-01-01", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨746, "Lei 34/1987", "corpo", "15", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨747, "Lei 34/1987", "corpo", "16", "1", "", "2022-03-21", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨748, "Lei 34/1987", "corpo", "16", "2", "", "2022-03-21", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨749, "Lei 34/1987", "corpo", "17", "1", "", "2022-03-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨750, "Lei 34/1987", "corpo", "17", "2", "", "2022-03-21", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨751, "Lei 34/1987", "corpo", "18", "1", "", "2022-03-21", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨752, "Lei 34/1987", "corpo", "18", "2", "", "2022-03-21", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨753, "Lei 34/1987", "corpo", "18-A", "1", "", "2011-03-02", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨754, "Lei 34/1987", "corpo", "18-A", "2", "", "2011-03-02", .other, 360, 1800, false, .alt, .general, 0, 0⟩,
  ⟨755, "Lei 34/1987", "corpo", "20", "1", "", "2015-04-27", .other, 1080, 2880, false, .cum, .days, 0, 150⟩,
  ⟨756, "Lei 34/1987", "corpo", "20", "2", "", "2015-04-27", .other, 360, 1440, false, .cum, .days, 0, 80⟩,
  ⟨757, "Lei 34/1987", "corpo", "21", "1", "", "2015-04-27", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨758, "Lei 34/1987", "corpo", "21", "2", "", "2015-04-27", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨759, "Lei 34/1987", "corpo", "22", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 150⟩,
  ⟨760, "Lei 34/1987", "corpo", "23", "1", "", "2022-03-21", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨761, "Lei 34/1987", "corpo", "23", "2", "", "2022-03-21", .other, 0, 180, false, .alt, .days, 0, 150⟩,
  ⟨762, "Lei 34/1987", "corpo", "24", "", "", "1900-01-01", .other, 0, 1080, false, .cum, .days, 20, 50⟩,
  ⟨763, "Lei 34/1987", "corpo", "25", "", "", "1900-01-01", .other, 90, 360, false, .alt, .days, 50, 100⟩,
  ⟨764, "Lei 34/1987", "corpo", "26", "1", "", "1900-01-01", .other, 180, 1080, false, .alt, .days, 50, 100⟩,
  ⟨765, "Lei 34/1987", "corpo", "27", "1", "", "2022-03-21", .other, 0, 1080, false, .alt, .days, 100, 200⟩,
  ⟨766, "Lei 14/1987", "corpo", "14-A", "1", "", "1994-03-10", .other, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨767, "Lei 14/1987", "corpo", "14-B", "", "", "1994-03-10", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨768, "Lei 7/1992", "corpo", "33", "1", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨769, "Lei 7/1992", "corpo", "33", "3", "", "1900-01-01", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨770, "Lei 7/1992", "corpo", "33", "6", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨771, "Lei 61/1993", "corpo", "4", "", "a", "1993-09-09", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨772, "Lei 61/1993", "corpo", "4", "", "b", "1993-09-09", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨773, "Lei 61/1993", "corpo", "4", "", "c", "1993-09-09", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨774, "Lei 61/1993", "corpo", "4", "", "d", "1993-09-09", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨775, "Lei 61/1993", "corpo", "4", "", "e", "1993-09-09", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨776, "Lei 61/1993", "corpo", "4", "", "e", "1993-09-09", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨777, "Lei 61/1993", "corpo", "5", "", "a", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨778, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨779, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨780, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨781, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨782, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨783, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨784, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨785, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨786, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨787, "Lei 35/1994", "corpo", "3", "3", "a", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨788, "Lei 35/1994", "corpo", "3", "3", "b", "1994-12-13", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨789, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨790, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨791, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨792, "Lei 35/1994", "corpo", "3", "1", "a", "1994-12-13", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨793, "Lei 35/1994", "corpo", "3", "1", "b", "1994-12-13", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨794, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨795, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨796, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨797, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨798, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨799, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 1080, 5400, false, .none, .none, 0, 0⟩
]

def frames2 : List Frame := [
  ⟨800, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨801, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨802, "Lei 35/1994", "corpo", "3", "2", "a", "1994-12-13", .amend, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨803, "Lei 35/1994", "corpo", "3", "2", "b", "1994-12-13", .amend, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨804, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨805, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨806, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨807, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 180, 2880, false, .none, .none, 0, 0⟩,
  ⟨808, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨809, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨810, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨811, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨812, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨813, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨814, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨815, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨816, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨817, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨818, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 90, false, .alt, .days, 0, 120⟩,
  ⟨819, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 720, false, .alt, .general, 120, 0⟩,
  ⟨820, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨821, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨822, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨823, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨824, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨825, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨826, "Lei 35/1994", "corpo", "3", "4", "a", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨827, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨828, "Lei 35/1994", "corpo", "3", "5", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨829, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨830, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨831, "Lei 35/1994", "corpo", "3", "1", "a", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨832, "Lei 35/1994", "corpo", "3", "1", "b", "1994-12-13", .amend, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨833, "Lei 35/1994", "corpo", "3", "1", "c", "1994-12-13", .amend, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨834, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨835, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨836, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨837, "Lei 35/1994", "corpo", "3", "3", "a", "1994-12-13", .amend, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨838, "Lei 35/1994", "corpo", "3", "3", "b", "1994-12-13", .amend, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨839, "Lei 35/1994", "corpo", "3", "5", "a", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨840, "Lei 35/1994", "corpo", "3", "5", "b", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨841, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨842, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨843, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨844, "Lei 35/1994", "corpo", "3", "4", "a", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨845, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨846, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨847, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨848, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨849, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨850, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨851, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨852, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨853, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨854, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨855, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨856, "Lei 35/1994", "corpo", "3", "1", "c", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨857, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 180, 1800, false, .alt, .days, 60, 600⟩,
  ⟨858, "Lei 35/1994", "corpo", "3", "4", "", "1994-12-13", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨859, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 720, 4320, false, .none, .none, 0, 0⟩,
  ⟨860, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨861, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨862, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨863, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨864, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨865, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨866, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨867, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨868, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨869, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨870, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨871, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨872, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨873, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨874, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨875, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 3600, 5400, false, .none, .none, 0, 0⟩,
  ⟨876, "Lei 35/1994", "corpo", "3", "6", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨877, "Lei 35/1994", "corpo", "3", "6", "", "1994-12-13", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨878, "Lei 35/1994", "corpo", "3", "6", "", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨879, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨880, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨881, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨882, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨883, "Lei 35/1994", "corpo", "3", "4", "a", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨884, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨885, "Lei 35/1994", "corpo", "3", "4", "c", "1994-12-13", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨886, "Lei 35/1994", "corpo", "3", "4", "a", "1994-12-13", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨887, "Lei 35/1994", "corpo", "3", "4", "a", "1994-12-13", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨888, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨889, "Lei 35/1994", "corpo", "3", "4", "b", "1994-12-13", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨890, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨891, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨892, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨893, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨894, "Lei 35/1994", "corpo", "3", "3", "a", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨895, "Lei 35/1994", "corpo", "3", "3", "b", "1994-12-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨896, "Lei 35/1994", "corpo", "3", "5", "", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨897, "Lei 35/1994", "corpo", "3", "1", "", "1994-12-13", .amend, 0, 720, false, .alt, .days, 0, 120⟩,
  ⟨898, "Lei 35/1994", "corpo", "3", "5", "", "1994-12-13", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨899, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨900, "Lei 35/1994", "corpo", "3", "3", "a", "1994-12-13", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨901, "Lei 35/1994", "corpo", "3", "3", "c", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨902, "Lei 35/1994", "corpo", "3", "3", "a", "1994-12-13", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨903, "Lei 35/1994", "corpo", "3", "3", "b", "1994-12-13", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨904, "Lei 35/1994", "corpo", "3", "2", "a", "1994-12-13", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨905, "Lei 35/1994", "corpo", "3", "2", "b", "1994-12-13", .amend, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨906, "Lei 35/1994", "corpo", "3", "2", "", "1994-12-13", .amend, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨907, "Lei 35/1994", "corpo", "3", "3", "", "1994-12-13", .amend, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨908, "Lei 114/1997", "corpo", "2", "", "", "1997-11-25", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨909, "Lei 114/1997", "corpo", "2", "", "", "1997-11-25", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨910, "Lei 15-A/1998", "decreto", "194", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨911, "Lei 15-A/1998", "decreto", "195", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨912, "Lei 15-A/1998", "decreto", "196", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨913, "Lei 15-A/1998", "decreto", "196", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨914, "Lei 15-A/1998", "decreto", "197", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨915, "Lei 15-A/1998", "decreto", "198", "", "", "1900-01-01", .other, 180, 1080, false, .alt, .days, 60, 360⟩,
  ⟨916, "Lei 15-A/1998", "decreto", "199", "2", "", "1900-01-01", .other, 0, 180, false, .alt, .general, 60, 0⟩,
  ⟨917, "Lei 15-A/1998", "decreto", "200", "", "", "1900-01-01", .other, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨918, "Lei 15-A/1998", "decreto", "201", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨919, "Lei 15-A/1998", "decreto", "202", "", "a", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨920, "Lei 15-A/1998", "decreto", "202", "", "b", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨921, "Lei 15-A/1998", "decreto", "202", "", "c", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨922, "Lei 15-A/1998", "decreto", "203", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨923, "Lei 15-A/1998", "decreto", "204", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨924, "Lei 15-A/1998", "decreto", "205", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨925, "Lei 15-A/1998", "decreto", "206", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨926, "Lei 15-A/1998", "decreto", "207", "", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨927, "Lei 15-A/1998", "decreto", "208", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨928, "Lei 15-A/1998", "decreto", "209", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨929, "Lei 15-A/1998", "decreto", "210", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨930, "Lei 15-A/1998", "decreto", "211", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨931, "Lei 15-A/1998", "decreto", "212", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨932, "Lei 15-A/1998", "decreto", "213", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨933, "Lei 15-A/1998", "decreto", "214", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨934, "Lei 15-A/1998", "decreto", "215", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨935, "Lei 15-A/1998", "decreto", "216", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨936, "Lei 15-A/1998", "decreto", "217", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨937, "Lei 15-A/1998", "decreto", "217", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 120, 120⟩,
  ⟨938, "Lei 15-A/1998", "decreto", "218", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨939, "Lei 15-A/1998", "decreto", "219", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨940, "Lei 15-A/1998", "decreto", "220", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨941, "Lei 15-A/1998", "decreto", "221", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨942, "Lei 15-A/1998", "decreto", "222", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨943, "Lei 13/1999", "decreto", "83", "1", "", "2008-10-26", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨944, "Lei 13/1999", "decreto", "83", "2", "", "2008-10-26", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨945, "Lei 13/1999", "decreto", "84", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨946, "Lei 13/1999", "decreto", "85", "", "", "2008-10-26", .other, 0, 720, false, .cum, .days, 0, 240⟩,
  ⟨947, "Lei 13/1999", "decreto", "86", "", "", "2008-10-26", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨948, "Lei 13/1999", "decreto", "87", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨949, "Lei 13/1999", "decreto", "87", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨950, "Lei 13/1999", "decreto", "87", "3", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨951, "Lei 13/1999", "decreto", "88", "", "", "2008-10-26", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨952, "Lei 13/1999", "decreto", "89", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨953, "Lei 13/1999", "decreto", "91", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨954, "Lei 13/1999", "decreto", "92", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨955, "Lei 13/1999", "decreto", "93", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨956, "Lei 13/1999", "decreto", "94", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨957, "Lei 1/1999", "corpo", "19", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨958, "Lei 1/1999", "corpo", "19", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨959, "Lei 2/1999", "corpo", "33", "1", "", "1900-01-01", .other, 90, 720, false, .alt, .days, 25, 100⟩,
  ⟨960, "Lei 2/1999", "corpo", "33", "2", "", "1900-01-01", .other, 90, 1080, false, .alt, .days, 30, 150⟩,
  ⟨961, "Lei 33/1999", "corpo", "47", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨962, "Lei 173/1999", "corpo", "28", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨963, "Lei 173/1999", "corpo", "28", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨964, "Lei 173/1999", "corpo", "28", "3", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨965, "Lei 173/1999", "corpo", "29", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨966, "Lei 173/1999", "corpo", "30", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 100⟩,
  ⟨967, "Lei 173/1999", "corpo", "31", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 100⟩,
  ⟨968, "Lei 173/1999", "corpo", "32", "", "", "1900-01-01", .other, 0, 90, false, .alt, .days, 0, 90⟩,
  ⟨969, "Lei 174/1999", "corpo", "58", "3", "", "2008-05-11", .other, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨970, "Lei 174/1999", "corpo", "58", "4", "", "2008-05-11", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨971, "Lei 174/1999", "corpo", "58", "7", "", "2008-05-11", .other, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨972, "Lei 174/1999", "corpo", "58", "8", "", "2008-05-11", .other, 0, 180, false, .cum, .days, 0, 80⟩,
  ⟨973, "Lei 174/1999", "corpo", "58", "9", "", "2008-05-11", .other, 0, 180, false, .cum, .days, 0, 80⟩,
  ⟨974, "Lei 174/1999", "corpo", "58", "10", "", "2008-05-11", .other, 0, 90, false, .cum, .days, 0, 40⟩,
  ⟨975, "Lei 15/2001", "anexo", "12", "1", "", "1900-01-01", .other, 0, 2880, false, .alt, .general, 0, 0⟩,
  ⟨976, "Lei 15/2001", "anexo", "87", "1", "", "2012-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨977, "Lei 15/2001", "anexo", "87", "2", "", "2012-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨978, "Lei 15/2001", "anexo", "87", "3", "", "2012-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨979, "Lei 15/2001", "anexo", "88", "1", "", "2015-01-01", .other, 360, 720, false, .alt, .days, 0, 240⟩,
  ⟨980, "Lei 15/2001", "anexo", "88", "2", "", "2015-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨981, "Lei 15/2001", "anexo", "89", "1", "", "2012-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨982, "Lei 15/2001", "anexo", "89", "3", "", "2012-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨983, "Lei 15/2001", "anexo", "90", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨984, "Lei 15/2001", "anexo", "91", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨985, "Lei 15/2001", "anexo", "91", "2", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨986, "Lei 15/2001", "anexo", "92", "1", "", "2021-02-27", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨987, "Lei 15/2001", "anexo", "92", "1", "", "2021-02-27", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨988, "Lei 15/2001", "anexo", "92", "1", "", "2021-02-27", .other, 0, 0, false, .none, .days, 120, 480⟩,
  ⟨989, "Lei 15/2001", "anexo", "93", "1", "", "2015-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨990, "Lei 15/2001", "anexo", "94", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨991, "Lei 15/2001", "anexo", "95", "1", "", "2015-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨992, "Lei 15/2001", "anexo", "96", "1", "", "2021-02-27", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨993, "Lei 15/2001", "anexo", "96", "1", "f", "2021-02-27", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨994, "Lei 15/2001", "anexo", "96", "1", "", "2021-02-27", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨995, "Lei 15/2001", "anexo", "96", "1", "", "2021-02-27", .other, 0, 0, false, .none, .days, 120, 480⟩,
  ⟨996, "Lei 15/2001", "anexo", "97", "", "", "2021-02-27", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨997, "Lei 15/2001", "anexo", "97", "", "", "2021-02-27", .other, 0, 0, false, .none, .days, 240, 1200⟩,
  ⟨998, "Lei 15/2001", "anexo", "97-A", "1", "", "2012-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨999, "Lei 15/2001", "anexo", "97-A", "2", "", "2012-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1000, "Lei 15/2001", "anexo", "98", "1", "", "2009-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1001, "Lei 15/2001", "anexo", "99", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1002, "Lei 15/2001", "anexo", "100", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1003, "Lei 15/2001", "anexo", "100", "2", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1004, "Lei 15/2001", "anexo", "101", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1005, "Lei 15/2001", "anexo", "103", "1", "", "2006-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1006, "Lei 15/2001", "anexo", "104", "1", "", "2012-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1007, "Lei 15/2001", "anexo", "104", "3", "", "2012-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1008, "Lei 15/2001", "anexo", "105", "1", "", "2009-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1009, "Lei 15/2001", "anexo", "105", "5", "", "2009-01-01", .other, 360, 1800, false, .cum, .days, 240, 1200⟩,
  ⟨1010, "Lei 107/2001", "corpo", "101", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1011, "Lei 107/2001", "corpo", "102", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1012, "Lei 107/2001", "corpo", "102", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1013, "Lei 107/2001", "corpo", "103", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1014, "Lei 5/2002", "corpo", "13", "1", "", "2012-11-08", .other, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨1015, "Lei 17/2002", "corpo", "5", "", "a", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1016, "Lei 17/2002", "corpo", "5", "", "b", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1017, "Lei 17/2002", "corpo", "5", "", "c", "1900-01-01", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1018, "Lei 100/2003", "decreto", "7", "", "", "1900-01-01", .amend, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨1019, "Lei 100/2003", "anexo", "25", "", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1020, "Lei 100/2003", "anexo", "26", "1", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1021, "Lei 100/2003", "anexo", "26", "2", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1022, "Lei 100/2003", "anexo", "27", "1", "", "2004-09-14", .other, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨1023, "Lei 100/2003", "anexo", "27", "2", "", "2004-09-14", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1024, "Lei 100/2003", "anexo", "28", "1", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1025, "Lei 100/2003", "anexo", "28", "2", "", "1900-01-01", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1026, "Lei 100/2003", "anexo", "29", "1", "", "1900-01-01", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1027, "Lei 100/2003", "anexo", "29", "2", "", "1900-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1028, "Lei 100/2003", "anexo", "30", "1", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1029, "Lei 100/2003", "anexo", "30", "2", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1030, "Lei 100/2003", "anexo", "30", "3", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1031, "Lei 100/2003", "anexo", "31", "", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1032, "Lei 100/2003", "anexo", "32", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1033, "Lei 100/2003", "anexo", "33", "1", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1034, "Lei 100/2003", "anexo", "33", "2", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1035, "Lei 100/2003", "anexo", "33", "3", "", "1900-01-01", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1036, "Lei 100/2003", "anexo", "33", "4", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1037, "Lei 100/2003", "anexo", "34", "1", "", "1900-01-01", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1038, "Lei 100/2003", "anexo", "34", "2", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1039, "Lei 100/2003", "anexo", "36", "1", "", "1900-01-01", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1040, "Lei 100/2003", "anexo", "37", "1", "", "1900-01-01", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1041, "Lei 100/2003", "anexo", "38", "", "", "1900-01-01", .other, 90, 2160, false, .none, .none, 0, 0⟩,
  ⟨1042, "Lei 100/2003", "anexo", "39", "", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1043, "Lei 100/2003", "anexo", "41", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1044, "Lei 100/2003", "anexo", "42", "", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1045, "Lei 100/2003", "anexo", "43", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1046, "Lei 100/2003", "anexo", "44", "1", "", "1900-01-01", .other, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨1047, "Lei 100/2003", "anexo", "44", "3", "", "1900-01-01", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1048, "Lei 100/2003", "anexo", "44", "4", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1049, "Lei 100/2003", "anexo", "45", "1", "", "1900-01-01", .other, 1440, 3600, false, .none, .none, 0, 0⟩,
  ⟨1050, "Lei 100/2003", "anexo", "46", "", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1051, "Lei 100/2003", "anexo", "47", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1052, "Lei 100/2003", "anexo", "50", "", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1053, "Lei 100/2003", "anexo", "51", "1", "", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1054, "Lei 100/2003", "anexo", "51", "2", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1055, "Lei 100/2003", "anexo", "52", "1", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1056, "Lei 100/2003", "anexo", "52", "1", "b", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1057, "Lei 100/2003", "anexo", "52", "2", "", "1900-01-01", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1058, "Lei 100/2003", "anexo", "53", "1", "", "2004-09-14", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1059, "Lei 100/2003", "anexo", "53", "3", "", "2004-09-14", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1060, "Lei 100/2003", "anexo", "53", "4", "", "2004-09-14", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1061, "Lei 100/2003", "anexo", "54", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1062, "Lei 100/2003", "anexo", "55", "", "", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1063, "Lei 100/2003", "anexo", "56", "1", "", "2004-09-14", .other, 30, 2160, false, .none, .none, 0, 0⟩,
  ⟨1064, "Lei 100/2003", "anexo", "57", "", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1065, "Lei 100/2003", "anexo", "58", "1", "", "2004-09-14", .other, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨1066, "Lei 100/2003", "anexo", "58", "2", "", "2004-09-14", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1067, "Lei 100/2003", "anexo", "59", "", "a", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1068, "Lei 100/2003", "anexo", "59", "", "b", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1069, "Lei 100/2003", "anexo", "59", "", "c", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1070, "Lei 100/2003", "anexo", "60", "", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1071, "Lei 100/2003", "anexo", "61", "", "a", "1900-01-01", .other, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨1072, "Lei 100/2003", "anexo", "61", "", "b", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1073, "Lei 100/2003", "anexo", "61", "", "c", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1074, "Lei 100/2003", "anexo", "62", "", "", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1075, "Lei 100/2003", "anexo", "63", "1", "", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1076, "Lei 100/2003", "anexo", "63", "3", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1077, "Lei 100/2003", "anexo", "64", "", "", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1078, "Lei 100/2003", "anexo", "65", "1", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1079, "Lei 100/2003", "anexo", "65", "1", "b", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1080, "Lei 100/2003", "anexo", "65", "2", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1081, "Lei 100/2003", "anexo", "65", "2", "b", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1082, "Lei 100/2003", "anexo", "66", "1", "a", "1900-01-01", .other, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨1083, "Lei 100/2003", "anexo", "66", "1", "b", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1084, "Lei 100/2003", "anexo", "66", "1", "c", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1085, "Lei 100/2003", "anexo", "66", "1", "d", "1900-01-01", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1086, "Lei 100/2003", "anexo", "66", "1", "e", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1087, "Lei 100/2003", "anexo", "67", "1", "a", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1088, "Lei 100/2003", "anexo", "67", "1", "b", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1089, "Lei 100/2003", "anexo", "67", "1", "c", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1090, "Lei 100/2003", "anexo", "67", "1", "d", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1091, "Lei 100/2003", "anexo", "67", "2", "a", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1092, "Lei 100/2003", "anexo", "67", "2", "b", "1900-01-01", .other, 30, 180, false, .none, .none, 0, 0⟩,
  ⟨1093, "Lei 100/2003", "anexo", "68", "1", "a", "2004-09-14", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1094, "Lei 100/2003", "anexo", "68", "1", "b", "2004-09-14", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1095, "Lei 100/2003", "anexo", "68", "2", "", "2004-09-14", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1096, "Lei 100/2003", "anexo", "69", "", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1097, "Lei 100/2003", "anexo", "69", "", "b", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1098, "Lei 100/2003", "anexo", "70", "1", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1099, "Lei 100/2003", "anexo", "70", "2", "", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1100, "Lei 100/2003", "anexo", "70", "3", "", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1101, "Lei 100/2003", "anexo", "70", "4", "", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1102, "Lei 100/2003", "anexo", "71", "1", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1103, "Lei 100/2003", "anexo", "71", "1", "b", "1900-01-01", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1104, "Lei 100/2003", "anexo", "71", "1", "c", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1105, "Lei 100/2003", "anexo", "71", "2", "a", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1106, "Lei 100/2003", "anexo", "71", "2", "b", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1107, "Lei 100/2003", "anexo", "71", "3", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1108, "Lei 100/2003", "anexo", "74", "1", "a", "2004-09-14", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1109, "Lei 100/2003", "anexo", "74", "1", "b", "2004-09-14", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1110, "Lei 100/2003", "anexo", "74", "2", "a", "2004-09-14", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1111, "Lei 100/2003", "anexo", "74", "2", "b", "2004-09-14", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1112, "Lei 100/2003", "anexo", "74", "3", "", "2004-09-14", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1113, "Lei 100/2003", "anexo", "74", "5", "", "2004-09-14", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1114, "Lei 100/2003", "anexo", "75", "3", "", "1900-01-01", .other, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨1115, "Lei 100/2003", "anexo", "78", "1", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1116, "Lei 100/2003", "anexo", "78", "2", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1117, "Lei 100/2003", "anexo", "78", "3", "", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1118, "Lei 100/2003", "anexo", "79", "1", "", "2004-09-14", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1119, "Lei 100/2003", "anexo", "79", "2", "", "2004-09-14", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1120, "Lei 100/2003", "anexo", "80", "1", "a", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1121, "Lei 100/2003", "anexo", "80", "1", "b", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1122, "Lei 100/2003", "anexo", "80", "1", "c", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1123, "Lei 100/2003", "anexo", "80", "2", "", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1124, "Lei 100/2003", "anexo", "81", "", "a", "1900-01-01", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1125, "Lei 100/2003", "anexo", "81", "", "b", "1900-01-01", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1126, "Lei 100/2003", "anexo", "83", "1", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1127, "Lei 100/2003", "anexo", "83", "1", "b", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1128, "Lei 100/2003", "anexo", "83", "2", "", "1900-01-01", .other, 1440, 3600, false, .none, .none, 0, 0⟩,
  ⟨1129, "Lei 100/2003", "anexo", "83", "3", "", "1900-01-01", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨1130, "Lei 100/2003", "anexo", "85", "", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1131, "Lei 100/2003", "anexo", "86", "1", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1132, "Lei 100/2003", "anexo", "86", "2", "", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1133, "Lei 100/2003", "anexo", "86", "3", "a", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1134, "Lei 100/2003", "anexo", "86", "3", "b", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1135, "Lei 100/2003", "anexo", "86", "4", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1136, "Lei 100/2003", "anexo", "87", "1", "a", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1137, "Lei 100/2003", "anexo", "87", "1", "b", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1138, "Lei 100/2003", "anexo", "87", "1", "c", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1139, "Lei 100/2003", "anexo", "87", "1", "d", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1140, "Lei 100/2003", "anexo", "87", "1", "e", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1141, "Lei 100/2003", "anexo", "87", "1", "g", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1142, "Lei 100/2003", "anexo", "88", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1143, "Lei 100/2003", "anexo", "89", "1", "a", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1144, "Lei 100/2003", "anexo", "89", "1", "b", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1145, "Lei 100/2003", "anexo", "89", "2", "a", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1146, "Lei 100/2003", "anexo", "89", "2", "b", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1147, "Lei 100/2003", "anexo", "89", "3", "", "1900-01-01", .other, 30, 1080, false, .none, .none, 0, 0⟩,
  ⟨1148, "Lei 100/2003", "anexo", "90", "1", "a", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1149, "Lei 100/2003", "anexo", "90", "1", "a", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1150, "Lei 100/2003", "anexo", "90", "1", "b", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1151, "Lei 100/2003", "anexo", "90", "1", "b", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1152, "Lei 100/2003", "anexo", "90", "1", "c", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1153, "Lei 100/2003", "anexo", "90", "1", "c", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1154, "Lei 100/2003", "anexo", "92", "", "", "1900-01-01", .other, 5400, 9000, false, .none, .none, 0, 0⟩,
  ⟨1155, "Lei 100/2003", "anexo", "93", "1", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1156, "Lei 100/2003", "anexo", "93", "2", "", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1157, "Lei 100/2003", "anexo", "93", "3", "a", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1158, "Lei 100/2003", "anexo", "93", "3", "b", "1900-01-01", .other, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1159, "Lei 100/2003", "anexo", "93", "4", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1160, "Lei 100/2003", "anexo", "95", "", "", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1161, "Lei 100/2003", "anexo", "96", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1162, "Lei 100/2003", "anexo", "98", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1163, "Lei 100/2003", "anexo", "99", "", "a", "1900-01-01", .other, 1440, 3600, false, .none, .none, 0, 0⟩,
  ⟨1164, "Lei 100/2003", "anexo", "99", "", "b", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1165, "Lei 100/2003", "anexo", "100", "", "", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1166, "Lei 100/2003", "anexo", "101", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1167, "Lei 100/2003", "anexo", "103", "", "a", "1900-01-01", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1168, "Lei 100/2003", "anexo", "103", "", "b", "1900-01-01", .other, 30, 720, false, .none, .none, 0, 0⟩,
  ⟨1169, "Lei 100/2003", "anexo", "104", "", "", "1900-01-01", .other, 1800, 4320, false, .none, .none, 0, 0⟩,
  ⟨1170, "Lei 100/2003", "anexo", "105", "2", "", "1900-01-01", .other, 30, 360, false, .none, .none, 0, 0⟩,
  ⟨1171, "Lei 100/2003", "anexo", "106", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1172, "Lei 52/2003", "corpo", "3", "1", "", "2023-02-15", .other, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨1173, "Lei 52/2003", "corpo", "3", "2", "", "2023-02-15", .other, 5400, 7200, false, .none, .none, 0, 0⟩,
  ⟨1174, "Lei 52/2003", "corpo", "3", "3", "", "2023-02-15", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1175, "Lei 52/2003", "corpo", "4", "1", "", "2023-02-15", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1176, "Lei 52/2003", "corpo", "4", "3", "", "2023-02-15", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1177, "Lei 52/2003", "corpo", "4", "4", "", "2023-02-15", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1178, "Lei 52/2003", "corpo", "4", "6", "", "2023-02-15", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1179, "Lei 52/2003", "corpo", "4", "7", "", "2023-02-15", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1180, "Lei 52/2003", "corpo", "4", "8", "", "2023-02-15", .other, 0, 1440, false, .alt, .days, 0, 360⟩,
  ⟨1181, "Lei 52/2003", "corpo", "4", "9", "", "2023-02-15", .other, 0, 1800, false, .alt, .days, 0, 480⟩,
  ⟨1182, "Lei 52/2003", "corpo", "4", "10", "", "2023-02-15", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1183, "Lei 52/2003", "corpo", "4", "11", "", "2023-02-15", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1184, "Lei 52/2003", "corpo", "4", "12", "", "2023-02-15", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1185, "Lei 52/2003", "corpo", "4", "13", "", "2023-02-15", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨1186, "Lei 52/2003", "corpo", "4", "14", "", "2023-02-15", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1187, "Lei 52/2003", "corpo", "5-A", "1", "", "2023-02-15", .other, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨1188, "Lei 19/2003", "corpo", "28", "2", "", "2011-01-01", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨1189, "Lei 19/2003", "corpo", "28", "3", "", "2011-01-01", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨1190, "Lei 31/2004", "anexo", "8", "1", "", "1900-01-01", .other, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨1191, "Lei 31/2004", "anexo", "8", "2", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1192, "Lei 31/2004", "anexo", "8", "3", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1193, "Lei 31/2004", "anexo", "9", "", "", "1900-01-01", .other, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨1194, "Lei 31/2004", "anexo", "10", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1195, "Lei 31/2004", "anexo", "10", "2", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1196, "Lei 31/2004", "anexo", "11", "", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1197, "Lei 31/2004", "anexo", "12", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1198, "Lei 31/2004", "anexo", "13", "", "", "1900-01-01", .other, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨1199, "Lei 31/2004", "anexo", "14", "1", "", "1900-01-01", .other, 3600, 9000, false, .none, .none, 0, 0⟩
]

def frames3 : List Frame := [
  ⟨1200, "Lei 31/2004", "anexo", "14", "2", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1201, "Lei 31/2004", "anexo", "15", "", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1202, "Lei 31/2004", "anexo", "16", "", "", "1900-01-01", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1203, "Lei 31/2004", "anexo", "16-A", "1", "", "2019-02-08", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨1204, "Lei 31/2004", "anexo", "17", "", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1205, "Lei 31/2004", "anexo", "18", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1206, "Lei 32/2006", "corpo", "34", "", "", "2016-09-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1207, "Lei 32/2006", "corpo", "35", "", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1208, "Lei 32/2006", "corpo", "36", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1209, "Lei 32/2006", "corpo", "37", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1210, "Lei 32/2006", "corpo", "38", "", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1211, "Lei 32/2006", "corpo", "39", "1", "", "2022-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1212, "Lei 32/2006", "corpo", "39", "3", "", "2022-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1213, "Lei 32/2006", "corpo", "39", "5", "", "2022-01-01", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1214, "Lei 32/2006", "corpo", "39", "6", "", "2022-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1215, "Lei 32/2006", "corpo", "39", "2", "", "2022-01-01", .other, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨1216, "Lei 32/2006", "corpo", "39", "4", "", "2022-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨1217, "Lei 32/2006", "corpo", "40", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1218, "Lei 32/2006", "corpo", "42", "", "", "1900-01-01", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1219, "Lei 32/2006", "corpo", "42-A", "", "", "2021-11-13", .other, 0, 720, false, .alt, .days, 240, 240⟩,
  ⟨1220, "Lei 32/2006", "corpo", "43", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1221, "Lei 5/2006", "decreto", "86", "1", "a", "2019-08-23", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1222, "Lei 5/2006", "decreto", "86", "1", "b", "2019-08-23", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1223, "Lei 5/2006", "decreto", "86", "1", "c", "2019-08-23", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1224, "Lei 5/2006", "decreto", "86", "1", "d", "2019-08-23", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨1225, "Lei 5/2006", "decreto", "86", "1", "e", "2019-08-23", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1226, "Lei 5/2006", "decreto", "88", "1", "", "2009-06-05", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨1227, "Lei 5/2006", "decreto", "89", "", "", "2019-08-23", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1228, "Lei 67-A/2007", "decreto", "86", "1", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1229, "Lei 64/2007", "anexo", "19", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1230, "Lei 64/2007", "anexo", "19", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1231, "Lei 27/2007", "corpo", "72", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨1232, "Lei 27/2007", "corpo", "74", "1", "", "2011-05-11", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1233, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1234, "Lei 59/2007", "decreto", "1", "1", "a", "1900-01-01", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨1235, "Lei 59/2007", "decreto", "1", "1", "b", "1900-01-01", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1236, "Lei 59/2007", "decreto", "1", "2", "a", "1900-01-01", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1237, "Lei 59/2007", "decreto", "1", "2", "b", "1900-01-01", .amend, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨1238, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1239, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1240, "Lei 59/2007", "decreto", "1", "3", "a", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1241, "Lei 59/2007", "decreto", "1", "3", "b", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1242, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1243, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1244, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1245, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1246, "Lei 59/2007", "decreto", "1", "5", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1247, "Lei 59/2007", "decreto", "1", "6", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1248, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1249, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1250, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1251, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1252, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1253, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1254, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1255, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1256, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1257, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1258, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1259, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1260, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1261, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1262, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨1263, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1264, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1265, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1266, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1267, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1268, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1269, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1270, "Lei 59/2007", "decreto", "1", "5", "", "1900-01-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1271, "Lei 59/2007", "decreto", "1", "6", "", "1900-01-01", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1272, "Lei 59/2007", "decreto", "1", "7", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1273, "Lei 59/2007", "decreto", "1", "9", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1274, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨1275, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1276, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1277, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1278, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1279, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1280, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1281, "Lei 59/2007", "decreto", "1", "3", "", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1282, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1283, "Lei 59/2007", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1284, "Lei 59/2007", "decreto", "1", "5", "", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1285, "Lei 59/2007", "decreto", "1", "1", "", "1900-01-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1286, "Lei 59/2007", "decreto", "1", "2", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1287, "Lei 59/2007", "decreto", "2", "1", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1288, "Lei 59/2007", "decreto", "2", "2", "a", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1289, "Lei 59/2007", "decreto", "2", "2", "b", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1290, "Lei 59/2007", "decreto", "2", "2", "", "1900-01-01", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1291, "Lei 59/2007", "decreto", "2", "3", "a", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1292, "Lei 59/2007", "decreto", "2", "3", "b", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1293, "Lei 59/2007", "decreto", "2", "4", "a", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1294, "Lei 59/2007", "decreto", "2", "4", "b", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1295, "Lei 59/2007", "anexo", "131", "", "", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1296, "Lei 59/2007", "anexo", "132", "1", "", "1900-01-01", .cpCopy, 4320, 9000, false, .none, .none, 0, 0⟩,
  ⟨1297, "Lei 59/2007", "anexo", "133", "", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1298, "Lei 59/2007", "anexo", "134", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1299, "Lei 59/2007", "anexo", "135", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1300, "Lei 59/2007", "anexo", "135", "2", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1301, "Lei 59/2007", "anexo", "136", "", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1302, "Lei 59/2007", "anexo", "137", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1303, "Lei 59/2007", "anexo", "137", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1304, "Lei 59/2007", "anexo", "138", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1305, "Lei 59/2007", "anexo", "138", "2", "", "1900-01-01", .cpCopy, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1306, "Lei 59/2007", "anexo", "138", "3", "a", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1307, "Lei 59/2007", "anexo", "138", "3", "b", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1308, "Lei 59/2007", "anexo", "139", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1309, "Lei 59/2007", "anexo", "140", "1", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1310, "Lei 59/2007", "anexo", "140", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1311, "Lei 59/2007", "anexo", "140", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1312, "Lei 59/2007", "anexo", "143", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1313, "Lei 59/2007", "anexo", "144", "", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1314, "Lei 59/2007", "anexo", "145", "1", "a", "1900-01-01", .cpCopy, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨1315, "Lei 59/2007", "anexo", "145", "1", "b", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1316, "Lei 59/2007", "anexo", "146", "", "a", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1317, "Lei 59/2007", "anexo", "146", "", "b", "1900-01-01", .cpCopy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨1318, "Lei 59/2007", "anexo", "148", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1319, "Lei 59/2007", "anexo", "148", "3", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1320, "Lei 59/2007", "anexo", "150", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1321, "Lei 59/2007", "anexo", "151", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1322, "Lei 59/2007", "anexo", "152", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1323, "Lei 59/2007", "anexo", "152", "2", "", "1900-01-01", .cpCopy, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1324, "Lei 59/2007", "anexo", "152", "3", "a", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1325, "Lei 59/2007", "anexo", "152", "3", "b", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1326, "Lei 59/2007", "anexo", "152-A", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1327, "Lei 59/2007", "anexo", "152-A", "2", "a", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1328, "Lei 59/2007", "anexo", "152-A", "2", "b", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1329, "Lei 59/2007", "anexo", "152-B", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1330, "Lei 59/2007", "anexo", "152-B", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1331, "Lei 59/2007", "anexo", "152-B", "3", "a", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1332, "Lei 59/2007", "anexo", "152-B", "3", "b", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1333, "Lei 59/2007", "anexo", "152-B", "4", "a", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1334, "Lei 59/2007", "anexo", "152-B", "4", "b", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1335, "Lei 59/2007", "anexo", "153", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1336, "Lei 59/2007", "anexo", "154", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1337, "Lei 59/2007", "anexo", "155", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1338, "Lei 59/2007", "anexo", "155", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1339, "Lei 59/2007", "anexo", "156", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1340, "Lei 59/2007", "anexo", "156", "3", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1341, "Lei 59/2007", "anexo", "158", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1342, "Lei 59/2007", "anexo", "158", "2", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1343, "Lei 59/2007", "anexo", "158", "3", "", "1900-01-01", .cpCopy, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨1344, "Lei 59/2007", "anexo", "159", "", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1345, "Lei 59/2007", "anexo", "160", "1", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1346, "Lei 59/2007", "anexo", "160", "3", "", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1347, "Lei 59/2007", "anexo", "160", "4", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1348, "Lei 59/2007", "anexo", "160", "5", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1349, "Lei 59/2007", "anexo", "160", "6", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1350, "Lei 59/2007", "anexo", "161", "1", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1351, "Lei 59/2007", "anexo", "161", "2", "a", "1900-01-01", .cpCopy, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨1352, "Lei 59/2007", "anexo", "161", "2", "b", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1353, "Lei 59/2007", "anexo", "162", "1", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1354, "Lei 59/2007", "anexo", "163", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1355, "Lei 59/2007", "anexo", "163", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1356, "Lei 59/2007", "anexo", "164", "1", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1357, "Lei 59/2007", "anexo", "164", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1358, "Lei 59/2007", "anexo", "165", "1", "", "1900-01-01", .cpCopy, 180, 2880, false, .none, .none, 0, 0⟩,
  ⟨1359, "Lei 59/2007", "anexo", "165", "2", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1360, "Lei 59/2007", "anexo", "166", "1", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1361, "Lei 59/2007", "anexo", "166", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1362, "Lei 59/2007", "anexo", "167", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1363, "Lei 59/2007", "anexo", "167", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1364, "Lei 59/2007", "anexo", "168", "", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1365, "Lei 59/2007", "anexo", "169", "1", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1366, "Lei 59/2007", "anexo", "169", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1367, "Lei 59/2007", "anexo", "170", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1368, "Lei 59/2007", "anexo", "171", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1369, "Lei 59/2007", "anexo", "171", "2", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1370, "Lei 59/2007", "anexo", "171", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1371, "Lei 59/2007", "anexo", "171", "4", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1372, "Lei 59/2007", "anexo", "172", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1373, "Lei 59/2007", "anexo", "172", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1374, "Lei 59/2007", "anexo", "172", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1375, "Lei 59/2007", "anexo", "173", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1376, "Lei 59/2007", "anexo", "173", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1377, "Lei 59/2007", "anexo", "174", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1378, "Lei 59/2007", "anexo", "174", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1379, "Lei 59/2007", "anexo", "175", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1380, "Lei 59/2007", "anexo", "175", "2", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1381, "Lei 59/2007", "anexo", "176", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1382, "Lei 59/2007", "anexo", "176", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1383, "Lei 59/2007", "anexo", "176", "3", "", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1384, "Lei 59/2007", "anexo", "176", "4", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1385, "Lei 59/2007", "anexo", "180", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨1386, "Lei 59/2007", "anexo", "181", "1", "", "1900-01-01", .cpCopy, 0, 90, false, .alt, .days, 0, 120⟩,
  ⟨1387, "Lei 59/2007", "anexo", "183", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 120, 0⟩,
  ⟨1388, "Lei 59/2007", "anexo", "185", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨1389, "Lei 59/2007", "anexo", "187", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 240⟩,
  ⟨1390, "Lei 59/2007", "anexo", "190", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1391, "Lei 59/2007", "anexo", "190", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1392, "Lei 59/2007", "anexo", "191", "", "", "1900-01-01", .cpCopy, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨1393, "Lei 59/2007", "anexo", "192", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1394, "Lei 59/2007", "anexo", "193", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1395, "Lei 59/2007", "anexo", "194", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1396, "Lei 59/2007", "anexo", "194", "3", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1397, "Lei 59/2007", "anexo", "195", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1398, "Lei 59/2007", "anexo", "196", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1399, "Lei 59/2007", "anexo", "199", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1400, "Lei 59/2007", "anexo", "200", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1401, "Lei 59/2007", "anexo", "200", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1402, "Lei 59/2007", "anexo", "201", "1", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1403, "Lei 59/2007", "anexo", "203", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1404, "Lei 59/2007", "anexo", "204", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1405, "Lei 59/2007", "anexo", "204", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1406, "Lei 59/2007", "anexo", "205", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1407, "Lei 59/2007", "anexo", "205", "4", "a", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1408, "Lei 59/2007", "anexo", "205", "4", "b", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1409, "Lei 59/2007", "anexo", "205", "5", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1410, "Lei 59/2007", "anexo", "208", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1411, "Lei 59/2007", "anexo", "209", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1412, "Lei 59/2007", "anexo", "210", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1413, "Lei 59/2007", "anexo", "210", "2", "", "1900-01-01", .cpCopy, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨1414, "Lei 59/2007", "anexo", "210", "3", "", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1415, "Lei 59/2007", "anexo", "212", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1416, "Lei 59/2007", "anexo", "213", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1417, "Lei 59/2007", "anexo", "213", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1418, "Lei 59/2007", "anexo", "214", "1", "a", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1419, "Lei 59/2007", "anexo", "214", "1", "b", "1900-01-01", .cpCopy, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨1420, "Lei 59/2007", "anexo", "214", "1", "c", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1421, "Lei 59/2007", "anexo", "215", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1422, "Lei 59/2007", "anexo", "216", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1423, "Lei 59/2007", "anexo", "217", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1424, "Lei 59/2007", "anexo", "218", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1425, "Lei 59/2007", "anexo", "218", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1426, "Lei 59/2007", "anexo", "219", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1427, "Lei 59/2007", "anexo", "219", "4", "a", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1428, "Lei 59/2007", "anexo", "219", "4", "b", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1429, "Lei 59/2007", "anexo", "220", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1430, "Lei 59/2007", "anexo", "221", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1431, "Lei 59/2007", "anexo", "221", "5", "a", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1432, "Lei 59/2007", "anexo", "221", "5", "b", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1433, "Lei 59/2007", "anexo", "222", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1434, "Lei 59/2007", "anexo", "223", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1435, "Lei 59/2007", "anexo", "223", "2", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1436, "Lei 59/2007", "anexo", "223", "3", "a", "1900-01-01", .cpCopy, 1080, 5400, false, .none, .none, 0, 0⟩,
  ⟨1437, "Lei 59/2007", "anexo", "223", "3", "b", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1438, "Lei 59/2007", "anexo", "223", "4", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1439, "Lei 59/2007", "anexo", "224", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1440, "Lei 59/2007", "anexo", "225", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1441, "Lei 59/2007", "anexo", "225", "5", "a", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1442, "Lei 59/2007", "anexo", "225", "5", "b", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1443, "Lei 59/2007", "anexo", "226", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1444, "Lei 59/2007", "anexo", "226", "4", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1445, "Lei 59/2007", "anexo", "227", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1446, "Lei 59/2007", "anexo", "227-A", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1447, "Lei 59/2007", "anexo", "228", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1448, "Lei 59/2007", "anexo", "229", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1449, "Lei 59/2007", "anexo", "230", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1450, "Lei 59/2007", "anexo", "231", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1451, "Lei 59/2007", "anexo", "231", "2", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1452, "Lei 59/2007", "anexo", "231", "4", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1453, "Lei 59/2007", "anexo", "232", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1454, "Lei 59/2007", "anexo", "235", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1455, "Lei 59/2007", "anexo", "240", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1456, "Lei 59/2007", "anexo", "240", "2", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1457, "Lei 59/2007", "anexo", "243", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1458, "Lei 59/2007", "anexo", "244", "1", "", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1459, "Lei 59/2007", "anexo", "244", "2", "", "1900-01-01", .cpCopy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨1460, "Lei 59/2007", "anexo", "245", "", "", "1900-01-01", .cpCopy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨1461, "Lei 59/2007", "anexo", "247", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1462, "Lei 59/2007", "anexo", "248", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1463, "Lei 59/2007", "anexo", "249", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1464, "Lei 59/2007", "anexo", "249", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1465, "Lei 59/2007", "anexo", "250", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1466, "Lei 59/2007", "anexo", "251", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1467, "Lei 59/2007", "anexo", "252", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1468, "Lei 59/2007", "anexo", "253", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1469, "Lei 59/2007", "anexo", "254", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1470, "Lei 59/2007", "anexo", "256", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1471, "Lei 59/2007", "anexo", "256", "3", "", "1900-01-01", .cpCopy, 180, 1800, false, .alt, .days, 60, 600⟩,
  ⟨1472, "Lei 59/2007", "anexo", "256", "4", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1473, "Lei 59/2007", "anexo", "257", "", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1474, "Lei 59/2007", "anexo", "258", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1475, "Lei 59/2007", "anexo", "259", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1476, "Lei 59/2007", "anexo", "260", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1477, "Lei 59/2007", "anexo", "260", "5", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1478, "Lei 59/2007", "anexo", "261", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1479, "Lei 59/2007", "anexo", "262", "1", "", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1480, "Lei 59/2007", "anexo", "262", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1481, "Lei 59/2007", "anexo", "263", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1482, "Lei 59/2007", "anexo", "265", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1483, "Lei 59/2007", "anexo", "265", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1484, "Lei 59/2007", "anexo", "265", "2", "a", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1485, "Lei 59/2007", "anexo", "265", "2", "b", "1900-01-01", .cpCopy, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨1486, "Lei 59/2007", "anexo", "266", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1487, "Lei 59/2007", "anexo", "266", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1488, "Lei 59/2007", "anexo", "268", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1489, "Lei 59/2007", "anexo", "268", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1490, "Lei 59/2007", "anexo", "268", "3", "", "1900-01-01", .cpCopy, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨1491, "Lei 59/2007", "anexo", "268", "4", "", "1900-01-01", .cpCopy, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1492, "Lei 59/2007", "anexo", "269", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1493, "Lei 59/2007", "anexo", "269", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1494, "Lei 59/2007", "anexo", "269", "3", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1495, "Lei 59/2007", "anexo", "270", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1496, "Lei 59/2007", "anexo", "271", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1497, "Lei 59/2007", "anexo", "272", "1", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1498, "Lei 59/2007", "anexo", "272", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1499, "Lei 59/2007", "anexo", "272", "3", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1500, "Lei 59/2007", "anexo", "273", "", "a", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1501, "Lei 59/2007", "anexo", "273", "", "b", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1502, "Lei 59/2007", "anexo", "273", "", "c", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1503, "Lei 59/2007", "anexo", "274", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1504, "Lei 59/2007", "anexo", "274", "2", "", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1505, "Lei 59/2007", "anexo", "274", "3", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1506, "Lei 59/2007", "anexo", "274", "4", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1507, "Lei 59/2007", "anexo", "274", "5", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1508, "Lei 59/2007", "anexo", "274", "6", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1509, "Lei 59/2007", "anexo", "274", "7", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1510, "Lei 59/2007", "anexo", "275", "", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1511, "Lei 59/2007", "anexo", "276", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1512, "Lei 59/2007", "anexo", "277", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1513, "Lei 59/2007", "anexo", "277", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1514, "Lei 59/2007", "anexo", "277", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1515, "Lei 59/2007", "anexo", "278", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨1516, "Lei 59/2007", "anexo", "278", "2", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1517, "Lei 59/2007", "anexo", "278", "3", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1518, "Lei 59/2007", "anexo", "279", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨1519, "Lei 59/2007", "anexo", "279", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1520, "Lei 59/2007", "anexo", "280", "", "a", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1521, "Lei 59/2007", "anexo", "280", "", "b", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1522, "Lei 59/2007", "anexo", "281", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1523, "Lei 59/2007", "anexo", "281", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1524, "Lei 59/2007", "anexo", "281", "3", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1525, "Lei 59/2007", "anexo", "282", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1526, "Lei 59/2007", "anexo", "282", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1527, "Lei 59/2007", "anexo", "282", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1528, "Lei 59/2007", "anexo", "283", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1529, "Lei 59/2007", "anexo", "283", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1530, "Lei 59/2007", "anexo", "283", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1531, "Lei 59/2007", "anexo", "284", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1532, "Lei 59/2007", "anexo", "287", "1", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1533, "Lei 59/2007", "anexo", "287", "2", "", "1900-01-01", .cpCopy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨1534, "Lei 59/2007", "anexo", "287", "3", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1535, "Lei 59/2007", "anexo", "288", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1536, "Lei 59/2007", "anexo", "288", "2", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1537, "Lei 59/2007", "anexo", "288", "3", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1538, "Lei 59/2007", "anexo", "288", "4", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1539, "Lei 59/2007", "anexo", "289", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1540, "Lei 59/2007", "anexo", "289", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1541, "Lei 59/2007", "anexo", "289", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1542, "Lei 59/2007", "anexo", "290", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1543, "Lei 59/2007", "anexo", "290", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1544, "Lei 59/2007", "anexo", "290", "3", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1545, "Lei 59/2007", "anexo", "290", "4", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1546, "Lei 59/2007", "anexo", "291", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1547, "Lei 59/2007", "anexo", "291", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1548, "Lei 59/2007", "anexo", "291", "3", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1549, "Lei 59/2007", "anexo", "291", "4", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1550, "Lei 59/2007", "anexo", "292", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1551, "Lei 59/2007", "anexo", "293", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1552, "Lei 59/2007", "anexo", "295", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1553, "Lei 59/2007", "anexo", "296", "", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1554, "Lei 59/2007", "anexo", "297", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1555, "Lei 59/2007", "anexo", "298", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1556, "Lei 59/2007", "anexo", "299", "1", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1557, "Lei 59/2007", "anexo", "299", "3", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1558, "Lei 59/2007", "anexo", "302", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1559, "Lei 59/2007", "anexo", "302", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1560, "Lei 59/2007", "anexo", "304", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1561, "Lei 59/2007", "anexo", "304", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1562, "Lei 59/2007", "anexo", "305", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1563, "Lei 59/2007", "anexo", "306", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1564, "Lei 59/2007", "anexo", "307", "1", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1565, "Lei 59/2007", "anexo", "307", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1566, "Lei 59/2007", "anexo", "308", "", "", "1900-01-01", .cpCopy, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨1567, "Lei 59/2007", "anexo", "316", "1", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1568, "Lei 59/2007", "anexo", "316", "2", "", "1900-01-01", .cpCopy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1569, "Lei 59/2007", "anexo", "316", "3", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1570, "Lei 59/2007", "anexo", "316", "4", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1571, "Lei 59/2007", "anexo", "317", "1", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1572, "Lei 59/2007", "anexo", "317", "2", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1573, "Lei 59/2007", "anexo", "318", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1574, "Lei 59/2007", "anexo", "318", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1575, "Lei 59/2007", "anexo", "319", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1576, "Lei 59/2007", "anexo", "320", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1577, "Lei 59/2007", "anexo", "321", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1578, "Lei 59/2007", "anexo", "322", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1579, "Lei 59/2007", "anexo", "322", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1580, "Lei 59/2007", "anexo", "323", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1581, "Lei 59/2007", "anexo", "325", "1", "", "1900-01-01", .cpCopy, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1582, "Lei 59/2007", "anexo", "325", "2", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1583, "Lei 59/2007", "anexo", "326", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1584, "Lei 59/2007", "anexo", "326", "2", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1585, "Lei 59/2007", "anexo", "327", "1", "", "1900-01-01", .cpCopy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨1586, "Lei 59/2007", "anexo", "328", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1587, "Lei 59/2007", "anexo", "328", "2", "", "1900-01-01", .cpCopy, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨1588, "Lei 59/2007", "anexo", "329", "", "", "1900-01-01", .cpCopy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1589, "Lei 59/2007", "anexo", "330", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1590, "Lei 59/2007", "anexo", "331", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1591, "Lei 59/2007", "anexo", "332", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1592, "Lei 59/2007", "anexo", "332", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1593, "Lei 59/2007", "anexo", "333", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1594, "Lei 59/2007", "anexo", "333", "2", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1595, "Lei 59/2007", "anexo", "333", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1596, "Lei 59/2007", "anexo", "333", "4", "a", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1597, "Lei 59/2007", "anexo", "333", "4", "b", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1598, "Lei 59/2007", "anexo", "333", "4", "c", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1599, "Lei 59/2007", "anexo", "334", "", "a", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩
]

def frames4 : List Frame := [
  ⟨1600, "Lei 59/2007", "anexo", "334", "", "a", "1900-01-01", .cpCopy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1601, "Lei 59/2007", "anexo", "334", "", "b", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1602, "Lei 59/2007", "anexo", "334", "", "b", "1900-01-01", .cpCopy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨1603, "Lei 59/2007", "anexo", "335", "1", "a", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1604, "Lei 59/2007", "anexo", "335", "1", "b", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1605, "Lei 59/2007", "anexo", "335", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1606, "Lei 59/2007", "anexo", "336", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1607, "Lei 59/2007", "anexo", "336", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1608, "Lei 59/2007", "anexo", "337", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1609, "Lei 59/2007", "anexo", "338", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1610, "Lei 59/2007", "anexo", "338", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1611, "Lei 59/2007", "anexo", "339", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1612, "Lei 59/2007", "anexo", "340", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1613, "Lei 59/2007", "anexo", "341", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1614, "Lei 59/2007", "anexo", "342", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1615, "Lei 59/2007", "anexo", "344", "", "", "1900-01-01", .cpCopy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1616, "Lei 59/2007", "anexo", "347", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1617, "Lei 59/2007", "anexo", "348", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1618, "Lei 59/2007", "anexo", "348", "2", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1619, "Lei 59/2007", "anexo", "349", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1620, "Lei 59/2007", "anexo", "350", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1621, "Lei 59/2007", "anexo", "350", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1622, "Lei 59/2007", "anexo", "351", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1623, "Lei 59/2007", "anexo", "352", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1624, "Lei 59/2007", "anexo", "353", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1625, "Lei 59/2007", "anexo", "354", "", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1626, "Lei 59/2007", "anexo", "355", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1627, "Lei 59/2007", "anexo", "356", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1628, "Lei 59/2007", "anexo", "357", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1629, "Lei 59/2007", "anexo", "358", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1630, "Lei 59/2007", "anexo", "359", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1631, "Lei 59/2007", "anexo", "360", "1", "", "1900-01-01", .cpCopy, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨1632, "Lei 59/2007", "anexo", "360", "3", "", "1900-01-01", .cpCopy, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1633, "Lei 59/2007", "anexo", "361", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1634, "Lei 59/2007", "anexo", "363", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1635, "Lei 59/2007", "anexo", "365", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1636, "Lei 59/2007", "anexo", "365", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1637, "Lei 59/2007", "anexo", "365", "3", "a", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1638, "Lei 59/2007", "anexo", "365", "3", "b", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1639, "Lei 59/2007", "anexo", "365", "4", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1640, "Lei 59/2007", "anexo", "366", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1641, "Lei 59/2007", "anexo", "366", "2", "", "1900-01-01", .cpCopy, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1642, "Lei 59/2007", "anexo", "367", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1643, "Lei 59/2007", "anexo", "368", "", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1644, "Lei 59/2007", "anexo", "368-A", "2", "", "1900-01-01", .cpCopy, 720, 4320, false, .none, .none, 0, 0⟩,
  ⟨1645, "Lei 59/2007", "anexo", "369", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 120⟩,
  ⟨1646, "Lei 59/2007", "anexo", "369", "2", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1647, "Lei 59/2007", "anexo", "369", "3", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1648, "Lei 59/2007", "anexo", "369", "5", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1649, "Lei 59/2007", "anexo", "370", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1650, "Lei 59/2007", "anexo", "371", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1651, "Lei 59/2007", "anexo", "371", "2", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1652, "Lei 59/2007", "anexo", "372", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1653, "Lei 59/2007", "anexo", "373", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1654, "Lei 59/2007", "anexo", "374", "1", "", "1900-01-01", .cpCopy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1655, "Lei 59/2007", "anexo", "374", "2", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1656, "Lei 59/2007", "anexo", "375", "1", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1657, "Lei 59/2007", "anexo", "375", "2", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1658, "Lei 59/2007", "anexo", "375", "3", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1659, "Lei 59/2007", "anexo", "376", "1", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1660, "Lei 59/2007", "anexo", "376", "2", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1661, "Lei 59/2007", "anexo", "377", "1", "", "1900-01-01", .cpCopy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1662, "Lei 59/2007", "anexo", "377", "2", "", "1900-01-01", .cpCopy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1663, "Lei 59/2007", "anexo", "378", "", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1664, "Lei 59/2007", "anexo", "379", "1", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1665, "Lei 59/2007", "anexo", "379", "2", "", "1900-01-01", .cpCopy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1666, "Lei 59/2007", "anexo", "380", "", "", "1900-01-01", .cpCopy, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1667, "Lei 59/2007", "anexo", "381", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1668, "Lei 59/2007", "anexo", "382", "", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1669, "Lei 59/2007", "anexo", "383", "1", "", "1900-01-01", .cpCopy, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1670, "Lei 59/2007", "anexo", "383", "2", "", "1900-01-01", .cpCopy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1671, "Lei 59/2007", "anexo", "384", "", "", "1900-01-01", .cpCopy, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨1672, "Lei 59/2007", "anexo", "385", "", "", "1900-01-01", .cpCopy, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1673, "Lei 23/2007", "corpo", "183", "1", "", "2012-10-08", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1674, "Lei 23/2007", "corpo", "183", "2", "", "2012-10-08", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1675, "Lei 23/2007", "corpo", "183", "3", "", "2012-10-08", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1676, "Lei 23/2007", "corpo", "184", "1", "", "2012-10-08", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1677, "Lei 23/2007", "corpo", "184", "3", "", "2012-10-08", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1678, "Lei 23/2007", "corpo", "185", "1", "", "2012-10-08", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1679, "Lei 23/2007", "corpo", "185", "2", "", "2012-10-08", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1680, "Lei 23/2007", "corpo", "185-A", "1", "", "2012-10-08", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1681, "Lei 23/2007", "corpo", "185-A", "2", "", "2012-10-08", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨1682, "Lei 23/2007", "corpo", "185-A", "3", "", "2012-10-08", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨1683, "Lei 23/2007", "corpo", "185-A", "4", "", "2012-10-08", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1684, "Lei 23/2007", "corpo", "185-A", "5", "", "2012-10-08", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1685, "Lei 23/2007", "corpo", "186", "1", "", "2012-10-08", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1686, "Lei 23/2007", "corpo", "186", "2", "", "2012-10-08", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1687, "Lei 23/2007", "corpo", "187", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨1688, "Lei 7/2008", "corpo", "30", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 60, 200⟩,
  ⟨1689, "Lei 7/2008", "corpo", "30", "2", "", "1900-01-01", .other, 0, 90, false, .alt, .days, 30, 100⟩,
  ⟨1690, "Lei 32/2008", "corpo", "13", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1691, "Lei 64-A/2008", "decreto", "113", "1", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1692, "Lei 64-A/2008", "decreto", "114", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1693, "Lei 64-A/2008", "decreto", "114", "2", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1694, "Lei 20/2008", "corpo", "7", "", "", "1900-01-01", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1695, "Lei 20/2008", "corpo", "8", "1", "", "2015-04-27", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1696, "Lei 20/2008", "corpo", "8", "2", "", "2015-04-27", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨1697, "Lei 20/2008", "corpo", "9", "1", "", "2015-04-27", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1698, "Lei 20/2008", "corpo", "9", "2", "", "2015-04-27", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1699, "Lei 47/2008", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1700, "Lei 47/2008", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 720, false, .cum, .days, 0, 240⟩,
  ⟨1701, "Lei 47/2008", "decreto", "1", "2", "", "1900-01-01", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1702, "Lei 47/2008", "anexo", "83", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1703, "Lei 47/2008", "anexo", "83", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1704, "Lei 47/2008", "anexo", "84", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1705, "Lei 47/2008", "anexo", "85", "", "", "1900-01-01", .other, 0, 720, false, .cum, .days, 0, 240⟩,
  ⟨1706, "Lei 47/2008", "anexo", "86", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1707, "Lei 47/2008", "anexo", "87", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1708, "Lei 47/2008", "anexo", "87", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1709, "Lei 47/2008", "anexo", "87", "3", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨1710, "Lei 47/2008", "anexo", "88", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1711, "Lei 47/2008", "anexo", "89", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1712, "Lei 47/2008", "anexo", "90", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1713, "Lei 47/2008", "anexo", "91", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1714, "Lei 47/2008", "anexo", "92", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1715, "Lei 47/2008", "anexo", "93", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1716, "Lei 47/2008", "anexo", "94", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1717, "Lei 34/2009", "corpo", "47", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1718, "Lei 34/2009", "corpo", "48", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1719, "Lei 34/2009", "corpo", "49", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1720, "Lei 34/2009", "corpo", "50", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1721, "Lei 34/2009", "corpo", "51", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1722, "Lei 34/2009", "corpo", "51", "3", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1723, "Lei 34/2009", "corpo", "52", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1724, "Lei 34/2009", "corpo", "52", "3", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1725, "Lei 109/2009", "corpo", "3", "1", "", "2021-12-24", .other, 0, 1800, false, .alt, .days, 120, 600⟩,
  ⟨1726, "Lei 109/2009", "corpo", "3", "4", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1727, "Lei 109/2009", "corpo", "3", "5", "", "2021-12-24", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1728, "Lei 109/2009", "corpo", "3-A", "", "", "2021-12-24", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1729, "Lei 109/2009", "corpo", "3-B", "1", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1730, "Lei 109/2009", "corpo", "3-B", "2", "", "2021-12-24", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1731, "Lei 109/2009", "corpo", "3-B", "3", "", "2021-12-24", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨1732, "Lei 109/2009", "corpo", "3-C", "", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1733, "Lei 109/2009", "corpo", "3-D", "", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1734, "Lei 109/2009", "corpo", "3-E", "", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1735, "Lei 109/2009", "corpo", "4", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1736, "Lei 109/2009", "corpo", "4", "4", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1737, "Lei 109/2009", "corpo", "4", "5", "", "1900-01-01", .other, 360, 3600, false, .none, .none, 0, 0⟩,
  ⟨1738, "Lei 109/2009", "corpo", "5", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1739, "Lei 109/2009", "corpo", "5", "4", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1740, "Lei 109/2009", "corpo", "5", "5", "", "1900-01-01", .other, 360, 3600, false, .none, .none, 0, 0⟩,
  ⟨1741, "Lei 109/2009", "corpo", "6", "1", "", "2021-12-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1742, "Lei 109/2009", "corpo", "6", "3", "", "2021-12-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1743, "Lei 109/2009", "corpo", "6", "4", "", "2021-12-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1744, "Lei 109/2009", "corpo", "6", "5", "", "2021-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1745, "Lei 109/2009", "corpo", "7", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1746, "Lei 109/2009", "corpo", "8", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1747, "Lei 113/2009", "corpo", "2", "13", "", "2015-09-23", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1748, "Lei 113/2009", "corpo", "2", "13", "", "2015-09-23", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨1749, "Lei 39/2009", "corpo", "27", "1", "", "2023-09-09", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1750, "Lei 39/2009", "corpo", "28", "1", "", "2023-09-09", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1751, "Lei 39/2009", "corpo", "28", "3", "", "2023-09-09", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨1752, "Lei 39/2009", "corpo", "30", "1", "", "2023-09-09", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1753, "Lei 39/2009", "corpo", "30", "3", "a", "2023-09-09", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨1754, "Lei 39/2009", "corpo", "30", "3", "b", "2023-09-09", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1755, "Lei 39/2009", "corpo", "31", "", "", "2023-09-09", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨1756, "Lei 39/2009", "corpo", "32", "1", "", "2023-09-09", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1757, "Lei 39/2009", "corpo", "32", "2", "", "2023-09-09", .other, 0, 180, false, .alt, .general, 0, 0⟩,
  ⟨1758, "Lei 39/2009", "corpo", "34-A", "1", "", "2023-09-09", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1759, "Lei 39/2009", "corpo", "34-A", "2", "", "2023-09-09", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1760, "Lei 39/2009", "corpo", "34-A", "3", "a", "2023-09-09", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨1761, "Lei 39/2009", "corpo", "34-A", "3", "b", "2023-09-09", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1762, "Lei 7/2009", "anexo", "82", "1", "", "2012-09-03", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1763, "Lei 7/2009", "anexo", "316", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1764, "Lei 7/2009", "anexo", "316", "2", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1765, "Lei 7/2009", "anexo", "324", "3", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1766, "Lei 7/2009", "anexo", "407", "2", "", "1900-01-01", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1767, "Lei 7/2009", "anexo", "407", "1", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨1768, "Lei 7/2009", "anexo", "543", "", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨1769, "Lei 7/2009", "anexo", "545", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1770, "Lei 104/2009", "corpo", "17", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1771, "Lei 54/2010", "corpo", "66", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨1772, "Lei 54/2010", "corpo", "68", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1773, "Lei 54/2010", "corpo", "68", "3", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨1774, "Lei 64-B/2011", "decreto", "155", "2", "", "2012-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1775, "Lei 64-B/2011", "decreto", "155", "3", "", "2012-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1776, "Lei 64-B/2011", "decreto", "155", "1", "", "2012-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1777, "Lei 64-B/2011", "decreto", "155", "1", "f", "2012-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1778, "Lei 64-B/2011", "decreto", "155", "3", "", "2012-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1779, "Lei 64-B/2011", "decreto", "155", "1", "", "2012-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1780, "Lei 37/2011", "decreto", "33", "", "", "1900-01-01", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1781, "Lei 37/2011", "decreto", "34", "1", "", "1900-01-01", .other, 720, 3600, false, .alt, .days, 0, 1200⟩,
  ⟨1782, "Lei 37/2011", "decreto", "34", "3", "", "1900-01-01", .other, 1440, 4320, false, .alt, .days, 0, 1440⟩,
  ⟨1783, "Lei 37/2011", "decreto", "34", "4", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨1784, "Lei 40/2013", "corpo", "26", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1785, "Lei 83-C/2013", "decreto", "238", "2", "i", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨1786, "Lei 83-C/2013", "decreto", "238", "2", "ii", "1900-01-01", .amend, 0, 1800, false, .alt, .days, 0, 1200⟩,
  ⟨1787, "Lei 83-C/2013", "decreto", "238", "2", "iv", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 600⟩,
  ⟨1788, "Lei 83-C/2013", "decreto", "238", "2", "v", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 600⟩,
  ⟨1789, "Lei 83-C/2013", "decreto", "238", "2", "iii", "1900-01-01", .amend, 0, 0, false, .none, .days, 0, 1200⟩,
  ⟨1790, "Lei 83-C/2013", "decreto", "238", "2", "d", "1900-01-01", .amend, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨1791, "Lei 4/2013", "corpo", "1", "2", "", "1900-01-01", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨1792, "Lei 19/2013", "corpo", "2", "1", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1793, "Lei 19/2013", "corpo", "3", "1", "", "1900-01-01", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1794, "Lei 19/2013", "corpo", "3", "2", "", "1900-01-01", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1795, "Lei 34/2013", "decreto", "57", "1", "", "2019-09-06", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1796, "Lei 34/2013", "decreto", "57", "2", "", "2019-09-06", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨1797, "Lei 34/2013", "decreto", "57", "5", "", "2019-09-06", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨1798, "Lei 34/2013", "decreto", "57", "6", "", "2019-09-06", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1799, "Lei 82-B/2014", "corpo", "179", "", "i", "1900-01-01", .amend, 0, 1800, false, .alt, .days, 0, 500⟩,
  ⟨1800, "Lei 82-B/2014", "corpo", "226", "1", "", "1900-01-01", .amend, 360, 720, false, .alt, .days, 0, 240⟩,
  ⟨1801, "Lei 82-B/2014", "corpo", "226", "1", "", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1802, "Lei 82-B/2014", "corpo", "226", "3", "", "1900-01-01", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1803, "Lei 82-B/2014", "corpo", "226", "3", "", "1900-01-01", .amend, 0, 0, false, .none, .days, 240, 1200⟩,
  ⟨1804, "Lei 82-B/2014", "corpo", "248", "2", "i", "1900-01-01", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨1805, "Lei 82-B/2014", "corpo", "248", "2", "ii", "1900-01-01", .amend, 0, 1800, false, .alt, .days, 0, 1200⟩,
  ⟨1806, "Lei 82-B/2014", "corpo", "248", "2", "iv", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 600⟩,
  ⟨1807, "Lei 82-B/2014", "corpo", "248", "2", "v", "1900-01-01", .amend, 0, 720, false, .alt, .days, 0, 600⟩,
  ⟨1808, "Lei 82-B/2014", "corpo", "248", "2", "iii", "1900-01-01", .amend, 0, 0, false, .none, .days, 0, 1200⟩,
  ⟨1809, "Lei 82-B/2014", "corpo", "248", "2", "d", "1900-01-01", .amend, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨1810, "Lei 53/2015", "corpo", "54", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1811, "Lei 5/2015", "corpo", "25", "1", "", "1900-01-01", .other, 1080, 2880, false, .none, .none, 0, 0⟩,
  ⟨1812, "Lei 23-A/2015", "anexo", "200", "", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1813, "Lei 147/2015", "decreto", "5", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1814, "Lei 147/2015", "anexo", "356", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1815, "Lei 147/2015", "anexo3", "96-A", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1816, "Lei 26/2016", "corpo", "38", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1817, "Lei 83/2017", "decreto", "157", "1", "a", "2025-12-27", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1818, "Lei 83/2017", "decreto", "158", "1", "a", "2025-12-27", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1819, "Lei 83/2017", "decreto", "187", "", "", "1900-01-01", .amend, 0, 540, false, .alt, .days, 0, 120⟩,
  ⟨1820, "Lei 97/2017", "corpo", "28", "1", "", "2025-12-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1821, "Lei 97/2017", "corpo", "28", "3", "", "2025-12-24", .other, 1800, 2880, false, .none, .none, 0, 0⟩,
  ⟨1822, "Lei 97/2017", "corpo", "28", "4", "", "2025-12-24", .other, 180, 900, false, .none, .none, 0, 0⟩,
  ⟨1823, "Lei 35/2018", "anexo4", "378", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1824, "Lei 35/2018", "anexo4", "378", "2", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1825, "Lei 35/2018", "anexo4", "378", "3", "", "1900-01-01", .amend, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨1826, "Lei 35/2018", "anexo4", "378-A", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1827, "Lei 35/2018", "anexo4", "378-A", "2", "", "1900-01-01", .amend, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨1828, "Lei 35/2018", "anexo4", "379", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1829, "Lei 35/2018", "anexo4", "379", "2", "", "1900-01-01", .amend, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨1830, "Lei 35/2018", "anexo4", "379", "5", "", "1900-01-01", .amend, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨1831, "Lei 35/2018", "anexo4", "379-A", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1832, "Lei 35/2018", "anexo4", "379-A", "2", "", "1900-01-01", .amend, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨1833, "Lei 35/2018", "anexo4", "379-B", "1", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1834, "Lei 35/2018", "anexo4", "379-C", "", "", "1900-01-01", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1835, "Lei 35/2018", "anexo4", "379-E", "1", "", "1900-01-01", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1836, "Lei 35/2018", "anexo4", "379-E", "2", "", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1837, "Lei 35/2018", "anexo5", "200", "", "", "1900-01-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1838, "Lei 52/2019", "decreto", "18-A", "1", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1839, "Lei 52/2019", "decreto", "18-A", "2", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1840, "Lei 52/2019", "decreto", "18-A", "3", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨1841, "Lei 113/2019", "decreto", "2", "1", "", "1900-01-01", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1842, "Lei 113/2019", "decreto", "2", "2", "", "1900-01-01", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1843, "Lei 113/2019", "decreto", "2", "3", "", "1900-01-01", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1844, "Lei 113/2019", "decreto", "2", "3", "", "1900-01-01", .amend, 180, 1440, false, .alt, .days, 0, 600⟩,
  ⟨1845, "Lei 113/2019", "anexo", "27", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1846, "Lei 113/2019", "anexo", "28", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1847, "Lei 113/2019", "anexo", "29", "1", "", "1900-01-01", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨1848, "Lei 113/2019", "anexo", "29", "2", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1849, "Lei 113/2019", "anexo", "30", "1", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1850, "Lei 113/2019", "anexo", "31", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1851, "Lei 113/2019", "anexo", "32", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1852, "Lei 113/2019", "anexo", "32", "3", "", "1900-01-01", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨1853, "Lei 113/2019", "anexo", "33", "", "", "1900-01-01", .other, 180, 1440, false, .alt, .days, 0, 600⟩,
  ⟨1854, "Lei 27/2020", "anexo", "211", "1", "", "1900-01-01", .other, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨1855, "Lei 58/2020", "decreto", "12", "3", "", "1900-01-01", .amend, 0, 4320, false, .none, .none, 0, 0⟩,
  ⟨1856, "Lei 58/2020", "anexo2", "157", "1", "a", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1857, "Lei 58/2020", "anexo2", "158", "1", "a", "1900-01-01", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨1858, "Lei 58/2020", "anexo2", "187", "", "", "1900-01-01", .amend, 0, 540, false, .alt, .days, 0, 120⟩,
  ⟨1859, "Lei 68/2021", "corpo", "36", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨1860, "Lei 81/2021", "decreto", "57", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1861, "Lei 81/2021", "decreto", "58", "1", "", "1900-01-01", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨1862, "Lei 81/2021", "decreto", "59", "1", "", "1900-01-01", .other, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨1863, "Lei 18/2022", "anexo", "183", "1", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1864, "Lei 18/2022", "anexo", "183", "2", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1865, "Lei 18/2022", "anexo", "183", "3", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1866, "Lei 18/2022", "anexo", "184", "1", "", "1900-01-01", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨1867, "Lei 18/2022", "anexo", "184", "3", "", "1900-01-01", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1868, "Lei 18/2022", "anexo", "185", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1869, "Lei 18/2022", "anexo", "185", "2", "", "1900-01-01", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1870, "Lei 18/2022", "anexo", "185-A", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨1871, "Lei 18/2022", "anexo", "185-A", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨1872, "Lei 18/2022", "anexo", "185-A", "3", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨1873, "Lei 18/2022", "anexo", "185-A", "4", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1874, "Lei 18/2022", "anexo", "185-A", "5", "", "1900-01-01", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1875, "Lei 18/2022", "anexo", "186", "1", "", "1900-01-01", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨1876, "Lei 18/2022", "anexo", "186", "2", "", "1900-01-01", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨1877, "Lei 18/2022", "anexo", "187", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨1878, "Lei 23-A/2022", "anexo2", "200", "", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1879, "LO 4/2000", "corpo", "172", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1880, "LO 4/2000", "corpo", "173", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1881, "LO 4/2000", "corpo", "174", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1882, "LO 4/2000", "corpo", "174", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1883, "LO 4/2000", "corpo", "175", "1", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1884, "LO 4/2000", "corpo", "176", "", "", "1900-01-01", .other, 180, 1080, false, .alt, .days, 60, 360⟩,
  ⟨1885, "LO 4/2000", "corpo", "177", "2", "", "1900-01-01", .other, 0, 90, false, .alt, .general, 30, 0⟩,
  ⟨1886, "LO 4/2000", "corpo", "178", "", "", "1900-01-01", .other, 90, 720, false, .alt, .general, 100, 0⟩,
  ⟨1887, "LO 4/2000", "corpo", "179", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1888, "LO 4/2000", "corpo", "180", "", "a", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1889, "LO 4/2000", "corpo", "180", "", "b", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1890, "LO 4/2000", "corpo", "180", "", "c", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1891, "LO 4/2000", "corpo", "181", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1892, "LO 4/2000", "corpo", "182", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1893, "LO 4/2000", "corpo", "183", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1894, "LO 4/2000", "corpo", "184", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1895, "LO 4/2000", "corpo", "185", "", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1896, "LO 4/2000", "corpo", "186", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1897, "LO 4/2000", "corpo", "187", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1898, "LO 4/2000", "corpo", "188", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1899, "LO 4/2000", "corpo", "189", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1900, "LO 4/2000", "corpo", "190", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1901, "LO 4/2000", "corpo", "191", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1902, "LO 4/2000", "corpo", "192", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1903, "LO 4/2000", "corpo", "193", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1904, "LO 4/2000", "corpo", "194", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1905, "LO 4/2000", "corpo", "195", "1", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1906, "LO 4/2000", "corpo", "195", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1907, "LO 4/2000", "corpo", "196", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨1908, "LO 4/2000", "corpo", "197", "", "", "1900-01-01", .other, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨1909, "LO 4/2000", "corpo", "198", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1910, "LO 4/2000", "corpo", "199", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1911, "LO 4/2000", "corpo", "200", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1912, "LO 1/2001", "anexo", "168", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1913, "LO 1/2001", "anexo", "169", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1914, "LO 1/2001", "anexo", "170", "", "", "2020-08-22", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1915, "LO 1/2001", "anexo", "170", "2", "", "2020-08-22", .other, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨1916, "LO 1/2001", "anexo", "171", "", "", "1900-01-01", .other, 0, 0, false, .none, .days, 240, 240⟩,
  ⟨1917, "LO 1/2001", "anexo", "172", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1918, "LO 1/2001", "anexo", "173", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1919, "LO 1/2001", "anexo", "174", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1920, "LO 1/2001", "anexo", "174", "2", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1921, "LO 1/2001", "anexo", "175", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1922, "LO 1/2001", "anexo", "176", "", "", "1900-01-01", .other, 180, 1080, false, .alt, .days, 60, 360⟩,
  ⟨1923, "LO 1/2001", "anexo", "177", "2", "", "1900-01-01", .other, 0, 180, false, .alt, .general, 60, 0⟩,
  ⟨1924, "LO 1/2001", "anexo", "178", "", "", "1900-01-01", .other, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨1925, "LO 1/2001", "anexo", "179", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1926, "LO 1/2001", "anexo", "180", "", "a", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1927, "LO 1/2001", "anexo", "180", "", "b", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1928, "LO 1/2001", "anexo", "180", "", "c", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨1929, "LO 1/2001", "anexo", "181", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1930, "LO 1/2001", "anexo", "182", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1931, "LO 1/2001", "anexo", "183", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1932, "LO 1/2001", "anexo", "184", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1933, "LO 1/2001", "anexo", "185", "", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1934, "LO 1/2001", "anexo", "186", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1935, "LO 1/2001", "anexo", "187", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1936, "LO 1/2001", "anexo", "188", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1937, "LO 1/2001", "anexo", "189", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1938, "LO 1/2001", "anexo", "190", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1939, "LO 1/2001", "anexo", "191", "", "", "1900-01-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨1940, "LO 1/2001", "anexo", "192", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1941, "LO 1/2001", "anexo", "193", "1", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1942, "LO 1/2001", "anexo", "194", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1943, "LO 1/2001", "anexo", "195", "", "", "1900-01-01", .other, 0, 0, false, .none, .days, 0, 100⟩,
  ⟨1944, "LO 1/2001", "anexo", "196", "1", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1945, "LO 1/2001", "anexo", "196", "2", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 120, 120⟩,
  ⟨1946, "LO 1/2001", "anexo", "197", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1947, "LO 1/2001", "anexo", "198", "", "", "1900-01-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨1948, "LO 1/2001", "anexo", "199", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1949, "LO 1/2001", "anexo", "200", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1950, "LO 1/2001", "anexo", "201", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1951, "LO 1/2006", "decreto", "134", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1952, "LO 1/2006", "decreto", "135", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1953, "LO 1/2006", "decreto", "136", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1954, "LO 1/2006", "decreto", "141", "", "", "1900-01-01", .other, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨1955, "LO 1/2006", "decreto", "142", "", "", "1900-01-01", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨1956, "LO 1/2006", "decreto", "143", "", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1957, "LO 1/2006", "decreto", "145", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1958, "LO 1/2006", "decreto", "146", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1959, "LO 1/2006", "decreto", "147", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1960, "LO 1/2006", "decreto", "147", "2", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1961, "LO 1/2006", "decreto", "148", "2", "", "1900-01-01", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨1962, "LO 1/2006", "decreto", "149", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1963, "LO 1/2006", "decreto", "150", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1964, "LO 1/2006", "decreto", "151", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1965, "LO 1/2006", "decreto", "153", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1966, "LO 1/2006", "decreto", "154", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1967, "LO 1/2006", "decreto", "155", "2", "", "1900-01-01", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨1968, "LO 1/2006", "decreto", "156", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1969, "LO 1/2006", "decreto", "157", "1", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1970, "LO 1/2006", "decreto", "158", "1", "", "1900-01-01", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨1971, "LO 1/2006", "decreto", "159", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1972, "LO 1/2006", "decreto", "160", "", "", "1900-01-01", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨1973, "LO 1/2006", "decreto", "164-A", "", "", "2009-01-20", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1974, "LO 4/2014", "decreto", "1", "4", "", "1900-01-01", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1975, "LO 4/2014", "anexo", "5", "2", "", "1900-01-01", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨1976, "LO 4/2014", "anexo", "28", "4", "", "1900-01-01", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨1977, "LO 2/2014", "decreto", "3", "1", "", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1978, "LO 2/2014", "decreto", "3", "2", "", "1900-01-01", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨1979, "LO 2/2014", "decreto", "3", "4", "", "1900-01-01", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨1980, "LO 3/2026", "anexo", "130", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1981, "LO 3/2026", "anexo", "131", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1982, "LO 3/2026", "anexo", "132", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1983, "LO 3/2026", "anexo", "137", "", "", "1900-01-01", .other, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨1984, "LO 3/2026", "anexo", "138", "", "", "1900-01-01", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨1985, "LO 3/2026", "anexo", "139", "", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1986, "LO 3/2026", "anexo", "141", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1987, "LO 3/2026", "anexo", "142", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨1988, "LO 3/2026", "anexo", "143", "1", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1989, "LO 3/2026", "anexo", "143", "2", "", "1900-01-01", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨1990, "LO 3/2026", "anexo", "144", "2", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1991, "LO 3/2026", "anexo", "144", "3", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1992, "LO 3/2026", "anexo", "145", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1993, "LO 3/2026", "anexo", "146", "", "", "1900-01-01", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨1994, "LO 3/2026", "anexo", "147", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1995, "LO 3/2026", "anexo", "148", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1996, "LO 3/2026", "anexo", "149", "2", "", "1900-01-01", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨1997, "LO 3/2026", "anexo", "150", "", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨1998, "LO 3/2026", "anexo", "151", "", "", "1900-01-01", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨1999, "LO 3/2026", "anexo", "152", "1", "", "1900-01-01", .other, 180, 720, false, .cum, .money, 0, 0⟩
]

def frames5 : List Frame := [
  ⟨2000, "LO 3/2026", "anexo", "153", "1", "", "1900-01-01", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2001, "LO 3/2026", "anexo", "154", "", "", "1900-01-01", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2002, "LO 3/2026", "anexo", "155", "", "", "1900-01-01", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2003, "DL 42923/1960", "decreto", "37", "", "", "1960-04-14", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2004, "Portaria 17710/1960", "corpo", "", "", "", "1960-05-04", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2005, "DL 42979/1960", "decreto", "10", "", "a", "1960-05-16", .legacy, 3, 180, false, .cum, .general, 0, 0⟩,
  ⟨2006, "Portaria 18381/1961", "decreto", "31", "", "", "1961-04-05", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2007, "DL 44288/1962", "decreto", "101", "", "", "1962-04-20", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2008, "DL 44579/1962", "decreto", "2", "", "", "1962-09-19", .legacy, 0, 360, false, .cum, .general, 0, 0⟩,
  ⟨2009, "Decreto 44623/1962", "decreto", "62", "", "", "1962-10-10", .legacy, 15, 30, false, .none, .none, 0, 0⟩,
  ⟨2010, "Decreto 44623/1962", "decreto", "64", "", "", "1962-10-10", .legacy, 10, 40, false, .cum, .money, 0, 0⟩,
  ⟨2011, "Decreto 44623/1962", "decreto", "68", "", "", "1962-10-10", .legacy, 6, 20, false, .cum, .money, 0, 0⟩,
  ⟨2012, "Decreto 44623/1962", "decreto", "69", "", "", "1962-10-10", .legacy, 1, 30, false, .cum, .money, 0, 0⟩,
  ⟨2013, "Decreto 44623/1962", "decreto", "71", "", "", "1962-10-10", .legacy, 1, 30, false, .cum, .money, 0, 0⟩,
  ⟨2014, "Decreto 44623/1962", "decreto", "78", "", "", "1962-10-10", .legacy, 1, 10, false, .cum, .money, 0, 0⟩,
  ⟨2015, "Decreto 44623/1962", "decreto", "79", "", "", "1962-10-10", .legacy, 1, 15, false, .cum, .money, 0, 0⟩,
  ⟨2016, "Decreto 44763/1962", "decreto", "27", "", "", "1962-12-04", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2017, "Decreto 44763/1962", "decreto", "29", "", "", "1962-12-04", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2018, "Decreto 44763/1962", "decreto", "30", "", "", "1962-12-04", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2019, "DL 45279/1963", "decreto", "17", "", "a", "1963-09-30", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2020, "DL 45279/1963", "decreto", "18", "", "a", "1963-09-30", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2021, "DL 45438/1963", "decreto", "2", "", "", "1963-12-14", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2022, "Portaria 20541/1964", "corpo", "", "", "", "1964-04-27", .legacy, 10, 40, false, .cum, .money, 0, 0⟩,
  ⟨2023, "DL 46206/1965", "decreto", "4", "", "a", "1965-02-27", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2024, "Portaria 21542/1965", "corpo", "", "", "", "1965-09-20", .legacy, 10, 40, false, .cum, .money, 0, 0⟩,
  ⟨2025, "DL 46829/1966", "decreto", "15", "", "", "1966-01-05", .legacy, 3, 720, false, .none, .none, 0, 0⟩,
  ⟨2026, "DL 46980/1966", "decreto", "197", "", "", "1966-04-27", .legacy, 0, 360, false, .cum, .general, 0, 0⟩,
  ⟨2027, "Decreto 47070/1966", "decreto", "46", "", "", "1966-07-04", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2028, "Decreto 47070/1966", "decreto", "46", "", "", "1966-07-04", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2029, "DL 47226/1966", "decreto", "5", "", "", "1966-09-30", .legacy, 30, 180, false, .cum, .money, 0, 0⟩,
  ⟨2030, "DL 47226/1966", "decreto", "7", "", "", "1966-09-30", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2031, "Decreto 47326/1966", "decreto", "82", "", "", "1966-11-21", .legacy, 1, 8, false, .none, .none, 0, 0⟩,
  ⟨2032, "DL 47595/1967", "decreto", "41", "", "", "1967-03-20", .legacy, 0, 10, false, .none, .none, 0, 0⟩,
  ⟨2033, "DL 47702/1967", "decreto", "1", "", "", "1967-05-15", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2034, "DL 47727/1967", "decreto", "101", "", "", "1967-05-23", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2035, "Lei 2132/1967", "corpo", "", "", "a", "1967-05-26", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2036, "Lei 2132/1967", "corpo", "", "", "", "1967-05-26", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2037, "Lei 2132/1967", "corpo", "", "", "", "1967-05-26", .legacy, 30, 180, false, .cum, .money, 0, 0⟩,
  ⟨2038, "Decreto 47847/1967", "decreto", "205", "", "", "1967-08-14", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2039, "Decreto 47847/1967", "decreto", "210", "", "", "1967-08-14", .legacy, 30, 180, false, .cum, .money, 0, 0⟩,
  ⟨2040, "Decreto 47847/1967", "decreto", "212", "", "", "1967-08-14", .legacy, 0, 30, false, .cum, .money, 0, 0⟩,
  ⟨2041, "Decreto 47847/1967", "decreto", "213", "", "", "1967-08-14", .legacy, 0, 15, false, .cum, .money, 0, 0⟩,
  ⟨2042, "Decreto 47847/1967", "decreto", "214", "", "", "1967-08-14", .legacy, 30, 90, false, .cum, .money, 0, 0⟩,
  ⟨2043, "Decreto 47847/1967", "decreto", "215", "", "a", "1967-08-14", .legacy, 0, 10, false, .cum, .money, 0, 0⟩,
  ⟨2044, "Decreto 47847/1967", "decreto", "216", "", "", "1967-08-14", .legacy, 0, 15, false, .cum, .money, 0, 0⟩,
  ⟨2045, "Decreto 46847/1967", "decreto", "205", "", "", "1967-08-14", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2046, "Decreto 46847/1967", "decreto", "210", "", "", "1967-08-14", .legacy, 30, 180, false, .cum, .money, 0, 0⟩,
  ⟨2047, "Decreto 46847/1967", "decreto", "212", "", "", "1967-08-14", .legacy, 0, 30, false, .cum, .money, 0, 0⟩,
  ⟨2048, "Decreto 46847/1967", "decreto", "213", "", "", "1967-08-14", .legacy, 0, 15, false, .cum, .money, 0, 0⟩,
  ⟨2049, "Decreto 46847/1967", "decreto", "214", "", "", "1967-08-14", .legacy, 30, 90, false, .cum, .money, 0, 0⟩,
  ⟨2050, "Decreto 46847/1967", "decreto", "215", "", "a", "1967-08-14", .legacy, 0, 10, false, .cum, .money, 0, 0⟩,
  ⟨2051, "Decreto 46847/1967", "decreto", "216", "", "", "1967-08-14", .legacy, 0, 15, false, .cum, .money, 0, 0⟩,
  ⟨2052, "DL 48456/1968", "decreto", "2", "", "", "1968-06-26", .legacy, 0, 60, false, .none, .none, 0, 0⟩,
  ⟨2053, "DL 48462/1968", "decreto", "2", "", "", "1968-07-02", .legacy, 90, 360, false, .cum, .general, 0, 0⟩,
  ⟨2054, "Decreto 48575/1968", "decreto", "25", "", "", "1968-09-12", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2055, "DL 49040/1969", "decreto", "1", "", "", "1969-06-04", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2056, "Decreto 49303/1969", "decreto", "2", "", "", "1969-10-14", .legacy, 0, 0, false, .none, .days, 5, 30⟩,
  ⟨2057, "DL 49400/1969", "decreto", "3", "", "a", "1969-11-24", .legacy, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2058, "DL 49400/1969", "decreto", "3", "", "b", "1969-11-24", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2059, "DL 30/1970", "decreto", "460", "", "", "1970-01-16", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2060, "Lei 1/1970", "decreto", "8", "", "", "1970-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2061, "Lei 1/1970", "decreto", "8", "", "", "1970-02-20", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2062, "DL 204/1970", "decreto", "1", "", "h", "1970-05-12", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2063, "Portaria 340/1970", "decreto", "1", "", "h", "1970-07-07", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2064, "Decreto 424/1970", "decreto", "46", "", "", "1970-09-04", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2065, "Decreto 424/1970", "decreto", "46", "", "", "1970-09-04", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2066, "Portaria 517/1970", "decreto", "56", "", "", "1970-10-16", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2067, "Portaria 517/1970", "decreto", "58", "", "", "1970-10-16", .legacy, 90, 360, false, .none, .none, 0, 0⟩,
  ⟨2068, "DL 14/1971", "decreto", "2", "", "", "1971-01-23", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2069, "Decreto 183/1971", "decreto", "20", "", "", "1971-05-05", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2070, "DL 263/1971", "decreto", "21", "", "", "1971-06-18", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨2071, "Portaria 350/1971", "corpo", "", "", "", "1971-06-30", .legacy, 1, 10, false, .cum, .money, 0, 0⟩,
  ⟨2072, "Decreto 417/1971", "decreto", "2", "", "", "1971-09-29", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2073, "Lei 5/1971", "corpo", "", "", "", "1971-11-05", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2074, "Lei 5/1971", "corpo", "", "", "b", "1971-11-05", .amend, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2075, "Lei 5/1971", "corpo", "", "", "c", "1971-11-05", .amend, 0, 90, false, .cum, .general, 0, 0⟩,
  ⟨2076, "DL 521/1971", "decreto", "32", "", "", "1971-11-24", .legacy, 0, 360, false, .cum, .general, 0, 0⟩,
  ⟨2077, "DL 1/1972", "decreto", "57", "", "", "1972-01-03", .legacy, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2078, "DL 1/1972", "decreto", "107", "", "", "1972-01-03", .legacy, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2079, "DL 105/1972", "decreto", "15", "", "a", "1972-03-30", .legacy, 90, 360, false, .cum, .general, 0, 0⟩,
  ⟨2080, "DL 105/1972", "decreto", "15", "", "b", "1972-03-30", .legacy, 180, 720, false, .cum, .general, 0, 0⟩,
  ⟨2081, "DL 150/1972", "decreto", "111", "", "", "1972-05-05", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2082, "DL 150/1972", "decreto", "114", "", "a", "1972-05-05", .legacy, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2083, "DL 150/1972", "decreto", "114", "", "e", "1972-05-05", .legacy, 0, 720, false, .cum, .general, 0, 0⟩,
  ⟨2084, "DL 150/1972", "decreto", "114", "", "f", "1972-05-05", .legacy, 0, 90, false, .cum, .general, 0, 0⟩,
  ⟨2085, "DL 184/1972", "decreto", "127", "", "", "1972-05-31", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2086, "Decreto 486/1972", "decreto", "46", "", "", "1972-12-02", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2087, "Decreto 486/1972", "decreto", "46", "", "", "1972-12-02", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2088, "DL 507/1972", "decreto", "2", "", "", "1972-12-12", .legacy, 0, 60, false, .none, .none, 0, 0⟩,
  ⟨2089, "DL 507/1972", "decreto", "4", "", "", "1972-12-12", .legacy, 0, 60, false, .cum, .money, 0, 0⟩,
  ⟨2090, "DL 507/1972", "decreto", "5", "", "", "1972-12-12", .legacy, 0, 270, false, .cum, .money, 0, 0⟩,
  ⟨2091, "DL 507/1972", "decreto", "5", "", "", "1972-12-12", .legacy, 120, 720, false, .cum, .money, 0, 0⟩,
  ⟨2092, "DL 507/1972", "decreto", "5", "", "", "1972-12-12", .legacy, 0, 120, false, .cum, .money, 0, 0⟩,
  ⟨2093, "DL 507/1972", "decreto", "12", "", "", "1972-12-12", .legacy, 8, 60, false, .none, .none, 0, 0⟩,
  ⟨2094, "Decreto 13/1973", "decreto", "63", "", "", "1973-01-12", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2095, "DL 340/1973", "decreto", "14", "", "", "1973-07-06", .legacy, 3, 360, false, .cum, .general, 0, 0⟩,
  ⟨2096, "DL 340/1973", "decreto", "17", "", "a", "1973-07-06", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2097, "DL 340/1973", "decreto", "18", "", "a", "1973-07-06", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2098, "DL 340/1973", "decreto", "18", "", "b", "1973-07-06", .legacy, 3, 360, false, .cum, .general, 0, 0⟩,
  ⟨2099, "Decreto 492/1973", "decreto", "79", "", "", "1973-10-04", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2100, "DL 555/1973", "decreto", "41", "", "b", "1973-10-26", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2101, "DL 607/1973", "decreto", "1", "", "f", "1973-11-14", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2102, "DL 687/1973", "decreto", "4", "", "", "1973-12-21", .legacy, 3, 720, false, .none, .none, 0, 0⟩,
  ⟨2103, "DL 181/1974", "decreto", "1", "", "", "1974-05-02", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2104, "DL 217/1974", "decreto", "16", "", "", "1974-05-27", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2105, "DL 217/1974", "decreto", "16", "", "", "1974-05-27", .legacy, 90, 180, false, .cum, .general, 0, 0⟩,
  ⟨2106, "DL 282/1974", "decreto", "1", "", "", "1974-06-26", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2107, "DL 282/1974", "decreto", "1", "", "", "1974-06-26", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2108, "DL 369/1974", "decreto", "30", "", "", "1974-08-19", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2109, "DL 532/1974", "decreto", "1", "", "d", "1974-10-09", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2110, "DL 621-C/1974", "decreto", "124", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2111, "DL 621-C/1974", "decreto", "125", "", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2112, "DL 621-C/1974", "decreto", "126", "", "", "1974-11-15", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2113, "DL 621-C/1974", "decreto", "128", "", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2114, "DL 621-C/1974", "decreto", "129", "", "", "1974-11-15", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨2115, "DL 621-C/1974", "decreto", "130", "", "", "1974-11-15", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2116, "DL 621-C/1974", "decreto", "131", "", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2117, "DL 621-C/1974", "decreto", "132", "1", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2118, "DL 621-C/1974", "decreto", "133", "", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2119, "DL 621-C/1974", "decreto", "134", "1", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2120, "DL 621-C/1974", "decreto", "134", "2", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2121, "DL 621-C/1974", "decreto", "135", "", "", "1974-11-15", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2122, "DL 621-C/1974", "decreto", "136", "1", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2123, "DL 621-C/1974", "decreto", "137", "4", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2124, "DL 621-C/1974", "decreto", "138", "1", "", "1974-11-15", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2125, "DL 621-C/1974", "decreto", "139", "2", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2126, "DL 621-C/1974", "decreto", "140", "", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2127, "DL 621-C/1974", "decreto", "141", "", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2128, "DL 621-C/1974", "decreto", "142", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2129, "DL 621-C/1974", "decreto", "143", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2130, "DL 621-C/1974", "decreto", "144", "1", "", "1974-11-15", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2131, "DL 621-C/1974", "decreto", "145", "1", "", "1974-11-15", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2132, "DL 621-C/1974", "decreto", "146", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2133, "DL 621-C/1974", "decreto", "147", "", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2134, "DL 621-C/1974", "decreto", "148", "1", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2135, "DL 621-C/1974", "decreto", "149", "2", "", "1974-11-15", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2136, "DL 621-C/1974", "decreto", "150", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2137, "DL 621-C/1974", "decreto", "151", "1", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2138, "DL 621-C/1974", "decreto", "152", "1", "", "1974-11-15", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2139, "DL 621-C/1974", "decreto", "152", "2", "", "1974-11-15", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2140, "DL 621-C/1974", "decreto", "153", "", "", "1974-11-15", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2141, "DL 621-C/1974", "decreto", "154", "", "", "1974-11-15", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2142, "DL 621-C/1974", "decreto", "155", "1", "", "1974-11-15", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2143, "DL 621-C/1974", "decreto", "155", "3", "", "1974-11-15", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨2144, "DL 621-C/1974", "decreto", "156", "", "", "1974-11-15", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2145, "DL 621-C/1974", "decreto", "158", "", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2146, "DL 621-A/1974", "decreto", "50", "1", "", "1974-11-15", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2147, "DL 621-A/1974", "decreto", "50", "2", "", "1974-11-15", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨2148, "DL 621-A/1974", "decreto", "52", "1", "", "1974-11-15", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2149, "DL 621-A/1974", "decreto", "52", "2", "", "1974-11-15", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨2150, "DL 621-A/1974", "decreto", "53", "1", "", "1974-11-15", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2151, "DL 621-A/1974", "decreto", "53", "2", "", "1974-11-15", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2152, "DL 621-A/1974", "decreto", "56", "1", "", "1974-11-15", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2153, "DL 73-A/1975", "decreto", "102", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2154, "DL 73-A/1975", "decreto", "103", "", "", "1975-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2155, "DL 73-A/1975", "decreto", "104", "1", "", "1975-02-20", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2156, "DL 73-A/1975", "decreto", "104", "2", "", "1975-02-20", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2157, "DL 73-A/1975", "decreto", "105", "", "", "1975-02-20", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2158, "DL 73-A/1975", "decreto", "106", "", "", "1975-02-20", .legacy, 3, 180, false, .cum, .money, 0, 0⟩,
  ⟨2159, "DL 73-A/1975", "decreto", "107", "2", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2160, "DL 73-A/1975", "decreto", "108", "", "", "1975-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2161, "DL 73-A/1975", "decreto", "109", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2162, "DL 73-A/1975", "decreto", "110", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2163, "DL 73-A/1975", "decreto", "111", "1", "", "1975-02-20", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2164, "DL 73-A/1975", "decreto", "112", "1", "", "1975-02-20", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2165, "DL 73-A/1975", "decreto", "113", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2166, "DL 73-A/1975", "decreto", "114", "", "", "1975-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2167, "DL 73-A/1975", "decreto", "115", "1", "", "1975-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2168, "DL 73-A/1975", "decreto", "116", "2", "", "1975-02-20", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2169, "DL 73-A/1975", "decreto", "117", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2170, "DL 73-A/1975", "decreto", "118", "1", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2171, "DL 73-A/1975", "decreto", "119", "1", "", "1975-02-20", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2172, "DL 73-A/1975", "decreto", "119", "2", "", "1975-02-20", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2173, "DL 73-A/1975", "decreto", "120", "", "", "1975-02-20", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2174, "DL 73-A/1975", "decreto", "121", "", "", "1975-02-20", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2175, "DL 73-A/1975", "decreto", "122", "1", "", "1975-02-20", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2176, "DL 73-A/1975", "decreto", "122", "3", "", "1975-02-20", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨2177, "DL 73-A/1975", "decreto", "123", "", "", "1975-02-20", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2178, "DL 73-A/1975", "decreto", "125", "", "", "1975-02-20", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2179, "DL 93-A/1975", "decreto", "34", "", "", "1975-02-28", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2180, "DL 137-C/1975", "decreto", "156", "", "", "1975-03-17", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2181, "DL 188-A/1975", "decreto", "139", "3", "", "1975-04-08", .legacy, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2182, "DL 211/1975", "decreto", "20", "", "", "1975-04-19", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2183, "DL 211/1975", "decreto", "20", "", "a", "1975-04-19", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2184, "DL 211/1975", "decreto", "20", "", "c", "1975-04-19", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2185, "DL 222-B/1975", "decreto", "16", "", "", "1975-05-12", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2186, "Lei 8/1975", "decreto", "3", "", "", "1975-07-25", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2187, "DL 566/1975", "decreto", "6", "", "", "1975-10-03", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2188, "DL 706/1975", "decreto", "25", "", "", "1975-12-19", .legacy, 90, 1080, false, .cum, .general, 0, 0⟩,
  ⟨2189, "DL 281-A/1976", "decreto", "1", "", "", "1976-04-19", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2190, "DL 349/1976", "decreto", "5", "", "a", "1976-05-13", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2191, "DL 376/1976", "decreto", "1", "", "", "1976-05-19", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2192, "DL 445-A/1976", "decreto", "132", "", "", "1976-06-04", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2193, "DL 462-A/1976", "decreto", "2", "4", "", "1976-06-09", .amend, 720, 2880, true, .cum, .money, 0, 0⟩,
  ⟨2194, "DL 462-A/1976", "decreto", "2", "4", "", "1976-06-09", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2195, "DL 462-A/1976", "decreto", "2", "4", "", "1976-06-09", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2196, "DL 625/1976", "decreto", "411", "", "", "1976-07-28", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2197, "DL 625/1976", "decreto", "411", "", "", "1976-07-28", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2198, "DL 625/1976", "decreto", "411", "", "", "1976-07-28", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2199, "DL 625/1976", "decreto", "411", "", "", "1976-07-28", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2200, "DL 701-B/1976", "decreto", "108", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2201, "DL 701-B/1976", "decreto", "109", "", "", "1976-09-29", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2202, "DL 701-B/1976", "decreto", "110", "", "", "1976-09-29", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2203, "DL 701-B/1976", "decreto", "112", "", "", "1976-09-29", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨2204, "DL 701-B/1976", "decreto", "113", "", "", "1976-09-29", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2205, "DL 701-B/1976", "decreto", "114", "", "", "1976-09-29", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2206, "DL 701-B/1976", "decreto", "115", "", "", "1976-09-29", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2207, "DL 701-B/1976", "decreto", "116", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2208, "DL 701-B/1976", "decreto", "117", "", "", "1976-09-29", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2209, "DL 701-B/1976", "decreto", "118", "", "", "1976-09-29", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2210, "DL 701-B/1976", "decreto", "120", "", "", "1976-09-29", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2211, "DL 701-B/1976", "decreto", "122", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2212, "DL 701-B/1976", "decreto", "123", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2213, "DL 701-B/1976", "decreto", "124", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2214, "DL 701-B/1976", "decreto", "125", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2215, "DL 701-B/1976", "decreto", "126", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2216, "DL 701-B/1976", "decreto", "127", "", "", "1976-09-29", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2217, "DL 701-B/1976", "decreto", "128", "", "", "1976-09-29", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2218, "DL 701-B/1976", "decreto", "129", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2219, "DL 701-B/1976", "decreto", "130", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2220, "DL 701-B/1976", "decreto", "131", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2221, "DL 701-B/1976", "decreto", "132", "", "", "1976-09-29", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2222, "DL 701-B/1976", "decreto", "133", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2223, "DL 701-B/1976", "decreto", "134", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2224, "DL 701-B/1976", "decreto", "135", "", "", "1976-09-29", .legacy, 180, 360, false, .none, .none, 0, 0⟩,
  ⟨2225, "DL 701-B/1976", "decreto", "135", "", "", "1976-09-29", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2226, "DL 701-B/1976", "decreto", "136", "", "", "1976-09-29", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2227, "DL 701-B/1976", "decreto", "137", "", "", "1976-09-29", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2228, "DL 701-B/1976", "decreto", "138", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2229, "DL 701-B/1976", "decreto", "138", "", "", "1976-09-29", .legacy, 0, 90, false, .cum, .money, 0, 0⟩,
  ⟨2230, "DL 701-B/1976", "decreto", "138", "", "", "1976-09-29", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2231, "DL 701-B/1976", "decreto", "139", "", "", "1976-09-29", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2232, "DL 701-B/1976", "decreto", "141", "", "", "1976-09-29", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2233, "Lei 1/1977", "decreto", "5", "", "a", "1977-01-12", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2234, "Lei 1/1977", "decreto", "5", "", "a", "1977-01-12", .legacy, 1440, 2880, true, .none, .none, 0, 0⟩,
  ⟨2235, "Lei 1/1977", "decreto", "5", "", "b", "1977-01-12", .legacy, 1440, 2880, true, .none, .none, 0, 0⟩,
  ⟨2236, "Lei 1/1977", "decreto", "5", "", "b", "1977-01-12", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2237, "Lei 1/1977", "decreto", "5", "", "c", "1977-01-12", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2238, "Lei 1/1977", "decreto", "5", "", "a", "1977-01-12", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2239, "Lei 15/1977", "decreto", "1", "", "", "1977-02-24", .legacy, 180, 1080, false, .cum, .general, 0, 0⟩,
  ⟨2240, "Lei 15/1977", "decreto", "1", "", "", "1977-02-24", .legacy, 180, 720, false, .cum, .general, 0, 0⟩,
  ⟨2241, "Lei 15/1977", "decreto", "1", "", "", "1977-02-24", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2242, "Lei 15/1977", "decreto", "1", "", "", "1977-02-24", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2243, "DL 75-P/1977", "decreto", "28", "", "", "1977-02-28", .legacy, 3, 720, false, .cum, .general, 0, 0⟩,
  ⟨2244, "DL 141/1977", "decreto", "46", "", "a", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2245, "DL 141/1977", "decreto", "56", "", "", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2246, "DL 141/1977", "decreto", "56", "", "", "1977-04-09", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2247, "DL 141/1977", "decreto", "58", "", "", "1977-04-09", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2248, "DL 141/1977", "decreto", "68", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2249, "DL 141/1977", "decreto", "72", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2250, "DL 141/1977", "decreto", "72", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2251, "DL 141/1977", "decreto", "72", "", "", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2252, "DL 141/1977", "decreto", "73", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2253, "DL 141/1977", "decreto", "73", "", "b", "1977-04-09", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2254, "DL 141/1977", "decreto", "74", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2255, "DL 141/1977", "decreto", "82", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2256, "DL 141/1977", "decreto", "82", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2257, "DL 141/1977", "decreto", "83", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2258, "DL 141/1977", "decreto", "98", "", "", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2259, "DL 141/1977", "decreto", "100", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2260, "DL 141/1977", "decreto", "100", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2261, "DL 141/1977", "decreto", "101", "", "", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2262, "DL 141/1977", "decreto", "106", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2263, "DL 141/1977", "decreto", "112", "", "", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2264, "DL 141/1977", "decreto", "115", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2265, "DL 141/1977", "decreto", "117", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2266, "DL 141/1977", "decreto", "119", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2267, "DL 141/1977", "decreto", "119", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2268, "DL 141/1977", "decreto", "120", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2269, "DL 141/1977", "decreto", "121", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2270, "DL 141/1977", "decreto", "122", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2271, "DL 141/1977", "decreto", "123", "", "a", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2272, "DL 141/1977", "decreto", "162", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2273, "DL 141/1977", "decreto", "162", "", "b", "1977-04-09", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2274, "DL 141/1977", "decreto", "162", "", "c", "1977-04-09", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2275, "DL 141/1977", "decreto", "162", "", "", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2276, "DL 141/1977", "decreto", "162", "", "", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2277, "DL 141/1977", "decreto", "162", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2278, "DL 141/1977", "decreto", "163", "", "a", "1977-04-09", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2279, "DL 141/1977", "decreto", "163", "", "b", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2280, "DL 141/1977", "decreto", "163", "", "c", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2281, "DL 141/1977", "decreto", "167", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2282, "DL 141/1977", "decreto", "169", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2283, "DL 141/1977", "decreto", "172", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2284, "DL 141/1977", "decreto", "173", "", "", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2285, "DL 141/1977", "decreto", "174", "", "", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2286, "DL 141/1977", "decreto", "175", "", "", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2287, "DL 141/1977", "decreto", "175", "", "", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2288, "DL 141/1977", "decreto", "176", "", "", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2289, "DL 141/1977", "decreto", "177", "", "a", "1977-04-09", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2290, "DL 141/1977", "decreto", "177", "", "b", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2291, "DL 141/1977", "decreto", "178", "", "a", "1977-04-09", .legacy, 8640, 10080, true, .none, .none, 0, 0⟩,
  ⟨2292, "DL 141/1977", "decreto", "178", "", "b", "1977-04-09", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2293, "DL 141/1977", "decreto", "181", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2294, "DL 141/1977", "decreto", "188", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2295, "DL 141/1977", "decreto", "191", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2296, "DL 141/1977", "decreto", "193", "", "a", "1977-04-09", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2297, "DL 141/1977", "decreto", "193", "", "b", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2298, "DL 141/1977", "decreto", "193", "", "c", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2299, "DL 141/1977", "decreto", "193", "", "d", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2300, "DL 141/1977", "decreto", "195", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2301, "DL 141/1977", "decreto", "198", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2302, "DL 141/1977", "decreto", "199", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2303, "DL 141/1977", "decreto", "201", "", "a", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2304, "DL 141/1977", "decreto", "201", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2305, "DL 141/1977", "decreto", "201", "", "c", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2306, "DL 141/1977", "decreto", "203", "", "a", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2307, "DL 141/1977", "decreto", "203", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2308, "DL 141/1977", "decreto", "203", "", "c", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2309, "DL 141/1977", "decreto", "204", "", "a", "1977-04-09", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2310, "DL 141/1977", "decreto", "204", "", "b", "1977-04-09", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2311, "DL 141/1977", "decreto", "204", "", "c", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2312, "DL 141/1977", "decreto", "363", "", "", "1977-04-09", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2313, "DL 294/1977", "decreto", "16", "", "", "1977-07-20", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2314, "Lei 58/1977", "decreto", "1", "", "a", "1977-08-05", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2315, "Lei 65/1977", "decreto", "15", "", "", "1977-08-26", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2316, "DL 439-C/1977", "decreto", "2", "2", "", "1977-10-25", .legacy, 3, 180, false, .cum, .general, 0, 0⟩,
  ⟨2317, "Resolução 277/1977", "corpo", "", "", "", "1977-10-28", .amend, 3601, 4320, true, .none, .none, 0, 0⟩,
  ⟨2318, "Resolução 21/1978", "corpo", "", "", "", "1978-02-27", .amend, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2319, "Lei 64/1978", "decreto", "5", "1", "", "1978-10-06", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2320, "Lei 64/1978", "decreto", "5", "4", "", "1978-10-06", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2321, "Lei 68/1978", "decreto", "42", "", "", "1978-10-16", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2322, "Lei 69/1978", "decreto", "54", "", "", "1978-11-03", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2323, "Lei 69/1978", "decreto", "59", "1", "", "1978-11-03", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2324, "Lei 69/1978", "decreto", "59", "2", "", "1978-11-03", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2325, "DL 412/1978", "decreto", "17", "1", "", "1978-12-20", .legacy, 90, 360, false, .none, .none, 0, 0⟩,
  ⟨2326, "Portaria 774/1978", "corpo", "", "28", "", "1978-12-30", .legacy, 1, 10, false, .cum, .money, 0, 0⟩,
  ⟨2327, "DL 138/1979", "decreto", "25", "1", "", "1979-05-18", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2328, "DL 302/1979", "decreto", "42", "", "", "1979-08-18", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2329, "DL 359/1979", "decreto", "72", "3", "", "1979-08-31", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2330, "DL 359/1979", "decreto", "76", "2", "", "1979-08-31", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2331, "Lei 61/1979", "decreto", "3", "1", "", "1979-09-18", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2332, "Lei 75/1979", "decreto", "30", "1", "", "1979-11-29", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2333, "DRg 3/1980/A", "decreto", "6", "", "d", "1980-02-07", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2334, "Lei 41/1980", "decreto", "7", "1", "", "1980-08-12", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2335, "Lei 3/1981", "decreto", "1", "", "h", "1981-03-13", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2336, "Lei 3/1981", "decreto", "1", "", "l", "1981-03-13", .legacy, 0, 270, false, .cumOpt, .general, 0, 0⟩,
  ⟨2337, "Lei 3/1981", "decreto", "2", "1", "a", "1981-03-13", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2338, "Lei 3/1981", "decreto", "2", "1", "b", "1981-03-13", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2339, "Portaria 331-I/1981", "corpo", "", "2", "", "1981-04-06", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2340, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2341, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 4320, 5760, true, .none, .none, 0, 0⟩,
  ⟨2342, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2343, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2344, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2345, "Lei 24/1981", "decreto", "1", "", "", "1981-08-20", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2346, "Lei 24/1981", "decreto", "2", "", "", "1981-08-20", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2347, "Lei 24/1981", "decreto", "2", "", "", "1981-08-20", .legacy, 7200, 8640, true, .none, .none, 0, 0⟩,
  ⟨2348, "Lei 24/1981", "decreto", "2", "", "", "1981-08-20", .legacy, 5760, 7200, true, .none, .none, 0, 0⟩,
  ⟨2349, "Lei 24/1981", "decreto", "4", "", "", "1981-08-20", .legacy, 2880, 4320, true, .none, .none, 0, 0⟩,
  ⟨2350, "Lei 25/1981", "decreto", "6", "", "", "1981-08-21", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2351, "Portaria 768/1981", "corpo", "", "", "", "1981-09-07", .amend, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2352, "DRg 8/1982/A", "decreto", "5", "", "b", "1982-06-14", .legacy, 0, 30, false, .none, .none, 0, 0⟩,
  ⟨2353, "Lei 17/1982", "decreto", "2", "", "p", "1982-07-02", .legacy, 0, 180, false, .cumOpt, .general, 0, 0⟩,
  ⟨2354, "Lei 17/1982", "decreto", "2", "", "q", "1982-07-02", .legacy, 0, 360, false, .cumOpt, .general, 0, 0⟩,
  ⟨2355, "DL 259/1982", "decreto", "13", "2", "", "1982-07-06", .legacy, 90, 180, false, .cum, .money, 0, 0⟩,
  ⟨2356, "DL 400/1982", "decreto", "5", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2357, "DL 400/1982", "decreto", "74", "1", "d", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2358, "DL 400/1982", "decreto", "131", "", "", "1982-09-23", .legacy, 2880, 5760, false, .none, .none, 0, 0⟩,
  ⟨2359, "DL 400/1982", "decreto", "132", "1", "", "1982-09-23", .legacy, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨2360, "DL 400/1982", "decreto", "133", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2361, "DL 400/1982", "decreto", "134", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2362, "DL 400/1982", "decreto", "135", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2363, "DL 400/1982", "decreto", "135", "2", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2364, "DL 400/1982", "decreto", "136", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2365, "DL 400/1982", "decreto", "137", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2366, "DL 400/1982", "decreto", "138", "1", "", "1982-09-23", .legacy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2367, "DL 400/1982", "decreto", "138", "4", "", "1982-09-23", .legacy, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨2368, "DL 400/1982", "decreto", "139", "", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2369, "DL 400/1982", "decreto", "140", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2370, "DL 400/1982", "decreto", "140", "3", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2371, "DL 400/1982", "decreto", "142", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 180⟩,
  ⟨2372, "DL 400/1982", "decreto", "143", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2373, "DL 400/1982", "decreto", "144", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2374, "DL 400/1982", "decreto", "145", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2375, "DL 400/1982", "decreto", "145", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2376, "DL 400/1982", "decreto", "145", "2", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2377, "DL 400/1982", "decreto", "146", "1", "", "1982-09-23", .legacy, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2378, "DL 400/1982", "decreto", "146", "2", "", "1982-09-23", .legacy, 1080, 3240, false, .none, .none, 0, 0⟩,
  ⟨2379, "DL 400/1982", "decreto", "146", "3", "", "1982-09-23", .legacy, 2160, 4320, false, .none, .none, 0, 0⟩,
  ⟨2380, "DL 400/1982", "decreto", "147", "1", "a", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨2381, "DL 400/1982", "decreto", "147", "1", "b", "1982-09-23", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2382, "DL 400/1982", "decreto", "147", "1", "c", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2383, "DL 400/1982", "decreto", "148", "1", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨2384, "DL 400/1982", "decreto", "148", "3", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2385, "DL 400/1982", "decreto", "150", "2", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2386, "DL 400/1982", "decreto", "151", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2387, "DL 400/1982", "decreto", "152", "1", "a", "1982-09-23", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2388, "DL 400/1982", "decreto", "152", "1", "b", "1982-09-23", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨2389, "DL 400/1982", "decreto", "152", "1", "e", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2390, "DL 400/1982", "decreto", "153", "1", "", "1982-09-23", .legacy, 180, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2391, "DL 400/1982", "decreto", "154", "", "", "1982-09-23", .legacy, 180, 1440, false, .cum, .days, 0, 120⟩,
  ⟨2392, "DL 400/1982", "decreto", "154", "", "", "1982-09-23", .legacy, 1080, 3240, false, .cum, .days, 0, 250⟩,
  ⟨2393, "DL 400/1982", "decreto", "155", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2394, "DL 400/1982", "decreto", "156", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 180⟩,
  ⟨2395, "DL 400/1982", "decreto", "157", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2396, "DL 400/1982", "decreto", "158", "1", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2397, "DL 400/1982", "decreto", "158", "4", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2398, "DL 400/1982", "decreto", "160", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2399, "DL 400/1982", "decreto", "161", "1", "", "1982-09-23", .legacy, 2880, 5400, false, .none, .none, 0, 0⟩
]

def frames6 : List Frame := [
  ⟨2400, "DL 400/1982", "decreto", "162", "1", "", "1982-09-23", .legacy, 1440, 2880, false, .none, .none, 0, 0⟩,
  ⟨2401, "DL 400/1982", "decreto", "162", "2", "", "1982-09-23", .legacy, 1440, 3600, false, .none, .none, 0, 0⟩,
  ⟨2402, "DL 400/1982", "decreto", "163", "1", "", "1982-09-23", .legacy, 2160, 3600, false, .none, .none, 0, 0⟩,
  ⟨2403, "DL 400/1982", "decreto", "163", "2", "", "1982-09-23", .legacy, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨2404, "DL 400/1982", "decreto", "163", "3", "", "1982-09-23", .legacy, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨2405, "DL 400/1982", "decreto", "164", "1", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2406, "DL 400/1982", "decreto", "165", "1", "", "1982-09-23", .legacy, 0, 90, false, .cum, .days, 0, 30⟩,
  ⟨2407, "DL 400/1982", "decreto", "169", "1", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2408, "DL 400/1982", "decreto", "176", "1", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨2409, "DL 400/1982", "decreto", "176", "2", "", "1982-09-23", .legacy, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨2410, "DL 400/1982", "decreto", "177", "1", "", "1982-09-23", .legacy, 0, 90, false, .none, .none, 0, 0⟩,
  ⟨2411, "DL 400/1982", "decreto", "178", "1", "", "1982-09-23", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2412, "DL 400/1982", "decreto", "180", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 60⟩,
  ⟨2413, "DL 400/1982", "decreto", "181", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 60⟩,
  ⟨2414, "DL 400/1982", "decreto", "181", "2", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2415, "DL 400/1982", "decreto", "182", "1", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2416, "DL 400/1982", "decreto", "184", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 120⟩,
  ⟨2417, "DL 400/1982", "decreto", "186", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2418, "DL 400/1982", "decreto", "187", "", "", "1982-09-23", .legacy, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2419, "DL 400/1982", "decreto", "188", "", "", "1982-09-23", .legacy, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2420, "DL 400/1982", "decreto", "189", "1", "", "1982-09-23", .legacy, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨2421, "DL 400/1982", "decreto", "189", "2", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2422, "DL 400/1982", "decreto", "189", "3", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2423, "DL 400/1982", "decreto", "190", "1", "", "1982-09-23", .legacy, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨2424, "DL 400/1982", "decreto", "191", "1", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2425, "DL 400/1982", "decreto", "192", "", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2426, "DL 400/1982", "decreto", "193", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2427, "DL 400/1982", "decreto", "193", "2", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2428, "DL 400/1982", "decreto", "194", "", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2429, "DL 400/1982", "decreto", "195", "", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2430, "DL 400/1982", "decreto", "196", "1", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2431, "DL 400/1982", "decreto", "197", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 180⟩,
  ⟨2432, "DL 400/1982", "decreto", "197", "2", "", "1982-09-23", .legacy, 0, 1080, false, .alt, .days, 0, 200⟩,
  ⟨2433, "DL 400/1982", "decreto", "198", "1", "", "1982-09-23", .legacy, 0, 1080, false, .alt, .days, 0, 300⟩,
  ⟨2434, "DL 400/1982", "decreto", "199", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 180⟩,
  ⟨2435, "DL 400/1982", "decreto", "201", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2436, "DL 400/1982", "decreto", "202", "1", "", "1982-09-23", .legacy, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨2437, "DL 400/1982", "decreto", "203", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2438, "DL 400/1982", "decreto", "204", "", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2439, "DL 400/1982", "decreto", "205", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2440, "DL 400/1982", "decreto", "206", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2441, "DL 400/1982", "decreto", "206", "2", "", "1982-09-23", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2442, "DL 400/1982", "decreto", "207", "", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2443, "DL 400/1982", "decreto", "209", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2444, "DL 400/1982", "decreto", "212", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2445, "DL 400/1982", "decreto", "213", "1", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 60⟩,
  ⟨2446, "DL 400/1982", "decreto", "214", "1", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2447, "DL 400/1982", "decreto", "215", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2448, "DL 400/1982", "decreto", "216", "", "a", "1982-09-23", .legacy, 720, 1440, false, .cum, .days, 0, 150⟩,
  ⟨2449, "DL 400/1982", "decreto", "216", "", "b", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 0, 180⟩,
  ⟨2450, "DL 400/1982", "decreto", "216", "", "c", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 200⟩,
  ⟨2451, "DL 400/1982", "decreto", "216", "", "d", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 200⟩,
  ⟨2452, "DL 400/1982", "decreto", "217", "1", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 200⟩,
  ⟨2453, "DL 400/1982", "decreto", "219", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2454, "DL 400/1982", "decreto", "220", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2455, "DL 400/1982", "decreto", "221", "1", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨2456, "DL 400/1982", "decreto", "222", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2457, "DL 400/1982", "decreto", "223", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2458, "DL 400/1982", "decreto", "225", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2459, "DL 400/1982", "decreto", "226", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2460, "DL 400/1982", "decreto", "227", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2461, "DL 400/1982", "decreto", "228", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 60⟩,
  ⟨2462, "DL 400/1982", "decreto", "228", "2", "", "1982-09-23", .legacy, 360, 1440, false, .cum, .days, 0, 90⟩,
  ⟨2463, "DL 400/1982", "decreto", "230", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 90⟩,
  ⟨2464, "DL 400/1982", "decreto", "231", "1", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2465, "DL 400/1982", "decreto", "232", "", "", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2466, "DL 400/1982", "decreto", "233", "1", "", "1982-09-23", .legacy, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨2467, "DL 400/1982", "decreto", "233", "2", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2468, "DL 400/1982", "decreto", "233", "3", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2469, "DL 400/1982", "decreto", "234", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 90⟩,
  ⟨2470, "DL 400/1982", "decreto", "234", "4", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 30⟩,
  ⟨2471, "DL 400/1982", "decreto", "235", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2472, "DL 400/1982", "decreto", "236", "", "", "1982-09-23", .legacy, 720, 5400, false, .none, .none, 0, 0⟩,
  ⟨2473, "DL 400/1982", "decreto", "237", "", "", "1982-09-23", .legacy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2474, "DL 400/1982", "decreto", "238", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 90⟩,
  ⟨2475, "DL 400/1982", "decreto", "241", "", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 90⟩,
  ⟨2476, "DL 400/1982", "decreto", "243", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2477, "DL 400/1982", "decreto", "243", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 90⟩,
  ⟨2478, "DL 400/1982", "decreto", "245", "1", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2479, "DL 400/1982", "decreto", "245", "2", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2480, "DL 400/1982", "decreto", "245", "3", "", "1982-09-23", .legacy, 0, 90, false, .alt, .days, 0, 30⟩,
  ⟨2481, "DL 400/1982", "decreto", "247", "1", "", "1982-09-23", .legacy, 360, 1800, false, .cum, .days, 0, 150⟩,
  ⟨2482, "DL 400/1982", "decreto", "247", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2483, "DL 400/1982", "decreto", "247", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 50⟩,
  ⟨2484, "DL 400/1982", "decreto", "248", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 120⟩,
  ⟨2485, "DL 400/1982", "decreto", "249", "", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨2486, "DL 400/1982", "decreto", "250", "", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2487, "DL 400/1982", "decreto", "253", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2488, "DL 400/1982", "decreto", "253", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2489, "DL 400/1982", "decreto", "253", "3", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 120⟩,
  ⟨2490, "DL 400/1982", "decreto", "254", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 30⟩,
  ⟨2491, "DL 400/1982", "decreto", "255", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2492, "DL 400/1982", "decreto", "255", "2", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 100, 200⟩,
  ⟨2493, "DL 400/1982", "decreto", "255", "3", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2494, "DL 400/1982", "decreto", "255", "3", "", "1982-09-23", .legacy, 0, 1800, false, .cum, .days, 0, 150⟩,
  ⟨2495, "DL 400/1982", "decreto", "255", "4", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2496, "DL 400/1982", "decreto", "255", "4", "", "1982-09-23", .legacy, 0, 1440, false, .cum, .days, 0, 120⟩,
  ⟨2497, "DL 400/1982", "decreto", "256", "1", "", "1982-09-23", .legacy, 0, 1440, false, .cum, .days, 0, 100⟩,
  ⟨2498, "DL 400/1982", "decreto", "257", "", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 50⟩,
  ⟨2499, "DL 400/1982", "decreto", "258", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2500, "DL 400/1982", "decreto", "258", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2501, "DL 400/1982", "decreto", "258", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2502, "DL 400/1982", "decreto", "259", "", "", "1982-09-23", .legacy, 180, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2503, "DL 400/1982", "decreto", "260", "", "", "1982-09-23", .legacy, 0, 1080, false, .alt, .days, 100, 200⟩,
  ⟨2504, "DL 400/1982", "decreto", "261", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2505, "DL 400/1982", "decreto", "261", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2506, "DL 400/1982", "decreto", "261", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2507, "DL 400/1982", "decreto", "262", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2508, "DL 400/1982", "decreto", "262", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2509, "DL 400/1982", "decreto", "262", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2510, "DL 400/1982", "decreto", "263", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 120⟩,
  ⟨2511, "DL 400/1982", "decreto", "263", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2512, "DL 400/1982", "decreto", "263", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2513, "DL 400/1982", "decreto", "264", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2514, "DL 400/1982", "decreto", "264", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2515, "DL 400/1982", "decreto", "264", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2516, "DL 400/1982", "decreto", "265", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2517, "DL 400/1982", "decreto", "265", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2518, "DL 400/1982", "decreto", "265", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2519, "DL 400/1982", "decreto", "269", "1", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 100, 150⟩,
  ⟨2520, "DL 400/1982", "decreto", "269", "2", "", "1982-09-23", .legacy, 180, 720, false, .alt, .days, 0, 120⟩,
  ⟨2521, "DL 400/1982", "decreto", "269", "4", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2522, "DL 400/1982", "decreto", "270", "1", "", "1982-09-23", .legacy, 360, 1800, false, .cum, .days, 100, 150⟩,
  ⟨2523, "DL 400/1982", "decreto", "270", "3", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 60⟩,
  ⟨2524, "DL 400/1982", "decreto", "270", "3", "", "1982-09-23", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2525, "DL 400/1982", "decreto", "271", "1", "", "1982-09-23", .legacy, 180, 1080, false, .alt, .days, 0, 100⟩,
  ⟨2526, "DL 400/1982", "decreto", "272", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2527, "DL 400/1982", "decreto", "273", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2528, "DL 400/1982", "decreto", "273", "4", "", "1982-09-23", .legacy, 90, 720, false, .cum, .days, 0, 100⟩,
  ⟨2529, "DL 400/1982", "decreto", "273", "4", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 50⟩,
  ⟨2530, "DL 400/1982", "decreto", "273", "5", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2531, "DL 400/1982", "decreto", "273", "5", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 20⟩,
  ⟨2532, "DL 400/1982", "decreto", "275", "1", "", "1982-09-23", .legacy, 180, 720, false, .alt, .days, 100, 150⟩,
  ⟨2533, "DL 400/1982", "decreto", "275", "2", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 50, 100⟩,
  ⟨2534, "DL 400/1982", "decreto", "275", "3", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2535, "DL 400/1982", "decreto", "275", "4", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨2536, "DL 400/1982", "decreto", "276", "1", "", "1982-09-23", .legacy, 180, 1440, false, .cum, .days, 0, 150⟩,
  ⟨2537, "DL 400/1982", "decreto", "277", "1", "", "1982-09-23", .legacy, 1440, 3600, false, .cum, .days, 0, 250⟩,
  ⟨2538, "DL 400/1982", "decreto", "277", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2539, "DL 400/1982", "decreto", "277", "3", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2540, "DL 400/1982", "decreto", "277", "4", "b", "1982-09-23", .legacy, 1440, 4320, false, .cum, .days, 0, 250⟩,
  ⟨2541, "DL 400/1982", "decreto", "277", "6", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 200⟩,
  ⟨2542, "DL 400/1982", "decreto", "277", "7", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 200⟩,
  ⟨2543, "DL 400/1982", "decreto", "278", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 100, 150⟩,
  ⟨2544, "DL 400/1982", "decreto", "278", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2545, "DL 400/1982", "decreto", "278", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2546, "DL 400/1982", "decreto", "279", "1", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 50, 100⟩,
  ⟨2547, "DL 400/1982", "decreto", "279", "2", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2548, "DL 400/1982", "decreto", "279", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2549, "DL 400/1982", "decreto", "279", "4", "", "1982-09-23", .legacy, 720, 2160, false, .cum, .days, 0, 200⟩,
  ⟨2550, "DL 400/1982", "decreto", "280", "1", "", "1982-09-23", .legacy, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2551, "DL 400/1982", "decreto", "281", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2552, "DL 400/1982", "decreto", "282", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2553, "DL 400/1982", "decreto", "282", "2", "", "1982-09-23", .legacy, 360, 1080, false, .cum, .days, 0, 150⟩,
  ⟨2554, "DL 400/1982", "decreto", "283", "", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 50⟩,
  ⟨2555, "DL 400/1982", "decreto", "284", "", "", "1982-09-23", .legacy, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2556, "DL 400/1982", "decreto", "285", "1", "", "1982-09-23", .legacy, 90, 1080, false, .none, .none, 0, 0⟩,
  ⟨2557, "DL 400/1982", "decreto", "286", "", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2558, "DL 400/1982", "decreto", "287", "1", "", "1982-09-23", .legacy, 180, 2160, false, .none, .none, 0, 0⟩,
  ⟨2559, "DL 400/1982", "decreto", "287", "3", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2560, "DL 400/1982", "decreto", "288", "1", "", "1982-09-23", .legacy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨2561, "DL 400/1982", "decreto", "288", "5", "", "1982-09-23", .legacy, 3600, 5400, false, .none, .none, 0, 0⟩,
  ⟨2562, "DL 400/1982", "decreto", "288", "6", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2563, "DL 400/1982", "decreto", "289", "1", "", "1982-09-23", .legacy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2564, "DL 400/1982", "decreto", "290", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨2565, "DL 400/1982", "decreto", "290", "2", "", "1982-09-23", .legacy, 90, 1080, false, .none, .none, 0, 0⟩,
  ⟨2566, "DL 400/1982", "decreto", "292", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2567, "DL 400/1982", "decreto", "292", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2568, "DL 400/1982", "decreto", "293", "", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2569, "DL 400/1982", "decreto", "294", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 20, 100⟩,
  ⟨2570, "DL 400/1982", "decreto", "295", "1", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 50⟩,
  ⟨2571, "DL 400/1982", "decreto", "295", "2", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2572, "DL 400/1982", "decreto", "296", "", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2573, "DL 400/1982", "decreto", "297", "1", "", "1982-09-23", .legacy, 360, 3600, false, .none, .none, 0, 0⟩,
  ⟨2574, "DL 400/1982", "decreto", "300", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2575, "DL 400/1982", "decreto", "302", "1", "", "1982-09-23", .legacy, 0, 45, false, .alt, .days, 0, 20⟩,
  ⟨2576, "DL 400/1982", "decreto", "304", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 50⟩,
  ⟨2577, "DL 400/1982", "decreto", "305", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 90⟩,
  ⟨2578, "DL 400/1982", "decreto", "306", "1", "", "1982-09-23", .legacy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2579, "DL 400/1982", "decreto", "306", "4", "", "1982-09-23", .legacy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨2580, "DL 400/1982", "decreto", "308", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 90⟩,
  ⟨2581, "DL 400/1982", "decreto", "309", "", "", "1982-09-23", .legacy, 720, 2160, false, .alt, .days, 0, 200⟩,
  ⟨2582, "DL 400/1982", "decreto", "311", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 50⟩,
  ⟨2583, "DL 400/1982", "decreto", "312", "1", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 25⟩,
  ⟨2584, "DL 400/1982", "decreto", "313", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2585, "DL 400/1982", "decreto", "315", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2586, "DL 400/1982", "decreto", "316", "1", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 15⟩,
  ⟨2587, "DL 400/1982", "decreto", "317", "4", "", "1982-09-23", .legacy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2588, "DL 400/1982", "decreto", "317", "1", "a", "1982-09-23", .legacy, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2589, "DL 400/1982", "decreto", "317", "1", "b", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2590, "DL 400/1982", "decreto", "317", "1", "c", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2591, "DL 400/1982", "decreto", "318", "", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 20⟩,
  ⟨2592, "DL 400/1982", "decreto", "319", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 60⟩,
  ⟨2593, "DL 400/1982", "decreto", "319", "1", "", "1982-09-23", .legacy, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2594, "DL 400/1982", "decreto", "320", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 90⟩,
  ⟨2595, "DL 400/1982", "decreto", "320", "2", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 45⟩,
  ⟨2596, "DL 400/1982", "decreto", "321", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 45⟩,
  ⟨2597, "DL 400/1982", "decreto", "322", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2598, "DL 400/1982", "decreto", "324", "1", "", "1982-09-23", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2599, "DL 400/1982", "decreto", "324", "2", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨2600, "DL 400/1982", "decreto", "325", "1", "", "1982-09-23", .legacy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2601, "DL 400/1982", "decreto", "325", "3", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2602, "DL 400/1982", "decreto", "326", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2603, "DL 400/1982", "decreto", "327", "", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2604, "DL 400/1982", "decreto", "328", "", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 120⟩,
  ⟨2605, "DL 400/1982", "decreto", "329", "1", "", "1982-09-23", .legacy, 0, 1440, false, .cum, .days, 0, 100⟩,
  ⟨2606, "DL 400/1982", "decreto", "329", "2", "", "1982-09-23", .legacy, 360, 2160, false, .cum, .days, 0, 120⟩,
  ⟨2607, "DL 400/1982", "decreto", "329", "3", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 50⟩,
  ⟨2608, "DL 400/1982", "decreto", "330", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 90⟩,
  ⟨2609, "DL 400/1982", "decreto", "333", "1", "", "1982-09-23", .legacy, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨2610, "DL 400/1982", "decreto", "333", "4", "", "1982-09-23", .legacy, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨2611, "DL 400/1982", "decreto", "334", "", "", "1982-09-23", .legacy, 5400, 7200, false, .none, .none, 0, 0⟩,
  ⟨2612, "DL 400/1982", "decreto", "335", "1", "", "1982-09-23", .legacy, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨2613, "DL 400/1982", "decreto", "335", "2", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2614, "DL 400/1982", "decreto", "336", "1", "", "1982-09-23", .legacy, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨2615, "DL 400/1982", "decreto", "336", "1", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2616, "DL 400/1982", "decreto", "336", "2", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2617, "DL 400/1982", "decreto", "337", "1", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2618, "DL 400/1982", "decreto", "337", "1", "", "1982-09-23", .legacy, 360, 720, false, .none, .none, 0, 0⟩,
  ⟨2619, "DL 400/1982", "decreto", "337", "2", "", "1982-09-23", .legacy, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2620, "DL 400/1982", "decreto", "338", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2621, "DL 400/1982", "decreto", "338", "2", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2622, "DL 400/1982", "decreto", "339", "", "", "1982-09-23", .legacy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨2623, "DL 400/1982", "decreto", "340", "", "", "1982-09-23", .legacy, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2624, "DL 400/1982", "decreto", "341", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2625, "DL 400/1982", "decreto", "342", "1", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2626, "DL 400/1982", "decreto", "342", "2", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2627, "DL 400/1982", "decreto", "343", "1", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2628, "DL 400/1982", "decreto", "343", "4", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2629, "DL 400/1982", "decreto", "344", "1", "", "1982-09-23", .legacy, 1800, 3600, false, .none, .none, 0, 0⟩,
  ⟨2630, "DL 400/1982", "decreto", "345", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2631, "DL 400/1982", "decreto", "345", "2", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2632, "DL 400/1982", "decreto", "346", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2633, "DL 400/1982", "decreto", "347", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2634, "DL 400/1982", "decreto", "348", "", "", "1982-09-23", .legacy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2635, "DL 400/1982", "decreto", "349", "1", "", "1982-09-23", .legacy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2636, "DL 400/1982", "decreto", "350", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2637, "DL 400/1982", "decreto", "351", "", "", "1982-09-23", .legacy, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2638, "DL 400/1982", "decreto", "352", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2639, "DL 400/1982", "decreto", "354", "", "", "1982-09-23", .legacy, 0, 540, false, .alt, .days, 0, 100⟩,
  ⟨2640, "DL 400/1982", "decreto", "356", "1", "", "1982-09-23", .legacy, 1800, 3600, false, .none, .none, 0, 0⟩,
  ⟨2641, "DL 400/1982", "decreto", "357", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2642, "DL 400/1982", "decreto", "358", "1", "", "1982-09-23", .legacy, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨2643, "DL 400/1982", "decreto", "359", "", "", "1982-09-23", .legacy, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2644, "DL 400/1982", "decreto", "360", "1", "", "1982-09-23", .legacy, 1800, 3600, false, .none, .none, 0, 0⟩,
  ⟨2645, "DL 400/1982", "decreto", "361", "1", "", "1982-09-23", .legacy, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2646, "DL 400/1982", "decreto", "361", "2", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2647, "DL 400/1982", "decreto", "362", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2648, "DL 400/1982", "decreto", "363", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2649, "DL 400/1982", "decreto", "364", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2650, "DL 400/1982", "decreto", "365", "", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2651, "DL 400/1982", "decreto", "366", "", "", "1982-09-23", .legacy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2652, "DL 400/1982", "decreto", "367", "", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 200⟩,
  ⟨2653, "DL 400/1982", "decreto", "368", "1", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2654, "DL 400/1982", "decreto", "369", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2655, "DL 400/1982", "decreto", "370", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2656, "DL 400/1982", "decreto", "371", "", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 100⟩,
  ⟨2657, "DL 400/1982", "decreto", "372", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2658, "DL 400/1982", "decreto", "373", "1", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 120⟩,
  ⟨2659, "DL 400/1982", "decreto", "374", "", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 50, 100⟩,
  ⟨2660, "DL 400/1982", "decreto", "375", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 20, 60⟩,
  ⟨2661, "DL 400/1982", "decreto", "376", "", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 50, 100⟩,
  ⟨2662, "DL 400/1982", "decreto", "377", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2663, "DL 400/1982", "decreto", "378", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2664, "DL 400/1982", "decreto", "380", "", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2665, "DL 400/1982", "decreto", "381", "1", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2666, "DL 400/1982", "decreto", "381", "2", "", "1982-09-23", .legacy, 90, 720, false, .none, .none, 0, 0⟩,
  ⟨2667, "DL 400/1982", "decreto", "384", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2668, "DL 400/1982", "decreto", "386", "", "", "1982-09-23", .legacy, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨2669, "DL 400/1982", "decreto", "387", "", "", "1982-09-23", .legacy, 360, 720, false, .none, .none, 0, 0⟩,
  ⟨2670, "DL 400/1982", "decreto", "388", "1", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2671, "DL 400/1982", "decreto", "388", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2672, "DL 400/1982", "decreto", "389", "1", "", "1982-09-23", .legacy, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2673, "DL 400/1982", "decreto", "390", "", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2674, "DL 400/1982", "decreto", "391", "", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 60⟩,
  ⟨2675, "DL 400/1982", "decreto", "392", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2676, "DL 400/1982", "decreto", "392", "2", "", "1982-09-23", .legacy, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨2677, "DL 400/1982", "decreto", "392", "3", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2678, "DL 400/1982", "decreto", "392", "4", "", "1982-09-23", .legacy, 720, 1440, false, .none, .none, 0, 0⟩,
  ⟨2679, "DL 400/1982", "decreto", "392", "5", "", "1982-09-23", .legacy, 1080, 1800, false, .none, .none, 0, 0⟩,
  ⟨2680, "DL 400/1982", "decreto", "393", "", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 10, 30⟩,
  ⟨2681, "DL 400/1982", "decreto", "394", "", "", "1982-09-23", .legacy, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2682, "DL 400/1982", "decreto", "396", "1", "", "1982-09-23", .legacy, 0, 1440, false, .cum, .days, 0, 200⟩,
  ⟨2683, "DL 400/1982", "decreto", "396", "2", "", "1982-09-23", .legacy, 360, 1800, false, .cum, .days, 0, 200⟩,
  ⟨2684, "DL 400/1982", "decreto", "396", "3", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 60⟩,
  ⟨2685, "DL 400/1982", "decreto", "397", "", "", "1982-09-23", .legacy, 0, 1080, false, .alt, .days, 0, 100⟩,
  ⟨2686, "DL 400/1982", "decreto", "398", "", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2687, "DL 400/1982", "decreto", "399", "", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 50⟩,
  ⟨2688, "DL 400/1982", "decreto", "400", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2689, "DL 400/1982", "decreto", "401", "", "", "1982-09-23", .legacy, 0, 540, false, .alt, .days, 0, 100⟩,
  ⟨2690, "DL 400/1982", "decreto", "402", "1", "", "1982-09-23", .legacy, 90, 1080, false, .alt, .days, 0, 100⟩,
  ⟨2691, "DL 400/1982", "decreto", "402", "3", "", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2692, "DL 400/1982", "decreto", "403", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 30⟩,
  ⟨2693, "DL 400/1982", "decreto", "403", "1", "", "1982-09-23", .legacy, 0, 540, false, .alt, .days, 0, 30⟩,
  ⟨2694, "DL 400/1982", "decreto", "403", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 50⟩,
  ⟨2695, "DL 400/1982", "decreto", "405", "", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2696, "DL 400/1982", "decreto", "406", "", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2697, "DL 400/1982", "decreto", "408", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2698, "DL 400/1982", "decreto", "409", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2699, "DL 400/1982", "decreto", "410", "1", "", "1982-09-23", .legacy, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2700, "DL 400/1982", "decreto", "411", "", "", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2701, "DL 400/1982", "decreto", "412", "", "", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2702, "DL 400/1982", "decreto", "413", "", "", "1982-09-23", .legacy, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2703, "DL 400/1982", "decreto", "414", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2704, "DL 400/1982", "decreto", "415", "", "", "1982-09-23", .legacy, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2705, "DL 400/1982", "decreto", "416", "", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 30⟩,
  ⟨2706, "DL 400/1982", "decreto", "417", "1", "", "1982-09-23", .legacy, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2707, "DL 400/1982", "decreto", "417", "3", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 0, 50⟩,
  ⟨2708, "DL 400/1982", "decreto", "418", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2709, "DL 400/1982", "decreto", "419", "1", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 0, 150⟩,
  ⟨2710, "DL 400/1982", "decreto", "420", "1", "", "1982-09-23", .legacy, 360, 2160, false, .cum, .days, 50, 150⟩,
  ⟨2711, "DL 400/1982", "decreto", "420", "2", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 40⟩,
  ⟨2712, "DL 400/1982", "decreto", "420", "3", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 40, 100⟩,
  ⟨2713, "DL 400/1982", "decreto", "420", "3", "", "1982-09-23", .legacy, 0, 360, false, .cum, .days, 0, 20⟩,
  ⟨2714, "DL 400/1982", "decreto", "422", "", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 0, 30⟩,
  ⟨2715, "DL 400/1982", "decreto", "424", "1", "", "1982-09-23", .legacy, 720, 2880, false, .cum, .days, 0, 100⟩,
  ⟨2716, "DL 400/1982", "decreto", "424", "2", "", "1982-09-23", .legacy, 0, 1080, false, .cum, .days, 0, 50⟩,
  ⟨2717, "DL 400/1982", "decreto", "425", "1", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 10, 30⟩,
  ⟨2718, "DL 400/1982", "decreto", "425", "2", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 10, 30⟩,
  ⟨2719, "DL 400/1982", "decreto", "426", "", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2720, "DL 400/1982", "decreto", "427", "1", "", "1982-09-23", .legacy, 0, 1440, false, .cum, .days, 30, 90⟩,
  ⟨2721, "DL 400/1982", "decreto", "427", "2", "", "1982-09-23", .legacy, 0, 0, false, .none, .days, 30, 120⟩,
  ⟨2722, "DL 400/1982", "decreto", "428", "1", "", "1982-09-23", .legacy, 90, 720, false, .none, .none, 0, 0⟩,
  ⟨2723, "DL 400/1982", "decreto", "428", "2", "", "1982-09-23", .legacy, 0, 360, false, .alt, .days, 10, 30⟩,
  ⟨2724, "DL 400/1982", "decreto", "429", "", "", "1982-09-23", .legacy, 0, 0, false, .none, .days, 10, 90⟩,
  ⟨2725, "DL 400/1982", "decreto", "430", "", "", "1982-09-23", .legacy, 0, 720, false, .cum, .days, 10, 30⟩,
  ⟨2726, "DL 400/1982", "decreto", "431", "", "", "1982-09-23", .legacy, 60, 360, false, .none, .none, 0, 0⟩,
  ⟨2727, "DL 400/1982", "decreto", "432", "", "", "1982-09-23", .legacy, 90, 1080, false, .alt, .days, 10, 90⟩,
  ⟨2728, "DL 400/1982", "decreto", "433", "1", "", "1982-09-23", .legacy, 0, 720, false, .alt, .days, 50, 150⟩,
  ⟨2729, "DL 400/1982", "decreto", "434", "1", "", "1982-09-23", .legacy, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2730, "DL 400/1982", "decreto", "436", "", "", "1982-09-23", .legacy, 0, 180, false, .alt, .days, 20, 30⟩,
  ⟨2731, "DL 401/1982", "decreto", "6", "1", "", "1982-09-23", .legacy, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2732, "Portaria 985/1982", "corpo", "", "", "", "1982-10-19", .legacy, 720, 2880, true, .none, .none, 0, 0⟩,
  ⟨2733, "DL 358/1983", "decreto", "1", "1", "", "1983-09-10", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2734, "DL 358/1983", "decreto", "1", "4", "", "1983-09-10", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2735, "DL 358/1983", "decreto", "1", "4", "", "1983-09-10", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2736, "Lei 6/1984", "decreto", "1", "1", "", "1984-05-11", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2737, "Lei 6/1984", "decreto", "1", "2", "", "1984-05-11", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2738, "Lei 6/1984", "decreto", "2", "", "", "1984-05-11", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2739, "DL 22/1985", "decreto", "56-A", "", "", "1985-01-17", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2740, "Lei 7/1986", "decreto", "1", "1", "", "1986-04-09", .other, 180, 1440, false, .alt, .days, 50, 180⟩,
  ⟨2741, "Lei 7/1986", "decreto", "1", "3", "", "1986-04-09", .other, 90, 1080, false, .alt, .days, 0, 100⟩,
  ⟨2742, "Lei 7/1986", "decreto", "3", "", "", "1986-04-09", .other, 0, 720, false, .alt, .days, 0, 50⟩,
  ⟨2743, "Lei 7/1986", "decreto", "3", "", "", "1986-04-09", .other, 0, 540, false, .alt, .days, 0, 30⟩,
  ⟨2744, "Lei 7/1986", "decreto", "5", "", "", "1986-04-09", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2745, "Lei 7/1986", "decreto", "6", "", "", "1986-04-09", .other, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2746, "Lei 16/1986", "decreto", "1", "", "g", "1986-06-11", .other, 0, 360, false, .cumOpt, .general, 0, 0⟩,
  ⟨2747, "Lei 16/1986", "decreto", "1", "", "h", "1986-06-11", .other, 0, 360, false, .cumOpt, .general, 0, 0⟩,
  ⟨2748, "Lei 16/1986", "decreto", "1", "", "x", "1986-06-11", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2749, "Lei 16/1986", "decreto", "13", "1", "b", "1986-06-11", .other, 0, 2880, false, .none, .none, 0, 0⟩,
  ⟨2750, "DL 424/1986", "decreto", "9", "1", "", "1986-12-27", .other, 90, 720, false, .cum, .days, 50, 200⟩,
  ⟨2751, "DL 424/1986", "decreto", "10", "", "", "1986-12-27", .other, 180, 1080, false, .cum, .general, 0, 0⟩,
  ⟨2752, "DL 424/1986", "decreto", "12", "1", "", "1986-12-27", .other, 90, 720, false, .cum, .days, 100, 120⟩,
  ⟨2753, "DL 424/1986", "decreto", "14", "1", "", "1986-12-27", .other, 90, 720, false, .cum, .days, 0, 100⟩,
  ⟨2754, "DL 424/1986", "decreto", "14", "2", "", "1986-12-27", .other, 180, 1080, false, .cum, .days, 0, 150⟩,
  ⟨2755, "DL 424/1986", "decreto", "15", "1", "", "1986-12-27", .other, 60, 540, false, .alt, .days, 0, 100⟩,
  ⟨2756, "DL 424/1986", "decreto", "16", "", "", "1986-12-27", .other, 90, 720, false, .cum, .days, 100, 150⟩,
  ⟨2757, "DL 424/1986", "decreto", "17", "1", "", "1986-12-27", .other, 180, 1440, false, .none, .none, 0, 0⟩,
  ⟨2758, "DL 424/1986", "decreto", "17", "3", "", "1986-12-27", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨2759, "DL 184/1987", "decreto", "509", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨2760, "DL 184/1987", "decreto", "510", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2761, "DL 184/1987", "decreto", "511", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2762, "DL 184/1987", "decreto", "512", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2763, "DL 184/1987", "decreto", "513", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2764, "DL 184/1987", "decreto", "514", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨2765, "DL 184/1987", "decreto", "515", "1", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨2766, "DL 184/1987", "decreto", "516", "1", "", "1987-04-21", .other, 0, 720, false, .cum, .days, 0, 180⟩,
  ⟨2767, "DL 184/1987", "decreto", "517", "1", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨2768, "DL 184/1987", "decreto", "517", "2", "", "1987-04-21", .other, 90, 360, false, .cum, .days, 0, 120⟩,
  ⟨2769, "DL 184/1987", "decreto", "518", "1", "", "1987-04-21", .other, 0, 90, false, .cum, .days, 0, 60⟩,
  ⟨2770, "DL 184/1987", "decreto", "518", "2", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨2771, "DL 184/1987", "decreto", "519", "1", "", "1987-04-21", .other, 0, 90, false, .cum, .days, 0, 60⟩,
  ⟨2772, "DL 184/1987", "decreto", "519", "3", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 90⟩,
  ⟨2773, "DL 184/1987", "decreto", "519", "4", "", "1987-04-21", .other, 0, 360, false, .cum, .days, 0, 120⟩,
  ⟨2774, "DL 184/1987", "decreto", "520", "1", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 150⟩,
  ⟨2775, "DL 184/1987", "decreto", "520", "3", "", "1987-04-21", .other, 0, 360, false, .cum, .days, 0, 180⟩,
  ⟨2776, "DL 184/1987", "decreto", "521", "", "", "1987-04-21", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2777, "DL 184/1987", "decreto", "522", "", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨2778, "DL 184/1987", "decreto", "523", "", "", "1987-04-21", .other, 0, 90, false, .cum, .days, 0, 90⟩,
  ⟨2779, "DL 184/1987", "decreto", "524", "1", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨2780, "DL 184/1987", "decreto", "524", "3", "", "1987-04-21", .other, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨2781, "DL 184/1987", "decreto", "524", "4", "", "1987-04-21", .other, 0, 90, false, .cum, .days, 0, 90⟩,
  ⟨2782, "DL 184/1987", "decreto", "525", "1", "", "1987-04-21", .other, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨2783, "DL 184/1987", "decreto", "525", "2", "", "1987-04-21", .other, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨2784, "DL 184/1987", "decreto", "525", "3", "", "1987-04-21", .other, 0, 90, false, .cum, .days, 0, 90⟩,
  ⟨2785, "DL 184/1987", "decreto", "526", "", "", "1987-04-21", .other, 0, 360, false, .cum, .days, 0, 150⟩,
  ⟨2786, "Lei 43/1987", "decreto", "2", "", "a", "1987-12-28", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2787, "DL 387-A/1987", "decreto", "10", "2", "", "1987-12-29", .other, 0, 720, false, .alt, .days, 0, 200⟩,
  ⟨2788, "DL 387-A/1987", "decreto", "16", "3", "", "1987-12-29", .other, 0, 180, false, .alt, .days, 0, 200⟩,
  ⟨2789, "Lei 87/1988", "decreto", "32", "", "", "1988-07-30", .other, 0, 0, false, .none, .days, 150, 300⟩,
  ⟨2790, "Lei 89/1988", "decreto", "40", "1", "a", "1988-08-05", .other, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2791, "Lei 89/1988", "decreto", "40", "1", "b", "1988-08-05", .other, 0, 180, false, .alt, .days, 0, 80⟩,
  ⟨2792, "Lei 89/1988", "decreto", "40", "3", "", "1988-08-05", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2793, "Lei 89/1988", "decreto", "40", "4", "", "1988-08-05", .other, 0, 90, false, .alt, .days, 0, 50⟩,
  ⟨2794, "Lei 89/1988", "decreto", "40", "5", "", "1988-08-05", .other, 0, 180, false, .cum, .days, 0, 80⟩,
  ⟨2795, "Lei 89/1988", "decreto", "40", "6", "", "1988-08-05", .other, 0, 180, false, .cum, .days, 0, 80⟩,
  ⟨2796, "Lei 89/1988", "decreto", "40", "7", "", "1988-08-05", .other, 0, 90, false, .cum, .days, 0, 40⟩,
  ⟨2797, "Lei 101/1988", "decreto", "47", "1", "", "1988-08-25", .other, 0, 360, false, .alt, .days, 0, 30⟩,
  ⟨2798, "Lei 101/1988", "decreto", "47", "2", "", "1988-08-25", .other, 0, 360, false, .cum, .days, 0, 30⟩,
  ⟨2799, "Lei 101/1988", "decreto", "47", "3", "", "1988-08-25", .other, 0, 180, false, .alt, .days, 0, 80⟩
]

def frames7 : List Frame := [
  ⟨2800, "Lei 101/1988", "decreto", "47", "4", "", "1988-08-25", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨2801, "Lei 101/1988", "decreto", "47", "5", "", "1988-08-25", .other, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨2802, "Lei 106/1988", "decreto", "29", "1", "", "1988-09-17", .amend, 0, 1080, false, .alt, .days, 0, 300⟩,
  ⟨2803, "Lei 106/1988", "decreto", "29", "2", "", "1988-09-17", .amend, 0, 720, false, .alt, .days, 0, 200⟩,
  ⟨2804, "Lei 106/1988", "decreto", "29", "3", "", "1988-09-17", .amend, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨2805, "Lei 106/1988", "decreto", "29", "4", "", "1988-09-17", .amend, 0, 0, false, .none, .days, 0, 100⟩,
  ⟨2806, "Lei 7/1989", "decreto", "2", "", "b", "1989-04-21", .amend, 0, 1080, false, .cum, .days, 0, 200⟩,
  ⟨2807, "Lei 25/1989", "decreto", "2", "2", "", "1989-08-02", .other, 0, 360, false, .cum, .days, 0, 100⟩,
  ⟨2808, "DL 124/1990", "decreto", "2", "1", "", "1990-04-14", .other, 0, 360, false, .alt, .days, 0, 200⟩,
  ⟨2809, "DL 124/1990", "decreto", "2", "2", "", "1990-04-14", .other, 0, 180, false, .alt, .days, 0, 100⟩,
  ⟨2810, "DL 124/1990", "decreto", "12", "1", "", "1990-04-14", .other, 0, 360, false, .alt, .days, 0, 200⟩,
  ⟨2811, "Lei 58/1990", "decreto", "44", "1", "", "1990-09-07", .other, 720, 2880, false, .cum, .days, 150, 300⟩,
  ⟨2812, "Lei 58/1990", "decreto", "45", "", "", "1990-09-07", .other, 0, 0, false, .none, .days, 150, 300⟩,
  ⟨2813, "Lei 58/1990", "decreto", "47", "", "", "1990-09-07", .other, 0, 0, false, .none, .days, 150, 300⟩,
  ⟨2814, "Lei 58/1990", "decreto", "50", "1", "", "1990-09-07", .other, 0, 0, false, .none, .days, 100, 300⟩,
  ⟨2815, "Decreto lei 2/1991", "decreto", "1", "1", "", "1991-01-05", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨2816, "Decreto lei 2/1991", "decreto", "2", "1", "", "1991-01-05", .other, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨2817, "Decreto lei 2/1991", "decreto", "2", "2", "", "1991-01-05", .other, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨2818, "Decreto lei 2/1991", "decreto", "3", "1", "", "1991-01-05", .other, 0, 90, false, .alt, .days, 0, 60⟩,
  ⟨2819, "Decreto lei 2/1991", "decreto", "3", "3", "", "1991-01-05", .other, 0, 180, false, .alt, .days, 0, 90⟩,
  ⟨2820, "Decreto lei 2/1991", "decreto", "3", "4", "", "1991-01-05", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2821, "Decreto lei 2/1991", "decreto", "4", "", "", "1991-01-05", .other, 0, 180, false, .cum, .days, 0, 120⟩,
  ⟨2822, "Lei 3/1991", "decreto", "1", "2", "i", "1991-01-17", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2823, "Lei 10/1991", "decreto", "34", "1", "", "1991-04-29", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2824, "Lei 10/1991", "decreto", "35", "1", "", "1991-04-29", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2825, "Lei 10/1991", "decreto", "35", "2", "", "1991-04-29", .other, 0, 90, false, .alt, .days, 0, 90⟩,
  ⟨2826, "Lei 10/1991", "decreto", "36", "1", "", "1991-04-29", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2827, "Lei 10/1991", "decreto", "37", "1", "", "1991-04-29", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2828, "Lei 10/1991", "decreto", "37", "3", "", "1991-04-29", .other, 0, 180, false, .alt, .days, 0, 100⟩,
  ⟨2829, "Lei 10/1991", "decreto", "38", "1", "", "1991-04-29", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2830, "Lei 10/1991", "decreto", "39", "1", "", "1991-04-29", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2831, "Lei 10/1991", "decreto", "39", "3", "", "1991-04-29", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2832, "Lei 10/1991", "decreto", "41", "1", "", "1991-04-29", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2833, "Lei 10/1991", "decreto", "41", "3", "", "1991-04-29", .other, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨2834, "Lei 12/1991", "decreto", "37", "1", "", "1991-05-21", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2835, "Lei 12/1991", "decreto", "37", "3", "", "1991-05-21", .other, 0, 360, false, .alt, .days, 0, 90⟩,
  ⟨2836, "Lei 12/1991", "decreto", "38", "", "", "1991-05-21", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2837, "Lei 22-A/1991", "decreto", "2", "", "b", "1991-06-27", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2838, "Lei 22-A/1991", "decreto", "2", "", "c", "1991-06-27", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2839, "Lei 23/1991", "decreto", "1", "", "g", "1991-07-04", .other, 0, 360, false, .cumOpt, .general, 0, 0⟩,
  ⟨2840, "Lei 23/1991", "decreto", "1", "", "bb", "1991-07-04", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2841, "Lei 23/1991", "decreto", "14", "", "b", "1991-07-04", .other, 0, 2880, false, .none, .none, 0, 0⟩,
  ⟨2842, "Lei 30/1991", "decreto", "3", "2", "d", "1991-07-20", .amend, 0, 0, false, .none, .days, 100, 360⟩,
  ⟨2843, "Lei 58/1991", "decreto", "2", "", "", "1991-08-13", .other, 180, 1800, false, .alt, .days, 0, 180⟩,
  ⟨2844, "Lei 114/1991", "decreto", "197", "1", "", "1991-09-03", .other, 0, 1080, false, .cum, .days, 150, 250⟩,
  ⟨2845, "Lei 114/1991", "decreto", "197", "2", "", "1991-09-03", .other, 0, 0, false, .none, .days, 50, 150⟩,
  ⟨2846, "DL 390/1991", "decreto", "2", "1", "", "1991-10-10", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2847, "DL 390/1991", "decreto", "2", "2", "", "1991-10-10", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2848, "DL 390/1991", "decreto", "3", "1", "", "1991-10-10", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨2849, "DL 390/1991", "decreto", "3", "3", "", "1991-10-10", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2850, "DL 390/1991", "decreto", "4", "1", "", "1991-10-10", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2851, "DL 390/1991", "decreto", "4", "2", "", "1991-10-10", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨2852, "Lei 9/1992", "decreto", "2", "", "b", "1992-07-03", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2853, "Lei 13/1992", "decreto", "2", "", "g", "1992-07-23", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨2854, "Lei 13/1992", "decreto", "2", "", "h", "1992-07-23", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2855, "Lei 13/1992", "decreto", "2", "", "h", "1992-07-23", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨2856, "Lei 13/1992", "decreto", "2", "", "i", "1992-07-23", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2857, "Lei 16/1992", "decreto", "1", "2", "a", "1992-08-06", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2858, "Lei 16/1992", "decreto", "1", "2", "b", "1992-08-06", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨2859, "Lei 16/1992", "decreto", "1", "3", "a", "1992-08-06", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2860, "Lei 16/1992", "decreto", "1", "4", "a", "1992-08-06", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2861, "Lei 16/1992", "decreto", "1", "4", "b", "1992-08-06", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2862, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 1440, 4320, false, .none, .none, 0, 0⟩,
  ⟨2863, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨2864, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2865, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2866, "Lei 27/1992", "decreto", "3", "", "a", "1992-08-31", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨2867, "Lei 27/1992", "decreto", "3", "", "b", "1992-08-31", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2868, "Lei 27/1992", "decreto", "3", "", "a", "1992-08-31", .amend, 1440, 4320, false, .none, .none, 0, 0⟩,
  ⟨2869, "Lei 27/1992", "decreto", "3", "", "b", "1992-08-31", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2870, "Lei 27/1992", "decreto", "3", "", "c", "1992-08-31", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2871, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2872, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2873, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 3600, 7200, false, .none, .none, 0, 0⟩,
  ⟨2874, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 4320, 7200, false, .none, .none, 0, 0⟩,
  ⟨2875, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2876, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2877, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 0, 90, false, .alt, .days, 0, 30⟩,
  ⟨2878, "Lei 27/1992", "decreto", "3", "", "", "1992-08-31", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2879, "Lei 2/1993", "decreto", "3", "", "c", "1993-01-06", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2880, "DL 132/1993", "decreto", "3", "1", "", "1993-04-23", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2881, "DL 132/1993", "decreto", "3", "2", "", "1993-04-23", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨2882, "DL 132/1993", "decreto", "3", "1", "", "1993-04-23", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2883, "DL 132/1993", "decreto", "3", "3", "a", "1993-04-23", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2884, "DL 132/1993", "decreto", "3", "3", "b", "1993-04-23", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2885, "DL 394/1993", "decreto", "23", "4", "", "1993-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2886, "DL 394/1993", "decreto", "24", "1", "", "1993-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2887, "DL 394/1993", "decreto", "24", "4", "", "1993-11-24", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨2888, "DL 394/1993", "decreto", "25", "1", "", "1993-11-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2889, "DL 394/1993", "decreto", "25", "2", "", "1993-11-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2890, "DL 394/1993", "decreto", "27", "2", "", "1993-11-24", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨2891, "DL 394/1993", "decreto", "27", "3", "", "1993-11-24", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2892, "Lei 3/1994", "decreto", "53-A", "1", "", "1994-02-28", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2893, "Lei 3/1994", "decreto", "53-A", "2", "", "1994-02-28", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2894, "Lei 3/1994", "decreto", "53-B", "", "", "1994-02-28", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2895, "Lei 4/1994", "decreto", "6", "1", "", "1994-03-09", .amend, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨2896, "Lei 4/1994", "decreto", "6", "2", "", "1994-03-09", .amend, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2897, "Lei 11/1994", "decreto", "1", "3", "a", "1994-05-11", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2898, "Lei 11/1994", "decreto", "1", "3", "b", "1994-05-11", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2899, "Lei 11/1994", "decreto", "1", "3", "c", "1994-05-11", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2900, "Lei 11/1994", "decreto", "1", "3", "d", "1994-05-11", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2901, "Lei 15/1994", "decreto", "1", "", "s", "1994-05-11", .other, 0, 360, false, .cumOpt, .general, 0, 0⟩,
  ⟨2902, "Lei 15/1994", "decreto", "1", "", "cc", "1994-05-11", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2903, "Lei 15/1994", "decreto", "8", "", "d", "1994-05-11", .other, 0, 2880, false, .none, .none, 0, 0⟩,
  ⟨2904, "DL 250/1994", "decreto", "73-A", "2", "", "1994-10-15", .amend, 180, 1800, false, .alt, .days, 0, 180⟩,
  ⟨2905, "DL 10/1995", "anexo", "108", "1", "", "1995-01-19", .other, 0, 720, false, .cum, .days, 0, 200⟩,
  ⟨2906, "DL 10/1995", "anexo", "110", "", "", "1995-01-19", .other, 0, 180, false, .cum, .days, 0, 50⟩,
  ⟨2907, "DL 10/1995", "anexo", "115", "", "", "1995-01-19", .other, 0, 720, false, .cum, .days, 0, 200⟩,
  ⟨2908, "DL 16/1995", "decreto", "260", "", "", "1995-01-24", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2909, "DL 16/1995", "decreto", "261", "", "", "1995-01-24", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2910, "DL 16/1995", "decreto", "262", "1", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2911, "DL 16/1995", "decreto", "262", "3", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2912, "DL 16/1995", "decreto", "263", "", "", "1995-01-24", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2913, "DL 16/1995", "decreto", "264", "1", "", "1995-01-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2914, "DL 16/1995", "decreto", "264", "2", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2915, "DL 16/1995", "decreto", "265", "", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2916, "DL 16/1995", "decreto", "267", "", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2917, "DL 16/1995", "decreto", "268", "1", "", "1995-01-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2918, "Lei 4/1995", "decreto", "28", "4", "", "1995-02-21", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2919, "DL 140/1995", "decreto", "27-D", "1", "", "1995-06-14", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨2920, "DL 140/1995", "decreto", "27-D", "2", "", "1995-06-14", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2921, "Lei 32/1995", "decreto", "2", "", "a", "1995-08-18", .amend, 1440, 4320, false, .none, .none, 0, 0⟩,
  ⟨2922, "Lei 32/1995", "decreto", "2", "", "b", "1995-08-18", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2923, "Lei 32/1995", "decreto", "2", "", "c", "1995-08-18", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2924, "Lei 90-A/1995", "decreto", "2", "", "v", "1995-09-01", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨2925, "Lei 90-C/1995", "decreto", "2", "", "x", "1995-09-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2926, "Lei 10-B/1996", "decreto", "40", "1", "", "1996-03-23", .amend, 180, 1080, false, .cum, .days, 0, 200⟩,
  ⟨2927, "Lei 45/1996", "decreto", "1", "1", "", "1996-09-03", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨2928, "Lei 50/1996", "decreto", "2", "3", "", "1996-09-04", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨2929, "Lei 2/1997", "anexo", "32", "", "", "1997-01-18", .other, 0, 0, false, .none, .days, 150, 300⟩,
  ⟨2930, "Lei 75/1997", "decreto", "3", "", "", "1997-07-18", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2931, "Lei 93/1997", "decreto", "1", "1", "", "1997-08-16", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2932, "DL 316/1997", "decreto", "1", "1", "", "1997-11-19", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2933, "DL 316/1997", "decreto", "1", "1", "", "1997-11-19", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨2934, "DL 316/1997", "anexo", "11", "1", "", "1997-11-19", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2935, "DL 316/1997", "anexo", "11", "1", "", "1997-11-19", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨2936, "Lei 130-A/1997", "decreto", "16", "", "", "1997-12-31", .other, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨2937, "Lei 8/1998", "decreto", "2", "", "m", "1998-02-13", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2938, "Lei 8/1998", "decreto", "2", "", "n", "1998-02-13", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2939, "Lei 31-A/1998", "decreto", "61", "1", "", "1998-07-14", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨2940, "Lei 31-A/1998", "decreto", "63", "1", "", "1998-07-14", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2941, "Lei 31-A/1998", "decreto", "63", "3", "", "1998-07-14", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨2942, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2943, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨2944, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨2945, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2946, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2947, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2948, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2949, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2950, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨2951, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2952, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨2953, "Lei 65/1998", "decreto", "2", "3", "", "1998-09-02", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2954, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2955, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨2956, "Lei 65/1998", "decreto", "2", "3", "", "1998-09-02", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2957, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨2958, "Lei 65/1998", "decreto", "2", "4", "", "1998-09-02", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2959, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨2960, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨2961, "Lei 65/1998", "decreto", "2", "2", "", "1998-09-02", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2962, "Lei 65/1998", "decreto", "2", "1", "", "1998-09-02", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2963, "Lei 65/1998", "decreto", "2", "3", "", "1998-09-02", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨2964, "Lei 65/1998", "decreto", "2", "4", "", "1998-09-02", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨2965, "Lei 65/1998", "decreto", "2", "4", "", "1998-09-02", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨2966, "Lei 65/1998", "decreto", "2", "4", "", "1998-09-02", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨2967, "Lei 11/1999", "decreto", "3", "", "", "1999-03-15", .amend, 180, 1080, false, .alt, .days, 0, 360⟩,
  ⟨2968, "Lei 12/1999", "decreto", "2", "", "", "1999-03-15", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2969, "Lei 29/1999", "decreto", "1", "1", "", "1999-05-12", .other, 0, 2880, false, .none, .none, 0, 0⟩,
  ⟨2970, "DL 274/1999", "decreto", "20", "1", "", "1999-07-22", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨2971, "Lei 106/1999", "decreto", "4", "1", "a", "1999-07-26", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2972, "Lei 106/1999", "decreto", "4", "1", "b", "1999-07-26", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2973, "Lei 106/1999", "decreto", "4", "1", "c", "1999-07-26", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2974, "Lei 106/1999", "decreto", "4", "1", "d", "1999-07-26", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2975, "Lei 106/1999", "decreto", "4", "1", "e", "1999-07-26", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2976, "Lei 106/1999", "decreto", "4", "1", "f", "1999-07-26", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2977, "Lei 1/2000", "decreto", "2", "1", "l", "2000-03-16", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨2978, "Lei 2/2000", "decreto", "2", "4", "", "2000-03-16", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨2979, "LO 2/2000", "decreto", "1", "4", "", "2000-07-14", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2980, "LO 2/2000", "anexo", "129", "", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2981, "LO 2/2000", "anexo", "130", "", "", "2000-07-14", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2982, "LO 2/2000", "anexo", "131", "", "", "2000-07-14", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2983, "LO 2/2000", "anexo", "136", "", "", "2000-07-14", .legacy, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨2984, "LO 2/2000", "anexo", "137", "", "", "2000-07-14", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2985, "LO 2/2000", "anexo", "138", "", "", "2000-07-14", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2986, "LO 2/2000", "anexo", "140", "1", "", "2000-07-14", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2987, "LO 2/2000", "anexo", "141", "", "", "2000-07-14", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨2988, "LO 2/2000", "anexo", "142", "1", "", "2000-07-14", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2989, "LO 2/2000", "anexo", "142", "2", "", "2000-07-14", .legacy, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨2990, "LO 2/2000", "anexo", "143", "2", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2991, "LO 2/2000", "anexo", "143", "3", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2992, "LO 2/2000", "anexo", "144", "", "", "2000-07-14", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2993, "LO 2/2000", "anexo", "145", "", "", "2000-07-14", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨2994, "LO 2/2000", "anexo", "146", "", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2995, "LO 2/2000", "anexo", "147", "", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨2996, "LO 2/2000", "anexo", "148", "1", "", "2000-07-14", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨2997, "LO 2/2000", "anexo", "149", "1", "", "2000-07-14", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2998, "LO 2/2000", "anexo", "149", "2", "", "2000-07-14", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨2999, "LO 2/2000", "anexo", "150", "", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3000, "LO 2/2000", "anexo", "151", "", "", "2000-07-14", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3001, "LO 2/2000", "anexo", "152", "1", "", "2000-07-14", .legacy, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3002, "LO 2/2000", "anexo", "153", "2", "", "2000-07-14", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3003, "LO 2/2000", "anexo", "154", "", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3004, "LO 2/2000", "anexo", "155", "1", "", "2000-07-14", .legacy, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3005, "LO 2/2000", "anexo", "157", "", "", "2000-07-14", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3006, "LO 2/2000", "anexo", "158", "", "", "2000-07-14", .legacy, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3007, "LO 2/2000", "anexo", "159", "", "", "2000-07-14", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3008, "DL 143/2000", "decreto", "8", "", "", "2000-07-15", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3009, "Lei 27/2000", "decreto", "2", "", "m", "2000-09-08", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3010, "Lei 13/2001", "decreto", "1", "1", "", "2001-06-04", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3011, "Lei 77/2001", "decreto", "único", "1", "", "2001-07-13", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3012, "Lei 97/2001", "decreto", "único", "1", "", "2001-08-25", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3013, "Lei 97/2001", "decreto", "único", "2", "", "2001-08-25", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3014, "Lei 97/2001", "decreto", "único", "2", "a", "2001-08-25", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3015, "Lei 97/2001", "decreto", "único", "1", "", "2001-08-25", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3016, "Lei 97/2001", "decreto", "único", "1", "", "2001-08-25", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3017, "Lei 99/2001", "decreto", "único", "", "", "2001-08-25", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3018, "Lei 99/2001", "decreto", "único", "2", "", "2001-08-25", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3019, "Lei 99/2001", "decreto", "único", "3", "", "2001-08-25", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3020, "Lei 99/2001", "decreto", "único", "4", "", "2001-08-25", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3021, "Lei 99/2001", "decreto", "único", "3", "", "2001-08-25", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3022, "Lei 108/2001", "decreto", "1", "1", "a", "2001-11-28", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3023, "Lei 108/2001", "decreto", "1", "1", "b", "2001-11-28", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3024, "Lei 108/2001", "decreto", "1", "2", "", "2001-11-28", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3025, "Lei 108/2001", "decreto", "1", "1", "", "2001-11-28", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3026, "Lei 108/2001", "decreto", "1", "1", "", "2001-11-28", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3027, "Lei 108/2001", "decreto", "2", "1", "", "2001-11-28", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3028, "Lei 108/2001", "decreto", "2", "1", "", "2001-11-28", .amend, 0, 1080, false, .alt, .days, 0, 300⟩,
  ⟨3029, "Lei 108/2001", "decreto", "2", "1", "", "2001-11-28", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3030, "Lei 108/2001", "decreto", "2", "2", "", "2001-11-28", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3031, "Lei 108/2001", "decreto", "3", "1", "", "2001-11-28", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3032, "Lei 3/2002", "decreto", "1", "2", "", "2002-01-08", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3033, "Decreto lei 8-C/2002", "decreto", "202", "", "", "2002-01-11", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3034, "DL 201/2002", "anexo", "200", "", "", "2002-09-26", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3035, "Lei 39/2003", "decreto", "10", "", "a", "2003-08-22", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3036, "Lei 39/2003", "decreto", "10", "", "b", "2003-08-22", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3037, "Lei 39/2003", "decreto", "10", "", "c", "2003-08-22", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3038, "Lei 50/2003", "decreto", "2", "", "c", "2003-08-22", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3039, "Lei 50/2003", "decreto", "2", "", "d", "2003-08-22", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3040, "DL 251/2003", "anexo", "202", "", "", "2003-10-14", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3041, "Lei 7/2004", "decreto", "3", "2", "", "2004-03-05", .amend, 0, 1440, false, .cum, .days, 0, 360⟩,
  ⟨3042, "Lei 24/2004", "decreto", "2", "", "i", "2004-06-25", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3043, "Lei 24/2004", "decreto", "2", "", "ii", "2004-06-25", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3044, "Lei 24/2004", "decreto", "2", "", "iii", "2004-06-25", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3045, "Lei 24/2004", "decreto", "2", "", "iv", "2004-06-25", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3046, "Lei 24/2004", "decreto", "2", "", "vi", "2004-06-25", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3047, "Lei 24/2004", "decreto", "2", "", "vii", "2004-06-25", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3048, "Lei 24/2004", "decreto", "2", "", "viii", "2004-06-25", .amend, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3049, "Lei 50/2004", "decreto", "3", "1", "", "2004-08-24", .amend, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨3050, "Lei 50/2004", "decreto", "3", "2", "", "2004-08-24", .amend, 0, 180, false, .alt, .days, 0, 20⟩,
  ⟨3051, "Lei 50/2004", "decreto", "3", "2", "", "2004-08-24", .amend, 0, 0, false, .none, .days, 0, 25⟩,
  ⟨3052, "LO 4/2004", "anexo", "5", "2", "", "2004-11-06", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3053, "LO 4/2004", "anexo", "28", "4", "", "2004-11-06", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3054, "Lei 55/2005", "decreto", "8", "", "", "2005-11-18", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3055, "Lei 55/2005", "decreto", "8", "", "", "2005-11-18", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3056, "DL 52/2006", "decreto", "2", "1", "", "2006-03-15", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3057, "DL 52/2006", "decreto", "2", "2", "", "2006-03-15", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3058, "Lei 31/2006", "anexo", "11", "", "", "2006-07-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3059, "LO 5/2006", "decreto", "1", "5", "", "2006-08-31", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3060, "LO 5/2006", "decreto", "1", "5", "", "2006-08-31", .amend, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3061, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨3062, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3063, "LO 5/2006", "decreto", "1", "1", "", "2006-08-31", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3064, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3065, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3066, "LO 5/2006", "decreto", "1", "3", "", "2006-08-31", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3067, "LO 5/2006", "decreto", "1", "3", "", "2006-08-31", .amend, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3068, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3069, "LO 5/2006", "decreto", "1", "1", "", "2006-08-31", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3070, "LO 5/2006", "decreto", "1", "1", "", "2006-08-31", .amend, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3071, "LO 5/2006", "decreto", "1", "2", "", "2006-08-31", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3072, "LO 5/2006", "decreto", "2", "3", "", "2006-08-31", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3073, "LO 5/2006", "anexo", "130", "", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3074, "LO 5/2006", "anexo", "131", "", "", "2006-08-31", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3075, "LO 5/2006", "anexo", "132", "", "", "2006-08-31", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3076, "LO 5/2006", "anexo", "137", "", "", "2006-08-31", .other, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨3077, "LO 5/2006", "anexo", "138", "", "", "2006-08-31", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3078, "LO 5/2006", "anexo", "139", "", "", "2006-08-31", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3079, "LO 5/2006", "anexo", "141", "1", "", "2006-08-31", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3080, "LO 5/2006", "anexo", "142", "", "", "2006-08-31", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3081, "LO 5/2006", "anexo", "143", "1", "", "2006-08-31", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3082, "LO 5/2006", "anexo", "143", "2", "", "2006-08-31", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3083, "LO 5/2006", "anexo", "144", "2", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3084, "LO 5/2006", "anexo", "144", "3", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3085, "LO 5/2006", "anexo", "145", "", "", "2006-08-31", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3086, "LO 5/2006", "anexo", "146", "", "", "2006-08-31", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3087, "LO 5/2006", "anexo", "147", "", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3088, "LO 5/2006", "anexo", "148", "", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3089, "LO 5/2006", "anexo", "149", "2", "", "2006-08-31", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3090, "LO 5/2006", "anexo", "150", "", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3091, "LO 5/2006", "anexo", "151", "", "", "2006-08-31", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3092, "LO 5/2006", "anexo", "152", "1", "", "2006-08-31", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3093, "LO 5/2006", "anexo", "153", "1", "", "2006-08-31", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3094, "LO 5/2006", "anexo", "154", "", "", "2006-08-31", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3095, "LO 5/2006", "anexo", "155", "", "", "2006-08-31", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3096, "DL 357-A/2007", "anexo", "378", "1", "", "2007-10-31", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3097, "DL 357-A/2007", "anexo", "378", "2", "", "2007-10-31", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3098, "DL 357-A/2007", "anexo", "379", "1", "", "2007-10-31", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3099, "DL 357-A/2007", "anexo", "379", "3", "", "2007-10-31", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3100, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 25/2007/M", "decreto", "5", "", "", "2007-11-21", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3101, "DL 1/2008", "anexo", "200", "", "", "2008-01-03", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3102, "Lei 16/2008", "anexo", "197", "1", "", "2008-04-01", .other, 0, 1080, false, .cum, .days, 150, 250⟩,
  ⟨3103, "Lei 16/2008", "anexo", "197", "2", "", "2008-04-01", .other, 0, 0, false, .none, .days, 50, 150⟩,
  ⟨3104, "Lei 16/2008", "anexo", "199", "2", "", "2008-04-01", .other, 0, 0, false, .none, .days, 0, 50⟩,
  ⟨3105, "Lei 16/2008", "anexo", "218", "1", "", "2008-04-01", .other, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨3106, "Lei 16/2008", "anexo", "218", "2", "", "2008-04-01", .other, 0, 0, false, .none, .days, 0, 25⟩,
  ⟨3107, "Lei 16/2008", "anexo", "219", "", "", "2008-04-01", .other, 0, 180, false, .alt, .days, 0, 20⟩,
  ⟨3108, "Lei 16/2008", "anexo", "224", "1", "", "2008-04-01", .other, 0, 360, false, .alt, .days, 0, 100⟩,
  ⟨3109, "Lei 16/2008", "anexo", "224", "2", "", "2008-04-01", .other, 0, 0, false, .none, .days, 0, 25⟩,
  ⟨3110, "Lei 16/2008", "anexo2", "321", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3111, "Lei 16/2008", "anexo2", "322", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3112, "Lei 16/2008", "anexo2", "323", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3113, "Lei 16/2008", "anexo2", "324", "", "", "2008-04-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3114, "Lei 16/2008", "anexo2", "325", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3115, "Lei 16/2008", "anexo2", "326", "1", "", "2008-04-01", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3116, "Lei 16/2008", "anexo2", "327", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3117, "Lei 16/2008", "anexo2", "328", "", "", "2008-04-01", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3118, "DL 143/2008", "anexo", "321", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3119, "DL 143/2008", "anexo", "322", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3120, "DL 143/2008", "anexo", "323", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3121, "DL 143/2008", "anexo", "324", "", "", "2008-07-25", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3122, "DL 143/2008", "anexo", "325", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3123, "DL 143/2008", "anexo", "326", "1", "", "2008-07-25", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3124, "DL 143/2008", "anexo", "327", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3125, "DL 143/2008", "anexo", "328", "", "", "2008-07-25", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3126, "Lei 38/2008", "decreto", "3", "1", "", "2008-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3127, "Lei 61/2008", "decreto", "7", "1", "", "2008-10-31", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3128, "Lei 61/2008", "decreto", "7", "2", "", "2008-10-31", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3129, "Lei 61/2008", "decreto", "7", "4", "", "2008-10-31", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3130, "Lei 61/2008", "decreto", "7", "1", "", "2008-10-31", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3131, "DL 2/2009", "anexo", "202", "", "", "2009-01-05", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3132, "LO 1/2009", "decreto", "2", "3", "", "2009-01-19", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3133, "LO 1/2009", "anexo", "134", "", "", "2009-01-19", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3134, "LO 1/2009", "anexo", "135", "", "", "2009-01-19", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3135, "LO 1/2009", "anexo", "136", "", "", "2009-01-19", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3136, "LO 1/2009", "anexo", "141", "", "", "2009-01-19", .other, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨3137, "LO 1/2009", "anexo", "142", "", "", "2009-01-19", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3138, "LO 1/2009", "anexo", "143", "", "", "2009-01-19", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3139, "LO 1/2009", "anexo", "145", "1", "", "2009-01-19", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3140, "LO 1/2009", "anexo", "146", "", "", "2009-01-19", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3141, "LO 1/2009", "anexo", "147", "1", "", "2009-01-19", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3142, "LO 1/2009", "anexo", "147", "2", "", "2009-01-19", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3143, "LO 1/2009", "anexo", "148", "2", "", "2009-01-19", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3144, "LO 1/2009", "anexo", "149", "", "", "2009-01-19", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3145, "LO 1/2009", "anexo", "150", "", "", "2009-01-19", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3146, "LO 1/2009", "anexo", "151", "", "", "2009-01-19", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3147, "LO 1/2009", "anexo", "153", "", "", "2009-01-19", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3148, "LO 1/2009", "anexo", "154", "", "", "2009-01-19", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3149, "LO 1/2009", "anexo", "155", "2", "", "2009-01-19", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3150, "LO 1/2009", "anexo", "156", "", "", "2009-01-19", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3151, "LO 1/2009", "anexo", "157", "1", "", "2009-01-19", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3152, "LO 1/2009", "anexo", "158", "1", "", "2009-01-19", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3153, "LO 1/2009", "anexo", "159", "", "", "2009-01-19", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3154, "LO 1/2009", "anexo", "160", "", "", "2009-01-19", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3155, "LO 1/2009", "anexo", "164-A", "", "", "2009-01-19", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3156, "Lei 17/2009", "decreto", "86", "1", "a", "2009-05-06", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3157, "Lei 17/2009", "decreto", "86", "1", "b", "2009-05-06", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3158, "Lei 17/2009", "decreto", "86", "1", "c", "2009-05-06", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3159, "Lei 17/2009", "decreto", "86", "1", "d", "2009-05-06", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3160, "Lei 17/2009", "decreto", "88", "1", "", "2009-05-06", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3161, "Lei 17/2009", "decreto", "89", "", "", "2009-05-06", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3162, "Lei 17/2009", "anexo", "86", "1", "a", "2009-05-06", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3163, "Lei 17/2009", "anexo", "86", "1", "b", "2009-05-06", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3164, "Lei 17/2009", "anexo", "86", "1", "c", "2009-05-06", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3165, "Lei 17/2009", "anexo", "86", "1", "d", "2009-05-06", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3166, "Lei 17/2009", "anexo", "88", "1", "", "2009-05-06", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3167, "Lei 17/2009", "anexo", "89", "", "", "2009-05-06", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3168, "Lei 18/2009", "anexo", "21", "1", "", "2009-05-11", .other, 1440, 4320, false, .none, .none, 0, 0⟩,
  ⟨3169, "Lei 18/2009", "anexo", "21", "2", "", "2009-05-11", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨3170, "Lei 18/2009", "anexo", "21", "4", "", "2009-05-11", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3171, "Lei 18/2009", "anexo", "22", "1", "", "2009-05-11", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3172, "Lei 18/2009", "anexo", "22", "2", "", "2009-05-11", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3173, "Lei 18/2009", "anexo", "22", "3", "a", "2009-05-11", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3174, "Lei 18/2009", "anexo", "22", "3", "b", "2009-05-11", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3175, "Lei 18/2009", "anexo", "26", "1", "", "2009-05-11", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3176, "Lei 18/2009", "anexo", "26", "1", "", "2009-05-11", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3177, "Lei 18/2009", "anexo", "28", "1", "", "2009-05-11", .other, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨3178, "Lei 18/2009", "anexo", "28", "2", "", "2009-05-11", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨3179, "Lei 18/2009", "anexo", "28", "4", "a", "2009-05-11", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3180, "Lei 18/2009", "anexo", "28", "4", "b", "2009-05-11", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3181, "Lei 18/2009", "anexo", "29", "1", "", "2009-05-11", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3182, "Lei 18/2009", "anexo", "29", "2", "", "2009-05-11", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3183, "Lei 18/2009", "anexo", "30", "1", "", "2009-05-11", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3184, "Lei 18/2009", "anexo", "30", "2", "", "2009-05-11", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3185, "Lei 18/2009", "anexo", "30", "3", "", "2009-05-11", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3186, "Lei 18/2009", "anexo", "32", "", "", "2009-05-11", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3187, "Lei 18/2009", "anexo", "40", "1", "", "2009-05-11", .other, 0, 90, false, .alt, .days, 0, 30⟩,
  ⟨3188, "Lei 18/2009", "anexo", "40", "2", "", "2009-05-11", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3189, "Lei 18/2009", "anexo", "53", "4", "", "2009-05-11", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3190, "Lei 32/2010", "decreto", "1", "1", "", "2010-09-02", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3191, "Lei 32/2010", "decreto", "1", "2", "", "2010-09-02", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3192, "Lei 32/2010", "decreto", "1", "1", "", "2010-09-02", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3193, "Lei 32/2010", "decreto", "1", "2", "", "2010-09-02", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3194, "Lei 32/2010", "decreto", "1", "1", "", "2010-09-02", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3195, "Lei 32/2010", "decreto", "2", "1", "", "2010-09-02", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3196, "Lei 32/2010", "decreto", "2", "2", "", "2010-09-02", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3197, "Lei 41/2010", "decreto", "1", "1", "", "2010-09-03", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3198, "Lei 41/2010", "decreto", "1", "2", "", "2010-09-03", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3199, "Lei 41/2010", "decreto", "1", "1", "", "2010-09-03", .amend, 720, 2880, false, .none, .none, 0, 0⟩
]

def frames8 : List Frame := [
  ⟨3200, "Lei 41/2010", "decreto", "1", "2", "", "2010-09-03", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3201, "Lei 41/2010", "decreto", "1", "1", "", "2010-09-03", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3202, "Lei 41/2010", "decreto", "1", "2", "", "2010-09-03", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3203, "Lei 41/2010", "decreto", "2", "1", "", "2010-09-03", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3204, "Lei 41/2010", "decreto", "2", "2", "", "2010-09-03", .amend, 360, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3205, "Lei 8/2011", "decreto", "74", "1", "", "2011-04-11", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3206, "Lei 8/2011", "anexo", "72", "1", "", "2011-04-11", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨3207, "Lei 8/2011", "anexo", "74", "1", "", "2011-04-11", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3208, "Lei 8/2011", "anexo", "74", "3", "", "2011-04-11", .other, 0, 1080, false, .alt, .days, 0, 320⟩,
  ⟨3209, "Lei 12/2011", "decreto", "86", "1", "a", "2011-04-27", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3210, "Lei 12/2011", "decreto", "86", "1", "d", "2011-04-27", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3211, "Lei 12/2011", "anexo", "86", "1", "a", "2011-04-27", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3212, "Lei 12/2011", "anexo", "86", "1", "b", "2011-04-27", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3213, "Lei 12/2011", "anexo", "86", "1", "c", "2011-04-27", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3214, "Lei 12/2011", "anexo", "86", "1", "d", "2011-04-27", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3215, "Lei 12/2011", "anexo", "88", "1", "", "2011-04-27", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3216, "Lei 12/2011", "anexo", "89", "", "", "2011-04-27", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3217, "Lei 17/2011", "decreto", "2", "3", "", "2011-05-03", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3218, "Lei 17/2011", "decreto", "2", "4", "", "2011-05-03", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3219, "Lei 17/2011", "decreto", "2", "5", "", "2011-05-03", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3220, "Lei 56/2011", "decreto", "1", "1", "", "2011-11-15", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3221, "Lei 56/2011", "decreto", "1", "1", "", "2011-11-15", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3222, "Lei 56/2011", "decreto", "1", "3", "", "2011-11-15", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨3223, "Lei 56/2011", "decreto", "1", "2", "", "2011-11-15", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3224, "Lei 56/2011", "decreto", "1", "3", "", "2011-11-15", .amend, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨3225, "Lei 56/2011", "decreto", "1", "5", "", "2011-11-15", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨3226, "Lei 56/2011", "decreto", "1", "2", "", "2011-11-15", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3227, "Lei 56/2011", "decreto", "1", "6", "", "2011-11-15", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3228, "Lei 56/2011", "decreto", "1", "4", "", "2011-11-15", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3229, "Lei 56/2011", "decreto", "2", "1", "", "2011-11-15", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3230, "Lei 56/2011", "decreto", "2", "2", "", "2011-11-15", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3231, "Lei 56/2011", "decreto", "2", "3", "", "2011-11-15", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3232, "Lei 56/2011", "decreto", "2", "3", "", "2011-11-15", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨3233, "DL 31-A/2012", "anexo", "200", "", "", "2012-02-10", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3234, "Lei 29/2012", "decreto", "183", "2", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3235, "Lei 29/2012", "decreto", "184", "1", "", "2012-08-09", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3236, "Lei 29/2012", "decreto", "184", "3", "", "2012-08-09", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3237, "Lei 29/2012", "decreto", "185", "1", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3238, "Lei 29/2012", "decreto", "185", "2", "", "2012-08-09", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3239, "Lei 29/2012", "decreto", "186", "1", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3240, "Lei 29/2012", "decreto", "186", "2", "", "2012-08-09", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3241, "Lei 29/2012", "decreto", "213", "1", "", "2012-08-09", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3242, "Lei 29/2012", "decreto", "213", "2", "", "2012-08-09", .amend, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3243, "Lei 29/2012", "decreto", "213", "3", "", "2012-08-09", .amend, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3244, "Lei 29/2012", "decreto", "213", "4", "", "2012-08-09", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3245, "Lei 29/2012", "decreto", "213", "5", "", "2012-08-09", .amend, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3246, "Lei 29/2012", "anexo", "183", "1", "", "2012-08-09", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3247, "Lei 29/2012", "anexo", "183", "2", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3248, "Lei 29/2012", "anexo", "183", "3", "", "2012-08-09", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3249, "Lei 29/2012", "anexo", "184", "1", "", "2012-08-09", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3250, "Lei 29/2012", "anexo", "184", "3", "", "2012-08-09", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3251, "Lei 29/2012", "anexo", "185", "1", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3252, "Lei 29/2012", "anexo", "185", "2", "", "2012-08-09", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3253, "Lei 29/2012", "anexo", "185-A", "1", "", "2012-08-09", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3254, "Lei 29/2012", "anexo", "185-A", "2", "", "2012-08-09", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3255, "Lei 29/2012", "anexo", "185-A", "3", "", "2012-08-09", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3256, "Lei 29/2012", "anexo", "185-A", "4", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3257, "Lei 29/2012", "anexo", "185-A", "5", "", "2012-08-09", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3258, "Lei 29/2012", "anexo", "186", "1", "", "2012-08-09", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3259, "Lei 29/2012", "anexo", "186", "2", "", "2012-08-09", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3260, "Lei 29/2012", "anexo", "187", "1", "", "2012-08-09", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨3261, "Lei 46/2013", "decreto", "2", "1", "", "2013-07-04", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3262, "Lei 46/2013", "decreto", "2", "2", "", "2013-07-04", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3263, "Lei 46/2013", "decreto", "3", "1", "", "2013-07-04", .amend, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3264, "Lei 46/2013", "anexo2", "31", "1", "", "2013-07-04", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3265, "Lei 46/2013", "anexo2", "31", "2", "", "2013-07-04", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3266, "Lei 46/2013", "anexo2", "32", "1", "", "2013-07-04", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3267, "Lei 46/2013", "anexo2", "33", "", "", "2013-07-04", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3268, "Lei 46/2013", "anexo2", "33-A", "1", "", "2013-07-04", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3269, "Lei 50/2013", "decreto", "2", "1", "a", "2013-07-24", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3270, "Lei 50/2013", "decreto", "2", "1", "d", "2013-07-24", .amend, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3271, "Lei 50/2013", "decreto", "2", "5", "", "2013-07-24", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3272, "Lei 52/2013", "decreto", "2", "1", "", "2013-07-25", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3273, "Lei 52/2013", "decreto", "2", "2", "", "2013-07-25", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3274, "Lei 52/2013", "decreto", "2", "2", "", "2013-07-25", .amend, 180, 1440, false, .alt, .days, 0, 600⟩,
  ⟨3275, "Lei 52/2013", "anexo", "27", "1", "", "2013-07-25", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3276, "Lei 52/2013", "anexo", "28", "1", "", "2013-07-25", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3277, "Lei 52/2013", "anexo", "29", "1", "", "2013-07-25", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3278, "Lei 52/2013", "anexo", "29", "2", "", "2013-07-25", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3279, "Lei 52/2013", "anexo", "30", "1", "", "2013-07-25", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3280, "Lei 52/2013", "anexo", "31", "", "", "2013-07-25", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3281, "Lei 52/2013", "anexo", "32", "1", "", "2013-07-25", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3282, "Lei 52/2013", "anexo", "32", "2", "", "2013-07-25", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3283, "Lei 52/2013", "anexo", "33", "", "", "2013-07-25", .other, 180, 1440, false, .alt, .days, 0, 600⟩,
  ⟨3284, "LO 1/2014", "anexo", "14-A", "1", "", "2014-01-09", .other, 0, 720, false, .cum, .days, 0, 100⟩,
  ⟨3285, "LO 1/2014", "anexo", "14-B", "", "", "2014-01-09", .other, 0, 360, false, .cum, .days, 0, 50⟩,
  ⟨3286, "Lei 5/2014", "decreto", "3", "1", "", "2014-02-12", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3287, "Lei 5/2014", "decreto", "3", "2", "", "2014-02-12", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3288, "Lei 5/2014", "decreto", "3", "3", "a", "2014-02-12", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3289, "Lei 5/2014", "decreto", "3", "3", "b", "2014-02-12", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3290, "Lei 5/2014", "decreto", "3", "4", "a", "2014-02-12", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨3291, "Lei 5/2014", "decreto", "3", "4", "b", "2014-02-12", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3292, "Lei 5/2014", "anexo", "28-A", "1", "", "2014-02-12", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3293, "Lei 5/2014", "anexo", "28-A", "2", "", "2014-02-12", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3294, "Lei 5/2014", "anexo", "28-A", "3", "a", "2014-02-12", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3295, "Lei 5/2014", "anexo", "28-A", "3", "b", "2014-02-12", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3296, "Lei 5/2014", "anexo", "28-A", "4", "a", "2014-02-12", .other, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨3297, "Lei 5/2014", "anexo", "28-A", "4", "b", "2014-02-12", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3298, "Lei 69/2014", "decreto", "1", "1", "", "2014-08-29", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3299, "Lei 69/2014", "decreto", "1", "2", "", "2014-08-29", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3300, "Lei 69/2014", "decreto", "1", "2", "", "2014-08-29", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3301, "DL 157/2014", "anexo", "200", "", "", "2014-10-24", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3302, "LO 1/2015", "decreto", "2", "1", "", "2015-01-08", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3303, "LO 2/2015", "decreto", "177", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3304, "LO 2/2015", "decreto", "178", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3305, "LO 2/2015", "decreto", "179", "1", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3306, "LO 2/2015", "decreto", "179", "2", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3307, "LO 2/2015", "decreto", "180", "1", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3308, "LO 2/2015", "decreto", "181", "", "", "2015-02-12", .other, 180, 1080, false, .alt, .days, 60, 360⟩,
  ⟨3309, "LO 2/2015", "decreto", "182", "2", "", "2015-02-12", .other, 0, 180, false, .alt, .general, 60, 0⟩,
  ⟨3310, "LO 2/2015", "decreto", "183", "", "", "2015-02-12", .other, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨3311, "LO 2/2015", "decreto", "184", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3312, "LO 2/2015", "decreto", "185", "", "a", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3313, "LO 2/2015", "decreto", "185", "", "b", "2015-02-12", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨3314, "LO 2/2015", "decreto", "185", "", "c", "2015-02-12", .other, 0, 0, false, .none, .days, 0, 60⟩,
  ⟨3315, "LO 2/2015", "decreto", "186", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3316, "LO 2/2015", "decreto", "187", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3317, "LO 2/2015", "decreto", "188", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3318, "LO 2/2015", "decreto", "189", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3319, "LO 2/2015", "decreto", "190", "", "", "2015-02-12", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3320, "LO 2/2015", "decreto", "191", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3321, "LO 2/2015", "decreto", "192", "1", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3322, "LO 2/2015", "decreto", "193", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3323, "LO 2/2015", "decreto", "194", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3324, "LO 2/2015", "decreto", "195", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3325, "LO 2/2015", "decreto", "196", "", "", "2015-02-12", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3326, "LO 2/2015", "decreto", "197", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3327, "LO 2/2015", "decreto", "198", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3328, "LO 2/2015", "decreto", "199", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3329, "LO 2/2015", "decreto", "200", "1", "", "2015-02-12", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3330, "LO 2/2015", "decreto", "200", "2", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 120, 120⟩,
  ⟨3331, "LO 2/2015", "decreto", "201", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3332, "LO 2/2015", "decreto", "202", "", "", "2015-02-12", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3333, "LO 2/2015", "decreto", "203", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3334, "LO 2/2015", "decreto", "204", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3335, "LO 2/2015", "decreto", "205", "", "", "2015-02-12", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3336, "Lei 30/2015", "decreto", "1", "1", "a", "2015-04-22", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3337, "Lei 30/2015", "decreto", "1", "1", "b", "2015-04-22", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3338, "Lei 30/2015", "decreto", "1", "1", "", "2015-04-22", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3339, "Lei 30/2015", "decreto", "1", "1", "", "2015-04-22", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3340, "Lei 30/2015", "decreto", "2", "2", "", "2015-04-22", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3341, "Lei 30/2015", "decreto", "2", "1", "", "2015-04-22", .amend, 1080, 2880, false, .cum, .days, 0, 150⟩,
  ⟨3342, "Lei 30/2015", "decreto", "2", "1", "", "2015-04-22", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3343, "Lei 30/2015", "decreto", "2", "2", "", "2015-04-22", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3344, "Lei 30/2015", "decreto", "3", "1", "", "2015-04-22", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3345, "Lei 30/2015", "decreto", "3", "2", "", "2015-04-22", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3346, "Lei 30/2015", "decreto", "3", "1", "", "2015-04-22", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3347, "Lei 30/2015", "decreto", "3", "2", "", "2015-04-22", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3348, "Lei 60/2015", "decreto", "2", "4", "", "2015-06-24", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3349, "Lei 60/2015", "decreto", "2", "5", "", "2015-06-24", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3350, "Lei 60/2015", "decreto", "2", "8", "", "2015-06-24", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3351, "Lei 60/2015", "decreto", "2", "9", "", "2015-06-24", .amend, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3352, "Lei 60/2015", "decreto", "2", "10", "", "2015-06-24", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3353, "Lei 60/2015", "decreto", "2", "11", "", "2015-06-24", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3354, "Lei 60/2015", "decreto", "2", "12", "", "2015-06-24", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3355, "Lei 60/2015", "decreto", "2", "1", "", "2015-06-24", .amend, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨3356, "DL 130/2015", "decreto", "20", "", "", "2015-07-09", .other, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3357, "DL 130/2015", "decreto", "21", "1", "", "2015-07-09", .other, 0, 1800, false, .alt, .days, 0, 1200⟩,
  ⟨3358, "DL 130/2015", "decreto", "21", "2", "", "2015-07-09", .other, 0, 0, false, .none, .days, 0, 1200⟩,
  ⟨3359, "DL 130/2015", "decreto", "21", "3", "", "2015-07-09", .other, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨3360, "DL 130/2015", "decreto", "22", "1", "", "2015-07-09", .other, 0, 720, false, .alt, .days, 0, 600⟩,
  ⟨3361, "DL 130/2015", "decreto", "22", "3", "", "2015-07-09", .other, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨3362, "Lei 81/2015", "decreto", "2", "1", "", "2015-08-03", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3363, "Lei 81/2015", "decreto", "2", "2", "", "2015-08-03", .amend, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨3364, "Lei 81/2015", "decreto", "2", "3", "", "2015-08-03", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3365, "Lei 81/2015", "decreto", "2", "5", "", "2015-08-03", .amend, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨3366, "Lei 81/2015", "decreto", "2", "2", "", "2015-08-03", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3367, "Lei 81/2015", "decreto", "2", "3", "", "2015-08-03", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3368, "Lei 81/2015", "decreto", "2", "4", "", "2015-08-03", .amend, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨3369, "Lei 81/2015", "decreto", "2", "5", "", "2015-08-03", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3370, "Lei 81/2015", "decreto", "2", "7", "", "2015-08-03", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3371, "Lei 81/2015", "decreto", "2", "8", "", "2015-08-03", .amend, 0, 720, false, .alt, .days, 0, 360⟩,
  ⟨3372, "Lei 81/2015", "decreto", "2", "6", "", "2015-08-03", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3373, "Lei 83/2015", "decreto", "1", "1", "", "2015-08-05", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3374, "Lei 83/2015", "decreto", "1", "2", "", "2015-08-05", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3375, "Lei 83/2015", "decreto", "1", "1", "", "2015-08-05", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3376, "Lei 83/2015", "decreto", "1", "5", "", "2015-08-05", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3377, "Lei 83/2015", "decreto", "1", "5", "", "2015-08-05", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3378, "Lei 83/2015", "decreto", "2", "1", "b", "2015-08-05", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3379, "Lei 83/2015", "decreto", "2", "1", "c", "2015-08-05", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3380, "Lei 83/2015", "decreto", "2", "1", "", "2015-08-05", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3381, "Lei 83/2015", "decreto", "2", "1", "", "2015-08-05", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3382, "Lei 83/2015", "decreto", "2", "1", "", "2015-08-05", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3383, "Lei 83/2015", "decreto", "2", "2", "", "2015-08-05", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3384, "Lei 83/2015", "decreto", "2", "2", "", "2015-08-05", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3385, "Lei 83/2015", "decreto", "2", "2", "", "2015-08-05", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3386, "Lei 93/2015", "anexo", "44", "1", "", "2015-08-13", .other, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3387, "Lei 93/2015", "anexo", "45", "1", "", "2015-08-13", .other, 180, 1080, false, .none, .none, 0, 0⟩,
  ⟨3388, "Lei 93/2015", "anexo", "46", "1", "", "2015-08-13", .other, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3389, "Lei 103/2015", "decreto", "2", "3", "", "2015-08-24", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3390, "Lei 103/2015", "decreto", "2", "1", "", "2015-08-24", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3391, "Lei 103/2015", "decreto", "2", "2", "", "2015-08-24", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3392, "Lei 103/2015", "decreto", "2", "1", "", "2015-08-24", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3393, "Lei 103/2015", "decreto", "2", "3", "", "2015-08-24", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3394, "Lei 103/2015", "decreto", "2", "5", "", "2015-08-24", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3395, "Lei 103/2015", "decreto", "2", "6", "", "2015-08-24", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3396, "Lei 103/2015", "decreto", "2", "7", "", "2015-08-24", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3397, "Lei 103/2015", "decreto", "3", "1", "", "2015-08-24", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3398, "Lei 103/2015", "decreto", "3", "2", "", "2015-08-24", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3399, "Lei 103/2015", "decreto", "5", "13", "", "2015-08-24", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3400, "Lei 103/2015", "decreto", "5", "13", "", "2015-08-24", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3401, "Lei 103/2015", "decreto", "7", "1", "", "2015-08-24", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3402, "Lei 103/2015", "anexo", "13", "3", "a", "2015-08-24", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3403, "Lei 103/2015", "anexo", "14", "1", "", "2015-08-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3404, "Lei 156/2015", "anexo", "66", "2", "b", "2015-09-16", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3405, "Lei 156/2015", "anexo3", "66", "2", "b", "2015-09-16", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3406, "DL 221/2015", "anexo", "30", "1", "", "2015-10-08", .other, 0, 180, false, .alt, .days, 60, 200⟩,
  ⟨3407, "DL 221/2015", "anexo", "30", "2", "", "2015-10-08", .other, 0, 90, false, .alt, .days, 30, 100⟩,
  ⟨3408, "Lei 25/2016", "decreto", "2", "3", "", "2016-08-22", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3409, "Lei 25/2016", "decreto", "2", "1", "", "2016-08-22", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3410, "Lei 25/2016", "decreto", "2", "3", "", "2016-08-22", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3411, "Lei 25/2016", "decreto", "2", "5", "", "2016-08-22", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3412, "Lei 25/2016", "decreto", "2", "6", "", "2016-08-22", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3413, "Lei 25/2016", "decreto", "2", "2", "", "2016-08-22", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3414, "Lei 25/2016", "decreto", "2", "4", "", "2016-08-22", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3415, "Lei 39/2016", "decreto", "2", "1", "", "2016-12-19", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3416, "Lei 39/2016", "decreto", "2", "1", "", "2016-12-19", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3417, "Lei 39/2016", "decreto", "2", "1", "", "2016-12-19", .amend, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3418, "Lei 39/2016", "decreto", "2", "2", "b", "2016-12-19", .amend, 0, 0, false, .none, .days, 0, 90⟩,
  ⟨3419, "Lei 8/2017", "decreto", "5", "1", "", "2017-03-03", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3420, "Lei 8/2017", "decreto", "5", "5", "", "2017-03-03", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3421, "Lei 8/2017", "decreto", "5", "1", "", "2017-03-03", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3422, "Lei 8/2017", "decreto", "5", "1", "", "2017-03-03", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3423, "Lei 8/2017", "decreto", "5", "1", "", "2017-03-03", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3424, "Lei 8/2017", "decreto", "5", "2", "", "2017-03-03", .amend, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨3425, "Lei 8/2017", "decreto", "5", "1", "", "2017-03-03", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3426, "Lei 8/2017", "decreto", "5", "2", "", "2017-03-03", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3427, "Lei 8/2017", "decreto", "5", "2", "", "2017-03-03", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3428, "Lei 13/2017", "decreto", "2", "", "", "2017-05-02", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3429, "Lei 13/2017", "decreto", "2", "1", "", "2017-05-02", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3430, "Lei 13/2017", "decreto", "2", "2", "", "2017-05-02", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3431, "Lei 13/2017", "decreto", "2", "2", "", "2017-05-02", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3432, "Lei 13/2017", "decreto", "3", "1", "", "2017-05-02", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3433, "Lei 13/2017", "decreto", "3", "2", "", "2017-05-02", .amend, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3434, "Lei 13/2017", "decreto", "3", "3", "", "2017-05-02", .amend, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3435, "Lei 13/2017", "anexo", "8", "", "", "2017-05-02", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3436, "Lei 13/2017", "anexo", "9", "1", "", "2017-05-02", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3437, "Lei 13/2017", "anexo", "10", "1", "", "2017-05-02", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3438, "Lei 13/2017", "anexo", "10", "2", "", "2017-05-02", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3439, "Lei 13/2017", "anexo", "10-A", "1", "", "2017-05-02", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3440, "Lei 13/2017", "anexo", "10-A", "2", "", "2017-05-02", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3441, "Lei 13/2017", "anexo", "11", "1", "", "2017-05-02", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3442, "Lei 13/2017", "anexo", "11", "2", "", "2017-05-02", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3443, "Lei 13/2017", "anexo", "11-A", "", "", "2017-05-02", .other, 0, 1080, false, .alt, .days, 0, 600⟩,
  ⟨3444, "Lei 28/2017", "decreto", "2", "1", "", "2017-05-30", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3445, "Lei 28/2017", "decreto", "2", "2", "", "2017-05-30", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3446, "Lei 28/2017", "decreto", "2", "3", "", "2017-05-30", .amend, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨3447, "Lei 28/2017", "decreto", "2", "2", "", "2017-05-30", .amend, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨3448, "Lei 28/2017", "decreto", "3", "1", "", "2017-05-30", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3449, "Lei 28/2017", "decreto", "3", "2", "", "2017-05-30", .amend, 0, 1440, false, .alt, .days, 0, 240⟩,
  ⟨3450, "Lei 28/2017", "decreto", "3", "2", "", "2017-05-30", .amend, 0, 2880, false, .alt, .days, 0, 600⟩,
  ⟨3451, "Lei 28/2017", "decreto", "3", "4", "", "2017-05-30", .amend, 0, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3452, "Lei 28/2017", "decreto", "3", "1", "", "2017-05-30", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3453, "Lei 28/2017", "decreto", "3", "2", "", "2017-05-30", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3454, "Lei 30/2017", "anexo", "13", "1", "", "2017-05-30", .other, 180, 1080, false, .alt, .general, 60, 0⟩,
  ⟨3455, "Lei 58/2017", "anexo", "34", "", "", "2017-07-25", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3456, "Lei 58/2017", "anexo", "35", "", "", "2017-07-25", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3457, "Lei 58/2017", "anexo", "36", "1", "", "2017-07-25", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3458, "Lei 58/2017", "anexo", "37", "", "", "2017-07-25", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3459, "Lei 58/2017", "anexo", "38", "", "", "2017-07-25", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3460, "Lei 58/2017", "anexo", "39", "1", "", "2017-07-25", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3461, "Lei 58/2017", "anexo", "39", "3", "", "2017-07-25", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3462, "Lei 58/2017", "anexo", "39", "5", "", "2017-07-25", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3463, "Lei 58/2017", "anexo", "39", "6", "", "2017-07-25", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3464, "Lei 58/2017", "anexo", "39", "2", "", "2017-07-25", .other, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3465, "Lei 58/2017", "anexo", "39", "4", "", "2017-07-25", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3466, "Lei 58/2017", "anexo", "40", "1", "", "2017-07-25", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3467, "Lei 58/2017", "anexo", "42", "", "", "2017-07-25", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3468, "Lei 58/2017", "anexo", "43", "", "", "2017-07-25", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3469, "Lei 94/2017", "decreto", "2", "2", "", "2017-08-23", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3470, "Lei 102/2017", "anexo", "183", "1", "", "2017-08-28", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3471, "Lei 102/2017", "anexo", "183", "2", "", "2017-08-28", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3472, "Lei 102/2017", "anexo", "183", "3", "", "2017-08-28", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3473, "Lei 102/2017", "anexo", "184", "1", "", "2017-08-28", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3474, "Lei 102/2017", "anexo", "184", "3", "", "2017-08-28", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3475, "Lei 102/2017", "anexo", "185", "1", "", "2017-08-28", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3476, "Lei 102/2017", "anexo", "185", "2", "", "2017-08-28", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3477, "Lei 102/2017", "anexo", "185-A", "1", "", "2017-08-28", .other, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3478, "Lei 102/2017", "anexo", "185-A", "2", "", "2017-08-28", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3479, "Lei 102/2017", "anexo", "185-A", "3", "", "2017-08-28", .other, 0, 720, false, .alt, .days, 0, 480⟩,
  ⟨3480, "Lei 102/2017", "anexo", "185-A", "4", "", "2017-08-28", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3481, "Lei 102/2017", "anexo", "185-A", "5", "", "2017-08-28", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3482, "Lei 102/2017", "anexo", "186", "1", "", "2017-08-28", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3483, "Lei 102/2017", "anexo", "186", "2", "", "2017-08-28", .other, 720, 2160, false, .none, .none, 0, 0⟩,
  ⟨3484, "Lei 102/2017", "anexo", "187", "1", "", "2017-08-28", .other, 0, 720, false, .alt, .days, 0, 100⟩,
  ⟨3485, "LO 1/2018", "anexo3", "28", "2", "", "2018-04-19", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨3486, "LO 1/2018", "anexo3", "28", "3", "", "2018-04-19", .other, 360, 1080, false, .none, .none, 0, 0⟩,
  ⟨3487, "Lei 44/2018", "decreto", "2", "2", "", "2018-08-09", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3488, "Lei 47/2018", "anexo", "83", "1", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3489, "Lei 47/2018", "anexo", "83", "2", "", "2018-08-13", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3490, "Lei 47/2018", "anexo", "84", "", "", "2018-08-13", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3491, "Lei 47/2018", "anexo", "85", "", "", "2018-08-13", .other, 0, 720, false, .cum, .days, 0, 240⟩,
  ⟨3492, "Lei 47/2018", "anexo", "86", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3493, "Lei 47/2018", "anexo", "87", "1", "", "2018-08-13", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3494, "Lei 47/2018", "anexo", "87", "2", "", "2018-08-13", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3495, "Lei 47/2018", "anexo", "87", "3", "", "2018-08-13", .other, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3496, "Lei 47/2018", "anexo", "88", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3497, "Lei 47/2018", "anexo", "89", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3498, "Lei 47/2018", "anexo", "91", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3499, "Lei 47/2018", "anexo", "92", "", "", "2018-08-13", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3500, "Lei 47/2018", "anexo", "93", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3501, "Lei 47/2018", "anexo", "94", "", "", "2018-08-13", .other, 0, 180, false, .alt, .days, 0, 60⟩,
  ⟨3502, "Lei 11/2019", "decreto", "3", "1", "", "2019-02-07", .amend, 3600, 9000, false, .none, .none, 0, 0⟩,
  ⟨3503, "Lei 16/2019", "decreto", "2", "7", "", "2019-02-14", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3504, "Lei 16/2019", "decreto", "2", "10", "", "2019-02-14", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3505, "Lei 16/2019", "decreto", "2", "12", "", "2019-02-14", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3506, "Lei 16/2019", "decreto", "2", "1", "", "2019-02-14", .amend, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨3507, "Lei 46/2019", "decreto", "2", "1", "", "2019-07-08", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3508, "Lei 46/2019", "decreto", "2", "2", "", "2019-07-08", .amend, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3509, "Lei 46/2019", "decreto", "2", "5", "", "2019-07-08", .amend, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3510, "Lei 46/2019", "decreto", "2", "6", "", "2019-07-08", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3511, "Lei 46/2019", "anexo", "57", "1", "", "2019-07-08", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3512, "Lei 46/2019", "anexo", "57", "2", "", "2019-07-08", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3513, "Lei 46/2019", "anexo", "57", "5", "", "2019-07-08", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3514, "Lei 46/2019", "anexo", "57", "6", "", "2019-07-08", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3515, "Lei 50/2019", "decreto", "86", "1", "a", "2019-07-24", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3516, "Lei 50/2019", "decreto", "86", "1", "c", "2019-07-24", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3517, "Lei 50/2019", "decreto", "86", "1", "d", "2019-07-24", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3518, "Lei 50/2019", "decreto", "86", "1", "e", "2019-07-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3519, "Lei 50/2019", "decreto", "89", "", "", "2019-07-24", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3520, "Lei 50/2019", "anexo", "86", "1", "a", "2019-07-24", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3521, "Lei 50/2019", "anexo", "86", "1", "b", "2019-07-24", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3522, "Lei 50/2019", "anexo", "86", "1", "c", "2019-07-24", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3523, "Lei 50/2019", "anexo", "86", "1", "d", "2019-07-24", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3524, "Lei 50/2019", "anexo", "86", "1", "e", "2019-07-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3525, "Lei 50/2019", "anexo", "88", "1", "", "2019-07-24", .other, 0, 360, false, .alt, .days, 0, 360⟩,
  ⟨3526, "Lei 50/2019", "anexo", "89", "", "", "2019-07-24", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3527, "Lei 54/2019", "decreto", "2", "8", "i", "2019-08-05", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3528, "Lei 54/2019", "decreto", "2", "8", "ii", "2019-08-05", .amend, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3529, "Lei 54/2019", "decreto", "2", "8", "iv", "2019-08-05", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3530, "Lei 54/2019", "decreto", "2", "8", "v", "2019-08-05", .amend, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3531, "Lei 59/2019", "decreto", "53", "1", "", "2019-08-08", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3532, "Lei 59/2019", "decreto", "54", "1", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3533, "Lei 59/2019", "decreto", "55", "", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3534, "Lei 59/2019", "decreto", "56", "", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3535, "Lei 59/2019", "decreto", "57", "1", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3536, "Lei 59/2019", "decreto", "57", "3", "a", "2019-08-08", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3537, "Lei 59/2019", "decreto", "57", "3", "b", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3538, "Lei 59/2019", "decreto", "58", "1", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3539, "Lei 59/2019", "decreto", "58", "3", "", "2019-08-08", .other, 0, 180, false, .alt, .days, 0, 120⟩,
  ⟨3540, "Lei 59/2019", "decreto", "60", "1", "", "2019-08-08", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3541, "Lei 101/2019", "decreto", "2", "1", "", "2019-09-06", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3542, "Lei 101/2019", "decreto", "2", "1", "", "2019-09-06", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3543, "Lei 101/2019", "decreto", "2", "1", "", "2019-09-06", .amend, 180, 1800, false, .none, .none, 0, 0⟩,
  ⟨3544, "Lei 102/2019", "decreto", "3", "1", "", "2019-09-06", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨3545, "Lei 102/2019", "decreto", "3", "3", "", "2019-09-06", .amend, 1080, 3600, false, .none, .none, 0, 0⟩,
  ⟨3546, "Lei 102/2019", "decreto", "3", "4", "", "2019-09-06", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3547, "DL 159/2019", "decreto", "45", "1", "", "2019-10-24", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3548, "DL 159/2019", "decreto", "45", "2", "", "2019-10-24", .other, 0, 1440, false, .alt, .days, 0, 480⟩,
  ⟨3549, "DL 159/2019", "decreto", "45", "4", "", "2019-10-24", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3550, "DL 159/2019", "decreto", "45", "5", "", "2019-10-24", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3551, "Lei 39/2020", "decreto", "2", "1", "", "2020-08-18", .amend, 180, 720, false, .alt, .days, 60, 240⟩,
  ⟨3552, "Lei 39/2020", "decreto", "2", "3", "", "2020-08-18", .amend, 180, 360, false, .alt, .days, 60, 120⟩,
  ⟨3553, "Lei 39/2020", "decreto", "2", "4", "", "2020-08-18", .amend, 180, 720, false, .alt, .days, 60, 240⟩,
  ⟨3554, "Lei 40/2020", "decreto", "2", "1", "", "2020-08-18", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3555, "Lei 40/2020", "decreto", "2", "6", "", "2020-08-18", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3556, "Lei 40/2020", "decreto", "3", "1", "", "2020-08-18", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3557, "LO 1-A/2020", "decreto", "2", "2", "", "2020-08-21", .amend, 0, 0, false, .none, .days, 0, 30⟩,
  ⟨3558, "Lei 7/2021", "decreto", "6", "1", "", "2021-02-26", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3559, "Lei 7/2021", "decreto", "6", "1", "", "2021-02-26", .amend, 0, 0, false, .none, .days, 120, 480⟩,
  ⟨3560, "RCM 37/2021", "corpo", "", "3", "", "2021-04-06", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3561, "Lei 72/2021", "decreto", "3", "3", "", "2021-11-12", .amend, 0, 720, false, .alt, .days, 240, 240⟩,
  ⟨3562, "Lei 79/2021", "decreto", "5", "4", "", "2021-11-24", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3563, "Lei 79/2021", "decreto", "5", "3", "", "2021-11-24", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3564, "Lei 79/2021", "decreto", "5", "4", "", "2021-11-24", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3565, "Lei 79/2021", "decreto", "6", "", "", "2021-11-24", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3566, "Lei 79/2021", "decreto", "6", "1", "", "2021-11-24", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3567, "Lei 79/2021", "decreto", "6", "2", "", "2021-11-24", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3568, "Lei 79/2021", "decreto", "6", "3", "", "2021-11-24", .amend, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3569, "Lei 79/2021", "decreto", "6", "3", "", "2021-11-24", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3570, "Lei 79/2021", "decreto", "12", "1", "", "2021-11-24", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3571, "Lei 79/2021", "anexo", "3", "1", "", "2021-11-24", .other, 0, 1800, false, .alt, .days, 120, 600⟩,
  ⟨3572, "Lei 79/2021", "anexo", "3", "4", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3573, "Lei 79/2021", "anexo", "3", "5", "", "2021-11-24", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3574, "Lei 79/2021", "anexo", "3-A", "", "", "2021-11-24", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3575, "Lei 79/2021", "anexo", "3-B", "1", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3576, "Lei 79/2021", "anexo", "3-B", "2", "", "2021-11-24", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3577, "Lei 79/2021", "anexo", "3-B", "3", "", "2021-11-24", .other, 1080, 4320, false, .none, .none, 0, 0⟩,
  ⟨3578, "Lei 79/2021", "anexo", "3-C", "", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3579, "Lei 79/2021", "anexo", "3-D", "", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3580, "Lei 79/2021", "anexo", "3-E", "", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3581, "Lei 79/2021", "anexo", "4", "1", "", "2021-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3582, "Lei 79/2021", "anexo", "4", "4", "", "2021-11-24", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3583, "Lei 79/2021", "anexo", "4", "5", "", "2021-11-24", .other, 360, 3600, false, .none, .none, 0, 0⟩,
  ⟨3584, "Lei 79/2021", "anexo", "5", "1", "", "2021-11-24", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3585, "Lei 79/2021", "anexo", "5", "4", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3586, "Lei 79/2021", "anexo", "5", "5", "", "2021-11-24", .other, 360, 3600, false, .none, .none, 0, 0⟩,
  ⟨3587, "Lei 79/2021", "anexo", "6", "1", "", "2021-11-24", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3588, "Lei 79/2021", "anexo", "6", "3", "", "2021-11-24", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3589, "Lei 79/2021", "anexo", "6", "4", "", "2021-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3590, "Lei 79/2021", "anexo", "6", "5", "", "2021-11-24", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3591, "Lei 79/2021", "anexo", "7", "1", "", "2021-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3592, "Lei 79/2021", "anexo", "8", "1", "", "2021-11-24", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3593, "Lei 90/2021", "decreto", "3", "3", "", "2021-12-16", .amend, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3594, "Lei 90/2021", "decreto", "3", "5", "", "2021-12-16", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3595, "Lei 90/2021", "decreto", "3", "4", "", "2021-12-16", .amend, 0, 0, false, .none, .days, 0, 120⟩,
  ⟨3596, "Lei 92/2021", "anexo", "27", "1", "", "2021-12-17", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3597, "Lei 92/2021", "anexo", "28", "1", "", "2021-12-17", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3598, "Lei 92/2021", "anexo", "29", "1", "", "2021-12-17", .other, 360, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3599, "Lei 92/2021", "anexo", "29", "2", "", "2021-12-17", .other, 720, 2880, false, .none, .none, 0, 0⟩
]

def frames9 : List Frame := [
  ⟨3600, "Lei 92/2021", "anexo", "30", "1", "", "2021-12-17", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3601, "Lei 92/2021", "anexo", "31", "", "", "2021-12-17", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3602, "Lei 92/2021", "anexo", "32", "1", "", "2021-12-17", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3603, "Lei 92/2021", "anexo", "32", "3", "", "2021-12-17", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3604, "Lei 92/2021", "anexo", "33", "", "", "2021-12-17", .other, 180, 1440, false, .alt, .days, 0, 600⟩,
  ⟨3605, "Lei 94/2021", "decreto", "2", "1", "", "2021-12-21", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3606, "Lei 94/2021", "decreto", "2", "2", "", "2021-12-21", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3607, "Lei 94/2021", "decreto", "2", "1", "", "2021-12-21", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3608, "Lei 94/2021", "decreto", "2", "2", "", "2021-12-21", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3609, "Lei 94/2021", "decreto", "2", "1", "", "2021-12-21", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3610, "Lei 94/2021", "decreto", "2", "1", "", "2021-12-21", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3611, "Lei 94/2021", "decreto", "2", "2", "", "2021-12-21", .amend, 0, 180, false, .alt, .days, 0, 150⟩,
  ⟨3612, "Lei 94/2021", "decreto", "7", "2", "a", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3613, "Lei 94/2021", "decreto", "7", "2", "b", "2021-12-21", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3614, "Lei 94/2021", "decreto", "7", "3", "", "2021-12-21", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3615, "Lei 94/2021", "decreto", "7", "3", "", "2021-12-21", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3616, "Lei 94/2021", "decreto", "7", "5", "a", "2021-12-21", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3617, "Lei 94/2021", "decreto", "7", "5", "b", "2021-12-21", .amend, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3618, "Lei 94/2021", "decreto", "7", "5", "c", "2021-12-21", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3619, "Lei 94/2021", "decreto", "7", "6", "a", "2021-12-21", .amend, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3620, "Lei 94/2021", "decreto", "7", "6", "b", "2021-12-21", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3621, "Lei 94/2021", "decreto", "7", "6", "c", "2021-12-21", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3622, "Lei 94/2021", "decreto", "9", "2", "", "2021-12-21", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3623, "Lei 94/2021", "decreto", "9", "3", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3624, "Lei 94/2021", "decreto", "9", "1", "", "2021-12-21", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3625, "Lei 94/2021", "decreto", "9", "2", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3626, "Lei 94/2021", "decreto", "9", "1", "", "2021-12-21", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3627, "Lei 94/2021", "decreto", "9", "2", "", "2021-12-21", .amend, 0, 540, false, .alt, .general, 0, 0⟩,
  ⟨3628, "Lei 94/2021", "decreto", "9", "3", "", "2021-12-21", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3629, "Lei 94/2021", "decreto", "9", "4", "", "2021-12-21", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3630, "Lei 94/2021", "decreto", "9", "5", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3631, "Lei 94/2021", "decreto", "9", "3", "", "2021-12-21", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3632, "Lei 94/2021", "decreto", "9", "1", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3633, "Lei 94/2021", "decreto", "9", "3", "", "2021-12-21", .amend, 0, 900, false, .alt, .general, 0, 0⟩,
  ⟨3634, "Lei 94/2021", "decreto", "9", "4", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3635, "Lei 94/2021", "decreto", "9", "1", "", "2021-12-21", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3636, "Lei 94/2021", "decreto", "9", "3", "", "2021-12-21", .amend, 0, 0, false, .none, .days, 0, 240⟩,
  ⟨3637, "Lei 94/2021", "decreto", "10", "", "", "2021-12-21", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3638, "Lei 94/2021", "anexo", "7", "", "", "2021-12-21", .other, 3600, 5400, false, .none, .none, 0, 0⟩,
  ⟨3639, "Lei 94/2021", "anexo", "8", "", "", "2021-12-21", .other, 1800, 5400, false, .none, .none, 0, 0⟩,
  ⟨3640, "Lei 94/2021", "anexo", "9", "", "", "2021-12-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3641, "Lei 94/2021", "anexo", "10", "1", "", "2021-12-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3642, "Lei 94/2021", "anexo", "10", "2", "", "2021-12-21", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3643, "Lei 94/2021", "anexo", "11", "", "", "2021-12-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3644, "Lei 94/2021", "anexo", "12", "", "", "2021-12-21", .other, 0, 540, false, .cum, .days, 0, 50⟩,
  ⟨3645, "Lei 94/2021", "anexo", "13", "", "", "2021-12-21", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3646, "Lei 94/2021", "anexo", "14", "", "", "2021-12-21", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3647, "Lei 94/2021", "anexo", "15", "", "", "2021-12-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3648, "Lei 94/2021", "anexo", "16", "1", "", "2021-12-21", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3649, "Lei 94/2021", "anexo", "16", "2", "", "2021-12-21", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3650, "Lei 94/2021", "anexo", "17", "1", "", "2021-12-21", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3651, "Lei 94/2021", "anexo", "17", "2", "", "2021-12-21", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3652, "Lei 94/2021", "anexo", "18", "1", "", "2021-12-21", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3653, "Lei 94/2021", "anexo", "18", "2", "", "2021-12-21", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3654, "Lei 94/2021", "anexo", "18-A", "1", "", "2021-12-21", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3655, "Lei 94/2021", "anexo", "18-A", "2", "", "2021-12-21", .other, 360, 1800, false, .alt, .general, 0, 0⟩,
  ⟨3656, "Lei 94/2021", "anexo", "20", "1", "", "2021-12-21", .other, 1080, 2880, false, .cum, .days, 0, 150⟩,
  ⟨3657, "Lei 94/2021", "anexo", "20", "2", "", "2021-12-21", .other, 360, 1440, false, .cum, .days, 0, 80⟩,
  ⟨3658, "Lei 94/2021", "anexo", "21", "1", "", "2021-12-21", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3659, "Lei 94/2021", "anexo", "21", "2", "", "2021-12-21", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3660, "Lei 94/2021", "anexo", "22", "", "", "2021-12-21", .other, 0, 1080, false, .alt, .days, 0, 150⟩,
  ⟨3661, "Lei 94/2021", "anexo", "23", "1", "", "2021-12-21", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3662, "Lei 94/2021", "anexo", "23", "2", "", "2021-12-21", .other, 0, 180, false, .alt, .days, 0, 150⟩,
  ⟨3663, "Lei 94/2021", "anexo", "24", "", "", "2021-12-21", .other, 0, 1080, false, .cum, .days, 20, 50⟩,
  ⟨3664, "Lei 94/2021", "anexo", "25", "", "", "2021-12-21", .other, 90, 360, false, .alt, .days, 50, 100⟩,
  ⟨3665, "Lei 94/2021", "anexo", "26", "1", "", "2021-12-21", .other, 180, 1080, false, .alt, .days, 50, 100⟩,
  ⟨3666, "Lei 94/2021", "anexo", "27", "1", "", "2021-12-21", .other, 0, 1080, false, .alt, .days, 100, 200⟩,
  ⟨3667, "Lei 4/2022", "decreto", "4", "1", "", "2022-01-06", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3668, "Lei 4/2022", "decreto", "4", "2", "", "2022-01-06", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3669, "Lei 4/2022", "decreto", "4", "3", "", "2022-01-06", .amend, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨3670, "Lei 4/2022", "anexo2", "18-A", "1", "", "2022-01-06", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3671, "Lei 4/2022", "anexo2", "18-A", "2", "ii", "2022-01-06", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3672, "Lei 4/2022", "anexo2", "18-A", "3", "", "2022-01-06", .other, 0, 0, false, .none, .days, 0, 360⟩,
  ⟨3673, "Lei 2/2023", "decreto", "5", "1", "", "2023-01-16", .amend, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨3674, "Lei 2/2023", "decreto", "5", "2", "", "2023-01-16", .amend, 5400, 7200, false, .none, .none, 0, 0⟩,
  ⟨3675, "Lei 2/2023", "decreto", "5", "3", "", "2023-01-16", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3676, "Lei 2/2023", "decreto", "5", "1", "", "2023-01-16", .amend, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3677, "Lei 2/2023", "decreto", "5", "3", "", "2023-01-16", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3678, "Lei 2/2023", "decreto", "5", "4", "", "2023-01-16", .amend, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3679, "Lei 2/2023", "decreto", "5", "6", "", "2023-01-16", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3680, "Lei 2/2023", "decreto", "5", "7", "", "2023-01-16", .amend, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3681, "Lei 2/2023", "decreto", "5", "8", "", "2023-01-16", .amend, 0, 1440, false, .alt, .days, 0, 360⟩,
  ⟨3682, "Lei 2/2023", "decreto", "5", "9", "", "2023-01-16", .amend, 0, 1800, false, .alt, .days, 0, 480⟩,
  ⟨3683, "Lei 2/2023", "decreto", "5", "10", "", "2023-01-16", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3684, "Lei 2/2023", "decreto", "5", "11", "", "2023-01-16", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3685, "Lei 2/2023", "decreto", "5", "12", "", "2023-01-16", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3686, "Lei 2/2023", "decreto", "5", "13", "", "2023-01-16", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3687, "Lei 2/2023", "decreto", "5", "14", "", "2023-01-16", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3688, "Lei 2/2023", "anexo", "3", "1", "", "2023-01-16", .other, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨3689, "Lei 2/2023", "anexo", "3", "2", "", "2023-01-16", .other, 5400, 7200, false, .none, .none, 0, 0⟩,
  ⟨3690, "Lei 2/2023", "anexo", "3", "3", "", "2023-01-16", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3691, "Lei 2/2023", "anexo", "4", "1", "", "2023-01-16", .other, 720, 3600, false, .none, .none, 0, 0⟩,
  ⟨3692, "Lei 2/2023", "anexo", "4", "3", "", "2023-01-16", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3693, "Lei 2/2023", "anexo", "4", "4", "", "2023-01-16", .other, 360, 2160, false, .none, .none, 0, 0⟩,
  ⟨3694, "Lei 2/2023", "anexo", "4", "6", "", "2023-01-16", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3695, "Lei 2/2023", "anexo", "4", "7", "", "2023-01-16", .other, 720, 1800, false, .none, .none, 0, 0⟩,
  ⟨3696, "Lei 2/2023", "anexo", "4", "8", "", "2023-01-16", .other, 0, 1440, false, .alt, .days, 0, 360⟩,
  ⟨3697, "Lei 2/2023", "anexo", "4", "9", "", "2023-01-16", .other, 0, 1800, false, .alt, .days, 0, 480⟩,
  ⟨3698, "Lei 2/2023", "anexo", "4", "10", "", "2023-01-16", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3699, "Lei 2/2023", "anexo", "4", "11", "", "2023-01-16", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3700, "Lei 2/2023", "anexo", "4", "12", "", "2023-01-16", .other, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3701, "Lei 2/2023", "anexo", "4", "13", "", "2023-01-16", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3702, "Lei 2/2023", "anexo", "4", "14", "", "2023-01-16", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3703, "Lei 2/2023", "anexo", "5-A", "1", "", "2023-01-16", .other, 2880, 5400, false, .none, .none, 0, 0⟩,
  ⟨3704, "Lei 26/2023", "decreto", "2", "1", "", "2023-05-30", .amend, 0, 360, false, .alt, .days, 0, 240⟩,
  ⟨3705, "Lei 26/2023", "decreto", "2", "1", "", "2023-05-30", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3706, "Lei 26/2023", "decreto", "2", "2", "", "2023-05-30", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3707, "DL 47/2023", "decreto", "4", "3", "", "2023-06-19", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3708, "Lei 38-A/2023", "decreto", "3", "1", "", "2023-08-02", .other, 0, 2880, false, .none, .none, 0, 0⟩,
  ⟨3709, "Lei 40/2023", "decreto", "2", "1", "", "2023-08-10", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3710, "Lei 40/2023", "decreto", "2", "3", "", "2023-08-10", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3711, "Lei 40/2023", "decreto", "2", "1", "", "2023-08-10", .amend, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3712, "Lei 40/2023", "decreto", "2", "3", "a", "2023-08-10", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3713, "Lei 40/2023", "decreto", "2", "3", "b", "2023-08-10", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3714, "Lei 40/2023", "decreto", "2", "4", "", "2023-08-10", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3715, "Lei 40/2023", "decreto", "2", "1", "", "2023-08-10", .amend, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3716, "Lei 40/2023", "decreto", "2", "2", "", "2023-08-10", .amend, 0, 180, false, .alt, .general, 0, 0⟩,
  ⟨3717, "Lei 40/2023", "decreto", "3", "1", "", "2023-08-10", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3718, "Lei 40/2023", "decreto", "3", "2", "", "2023-08-10", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3719, "Lei 40/2023", "decreto", "3", "3", "a", "2023-08-10", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3720, "Lei 40/2023", "decreto", "3", "3", "b", "2023-08-10", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3721, "Lei 40/2023", "anexo", "27", "1", "", "2023-08-10", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3722, "Lei 40/2023", "anexo", "28", "1", "", "2023-08-10", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3723, "Lei 40/2023", "anexo", "28", "3", "", "2023-08-10", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3724, "Lei 40/2023", "anexo", "30", "1", "", "2023-08-10", .other, 0, 360, false, .alt, .general, 0, 0⟩,
  ⟨3725, "Lei 40/2023", "anexo", "30", "3", "a", "2023-08-10", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3726, "Lei 40/2023", "anexo", "30", "3", "b", "2023-08-10", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3727, "Lei 40/2023", "anexo", "31", "", "", "2023-08-10", .other, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3728, "Lei 40/2023", "anexo", "32", "1", "", "2023-08-10", .other, 0, 720, false, .alt, .general, 0, 0⟩,
  ⟨3729, "Lei 40/2023", "anexo", "32", "2", "", "2023-08-10", .other, 0, 180, false, .alt, .general, 0, 0⟩,
  ⟨3730, "Lei 40/2023", "anexo", "34-A", "1", "", "2023-08-10", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3731, "Lei 40/2023", "anexo", "34-A", "2", "", "2023-08-10", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3732, "Lei 40/2023", "anexo", "34-A", "3", "a", "2023-08-10", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3733, "Lei 40/2023", "anexo", "34-A", "3", "b", "2023-08-10", .other, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3734, "Lei 45/2023", "decreto", "2", "1", "", "2023-08-17", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3735, "Lei 54/2023", "decreto", "38", "1", "", "2023-09-04", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3736, "Lei 55/2023", "decreto", "2", "1", "", "2023-09-08", .amend, 0, 90, false, .alt, .days, 0, 30⟩,
  ⟨3737, "Lei 4/2024", "decreto", "2", "3", "", "2024-01-15", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3738, "Lei 4/2024", "decreto", "2", "1", "", "2024-01-15", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3739, "Lei 4/2024", "decreto", "2", "2", "", "2024-01-15", .amend, 0, 1080, false, .none, .none, 0, 0⟩,
  ⟨3740, "Lei 4/2024", "decreto", "3", "1", "", "2024-01-15", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3741, "Lei 4/2024", "decreto", "3", "2", "", "2024-01-15", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3742, "Lei 10/2024", "decreto", "11", "1", "", "2024-01-19", .other, 0, 360, false, .alt, .days, 0, 120⟩,
  ⟨3743, "Lei 14/2024", "decreto", "14", "", "", "2024-01-19", .other, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3744, "Lei 14/2024", "decreto", "15", "", "", "2024-01-19", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3745, "Lei 14/2024", "decreto", "16", "1", "", "2024-01-19", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3746, "Lei 14/2024", "decreto", "16", "2", "", "2024-01-19", .other, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3747, "Lei 14/2024", "decreto", "17", "1", "", "2024-01-19", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3748, "Lei 14/2024", "decreto", "17", "2", "", "2024-01-19", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3749, "Lei 14/2024", "decreto", "18", "1", "", "2024-01-19", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3750, "Lei 14/2024", "decreto", "18", "2", "", "2024-01-19", .other, 720, 2880, false, .none, .none, 0, 0⟩,
  ⟨3751, "Lei 14/2024", "decreto", "19", "", "", "2024-01-19", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3752, "Lei 14/2024", "decreto", "20", "", "", "2024-01-19", .other, 0, 1800, false, .alt, .days, 0, 600⟩,
  ⟨3753, "Lei 14/2024", "decreto", "21", "", "", "2024-01-19", .other, 0, 1080, false, .alt, .days, 0, 360⟩,
  ⟨3754, "Lei 15/2024", "decreto", "4", "1", "", "2024-01-29", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3755, "Lei 15/2024", "decreto", "4", "3", "", "2024-01-29", .amend, 0, 1800, false, .none, .none, 0, 0⟩,
  ⟨3756, "Lei 18/2024", "anexo", "13", "1", "", "2024-02-05", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3757, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "134", "", "", "2024-12-09", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3758, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "135", "", "", "2024-12-09", .amend, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3759, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "136", "", "", "2024-12-09", .amend, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3760, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "141", "", "", "2024-12-09", .amend, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨3761, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "142", "", "", "2024-12-09", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3762, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "143", "", "", "2024-12-09", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3763, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "145", "1", "", "2024-12-09", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3764, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "146", "", "", "2024-12-09", .amend, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3765, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "147", "1", "", "2024-12-09", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3766, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "147", "2", "", "2024-12-09", .amend, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3767, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "148", "2", "", "2024-12-09", .amend, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3768, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "149", "", "", "2024-12-09", .amend, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3769, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "150", "", "", "2024-12-09", .amend, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3770, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "151", "", "", "2024-12-09", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3771, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "153", "", "", "2024-12-09", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3772, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "154", "", "", "2024-12-09", .amend, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3773, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "155", "2", "", "2024-12-09", .amend, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3774, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "156", "", "", "2024-12-09", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3775, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "157", "1", "", "2024-12-09", .amend, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3776, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "158", "1", "", "2024-12-09", .amend, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3777, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "159", "", "", "2024-12-09", .amend, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3778, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "160", "", "", "2024-12-09", .amend, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3779, "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 26/2024/M", "anexo", "164-A", "", "", "2024-12-09", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3780, "LO 1-A/2025", "anexo", "134", "", "", "2025-01-27", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3781, "LO 1-A/2025", "anexo", "135", "", "", "2025-01-27", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3782, "LO 1-A/2025", "anexo", "136", "", "", "2025-01-27", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3783, "LO 1-A/2025", "anexo", "141", "", "", "2025-01-27", .other, 180, 360, false, .cum, .money, 0, 0⟩,
  ⟨3784, "LO 1-A/2025", "anexo", "142", "", "", "2025-01-27", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3785, "LO 1-A/2025", "anexo", "143", "", "", "2025-01-27", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3786, "LO 1-A/2025", "anexo", "145", "1", "", "2025-01-27", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3787, "LO 1-A/2025", "anexo", "146", "", "", "2025-01-27", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3788, "LO 1-A/2025", "anexo", "147", "1", "", "2025-01-27", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3789, "LO 1-A/2025", "anexo", "147", "2", "", "2025-01-27", .other, 0, 180, false, .cum, .money, 0, 0⟩,
  ⟨3790, "LO 1-A/2025", "anexo", "148", "2", "", "2025-01-27", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3791, "LO 1-A/2025", "anexo", "149", "", "", "2025-01-27", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3792, "LO 1-A/2025", "anexo", "150", "", "", "2025-01-27", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3793, "LO 1-A/2025", "anexo", "151", "", "", "2025-01-27", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3794, "LO 1-A/2025", "anexo", "153", "", "", "2025-01-27", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3795, "LO 1-A/2025", "anexo", "154", "", "", "2025-01-27", .other, 0, 720, false, .cum, .money, 0, 0⟩,
  ⟨3796, "LO 1-A/2025", "anexo", "155", "2", "", "2025-01-27", .other, 0, 180, false, .none, .none, 0, 0⟩,
  ⟨3797, "LO 1-A/2025", "anexo", "156", "", "", "2025-01-27", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3798, "LO 1-A/2025", "anexo", "157", "1", "", "2025-01-27", .other, 180, 720, false, .cum, .money, 0, 0⟩,
  ⟨3799, "LO 1-A/2025", "anexo", "158", "1", "", "2025-01-27", .other, 180, 720, false, .none, .none, 0, 0⟩,
  ⟨3800, "LO 1-A/2025", "anexo", "159", "", "", "2025-01-27", .other, 0, 360, false, .cum, .money, 0, 0⟩,
  ⟨3801, "LO 1-A/2025", "anexo", "160", "", "", "2025-01-27", .other, 0, 360, false, .none, .none, 0, 0⟩,
  ⟨3802, "Lei 26/2025", "decreto", "2", "2", "", "2025-03-19", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3803, "Lei 26/2025", "decreto", "2", "1", "a", "2025-03-19", .amend, 0, 1440, false, .none, .none, 0, 0⟩,
  ⟨3804, "Lei 26/2025", "decreto", "2", "1", "b", "2025-03-19", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3805, "Lei 26/2025", "decreto", "2", "2", "", "2025-03-19", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3806, "Lei 26/2025", "decreto", "2", "1", "", "2025-03-19", .amend, 360, 2880, false, .none, .none, 0, 0⟩,
  ⟨3807, "Lei 63/2025", "decreto", "2", "", "i", "2025-10-31", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3808, "Lei 63/2025", "decreto", "2", "", "ii", "2025-10-31", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3809, "Lei 63/2025", "decreto", "2", "", "iii", "2025-10-31", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3810, "Lei 63/2025", "decreto", "2", "", "iv", "2025-10-31", .amend, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3811, "Lei 63/2025", "decreto", "2", "", "c", "2025-10-31", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3812, "Lei 67/2025", "decreto", "2", "1", "", "2025-11-24", .amend, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3813, "Lei 67/2025", "decreto", "2", "2", "", "2025-11-24", .amend, 0, 1080, false, .alt, .general, 0, 0⟩,
  ⟨3814, "Lei 67/2025", "decreto", "2", "3", "", "2025-11-24", .amend, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3815, "Lei 72/2025", "decreto", "2", "1", "", "2025-12-23", .amend, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3816, "Lei 72/2025", "decreto", "2", "3", "", "2025-12-23", .amend, 1800, 2880, false, .none, .none, 0, 0⟩,
  ⟨3817, "Lei 72/2025", "decreto", "2", "4", "", "2025-12-23", .amend, 180, 900, false, .none, .none, 0, 0⟩,
  ⟨3818, "Lei 72/2025", "anexo", "28", "1", "", "2025-12-23", .other, 360, 1800, false, .none, .none, 0, 0⟩,
  ⟨3819, "Lei 72/2025", "anexo", "28", "3", "", "2025-12-23", .other, 1800, 2880, false, .none, .none, 0, 0⟩,
  ⟨3820, "Lei 72/2025", "anexo", "28", "4", "", "2025-12-23", .other, 180, 900, false, .none, .none, 0, 0⟩,
  ⟨3821, "DL 43/2026", "decreto", "13", "1", "", "2026-02-16", .other, 360, 1440, false, .none, .none, 0, 0⟩,
  ⟨3822, "DL 43/2026", "decreto", "13", "3", "", "2026-02-16", .other, 0, 720, false, .none, .none, 0, 0⟩,
  ⟨3823, "DL 43/2026", "decreto", "15", "", "", "2026-02-16", .other, 0, 720, false, .alt, .days, 0, 240⟩,
  ⟨3824, "Lei 58/2026", "decreto", "6", "1", "", "2026-08-24", .other, 0, 720, false, .alt, .days, 0, 240⟩
]

/-- Every extracted penalty frame (all in-force fragments of the DB). -/
def frames : List Frame := frames0 ++ frames1 ++ frames2 ++ frames3 ++ frames4 ++ frames5 ++ frames6 ++ frames7 ++ frames8 ++ frames9

/-- Number of extracted frames. -/
theorem frames_length : frames.length = 3825 := by decide +kernel

/-- Frames of source class `cp`. -/
theorem count_cp : (frames.filter (·.src == .cp)).length = 443 := by decide +kernel

/-- Frames of source class `cpCopy`. -/
theorem count_cpCopy : (frames.filter (·.src == .cpCopy)).length = 378 := by decide +kernel

/-- Frames of source class `amend`. -/
theorem count_amend : (frames.filter (·.src == .amend)).length = 747 := by decide +kernel

/-- Frames of source class `legacy`. -/
theorem count_legacy : (frames.filter (·.src == .legacy)).length = 829 := by decide +kernel

/-- Frames of source class `other`. -/
theorem count_other : (frames.filter (·.src == .other)).length = 1428 := by decide +kernel

/-- Every current frame has min ≤ max (prison and fine). -/
theorem current_ordered : frames.all (fun f => !f.current || f.ordered) = true := by decide +kernel

/-- All frames (any class) with min > max:
 -/
theorem unordered_all : (frames.filter (fun f => !f.ordered)).map (·.id) = [] := by decide +kernel

/-- Código Penal frames outside the art. 41 n.º 1 "regra" (all rely on n.º 2):
  * #173 DL 48/1995 [corpo] art. 132 n.º 1 (vigor 2025-04-18): prisão 4320–9000 d
  * #357 DL 48/1995 [corpo] art. 239 n.º 1 (vigor 2007-09-15): prisão 4320–9000 d -/
theorem cp_over20y : (frames.filter (fun f => f.src == .cp && !f.within41regra)).map (·.id) = [173, 357] := by decide +kernel

/-- Current frames outside the art. 41 n.º 1 regra:
  * #158 DL 15/1993 [decreto] art. 28 n.º 1 (vigor 2020-09-01): prisão 3600–9000 d
  * #173 DL 48/1995 [corpo] art. 132 n.º 1 (vigor 2025-04-18): prisão 4320–9000 d
  * #357 DL 48/1995 [corpo] art. 239 n.º 1 (vigor 2007-09-15): prisão 4320–9000 d
  * #1019 Lei 100/2003 [anexo] art. 25 (vigor 1900-01-01): prisão 5400–9000 d
  * #1021 Lei 100/2003 [anexo] art. 26 n.º 2 (vigor 1900-01-01): prisão 5400–9000 d
  * #1023 Lei 100/2003 [anexo] art. 27 n.º 2 (vigor 2004-09-14): prisão 5400–9000 d
  * #1043 Lei 100/2003 [anexo] art. 41 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1044 Lei 100/2003 [anexo] art. 42 (vigor 1900-01-01): prisão 3600–9000 d
  * #1045 Lei 100/2003 [anexo] art. 43 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1051 Lei 100/2003 [anexo] art. 47 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1052 Lei 100/2003 [anexo] art. 50 (vigor 1900-01-01): prisão 5400–9000 d
  * #1064 Lei 100/2003 [anexo] art. 57 (vigor 1900-01-01): prisão 5400–9000 d
  * #1130 Lei 100/2003 [anexo] art. 85 (vigor 1900-01-01): prisão 5400–9000 d
  * #1136 Lei 100/2003 [anexo] art. 87 n.º 1 a) (vigor 1900-01-01): prisão 5400–9000 d
  * #1154 Lei 100/2003 [anexo] art. 92 (vigor 1900-01-01): prisão 5400–9000 d
  * #1190 Lei 31/2004 [anexo] art. 8 n.º 1 (vigor 1900-01-01): prisão 4320–9000 d
  * #1193 Lei 31/2004 [anexo] art. 9 (vigor 1900-01-01): prisão 4320–9000 d
  * #1194 Lei 31/2004 [anexo] art. 10 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1195 Lei 31/2004 [anexo] art. 10 n.º 2 (vigor 1900-01-01): prisão 3600–9000 d
  * #1196 Lei 31/2004 [anexo] art. 11 (vigor 1900-01-01): prisão 3600–9000 d
  * #1197 Lei 31/2004 [anexo] art. 12 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1199 Lei 31/2004 [anexo] art. 14 n.º 1 (vigor 1900-01-01): prisão 3600–9000 d
  * #1203 Lei 31/2004 [anexo] art. 16-A n.º 1 (vigor 2019-02-08): prisão 3600–9000 d
  * #2927 Lei 45/1996 [decreto] art. 1 n.º 1 (vigor 1996-09-03): prisão 3600–9000 d
  * #3177 Lei 18/2009 [anexo] art. 28 n.º 1 (vigor 2009-05-11): prisão 3600–9000 d -/
theorem current_over20y_count : (frames.filter (fun f => f.current && !f.within41regra)).length = 25 := by decide +kernel

/-- Each of them has maximum exactly 25 years (and min ≥ 1 month). -/
theorem current_over20y_exactly25 : frames.all (fun f => !f.current || f.within41regra || (f.pmax == prisonMaxAbs && prisonMin ≤ effLo f.pmin)) = true := by decide +kernel

/-- No current frame exceeds the absolute 25-year limit of art. 41 n.º 3. -/
theorem current_within41abs : frames.all (fun f => !f.current || f.within41abs) = true := by decide +kernel

/-- Frames (any class) above 25 years — all legacy / copies:
  * #2245 DL 141/1977 [decreto] art. 56 (vigor 1977-04-09): prisão 8640–10080 d
  * #2249 DL 141/1977 [decreto] art. 72 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2252 DL 141/1977 [decreto] art. 73 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2255 DL 141/1977 [decreto] art. 82 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2258 DL 141/1977 [decreto] art. 98 (vigor 1977-04-09): prisão 8640–10080 d
  * #2259 DL 141/1977 [decreto] art. 100 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2266 DL 141/1977 [decreto] art. 119 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2268 DL 141/1977 [decreto] art. 120 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2269 DL 141/1977 [decreto] art. 121 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2272 DL 141/1977 [decreto] art. 162 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2284 DL 141/1977 [decreto] art. 173 (vigor 1977-04-09): prisão 8640–10080 d
  * #2286 DL 141/1977 [decreto] art. 175 (vigor 1977-04-09): prisão 8640–10080 d
  * #2288 DL 141/1977 [decreto] art. 176 (vigor 1977-04-09): prisão 8640–10080 d
  * #2291 DL 141/1977 [decreto] art. 178 a) (vigor 1977-04-09): prisão 8640–10080 d -/
theorem legacy_over25y : (frames.filter (fun f => !f.within41abs)).map (·.id) = [2245, 2249, 2252, 2255, 2258, 2259, 2266, 2268, 2269, 2272, 2284, 2286, 2288, 2291] := by decide +kernel

/-- Frames whose stated prison minimum is below one month (art. 41 n.º 1 "em regra"):
  * #2005 DL 42979/1960 [decreto] art. 10 a) (vigor 1960-05-16): prisão 3–180 d, multa (general)
  * #2006 Portaria 18381/1961 [decreto] art. 31 (vigor 1961-04-05): prisão 3–720 d, multa (general)
  * #2009 Decreto 44623/1962 [decreto] art. 62 (vigor 1962-10-10): prisão 15–30 d
  * #2010 Decreto 44623/1962 [decreto] art. 64 (vigor 1962-10-10): prisão 10–40 d, multa (money)
  * #2011 Decreto 44623/1962 [decreto] art. 68 (vigor 1962-10-10): prisão 6–20 d, multa (money)
  * #2012 Decreto 44623/1962 [decreto] art. 69 (vigor 1962-10-10): prisão 1–30 d, multa (money)
  * #2013 Decreto 44623/1962 [decreto] art. 71 (vigor 1962-10-10): prisão 1–30 d, multa (money)
  * #2014 Decreto 44623/1962 [decreto] art. 78 (vigor 1962-10-10): prisão 1–10 d, multa (money)
  * #2015 Decreto 44623/1962 [decreto] art. 79 (vigor 1962-10-10): prisão 1–15 d, multa (money)
  * #2019 DL 45279/1963 [decreto] art. 17 a) (vigor 1963-09-30): prisão 3–720 d, multa (general)
  * #2020 DL 45279/1963 [decreto] art. 18 a) (vigor 1963-09-30): prisão 3–720 d, multa (general)
  * #2021 DL 45438/1963 [decreto] art. 2 (vigor 1963-12-14): prisão 3–720 d, multa (general)
  * #2022 Portaria 20541/1964 [corpo] art.  (vigor 1964-04-27): prisão 10–40 d, multa (money)
  * #2024 Portaria 21542/1965 [corpo] art.  (vigor 1965-09-20): prisão 10–40 d, multa (money)
  * #2025 DL 46829/1966 [decreto] art. 15 (vigor 1966-01-05): prisão 3–720 d
  * #2031 Decreto 47326/1966 [decreto] art. 82 (vigor 1966-11-21): prisão 1–8 d
  * #2071 Portaria 350/1971 [corpo] art.  (vigor 1971-06-30): prisão 1–10 d, multa (money)
  * #2093 DL 507/1972 [decreto] art. 12 (vigor 1972-12-12): prisão 8–60 d
  * #2095 DL 340/1973 [decreto] art. 14 (vigor 1973-07-06): prisão 3–360 d, multa (general)
  * #2096 DL 340/1973 [decreto] art. 17 a) (vigor 1973-07-06): prisão 3–720 d, multa (general)
  * #2097 DL 340/1973 [decreto] art. 18 a) (vigor 1973-07-06): prisão 3–720 d, multa (general)
  * #2098 DL 340/1973 [decreto] art. 18 b) (vigor 1973-07-06): prisão 3–360 d, multa (general)
  * #2102 DL 687/1973 [decreto] art. 4 (vigor 1973-12-21): prisão 3–720 d
  * #2108 DL 369/1974 [decreto] art. 30 (vigor 1974-08-19): prisão 3–720 d, multa (general)
  * #2158 DL 73-A/1975 [decreto] art. 106 (vigor 1975-02-20): prisão 3–180 d, multa (money)
  * #2243 DL 75-P/1977 [decreto] art. 28 (vigor 1977-02-28): prisão 3–720 d, multa (general)
  * #2316 DL 439-C/1977 [decreto] art. 2 n.º 2 (vigor 1977-10-25): prisão 3–180 d, multa (general)
  * #2326 Portaria 774/1978 [corpo] art.  n.º 28 (vigor 1978-12-30): prisão 1–10 d, multa (money) -/
theorem sub_month_minimum : (frames.filter (fun f => f.pmin != 0 && f.pmin < prisonMin && f.pmax != 0)).map (·.id) = [2005, 2006, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2019, 2020, 2021, 2022, 2024, 2025, 2031, 2071, 2093, 2095, 2096, 2097, 2098, 2102, 2108, 2158, 2243, 2316, 2326] := by decide +kernel

/-- Código Penal frames whose fine leaves the art. 47 n.º 1 regra:
  * #301 DL 48/1995 [corpo] art. 204 n.º 1 (vigor 2017-05-01): prisão 0–1800 d, multa 0–600 d
  * #304 DL 48/1995 [corpo] art. 205 n.º 4 a) (vigor 2017-05-01): prisão 0–1800 d, multa 0–600 d
  * #313 DL 48/1995 [corpo] art. 213 n.º 1 (vigor 2017-05-01): prisão 0–1800 d, multa 0–600 d
  * #323 DL 48/1995 [corpo] art. 218 n.º 1 (vigor 2007-09-15): prisão 0–1800 d, multa 0–600 d
  * #326 DL 48/1995 [corpo] art. 219 n.º 4 a) (vigor 1900-01-01): prisão 0–1800 d, multa 0–600 d
  * #330 DL 48/1995 [corpo] art. 221 n.º 5 a) (vigor 2021-12-24): prisão 0–1800 d, multa 0–600 d
  * #332 DL 48/1995 [corpo] art. 222 n.º 1 (vigor 2007-09-15): prisão 0–1800 d, multa 0–600 d
  * #340 DL 48/1995 [corpo] art. 225 n.º 5 a) (vigor 2021-12-24): prisão 0–1800 d, multa 0–600 d
  * #343 DL 48/1995 [corpo] art. 226 n.º 4 (vigor 1900-01-01): prisão 0–1800 d, multa 0–600 d
  * #344 DL 48/1995 [corpo] art. 227 n.º 1 (vigor 2017-05-01): prisão 0–1800 d, multa 0–600 d
  * #349 DL 48/1995 [corpo] art. 231 n.º 1 (vigor 2017-05-01): prisão 0–1800 d, multa 0–600 d
  * #353 DL 48/1995 [corpo] art. 235 n.º 1 (vigor 1900-01-01): prisão 0–1800 d, multa 0–600 d
  * #380 DL 48/1995 [corpo] art. 256 n.º 3 (vigor 2007-09-15): prisão 180–1800 d, multa 60–600 d
  * #432 DL 48/1995 [corpo] art. 279 n.º 3 (vigor 1900-01-01): prisão 0–1080 d, multa 0–600 d
  * #437 DL 48/1995 [corpo] art. 279-A n.º 1 (vigor 2011-12-15): prisão 0–1080 d, multa 0–600 d
  * #475 DL 48/1995 [corpo] art. 295 n.º 1 (vigor 1900-01-01): prisão 0–1800 d, multa 0–600 d
  * #560 DL 48/1995 [corpo] art. 360 n.º 3 (vigor 1900-01-01): prisão 0–1800 d, multa 0–600 d
  * #580 DL 48/1995 [corpo] art. 372 n.º 1 (vigor 2022-03-21): prisão 0–1800 d, multa 0–600 d
  * #589 DL 48/1995 [corpo] art. 374-A n.º 6 a) (vigor 2022-03-21): prisão 0–1800 d, multa 0–600 d -/
theorem cp_fine_over360 : (frames.filter (fun f => f.src == .cp && !f.within47)).map (·.id) = [301, 304, 313, 323, 326, 330, 332, 340, 343, 344, 349, 353, 380, 432, 437, 475, 560, 580, 589] := by decide +kernel

/-- Current frames whose day-fine leaves the art. 47 n.º 1 regra. -/
theorem current_fine_over360_count : (frames.filter (fun f => f.current && !f.within47)).length = 101 := by decide +kernel

/-- No current day-fine maximum exceeds 1 440 days; those above the art. 77 concurso cap of 900 days:
  * #997 Lei 15/2001 [anexo] art. 97 (vigor 2021-02-27): sem prisão, multa 240–1200 d
  * #1009 Lei 15/2001 [anexo] art. 105 n.º 5 (vigor 2009-01-01): prisão 360–1800 d, multa 240–1200 d
  * #1781 Lei 37/2011 [decreto] art. 34 n.º 1 (vigor 1900-01-01): prisão 720–3600 d, multa 0–1200 d
  * #1782 Lei 37/2011 [decreto] art. 34 n.º 3 (vigor 1900-01-01): prisão 1440–4320 d, multa 0–1440 d
  * #3357 DL 130/2015 [decreto] art. 21 n.º 1 (vigor 2015-07-09): prisão 0–1800 d, multa 0–1200 d
  * #3358 DL 130/2015 [decreto] art. 21 n.º 2 (vigor 2015-07-09): sem prisão, multa 0–1200 d -/
theorem current_fine_le_1440 : frames.all (fun f => !f.current || f.fk != .days || f.fmax ≤ 1440) = true ∧ (frames.filter (fun f => f.current && f.fk == .days && concFineCap < f.fmax)).map (·.id) = [997, 1009, 1781, 1782, 3357, 3358] := by decide +kernel

/-- For each of these frames the maximal concrete fine alone makes the art. 77 n.º 2 concurso frame empty (`conc_empty_of_over_cap`): pairing it with any other fine gives min > max. -/
theorem current_fine_over900_breaks_77 : frames.all (fun f => !(f.current && f.fk == .days && concFineCap < f.fmax) || concHi concFineCap [f.fmax, fineMin] < concLo [f.fmax, fineMin]) = true := by decide +kernel

/-- Art. 73: every current frame keeps a non-empty attenuated frame. -/
theorem current_att_coherent : frames.all (fun f => !f.current || f.attCoherent) = true := by decide +kernel

/-- Frames (any class) whose art. 73 attenuated maximum falls below 1 month:
  * #2009 Decreto 44623/1962 [decreto] art. 62 (vigor 1962-10-10): prisão 15–30 d
  * #2010 Decreto 44623/1962 [decreto] art. 64 (vigor 1962-10-10): prisão 10–40 d, multa (money)
  * #2011 Decreto 44623/1962 [decreto] art. 68 (vigor 1962-10-10): prisão 6–20 d, multa (money)
  * #2012 Decreto 44623/1962 [decreto] art. 69 (vigor 1962-10-10): prisão 1–30 d, multa (money)
  * #2013 Decreto 44623/1962 [decreto] art. 71 (vigor 1962-10-10): prisão 1–30 d, multa (money)
  * #2014 Decreto 44623/1962 [decreto] art. 78 (vigor 1962-10-10): prisão 1–10 d, multa (money)
  * #2015 Decreto 44623/1962 [decreto] art. 79 (vigor 1962-10-10): prisão 1–15 d, multa (money)
  * #2022 Portaria 20541/1964 [corpo] art.  (vigor 1964-04-27): prisão 10–40 d, multa (money)
  * #2024 Portaria 21542/1965 [corpo] art.  (vigor 1965-09-20): prisão 10–40 d, multa (money)
  * #2027 Decreto 47070/1966 [decreto] art. 46 (vigor 1966-07-04): prisão 0–30 d
  * #2031 Decreto 47326/1966 [decreto] art. 82 (vigor 1966-11-21): prisão 1–8 d
  * #2032 DL 47595/1967 [decreto] art. 41 (vigor 1967-03-20): prisão 0–10 d
  * #2040 Decreto 47847/1967 [decreto] art. 212 (vigor 1967-08-14): prisão 0–30 d, multa (money)
  * #2041 Decreto 47847/1967 [decreto] art. 213 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2043 Decreto 47847/1967 [decreto] art. 215 a) (vigor 1967-08-14): prisão 0–10 d, multa (money)
  * #2044 Decreto 47847/1967 [decreto] art. 216 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2047 Decreto 46847/1967 [decreto] art. 212 (vigor 1967-08-14): prisão 0–30 d, multa (money)
  * #2048 Decreto 46847/1967 [decreto] art. 213 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2050 Decreto 46847/1967 [decreto] art. 215 a) (vigor 1967-08-14): prisão 0–10 d, multa (money)
  * #2051 Decreto 46847/1967 [decreto] art. 216 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2054 Decreto 48575/1968 [decreto] art. 25 (vigor 1968-09-12): prisão 0–30 d
  * #2064 Decreto 424/1970 [decreto] art. 46 (vigor 1970-09-04): prisão 0–30 d
  * #2068 DL 14/1971 [decreto] art. 2 (vigor 1971-01-23): prisão 0–30 d
  * #2071 Portaria 350/1971 [corpo] art.  (vigor 1971-06-30): prisão 1–10 d, multa (money)
  * #2086 Decreto 486/1972 [decreto] art. 46 (vigor 1972-12-02): prisão 0–30 d
  * #2094 Decreto 13/1973 [decreto] art. 63 (vigor 1973-01-12): prisão 0–30 d
  * #2099 Decreto 492/1973 [decreto] art. 79 (vigor 1973-10-04): prisão 0–30 d
  * #2326 Portaria 774/1978 [corpo] art.  n.º 28 (vigor 1978-12-30): prisão 1–10 d, multa (money)
  * #2327 DL 138/1979 [decreto] art. 25 n.º 1 (vigor 1979-05-18): prisão 0–30 d
  * #2328 DL 302/1979 [decreto] art. 42 (vigor 1979-08-18): prisão 0–30 d
  * #2329 DL 359/1979 [decreto] art. 72 n.º 3 (vigor 1979-08-31): prisão 0–30 d
  * #2330 DL 359/1979 [decreto] art. 76 n.º 2 (vigor 1979-08-31): prisão 0–30 d
  * #2333 DRg 3/1980/A [decreto] art. 6 d) (vigor 1980-02-07): prisão 0–30 d
  * #2339 Portaria 331-I/1981 [corpo] art.  n.º 2 (vigor 1981-04-06): prisão 0–30 d
  * #2351 Portaria 768/1981 [corpo] art.  (vigor 1981-09-07): prisão 0–30 d
  * #2352 DRg 8/1982/A [decreto] art. 5 b) (vigor 1982-06-14): prisão 0–30 d -/
theorem att_incoherent_all : (frames.filter (fun f => !f.attCoherent)).map (·.id) = [2009, 2010, 2011, 2012, 2013, 2014, 2015, 2022, 2024, 2027, 2031, 2032, 2040, 2041, 2043, 2044, 2047, 2048, 2050, 2051, 2054, 2064, 2068, 2071, 2086, 2094, 2099, 2326, 2327, 2328, 2329, 2330, 2333, 2339, 2351, 2352] := by decide +kernel

/-- Art. 76: the recidivism minimum (4/3) never exceeds the maximum in current frames. -/
theorem current_rein_coherent : frames.all (fun f => !f.current || f.reinCoherent) = true := by decide +kernel

/-- Frames (any class) with 4·min > 3·max, i.e. where the art. 76 minimum raised by a full third would exceed the maximum *if the art. 76 n.º 1 cap does not bite* (heaviest previous penalty ≥ min/3). None of them is unconditionally incoherent, see `rein_incoherent_conditional`:
  * #2027 Decreto 47070/1966 [decreto] art. 46 (vigor 1966-07-04): prisão 0–30 d
  * #2032 DL 47595/1967 [decreto] art. 41 (vigor 1967-03-20): prisão 0–10 d
  * #2040 Decreto 47847/1967 [decreto] art. 212 (vigor 1967-08-14): prisão 0–30 d, multa (money)
  * #2041 Decreto 47847/1967 [decreto] art. 213 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2043 Decreto 47847/1967 [decreto] art. 215 a) (vigor 1967-08-14): prisão 0–10 d, multa (money)
  * #2044 Decreto 47847/1967 [decreto] art. 216 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2047 Decreto 46847/1967 [decreto] art. 212 (vigor 1967-08-14): prisão 0–30 d, multa (money)
  * #2048 Decreto 46847/1967 [decreto] art. 213 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2050 Decreto 46847/1967 [decreto] art. 215 a) (vigor 1967-08-14): prisão 0–10 d, multa (money)
  * #2051 Decreto 46847/1967 [decreto] art. 216 (vigor 1967-08-14): prisão 0–15 d, multa (money)
  * #2054 Decreto 48575/1968 [decreto] art. 25 (vigor 1968-09-12): prisão 0–30 d
  * #2064 Decreto 424/1970 [decreto] art. 46 (vigor 1970-09-04): prisão 0–30 d
  * #2068 DL 14/1971 [decreto] art. 2 (vigor 1971-01-23): prisão 0–30 d
  * #2086 Decreto 486/1972 [decreto] art. 46 (vigor 1972-12-02): prisão 0–30 d
  * #2094 Decreto 13/1973 [decreto] art. 63 (vigor 1973-01-12): prisão 0–30 d
  * #2099 Decreto 492/1973 [decreto] art. 79 (vigor 1973-10-04): prisão 0–30 d
  * #2245 DL 141/1977 [decreto] art. 56 (vigor 1977-04-09): prisão 8640–10080 d
  * #2246 DL 141/1977 [decreto] art. 56 (vigor 1977-04-09): prisão 7200–8640 d
  * #2247 DL 141/1977 [decreto] art. 58 (vigor 1977-04-09): prisão 5760–7200 d
  * #2249 DL 141/1977 [decreto] art. 72 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2252 DL 141/1977 [decreto] art. 73 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2253 DL 141/1977 [decreto] art. 73 b) (vigor 1977-04-09): prisão 7200–8640 d
  * #2255 DL 141/1977 [decreto] art. 82 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2258 DL 141/1977 [decreto] art. 98 (vigor 1977-04-09): prisão 8640–10080 d
  * #2259 DL 141/1977 [decreto] art. 100 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2266 DL 141/1977 [decreto] art. 119 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2268 DL 141/1977 [decreto] art. 120 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2269 DL 141/1977 [decreto] art. 121 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2272 DL 141/1977 [decreto] art. 162 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2273 DL 141/1977 [decreto] art. 162 b) (vigor 1977-04-09): prisão 7200–8640 d
  * #2274 DL 141/1977 [decreto] art. 162 c) (vigor 1977-04-09): prisão 5760–7200 d
  * #2278 DL 141/1977 [decreto] art. 163 a) (vigor 1977-04-09): prisão 5760–7200 d
  * #2284 DL 141/1977 [decreto] art. 173 (vigor 1977-04-09): prisão 8640–10080 d
  * #2286 DL 141/1977 [decreto] art. 175 (vigor 1977-04-09): prisão 8640–10080 d
  * #2288 DL 141/1977 [decreto] art. 176 (vigor 1977-04-09): prisão 8640–10080 d
  * #2289 DL 141/1977 [decreto] art. 177 a) (vigor 1977-04-09): prisão 5760–7200 d
  * #2291 DL 141/1977 [decreto] art. 178 a) (vigor 1977-04-09): prisão 8640–10080 d
  * #2292 DL 141/1977 [decreto] art. 178 b) (vigor 1977-04-09): prisão 7200–8640 d
  * #2296 DL 141/1977 [decreto] art. 193 a) (vigor 1977-04-09): prisão 5760–7200 d
  * #2317 Resolução 277/1977 [corpo] art.  (vigor 1977-10-28): prisão 3601–4320 d
  * #2327 DL 138/1979 [decreto] art. 25 n.º 1 (vigor 1979-05-18): prisão 0–30 d
  * #2328 DL 302/1979 [decreto] art. 42 (vigor 1979-08-18): prisão 0–30 d
  * #2329 DL 359/1979 [decreto] art. 72 n.º 3 (vigor 1979-08-31): prisão 0–30 d
  * #2330 DL 359/1979 [decreto] art. 76 n.º 2 (vigor 1979-08-31): prisão 0–30 d
  * #2333 DRg 3/1980/A [decreto] art. 6 d) (vigor 1980-02-07): prisão 0–30 d
  * #2339 Portaria 331-I/1981 [corpo] art.  n.º 2 (vigor 1981-04-06): prisão 0–30 d
  * #2342 Lei 24/1981 [decreto] art. 1 (vigor 1981-08-20): prisão 7200–8640 d
  * #2344 Lei 24/1981 [decreto] art. 1 (vigor 1981-08-20): prisão 5760–7200 d
  * #2347 Lei 24/1981 [decreto] art. 2 (vigor 1981-08-20): prisão 7200–8640 d
  * #2348 Lei 24/1981 [decreto] art. 2 (vigor 1981-08-20): prisão 5760–7200 d
  * #2351 Portaria 768/1981 [corpo] art.  (vigor 1981-09-07): prisão 0–30 d
  * #2352 DRg 8/1982/A [decreto] art. 5 b) (vigor 1982-06-14): prisão 0–30 d -/
theorem rein_incoherent_all : (frames.filter (fun f => !f.reinCoherent)).map (·.id) = [2027, 2032, 2040, 2041, 2043, 2044, 2047, 2048, 2050, 2051, 2054, 2064, 2068, 2086, 2094, 2099, 2245, 2246, 2247, 2249, 2252, 2253, 2255, 2258, 2259, 2266, 2268, 2269, 2272, 2273, 2274, 2278, 2284, 2286, 2288, 2289, 2291, 2292, 2296, 2317, 2327, 2328, 2329, 2330, 2333, 2339, 2342, 2344, 2347, 2348, 2351, 2352] := by decide +kernel

/-- Every frame failing `reinCoherent` either has maximum ≤ 6 months, so art. 75 n.º 1 (present crime to be punished with prison "superior a 6 meses") excludes recidivism altogether, or has minimum > 18 months, where the art. 76 cap can bite and the frame stays non-empty for a light enough previous penalty (`rein_capped_nonempty`). Second conjunct: the two counts. -/
theorem rein_incoherent_conditional : frames.all (fun f => f.reinCoherent || f.pmax ≤ 6 * month || 18 * month < effLo f.pmin) = true ∧ ((frames.filter (fun f => !f.reinCoherent && f.pmax ≤ 6 * month)).length, (frames.filter (fun f => !f.reinCoherent && 18 * month < effLo f.pmin)).length) = (24, 28) := by decide +kernel

/-- Art. 118 n.º 1 brackets of the CP frames (2 / 5 / 10 / 15 years; catalogue of a) ii) not applied). -/
theorem cp_presc_hist : ((frames.filter (fun f => f.src == .cp && f.presc == 2)).length, (frames.filter (fun f => f.src == .cp && f.presc == 5)).length, (frames.filter (fun f => f.src == .cp && f.presc == 10)).length, (frames.filter (fun f => f.src == .cp && f.presc == 15)).length) = (25, 205, 184, 29) := by decide +kernel

/-- Current frames for which the two readings of art. 73 n.º 1 d) disagree (max in (3 y, 4 y 6 m]); CP ones listed:
  * #190 DL 48/1995 [corpo] art. 143 n.º 2 (vigor 2025-04-18): prisão 360–1440 d
  * #197 DL 48/1995 [corpo] art. 145 n.º 1 a) (vigor 2025-04-18): prisão 0–1440 d
  * #201 DL 48/1995 [corpo] art. 146 b) (vigor 1900-01-01): prisão 180–1440 d
  * #320 DL 48/1995 [corpo] art. 215 n.º 3 (vigor 2025-11-25): prisão 360–1440 d -/
theorem d73_divergent_count : ((frames.filter (fun f => f.current && f.d73Diverge)).length, (frames.filter (fun f => f.src == .cp && f.d73Diverge)).length) = (64, 4) := by decide +kernel

/-- CP frames whose minimum exceeds 5 years (no art. 50 suspension without attenuation):
  * #172 DL 48/1995 [corpo] art. 131 (vigor 1900-01-01): prisão 2880–5760 d
  * #173 DL 48/1995 [corpo] art. 132 n.º 1 (vigor 2025-04-18): prisão 4320–9000 d
  * #234 DL 48/1995 [corpo] art. 161 n.º 2 b) (vigor 2007-09-15): prisão 2880–5760 d
  * #311 DL 48/1995 [corpo] art. 210 n.º 3 (vigor 2017-05-01): prisão 2880–5760 d
  * #317 DL 48/1995 [corpo] art. 214 n.º 1 c) (vigor 1900-01-01): prisão 2880–5760 d
  * #336 DL 48/1995 [corpo] art. 223 n.º 3 b) (vigor 1900-01-01): prisão 2880–5760 d
  * #357 DL 48/1995 [corpo] art. 239 n.º 1 (vigor 2007-09-15): prisão 4320–9000 d
  * #362 DL 48/1995 [corpo] art. 241 n.º 1 (vigor 2007-09-15): prisão 3600–7200 d
  * #366 DL 48/1995 [corpo] art. 244 n.º 2 (vigor 2007-09-15): prisão 2880–5760 d
  * #489 DL 48/1995 [corpo] art. 308 (vigor 1900-01-01): prisão 3600–7200 d -/
theorem cp_minOver5y : (frames.filter (fun f => f.src == .cp && f.minOver5y)).map (·.id) = [172, 173, 234, 311, 317, 336, 357, 362, 366, 489] := by decide +kernel

/-- CP frames for which attempt is punishable by the art. 23 n.º 1 default (max > 3 y), out of CP frames with prison. -/
theorem cp_attempt_count : ((frames.filter (fun f => f.src == .cp && 3 * year < f.pmax)).length, (frames.filter (fun f => f.src == .cp && f.hasPrison)).length) = (217, 436) := by decide +kernel

/-- Current "prisão até X ou multa até Y" frames: total, and those with Y = X/3 days (1 year ↔ 120 days). -/
theorem ratio120_counts : ((frames.filter (fun f => f.current && f.altUpto)).length, (frames.filter (fun f => f.current && f.ratio120)).length) = (564, 440) := by decide +kernel

/-- CP alternative frames that deviate from the 1 year ↔ 120 days correspondence:
  * #281 DL 48/1995 [corpo] art. 180 n.º 1 (vigor 1998-09-07): prisão 0–180 d, multa 0–240 d
  * #282 DL 48/1995 [corpo] art. 181 n.º 1 (vigor 1998-09-07): prisão 0–90 d, multa 0–120 d
  * #284 DL 48/1995 [corpo] art. 185 n.º 1 (vigor 1998-09-07): prisão 0–180 d, multa 0–240 d
  * #285 DL 48/1995 [corpo] art. 187 n.º 1 (vigor 2007-09-15): prisão 0–180 d, multa 0–240 d
  * #286 DL 48/1995 [corpo] art. 190 n.º 1 (vigor 2007-09-15): prisão 0–360 d, multa 0–240 d
  * #288 DL 48/1995 [corpo] art. 191 (vigor 1900-01-01): prisão 0–90 d, multa 0–60 d
  * #289 DL 48/1995 [corpo] art. 192 n.º 1 (vigor 2023-06-01): prisão 0–360 d, multa 0–240 d
  * #292 DL 48/1995 [corpo] art. 194 n.º 1 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #293 DL 48/1995 [corpo] art. 194 n.º 3 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #294 DL 48/1995 [corpo] art. 195 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #295 DL 48/1995 [corpo] art. 196 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #296 DL 48/1995 [corpo] art. 199 n.º 1 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #350 DL 48/1995 [corpo] art. 231 n.º 2 (vigor 2017-05-01): prisão 0–180 d, multa 0–120 d
  * #393 DL 48/1995 [corpo] art. 265 n.º 2 a) (vigor 2021-12-24): prisão 0–360 d, multa 0–240 d
  * #425 DL 48/1995 [corpo] art. 278 n.º 2 (vigor 1900-01-01): prisão 0–720 d, multa 0–360 d
  * #426 DL 48/1995 [corpo] art. 278 n.º 3 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #427 DL 48/1995 [corpo] art. 278 n.º 5 (vigor 1900-01-01): prisão 0–720 d, multa 0–360 d
  * #432 DL 48/1995 [corpo] art. 279 n.º 3 (vigor 1900-01-01): prisão 0–1080 d, multa 0–600 d
  * #433 DL 48/1995 [corpo] art. 279 n.º 4 (vigor 1900-01-01): prisão 0–720 d, multa 0–360 d
  * #434 DL 48/1995 [corpo] art. 279 n.º 5 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #436 DL 48/1995 [corpo] art. 279 n.º 8 (vigor 1900-01-01): prisão 0–720 d, multa 0–360 d
  * #437 DL 48/1995 [corpo] art. 279-A n.º 1 (vigor 2011-12-15): prisão 0–1080 d, multa 0–600 d
  * #438 DL 48/1995 [corpo] art. 279-A n.º 2 (vigor 2011-12-15): prisão 0–360 d, multa 0–240 d
  * #440 DL 48/1995 [corpo] art. 279-A n.º 3 (vigor 2011-12-15): prisão 0–180 d, multa 0–120 d
  * #444 DL 48/1995 [corpo] art. 281 n.º 2 (vigor 1900-01-01): prisão 0–360 d, multa 0–240 d
  * #445 DL 48/1995 [corpo] art. 281 n.º 3 (vigor 1900-01-01): prisão 0–180 d, multa 0–120 d
  * #573 DL 48/1995 [corpo] art. 369 n.º 1 (vigor 1900-01-01): prisão 0–720 d, multa 0–120 d -/
theorem ratio120_cp_deviations : (frames.filter (fun f => f.src == .cp && f.altUpto && !f.ratio120)).map (·.id) = [281, 282, 284, 285, 286, 288, 289, 292, 293, 294, 295, 296, 350, 393, 425, 426, 427, 432, 433, 434, 436, 437, 438, 440, 444, 445, 573] := by decide +kernel

-- END GENERATED

end Law.Penal.Frames
