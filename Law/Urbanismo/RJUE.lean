import Law.Common

/-!
# RJUE — Regime Jurídico da Urbanização e Edificação (DL 555/1999): deadlines, tacit decisions,
# lapse, guarantees, phased works and contra-ordenações

## What is formalized (text read from `data/dre.sqlite3`)
Consolidated text of **`DL 555/1999 [corpo]`** (one row per article, latest vigor; the articles in
scope carry vigor 2026-10-01 or 1900-01-01 = original/unchanged wording). The republication annex
`DL 108/2026 [anexo]` duplicates the same articles (the 106 textual differences checked for the
articles used here are only orthography: "efectuada/efetuada", "(Revogada.)/[Revogada.]",
"contra-ordenação/contraordenação"); it is **not** counted again. Arts. 112.º and 113.º (intimação,
old deferimento tácito) are revoked (vigor 2024-03-04) and are not used.

* Saneamento: art. 11 n.ºs 2, 3, 5 (20 days, 10-day aperfeiçoamento suspension, no later extension).
* External consultations: art. 13 n.ºs 5, 6, 7, 12, 14; art. 13-A n.ºs 1, 2, 6, 7, 9, 13, 14, 16
  (CCDR coordination, decisive conference, 2-year validity of opinions); art. 24-A n.ºs 4–5
  (re-consultation after audiência: 5 + 10 days).
* Informação prévia: art. 16 n.ºs 1, 2, 6, 7 (15 / 45 / 30 days, extension, tacit deferral);
  art. 17 n.ºs 5–7 (2-year validity, 20-day declaration, 1 more year); art. 71 n.º 3 a) cap.
* Licence: art. 20 n.ºs 3, 4, 5, 6, 9, 12 (architecture project); art. 23 n.ºs 1, 2, 3, 5, 8
  (final deliberation and tacit deferral); art. 111 c) (silence = tacit deferral);
  art. 22 n.ºs 2–5 (mandatory public consultation thresholds, suspension).
* Guarantees and phased works: art. 54 n.ºs 3, 4 b), 5 (caução); art. 56 n.ºs 4, 11 (phases of
  obras de urbanização); art. 58 n.º 5 (15-day tacit extension of execution deadline).
* Use of buildings: art. 64 n.º 1, art. 65 n.ºs 1, 5, 6.
* Lapse: art. 71 n.ºs 1 a)–b), 2, 3 a), 6 (CC 279), 8 (one extension "pelo mesmo prazo").
  The CC art. 279 c) month arithmetic is re-stated locally (`DL 47344/1966 [anexo] art. 279`).
* Contra-ordenações: art. 98 n.ºs 1–7, 9; art. 99 n.º 1 b); art. 99-A n.º 2 (RGCO subsidiary), with the
  RGCO general part re-stated locally: `DL 433/1982 [corpo]` arts. 13 n.º 2, 17 n.º 4, 18 n.º 3, 21 n.º 2.

Month/year periods follow CC 279 c) only; CC 279 e) (a period ending on a Sunday or holiday moves
to the next working day) is not applied, so the chained-vs-direct comparisons (`addMonths_chain_key`,
`years_*`) are about the unshifted end dates.

Units: procedural deadlines in RJUE "dias" are kept as abstract day counts (the CPA counting of
working days is applied outside this model: every statement here is about the order and the sums of
the counts, which a monotone day-counting map preserves). Month/year periods (arts. 17, 13-A n.º 16,
20 n.ºs 4–6, 71) use real `Date`s with CC 279 c). Money in cents.

## FINDINGS (all proved below)
* `startMin_le_dl`, `startMin_late_idle`, `startMax_late_delays`, `startMax_unbounded`: arts. 16 n.º 2
  and 23 n.º 3 c) start the decision clock at "a receção do último dos pareceres … ou do termo do
  prazo para a sua emissão, consoante o que ocorra em primeiro lugar". The *min* reading never starts
  after the consultation deadline and makes late opinions irrelevant (coherent with art. 13 n.ºs 6–7,
  which deem silence favourable and late opinions non-binding); the *max* reading lets a late,
  legally irrelevant opinion push the tacit decision arbitrarily far. These four lemmas are
  elementary facts about `min`/`max` (the text of 16 n.º 2 / 23 n.º 3 c) literally says "whichever
  occurs first"); their point is art. 20 n.º 3 c), which omits the "consoante" clause: the model
  adopts the min reading there too, and only that keeps it bounded (`edif_tacit_le_145`).
* `edif_tacit_le_145` / `edif_tacit_145_attained`, `edif_noconsult_le_110`: worst-case chain from
  submission to tacit **licence** of an edificação (specialities filed with the request, art. 23 n.º 2 b)):
  ≤ 145 days with consultations (20+10 saneamento, 5 CCDR, 20+10 entities, 30+30 architecture,
  20 final) and the bound is attained; ≤ 110 without consultations. Excludes public-consultation
  suspension (22 n.º 5) and audiência prévia / 24-A re-entry of elements.
* `ip_tacit_le`: tacit deferral of informação prévia ≤ 30 + 5 + 30 + 90 = 155 days (loteamento,
  extended), ≤ 80 for art. 14 n.º 1 requests.
* `ccdr_lit_fits_iff`, `ccdr_fits_iff`, `ip141_ccdr_conflict(_lit)`, `arch_ccdr_ok`: in the divergence
  case the CCDR's worst-case binding decision reaches the municipality within `L` days after the last
  opinion for every admissible scenario **iff L ≥ 20** under the literal text (13-A n.ºs 7, 9, 13:
  meeting 10 + suspension 5, then decision and communication both "5 dias" counted from the
  meeting), or iff L ≥ 25 if the 5 communication days are instead counted after the decision. Under
  either reading an art. 14 n.º 1 informação prévia (15 days, art. 16 n.º 1 a)) can be **tacitly
  deferred before the CCDR's "decisão final … vinculativa" exists**; the 30-day architecture clock
  (art. 20 n.º 3) never can.
* `nodiv_before_arch_iff`, `nodiv_conflict_example`: when there is no divergence, 13-A n.º 6 counts
  the CCDR's 5 days from the **end of the 13 n.º 5 deadline**, while art. 20 n.º 3 c) counts the
  municipality's 30 days from the **last opinion received**. Architecture is tacitly approved before
  the CCDR decides iff the opinions arrived more than 25 days before the deadline — possible only
  when an entity used the art. 13 n.º 5 suspension.
* `lot_urb_le`: art. 23 n.º 5 (urbanização counted from the loteamento deliberation) chains to ≤ 150
  days after the clock start (45+45, 30+30) if a tacit loteamento approval counts as the
  "deliberação" (`urb_literal_none`: under the literal reading a silent council never starts the
  urbanização clock).
* `eff56_*`: art. 56 n.º 11 (phase request in the last 30 days) guarantees the 30-day phase decision
  (n.º 4) always fits before the (extended) final deadline, extends by at most 30 days and never
  shortens it; the "extend to request + 30" reading never exceeds the "extend by 30" reading and they
  coincide only for a request on the last day (`eff56_readings_eq_iff`).
