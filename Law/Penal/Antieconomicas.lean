import Law.Common

/-!
# Infrações antieconómicas e contra a saúde pública (DL 28/1984)

## What is formalized (sources)

Main act: `DL 28/1984 [corpo]` (Decreto-Lei n.º 28/84, de 20 de janeiro), consolidated text in
`data/dre.sqlite3` (vigor per article in each docstring; "1900-01-01" is the DB's marker for the
original 1984 wording that was never amended).

* Crime frames (prison/fine, cumulative "e" or alternative "ou", negligent variants) of arts. 22–25,
  28–38, 37-A, 40, 41 — 40 frames in all — with the general-part defaults they rely on ("multa não
  inferior a N dias" has no stated maximum, "prisão até X" no stated minimum).
* Value tiers: art. 37-A n.ºs 1–2 + art. 72-A (EU-revenue misuse: coima < 10 000 €, crime ≥ 10 000 €,
  heavier crime > 100 000 €) and the "consideravelmente elevado" tiers of arts. 36 n.º 2/n.º 5 a),
  37 n.º 3, 38 n.º 2, measured in UC (the UC `u` is a parameter, the threshold borrowed from CP
  art. 202 b) as a stated hypothesis, because DL 28/84 itself never quantifies it).
* Art. 41 n.º 2 aggravation ("elevar-se de metade nos seus limites mínimo e máximo").
* Accessory penalties arts. 8, 10, 12–19 (durations, preconditions on the prison sentence).
* Legal persons: art. 7 n.º 4 (day-fine 1 000$00 … 100 000$00), against CP art. 90-B and RGIT
  arts. 12, 15, 104.
* Art. 5/6 (no substitution of prison by fine under art. 6 circumstances; art. 6 e) power index).
* Exemptions/justifications: arts. 26, 28 n.ºs 2 and 4, 36 n.º 5/n.º 7, 38 n.º 4; definitions
  arts. 20, 21.
* Contra-ordenações: arts. 53, 54, 56, 57–61, 63–71, 72-A, with the RJCE (DL 9/2021, Anexo, as
  republished inside `DL 9/2021 [decreto] art. 167`, vigor 2021-01-29) arts. 8 n.º 2, 13 n.º 3, 18,
  19, 23 n.º 4, 28 n.º 2.
* Comparison frames re-stated locally: Código Penal (`DL 48/1995 [corpo]`) arts. 41, 45, 47, 49,
  90-B, 202, 217, 218; RGIT (`Lei 15/2001 [anexo]`) arts. 12, 15, 103, 104.

Units: prison in **half-months** (`mo k = 2k`, so the "+ metade" of art. 41 n.º 2 is exact); fines in
days; money in cents. For cross-sanction comparisons (`sevLo`/`sevHi`) a fine day is converted by CP
art. 49 n.º 1 (subsidiary prison = ⅔ of the fine days) and a month is 30 days; the unit is ⅓ day.

## FINDINGS (all proved below)

* `neg_dominated_except_32`, `neg_inversion_32`: of the 15 intentional/negligent pairs, 14 are
  componentwise dominated by the intentional frame; art. 32 is the single inversion: intentional
  destruction of own goods (n.º 1) has "multa até 150 dias" (so 10–150) while negligence (n.º 2) has
  "multa não inferior a 30 dias" (so 30–360). Even after CP 49 conversion the negligent *minimum*
  (1 month + 30 days of fine) exceeds the intentional one (`neg_inversion_32_sev`).
* `animal_vs_human_inversion`: negligent offences against animal feed (art. 25 n.º 2) carry higher
  minimum fines than the corresponding negligent offences against human food (art. 24 n.º 2):
  falsified 50 vs 40 days, avariado 30 vs 20 days — also under CP 49 conversion; all intentional
  pairs are ordered human ≥ animal (`human_ge_animal_intent`), and the art. 24 ladder falsificado ≥
  corrupto ≥ avariado holds intentional and negligent (`ladder_24`).
* `qual36_not_componentwise`, `qual36_sev`: the "particularly serious" subsidy fraud (36 n.º 2, 2–8
  years) drops the cumulative fine of the base frame (1–5 years *and* 50–150 days); it dominates only
  after CP 49 conversion. `qual37_fine_cap_drops`: 37 n.º 3 caps the fine at 200 days while the
  base 37 n.º 1 allows 100–360; again only the converted severity is monotone (`qual37_sev`).
* `frame36_mono`, `frame37_mono`, `frame38_mono` (∀ UC u, values v ≤ w): the value tiers are
  monotone in converted severity; `cliff36` (∀ u ≥ 1): one cent above 200 UC the minimum prison
  doubles (1 → 2 years) and the fine disappears.
* `tier37A_partition` (∀ v): 72-A / 37-A n.º 2 / 37-A n.º 1 partition the values exactly;
  `cliff72A_money` (∀ daily rate ≤ 20,83 €): every criminal fine under 37-A n.º 2 is *below* the
  minimum coima of 72-A (5 000 €) — crossing into the crime at 10 000 € can lower the monetary
  sanction; `coima72A_exceeds_gain` (∀ v < 5 000 €): the minimum coima exceeds the advantage.
* `eu_misuse_milder` (∀ u v): whenever the value is "consideravelmente elevado" (> 200 UC), the
  national-subsidy diversion frame 37 n.º 3 (6 months–6 years + fine) has a higher prison maximum and
  minimum than whatever 37-A/72-A gives for the same value, so if 37-A is lex specialis for EU funds,
  diverting EU money is punished less than diverting national subsidies;
  `eu_overlap_iff` (∀ u): the overlap with the 37-A n.º 2 band (≤ 100 000 €) is non-empty iff
  UC < 500 €.
* `agg41_exceeds_cp47` (∀ frames without a stated fine maximum): art. 41 n.º 2 lifts the fine
  maximum to 540 days, beyond the "em regra" 360 of CP art. 47; `agg41_mono`, `agg41_dominates`.
* `closure_needs_long_frame` (∀ frame, sentence) and `closure_impossible`: arts. 17 and 13 a)
  (prison "superior a 6 meses") can never be used for 8 frames (23 n.º 2, 24 n.º 2 b)–c), 25 n.º 1 b),
  25 n.º 2 a)–b), 29, 31 n.º 2) nor 34 n.º 4; art. 15 (prison "superior a 3 meses") never for
  25 n.º 2 b) (`fairs_impossible_25_2b`); concrete ⇒ abstract reading of 13 a) (`art13_concrete_abstract`).
* `lp_R1_incoherent`: reading art. 7 as "legal persons get the frame's own fine days" leaves
  36 n.º 2 and 37-A n.º 1 (prison-only) without any fine for a legal person, although the lighter base
  frames have one; `lp_R2_37_inversion`: even the CP 90-B reading (10 days per month of prison for
  cumulative/prison frames, same days for alternative ones) lowers the legal-person minimum from
  37 n.º 1 (100 days) to 37 n.º 3 (60 days). `lp_R2_mono` (∀ frames of prison/cumulative mode).
* `cp_rgit_lp_max_equal`, `cp_rgit_lp_min_ratio` (∀ months m): for a legal person, CP 90-B
  (10 days/month × 100–10 000 €) and RGIT 104/15 (20 days/month × 5–5 000 €) give *equal* maximum
  amounts and CP minima exactly 10× the RGIT minima; `rgit104_20_per_month` (both 104 frames).
* `art7_min_below_natural`, `art7_vs_90B`: art. 7 n.º 4's legal-person day (1 000$00 ≈ 4,99 €) is
  below the *natural*-person minimum of CP 47 n.º 2 (5 €), and its maximum (≈ 498,80 €) is below
  1/20 of CP 90-B's 10 000 €.
* `stale_cap_58_incoherent`, `stale_cap_60_incoherent`, `rjce_reading_coherent`: arts. 58 and 60
  still end with "será punido com coima até 500000$00 / 300000$00" after DL 9/2021 reclassified them
  as RJCE "grave". Reading the stale cap as binding empties the RJCE frame for small, medium and
  large companies (58) and for every legal person (60); the RJCE-only reading is non-empty for all.
* `art54_1_never_binding` (all class × size × negligence × attempt × attenuation): the 5 000$00
  minimum of art. 54 n.º 1 (24,94 €) is below every reachable RJCE minimum even after all halvings
  (art. 53, RJCE 8 n.º 2, 13 n.º 3, 23 n.º 4), so it is dead letter.
* `art54_2_cancels_negligence` (∀ even maximum): art. 54 n.º 2 (×2 for negligent legal persons)
  combined with RJCE 8 n.º 2 (negligence halves) returns exactly the intentional RJCE maximum.
* `attempt_clauses_redundant`: the explicit attempt clauses of arts. 58, 60, 67, 68 are implied by
  RJCE 13 n.º 3 (all four are "grave"), and every article without one that is grave/muito grave
  (59, 61, 63–66, 69–71) still has punishable attempt.
* `power_readings_differ`: art. 6 e) "algum dos seguintes índices: A, B, e C" — disjunctive vs
  "(A ∨ B) ∧ C" readings disagree; `power_shift_nonmono`: the headcount index is not monotone across
  the shift flag (401 workers count, 500 on shifts do not); `power_implies_large` (∀ n) the headcount
  index implies RJCE "grande empresa".
