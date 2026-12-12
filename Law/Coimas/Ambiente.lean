import Law.Common

/-!
# Lei-quadro das contraordenações ambientais e do ordenamento do território (Lei 50/2006)

## What is formalized (all text read from `data/dre.sqlite3`; `Lei 50/2006 [corpo]`, consolidated)
* art. 21 (three classes), art. 22 n.ºs 1–4 (vigor 2015-10-27): the 3 × 2 × 2 table of frames, with
  the printed "(euro) 3 6000" of n.º 2 b) read as 36 000 € (the only coherent reading, proved in
  `Law/Coimas/Frames.lean`, `amb_reading_36000`; not re-proved here).
* the superseded table of the 2009 republication (`Lei 89/2009 [anexo]` art. 22, vigor 2009-08-31),
  for the comparison of the 2015 reform (lex mitior, RGCO art. 3 n.º 2 — not re-stated).
* art. 23 (doubling of the muito grave frame for dangerous substances), art. 23-A n.º 1 / art. 23-B
  (special attenuation: limits halved), art. 26 n.ºs 1, 3, 4 (reincidência: +⅓ on both limits) and the
  2009 text of art. 26 n.ºs 1–2 (`Lei 89/2009 [anexo]`).
* art. 25 n.ºs 1–2 (orders of the authority: leve, grave after notification).
* art. 27 n.ºs 1–3 (concurso), art. 40 n.ºs 1–3 (prescription), art. 68 (cadastro cancellation),
  art. 47-A n.º 1 (advertência), art. 43 n.ºs 4 and 10 (presumed notification dates), art. 49 n.º 2
  (witnesses), art. 49-A n.ºs 1, 4 (reduction; with the 2009 wording of n.º 1), art. 54 n.ºs 1, 3
  (voluntary payment), art. 54-A n.º 1 (instalments, 48 months), art. 73 n.º 1 (destination of coimas)
  and the text the DB shows under art. 72.
* RGCO re-stated locally (`DL 433/1982 [corpo]`): art. 17 n.ºs 1–4 (vigor 2002-01-01), art. 18
  n.º 3 and art. 19 (vigor 1995-10-01), art. 27 (vigor 2001-12-29), art. 29 n.º 1 (vigor 1995-10-01),
  art. 50-A n.º 1 (vigor 1995-10-01), art. 88 n.º 5 (vigor 1995-10-01).

Units: money in integer cents (ℕ).  Effective frames after arts. 23 / 26 / 23-B are kept in
**sixths of a cent** (`×6`) so that doubling, "+ um terço" and "metade" are exact.  Time in months
(prescription, cadastro) or in day numbers (`Law.Date.toDays`) for notifications.

## FINDINGS
* `eff_mono_grav`, `eff_mono_who`, `eff_mono_cul`: with any combination of art. 23 (dangerous
  substances), art. 26 (reincidência) and art. 23-B (special attenuation), the effective frame is
  monotone (both limits) in the class, in the person type (singular ≤ coletiva) and in culpa
  (negligência ≤ dolo).
* `sing_dolo_exact_double`, `col_dolo_more_than_double`: for natural persons the dolo frame is
  *exactly* twice the negligence frame in every class (both limits); for legal persons the dolo
  minimum is strictly more than twice the negligence minimum in every class, and the maximum is
  exactly double only for leves (grave: 3×, muito grave: ≈34,7×). `negDolo_gap_only_mg_col`: the
  negligence and dolo frames overlap in every row except muito grave / coletiva (no negligent
  coima above 144 000 €, no doloso coima below 240 000 €).
* `art23_23B_cancel`: art. 23's doubling and art. 23-B's halving cancel exactly, whatever the
  reincidência status.
* `recid_closes_gap`: Frames.lean found that no muito-grave/grave class frame covers (216 000 €,
  240 000 €) for legal persons with dolo; an art. 26 reincidência elevation of the grave frame
  (max 288 000 €) closes that gap.
* `concurso_readingE_coherent`, `concurso_readingT_incoherent`: in art. 27 n.º 2 "o limite máximo
  mais elevado" must be the *modified* maximum (after arts. 23 / 26): with the art. 22 table maximum
  the floor of n.º 3 exceeds the ceiling of n.º 2 for two muito-grave/coletiva/doloso offences with
  dangerous substances by a reincidente (13 333 333,33 € > 10 000 000 €). `concurso_readingT_binds_two`:
  under the table reading the "dobro" cap binds already for two reincidência offences; under the
  modified reading it never binds for two (`concurso_two_never_binds`).
* `sing_all_exceed_rgco`, `col_exceed_rgco_iff`: every natural-person frame maximum exceeds the RGCO
  art. 17 default (n.º 1 / n.º 3 by culpa), while for legal persons the *leve* maxima (18 000 € /
  36 000 €) are *below* the RGCO defaults (22 445,91 € / 44 891,81 €) and grave/muito grave exceed them.
* `presc_proc_ge_rgco`: the art. 40 procedure period is never shorter than RGCO art. 27 (maximum
  reading), for every cell and every art. 23/26/23-B modification; `presc_proc_strict`: for the
  *unmodified* art. 22 frames, strictly longer exactly for leve/singular/negligência and the two
  grave/singular rows (with modifications the set changes, e.g. a reincidente's grave/singular/doloso
  maximum of 53 333,33 € already gives 5 years under RGCO art. 27 a)).
  `presc_coima_leve_shorter_iff`: for a *leve* offence the coima prescription of art. 40 n.º 3 b)
  (2 years) is *shorter* than RGCO art. 29 (3 years) exactly when the coima exceeds 3 740,98 € — e.g.
  every coima of the leve/coletiva/doloso frame (`presc_leve_col_dolo_shorter`); for grave / muito
  grave it is never shorter (`presc_coima_grave_ge`).