* `caucao_bounds`, `caucao_remaining`, `caucao_initial_stricter`, `caucao_readings_differ`: the
  caução lies in [budget, 105 % budget]; after any reductions within art. 54 n.º 5 at least 10 % of the
  initial caução plus every reinforcement remains (≥ 10 % of the budget); the "90 % of the initial
  amount" cap implies the "90 % of the reinforced amount" cap but not conversely.
* `addMonths_chain_key`, `spec_chain_example`: periods "extended" or "followed" (art. 20 n.ºs 4–6:
  6 months + ≤ 3 months extension + 6 months suspension) computed step by step under CC 279 c)
  never end later than the single period of the summed length, and can end days earlier
  (31 Aug 2026: chained 28 Nov 2027 vs direct 30 Nov 2027).
* `years_12_12`, `years_24_12`, `years_48_differs`: for whole-year steps the two readings agree for
  every valid date up to 3 years — so art. 71 n.º 2 + n.º 8 ("pelo mesmo prazo") and 71 n.º 3 a) are
  unambiguous — but differ from 4 years on (29 Feb 2024).
* `ip_window_zero`, `ip_window_full`: for an informação prévia under art. 14 n.º 2, art. 71 n.º 3 a)
  (12 months from payment) is capped by art. 17 n.º 5 (2 years from notification): paying the fees
  ≥ 2 years after notification leaves **no** time to start works; paying within the first year leaves
  the full 12 months.
* `cons22_mono`: art. 22 n.º 2 mandatory public consultation is monotone in area, dwellings and
  population share; exceptions of n.º 3 override it.
* `coima_partition`: every live alínea of art. 98 n.º 1 (b–p, r–u) has exactly one frame in n.ºs 2–7;
  n.º 2 still cites the revoked alínea a) (`n2_cites_revoked_a`).
* `b_within_r`, `b_dominates_r`: building **in deviation** from a licence (alínea b), 1 500 €) has a
  higher minimum than building **with no title at all** (alínea r), 500 € / 1 500 €); every b-coima is
  a legal r-coima, not conversely. `negl_b_gt_r`: even the negligent b frame (RGCO 17 n.º 4) has a
  minimum 3× the intentional r minimum.
* `eh_flip`: the e)–h) frame (false declarations, same for both persons) ranks *above* c)/d)/s)/t) for
  natural persons and *below* it for legal persons (maximum 200 000 € vs 250 000 €).
* `chain_sing`, `chain_col`, `col_dominates`: o/u ≤ i–n,p ≤ c,d,s,t ≤ r ≤ b componentwise for both
  persons; the legal-person frame dominates the natural-person one in every number.
* `frames_nonempty_reduced`: every frame stays non-empty after RGCO 17 n.º 4 (negligence, max/2) and
  after RGCO 13 n.º 2 + 18 n.º 3 (attempt: both limits halved).

## Left out
* Qualitative conditions (art. 20 n.º 1 grounds, 24 refusal grounds, 71 n.º 4 presumptions, 71 n.º 7
  partial survival of lapse) beyond the deadlines they carry; 13-B (no deadline of its own);
  taxes (116–117), embargo (102-B–104), fiscalização; the art. 4 classification of operations is
  taken as input. CPA working-day counting is not re-modelled (see Law/Prazos).
* RGCO art. 18 n.º 2 elevation by economic benefit; concurso of contra-ordenações.
-/

namespace Law.Urbanismo.RJUE
open Law Law.Date

/-! ## 1. Calendar periods (CC 279 c), applied by RJUE art. 71 n.º 6) -/

/-- CC 279 c): a period in months ends on the corresponding day of the last month, or on its last day.
Source: DL 47344/1966 [anexo] art. 279 c) (vigor 1900-01-01); applied by DL 555/1999 [corpo]
art. 71 n.º 6 (vigor 2026-10-01) "contam-se de acordo com o disposto no artigo 279.º do Código Civil". -/
def addMonths (t : Date) (k : Nat) : Date :=
  let m0 := t.m - 1 + k
  let y := t.y + m0 / 12
  let m := m0 % 12 + 1
  ⟨y, m, min t.d (daysInMonth y m)⟩

theorem dim_le (y m : Nat) : daysInMonth y m ≤ 31 := by
  unfold daysInMonth; split <;> (try split) <;> omega

/-- Step-by-step month periods agree with the summed period on year and month, and never end later. -/
theorem addMonths_chain (t : Date) (a b : Nat) :
    (addMonths (addMonths t a) b).y = (addMonths t (a + b)).y ∧
    (addMonths (addMonths t a) b).m = (addMonths t (a + b)).m ∧
    (addMonths (addMonths t a) b).d ≤ (addMonths t (a + b)).d := by
  simp only [addMonths]
  have hy : t.y + (t.m - 1 + a) / 12 + ((t.m - 1 + a) % 12 + 1 - 1 + b) / 12
      = t.y + (t.m - 1 + (a + b)) / 12 := by omega
  have hm : ((t.m - 1 + a) % 12 + 1 - 1 + b) % 12 + 1 = (t.m - 1 + (a + b)) % 12 + 1 := by omega
  refine ⟨hy, hm, ?_⟩
  rw [hy, hm]; omega

/-- FINDING: a chained period (period, then extension/suspension counted from its end) never ends
after the single period of the summed length. -/
theorem addMonths_chain_key (t : Date) (a b : Nat) :
    (addMonths (addMonths t a) b).key ≤ (addMonths t (a + b)).key := by
  obtain ⟨h1, h2, h3⟩ := addMonths_chain t a b
  simp only [key]; rw [h1, h2]; omega

/-- `addMonths` is monotone on (calendar-shaped) dates. -/
theorem addMonths_mono (t u : Date) (k : Nat) (ht : 1 ≤ t.m ∧ t.m ≤ 12 ∧ t.d ≤ 31)
    (hu : 1 ≤ u.m ∧ u.m ≤ 12 ∧ u.d ≤ 31) (h : t.key ≤ u.key) :
    (addMonths t k).key ≤ (addMonths u k).key := by
  obtain ⟨ty, tm, td⟩ := t
  obtain ⟨uy, um, ud⟩ := u
  simp only [key] at h ht hu
  by_cases he : ty = uy ∧ tm = um
  · obtain ⟨rfl, rfl⟩ := he
    simp only [addMonths, key]; omega
  · have hlt : ty * 12 + tm < uy * 12 + um := by omega
    simp only [addMonths, key]
    have := dim_le (ty + (tm - 1 + k) / 12) ((tm - 1 + k) % 12 + 1)
    have := dim_le (uy + (um - 1 + k) / 12) ((um - 1 + k) % 12 + 1)
    omega

theorem addMonths_shape (t : Date) (k : Nat) :
    1 ≤ (addMonths t k).m ∧ (addMonths t k).m ≤ 12 ∧ (addMonths t k).d ≤ 31 := by
  have := dim_le (t.y + (t.m - 1 + k) / 12) ((t.m - 1 + k) % 12 + 1)
  simp only [addMonths]; omega

theorem leap_next (y k : Nat) (h : isLeap y = true) (hk1 : 1 ≤ k) (hk : k ≤ 3) :
    isLeap (y + k) = false := by
  simp [isLeap] at *; omega