* `cp36_2_eq_218_2`, `rgit104_3_eq_36_2`: subsidy fraud in particularly serious cases has exactly the
  prison frame of burla qualificada 218 n.º 2 and of RGIT 104 n.º 3; `fraud_vs_burla` /
  `credit_vs_burla`: 36 n.º 1 and 38 n.º 1 are not componentwise above burla 217 (lower fine cap) but
  are after conversion.

## Left out

* Arts. 41-A, 41-B, 41-C: revoked by `Lei 20/2008` art. 11 ("São revogados os artigos 41.º-A,
  41.º-B e 41.º-C do Decreto-Lei n.º 28/84"); the DB flags only 41-C as revoked. Art. 62 (revoked
  2001), art. 72 (revoked by DL 70/2007 art. 18), art. 64 d)–e) (revoked by DL 162/99).
* Procedural articles 42–51, 73–80 (competence, seizure, sale) and definitions 81–84 (food
  classification): no quantitative content beyond what is modelled.
* Arts. 2, 3, 9, 11, 39 are qualitative (attribution, forfeiture scope, injunction) and are only
  referenced. The escudo/euro rate 200,482 (Reg. (CE) 2866/98) is not in the DB; it is stated as a
  constant.
-/

namespace Law.Penal.Antieconomicas

/-! ## Units and general part (re-stated locally) -/

/-- `k` months in half-months. -/
def mo (k : Nat) : Nat := 2 * k

/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15)
"A pena de prisão tem, em regra, a duração mínima de 1 mês e a duração máxima de 20 anos." -/
def cpPrisonMin : Nat := mo 1
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15)
"sendo, em regra, o limite mínimo de 10 dias e o máximo de 360." -/
def cpFineMin : Nat := 10
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15) -/
def cpFineMax : Nat := 360
/-- Source: DL 48/1995 [corpo] art. 47 n.º 2 (vigor 2007-09-15)
"Cada dia de multa corresponde a uma quantia entre (euro) 5 e (euro) 500" (cents). -/
def cpDailyMin : Nat := 500
/-- Source: DL 48/1995 [corpo] art. 47 n.º 2 (vigor 2007-09-15) -/
def cpDailyMax : Nat := 50000

/-- How prison and fine combine in a frame: "prisão … e multa" (`cum`), "prisão … ou multa"
(`alt`), prison only, fine only. -/
inductive Mode | cum | alt | prison | fine
  deriving DecidableEq, Repr

/-- A penalty frame. `pmin = none` means no stated minimum (CP 41 n.º 1 applies), `fmin`/`fmax =
none` means no stated fine bound (CP 47 n.º 1 applies). Prison in half-months, fine in days. -/
structure Frame where
  mode : Mode
  pmin : Option Nat
  pmax : Nat
  fmin : Option Nat
  fmax : Option Nat
  deriving DecidableEq, Repr

namespace Frame

def hasPrison (f : Frame) : Bool := f.mode != .fine
def hasFine (f : Frame) : Bool := f.mode != .prison
/-- Effective prison minimum (CP 41 n.º 1 default). -/
def lo (f : Frame) : Nat := f.pmin.getD cpPrisonMin
/-- Effective fine minimum (CP 47 n.º 1 default). -/
def flo (f : Frame) : Nat := f.fmin.getD cpFineMin
/-- Effective fine maximum (CP 47 n.º 1 default). -/
def fhi (f : Frame) : Nat := f.fmax.getD cpFineMax

/-- Componentwise bounds; absent components count as 0, an alternative component has lower
bound 0 (it need not be imposed). -/
def pLo (f : Frame) : Nat := if f.mode = .cum ∨ f.mode = .prison then f.lo else 0
def pHi (f : Frame) : Nat := if f.hasPrison then f.pmax else 0
def fLo (f : Frame) : Nat := if f.mode = .cum ∨ f.mode = .fine then f.flo else 0
def fHi (f : Frame) : Nat := if f.hasFine then f.fhi else 0

/-- `g` is at least as severe as `f` in every component. -/
def dom (g f : Frame) : Bool :=
  decide (f.pLo ≤ g.pLo ∧ f.pHi ≤ g.pHi ∧ f.fLo ≤ g.fLo ∧ f.fHi ≤ g.fHi)

/-- Converted severity in thirds of a day: a half-month is 15 days = 45 thirds; a fine day is
⅔ day of subsidiary prison (CP 49 n.º 1) = 2 thirds. Lower end. -/
def sevLo (f : Frame) : Nat :=
  match f.mode with
  | .cum => 45 * f.lo + 2 * f.flo
  | .alt => min (45 * f.lo) (2 * f.flo)
  | .prison => 45 * f.lo
  | .fine => 2 * f.flo
/-- Converted severity, upper end. -/
def sevHi (f : Frame) : Nat :=
  match f.mode with
  | .cum => 45 * f.pmax + 2 * f.fhi
  | .alt => max (45 * f.pmax) (2 * f.fhi)
  | .prison => 45 * f.pmax
  | .fine => 2 * f.fhi

def domSev (g f : Frame) : Bool := decide (f.sevLo ≤ g.sevLo ∧ f.sevHi ≤ g.sevHi)

end Frame

open Frame

/-- Source: DL 48/1995 [corpo] art. 49 n.º 1 (vigor 1995-10-01) "prisão subsidiária pelo tempo
correspondente reduzido a dois terços" — the conversion used by `sevLo`/`sevHi`, in thirds of a day. -/
def sub49x3 (fineDays : Nat) : Nat := 2 * fineDays

theorem sev_fine_matches_49 (d : Nat) :
    sevHi ⟨.fine, none, 0, none, some d⟩ = sub49x3 d := by
  simp [sevHi, fhi, sub49x3]

/-! ## Crime frames of DL 28/1984 -/