* `reform2015_max_up`, `reform2015_mixed_iff`: the 2015 reform raised every maximum, but lowered the
  minimum in exactly six cells (leve/col/neg, grave/sing/dolo, grave/col/neg, muito grave
  sing/neg, sing/dolo, col/neg): in those six neither version is uniformly milder, so the RGCO "regime
  concretamente mais favorável" must be decided per case; in the other six the 2015 frame is harsher
  or equal at both ends. `gaps2009_all`: the 2009 table had a gap between every pair of consecutive
  classes in every row (8 of 8), the 2015 one in only one (Frames.lean `amb_gaps`).
* `recid_2009_vs_2015`: the 2015 rewrite of art. 26 is neither wider nor narrower than the 2009 one:
  it newly covers exactly "grave negligente after grave negligente", and drops every case in which
  the new or the earlier offence is leve (e.g. leve after muito grave).
* `recid_readings_differ_iff`, `recid_within_cadastro`: art. 26 n.º 3 "o prazo de prescrição da
  primeira" can mean the procedure period (5 y) or the coima period (3 y); they differ exactly for
  gaps in [36, 60) months, and under either reading every earlier conviction that still counts is
  still in the cadastro (art. 68: 5 years) *on the date of the second infraction*.  This does not
  extend to the date of the decision on the second infraction: `recid_cadastro_may_lapse` gives a
  case where the conviction still counts for reincidência but the record has already been cancelled
  when the second case is decided.
* `advert_cadastro_exact`: the advertência conditions of art. 47-A n.º 1 b)–c) (5 years / more than
  3 years) can be decided exactly from the cadastro as filtered by art. 68 (5 / 3 years): eligibility
  computed on the retained records equals eligibility on the full history.
* `red49A_B_never_better_2009`, `red49A_A_extends_2009`: art. 49-A n.º 1 ("redução … até 25 % do
  montante mínimo") — under the reading "reduced *by* up to 25 %" every 2015 payment is ≥ the 2009
  one ("reduzida em 25 %", i.e. 75 % of the minimum), so the reform would be purely pejorative;
  only the reading "reduced *to* as little as 25 %" contains the 2009 outcome.
  `red49A_le_vol54`, `red49A_lt_vol54_dolo`: whenever both apply (leve, grave), any art. 49-A payment
  is ≤ the art. 54 voluntary payment, strictly less for doloso offences.  This rests on the modelling
  choice that the art. 49-A reduction is taken from the negligence minimum (n.º 4), i.e. `p ≤ m` is
  part of `red49A`; given that, the result is just "negligence minimum ≤ cell minimum".  On amount
  alone, art. 54 is thus only better for muito grave negligente offences (and reincidentes, who are
  excluded from art. 49-A by n.º 3 b)); art. 49-A must however be requested within 15 working days
  and its amount is fixed by the authority (n.º 5), whereas art. 54 is available until the decision.
* `rgco50A_only_leve_col_neg`: RGCO art. 50-A would allow voluntary payment in only 1 of the 12 cells
  (leve/coletiva/negligência); art. 54 allows it in 10 (`vol54_cells`).
* `inst54A_grave_sing_neg_min_excluded`, `inst54A_mg_sing_all`: art. 54-A a) ("superior a 2 000 €")
  excludes exactly the minimum grave/singular/negligente coima (2 000 €) while admitting every other
  coima of that frame and every muito grave singular coima (`inst54A_leve_col_neg_none`: no
  leve/coletiva/negligente coima reaches the 20 000 € of b)); the horizon is monotone in the coima.
  (The first is essentially the coincidence threshold = frame minimum, read off the definitions.)
* `notif_reg_bounds`: the presumed date of art. 43 n.º 10 (registered letter) is 3–5 days after
  registration, always a weekday (holidays ignored), and never later than the 5-day presumption of
  n.º 4 for simple letters counted from the same day; equal iff the 3rd day is a Saturday.
* `witness_cap_idle`: the 7-witness total of art. 49 n.º 2 can only bind when there are ≥ 4 facts.
* `split73_rounding`: art. 73 does not say how to round; truncating each share loses at most 3 cents
  per coima, and 3 cents are actually lost (e.g. 0,19 €).

## Data note (not a theorem)
The DB's consolidated `Lei 50/2006 [corpo]` art. 72 has the epigraph "Actualização das coimas" but
the text of the *2009* destination rule (50/25/15/10 %), which conflicts with art. 73 (45/30/15/10 %).
Per the Lei 114/2015 republication art. 72 is "(Revogado)" (Lei 89/2009 art. 4 revoked it; its 2009
republication renumbered the destination rule as 72).  We formalize art. 73 and keep the art. 72 text
only as the historical 2009 split (`split72_2009`).

## Left out
* Graduation criteria (art. 20), suspension (art. 20-A), accessory sanctions (arts. 29–38),
  cautelares (art. 41), procedure (arts. 45–53, 55), costs (arts. 57–58), competence (arts. 40-C,
  40-D, 71, 71-A), cadastro access (arts. 63–67): qualitative.
* Interruption/suspension of prescription (RGCO arts. 27-A, 28, 30, 30-A); holidays in art. 43 n.º 10.
* Rounding of the ⅓ elevation and of the halving to cents (the law is silent; we keep sixth-cents).
-/

namespace Law.Coimas.Ambiente

/-! ## Classes, persons, culpa -/

/-- Source: Lei 50/2006 [corpo] art. 21 (vigor 1900-01-01): "as contra-ordenações classificam-se em
leves, graves e muito graves". -/
inductive Grav | leve | grave | mg deriving DecidableEq, Repr
inductive Who | sing | col deriving DecidableEq, Repr
inductive Cul | neg | dolo deriving DecidableEq, Repr

def Grav.rank : Grav → Nat | .leve => 0 | .grave => 1 | .mg => 2
def Who.rank : Who → Nat | .sing => 0 | .col => 1
def Cul.rank : Cul → Nat | .neg => 0 | .dolo => 1

structure Frame where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