/-- FINDING: two one-year steps = one two-year period, for every valid date (art. 71 n.º 2 + n.º 8:
"prorrogação … pelo mesmo prazo" is unambiguous). -/
theorem years_12_12 (t : Date) (hv : t.valid = true) :
    addMonths (addMonths t 12) 12 = addMonths t 24 := by
  obtain ⟨y, m, d⟩ := t
  simp [valid] at hv
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hv
  have hm : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
      m = 11 ∨ m = 12 := by omega
  rcases hm with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [addMonths, daysInMonth] at h4 ⊢ <;> (try omega)
  all_goals
    simp only [show y + 1 + 1 = y + 2 by omega]
    have a1 := leap_next y 1; have a2 := leap_next y 2; have a3 := leap_next (y+1) 1
    simp only [show y + 1 + 1 = y + 2 by omega] at a3
    rcases Bool.eq_false_or_eq_true (isLeap y) with hA|hA <;>
    rcases Bool.eq_false_or_eq_true (isLeap (y+1)) with hB|hB <;>
    rcases Bool.eq_false_or_eq_true (isLeap (y+2)) with hC|hC <;> simp_all <;> omega

/-- FINDING: two years then one more year = three years, for every valid date (the art. 71 n.º 2/8
payment window followed by the 12 months of art. 71 n.º 3 a)). -/
theorem years_24_12 (t : Date) (hv : t.valid = true) :
    addMonths (addMonths t 24) 12 = addMonths t 36 := by
  obtain ⟨y, m, d⟩ := t
  simp [valid] at hv
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hv
  have hm : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
      m = 11 ∨ m = 12 := by omega
  rcases hm with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [addMonths, daysInMonth] at h4 ⊢ <;> (try omega)
  all_goals
    simp only [show y + 2 + 1 = y + 3 by omega]
    have a1 := leap_next y 2; have a2 := leap_next y 3
    rcases Bool.eq_false_or_eq_true (isLeap y) with hA|hA <;>
    rcases Bool.eq_false_or_eq_true (isLeap (y+2)) with hB|hB <;>
    rcases Bool.eq_false_or_eq_true (isLeap (y+3)) with hC|hC <;> simp_all <;> omega

/-- From four years on the readings differ (29 Feb 2024). -/
theorem years_48_differs :
    addMonths (addMonths (addMonths (addMonths ⟨2024, 2, 29⟩ 12) 12) 12) 12 ≠
      addMonths ⟨2024, 2, 29⟩ 48 := by decide

/-! ### Art. 20 n.ºs 4–6: specialities projects -/

/-- Source: DL 555/1999 [corpo] art. 20 n.º 4 (vigor 2026-10-01) "no prazo de seis meses a contar da
notificação do ato que aprovou o projeto de arquitetura". -/
def specDeadline (notif : Date) : Date := addMonths notif 6

/-- Extension (n.º 5: "por uma só vez e por período não superior a três meses") and suspension
(n.º 6: "pelo período máximo de seis meses, findo o qual é declarada a caducidade"), chained.
Source: DL 555/1999 [corpo] art. 20 n.ºs 5, 6 (vigor 2026-10-01). -/
def specLapseChained (notif : Date) (ext : Nat) : Date :=
  addMonths (addMonths (specDeadline notif) (min ext 3)) 6

/-- Same, reading every period as counted from the notification. -/
def specLapseDirect (notif : Date) (ext : Nat) : Date := addMonths notif (6 + min ext 3 + 6)

theorem spec_chained_le (notif : Date) (ext : Nat) :
    (specLapseChained notif ext).key ≤ (specLapseDirect notif ext).key := by
  unfold specLapseChained specLapseDirect specDeadline
  have h1 := addMonths_chain_key (addMonths notif 6) (min ext 3) 6
  have h2 := addMonths_chain_key notif 6 (min ext 3)
  have h3 := addMonths_mono (addMonths (addMonths notif 6) (min ext 3)) (addMonths notif (6 + min ext 3))
    6 (addMonths_shape _ _) (addMonths_shape _ _) h2
  have h4 := addMonths_chain_key notif (6 + min ext 3) 6
  omega

theorem spec_chain_example :
    specLapseChained ⟨2026, 8, 31⟩ 3 = ⟨2027, 11, 28⟩ ∧
    specLapseDirect ⟨2026, 8, 31⟩ 3 = ⟨2027, 11, 30⟩ := by decide

/-! ### Art. 17 n.º 5 and 71 n.º 3 a): informação prévia under art. 14 n.º 2 -/

/-- Latest day to start works for a full informação prévia (art. 14 n.º 2 with all elements):
12 months from payment (71 n.º 3 a)), "não podendo … ser ultrapassado o prazo previsto no n.º 5 do
artigo 17.º" (2 years from notification).
Source: DL 555/1999 [corpo] art. 71 n.º 3 a) (vigor 2026-10-01); art. 17 n.º 5 (vigor 2026-10-01). -/
def ipStartDeadline (notif pay : Date) : Date :=
  if (addMonths pay 12).key ≤ (addMonths notif 24).key then addMonths pay 12 else addMonths notif 24

/-- FINDING: paying ≥ 2 years after notification leaves no time at all to start the works. -/
theorem ip_window_zero (notif pay : Date) (h : (addMonths notif 24).key ≤ pay.key) :
    (ipStartDeadline notif pay).key ≤ pay.key := by
  unfold ipStartDeadline; split <;> omega

/-- Paying within the first year leaves the full 12 months. -/
theorem ip_window_full (notif pay : Date) (hv : notif.valid = true)
    (hp : 1 ≤ pay.m ∧ pay.m ≤ 12 ∧ pay.d ≤ 31)
    (h : pay.key ≤ (addMonths notif 12).key) :
    ipStartDeadline notif pay = addMonths pay 12 := by
  unfold ipStartDeadline
  have hm := addMonths_mono pay (addMonths notif 12) 12 hp (addMonths_shape _ _) h
  rw [years_12_12 notif hv] at hm
  simp [hm]

/-! ## 2. Procedural day chains to tacit decisions -/

/-- End of saneamento: 20 days, suspended while the applicant completes the request (at most the
10 days granted). Source: DL 555/1999 [corpo] art. 11 n.º 2 (vigor 1900-01-01) "No prazo de 20 dias
contados da data de apresentação do requerimento"; n.º 3 "no prazo de 10 dias … suspendendo-se o
prazo do saneamento até à apresentação dos elementos ou ao termo do prazo concedido". -/
def saneEnd (dlv : Nat) : Nat := 20 + min dlv 10

/-- Deadline of a consulted entity, `c` = day the process is made available to it; `req` = days the
requester took to supply elements requested under n.º 5 (suspension ≤ 10 days).
Source: DL 555/1999 [corpo] art. 13 n.º 5 (vigor 2026-10-01) "no prazo de 20 dias … solicitar a
entrega, por uma única vez e no prazo de 10 dias … suspendendo-se o prazo de pronúncia". -/
def entDeadline (c : Nat) (req : Option Nat) : Nat :=
  c + 20 + match req with
    | none => 0
    | some d => min d 10