/-- Source: DL 28/1984 [corpo] art. 22 n.º 1 (vigor 1984-03-31)
"será punido com prisão até 3 anos e multa não inferior a 100 dias." (n.º 2: same penalty) -/
def f22_1 : Frame := ⟨.cum, none, mo 36, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 22 n.º 3 (vigor 1984-03-31)
"Havendo negligência, a pena será de prisão até 1 ano e multa não inferior a 50 dias." -/
def f22_3 : Frame := ⟨.cum, none, mo 12, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 23 n.º 1 (vigor 1999-02-02)
"será punido com prisão até 1 ano e multa até 100 dias" -/
def f23_1 : Frame := ⟨.cum, none, mo 12, none, some 100⟩
/-- Source: DL 28/1984 [corpo] art. 23 n.º 2 (vigor 1999-02-02)
"Havendo negligência, a pena será de prisão até 6 meses ou multa até 50 dias." -/
def f23_2 : Frame := ⟨.alt, none, mo 6, none, some 50⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 1 a) (vigor 1900-01-01) falsificados:
"com prisão de 3 meses a 3 anos e multa não inferior a 100 dias" -/
def f24_1a : Frame := ⟨.cum, some (mo 3), mo 36, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 1 b) (vigor 1900-01-01) corruptos:
"com prisão até 2 anos e multa não inferior a 100 dias" -/
def f24_1b : Frame := ⟨.cum, none, mo 24, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 1 c) (vigor 1900-01-01) avariados:
"com prisão até 18 meses e multa não inferior a 50 dias" -/
def f24_1c : Frame := ⟨.cum, none, mo 18, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 2 a) (vigor 1900-01-01)
"Prisão até 1 ano e multa não inferior a 40 dias" -/
def f24_2a : Frame := ⟨.cum, none, mo 12, some 40, none⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 2 b) (vigor 1900-01-01)
"Prisão até 6 meses e multa não inferior a 30 dias" -/
def f24_2b : Frame := ⟨.cum, none, mo 6, some 30, none⟩
/-- Source: DL 28/1984 [corpo] art. 24 n.º 2 c) (vigor 1900-01-01)
"Prisão até 6 meses e multa não inferior a 20 dias" -/
def f24_2c : Frame := ⟨.cum, none, mo 6, some 20, none⟩
/-- Source: DL 28/1984 [corpo] art. 25 n.º 1 a) (vigor 1900-01-01) falsificados:
"com prisão até 1 ano e multa não inferior a 100 dias" -/
def f25_1a : Frame := ⟨.cum, none, mo 12, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 25 n.º 1 b) (vigor 1900-01-01) corruptos ou avariados:
"com prisão até 6 meses e multa não inferior a 50 dias" -/
def f25_1b : Frame := ⟨.cum, none, mo 6, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 25 n.º 2 (vigor 1900-01-01), first frame:
"de prisão até 6 meses e multa não inferior a 50 dias" -/
def f25_2a : Frame := ⟨.cum, none, mo 6, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 25 n.º 2 (vigor 1900-01-01), second frame:
"de prisão até 3 meses e multa não inferior a 30 dias" -/
def f25_2b : Frame := ⟨.cum, none, mo 3, some 30, none⟩
/-- Source: DL 28/1984 [corpo] art. 28 n.º 1 (vigor 1900-01-01)
"será punido com prisão de 6 meses a 3 anos e multa não inferior a 100 dias." -/
def f28_1 : Frame := ⟨.cum, some (mo 6), mo 36, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 28 n.º 3 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 1 ano e multa não inferior a 40 dias." -/
def f28_3 : Frame := ⟨.cum, none, mo 12, some 40, none⟩
/-- Source: DL 28/1984 [corpo] art. 29 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 6 meses ou multa de 50 a 100 dias." -/
def f29_1 : Frame := ⟨.alt, none, mo 6, some 50, some 100⟩
/-- Source: DL 28/1984 [corpo] art. 30 n.º 1 (vigor 1900-01-01)
"será punido com prisão de 6 meses a 3 anos e multa não inferior a 150 dias." -/
def f30_1 : Frame := ⟨.cum, some (mo 6), mo 36, some 150, none⟩
/-- Source: DL 28/1984 [corpo] art. 30 n.º 2 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 1 ano e multa não inferior a 50 dias." -/
def f30_2 : Frame := ⟨.cum, none, mo 12, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 31 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 2 anos e multa não inferior a 100 dias." -/
def f31_1 : Frame := ⟨.cum, none, mo 24, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 31 n.º 2 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 6 meses e multa não inferior a 50 dias." -/
def f31_2 : Frame := ⟨.cum, none, mo 6, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 32 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 2 anos e multa até 150 dias." -/
def f32_1 : Frame := ⟨.cum, none, mo 24, none, some 150⟩
/-- Source: DL 28/1984 [corpo] art. 32 n.º 2 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 1 ano e multa não inferior a 30 dias." -/
def f32_2 : Frame := ⟨.cum, none, mo 12, some 30, none⟩
/-- Source: DL 28/1984 [corpo] art. 33 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 2 anos e multa não inferior a 100 dias." -/
def f33_1 : Frame := ⟨.cum, none, mo 24, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 33 n.º 2 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 1 ano e multa não inferior a 50 dias." -/
def f33_2 : Frame := ⟨.cum, none, mo 12, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 34 n.ºs 1–3 (vigor 1900-01-01)
"será punido com prisão até 1 ano e multa não inferior a 40 dias." -/
def f34_1 : Frame := ⟨.cum, none, mo 12, some 40, none⟩
/-- Source: DL 28/1984 [corpo] art. 34 n.º 4 (vigor 1900-01-01)
"Havendo negligência, a pena aplicável será a de multa de 20 a 100 dias." -/
def f34_4 : Frame := ⟨.fine, none, 0, some 20, some 100⟩
/-- Source: DL 28/1984 [corpo] art. 35 n.ºs 1–2 (vigor 1900-01-01)
"Será punido com prisão de 6 meses a 3 anos e multa não inferior a 100 dias" -/
def f35_1 : Frame := ⟨.cum, some (mo 6), mo 36, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 35 n.º 3 (vigor 1900-01-01)
"Havendo negligência, a pena será a de prisão até 1 ano e multa não inferior a 40 dias." -/
def f35_3 : Frame := ⟨.cum, none, mo 12, some 40, none⟩
/-- Source: DL 28/1984 [corpo] art. 36 n.º 1 (vigor 1900-01-01)
"será punido com prisão de 1 a 5 anos e multa de 50 a 150 dias." -/
def f36_1 : Frame := ⟨.cum, some (mo 12), mo 60, some 50, some 150⟩
/-- Source: DL 28/1984 [corpo] art. 36 n.º 2 (vigor 1900-01-01)
"Nos casos particularmente graves, a pena será de prisão de 2 a 8 anos." -/
def f36_2 : Frame := ⟨.prison, some (mo 24), mo 96, none, none⟩
/-- Source: DL 28/1984 [corpo] art. 36 n.º 6 (vigor 1900-01-01)
"com negligência será punido com prisão até 2 anos ou multa até 100 dias." -/
def f36_6 : Frame := ⟨.alt, none, mo 24, none, some 100⟩
/-- Source: DL 28/1984 [corpo] art. 37 n.ºs 1–2 (vigor 1900-01-01)
"será punido com prisão até 2 anos ou multa não inferior a 100 dias." -/
def f37_1 : Frame := ⟨.alt, none, mo 24, some 100, none⟩
/-- Source: DL 28/1984 [corpo] art. 37 n.º 3 (vigor 1900-01-01)
"A pena será a de prisão de 6 meses a 6 anos e multa até 200 dias quando os valores ou danos
causados forem consideravelmente elevados." -/
def f37_3 : Frame := ⟨.cum, some (mo 6), mo 72, none, some 200⟩
/-- Source: DL 28/1984 [corpo] art. 37-A n.º 1 (vigor 2024-02-14)
"… em montante superior a 100 000 (euro), é punido com pena de prisão até 5 anos." -/
def f37A_1 : Frame := ⟨.prison, none, mo 60, none, none⟩
/-- Source: DL 28/1984 [corpo] art. 37-A n.º 2 (vigor 2024-02-14)
"… o agente é punido com pena de prisão até 2 anos ou pena de multa até 240 dias." -/
def f37A_2 : Frame := ⟨.alt, none, mo 24, none, some 240⟩
/-- Source: DL 28/1984 [corpo] art. 38 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 3 anos e multa até 150 dias." -/
def f38_1 : Frame := ⟨.cum, none, mo 36, none, some 150⟩
/-- Source: DL 28/1984 [corpo] art. 38 n.º 2 (vigor 1900-01-01)
"a pena poderá elevar-se até 5 anos de prisão e até 200 dias de multa." -/
def f38_2 : Frame := ⟨.cum, none, mo 60, none, some 200⟩
/-- Source: DL 28/1984 [corpo] art. 40 n.ºs 1–2 (vigor 1900-01-01)
"será punido com prisão até 1 ano e multa não inferior a 50 dias." -/
def f40_1 : Frame := ⟨.cum, none, mo 12, some 50, none⟩
/-- Source: DL 28/1984 [corpo] art. 41 n.º 1 (vigor 1900-01-01)
"será punido com prisão até 1 ano e multa não inferior a 50 dias." -/
def f41_1 : Frame := ⟨.cum, none, mo 12, some 50, none⟩

/-- All crime frames of the act in force (41-A/41-B/41-C excluded, see header). -/
def catalogue : List (String × Frame) :=
  [("22.1", f22_1), ("22.3", f22_3), ("23.1", f23_1), ("23.2", f23_2),
   ("24.1a", f24_1a), ("24.1b", f24_1b), ("24.1c", f24_1c),
   ("24.2a", f24_2a), ("24.2b", f24_2b), ("24.2c", f24_2c),
   ("25.1a", f25_1a), ("25.1b", f25_1b), ("25.2a", f25_2a), ("25.2b", f25_2b),
   ("28.1", f28_1), ("28.3", f28_3), ("29.1", f29_1), ("30.1", f30_1), ("30.2", f30_2),
   ("31.1", f31_1), ("31.2", f31_2), ("32.1", f32_1), ("32.2", f32_2),
   ("33.1", f33_1), ("33.2", f33_2), ("34.1", f34_1), ("34.4", f34_4),
   ("35.1", f35_1), ("35.3", f35_3), ("36.1", f36_1), ("36.2", f36_2), ("36.6", f36_6),
   ("37.1", f37_1), ("37.3", f37_3), ("37A.1", f37A_1), ("37A.2", f37A_2),
   ("38.1", f38_1), ("38.2", f38_2), ("40.1", f40_1), ("41.1", f41_1)]

/-- Every frame is well-formed w.r.t. the CP general part "em regra": prison within 1 month … 20
years, explicit fine bounds within 10 … 360 days, min ≤ max. (Art. 41 n.º 2's aggravated frame is
the only one leaving the CP range, see `agg41_exceeds_cp47`.) -/
def wellFormed (f : Frame) : Bool :=
  (!f.hasPrison || decide (cpPrisonMin ≤ f.lo ∧ f.lo ≤ f.pmax ∧ f.pmax ≤ mo 240)) &&
  (!f.hasFine || decide (cpFineMin ≤ f.flo ∧ f.flo ≤ f.fhi ∧ f.fhi ≤ cpFineMax))

theorem catalogue_wellFormed : catalogue.all (fun p => wellFormed p.2) = true := by decide

/-! ## Negligent ≤ intentional -/

/-- (article, intentional frame, negligent frame). -/
def negPairs : List (String × Frame × Frame) :=
  [("22", f22_1, f22_3), ("23", f23_1, f23_2), ("24a", f24_1a, f24_2a), ("24b", f24_1b, f24_2b),
   ("24c", f24_1c, f24_2c), ("25a", f25_1a, f25_2a), ("25b", f25_1b, f25_2b),
   ("28", f28_1, f28_3), ("30", f30_1, f30_2), ("31", f31_1, f31_2), ("32", f32_1, f32_2),
   ("33", f33_1, f33_2), ("34", f34_1, f34_4), ("35", f35_1, f35_3), ("36", f36_1, f36_6)]