/-- Source: Lei 50/2006 [corpo] art. 22 n.ºs 2–4 (vigor 2015-10-27), cents. "(euro) 3 6000" in
n.º 2 b) read as 36 000 €. -/
def t15 : Grav → Who → Cul → Frame
  | .leve, .sing, .neg => ⟨20000, 200000⟩
  | .leve, .sing, .dolo => ⟨40000, 400000⟩
  | .leve, .col, .neg => ⟨200000, 1800000⟩
  | .leve, .col, .dolo => ⟨600000, 3600000⟩
  | .grave, .sing, .neg => ⟨200000, 2000000⟩
  | .grave, .sing, .dolo => ⟨400000, 4000000⟩
  | .grave, .col, .neg => ⟨1200000, 7200000⟩
  | .grave, .col, .dolo => ⟨3600000, 21600000⟩
  | .mg, .sing, .neg => ⟨1000000, 10000000⟩
  | .mg, .sing, .dolo => ⟨2000000, 20000000⟩
  | .mg, .col, .neg => ⟨2400000, 14400000⟩
  | .mg, .col, .dolo => ⟨24000000, 500000000⟩

/-- Source: Lei 89/2009 [anexo] art. 22 n.ºs 2–4 (vigor 2009-08-31), republished text, cents:
"de (euro) 200 a (euro) 1000 … de (euro) 400 a (euro) 2000 …; … de (euro) 3000 a (euro) 13 000 … de
(euro) 6000 a (euro) 22 500 …; graves … 2000 a 10 000 … 6000 a 20 000 …; 15 000 a 30 000 … 30 000 a
48 000 …; muito graves … 20 000 a 30 000 … 30 000 a 37 500 …; 38 500 a 70 000 … 200 000 a 2 500 000". -/
def t09 : Grav → Who → Cul → Frame
  | .leve, .sing, .neg => ⟨20000, 100000⟩
  | .leve, .sing, .dolo => ⟨40000, 200000⟩
  | .leve, .col, .neg => ⟨300000, 1300000⟩
  | .leve, .col, .dolo => ⟨600000, 2250000⟩
  | .grave, .sing, .neg => ⟨200000, 1000000⟩
  | .grave, .sing, .dolo => ⟨600000, 2000000⟩
  | .grave, .col, .neg => ⟨1500000, 3000000⟩
  | .grave, .col, .dolo => ⟨3000000, 4800000⟩
  | .mg, .sing, .neg => ⟨2000000, 3000000⟩
  | .mg, .sing, .dolo => ⟨3000000, 3750000⟩
  | .mg, .col, .neg => ⟨3850000, 7000000⟩
  | .mg, .col, .dolo => ⟨20000000, 250000000⟩

/-! ## Modifications: art. 23 (dangerous substances), art. 26 n.º 4 (reincidência), art. 23-B -/

/-- Source: Lei 50/2006 [corpo] art. 23 (vigor 1900-01-01): the muito grave frame "é elevada para o
dobro nos seus limites mínimo e máximo quando a presença ou emissão de … substâncias perigosas afecte
gravemente …". Source: Lei 50/2006 [corpo] art. 26 n.º 1, n.º 4 (vigor 2015-10-27): reincidente =
"quem cometer uma infração muito grave ou grave, depois de ter sido condenado por uma infração muito
grave ou grave"; "os limites mínimo e máximo da coima são elevados em um terço". Source: Lei 50/2006
[corpo] art. 23-B (vigor 2015-10-27): "os limites mínimos e máximos da coima são reduzidos a metade".
Values in sixths of a cent. `recid` has no effect on a leve offence (n.º 1). -/
structure Mods where
  haz : Bool
  recid : Bool
  att : Bool
  deriving DecidableEq, Repr

def modLimit (g : Grav) (m : Mods) (x : Nat) : Nat :=
  let a := 6 * x
  let a := if m.haz && g == .mg then 2 * a else a
  let a := if m.recid && g != .leve then a + a / 3 else a
  if m.att then a / 2 else a

def eff (g : Grav) (w : Who) (c : Cul) (m : Mods) : Frame :=
  ⟨modLimit g m (t15 g w c).lo, modLimit g m (t15 g w c).hi⟩

def allMods : List Mods :=
  [⟨false,false,false⟩, ⟨false,false,true⟩, ⟨false,true,false⟩, ⟨false,true,true⟩,
   ⟨true,false,false⟩, ⟨true,false,true⟩, ⟨true,true,false⟩, ⟨true,true,true⟩]

theorem mem_allMods (m : Mods) : m ∈ allMods := by
  cases m with | mk h r a => cases h <;> cases r <;> cases a <;> decide

def allG : List Grav := [.leve, .grave, .mg]
def allW : List Who := [.sing, .col]
def allC : List Cul := [.neg, .dolo]

/-- **Finding.** For every combination of arts. 23 / 26 / 23-B, the effective frame is monotone in
the class (both limits). -/
theorem eff_mono_grav (g g' : Grav) (w : Who) (c : Cul) (m : Mods) (h : g.rank ≤ g'.rank) :
    (eff g w c m).lo ≤ (eff g' w c m).lo ∧ (eff g w c m).hi ≤ (eff g' w c m).hi := by
  have hm := mem_allMods m
  revert h
  cases g <;> cases g' <;> cases w <;> cases c <;>
    simp only [allMods, List.mem_cons, List.mem_nil_iff, or_false] at hm <;>
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Finding.** Monotone in the person type (singular ≤ coletiva), every class and modification. -/
theorem eff_mono_who (g : Grav) (c : Cul) (m : Mods) :
    (eff g .sing c m).lo ≤ (eff g .col c m).lo ∧ (eff g .sing c m).hi ≤ (eff g .col c m).hi := by
  have hm := mem_allMods m
  cases g <;> cases c <;>
    simp only [allMods, List.mem_cons, List.mem_nil_iff, or_false] at hm <;>
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Finding.** Monotone in culpa (negligência ≤ dolo). -/
theorem eff_mono_cul (g : Grav) (w : Who) (m : Mods) :
    (eff g w .neg m).lo ≤ (eff g w .dolo m).lo ∧ (eff g w .neg m).hi ≤ (eff g w .dolo m).hi := by
  have hm := mem_allMods m
  cases g <;> cases w <;>
    simp only [allMods, List.mem_cons, List.mem_nil_iff, or_false] at hm <;>
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- Every effective frame is non-empty. -/
theorem eff_nonempty (g : Grav) (w : Who) (c : Cul) (m : Mods) : (eff g w c m).lo ≤ (eff g w c m).hi := by
  have hm := mem_allMods m
  cases g <;> cases w <;> cases c <;>
    simp only [allMods, List.mem_cons, List.mem_nil_iff, or_false] at hm <;>
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Finding.** Natural persons: dolo frame = exactly twice the negligence frame in every class. -/
theorem sing_dolo_exact_double (g : Grav) :
    (t15 g .sing .dolo).lo = 2 * (t15 g .sing .neg).lo ∧
    (t15 g .sing .dolo).hi = 2 * (t15 g .sing .neg).hi := by
  cases g <;> decide