/-- A consultation scenario: gestor's communication to the CCDR (13-A n.º 1, by end of saneamento),
CCDR delay (13-A n.º 2, ≤ 5 days), element request, day of the last opinion received.
Source: DL 555/1999 [corpo] art. 13-A n.ºs 1–2 (vigor 2026-10-01). -/
structure Consult where
  p : Nat
  k : Nat
  req : Option Nat
  last : Nat
  deriving Repr

def Consult.ok (S : Nat) (c : Consult) : Prop := c.p ≤ S ∧ c.k ≤ 5

def Consult.dl (c : Consult) : Nat := entDeadline (c.p + c.k) c.req

/-- Reading MIN of "do último dos pareceres … ou do termo do prazo para a sua emissão, consoante o
que ocorra em primeiro lugar". Source: DL 555/1999 [corpo] art. 16 n.º 2 (vigor 1900-01-01);
art. 23 n.º 3 c) (vigor 1900-01-01). -/
def startMin (last dl : Nat) : Nat := min last dl
/-- Reading MAX (the later of the two). -/
def startMax (last dl : Nat) : Nat := max last dl

/-- Art. 13 n.º 6: silence until the deadline = concordance; n.º 7: only opinions received within the
deadline bind. Source: DL 555/1999 [corpo] art. 13 n.ºs 6–7 (vigor 2026-10-01). -/
def opinionCounts (last dl : Nat) : Bool := decide (last ≤ dl)

theorem startMin_le_dl (last dl : Nat) : startMin last dl ≤ dl := by
  unfold startMin; omega

/-- Under MIN a late opinion (which art. 13 n.º 7 makes irrelevant) has no effect on the clock. -/
theorem startMin_late_idle (last dl : Nat) (h : opinionCounts last dl = false) :
    startMin last dl = dl := by
  simp [opinionCounts, startMin] at *; omega

/-- Under MAX the same irrelevant opinion strictly delays the clock. -/
theorem startMax_late_delays (last dl : Nat) (h : opinionCounts last dl = false) :
    startMin last dl < startMax last dl := by
  simp [opinionCounts, startMin, startMax] at *; omega

theorem startMax_unbounded (dl B : Nat) : ∃ last, opinionCounts last dl = false ∧ startMax last dl > B :=
  ⟨dl + B + 1, by simp [opinionCounts]; omega, by simp [startMax]; omega⟩

/-- Clock start of the architecture appraisal (art. 20 n.º 3 a)/c)), MIN reading, never before the
end of saneamento. Source: DL 555/1999 [corpo] art. 20 n.º 3 (vigor 2026-10-01). -/
def archStart (S : Nat) : Option Consult → Nat
  | none => S
  | some c => max S (startMin c.last c.dl)

/-- Tacit approval of the architecture project: 30 days, once extendable by an equal period.
Source: DL 555/1999 [corpo] art. 20 n.º 3 ("30 dias"), n.º 9 ("por uma única vez e por igual
período"), n.º 12 ("Considera-se tacitamente aprovado") (vigor 2026-10-01). -/
def archTacit (start : Nat) (ext : Bool) : Nat := start + if ext then 60 else 30

/-- Operations with a final licence deadline. Source: DL 555/1999 [corpo] art. 23 n.º 1 (vigor
1900-01-01): a) edificação/demolição of art. 4 n.º 2 c), d), f), h), i): 20 days; b) loteamento:
45 days; c) urbanização / remodelação de terrenos: 30 days. -/
inductive Op | edif | lot | urb
  deriving DecidableEq, Repr

def finalBase : Op → Nat
  | .edif => 20 | .lot => 45 | .urb => 30

/-- Extension only for b) and c). Source: DL 555/1999 [corpo] art. 23 n.º 8 (vigor 1900-01-01)
"Os prazos previstos nas alíneas b) e c) do n.º 1 podem ser excecionalmente prorrogados por uma única
vez e por igual período". -/
def finalDays (o : Op) (ext : Bool) : Nat :=
  if ext && o != .edif then 2 * finalBase o else finalBase o

/-- Tacit licence of an edificação whose specialities were filed with the request (art. 23 n.º 2 b):
20 days from the (tacit) architecture approval). Source: DL 555/1999 [corpo] art. 23 n.ºs 1 a), 2 b)
(vigor 1900-01-01); art. 111 c) (vigor 2026-10-01) "Considera-se tacitamente deferida a pretensão". -/
def edifTacit (dlv : Nat) (c : Option Consult) (ext : Bool) : Nat :=
  archTacit (archStart (saneEnd dlv) c) ext + finalDays .edif ext

theorem saneEnd_le (dlv : Nat) : saneEnd dlv ≤ 30 := by unfold saneEnd; omega

theorem dl_le (c : Consult) (S : Nat) (h : c.ok S) : c.dl ≤ S + 35 := by
  obtain ⟨p, k, req, last⟩ := c
  simp only [Consult.ok, Consult.dl, entDeadline] at *
  cases req <;> simp <;> omega

/-- FINDING: worst-case submission → tacit licence (edificação) is 145 days with consultations.
Scope: no public consultation (art. 22 n.º 5 suspends the art. 20 n.º 3 deadline), no audiência
prévia / art. 24-A re-entry of elements (which restarts the clocks, 20 n.º 3 b), 23 n.º 2 c)), a
single consulted-entity deadline, and the MIN clock start also for art. 20 n.º 3 c) (whose text
lacks the "consoante" clause; under MAX there is no bound, `startMax_unbounded`). -/
theorem edif_tacit_le_145 (dlv : Nat) (c : Consult) (ext : Bool) (h : c.ok (saneEnd dlv)) :
    edifTacit dlv (some c) ext ≤ 145 := by
  have h1 := saneEnd_le dlv
  have h2 := dl_le c _ h
  simp only [edifTacit, archStart, archTacit, startMin, finalDays]
  cases ext <;> simp [finalBase] <;> omega

theorem edif_tacit_145_attained :
    edifTacit 10 (some ⟨30, 5, some 10, 200⟩) true = 145 := by decide

theorem edif_noconsult_le_110 (dlv : Nat) (ext : Bool) : edifTacit dlv none ext ≤ 110 := by
  have := saneEnd_le dlv
  simp only [edifTacit, archStart, archTacit, finalDays]
  cases ext <;> simp [finalBase] <;> omega

/-- The tacit-licence day is monotone in the last-opinion day (MIN reading). -/
theorem edifTacit_mono_last (dlv : Nat) (c : Consult) (l' : Nat) (h : c.last ≤ l') (ext : Bool) :
    edifTacit dlv (some c) ext ≤ edifTacit dlv (some { c with last := l' }) ext := by
  simp only [edifTacit, archStart, archTacit, startMin, Consult.dl]
  cases ext <;> simp <;> omega

/-! ### Informação prévia (art. 16) -/

/-- Source: DL 555/1999 [corpo] art. 16 n.º 1 (vigor 1900-01-01): a) 15 days (art. 14 n.º 1);
b) 45 days for loteamento, 30 days for other operations (art. 14 n.º 2). -/
inductive IPKind | geral | lot | outra
  deriving DecidableEq, Repr

def ipBase : IPKind → Nat
  | .geral => 15 | .lot => 45 | .outra => 30