/-- FINDING: every negligent frame is componentwise dominated by its intentional frame, except
art. 32. -/
theorem neg_dominated_except_32 :
    (negPairs.filter (fun p => !dom p.2.1 p.2.2)).map (·.1) = ["32"] := by decide

/-- FINDING: art. 32 — negligent fine range 30–360 days vs intentional 10–150 days. -/
theorem neg_inversion_32 :
    f32_1.fLo < f32_2.fLo ∧ f32_1.fHi < f32_2.fHi ∧ f32_1.fHi = 150 ∧ f32_2.fHi = 360 := by decide

/-- FINDING: even after CP 49 conversion, the negligent minimum of art. 32 exceeds the intentional
one (1 month + 30 days vs 1 month + 10 days); all other pairs are ordered in converted severity. -/
theorem neg_inversion_32_sev :
    f32_1.sevLo < f32_2.sevLo ∧
    (negPairs.filter (fun p => !domSev p.2.1 p.2.2)).map (·.1) = ["32"] := by decide

/-- Art. 25: the negligent falsification frame equals the intentional corrupt/avariado frame. -/
theorem neg25a_eq_intent25b : f25_2a = f25_1b := by decide

/-! ## Ladders and human vs animal (arts. 24, 25) -/

/-- Art. 24: falsificado ≥ corrupto ≥ avariado, both intentional and negligent. -/
theorem ladder_24 :
    dom f24_1a f24_1b ∧ dom f24_1b f24_1c ∧ dom f24_2a f24_2b ∧ dom f24_2b f24_2c := by decide

/-- Human food (24) ≥ animal feed (25), intentional: falsificado, corrupto, avariado. -/
theorem human_ge_animal_intent :
    dom f24_1a f25_1a ∧ dom f24_1b f25_1b ∧ dom f24_1c f25_1b := by decide

/-- FINDING: negligent offences on animal feed have higher minimum fines than the corresponding
negligent offences on human food (falsified: 50 vs 40 days; avariado: 30 vs 20 days), so neither
componentwise nor converted-minimum dominance holds. -/
theorem animal_vs_human_inversion :
    f24_2a.fLo < f25_2a.fLo ∧ f24_2c.fLo < f25_2b.fLo ∧
    f24_2a.sevLo < f25_2a.sevLo ∧ f24_2c.sevLo < f25_2b.sevLo ∧
    dom f24_2b f25_2b := by decide

/-! ## Qualified ≥ base -/

/-- FINDING: 36 n.º 2 does not dominate 36 n.º 1 componentwise (the cumulative fine is lost). -/
theorem qual36_not_componentwise : dom f36_2 f36_1 = false ∧ f36_2.fHi = 0 ∧ f36_1.fHi = 150 := by
  decide

/-- … but it does after CP 49 conversion. -/
theorem qual36_sev : domSev f36_2 f36_1 = true := by decide

/-- FINDING: 37 n.º 3 caps the fine at 200 days (min 10) while 37 n.º 1 allows 100–360. -/
theorem qual37_fine_cap_drops :
    dom f37_3 f37_1 = false ∧ f37_3.fhi < f37_1.fhi ∧ f37_3.flo < f37_1.flo := by decide

theorem qual37_sev : domSev f37_3 f37_1 = true := by decide

theorem qual38 : dom f38_2 f38_1 = true := by decide

/-! ### Value tiers ("consideravelmente elevado"), UC parameter `u` (cents) -/

/-- Hypothesis (not stated in DL 28/84): "consideravelmente elevado" read with CP art. 202 b).
Source: DL 48/1995 [corpo] art. 202 b) (vigor 1900-01-01) "Valor consideravelmente elevado: aquele
que exceder 200 unidades de conta". -/
def consEl (u v : Nat) : Bool := decide (200 * u < v)

/-- Source: DL 28/1984 [corpo] art. 36 n.ºs 1, 2, 5 a) (vigor 1900-01-01) — value criterion only. -/
def frame36 (u v : Nat) : Frame := if consEl u v then f36_2 else f36_1
/-- Source: DL 28/1984 [corpo] art. 37 n.ºs 1, 3 (vigor 1900-01-01) -/
def frame37 (u v : Nat) : Frame := if consEl u v then f37_3 else f37_1
/-- Source: DL 28/1984 [corpo] art. 38 n.ºs 1, 2 (vigor 1900-01-01) -/
def frame38 (u v : Nat) : Frame := if consEl u v then f38_2 else f38_1

theorem consEl_mono (u v w : Nat) (h : v ≤ w) (hv : consEl u v = true) : consEl u w = true := by
  simp [consEl] at *; omega

/-- Generic: a two-tier value frame is monotone in `domSev` if the upper tier dominates. -/
theorem tier_mono (lower upper : Frame) (hd : domSev upper lower = true) (hr : domSev lower lower = true)
    (hu : domSev upper upper = true) (u v w : Nat) (h : v ≤ w) :
    domSev (if consEl u w then upper else lower) (if consEl u v then upper else lower) = true := by
  by_cases hv : consEl u v = true
  · have hw := consEl_mono u v w h hv
    simp [hv, hw, hu]
  · by_cases hw : consEl u w = true
    · simp [hv, hw, hd]
    · simp [hv, hw, hr]

theorem frame36_mono (u v w : Nat) (h : v ≤ w) : domSev (frame36 u w) (frame36 u v) = true :=
  tier_mono f36_1 f36_2 (by decide) (by decide) (by decide) u v w h
theorem frame37_mono (u v w : Nat) (h : v ≤ w) : domSev (frame37 u w) (frame37 u v) = true :=
  tier_mono f37_1 f37_3 (by decide) (by decide) (by decide) u v w h
theorem frame38_mono (u v w : Nat) (h : v ≤ w) : domSev (frame38 u w) (frame38 u v) = true :=
  tier_mono f38_1 f38_2 (by decide) (by decide) (by decide) u v w h

/-- FINDING (cliff): at 200 UC + 1 cent the subsidy-fraud minimum prison doubles and the fine
disappears. -/
theorem cliff36 (u : Nat) :
    (frame36 u (200 * u)).lo = mo 12 ∧ (frame36 u (200 * u + 1)).lo = mo 24 ∧
    (frame36 u (200 * u)).fHi = 150 ∧ (frame36 u (200 * u + 1)).fHi = 0 := by
  simp [frame36, consEl, f36_1, f36_2, lo, fHi, hasFine, mo, fhi]

/-! ## Art. 37-A / 72-A — EU revenue misuse -/

/-- Source: DL 28/1984 [corpo] art. 72-A (vigor 2024-02-14) "montante inferior a 10 000 (euro), o
agente é punido com coima de 5000 (euro) a 20 000 (euro)." (cents) -/
def coima72A_lo : Nat := 500000
/-- Source: DL 28/1984 [corpo] art. 72-A (vigor 2024-02-14) -/
def coima72A_hi : Nat := 2000000

/-- Which provision governs a value `v` (cents). Source: DL 28/1984 [corpo] art. 37-A n.ºs 1–2
(vigor 2024-02-14) "superior a 100 000 (euro)" / "igual ou superior a 10 000 (euro) e inferior ou
igual a 100 000 (euro)"; art. 72-A "inferior a 10 000 (euro)". -/
inductive Tier | coima72A | crime37A_2 | crime37A_1
  deriving DecidableEq, Repr

def in72A (v : Nat) : Bool := decide (v < 1000000)
def in37A_2 (v : Nat) : Bool := decide (1000000 ≤ v ∧ v ≤ 10000000)
def in37A_1 (v : Nat) : Bool := decide (10000000 < v)

/-- FINDING: the three value conditions partition ℕ — exactly one applies to every value. -/
theorem tier37A_partition (v : Nat) :
    (in72A v || in37A_2 v || in37A_1 v) = true ∧
    (in72A v && in37A_2 v) = false ∧ (in72A v && in37A_1 v) = false ∧
    (in37A_2 v && in37A_1 v) = false := by
  simp only [in72A, in37A_2, in37A_1]
  by_cases h1 : v < 1000000 <;> by_cases h2 : v ≤ 10000000 <;> simp_all <;> omega

def tier (v : Nat) : Tier :=
  if v < 1000000 then .coima72A else if v ≤ 10000000 then .crime37A_2 else .crime37A_1

/-- Prison maximum available at value `v` (half-months; 0 for the coima). -/
def tierPHi (v : Nat) : Nat :=
  match tier v with
  | .coima72A => 0
  | .crime37A_2 => f37A_2.pHi
  | .crime37A_1 => f37A_1.pHi

theorem tierPHi_mono (v w : Nat) (h : v ≤ w) : tierPHi v ≤ tierPHi w := by
  unfold tierPHi tier
  by_cases a : v < 1000000 <;> by_cases b : v ≤ 10000000 <;>
    by_cases c : w < 1000000 <;> by_cases d : w ≤ 10000000 <;> simp [a, b, c, d] <;> first | omega | decide