/-- **Finding.** Legal persons: dolo minimum strictly above twice the negligence minimum in every
class; maximum exactly double only for leve. -/
theorem col_dolo_more_than_double (g : Grav) :
    2 * (t15 g .col .neg).lo < (t15 g .col .dolo).lo ∧
    2 * (t15 g .col .neg).hi ≤ (t15 g .col .dolo).hi ∧
    ((t15 g .col .dolo).hi = 2 * (t15 g .col .neg).hi ↔ g = .leve) := by
  cases g <;> decide

/-- **Finding.** Negligence and dolo frames overlap except for muito grave / coletiva. -/
theorem negDolo_gap_only_mg_col (g : Grav) (w : Who) :
    ((t15 g w .neg).hi < (t15 g w .dolo).lo ↔ (g = .mg ∧ w = .col)) := by
  cases g <;> cases w <;> decide

/-- **Finding.** Art. 23 doubling and art. 23-B halving cancel exactly. -/
theorem art23_23B_cancel (w : Who) (c : Cul) (r : Bool) :
    eff .mg w c ⟨true, r, true⟩ = eff .mg w c ⟨false, r, false⟩ := by
  cases w <;> cases c <;> cases r <;> decide

/-- **Finding.** Reincidência elevation of the grave/coletiva/doloso frame (max 288 000 €) reaches into
the muito grave frame (min 240 000 €), closing the only class gap of the 2015 table. -/
theorem recid_closes_gap :
    (t15 .grave .col .dolo).hi < (t15 .mg .col .dolo).lo ∧
    (eff .mg .col .dolo ⟨false, false, false⟩).lo ≤ (eff .grave .col .dolo ⟨false, true, false⟩).hi ∧
    (eff .grave .col .dolo ⟨false, true, false⟩).hi = 6 * 28800000 := by decide

/-! ## RGCO (DL 433/82), re-stated -/

/-- Source: DL 433/1982 [corpo] art. 17 n.ºs 1–3 (vigor 2002-01-01): default maxima "(euro) 3740,98",
"(euro) 44891,81"; negligence "(euro) 1870,49 e … (euro) 22445,91"; minimum "(euro) 3,74". -/
def rgcoMax : Who → Cul → Nat
  | .sing, .dolo => 374098
  | .col, .dolo => 4489181
  | .sing, .neg => 187049
  | .col, .neg => 2244591
def rgcoMin : Nat := 374

/-- **Finding.** Every natural-person frame maximum of art. 22 exceeds the RGCO default. -/
theorem sing_all_exceed_rgco (g : Grav) (c : Cul) :
    rgcoMax .sing c < (t15 g .sing c).hi ∧ rgcoMin ≤ (t15 g .sing c).lo := by
  cases g <;> cases c <;> decide

/-- **Finding.** For legal persons the leve maxima are *below* the RGCO defaults; grave and muito
grave above. -/
theorem col_exceed_rgco_iff (g : Grav) (c : Cul) :
    (rgcoMax .col c < (t15 g .col c).hi ↔ g ≠ .leve) := by
  cases g <;> cases c <;> decide

/-- Source: DL 433/1982 [corpo] art. 27 (vigor 2001-12-29): 5 years if "coima de montante máximo igual
ou superior a (euro) 49879,79"; 3 years if "igual ou superior a (euro) 2493,99 e inferior a (euro)
49879,79"; 1 year otherwise. Maximum-based reading of b) (see Frames.lean for the other). In years. -/
def rgco27 (maxCents : Nat) : Nat :=
  if 4987979 ≤ maxCents then 5 else if 249399 ≤ maxCents then 3 else 1

/-- Source: DL 433/1982 [corpo] art. 29 n.º 1 (vigor 1995-10-01): coima prescribes in 3 years if
"superior ao montante máximo previsto no n.º 1 do artigo 17.º", 1 year otherwise. -/
def rgco29 (c : Nat) : Nat := if 374098 < c then 3 else 1

/-- Source: Lei 50/2006 [corpo] art. 40 n.ºs 1–2 (vigor 1900-01-01): procedure prescribes in 5 years
(graves, muito graves), 3 years (leves). -/
def presc40proc : Grav → Nat | .leve => 3 | _ => 5

/-- Source: Lei 50/2006 [corpo] art. 40 n.º 3 (vigor 1900-01-01): coima and accessory sanctions:
3 years (graves, muito graves), 2 years (leves). -/
def presc40coima : Grav → Nat | .leve => 2 | _ => 3