/-- Extension only for art. 14 n.º 2 requests. Source: DL 555/1999 [corpo] art. 16 n.º 7 (vigor
1900-01-01) "Caso o pedido … seja formulado ao abrigo do n.º 2 do artigo 14.º, os prazos … podem ser
excecionalmente prorrogados por uma única vez e por igual período". -/
def ipDays (k : IPKind) (ext : Bool) : Nat :=
  if ext && k != .geral then 2 * ipBase k else ipBase k

/-- Tacit deferral of the informação prévia. Source: DL 555/1999 [corpo] art. 16 n.ºs 2, 6
(vigor 1900-01-01) "considera-se tacitamente deferido o pedido de informação prévia". -/
def ipTacit (dlv : Nat) (c : Option Consult) (k : IPKind) (ext : Bool) : Nat :=
  archStart (saneEnd dlv) c + ipDays k ext

theorem ip_tacit_le (dlv : Nat) (c : Option Consult) (k : IPKind) (ext : Bool)
    (h : ∀ x, c = some x → x.ok (saneEnd dlv)) :
    ipTacit dlv c k ext ≤ 155 ∧ (k = .geral → ipTacit dlv c k ext ≤ 80) := by
  have h1 := saneEnd_le dlv
  cases c with
  | none =>
    simp only [ipTacit, archStart, ipDays]
    cases k <;> cases ext <;> simp [ipBase] <;> omega
  | some x =>
    have h2 := dl_le x _ (h x rfl)
    simp only [ipTacit, archStart, startMin, ipDays]
    cases k <;> cases ext <;> simp [ipBase] <;> omega

/-! ### CCDR coordination (art. 13-A) -/

/-- Day the CCDR's binding decision reaches the municipality, measured after the last opinion `l`
received within the deadline, in the divergence case: meeting within 10 days of the last opinion
(n.º 7), suspension ≤ 5 days (n.º 9), decision within 5 days of the meeting (n.º 7), communication
within 5 days (n.º 13). Source: DL 555/1999 [corpo] art. 13-A n.ºs 7, 9, 13 (vigor 2026-10-01). -/
def ccdrDiv (l meet susp dec comm : Nat) : Nat := l + meet + susp + dec + comm

abbrev ccdrOk (meet susp dec comm : Nat) : Prop := meet ≤ 10 ∧ susp ≤ 5 ∧ dec ≤ 5 ∧ comm ≤ 5

/-- Literal reading of n.º 13: the communication deadline runs "no prazo de cinco dias após a sua
realização", i.e. from the (possibly suspended, n.º 9) conference itself, in parallel with the n.º 7
decision deadline (also counted from the meeting), not after the decision. `comm` = days from the end
of the meeting to the communication. Source: DL 555/1999 [corpo] art. 13-A n.ºs 7, 9, 13 (vigor
2026-10-01). If the CCDR misses this deadline the consultations count as favourable (n.º 14), so by
`l + 20` the outcome is fixed either way. -/
def ccdrDivLit (l meet susp comm : Nat) : Nat := l + meet + susp + comm

abbrev ccdrLitOk (meet susp comm : Nat) : Prop := meet ≤ 10 ∧ susp ≤ 5 ∧ comm ≤ 5

/-- FINDING (literal n.º 13 reading): the CCDR decision reaches the municipality within `L` days of
the last opinion in every admissible scenario iff `L ≥ 20`. -/
theorem ccdr_lit_fits_iff (L : Nat) :
    (∀ l meet susp comm, ccdrLitOk meet susp comm → ccdrDivLit l meet susp comm ≤ l + L) ↔
      20 ≤ L := by
  constructor
  · intro h; have := h 0 10 5 5 ⟨by omega, by omega, by omega⟩
    simp [ccdrDivLit] at this; omega
  · intro hL l meet susp comm ⟨h1, h2, h3⟩; simp [ccdrDivLit]; omega

/-- The sequential reading (communication counted after the decision) is never earlier. -/
theorem ccdr_lit_le_seq (l meet susp dec comm : Nat) :
    ccdrDivLit l meet susp comm ≤ ccdrDiv l meet susp dec comm := by
  unfold ccdrDivLit ccdrDiv; omega

/-- Sequential reading (communication deadline counted after the decision, n.ºs 7 + 13 summed):
the CCDR decision fits within `L` days of the last opinion in every admissible scenario iff
`L ≥ 25`. The literal text of n.º 13 gives 20 instead (`ccdr_lit_fits_iff`). -/
theorem ccdr_fits_iff (L : Nat) :
    (∀ l meet susp dec comm, ccdrOk meet susp dec comm → ccdrDiv l meet susp dec comm ≤ l + L) ↔
      25 ≤ L := by
  constructor
  · intro h; have := h 0 10 5 5 5 ⟨by omega, by omega, by omega, by omega⟩
    simp [ccdrDiv] at this; omega
  · intro hL l meet susp dec comm ⟨h1, h2, h3, h4⟩; simp [ccdrDiv]; omega

/-- FINDING: an art. 14 n.º 1 informação prévia can be tacitly deferred before the CCDR decides. -/
theorem ip141_ccdr_conflict : ∃ l meet susp dec comm, ccdrOk meet susp dec comm ∧
    l + ipDays .geral false < ccdrDiv l meet susp dec comm :=
  ⟨0, 10, 5, 5, 5, by decide, by decide⟩

/-- Same conflict stated on the model's own tacit-deferral day (`ipTacit`, MIN clock start) and under
the literal n.º 13 reading: saneamento ends day 20, entity deadline day 40, last opinion (within the
deadline) day 25, tacit informação prévia day 40, CCDR communication as late as day 45. -/
theorem ip141_ccdr_conflict_lit : ∃ (dlv : Nat) (c : Consult) (meet susp comm : Nat),
    c.ok (saneEnd dlv) ∧ c.last ≤ c.dl ∧ ccdrLitOk meet susp comm ∧
    ipTacit dlv (some c) .geral false < ccdrDivLit c.last meet susp comm :=
  ⟨0, ⟨20, 0, none, 25⟩, 10, 5, 5, by unfold Consult.ok saneEnd; decide, by decide, by decide,
    by decide⟩

/-- The architecture clock (30 days from the last opinion) always outlasts the CCDR. -/
theorem arch_ccdr_ok (l meet susp dec comm : Nat) (h : ccdrOk meet susp dec comm) (ext : Bool) :
    ccdrDiv l meet susp dec comm ≤ archTacit l ext := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  simp [ccdrDiv, archTacit]; cases ext <;> simp <;> omega

/-- No divergence: decision "no prazo de cinco dias a contar do fim do prazo previsto no n.º 5 do
artigo anterior". Source: DL 555/1999 [corpo] art. 13-A n.º 6 (vigor 2026-10-01). -/
def ccdrNoDiv (dl dec : Nat) : Nat := dl + dec

/-- FINDING: with no divergence, architecture (counted from the last opinion, art. 20 n.º 3 c)) can be
tacitly approved before the CCDR's worst-case decision iff the opinions arrived > 25 days early. -/
theorem nodiv_before_arch_iff (S last dl : Nat) (hS : S ≤ last) (hl : last ≤ dl) :
    archTacit (max S (startMin last dl)) false < ccdrNoDiv dl 5 ↔ last + 25 < dl := by
  simp [archTacit, ccdrNoDiv, startMin]; omega