/-- FINDING (monetary cliff): with a daily rate up to 20,83 € (CP 47 n.º 2 allows 5 €), every
criminal fine under 37-A n.º 2 (≤ 240 days) is below the *minimum* coima of 72-A, which applies
to the smaller amounts. -/
theorem cliff72A_money (days rate : Nat) (hd : days ≤ f37A_2.fHi) (hr : rate ≤ 2083) :
    days * rate < coima72A_lo := by
  have h240 : f37A_2.fHi = 240 := by decide
  have := Nat.mul_le_mul (h240 ▸ hd) hr
  unfold coima72A_lo; omega

/-- The cheapest criminal fine (10 days × 5 €) is 1 % of the cheapest coima. -/
theorem cliff72A_floor : cpFineMin * cpDailyMin * 100 = coima72A_lo := by decide

/-- Below 5 000 € of advantage the minimum coima exceeds the advantage itself. (Note: this is an
immediate consequence of the 5 000 € minimum, `coima72A_lo`; it is a restatement, not a derived
property.) -/
theorem coima72A_exceeds_gain (v : Nat) (h : v < 500000) : v < coima72A_lo := by
  unfold coima72A_lo; omega

/-- FINDING: if the value is "consideravelmente elevado" (any UC), art. 37 n.º 3 — which also covers
EU-funded subsidies used for other ends — has strictly larger prison maximum *and* minimum than the
37-A/72-A provision for the same value. -/
theorem eu_misuse_milder (u v : Nat) (_h : consEl u v = true) :
    tierPHi v < (frame37 u v).pHi ∧ (frame37 u v).pLo = mo 6 ∧
    (tier v = .crime37A_1 → f37A_1.pLo < mo 6) ∧ (tier v = .crime37A_2 → f37A_2.pLo = 0) := by
  have hf : frame37 u v = f37_3 := by simp [frame37, _h]
  rw [hf]
  refine ⟨?_, by decide, fun _ => by decide, fun _ => by decide⟩
  unfold tierPHi tier
  by_cases a : v < 1000000 <;> by_cases b : v ≤ 10000000 <;> simp [a, b] <;> decide

/-- The overlap with the 37-A n.º 2 band is non-empty whenever the UC is below 500 €
(e.g. UC = 102 €: from 20 400,01 € to 100 000 €). -/
theorem eu_overlap_band (u : Nat) (hu : u < 50000) :
    consEl u 10000000 = true ∧ tier 10000000 = .crime37A_2 := by
  constructor
  · simp [consEl]; omega
  · decide

/-- FINDING (exact): the "consideravelmente elevado" overlap with the 37-A n.º 2 band exists iff the
UC is below 500 €. -/
theorem eu_overlap_iff (u : Nat) :
    (∃ v, consEl u v = true ∧ tier v = .crime37A_2) ↔ u < 50000 := by
  constructor
  · rintro ⟨v, hc, ht⟩
    simp [consEl] at hc
    unfold tier at ht
    by_cases a : v < 1000000
    · simp [a] at ht
    · by_cases b : v ≤ 10000000
      · omega
      · simp [a, b] at ht
  · intro hu; exact ⟨10000000, (eu_overlap_band u hu).1, (eu_overlap_band u hu).2⟩

/-- A lower UC widens the "consideravelmente elevado" class. -/
theorem consEl_antitone (u u' v : Nat) (h : u' ≤ u) (hv : consEl u v = true) : consEl u' v = true := by
  simp [consEl] at *; omega

/-- The two criminal 37-A tiers are ordered in converted severity, for all values. -/
theorem tier37A_sev_mono (v w : Nat) (h : v ≤ w) :
    domSev (if w ≤ 10000000 then f37A_2 else f37A_1) (if v ≤ 10000000 then f37A_2 else f37A_1) = true := by
  by_cases a : v ≤ 10000000 <;> by_cases b : w ≤ 10000000 <;> simp [a, b] <;> first | omega | decide

/-! ## Art. 41 n.º 2 — "elevar-se de metade nos seus limites mínimo e máximo" -/

/-- Source: DL 28/1984 [corpo] art. 41 n.º 2 (vigor 1900-01-01) "a pena poderá elevar-se de metade
nos seus limites mínimo e máximo." Applied to the effective limits. -/
def agg41 (f : Frame) : Frame :=
  ⟨f.mode, some (f.lo + f.lo / 2), f.pmax + f.pmax / 2, some (f.flo + f.flo / 2),
   some (f.fhi + f.fhi / 2)⟩

theorem agg41_frame : agg41 f41_1 = ⟨.cum, some 3, mo 18, some 75, some 540⟩ := by decide

/-- FINDING: for every frame whose fine has no stated maximum, art. 41 n.º 2 yields 540 days,
above the CP art. 47 n.º 1 "em regra" maximum of 360. -/
theorem agg41_exceeds_cp47 (f : Frame) (h : f.fmax = none) :
    (agg41 f).fhi = 540 ∧ cpFineMax < (agg41 f).fhi := by
  simp [agg41, fhi, h, cpFineMax]

theorem agg41_dominates (f : Frame) (hm : f.mode = .cum) :
    dom (agg41 f) f = true ∧ domSev (agg41 f) f = true := by
  cases f with
  | mk m a b c d =>
    simp at hm; subst hm
    simp [dom, domSev, agg41, pLo, pHi, fLo, fHi, sevLo, sevHi, lo, flo, fhi,
      hasPrison, hasFine]
    omega

/-- Componentwise monotonicity of the art. 41 n.º 2 operator (cumulative frames). -/
theorem agg41_mono (f g : Frame) (hf : f.mode = .cum) (hg : g.mode = .cum)
    (h1 : f.lo ≤ g.lo) (h2 : f.pmax ≤ g.pmax) (h3 : f.flo ≤ g.flo) (h4 : f.fhi ≤ g.fhi) :
    dom (agg41 g) (agg41 f) = true ∧ domSev (agg41 g) (agg41 f) = true := by
  cases f with
  | mk m a b c d =>
  cases g with
  | mk m' a' b' c' d' =>
    simp at hf hg; subst hf; subst hg
    simp [lo, flo, fhi] at h1 h2 h3 h4
    simp [dom, domSev, agg41, pLo, pHi, fLo, fHi, sevLo, sevHi, lo, flo, fhi, hasPrison, hasFine]
    omega

/-! ## Accessory penalties (arts. 10, 12–19) -/

/-- Source: DL 28/1984 [corpo] art. 17 n.º 1 (vigor 1900-01-01) "quando o agente tiver sido
condenado em pena de prisão superior a 6 meses." (concrete sentence `s`, half-months) -/
def closureAllowed (s : Nat) : Bool := decide (mo 6 < s)
/-- Source: DL 28/1984 [corpo] art. 13 n.º 1 a) (vigor 1900-01-01) "infracção punida com pena
superior a 6 meses de prisão" — abstract reading (frame maximum). -/
def biddingAbstract (f : Frame) : Bool := f.hasPrison && decide (mo 6 < f.pmax)
/-- Concrete reading of art. 13 n.º 1 a) (sentence actually imposed). -/
def biddingConcrete (s : Nat) : Bool := decide (mo 6 < s)
/-- Source: DL 28/1984 [corpo] art. 15 n.º 1 (vigor 1900-01-01) "punida com pena de prisão
superior a 3 meses" -/
def fairsAllowed (f : Frame) : Bool := f.hasPrison && decide (mo 3 < f.pmax)

/-- A prison sentence `s` within frame `f`. -/
def within (f : Frame) (s : Nat) : Prop := f.hasPrison = true ∧ f.lo ≤ s ∧ s ≤ f.pmax

/-- FINDING: closure (art. 17) is only possible if the frame maximum exceeds 6 months. -/
theorem closure_needs_long_frame (f : Frame) (s : Nat) (hw : within f s)
    (hc : closureAllowed s = true) : mo 6 < f.pmax := by
  obtain ⟨_, _, h2⟩ := hw
  simp [closureAllowed] at hc; omega

theorem art13_concrete_abstract (f : Frame) (s : Nat) (hw : within f s)
    (hc : biddingConcrete s = true) : biddingAbstract f = true := by
  obtain ⟨h0, _, h2⟩ := hw
  simp only [biddingConcrete, decide_eq_true_eq] at hc
  simp only [biddingAbstract, h0, Bool.true_and, decide_eq_true_eq]
  omega

/-- Combining `closure_needs_long_frame` with the frame list: for every catalogue frame on which
13 a) (abstract) fails, no prison sentence within that frame permits closure under art. 17.
(Modelling: a single offence; a joint sentence for concurrent offences (CP 77) or a sentence
outside the frame are not covered.) -/
theorem closure_impossible_concrete (f : Frame) (hb : biddingAbstract f = false) (s : Nat)
    (hw : within f s) : closureAllowed s = false := by
  obtain ⟨h0, _, h2⟩ := hw
  simp only [biddingAbstract, h0, Bool.true_and, decide_eq_false_iff_not] at hb
  simp only [closureAllowed, decide_eq_false_iff_not]
  omega

/-- FINDING: the frames for which arts. 17 and 13 a) can never apply (for art. 17 via
`closure_impossible_concrete`). -/
theorem closure_impossible :
    (catalogue.filter (fun p => !biddingAbstract p.2)).map (·.1) =
      ["23.2", "24.2b", "24.2c", "25.1b", "25.2a", "25.2b", "29.1", "31.2", "34.4"] := by decide