/-- **Finding.** Art. 40 never shortens the procedure period relative to RGCO art. 27, for any cell and
any modification (max in sixth-cents compared with 6 × the RGCO thresholds). -/
theorem presc_proc_ge_rgco (g : Grav) (w : Who) (c : Cul) (m : Mods) :
    rgco27 ((eff g w c m).hi / 6) ≤ presc40proc g := by
  have hm := mem_allMods m
  cases g <;> cases w <;> cases c <;>
    simp only [allMods, List.mem_cons, List.mem_nil_iff, or_false] at hm <;>
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem presc_proc_strict (g : Grav) (w : Who) (c : Cul) :
    (rgco27 (t15 g w c).hi < presc40proc g ↔
      ((g, w, c) = (.leve, .sing, .neg) ∨ (g = .grave ∧ w = .sing))) := by
  cases g <;> cases w <;> cases c <;> decide

/-- **Finding.** Leve: art. 40 n.º 3 b) is shorter than RGCO art. 29 iff the coima exceeds 3 740,98 €. -/
theorem presc_coima_leve_shorter_iff (c : Nat) :
    presc40coima .leve < rgco29 c ↔ 374098 < c := by
  unfold presc40coima rgco29; by_cases h : 374098 < c <;> simp [h]

theorem presc_leve_col_dolo_shorter (c : Nat) (h : (t15 .leve .col .dolo).lo ≤ c) :
    presc40coima .leve < rgco29 c := by
  rw [presc_coima_leve_shorter_iff]; simp [t15] at h; omega

theorem presc_coima_grave_ge (g : Grav) (c : Nat) (h : g ≠ .leve) : rgco29 c ≤ presc40coima g := by
  have : rgco29 c ≤ 3 := by unfold rgco29; split <;> omega
  cases g <;> simp_all [presc40coima]

/-! ## The 2015 reform of art. 22 -/

/-- **Finding.** Every maximum went up in 2015. -/
theorem reform2015_max_up (g : Grav) (w : Who) (c : Cul) : (t09 g w c).hi < (t15 g w c).hi := by
  cases g <;> cases w <;> cases c <;> decide

/-- **Finding.** The minimum went down in exactly six cells (mixed: neither version uniformly
milder); elsewhere 2015 is ≥ at both ends. -/
theorem reform2015_mixed_iff (g : Grav) (w : Who) (c : Cul) :
    ((t15 g w c).lo < (t09 g w c).lo ↔
      ((g, w, c) = (.leve, .col, .neg) ∨ (g, w, c) = (.grave, .sing, .dolo) ∨
       (g, w, c) = (.grave, .col, .neg) ∨ (g = .mg ∧ (w, c) ≠ (.col, .dolo)))) ∧
    ((t09 g w c).lo ≤ (t15 g w c).lo → (t09 g w c).hi ≤ (t15 g w c).hi) := by
  cases g <;> cases w <;> cases c <;> decide

/-- **Finding.** 2009: a gap between consecutive classes in every row. -/
theorem gaps2009_all (w : Who) (c : Cul) :
    (t09 .leve w c).hi < (t09 .grave w c).lo ∧ (t09 .grave w c).hi < (t09 .mg w c).lo := by
  cases w <;> cases c <;> decide

/-! ## Art. 25 — orders of the authority -/

/-- Source: Lei 50/2006 [corpo] art. 25 n.ºs 1–2 (vigor 2015-10-27): non-compliance with written
orders "constitui contraordenação leve … quando à mesma conduta não seja aplicável sanção mais grave";
"após a respetiva notificação, constitui contraordenação grave". `other` = class of a harsher
applicable provision, if any. -/
def art25 (notified : Bool) (other : Option Grav) : Grav :=
  let base := if notified then Grav.grave else Grav.leve
  match other with
  | some g => if base.rank < g.rank then g else base
  | none => base

theorem art25_mono (o : Option Grav) : (art25 false o).rank ≤ (art25 true o).rank := by
  cases o with
  | none => decide
  | some g => cases g <;> decide

/-! ## Art. 26 — reincidência, 2009 vs 2015, and n.º 3 -/

/-- Source: Lei 50/2006 [corpo] art. 26 n.º 1 (vigor 2015-10-27). -/
def recid15 (prev new : Grav × Cul) : Bool := prev.1 != .leve && new.1 != .leve

/-- Source: Lei 89/2009 [anexo] art. 26 n.ºs 1–2 (vigor 2009-08-31): "quem cometer uma infracção muito
grave ou uma infracção grave praticada com dolo, depois de ter sido condenado por qualquer outra
infracção"; "quem cometer qualquer infracção depois de ter sido condenado por uma infracção muito grave
ou por uma infracção grave praticada com dolo". -/
def heavy09 (x : Grav × Cul) : Bool := x.1 == .mg || (x.1 == .grave && x.2 == .dolo)
def recid09 (prev new : Grav × Cul) : Bool := heavy09 new || heavy09 prev

/-- **Finding.** 2015 \ 2009 = exactly grave-negligente after grave-negligente; 2009 \ 2015 = exactly
the cases where one of the two offences is leve (with the other "heavy"). -/
theorem recid_2009_vs_2015 (p n : Grav × Cul) :
    (recid15 p n = true ∧ recid09 p n = false ↔ p = (.grave, .neg) ∧ n = (.grave, .neg)) ∧
    (recid09 p n = true ∧ recid15 p n = false ↔
      (p.1 = .leve ∨ n.1 = .leve) ∧ (heavy09 p = true ∨ heavy09 n = true)) := by
  obtain ⟨g1, c1⟩ := p; obtain ⟨g2, c2⟩ := n
  cases g1 <;> cases c1 <;> cases g2 <;> cases c2 <;> decide

/-- Source: Lei 50/2006 [corpo] art. 26 n.º 3 (vigor 2015-10-27): the earlier conviction "não releva
… se entre as duas infracções tiver decorrido o prazo de prescrição da primeira". Readings: procedure
period (art. 40 n.ºs 1–2) or coima period (art. 40 n.º 3). The earlier offence is grave/muito grave
(n.º 1). Months. -/
def recidCounts (procReading : Bool) (gapMonths : Nat) : Bool :=
  if procReading then gapMonths < 12 * presc40proc .grave else gapMonths < 12 * presc40coima .grave