/-- Such early opinions require the n.º 5 suspension: without it `dl − c = 20 < 25`. -/
theorem nodiv_needs_suspension (c : Nat) (last : Nat) (hc : c ≤ last) :
    ¬ last + 25 < entDeadline c none := by
  simp [entDeadline]; omega

theorem nodiv_conflict_example :
    archTacit (max 25 (startMin 26 (entDeadline 25 (some 10)))) false <
      ccdrNoDiv (entDeadline 25 (some 10)) 5 := by decide

/-! ### Loteamento + urbanização (art. 23 n.º 5) -/

/-- Start of the urbanização clock: "a partir da deliberação que aprove o pedido de loteamento".
Literal reading: only an express deliberation. Source: DL 555/1999 [corpo] art. 23 n.º 5 (vigor
1900-01-01). -/
def urbStartLiteral (express : Option Nat) : Option Nat := express

/-- Coherent reading (art. 111 c) + CPA 130: tacit deferral = act): the tacit day counts. -/
def urbStart (express : Option Nat) (lotTacit : Nat) : Nat := express.getD lotTacit

theorem urb_literal_none : urbStartLiteral none = none := rfl

theorem lot_urb_le (start : Nat) (express : Option Nat) (ext1 ext2 : Bool)
    (h : ∀ e, express = some e → e ≤ start + finalDays .lot ext1) :
    urbStart express (start + finalDays .lot ext1) + finalDays .urb ext2 ≤ start + 150 := by
  cases express with
  | none => simp [urbStart, finalDays, finalBase]; cases ext1 <;> cases ext2 <;> simp <;> omega
  | some e =>
    have := h e rfl
    simp [urbStart, finalDays, finalBase] at *; cases ext1 <;> cases ext2 <;> simp at * <;> omega

/-! ### Re-consultation after audiência (art. 24-A n.ºs 4–5) and use of buildings (64–65) -/

/-- Source: DL 555/1999 [corpo] art. 24-A n.º 4 (vigor 2026-10-01) "promovida no prazo máximo de 5 dias
a contar da entrega"; n.º 5 "é reduzido para 10 dias". Day by which the re-consultation is complete. -/
def reconsultEnd (delivery promo : Nat) (req : Option Nat) : Nat :=
  delivery + min promo 5 + 10 + match req with | none => 0 | some d => min d 10

theorem reconsult_le (delivery promo : Nat) (req : Option Nat) :
    reconsultEnd delivery promo req ≤ delivery + 25 ∧ reconsultEnd delivery promo none ≤ delivery + 15 := by
  unfold reconsultEnd; cases req <;> simp <;> omega

/-- Lawful use under comunicação prévia com prazo: 10 days (64 n.º 1) unless a vistoria is ordered
within them, held within 15 days (65 n.º 1); if alteration works are imposed, a second vistoria within
10 days of the request, whose silence = non-opposition (65 n.ºs 5–6).
Source: DL 555/1999 [corpo] art. 64 n.º 1, art. 65 n.ºs 1, 5, 6 (vigor 2026-10-01). -/
def useDay (order : Option Nat) (worksDoneReq : Option Nat) : Option Nat :=
  match order, worksDoneReq with
  | none, _ => some 10
  | some _, none => none          -- first vistoria: 65 n.º 1 fixes no silence effect
  | some _, some r => some (r + 10)

/-- Reading with art. 111 c) applied to the first vistoria deadline (silence = deferral). -/
def useDay111 (order : Nat) (worksDoneReq : Option Nat) : Nat :=
  match worksDoneReq with
  | none => min order 10 + 15
  | some r => r + 10

theorem use_first_vistoria_gap (o : Nat) : useDay (some o) none = none := rfl

theorem use111_le25 (o : Nat) : useDay111 o none ≤ 25 := by simp [useDay111]; omega

/-! ## 3. Art. 22: mandatory public consultation -/

/-- Source: DL 555/1999 [corpo] art. 22 n.º 2 (vigor 2026-10-01): "quando a operação de loteamento
exceda algum dos seguintes limites: a) 4 ha; b) 100 fogos; c) 10 % da população do aglomerado".
Area in m², new population `pop` vs aglomerado population `agl`. -/
def consMandatory (area fogos pop agl : Nat) : Bool :=
  decide (area > 40000) || decide (fogos > 100) || decide (10 * pop > agl)

/-- n.º 3: not held if there was AIA with public consultation, or a plano de pormenor / unidade de
execução. n.º 1: municipalities may require it by regulation. Source: DL 555/1999 [corpo] art. 22
n.ºs 1, 3 (vigor 2026-10-01). -/
def consHeld (area fogos pop agl : Nat) (regMunicipal aia ppUe : Bool) : Bool :=
  (consMandatory area fogos pop agl || regMunicipal) && !(aia || ppUe)

theorem cons22_mono (a a' f f' p p' g : Nat) (ha : a ≤ a') (hf : f ≤ f') (hp : p ≤ p') :
    consMandatory a f p g = true → consMandatory a' f' p' g = true := by
  simp [consMandatory]; omega

theorem cons22_exception (a f p g : Nat) (r : Bool) : consHeld a f p g r true false = false ∧
    consHeld a f p g r false true = false := by simp [consHeld]

/-- Consultation suspends the deadlines of 16 n.º 1 / 23 n.º 1 (n.º 4): the tacit day shifts by the
suspension. Source: DL 555/1999 [corpo] art. 22 n.º 4 (vigor 2026-10-01). -/
theorem cons_suspends (start susp : Nat) (o : Op) (ext : Bool) :
    start + finalDays o ext ≤ start + susp + finalDays o ext := by omega

/-! ## 4. Art. 56 n.º 11: phased urbanização works -/

/-- Final deadline `D` after a phase request filed on day `s`: "Se o requerimento … for submetido nos
últimos 30 dias do prazo para a decisão final, este pode ser prorrogado no período que for necessário
à apreciação do mesmo no prazo de 30 dias previsto no n.º 4." Reading A: until `s + 30`.
Source: DL 555/1999 [corpo] art. 56 n.ºs 4, 11 (vigor 2026-10-01). -/
def eff56 (D s : Nat) : Nat := if s ≤ D ∧ D < s + 30 then s + 30 else D

/-- Reading B: extension by a full 30 days. -/
def eff56B (D s : Nat) : Nat := if s ≤ D ∧ D < s + 30 then D + 30 else D

theorem eff56_fits (D s : Nat) (h : s ≤ D) : s + 30 ≤ eff56 D s := by
  unfold eff56; split <;> omega

theorem eff56_bounds (D s : Nat) : D ≤ eff56 D s ∧ eff56 D s ≤ D + 30 := by
  unfold eff56; split <;> omega

theorem eff56_le_B (D s : Nat) : eff56 D s ≤ eff56B D s := by
  unfold eff56 eff56B; split <;> omega