theorem fairs_impossible_25_2b :
    (catalogue.filter (fun p => !fairsAllowed p.2)).map (·.1) = ["25.2b", "34.4"] := by decide

/-- Durations of accessory penalties (min, max) in days, months = 30 days. Sources:
DL 28/1984 [corpo] art. 10 n.º 1 "entre 6 meses e 2 anos"; art. 12 n.º 2 "mínimo de 2 meses e um
máximo de 2 anos"; art. 13 n.º 2 "entre 1 e 5 anos"; art. 14 n.º 2 "entre 1 e 5 anos"; art. 15
n.º 1 "mínimo de 2 meses e máximo de 2 anos"; art. 16 n.º 2 "de 1 a 5 anos"; art. 17 n.º 1 "mínimo
de 1 mês e máximo de 1 ano"; art. 56 n.º 2 "mínima de 10 dias e a máxima de 1 ano" (all vigor
1900-01-01). -/
def accessory : List (String × Nat × Nat) :=
  [("10", 180, 720), ("12", 60, 720), ("13", 360, 1800), ("14", 360, 1800), ("15", 60, 720),
   ("16", 360, 1800), ("17", 30, 360), ("56", 10, 360)]

/-- Source: DL 9/2021 [decreto] art. 167 (RJCE art. 28 n.º 2, vigor 2021-01-29) "têm a duração
máxima de dois anos". -/
def rjceAccessoryMax : Nat := 720

theorem accessory_consistent : accessory.all (fun p => decide (p.2.1 ≤ p.2.2)) = true := by decide

/-- Art. 56 n.º 2 (special) caps contra-ordenação accessories at half the RJCE 28 n.º 2 maximum. -/
theorem art56_vs_rjce : (accessory.lookup "56").map (·.2) = some (rjceAccessoryMax / 2) := by decide

/-- Source: DL 28/1984 [corpo] art. 19 n.º 1 (vigor 1900-01-01) "afixação de edital, por período
não inferior a 30 dias". -/
def publicationOk (days : Nat) : Bool := decide (30 ≤ days)

/-! ## Art. 5, 6 — no substitution under aggravating circumstances -/

/-- Source: DL 28/1984 [corpo] art. 6 e) (vigor 1900-01-01) "tributação pelo grupo A da
contribuição industrial, existência ao seu serviço de mais de 400 trabalhadores, ou 600 se o
trabalho for por turnos, e posição dominante" — headcount index. -/
def headcountIndex (workers : Nat) (shifts : Bool) : Bool :=
  if shifts then decide (600 < workers) else decide (400 < workers)

/-- Reading 1: "algum dos seguintes índices" — any of the three indices. -/
def powerR1 (grupoA : Bool) (workers : Nat) (shifts dominant : Bool) : Bool :=
  grupoA || headcountIndex workers shifts || dominant
/-- Reading 2: "… e posição dominante" conjunctive — (grupo A ∨ headcount) ∧ dominant. -/
def powerR2 (grupoA : Bool) (workers : Nat) (shifts dominant : Bool) : Bool :=
  (grupoA || headcountIndex workers shifts) && dominant

theorem powerR2_imp_R1 (a : Bool) (n : Nat) (s d : Bool) (h : powerR2 a n s d = true) :
    powerR1 a n s d = true := by
  cases a <;> cases d <;> simp_all [powerR1, powerR2]

/-- FINDING: the readings differ (a non-dominant firm with 401 workers). -/
theorem power_readings_differ : powerR1 false 401 false false ≠ powerR2 false 401 false false := by
  decide

/-- FINDING: the headcount index is not monotone across the shift flag. -/
theorem power_shift_nonmono : headcountIndex 401 false = true ∧ headcountIndex 500 true = false := by
  decide

/-- Source: DL 9/2021 [decreto] art. 167 (RJCE art. 19 n.º 1 d), vigor 2021-01-29) "«Grande
empresa», quando empreguem 250 ou mais trabalhadores." -/
def grandeEmpresa (workers : Nat) : Bool := decide (250 ≤ workers)

theorem power_implies_large (n : Nat) (s : Bool) (h : headcountIndex n s = true) :
    grandeEmpresa n = true := by
  cases s <;> simp [headcountIndex, grandeEmpresa] at * <;> omega

/-- Source: DL 48/1995 [corpo] art. 45 n.º 1 (vigor 2017-11-21) "A pena de prisão aplicada em
medida não superior a um ano é substituída por pena de multa"; DL 28/1984 [corpo] art. 5
(vigor 1900-01-01) "Não é admissível a substituição de prisão por multa quando a infracção for
praticada concorrendo alguma das circunstâncias previstas no artigo seguinte." -/
def substitutable (s : Nat) (anyArt6 : Bool) : Bool := decide (s ≤ mo 12) && !anyArt6

theorem art5_blocks (s : Nat) : substitutable s true = false := by simp [substitutable]

/-- For 36 n.º 2 (min 2 years) substitution is never available (see `subst_6_month_frames` for
28 n.º 1, 30 n.º 1, 35 n.º 1). -/
theorem subst_36_2_never (s : Nat) (b : Bool) (hw : within f36_2 s) : substitutable s b = false := by
  simp [within, f36_2, lo, mo, substitutable, hasPrison] at *; omega

/-- For 28 n.º 1, 30 n.º 1, 35 n.º 1 (min 6 months) the 6-month sentence lies in the frame and is
substitutable exactly when no art. 6 circumstance concurs. -/
theorem subst_6_month_frames (b : Bool) :
    within f28_1 (mo 6) ∧ within f30_1 (mo 6) ∧ within f35_1 (mo 6) ∧
    substitutable (mo 6) b = !b := by
  refine ⟨⟨rfl, by decide, by decide⟩, ⟨rfl, by decide, by decide⟩, ⟨rfl, by decide, by decide⟩, ?_⟩
  cases b <;> decide

/-! ## Exemptions and justifications -/

/-- Source: DL 28/1984 [corpo] art. 28 n.ºs 2 and 4 (vigor 1900-01-01): refusal to sell is
justified (n.º 2 a)–c)) or not an infraction (n.º 4 a)–d)). -/
structure Refusal where
  scarcity : Bool          -- n.º 1 "notória escassez ou com prejuízo do abastecimento regular"
  n2 : Bool                -- any of n.º 2 a)–c)
  n4 : Bool                -- any of n.º 4 a)–d)
  deriving DecidableEq, Repr

/-- Source: DL 28/1984 [corpo] art. 28 n.º 1 b) (vigor 1900-01-01) -/
def refusalPunishable (r : Refusal) : Bool := r.scarcity && !r.n2 && !r.n4

theorem refusal_needs_scarcity (r : Refusal) (h : refusalPunishable r = true) : r.scarcity = true := by
  simp [refusalPunishable] at h; exact h.1.1

/-- Source: DL 28/1984 [corpo] art. 36 n.º 7 (vigor 1900-01-01) and art. 38 n.º 4 (vigor
1900-01-01): exemption if the agent spontaneously prevented the grant, or (if it was not granted
without his concourse) seriously tried to. -/
def exempt3638 (prevented notThanksToHim triedSeriously : Bool) : Bool :=
  prevented || (notThanksToHim && triedSeriously)

/-- Source: DL 28/1984 [corpo] art. 21 a)–b) (vigor 1900-01-01): subsidy = no market
counter-performance (or interest-free / subsidised repayable) *and* aimed at development. -/
def isSubsidy (noCounterOrSoft developmentAim : Bool) : Bool := noCounterOrSoft && developmentAim

/-- Source: DL 28/1984 [corpo] art. 36 n.º 5 (vigor 1900-01-01): particularly serious cases
a) high value or false documents, b) abuse of functions, c) help from abusive official. -/
def particularlySerious (u v : Nat) (falseDocs abuse officialHelp : Bool) : Bool :=
  consEl u v || falseDocs || abuse || officialHelp

/-- The full art. 36 frame selection is monotone in the value for any fixed circumstances. -/
theorem art36_full_mono (u v w : Nat) (a b c : Bool) (h : v ≤ w) :
    domSev (if particularlySerious u w a b c then f36_2 else f36_1)
           (if particularlySerious u v a b c then f36_2 else f36_1) = true := by
  have key : particularlySerious u v a b c = true → particularlySerious u w a b c = true := by
    intro hv
    simp only [particularlySerious, Bool.or_eq_true] at hv ⊢
    rcases hv with ((hv | hv) | hv) | hv
    · exact Or.inl (Or.inl (Or.inl (consEl_mono u v w h hv)))
    · exact Or.inl (Or.inl (Or.inr hv))
    · exact Or.inl (Or.inr hv)
    · exact Or.inr hv
  by_cases hv : particularlySerious u v a b c = true
  · simp [hv, key hv]; decide
  · by_cases hw : particularlySerious u w a b c = true
    · simp [hv, hw]; decide
    · simp [hv, hw]; decide

/-! ## Legal persons -/