/-- Source: Lei 50/2006 [corpo] art. 68 a)–b) (vigor 1900-01-01): data "com existência superior a
cinco anos relativos a infracções graves e muito graves" / "superior a três anos relativos a infracções
leves" are cancelled. Months. -/
def retained (g : Grav) (ageMonths : Nat) : Bool := ageMonths ≤ 12 * (if g == .leve then 3 else 5)

theorem recid_readings_differ_iff (gap : Nat) :
    recidCounts true gap ≠ recidCounts false gap ↔ 36 ≤ gap ∧ gap < 60 := by
  unfold recidCounts presc40proc presc40coima
  by_cases h1 : gap < 60 <;> by_cases h2 : gap < 36 <;> simp_all <;> omega

/-- **Finding.** Under either reading, an earlier (grave/muito grave) conviction that still counts is
still in the cadastro *on the date of the second infraction*: the record's age then is the gap between
the infractions minus `lag` (= time from the first infraction to its registration). -/
theorem recid_within_cadastro (rd : Bool) (g : Grav) (hg : g ≠ .leve) (gap lag : Nat)
    (h : recidCounts rd gap = true) : retained g (gap - lag) = true := by
  cases rd <;> cases g <;> simp_all [recidCounts, retained, presc40proc, presc40coima] <;> omega

/-- The previous result is about the date of the second infraction only.  At the date of the
*decision* on the second infraction (here `d` = 20 months later, well inside the 5-year procedure
period of art. 40 n.º 1), a conviction that still counts under either reading of art. 26 n.º 3 can
already have been cancelled from the cadastro by art. 68 a). -/
theorem recid_cadastro_may_lapse :
    let gap := 50; let lag := 2; let d := 20
    recidCounts true gap = true ∧ retained .grave (gap - lag + d) = false := by decide

/-! ## Art. 47-A — advertência and the cadastro -/

inductive Kind | conv (g : Grav) | advert deriving DecidableEq, Repr

structure Rec where
  kind : Kind
  age : Nat   -- months since registration
  deriving DecidableEq, Repr

/-- Art. 68: an advertência concerns a leve offence (art. 47-A n.º 1 a)), so it is kept 3 years. -/
def keep (r : Rec) : Bool :=
  match r.kind with
  | .conv g => retained g r.age
  | .advert => retained .leve r.age

/-- Source: Lei 50/2006 [corpo] art. 47-A n.º 1 (vigor 2015-10-27): cumulatively a) only leve
contraordenações; b) "Não exista, nos últimos cinco anos, qualquer condenação … grave ou muito grave";
c) "Tenha decorrido um período superior a três anos sobre advertência anterior relativa à mesma
contraordenação" (all `advert` records are for the same contraordenação). -/
def recOk (r : Rec) : Bool :=
  match r.kind with
  | .conv .leve => true
  | .conv _ => 60 ≤ r.age
  | .advert => 36 < r.age

def advertEligible (onlyLeve : Bool) (h : List Rec) : Bool := onlyLeve && h.all recOk

theorem recOk_of_not_keep (r : Rec) (h : keep r = false) : recOk r = true := by
  obtain ⟨k, a⟩ := r
  cases k with
  | conv g => cases g <;> simp_all [keep, recOk, retained] <;> omega
  | advert => simp_all [keep, recOk, retained]

/-- **Finding.** Eligibility for advertência computed on the cadastro (records kept by art. 68)
equals eligibility on the full history. -/
theorem advert_cadastro_exact (b : Bool) (h : List Rec) :
    advertEligible b (h.filter keep) = advertEligible b h := by
  unfold advertEligible
  congr 1
  induction h with
  | nil => rfl
  | cons r t ih =>
    by_cases hk : keep r = true
    · simp [hk, ih]
    · have := recOk_of_not_keep r (by simpa using hk)
      simp [hk, ih, this]

/-! ## Art. 49-A (reduction) and art. 54 (voluntary payment) -/

/-- Source: Lei 50/2006 [corpo] art. 49-A n.º 1, n.º 4 (vigor 2015-10-27): "requerer a redução da
coima relativa a contraordenações leves e graves até 25 % do montante mínimo legal"; "é considerado como
montante mínimo da coima o estabelecido para os casos de negligência". Reading A: reduced *to* as little
as 25 % of the minimum; reading B: reduced *by* at most 25 %. `p` = amount paid, `m` = minimum.
Modelling choice (both readings): the reduction is applied to the minimum `m` itself (no concrete
coima exists yet at this stage), so `p ≤ m` is built into the definition. -/
def red49A (readingA : Bool) (m p : Nat) : Prop :=
  (if readingA then 25 * m ≤ 100 * p else 75 * m ≤ 100 * p) ∧ p ≤ m

/-- Source: Lei 89/2009 [anexo] art. 49-A n.º 1 (vigor 2009-08-31): "sendo a mesma reduzida em 25 % do
montante mínimo legal" (paid: 75 % of the minimum). -/
def red2009 (m p : Nat) : Prop := 100 * p = 75 * m

/-- **Finding.** Under reading B no 2015 payment is below the 2009 one. -/
theorem red49A_B_never_better_2009 (m p q : Nat) (h : red49A false m p) (h9 : red2009 m q) : q ≤ p := by
  simp [red49A, red2009] at *; omega

theorem red49A_A_extends_2009 (m q : Nat) (h9 : red2009 m q) : red49A true m q ∧
    (0 < m → ∃ p, red49A true m p ∧ p < q ∧ ¬ red49A false m p) := by
  simp only [red49A, red2009] at *
  refine ⟨⟨by simp; omega, by omega⟩, fun hm => ⟨(m + 3) / 4, ⟨by simp; omega, by omega⟩, by omega,
    fun ⟨h1, _⟩ => by simp at h1; omega⟩⟩