theorem eff56_readings_eq_iff (D s : Nat) (h : s ≤ D ∧ D < s + 30) :
    eff56 D s = eff56B D s ↔ s = D := by
  unfold eff56 eff56B; simp [h]

/-! ## 5. Art. 54: caução -/

/-- Initial caução = budget + administration charge "não superior a 5 % daquele valor".
Source: DL 555/1999 [corpo] art. 54 n.º 3 (vigor 2026-10-01). -/
def caucao (budget admin : Int) : Int := budget + admin

def adminOk (budget admin : Int) : Prop := 0 ≤ admin ∧ 100 * admin ≤ 5 * budget

/-- "O conjunto das reduções … não pode ultrapassar 90% do montante inicial da caução".
Source: DL 555/1999 [corpo] art. 54 n.º 5 (vigor 2026-10-01). -/
def reductionsOk (initial red : Int) : Prop := 0 ≤ red ∧ 10 * red ≤ 9 * initial

/-- Alternative reading: 90 % of the current (reinforced, n.º 4 a)) amount. -/
def reductionsOkCurrent (initial reinf red : Int) : Prop := 0 ≤ red ∧ 10 * red ≤ 9 * (initial + reinf)

theorem caucao_bounds (b a : Int) (h : adminOk b a) :
    b ≤ caucao b a ∧ 100 * caucao b a ≤ 105 * b := by
  unfold adminOk caucao at *; omega

/-- FINDING: at least 10 % of the initial caução plus all reinforcements remain, hence ≥ 10 % of the
budget, until receção definitiva. -/
theorem caucao_remaining (b a reinf red : Int) (ha : adminOk b a) (hr : 0 ≤ reinf)
    (h : reductionsOk (caucao b a) red) :
    caucao b a + 10 * reinf ≤ 10 * (caucao b a + reinf - red) ∧ b ≤ 10 * (caucao b a + reinf - red) := by
  unfold adminOk reductionsOk caucao at *; omega

theorem caucao_initial_stricter (c reinf red : Int) (hr : 0 ≤ reinf)
    (h : reductionsOk c red) : reductionsOkCurrent c reinf red := by
  unfold reductionsOk reductionsOkCurrent at *; omega

theorem caucao_readings_differ : reductionsOkCurrent 1000 1000 1800 ∧ ¬ reductionsOk 1000 1800 := by
  simp [reductionsOk, reductionsOkCurrent]

/-- Art. 54 n.º 4 b) reduction decided within 15 days; art. 58 n.º 5 extension request "objeto de decisão
no prazo máximo de 15 dias, decorrido o qual se considera tacitamente deferido".
Source: DL 555/1999 [corpo] art. 54 n.º 4 b), art. 58 n.º 5 (vigor 2026-10-01). -/
def ext58Granted (filed : Nat) (decision : Option (Nat × Bool)) (today : Nat) : Bool :=
  match decision with
  | some (d, g) => if d ≤ filed + 15 then (decide (d ≤ today) && g) else decide (filed + 15 < today)
  | none => decide (filed + 15 < today)

theorem ext58_silence (filed today : Nat) (h : filed + 15 < today) :
    ext58Granted filed none today = true := by simp [ext58Granted, h]

/-- A late refusal cannot undo the tacit grant. This holds by construction of `ext58Granted` (a
decision after day `filed + 15` is ignored); whether a late express refusal could operate as a
revocation/annulment of the tacit act under the CPA is not modelled. -/
theorem ext58_late_refusal (filed d today : Nat) (hd : filed + 15 < d) (h : filed + 15 < today) :
    ext58Granted filed (some (d, false)) today = true := by
  simp [ext58Granted]; omega

/-! ## 6. Art. 71: lapse (dates) -/

/-- 71 n.º 1 a): loteamento licence lapses if the urbanização request/communication is not filed
within one year of notification; n.º 2: any licence lapses if fees are not paid within one year,
extendable once "pelo mesmo prazo" (n.º 8).
Source: DL 555/1999 [corpo] art. 71 n.ºs 1 a), 2, 8 (vigor 2026-10-01). -/
def lapsed71_2 (notif : Date) (pay : Option Date) (extended : Bool) (today : Date) : Bool :=
  let dl := if extended then addMonths (addMonths notif 12) 12 else addMonths notif 12
  match pay with
  | some p => decide (dl.key < p.key) && decide (dl.key < today.key)
  | none => decide (dl.key < today.key)

/-- 71 n.º 3 a): works not started within 12 months of payment. -/
def lapsed71_3a (pay start today : Date) : Bool :=
  let dl := addMonths pay 12
  decide (dl.key < start.key) && decide (dl.key < today.key)

/-- FINDING: the latest possible start of works after a licence notification (pay at the end of the
extended window, then 12 months) is exactly 3 years after notification, for every valid date, under
both the chained and the direct reading. -/
theorem lic_latest_start (notif : Date) (hv : notif.valid = true) :
    addMonths (addMonths (addMonths notif 12) 12) 12 = addMonths notif 36 := by
  rw [years_12_12 notif hv, years_24_12 notif hv]

/-- 13-A n.º 16: opinions obtained directly are reusable if "não haja decorrido mais de dois anos
desde a sua emissão". Source: DL 555/1999 [corpo] art. 13-A n.º 16 (vigor 2026-10-01). -/
def opinionReusable (emitted filed : Date) : Bool := decide (filed.key ≤ (addMonths emitted 24).key)

/-- 17 n.ºs 5–7: two years; then one declaration request decided in 20 days; then one more year.
Source: DL 555/1999 [corpo] art. 17 n.ºs 5, 6, 7 (vigor 2026-10-01). -/
def ipSecondWindowEnd (declDate : Date) : Date := addMonths declDate 12

/-- The 17 n.º 6 request has no deadline: the second window can open arbitrarily late. The model
records this absence (nothing constrains `declDate` beyond following the 2-year period); the theorem
is a witness of that, not a derived consequence of other rules. -/
theorem ip_second_window_unbounded (notif : Date) (B : Nat) :
    ∃ decl : Date, (addMonths notif 24).key ≤ decl.key ∧ B < (ipSecondWindowEnd decl).key := by
  refine ⟨⟨(addMonths notif 24).y + B + 1, 1, 1⟩, ?_, ?_⟩
  · have := addMonths_shape notif 24
    simp only [key]; omega
  · simp [ipSecondWindowEnd, addMonths, key]; omega

/-! ## 7. Contra-ordenações (art. 98) and the RGCO general part -/

/-- Live alíneas of art. 98 n.º 1 (a) and q) are revoked).
Source: DL 555/1999 [corpo] art. 98 n.º 1 (vigor 2026-10-01). -/
def liveAl : List Char := ['b','c','d','e','f','g','h','i','j','l','m','n','o','p','r','s','t','u']

/-- Alíneas listed by each sanctioning number. Source: DL 555/1999 [corpo] art. 98 n.ºs 2–7
(vigor 2026-10-01): n.º 2 "alíneas a) e r)"; n.º 3 "alínea b)"; n.º 4 "alíneas c), d), s) e t)";
n.º 5 "alíneas e) a h)"; n.º 6 "alíneas i) a n) e p)"; n.º 7 "alíneas o) e u)". -/
def numAl : List (Nat × List Char) :=
  [(2, ['a','r']), (3, ['b']), (4, ['c','d','s','t']), (5, ['e','f','g','h']),
   (6, ['i','j','l','m','n','p']), (7, ['o','u'])]