/-- Reading R1 of art. 7 n.º 1 b): the legal person gets the fine days stated in the frame. -/
def lpR1 (f : Frame) : Option (Nat × Nat) := if f.hasFine then some (f.flo, f.fhi) else none

/-- Source: DL 48/1995 [corpo] art. 90-B n.ºs 1–3 (vigor 2022-03-21) "Um mês de prisão
corresponde … a 10 dias de multa"; "Sempre que a pena aplicável às pessoas singulares estiver
determinada exclusiva ou alternativamente em multa, são aplicáveis … os mesmos dias de multa."
Reading R2 (half-month = 5 days). -/
def lpR2 (f : Frame) : Nat × Nat :=
  match f.mode with
  | .alt | .fine => (f.flo, f.fhi)
  | .cum | .prison => (5 * f.lo, 5 * f.pmax)

/-- FINDING: under R1 the particularly-serious subsidy fraud and the >100 000 € EU misuse give a
legal person no fine at all, while their lighter base frames do. -/
theorem lp_R1_incoherent :
    lpR1 f36_2 = none ∧ lpR1 f36_1 = some (50, 150) ∧
    lpR1 f37A_1 = none ∧ lpR1 f37A_2 = some (10, 240) := by decide

theorem lp_R2_values :
    lpR2 f36_1 = (120, 600) ∧ lpR2 f36_2 = (240, 960) ∧
    lpR2 f37A_2 = (10, 240) ∧ lpR2 f37A_1 = (10, 600) := by decide

/-- FINDING: under R2 the qualified 37 n.º 3 *lowers* the legal-person minimum (60 vs 100 days). -/
theorem lp_R2_37_inversion : (lpR2 f37_3).1 < (lpR2 f37_1).1 ∧ lpR2 f37_3 = (60, 720) := by decide

/-- R2 is monotone within prison/cumulative frames. -/
theorem lp_R2_mono (f g : Frame) (hf : f.mode = .cum ∨ f.mode = .prison)
    (hg : g.mode = .cum ∨ g.mode = .prison) (hl : f.lo ≤ g.lo) (hp : f.pmax ≤ g.pmax) :
    (lpR2 f).1 ≤ (lpR2 g).1 ∧ (lpR2 f).2 ≤ (lpR2 g).2 := by
  cases f with
  | mk m a b c d =>
  cases g with
  | mk m' a' b' c' d' =>
    simp at hf hg hl hp
    rcases hf with rfl | rfl <;> rcases hg with rfl | rfl <;> simp [lpR2] <;> omega

/-- Source: DL 28/1984 [corpo] art. 7 n.º 4 (vigor 1984-03-31) "Cada dia de multa corresponde a uma
quantia entre 1000$00 e 100000$00" (escudos). -/
def art7DayMinEsc : Nat := 1000
def art7DayMaxEsc : Nat := 100000

/-- Exact euro-cent value of `e` escudos is `e·100000/200482` (rate 200,482, Reg. (CE) 2866/98, not
in the DB). `escLt e c` : `e` escudos are strictly less than `c` cents. -/
def escLt (e c : Nat) : Prop := e * 100000 < c * 200482
instance (e c : Nat) : Decidable (escLt e c) := inferInstanceAs (Decidable (_ < _))

/-- Nearest-cent conversion. -/
def escToCents (e : Nat) : Nat := (e * 100000 + 100241) / 200482

theorem escToCents_mono (a b : Nat) (h : a ≤ b) : escToCents a ≤ escToCents b := by
  unfold escToCents; exact Nat.div_le_div_right (by omega)

theorem esc_values :
    escToCents 1000 = 499 ∧ escToCents 100000 = 49880 ∧ escToCents 5000 = 2494 ∧
    escToCents 300000 = 149639 ∧ escToCents 500000 = 249399 := by decide

/-- FINDING: the art. 7 n.º 4 legal-person day minimum (exactly 4,9879… €) is below the CP 47 n.º 2
*natural*-person minimum of 5 €. -/
theorem art7_min_below_natural : escLt art7DayMinEsc cpDailyMin := by decide

/-- Source: DL 48/1995 [corpo] art. 90-B n.º 5 (vigor 2022-03-21) "Cada dia de multa corresponde a
uma quantia entre (euro) 100 e (euro) 10 000" (cents). -/
def cp90BDailyMin : Nat := 10000
def cp90BDailyMax : Nat := 1000000

/-- FINDING: the art. 7 n.º 4 maximum is below 1/20 of CP 90-B's maximum and the minimum below
1/20 of CP 90-B's minimum. -/
theorem art7_vs_90B : escLt (20 * art7DayMaxEsc) cp90BDailyMax ∧ escLt (20 * art7DayMinEsc) cp90BDailyMin := by
  decide

/-- Source: Lei 15/2001 [anexo] art. 104 n.º 1 (vigor 2012-01-01) "prisão de um a cinco anos para as
pessoas singulares e multa de 240 a 1200 dias para as pessoas colectivas"; n.º 3 "prisão de 2 a 8
anos … multa de 480 a 1920 dias". (prison months, legal-person days) -/
def rgit104 : List ((Nat × Nat) × (Nat × Nat)) := [((12, 60), (240, 1200)), ((24, 96), (480, 1920))]

/-- FINDING: RGIT 104 uses exactly 20 fine days per month of prison (twice CP 90-B n.º 2). -/
theorem rgit104_20_per_month :
    rgit104.all (fun p => p.2.1 = 20 * p.1.1 && p.2.2 = 20 * p.1.2) = true := by decide

/-- Source: Lei 15/2001 [anexo] art. 15 n.º 1 (vigor 1900-01-01) "entre (euro) 5 e (euro) 5000,
tratando-se de pessoas colectivas" (cents). -/
def rgitLpDailyMin : Nat := 500
def rgitLpDailyMax : Nat := 500000

/-- FINDING: for a legal person and any prison limit of `m` months, the CP route (10 days/month ×
10 000 €) and the RGIT route (20 days/month × 5 000 €) give equal maximum amounts. -/
theorem cp_rgit_lp_max_equal (m : Nat) :
    (10 * m) * cp90BDailyMax = (20 * m) * rgitLpDailyMax := by
  unfold cp90BDailyMax rgitLpDailyMax; omega

/-- … and the CP minimum amount is exactly 10× the RGIT minimum. -/
theorem cp_rgit_lp_min_ratio (m : Nat) :
    (10 * m) * cp90BDailyMin = 10 * ((20 * m) * rgitLpDailyMin) := by
  unfold cp90BDailyMin rgitLpDailyMin; omega

/-! ## Comparison with CP burla and RGIT fraude -/

/-- Source: DL 48/1995 [corpo] art. 217 n.º 1 (vigor 2007-09-15) "pena de prisão até 3 anos ou com
pena de multa." -/
def burla217 : Frame := ⟨.alt, none, mo 36, none, none⟩
/-- Source: DL 48/1995 [corpo] art. 218 n.º 1 (vigor 2007-09-15) "prisão até 5 anos ou com pena de
multa até 600 dias." -/
def burla218_1 : Frame := ⟨.alt, none, mo 60, none, some 600⟩
/-- Source: DL 48/1995 [corpo] art. 218 n.º 2 (vigor 2007-09-15) "prisão de dois a oito anos" -/
def burla218_2 : Frame := ⟨.prison, some (mo 24), mo 96, none, none⟩
/-- Source: Lei 15/2001 [anexo] art. 103 n.º 1 (vigor 2006-01-01) "prisão até três anos ou multa até
360 dias" -/
def rgit103 : Frame := ⟨.alt, none, mo 36, none, some 360⟩
/-- Source: Lei 15/2001 [anexo] art. 104 n.º 1 (vigor 2012-01-01) "prisão de um a cinco anos" -/
def rgit104_1 : Frame := ⟨.prison, some (mo 12), mo 60, none, none⟩
/-- Source: Lei 15/2001 [anexo] art. 104 n.º 3 (vigor 2012-01-01) "prisão de 2 a 8 anos" -/
def rgit104_3 : Frame := ⟨.prison, some (mo 24), mo 96, none, none⟩

theorem cp36_2_eq_218_2 : f36_2 = burla218_2 := by decide
theorem rgit104_3_eq_36_2 : rgit104_3 = f36_2 := by decide

/-- FINDING: subsidy fraud 36 n.º 1 is not componentwise above burla 217 (fine cap 150 < 360) but
is after CP 49 conversion; same for credit fraud 38 n.º 1 vs 217 and 38 n.º 2 vs 218 n.º 1. -/
theorem fraud_vs_burla :
    dom f36_1 burla217 = false ∧ domSev f36_1 burla217 = true ∧
    dom f36_1 rgit104_1 = true := by decide

theorem credit_vs_burla :
    dom f38_1 burla217 = false ∧ domSev f38_1 burla217 = true ∧
    dom f38_2 burla218_1 = false ∧ domSev f38_2 burla218_1 = true := by decide