/-- Source: Lei 50/2006 [corpo] art. 54 n.ºs 1, 3 (vigor 1900-01-01): voluntary payment for "leves e
graves, bem como … muito graves praticadas com negligência", "excepto … em que não haja cessação da
actividade ilícita"; "Fora dos casos de reincidência … liquidada pelo valor mínimo". -/
def vol54ok (g : Grav) (c : Cul) (ceased : Bool) : Bool := ceased && (g != .mg || c == .neg)
def vol54 (g : Grav) (w : Who) (c : Cul) : Nat := (t15 g w c).lo

/-- **Finding.** Wherever art. 49-A applies (leve, grave), any of its payments is ≤ the art. 54 one.
Follows from `p ≤ m` in `red49A` and negligence minimum ≤ cell minimum. -/
theorem red49A_le_vol54 (rd : Bool) (g : Grav) (hg : g ≠ .mg) (w : Who) (c : Cul) (p : Nat)
    (h : red49A rd (t15 g w .neg).lo p) : p ≤ vol54 g w c := by
  have : (t15 g w .neg).lo ≤ (t15 g w c).lo := by cases g <;> cases w <;> cases c <;> simp_all [t15]
  exact Nat.le_trans h.2 this

theorem red49A_lt_vol54_dolo (rd : Bool) (g : Grav) (w : Who) (p : Nat)
    (h : red49A rd (t15 g w .neg).lo p) : p < vol54 g w .dolo := by
  have : (t15 g w .neg).lo < (t15 g w .dolo).lo := by cases g <;> cases w <;> simp_all [t15]
  exact Nat.lt_of_le_of_lt h.2 this

/-- Source: DL 433/1982 [corpo] art. 50-A n.º 1 (vigor 1995-10-01): voluntary payment "nos casos de
contra-ordenação sancionável com coima de valor não superior a metade dos montantes máximos previstos
nos n.os 1 e 2 do artigo 17.º". -/
def rgco50A (w : Who) (maxCents : Nat) : Bool := 2 * maxCents ≤ rgcoMax w .dolo

/-- **Finding.** Under RGCO art. 50-A only leve/coletiva/negligência would qualify. -/
theorem rgco50A_only_leve_col_neg (g : Grav) (w : Who) (c : Cul) :
    rgco50A w (t15 g w c).hi = true ↔ (g, w, c) = (.leve, .col, .neg) := by
  cases g <;> cases w <;> cases c <;> decide

theorem vol54_cells :
    ((allG.flatMap fun g => allW.flatMap fun _ => allC.filter fun c => vol54ok g c true).length = 10) ∧
    ((allG.flatMap fun g => allW.flatMap fun w =>
        allC.filter fun c => rgco50A w (t15 g w c).hi).length = 1) := by decide

/-! ## Art. 54-A — instalments -/

/-- Source: Lei 50/2006 [corpo] art. 54-A n.º 1 (vigor 1900-01-01): last instalment within "quarenta e
oito meses" when the coima "for superior a (euro) 2 000, no caso de pessoas singulares" / "superior a
(euro) 20 000, no caso de pessoas coletivas". Otherwise ("Sem prejuízo do … regime geral") DL 433/1982
[corpo] art. 88 n.º 5 (vigor 1995-10-01): "não podendo a última delas ir além dos dois anos". Months. -/
def thr54A : Who → Nat | .sing => 200000 | .col => 2000000
def inst54A (w : Who) (c : Nat) : Nat := if thr54A w < c then 48 else 24

theorem inst54A_mono (w : Who) (c c' : Nat) (h : c ≤ c') : inst54A w c ≤ inst54A w c' := by
  simp only [inst54A]; split <;> split <;> omega

/-- **Finding.** The minimum grave/singular/negligente coima (2 000 €) is excluded; every larger one
of that frame is admitted. -/
theorem inst54A_grave_sing_neg_min_excluded (c : Nat) :
    (inst54A .sing c = 48 ↔ (t15 .grave .sing .neg).lo < c) := by
  simp only [inst54A, thr54A, t15]
  by_cases hc : 200000 < c <;> simp [hc]

theorem inst54A_mg_sing_all (c : Nat) (cu : Cul) (h : (t15 .mg .sing cu).lo ≤ c) :
    inst54A .sing c = 48 := by
  cases cu <;> simp [inst54A, thr54A, t15] at * <;> omega

theorem inst54A_leve_col_neg_none (c : Nat) (h : c ≤ (t15 .leve .col .neg).hi) :
    inst54A .col c = 24 := by
  simp [inst54A, thr54A, t15] at *; omega

/-! ## Art. 27 — concurso (= RGCO art. 19) -/

/-- Source: Lei 50/2006 [corpo] art. 27 n.ºs 1–3 (vigor 2015-10-27) = DL 433/1982 [corpo] art. 19
(vigor 1995-10-01): ceiling = min(sum of concrete coimas, 2 × "limite máximo mais elevado"); floor =
"a mais elevada das coimas concretamente aplicadas". Each offence: (concrete coima, maximum used). -/
def concSum : List (Nat × Nat) → Nat | [] => 0 | p :: t => p.1 + concSum t
def concTop : List (Nat × Nat) → Nat | [] => 0 | p :: t => max p.1 (concTop t)
def maxTop : List (Nat × Nat) → Nat | [] => 0 | p :: t => max p.2 (maxTop t)
def concLo (l : List (Nat × Nat)) : Nat := concTop l
def concHi (l : List (Nat × Nat)) : Nat := min (concSum l) (2 * maxTop l)

theorem concTop_le_sum (l : List (Nat × Nat)) : concTop l ≤ concSum l := by
  induction l with
  | nil => simp [concTop, concSum]
  | cons p t ih => simp only [concTop, concSum]; omega

theorem concTop_le_maxTop (l : List (Nat × Nat)) (h : ∀ p ∈ l, p.1 ≤ p.2) : concTop l ≤ maxTop l := by
  induction l with
  | nil => simp [concTop, maxTop]
  | cons p t ih =>
    simp only [concTop, maxTop]
    have h1 := h p (by simp)
    have h2 := ih (fun q hq => h q (by simp [hq]))
    omega