theorem coima_partition : ∀ x ∈ liveAl, (numAl.filter (fun q => x ∈ q.2)).length = 1 := by decide

theorem n2_cites_revoked_a : ('a' ∈ (numAl.lookup 2).getD []) ∧ 'a' ∉ liveAl ∧
    ∀ q ∈ numAl, 'q' ∉ q.2 := by decide

inductive Pers | sing | col
  deriving DecidableEq, Repr

structure Frame where
  lo : Int
  hi : Int
  deriving DecidableEq, Repr

/-- Frames in cents. Source: DL 555/1999 [corpo] art. 98 n.ºs 2–7 (vigor 2026-10-01):
n.º 2 "(euro) 500 até ao máximo de (euro) 200 000 … singular, e de (euro) 1500 até (euro) 450 000 …
colectiva"; n.º 3 "1500 … 200 000 … 3000 até 450 000"; n.º 4 "500 … 100 000 … 1500 até 250 000";
n.º 5 "1500 até ao máximo de (euro) 200 000" (no distinction); n.º 6 "250 … 50 000 … 1000 até
100 000"; n.º 7 "100 … 2500 … 500 até 10 000". -/
def frameN : Nat → Pers → Frame
  | 2, .sing => ⟨50000, 20000000⟩
  | 2, .col  => ⟨150000, 45000000⟩
  | 3, .sing => ⟨150000, 20000000⟩
  | 3, .col  => ⟨300000, 45000000⟩
  | 4, .sing => ⟨50000, 10000000⟩
  | 4, .col  => ⟨150000, 25000000⟩
  | 5, _     => ⟨150000, 20000000⟩
  | 6, .sing => ⟨25000, 5000000⟩
  | 6, .col  => ⟨100000, 10000000⟩
  | 7, .sing => ⟨10000, 250000⟩
  | 7, .col  => ⟨50000, 1000000⟩
  | _, _     => ⟨0, 0⟩

def numOf (x : Char) : Nat := ((numAl.find? (fun q => x ∈ q.2)).map Prod.fst).getD 0

def frameOf (x : Char) (p : Pers) : Frame := frameN (numOf x) p

abbrev inFrame (f : Frame) (v : Int) : Prop := f.lo ≤ v ∧ v ≤ f.hi

/-- RGCO 17 n.º 4: "se a lei, relativamente ao montante máximo, não distinguir o comportamento doloso
do negligente, este só pode ser sancionado até metade daquele montante" (98 n.º 9: negligence
punishable, no distinction). Source: DL 433/1982 [corpo] art. 17 n.º 4 (vigor 2002-01-01). -/
def negl (f : Frame) : Frame := ⟨f.lo, f.hi / 2⟩

/-- RGCO 13 n.º 2 (attempt = specially attenuated) + 18 n.º 3 ("os limites máximo e mínimo da coima
são reduzidos para metade"). Source: DL 433/1982 [corpo] art. 13 n.º 2, art. 18 n.º 3 (vigor
1995-10-01); 98 n.º 9 "A tentativa e a negligência são puníveis". -/
def attempt (f : Frame) : Frame := ⟨f.lo / 2, f.hi / 2⟩

def nums : List Nat := [2, 3, 4, 5, 6, 7]
def persons : List Pers := [.sing, .col]

theorem frames_nonempty_reduced : ∀ n ∈ nums, ∀ p ∈ persons,
    (frameN n p).lo ≤ (frameN n p).hi ∧ (negl (frameN n p)).lo ≤ (negl (frameN n p)).hi ∧
    (attempt (frameN n p)).lo ≤ (attempt (frameN n p)).hi := by decide

theorem col_dominates : ∀ n ∈ nums,
    (frameN n .sing).lo ≤ (frameN n .col).lo ∧ (frameN n .sing).hi ≤ (frameN n .col).hi := by decide

abbrev dominates (f g : Frame) : Prop := g.lo ≤ f.lo ∧ g.hi ≤ f.hi

/-- FINDING: deviation from a licence (b) is never punished below building with no title (r). -/
theorem b_dominates_r (p : Pers) :
    dominates (frameOf 'b' p) (frameOf 'r' p) ∧ (frameOf 'r' p).lo < (frameOf 'b' p).lo := by
  cases p <;> decide

theorem b_within_r (p : Pers) (v : Int) : inFrame (frameOf 'b' p) v → inFrame (frameOf 'r' p) v := by
  cases p <;> simp [inFrame, frameOf, numOf, numAl, frameN] <;> omega

theorem r_not_within_b (p : Pers) : ∃ v, inFrame (frameOf 'r' p) v ∧ ¬ inFrame (frameOf 'b' p) v := by
  cases p
  · exact ⟨50000, by decide, by decide⟩
  · exact ⟨150000, by decide, by decide⟩

theorem negl_b_gt_r : (negl (frameOf 'b' .sing)).lo = 3 * (frameOf 'r' .sing).lo ∧
    (attempt (frameOf 'r' .sing)).lo < (negl (frameOf 'b' .sing)).lo := by decide

/-- FINDING: e)–h) rank above c/d/s/t for natural persons, below (in the maximum) for legal persons. -/
theorem eh_flip :
    dominates (frameOf 'e' .sing) (frameOf 'c' .sing) ∧ frameOf 'e' .sing ≠ frameOf 'c' .sing ∧
    (frameOf 'e' .col).hi < (frameOf 'c' .col).hi ∧ (frameOf 'c' .col).lo = (frameOf 'e' .col).lo := by
  decide

theorem chain_sing :
    dominates (frameN 6 .sing) (frameN 7 .sing) ∧ dominates (frameN 4 .sing) (frameN 6 .sing) ∧
    dominates (frameN 2 .sing) (frameN 4 .sing) ∧ dominates (frameN 3 .sing) (frameN 2 .sing) := by
  decide

theorem chain_col :
    dominates (frameN 6 .col) (frameN 7 .col) ∧ dominates (frameN 4 .col) (frameN 6 .col) ∧
    dominates (frameN 2 .col) (frameN 4 .col) ∧ dominates (frameN 3 .col) (frameN 2 .col) := by
  decide

/-- Dominance is transitive, so the chain gives o/u ≤ b for every amount ordering. -/
theorem dominates_trans (f g h : Frame) : dominates f g → dominates g h → dominates f h := by
  unfold dominates; omega

/-- Accessory interdiction "até ao máximo de quatro anos" vs RGCO "duração máxima de dois anos"
(months). Source: DL 555/1999 [corpo] art. 99 n.º 1 b) (vigor 2026-10-01); DL 433/1982 [corpo]
art. 21 n.º 2 (vigor 1995-10-01). The RJUE, as special law (99-A n.º 2: RGCO only subsidiary),
doubles the general cap. -/
def interdMaxRJUE : Nat := 48
def interdMaxRGCO : Nat := 24

theorem interd_exceeds : interdMaxRJUE = 2 * interdMaxRGCO := by decide

end Law.Urbanismo.RJUE