/-- Source: Lei 15/2001 [anexo] art. 103 n.º 2 (vigor 2006-01-01) "não são puníveis se a vantagem
patrimonial ilegítima for inferior a (euro) 15000." 37-A criminalises from 10 000 €. -/
theorem thresholds_37A_vs_rgit (v : Nat) (h1 : 1000000 ≤ v) (h2 : v < 1500000) :
    tier v = .crime37A_2 := by
  unfold tier
  have a : ¬ v < 1000000 := by omega
  have b : v ≤ 10000000 := by omega
  simp [a, b]

/-! ## Contra-ordenações (arts. 53–72-A with the RJCE) -/

inductive Cls | leve | grave | muitoGrave
  deriving DecidableEq, Repr
inductive Size | singular | micro | pequena | media | grande
  deriving DecidableEq, Repr

/-- Source: DL 9/2021 [decreto] art. 167 (RJCE art. 18 a)–c), vigor 2021-01-29) "Montante das
coimas" (cents). -/
def rjce : Cls → Size → Nat × Nat
  | .leve, .singular => (15000, 50000)
  | .leve, .micro => (25000, 150000)
  | .leve, .pequena => (60000, 400000)
  | .leve, .media => (125000, 800000)
  | .leve, .grande => (150000, 1200000)
  | .grave, .singular => (65000, 150000)
  | .grave, .micro => (170000, 300000)
  | .grave, .pequena => (400000, 800000)
  | .grave, .media => (800000, 1600000)
  | .grave, .grande => (1200000, 2400000)
  | .muitoGrave, .singular => (200000, 750000)
  | .muitoGrave, .micro => (300000, 1150000)
  | .muitoGrave, .pequena => (800000, 3000000)
  | .muitoGrave, .media => (1600000, 6000000)
  | .muitoGrave, .grande => (2400000, 9000000)

def allCls : List Cls := [.leve, .grave, .muitoGrave]
def allSize : List Size := [.singular, .micro, .pequena, .media, .grande]

/-- Classification of the DL 28/84 contra-ordenações after DL 9/2021, with explicit negligence /
attempt clauses. Source: DL 28/1984 [corpo] arts. 57–61, 63–71 (vigor 2021-07-28). -/
structure CO where
  art : String
  cls : Cls
  negExplicit : Bool
  attExplicit : Bool
  deriving DecidableEq, Repr

def cos : List CO :=
  [⟨"57", .leve, true, false⟩, ⟨"58", .grave, true, true⟩, ⟨"59", .muitoGrave, false, false⟩,
   ⟨"60", .grave, true, true⟩, ⟨"61", .grave, true, false⟩, ⟨"63", .grave, true, false⟩,
   ⟨"64", .grave, true, false⟩, ⟨"65", .grave, true, false⟩, ⟨"66", .grave, true, false⟩,
   ⟨"67", .grave, true, true⟩, ⟨"68", .grave, true, true⟩, ⟨"69", .grave, false, false⟩,
   ⟨"70", .muitoGrave, true, false⟩, ⟨"71", .grave, false, false⟩]

/-- Source: DL 9/2021 [decreto] art. 167 (RJCE art. 13 n.º 3, vigor 2021-01-29) "A tentativa é
punível nas contraordenações económicas graves e muito graves". -/
def rjceAttempt (c : Cls) : Bool := c != .leve

/-- FINDING: every explicit attempt clause is implied by RJCE 13 n.º 3, and every article without
one but graded grave/muito grave (59, 61, 63–66, 69–71) has punishable attempt anyway; 57 (leve)
has none. -/
theorem attempt_clauses_redundant :
    cos.all (fun c => !c.attExplicit || rjceAttempt c.cls) = true ∧
    (cos.filter (fun c => !c.attExplicit && rjceAttempt c.cls)).map (·.art) =
      ["59", "61", "63", "64", "65", "66", "69", "70", "71"] ∧
    (cos.filter (fun c => !rjceAttempt c.cls)).map (·.art) = ["57"] := by decide

/-- Halving operations: DL 28/1984 [corpo] art. 53 (vigor 1900-01-01) "os limites mínimo e máximo …
serão reduzidos a metade" (attempt); RJCE arts. 8 n.º 2 (negligence), 13 n.º 3 (attempt), 23 n.º 4
(special attenuation). `k` = number of halvings. -/
def halve (k x : Nat) : Nat := x / 2 ^ k

/-- Source: DL 28/1984 [corpo] art. 54 n.º 1 (vigor 1900-01-01) "coimas com o montante mínimo de
5000$00" (escudos). -/
def art54MinEsc : Nat := 5000

/-- Number of halvings reachable: negligence (1), attempt counted twice (art. 53 *and* RJCE 13 n.º 3,
worst case) only for grave/muito grave, special attenuation (1). -/
def maxHalvings (c : Cls) (neg att atten : Bool) : Nat :=
  (if neg then 1 else 0) + (if att && rjceAttempt c then 2 else 0) + (if atten then 1 else 0)

/-- FINDING: art. 54 n.º 1's minimum (24,94 €) never binds: every reachable RJCE minimum, after
every combination of halvings, is above it. -/
theorem art54_1_never_binding :
    allCls.all (fun c => allSize.all (fun s =>
      [false, true].all (fun n => [false, true].all (fun a => [false, true].all (fun t =>
        decide (escToCents art54MinEsc < halve (maxHalvings c n a t) (rjce c s).1)))))) = true := by
  decide

/-- Source: DL 28/1984 [corpo] art. 54 n.º 2 (vigor 1900-01-01) "podem elevar-se até ao triplo do
máximo … em caso de dolo, e até ao dobro, em caso de negligência". -/
def art54_2 (negligent : Bool) (maxC : Nat) : Nat := if negligent then 2 * maxC else 3 * maxC

/-- FINDING: combined with RJCE 8 n.º 2 (negligence halves the limits) art. 54 n.º 2 returns the
negligent legal person exactly to the intentional unaggravated maximum. -/
theorem art54_2_cancels_negligence (m : Nat) : art54_2 true (halve 1 (2 * m)) = 2 * m := by
  simp [art54_2, halve]

theorem rjce_max_even : allCls.all (fun c => allSize.all (fun s => (rjce c s).2 % 2 == 0)) = true := by
  decide

/-- `art54_2_cancels_negligence` instantiated on the actual RJCE maxima (every class and size). -/
theorem art54_2_cancels_negligence_rjce :
    allCls.all (fun c => allSize.all (fun s =>
      art54_2 true (halve 1 (rjce c s).2) == (rjce c s).2)) = true := by
  decide

/-- Source: DL 28/1984 [corpo] art. 58 n.º 1 (vigor 2021-07-28) "… será punido com coima até
500000$00." and art. 60 n.º 1 (vigor 2021-07-28) "… será punido com coima até 300000$00." —
leftovers of the pre-2021 wording (DL 9/2021 art. 16 rewrote n.º 1 keeping only "a) [...] … d)
[...]"). Since the amending text replaces the whole n.º 1 and does not reproduce the closing
clause, the cap is most plausibly an artefact of the DRE consolidation, not law in force; reading B
(the stale cap is binding on top of RJCE grave) is a hypothetical reading of the consolidated text. -/
def staleCap58 : Nat := escToCents 500000
def staleCap60 : Nat := escToCents 300000

/-- Frame under reading B: `[lo, min hi cap]`; empty iff `lo > cap`. -/
def capped (cap : Nat) (fr : Nat × Nat) : Option (Nat × Nat) :=
  if fr.1 ≤ min fr.2 cap then some (fr.1, min fr.2 cap) else none

/-- FINDING: reading B empties the art. 58 frame for small, medium and large companies. -/
theorem stale_cap_58_incoherent :
    allSize.filter (fun s => (capped staleCap58 (rjce .grave s)).isNone) = [.pequena, .media, .grande] := by
  decide

/-- FINDING: reading B empties the art. 60 frame for every legal person and trims 3,61 € off the
natural-person maximum. -/
theorem stale_cap_60_incoherent :
    allSize.filter (fun s => (capped staleCap60 (rjce .grave s)).isNone) =
      [.micro, .pequena, .media, .grande] ∧
    capped staleCap60 (rjce .grave .singular) = some (65000, 149639) := by decide

/-- The RJCE-only reading is non-empty for every class and size. -/
theorem rjce_reading_coherent :
    allCls.all (fun c => allSize.all (fun s => decide ((rjce c s).1 ≤ (rjce c s).2))) = true := by
  decide

/-- RJCE classes are ordered for every size (leve ≤ grave ≤ muito grave on both limits). -/
theorem rjce_class_order :
    allSize.all (fun s => decide ((rjce .leve s).1 ≤ (rjce .grave s).1 ∧ (rjce .leve s).2 ≤ (rjce .grave s).2 ∧
      (rjce .grave s).1 ≤ (rjce .muitoGrave s).1 ∧ (rjce .grave s).2 ≤ (rjce .muitoGrave s).2)) = true := by
  decide

/-- 72-A's coima (5 000–20 000 €) compared with RJCE: it starts above the muito grave frame of a
natural person's minimum and its maximum is below the muito grave large-company maximum. -/
theorem coima72A_vs_rjce :
    (rjce .muitoGrave .singular).1 < coima72A_lo ∧ coima72A_hi < (rjce .muitoGrave .grande).2 := by
  decide

end Law.Penal.Antieconomicas