/-- **Finding (reading E).** If the maximum used in n.º 2 is the modified maximum (each concrete coima
lies within it), floor ≤ ceiling always. -/
theorem concurso_readingE_coherent (l : List (Nat × Nat)) (h : ∀ p ∈ l, p.1 ≤ p.2) :
    concLo l ≤ concHi l := by
  have := concTop_le_sum l; have := concTop_le_maxTop l h
  unfold concLo concHi; omega

theorem concurso_two_never_binds (a b : Nat × Nat) (ha : a.1 ≤ a.2) (hb : b.1 ≤ b.2) :
    concHi [a, b] = concSum [a, b] := by
  simp only [concHi, concSum, maxTop]; omega

/-- **Finding (reading T incoherent).** With the art. 22 *table* maximum in n.º 2, two muito grave /
coletiva / doloso offences with dangerous substances by a reincidente, each fined at its effective
maximum, give floor > ceiling (sixth-cents). -/
theorem concurso_readingT_incoherent :
    let e := (eff .mg .col .dolo ⟨true, true, false⟩).hi
    let t := 6 * (t15 .mg .col .dolo).hi
    concHi [(e, t), (e, t)] < concLo [(e, t), (e, t)] := by decide

/-- Under reading T the "dobro" cap binds for two reincidência offences (no art. 23). -/
theorem concurso_readingT_binds_two :
    let e := (eff .grave .sing .neg ⟨false, true, false⟩).hi
    let t := 6 * (t15 .grave .sing .neg).hi
    concHi [(e, t), (e, t)] < concSum [(e, t), (e, t)] := by decide

/-! ## Art. 43 — presumed notification dates -/

/-- Weekday of a day number (0 = Monday), as `Law.Date.weekday`. -/
def wd (n : Nat) : Nat := (n + 2) % 7

/-- Source: Lei 50/2006 [corpo] art. 43 n.º 10 (vigor 1900-01-01): registered letter presumed
received "no 3.º dia posterior ao do registo ou no 1.º dia útil seguinte a esse, quando esse dia não
seja útil" (weekends only). -/
def notifReg (n : Nat) : Nat :=
  if wd (n + 3) = 5 then n + 5 else if wd (n + 3) = 6 then n + 4 else n + 3

/-- Source: Lei 50/2006 [corpo] art. 43 n.º 4 (vigor 1900-01-01): simple letter: "considerando-se a
notificação efectuada no 5.º dia posterior à data ali indicada". -/
def notifSimple (n : Nat) : Nat := n + 5

theorem notif_reg_bounds (n : Nat) :
    n + 3 ≤ notifReg n ∧ notifReg n ≤ notifSimple n ∧ wd (notifReg n) < 5 ∧
    (notifReg n = notifSimple n ↔ wd (n + 3) = 5) := by
  unfold notifReg notifSimple wd; split <;> (try split) <;> omega

/-- The same on calendar dates. -/
def notifRegDate (t : Law.Date) : Law.Date := Law.Date.ofDays (notifReg t.toDays)

example : notifRegDate ⟨2026, 12, 9⟩ = ⟨2026, 12, 14⟩ := by decide  -- Wed → Sat → Mon

/-! ## Art. 49 — witnesses -/

/-- Source: Lei 50/2006 [corpo] art. 49 n.ºs 2–3 (vigor 1900-01-01): "até ao máximo de duas por cada
facto, num total de sete"; names beyond "consideram-se não escritos". -/
def admitted (perFact : List Nat) : Nat := min 7 (perFact.map (min 2 ·)).sum

theorem sum_min2_le (l : List Nat) : (l.map (min 2 ·)).sum ≤ 2 * l.length := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, List.length_cons]; omega

/-- **Finding.** The total of seven only binds with four or more facts. -/
theorem witness_cap_idle (l : List Nat) (h : l.length ≤ 3) :
    admitted l = (l.map (min 2 ·)).sum := by
  have := sum_min2_le l; unfold admitted; omega

theorem witness_cap_binds : admitted [2, 2, 2, 2] = 7 ∧ ([2, 2, 2, 2].map (min 2 ·)).sum = 8 := by decide

/-! ## Arts. 72–73 — destination of coimas -/

/-- Source: Lei 50/2006 [corpo] art. 73 n.º 1 (vigor 2015-10-27): "a) 45 % para o Fundo de Intervenção
Ambiental; b) 30 % para a autoridade que a aplique; c) 15 % para a entidade autuante; d) 10 % para o
Estado". Truncated shares in cents. -/
def split73 (p : Nat) : List Nat := [p * 45 / 100, p * 30 / 100, p * 15 / 100, p * 10 / 100]

/-- Source: Lei 50/2006 [corpo] art. 72 n.º 1 as shown in the DB (vigor 1900-01-01) = Lei 89/2009
[anexo] art. 72 n.º 1 (vigor 2009-08-31): 50 / 25 / 15 / 10 %. Superseded (see module doc). -/
def split72_2009 (p : Nat) : List Nat := [p * 50 / 100, p * 25 / 100, p * 15 / 100, p * 10 / 100]

/-- **Finding.** Truncation loses at most 3 cents per coima, and 3 are lost for 0,19 €. -/
theorem split73_rounding (p : Nat) :
    (split73 p).sum ≤ p ∧ p ≤ (split73 p).sum + 3 ∧ (split73 19).sum + 3 = 19 := by
  simp only [split73, List.sum_cons, List.sum_nil]
  refine ⟨by omega, by omega, by decide⟩

theorem split72_rounding (p : Nat) : (split72_2009 p).sum ≤ p ∧ p ≤ (split72_2009 p).sum + 3 := by
  simp only [split72_2009, List.sum_cons, List.sum_nil]; omega

end Law.Coimas.Ambiente
