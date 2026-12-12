import Law.Common

/-!
# Lei antidopagem no desporto (Lei n.º 81/2021) — suspension periods, reductions, multiple
# violations, crimes and coimas

## What is formalized (source: `Lei 81/2021 [decreto]`, consolidated text in `data/dre.sqlite3`;
all articles carry vigor 1900-01-01 = original wording, i.e. unchanged since 2021-12-01)

* art. 5.º n.º 2 a)–n): the catalogue of anti-doping rule violations and who can commit each.
* First-violation sanctions: art. 77.º n.ºs 1–3 (4 / 2 years; recreational use 3 / 1 months),
  art. 78.º (presumption of negligence for specific substances, with art. 77.º n.ºs 2, 5, 6),
  art. 79.º n.ºs 1–6 (d), e): 4 / 2 / 2–4 years, warning–2 years; f): 2 or 1–2 years; j): 1–2 years;
  i), k)–n): 2–25 years; crime of art. 59.º: 4–25 years), art. 80.º n.ºs 1–6 (other persons).
* art. 81.º n.ºs 1–17: second violation (the "mais gravosa" of 6 months and a range between
  p₁ + p₂ and 2·p₂), third violation (25 years; 8–25 for f), j)), the 10-year window, the
  non-counting of no-fault and recreational violations, unnotified violations (n.º 11 vs n.º 13).
* art. 83.º n.ºs 1–5, 8, 15–18: elimination, no-significant-fault (NSF) ranges, the ½ floor and the
  8-year guarantee for 25-year periods, substantial assistance (≤ ¾ suspended, 8-year guarantee),
  early admission (≤ ½), prompt admission (−1 year when ≥ 4 years, no further reduction),
  order of application (n.º 17) and the multiple-ground limit (n.º 18).
* art. 85.º n.º 2 (case resolution: at least half served), art. 86.º (aggravation: + up to 2 years,
  not for h), k)–n)), art. 87.º n.ºs 2, 6 and art. 47.º n.ºs 8–9 (credit for provisional suspension),
  art. 88.º n.ºs 3, 4, 7, 8 (status during suspension; breach adds a new period at the end),
  art. 79.º n.º 5 / 80.º n.º 4 (breach restarts the period), art. 76.º n.ºs 1, 7 (appeal deadlines),
  art. 47.º n.ºs 6–7 (provisional suspension: defence 10 days, decision 10 days), art. 56.º n.ºs 2–3
  (10-year limitation).
* Crimes: art. 57.º (trafficking, 1–5 years, +⅓), 58.º (administration, 6 months–3 years, doubled,
  attempt punishable), 59.º (association, 6 months–5 years, leaders +⅓), measured against the
  Código Penal general part (re-stated locally): `DL 48/1995 [corpo]` art. 23.º n.ºs 1–2 and art. 41.º.
* Coimas: art. 62.º, 63.º n.ºs 1–4 (5–19 / 20–34 / 35–98 UC, doubled for repeat clubs),
  art. 64.º n.º 2 (negligence halves), art. 67.º (60 % / 40 %), measured against
  `DL 433/1982 [corpo]` art. 17.º (RGCO default maxima), re-stated locally.

Units: time in **months** (ℕ) for sanctions and prison frames (every statutory limit is a whole
number of months; halves/quarters are stated multiplicatively, `p ≤ 2 * r`, so no rounding is
introduced, except the floor in `trainWindow`, art. 88.º n.º 4, which rounds a quarter down to whole
months, and `agg3`, which is exact for the frames used); appeal deadlines and `nextStart`
(art. 87.º n.º 6, "primeiro dia") in days (ℕ); coima limits in **half-UC** (so the halving of
art. 64.º n.º 2 is exact); the UC itself is a parameter `u` (cents).

## FINDINGS (all proved below)
* `athlete_g_uncovered`, `athlete_h_not_athlete`: under the literal text art. 77.º n.º 1 sanctions
  the *athlete* for alínea h) (possession **by another person**) and no article among 77.º–79.º gives a
  first-violation sanction for alínea g) (possession by the athlete). `athleteC_exactly_one`: reading
  "h)" in 77.º n.º 1 as "g)" (as 77.º n.º 2 and 78.º, which list "a) a c), g) e h)", suggest), every
  violation an athlete can commit is covered by exactly one sanction rule; `other_exactly_one`: art. 80.º
  covers every violation another person can commit exactly once.
* `second_lit_nonempty_iff`, `second_lit_empty_48_24`: the art. 81.º n.º 1 b) range "between
  p₁ + p₂ and 2·p₂" is non-empty **iff p₁ ≤ p₂**; for an intentional first violation (4 years) and a
  negligent second (2 years) it is empty. `SecondLit` requires a value in the b) range (the
  "mais gravosa" of a) and b) presupposes both exist); under that modelling choice n.º 1 only yields
  a sanction if one reads the range between the two endpoints in either order (`secondB_nonempty`,
  `secondB_eq_lit_of_le`). (An alternative, not formalized, is to fall back on a) alone.)
  `secondB_escalates`, `secondB_lo_mono`: under that reading a second violation is never sanctioned
  below the same violation treated as a first one, and the lower end is monotone in both periods.
* `second_exceeds_third`, `second_exceeds_third_attainable`: a second violation can be sanctioned with
  more than the fixed 25 years of a third violation (n.º 3): e.g. 4 years + 25 years (trafficking)
  gives at least 29 years, and every admissible second sanction then exceeds every third one.
* `agg_over_25_iff`: art. 86.º excludes aggravation for h), k), l), m), n) but **not** for i)
  (complicity, 2–25 years): i) is the unique violation whose first-violation maximum with aggravation
  (27 years) exceeds the 25-year ceiling used elsewhere (81.º n.º 3, 83.º n.ºs 5, 8).
* `nsfA_clause_redundant`: in art. 83.º n.º 5 the guarantee "nunca pode ser inferior a 8 anos" for
  25-year periods is implied by the general ½ floor (12,5 years) if both apply cumulatively;
  `nsfFloorB_not_mono`: if it is read as an exception replacing the ½ floor, the floor is not monotone
  (24 y 11 m → at least 150 months, 25 years → 96 months; every period from 193 to 299 months has a higher floor than 25 years).
* `sa_clause_binding`, `saFloorEq_not_mono`, `saFloorGe_mono`: in art. 83.º n.º 8 the 8-year
  guarantee is binding (¼ of 25 years is 6 y 3 m), but read literally ("seja de 25 anos") it applies to
  exactly 25 years only, so a 25 y 1 m period (possible after art. 81.º n.º 1) has a lower floor
  (76 months) than a 25-year one (96); the "at least 25 years" reading is monotone.
* `mult18A_anti`: art. 83.º n.º 18 read as "reduced by at most a quarter" makes a person with several
  grounds worse off than with substantial assistance alone (¾ vs ¼ floor) — incoherent with n.º 8;
  `mult18B_undercuts_8y`: read as "down to a quarter" it is coherent with n.º 8 except that it does not
  repeat the 8-year guarantee (75 months at 25 years).
* `compose_floor` (∀): NSF followed by any reduction under n.º 18 (reading B) never goes below ⅛
  of the base period; `compose_loses_8y`: if "período aplicável / em condições normais" in n.º 8 is the
  period after the n.º 5 step (n.º 17 order), NSF + substantial assistance on a 25-year period can end
  at 38 months, below both 8-year guarantees; `compose_normal_keeps_8y` (∀): measuring "condições
  normais" on the original period preserves it.
* `prompt_cliff`, `prompt_not_mono`: art. 83.º n.º 16 (−1 year only when ≥ 4 years) makes a
  47-month period end longer (47) than a 48-month one (36); every period from 37 to 47 months is
  worse off than 48. `prompt_within_quarter`: the cut never exceeds a quarter of the period.
* `specific_le_nonspecific` (∀): any NSF sanction for a specific substance (83.º n.º 2, ≤ 2 years)
  is ≤ any NSF sanction for a 4-year non-specific case (83.º n.º 5, ≥ 2 years).
* `unnotified_conflict`, `unnotified_cliff`: for an unnotified second violation ≥ 12 months apart,
  art. 81.º n.º 11 (single violation, the more severe sanction) and n.º 13 (consecutive autonomous
  periods) both apply and always disagree when both periods are non-zero; reading n.º 13 as special, the total jumps from
  max(s₁, s₂) to s₁ + s₂ at the 12-month mark.
* `restart_lt_append`, `append_reduced_eq_restart`: breach of a suspension — art. 79.º n.º 5 / 80.º
  n.º 4 (restart the original period from the breach) always ends strictly earlier than art. 88.º
  n.º 7 (add an equal period after the original end); they coincide only if the 88.º n.º 8 reduction
  equals the time already served.
* `ordinal_append_mono`, `ordinal_noFault_irrelevant`, `ordinal_recreational_irrelevant`: the
  violation ordinal (first/second/third) is monotone in the history and blind to no-fault and
  recreational (77.º n.º 3) priors (81.º n.ºs 6, 9).
* `clause58_3_needed`, `clause58_3_redundant_aggravated`, `attempt57_default`: by CP art. 23.º n.º 1
  attempt is punishable only if the maximum exceeds 3 years; art. 58.º n.º 3 is necessary for
  58.º n.º 1 (max exactly 3 years) and redundant for 58.º n.º 2 (6 years); attempted trafficking
  (57.º, max 5 years) is punishable without any clause. `crimes_within_cp41`: all frames respect
  CP art. 41.º. `disc_inversion_59_57`: supporting a criminal association (59.º, prison from 6 months)
  carries a disciplinary floor of 4 years (79.º n.º 6) while trafficking itself (prison from 1 year)
  carries 2 years (79.º n.º 4, alínea m)). Modelling choice: the crime of art. 57.º is matched to
  the disciplinary violation of alínea m) (tráfico, art. 5.º n.º 9 e)); the two definitions overlap
  but are not identical (57.º also covers e.g. production and unlawful detention).
* `tiers_partition` (∀ n): the three coima tiers partition 5–98 UC; `repeat_leve_exceeds_grave`:
  a non-professional club doubled under 63.º n.º 4 (up to 38 UC) can be fined more than any first-time
  professional club (grave, ≤ 34 UC); `neg_dbl` / `dbl_neg_tiers`: a negligent repeat offender faces
  exactly the frame of an intentional first offender. `mg_max_exceeds_rgco_individual_iff`,
  `dbl_mg_within_rgco_collective_iff` (∀ u): thresholds of UC against the RGCO default maxima.
* `ama_deadline_ge` (∀): the AMA appeal deadline of art. 76.º n.º 7 is never earlier than 31 days
  after notification of the decision.

## Deliberately left out
* Organisational articles (ADoP, CDA, laboratory, budget: arts. 17–40), data protection (48–55),
  TUE procedure (13), notification forms, and the Annex (World Anti-Doping Code text, `anexo2`), which is
  reproduced for reference and is not separately in force as domestic law.
* "Grau de culpa" and "gravidade" are not modelled: ranges are formalized as admissible sets.
* Calendar arithmetic of periods (we use months and day counts; the 10-year window uses the
  `Date.key` order, adding 10 years as `+100000`).
-/

namespace Law.Desporto.Antidopagem

/-- Years in months. -/
def yr (n : Nat) : Nat := 12 * n

/-- The "25 anos" ceiling, in months. -/
def y25 : Nat := 300

/-! ## Art. 5.º n.º 2 — violations -/

/-- Alíneas a)–n) of art. 5.º n.º 2.
Source: Lei 81/2021 [decreto] art. 5 n.º 2 (vigor 1900-01-01) -/
inductive Al | a | b | c | d | e | f | g | h | i | j | k | l | m | n
  deriving DecidableEq, Repr

def Al.all : List Al := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n]

theorem Al.mem_all (x : Al) : x ∈ Al.all := by cases x <;> decide

/-- Who may commit each violation: the athlete.
Source: Lei 81/2021 [decreto] art. 5 n.º 2 (vigor 1900-01-01): a)–c) "praticante desportivo";
d) "por um praticante desportivo"; e) "por um praticante desportivo ou por outra pessoa";
f) "por um praticante desportivo que pertença a um grupo-alvo"; g) "por parte do praticante
desportivo"; h) "por parte de outra pessoa"; i), k), l) anyone; j), m), n) "praticante desportivo
ou … qualquer outra pessoa". -/
def byAthlete : Al → Bool
  | .h => false
  | _ => true

/-- Who may commit each violation: another person (same source). -/
def byOther : Al → Bool
  | .e | .h | .i | .j | .k | .l | .m | .n => true
  | _ => false

/-- First-violation sanction rules for athletes. -/
inductive ARule | r77_1 | r79_1 | r79_2 | r79_3 | r79_4
  deriving DecidableEq, Repr

def ARule.all : List ARule := [.r77_1, .r79_1, .r79_2, .r79_3, .r79_4]

/-- Literal coverage.
Source: Lei 81/2021 [decreto] art. 77 n.º 1 (vigor 1900-01-01) "alíneas a) a c) e h) do n.º 2 do
artigo 5.º"; art. 79 n.º 1 "alíneas d) e e)"; n.º 2 "alínea f) do n.º 2 do artigo 5.º ou do n.º 3 do
mesmo artigo" (n.º 3 defines possession, it is not a violation); n.º 3 "alínea j)"; n.º 4
"alíneas i), k), l), m) e n)". -/
def coversLit : ARule → Al → Bool
  | .r77_1, x => x == .a || x == .b || x == .c || x == .h
  | .r79_1, x => x == .d || x == .e
  | .r79_2, x => x == .f
  | .r79_3, x => x == .j
  | .r79_4, x => x == .i || x == .k || x == .l || x == .m || x == .n

/-- Reading C: "h)" in art. 77 n.º 1 read as "g)" (athlete possession), as in art. 77 n.º 2 and
art. 78 ("alíneas a) a c), g) e h)"). -/
def coversC : ARule → Al → Bool
  | .r77_1, x => x == .a || x == .b || x == .c || x == .g
  | r, x => coversLit r x

def rulesFor (cov : ARule → Al → Bool) (x : Al) : List ARule := ARule.all.filter (cov · x)

theorem athlete_g_uncovered : byAthlete .g = true ∧ rulesFor coversLit .g = [] := by decide

theorem athlete_h_not_athlete : coversLit .r77_1 .h = true ∧ byAthlete .h = false := by decide

theorem athleteLit_exactly_one_except_g :
    ∀ x : Al, byAthlete x = true → x ≠ .g → (rulesFor coversLit x).length = 1 := by
  intro x; cases x <;> decide

theorem athleteC_exactly_one :
    ∀ x : Al, byAthlete x = true → (rulesFor coversC x).length = 1 := by
  intro x; cases x <;> decide

/-- Rules of art. 80 for other persons.
Source: Lei 81/2021 [decreto] art. 80 n.ºs 1, 2, 3, 5 (vigor 1900-01-01): e) n.º 1; h) n.º 2;
j) n.º 3; i), k), l), m), n) n.º 5. -/
def otherRule : Nat → Al → Bool
  | 1, x => x == .e
  | 2, x => x == .h
  | 3, x => x == .j
  | 5, x => x == .i || x == .k || x == .l || x == .m || x == .n
  | _, _ => false

theorem other_exactly_one :
    ∀ x : Al, byOther x = true → ([1, 2, 3, 5].filter (otherRule · x)).length = 1 := by
  intro x; cases x <;> decide

/-! ## First-violation frames (months) -/

/-- A sanction frame in months (0 = advertência, warning without suspension). -/
structure Rng where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def Rng.mem (r : Rng) (s : Nat) : Prop := r.lo ≤ s ∧ s ≤ r.hi

instance (r : Rng) (s : Nat) : Decidable (r.mem s) := inferInstanceAs (Decidable (_ ∧ _))

/-- Source: Lei 81/2021 [decreto] art. 77 n.º 1 a)–b) (vigor 1900-01-01)
"a) 4 anos, se a conduta for praticada a título doloso; b) 2 anos, … negligência." -/
def r77 (intent : Bool) : Rng := if intent then ⟨yr 4, yr 4⟩ else ⟨yr 2, yr 2⟩

/-- Source: Lei 81/2021 [decreto] art. 77 n.º 3 a)–b) (vigor 1900-01-01)
"a) … suspensão de 3 meses; b) … de 1 mês, se o praticante desportivo frequentar e completar o
processo de reabilitação prescrito pela ADoP." (no art. 83 reduction) -/
def r77_3 (rehab : Bool) : Nat := if rehab then 1 else 3

/-- Presumed fault for a–c), g), h).
Source: Lei 81/2021 [decreto] art. 77 n.º 2 (non-specific: "presume-se … com dolo") and art. 78
("substâncias específicas … presume-se … negligência, salvo se a ADoP demonstrar a conduta dolosa")
(vigor 1900-01-01). `true` = intent. -/
def presumedIntent (specific : Bool) : Bool := !specific

/-- Rebuttal of the intent presumption (art. 77 n.ºs 5–6: in-competition AAF presumed negligent if
the athlete shows use outside sporting context / out of competition and not performance-related).
Source: Lei 81/2021 [decreto] art. 77 n.ºs 5–6 (vigor 1900-01-01) -/
def faultAfterRebuttal (specific rebutted adopProvesIntent : Bool) : Bool :=
  if specific then adopProvesIntent else !rebutted

theorem presumption_specific_le (rebutted provesIntent : Bool) :
    (r77 (faultAfterRebuttal true rebutted false)).hi ≤
      (r77 (faultAfterRebuttal false rebutted provesIntent)).hi := by
  cases rebutted <;> cases provesIntent <;> decide

/-- Source: Lei 81/2021 [decreto] art. 79 n.º 1 a)–d) (vigor 1900-01-01)
"a) … 4 anos; b) … 2 anos, no caso de falta sem justificação válida … negligência; c) … 2 a 4 anos …
circunstâncias excecionais; d) Advertência a 2 anos … praticantes desportivos recreativos ou …
protegidos." -/
def r79_1 : Fin 4 → Rng
  | 0 => ⟨yr 4, yr 4⟩
  | 1 => ⟨yr 2, yr 2⟩
  | 2 => ⟨yr 2, yr 4⟩
  | 3 => ⟨0, yr 2⟩

/-- Source: Lei 81/2021 [decreto] art. 79 n.º 2 a)–b) (vigor 1900-01-01)
"a) 2 anos, quando … altere de forma reiterada o seu formulário de localização …; b) 1 a 2 anos,
nos restantes casos." -/
def r79_2 (reiterated : Bool) : Rng := if reiterated then ⟨yr 2, yr 2⟩ else ⟨yr 1, yr 2⟩

/-- Source: Lei 81/2021 [decreto] art. 79 n.º 3 (vigor 1900-01-01) "de 1 a 2 anos". -/
def r79_3 : Rng := ⟨yr 1, yr 2⟩

/-- Source: Lei 81/2021 [decreto] art. 79 n.º 4 (vigor 1900-01-01) "de 2 a 25 anos". -/
def r79_4 : Rng := ⟨yr 2, yr 25⟩

/-- Source: Lei 81/2021 [decreto] art. 79 n.º 6 (vigor 1900-01-01) "de 4 até 25 anos" (crime of
art. 59). Same frame: art. 80 n.º 6. -/
def r79_6 : Rng := ⟨yr 4, yr 25⟩

/-- Other persons. Source: Lei 81/2021 [decreto] art. 80 n.ºs 1–3, 5 (vigor 1900-01-01):
n.º 1 "2 a 4 anos"; n.º 2 a) "4 anos", b) "2 anos"; n.º 3 "1 a 2 anos"; n.º 5 "2 a 25 anos". -/
def r80_1 : Rng := ⟨yr 2, yr 4⟩
def r80_2 (intent : Bool) : Rng := if intent then ⟨yr 4, yr 4⟩ else ⟨yr 2, yr 2⟩
def r80_3 : Rng := ⟨yr 1, yr 2⟩
def r80_5 : Rng := ⟨yr 2, yr 25⟩

/-- Maximum first-violation period for an athlete under reading C (h not applicable to athletes). -/
def athleteMax : Al → Nat
  | .a | .b | .c | .g => (r77 true).hi
  | .d | .e => (r79_1 0).hi
  | .f => (r79_2 false).hi
  | .j => r79_3.hi
  | .i | .k | .l | .m | .n => r79_4.hi
  | .h => 0

/-- Maximum first-violation period for another person (art. 80). -/
def otherMax : Al → Nat
  | .e => r80_1.hi
  | .h => (r80_2 true).hi
  | .j => r80_3.hi
  | .i | .k | .l | .m | .n => r80_5.hi
  | _ => 0

/-- Art. 86 n.º 1: aggravation "por um período adicional de até 2 anos", "com exceção das previstas
nas alíneas h), k), l), m) e n)".
Source: Lei 81/2021 [decreto] art. 86 n.º 1 (vigor 1900-01-01) -/
def aggEligible : Al → Bool
  | .h | .k | .l | .m | .n => false
  | _ => true

def aggMax : Nat := yr 2

def maxWithAgg (base : Al → Nat) (x : Al) : Nat :=
  base x + (if aggEligible x then aggMax else 0)

theorem first_max_le_25 : ∀ x, athleteMax x ≤ y25 ∧ otherMax x ≤ y25 := by
  intro x; cases x <;> decide

theorem agg_over_25_iff : ∀ x : Al,
    (y25 < maxWithAgg athleteMax x ↔ x = .i) ∧ (y25 < maxWithAgg otherMax x ↔ x = .i) := by
  intro x; cases x <;> decide

/-- Admissible aggravated period (∀): base in frame plus aggravation ≤ 2 years, only if eligible. -/
theorem aggravated_bound (base : Al → Nat) (x : Al) (s add : Nat) (hs : s ≤ base x)
    (ha : add ≤ (if aggEligible x then aggMax else 0)) : s + add ≤ maxWithAgg base x := by
  unfold maxWithAgg; omega

/-! ## Art. 81.º — multiple violations -/

/-- Literal art. 81 n.º 1: "a mais gravosa" of a) 6 months and b) a period "compreendida entre a
soma do período … na primeira violação …, acrescido do período … na segunda violação, … como se de uma
primeira violação se tratasse, e o dobro do período … aplicável na segunda violação".
Source: Lei 81/2021 [decreto] art. 81 n.º 1 a)–b) (vigor 1900-01-01) -/
def SecondLit (p1 p2 s : Nat) : Prop := ∃ x, p1 + p2 ≤ x ∧ x ≤ 2 * p2 ∧ s = max 6 x

/-- Reading B: the range between the two endpoints in whichever order. -/
def SecondB (p1 p2 s : Nat) : Prop :=
  ∃ x, min (p1 + p2) (2 * p2) ≤ x ∧ x ≤ max (p1 + p2) (2 * p2) ∧ s = max 6 x

theorem second_lit_nonempty_iff (p1 p2 : Nat) : (∃ s, SecondLit p1 p2 s) ↔ p1 ≤ p2 := by
  constructor
  · rintro ⟨s, x, h1, h2, _⟩; omega
  · intro h; exact ⟨max 6 (p1 + p2), p1 + p2, Nat.le_refl _, by omega, rfl⟩

theorem second_lit_empty_48_24 : ¬ ∃ s, SecondLit (yr 4) (yr 2) s := by
  rw [second_lit_nonempty_iff]; decide

theorem secondB_nonempty (p1 p2 : Nat) : ∃ s, SecondB p1 p2 s :=
  ⟨max 6 (min (p1 + p2) (2 * p2)), _, Nat.le_refl _, by omega, rfl⟩

theorem secondB_eq_lit_of_le (p1 p2 s : Nat) (h : p1 ≤ p2) : SecondB p1 p2 s ↔ SecondLit p1 p2 s := by
  constructor
  · rintro ⟨x, h1, h2, h3⟩; exact ⟨x, by omega, by omega, h3⟩
  · rintro ⟨x, h1, h2, h3⟩; exact ⟨x, by omega, by omega, h3⟩

theorem secondB_escalates (p1 p2 s : Nat) (h : SecondB p1 p2 s) : p2 ≤ s ∧ 6 ≤ s := by
  obtain ⟨x, h1, h2, rfl⟩ := h; omega

theorem secondB_lo_mono (p1 p2 q1 q2 : Nat) (h1 : p1 ≤ q1) (h2 : p2 ≤ q2) :
    min (p1 + p2) (2 * p2) ≤ min (q1 + q2) (2 * q2) := by omega

/-- Third violation. Source: Lei 81/2021 [decreto] art. 81 n.ºs 3–4 (vigor 1900-01-01)
"3 - Tratando-se de terceira infração, … 25 anos. 4 - … se a terceira violação envolver … alíneas f)
e j) do n.º 2 e no n.º 3 do artigo 5.º, … 8 a 25 anos." -/
def Third (x : Al) (t : Nat) : Prop :=
  if x = .f ∨ x = .j then yr 8 ≤ t ∧ t ≤ y25 else t = y25

theorem third_le_25 (x : Al) (t : Nat) (h : Third x t) : t ≤ y25 := by
  unfold Third at h; split at h <;> simp [y25] at * <;> omega

theorem second_exceeds_third (p1 p2 s : Nat) (x : Al) (t : Nat)
    (hp : y25 < p1 + p2) (hs : SecondB p1 p2 s) (ht : Third x t) (hle : p1 ≤ p2) : t < s := by
  have := third_le_25 x t ht
  obtain ⟨y, h1, h2, rfl⟩ := hs
  simp [y25] at *; omega

/-- With first-violation frames actually available (4 years for a), 25 years for m)), every
admissible second sanction exceeds every third sanction. -/
theorem second_exceeds_third_attainable :
    (r77 true).mem (yr 4) ∧ r79_4.mem (yr 25) ∧
    ∀ s x t, SecondLit (yr 4) (yr 25) s → Third x t → t < s ∧ yr 29 ≤ s := by
  refine ⟨by decide, by decide, ?_⟩
  intro s x t hs ht
  have h3 := third_le_25 x t ht
  obtain ⟨y, h1, h2, rfl⟩ := hs
  simp [yr, y25] at *; omega

/-- A recorded violation for the purpose of art. 81. -/
structure Viol where
  date : Date
  noFault : Bool        -- art. 81 n.º 6
  recreational : Bool   -- art. 81 n.º 9 (art. 77 n.º 3)
  notified : Bool       -- art. 81 n.º 10 (notified, or reasonable efforts made)
  deriving DecidableEq, Repr

/-- "dentro de um intervalo de tempo de 10 anos". Source: Lei 81/2021 [decreto] art. 81 n.º 5
(vigor 1900-01-01). Adding 10 years to a date adds 100000 to its key. -/
def within10 (d1 d2 : Date) : Bool := d1.key ≤ d2.key && d2.key ≤ d1.key + 100000

/-- A prior violation counts. Source: Lei 81/2021 [decreto] art. 81 n.ºs 5, 6, 9, 10
(vigor 1900-01-01). -/
def counts (t : Date) (v : Viol) : Bool :=
  !v.noFault && !v.recreational && v.notified && within10 v.date t

/-- 1 = first, 2 = second, ≥ 3 = third violation. -/
def ordinal (priors : List Viol) (t : Date) : Nat := 1 + (priors.filter (counts t)).length

theorem ordinal_append_mono (ps qs : List Viol) (t : Date) :
    ordinal ps t ≤ ordinal (ps ++ qs) t := by
  simp [ordinal, List.filter_append]

theorem ordinal_noFault_irrelevant (ps : List Viol) (v : Viol) (t : Date) (h : v.noFault = true) :
    ordinal (v :: ps) t = ordinal ps t := by
  simp [ordinal, counts, h]

theorem ordinal_recreational_irrelevant (ps : List Viol) (v : Viol) (t : Date)
    (h : v.recreational = true) : ordinal (v :: ps) t = ordinal ps t := by
  simp [ordinal, counts, h]

theorem ordinal_le (ps : List Viol) (t : Date) : ordinal ps t ≤ 1 + ps.length := by
  have := List.length_filter_le (counts t) ps
  unfold ordinal; omega

/-- Limitation of disciplinary procedure: "não pode ser iniciado quando tenham decorrido 10 anos".
Source: Lei 81/2021 [decreto] art. 56 n.º 3 (vigor 1900-01-01); same 10 years for contraordenações,
n.º 2. -/
def discOpen (v t : Date) : Bool := t.key < v.key + 100000

theorem discOpen_antitone (v t t' : Date) (h : t.key ≤ t'.key) :
    discOpen v t' = true → discOpen v t = true := by
  simp [discOpen]; omega

/-- Unnotified repeat violations. Source: Lei 81/2021 [decreto] art. 81 n.º 11 (vigor 1900-01-01)
"as violações são consideradas como uma única violação, sendo aplicada a sanção … mais gravosa". -/
def total81_11 (s1 s2 : Nat) : Nat := max s1 s2

/-- Source: Lei 81/2021 [decreto] art. 81 n.º 13 (vigor 1900-01-01) "violação adicional … antes da
notificação da primeira violação, … pelo menos 12 meses antes ou depois … como se … fosse uma primeira
violação autónoma … cumprido consecutivamente". -/
def applies81_13 (gapMonths : Nat) : Bool := 12 ≤ gapMonths
def total81_13 (s1 s2 : Nat) : Nat := s1 + s2

/-- n.º 13 as lex specialis over n.º 11. -/
def totalUnnotified (gap s1 s2 : Nat) : Nat :=
  if applies81_13 gap then total81_13 s1 s2 else total81_11 s1 s2

theorem unnotified_conflict (gap s1 s2 : Nat) (hg : 12 ≤ gap) (h1 : 0 < s1) (h2 : 0 < s2) :
    applies81_13 gap = true ∧ total81_11 s1 s2 < total81_13 s1 s2 := by
  simp [applies81_13, total81_11, total81_13]; omega

theorem unnotified_cliff (s1 s2 : Nat) :
    totalUnnotified 12 s1 s2 = totalUnnotified 11 s1 s2 + min s1 s2 := by
  simp [totalUnnotified, applies81_13, total81_11, total81_13]; omega

/-! ## Art. 83.º — elimination and reduction -/

/-- Source: Lei 81/2021 [decreto] art. 83 n.º 1 (vigor 1900-01-01) "pode eliminar o seu período de
suspensão se provar que não teve culpa". -/
def noFaultPeriod : Nat := 0

/-- NSF for specific substances / contaminated products / protected or recreational athletes:
"no mínimo, uma advertência … e, no máximo, uma suspensão, por um período de 2 anos".
Source: Lei 81/2021 [decreto] art. 83 n.ºs 2–4 (vigor 1900-01-01) -/
def nsfSpecific : Rng := ⟨0, yr 2⟩

/-- Art. 83 n.º 5, cumulative reading: "não podendo … ser inferior a metade … e, nos casos em que o
período … corresponderia a 25 anos, … nunca pode ser inferior a 8 anos".
Source: Lei 81/2021 [decreto] art. 83 n.º 5 (vigor 1900-01-01) -/
def nsfOK_A (p r : Nat) : Prop := r ≤ p ∧ p ≤ 2 * r ∧ (p = y25 → yr 8 ≤ r)

/-- Art. 83 n.º 5, exception reading (the 8-year floor replaces the ½ floor at 25 years). -/
def nsfOK_B (p r : Nat) : Prop := r ≤ p ∧ (if p = y25 then yr 8 ≤ r else p ≤ 2 * r)

def nsfFloorA (p : Nat) : Nat := (p + 1) / 2
def nsfFloorB (p : Nat) : Nat := if p = y25 then yr 8 else (p + 1) / 2

theorem nsfA_clause_redundant (p r : Nat) (h : p ≤ 2 * r) : p = y25 → yr 8 ≤ r := by
  intro hp; subst hp; simp [y25, yr] at *; omega

theorem nsfOK_A_iff (p r : Nat) : nsfOK_A p r ↔ nsfFloorA p ≤ r ∧ r ≤ p := by
  unfold nsfOK_A nsfFloorA
  constructor
  · rintro ⟨h1, h2, _⟩; omega
  · rintro ⟨h1, h2⟩; refine ⟨h2, by omega, nsfA_clause_redundant p r (by omega)⟩

theorem nsfOK_B_iff (p r : Nat) : nsfOK_B p r ↔ nsfFloorB p ≤ r ∧ r ≤ p := by
  unfold nsfOK_B nsfFloorB
  split <;> constructor <;> (try rintro ⟨h1, h2⟩) <;> (try constructor) <;> omega

theorem nsfFloorA_mono (p q : Nat) (h : p ≤ q) : nsfFloorA p ≤ nsfFloorA q := by
  unfold nsfFloorA; omega

theorem nsfFloorB_not_mono : nsfFloorB 299 > nsfFloorB y25 ∧ nsfFloorB 299 = 150 ∧
    ∀ p, 193 ≤ p → p < y25 → nsfFloorB y25 < nsfFloorB p := by
  refine ⟨by decide, by decide, ?_⟩
  intro p h1 h2
  simp [nsfFloorB, y25, yr] at *; split <;> omega

/-- Substantial assistance, art. 83 n.º 8: "a suspensão não pode ser superior a três quartos do
período de suspensão que seria aplicável e, caso esse período, em condições normais, seja de 25 anos,
deve ser garantido um período de suspensão de, pelo menos, 8 anos". `r` = period actually served.
Source: Lei 81/2021 [decreto] art. 83 n.º 8 (vigor 1900-01-01) -/
def saOK_eq (p r : Nat) : Prop := r ≤ p ∧ p ≤ 4 * r ∧ (p = y25 → yr 8 ≤ r)

/-- Reading "at least 25 years" (relevant after art. 81 n.º 1, which can exceed 25 years). -/
def saOK_ge (p r : Nat) : Prop := r ≤ p ∧ p ≤ 4 * r ∧ (y25 ≤ p → yr 8 ≤ r)

def saFloorEq (p : Nat) : Nat := if p = y25 then yr 8 else (p + 3) / 4
def saFloorGe (p : Nat) : Nat := if y25 ≤ p then max (yr 8) ((p + 3) / 4) else (p + 3) / 4

theorem saOK_eq_iff (p r : Nat) : saOK_eq p r ↔ saFloorEq p ≤ r ∧ r ≤ p := by
  unfold saOK_eq saFloorEq
  split <;> simp_all [y25, yr] <;> omega

theorem saOK_ge_iff (p r : Nat) : saOK_ge p r ↔ saFloorGe p ≤ r ∧ r ≤ p := by
  unfold saOK_ge saFloorGe
  split <;> simp_all [y25, yr] <;> omega

theorem sa_clause_binding : y25 ≤ 4 * 75 ∧ ¬ saOK_eq y25 75 := by
  refine ⟨by decide, ?_⟩; rintro ⟨_, _, h⟩; simp [y25, yr] at h

theorem saFloorEq_not_mono : saFloorEq 301 < saFloorEq y25 ∧ saFloorEq 301 = 76 := by decide

theorem saFloorGe_mono (p q : Nat) (h : p ≤ q) : saFloorGe p ≤ saFloorGe q := by
  unfold saFloorGe; split <;> split <;> simp [y25, yr] at * <;> omega

/-- Art. 83 n.º 18: "pode ser reduzido ou suspenso até ao limite de um quarto do período de
suspensão aplicável". Reading A: reduced *by* at most a quarter. Reading B: reduced *down to* a
quarter. Source: Lei 81/2021 [decreto] art. 83 n.º 18 (vigor 1900-01-01) -/
def mult18A (p r : Nat) : Prop := r ≤ p ∧ 3 * p ≤ 4 * r
def mult18B (p r : Nat) : Prop := r ≤ p ∧ p ≤ 4 * r

instance (p r : Nat) : Decidable (mult18B p r) := inferInstanceAs (Decidable (_ ∧ _))

/-- Under reading A, having several grounds (n.º 18) is strictly worse than substantial assistance
alone (n.º 8): the minimal n.º 8 outcome is forbidden by n.º 18. -/
theorem mult18A_anti (p : Nat) (hp : 2 ≤ p) : saOK_eq p (saFloorEq p) ∧ ¬ mult18A p (saFloorEq p) := by
  constructor
  · rw [saOK_eq_iff]; unfold saFloorEq; split <;> simp_all [y25, yr] <;> omega
  · rintro ⟨_, h⟩; unfold saFloorEq at h; split at h <;> simp_all [y25, yr] <;> omega

theorem mult18B_le_sa (p r : Nat) : saOK_eq p r → mult18B p r := by
  rintro ⟨h1, h2, _⟩; exact ⟨h1, h2⟩

theorem mult18B_undercuts_8y : mult18B y25 75 ∧ ¬ saOK_eq y25 75 :=
  ⟨by decide, sa_clause_binding.2⟩

/-- Order of application, art. 83 n.º 17: first n.ºs 2–5 and arts. 77–80, then n.ºs 6–14 (with the
n.º 18 limit). Composition never goes below ⅛ of the base.
Source: Lei 81/2021 [decreto] art. 83 n.ºs 17–18 (vigor 1900-01-01) -/
theorem compose_floor (p r1 r2 : Nat) (h1 : nsfOK_A p r1) (h2 : mult18B r1 r2) : p ≤ 8 * r2 ∧ r2 ≤ p := by
  obtain ⟨a1, a2, _⟩ := h1; obtain ⟨b1, b2⟩ := h2; omega

/-- Substantial assistance where "condições normais" is measured on a separately given period. -/
def saOK_normal (pNormal pApplic r : Nat) : Prop :=
  r ≤ pApplic ∧ pApplic ≤ 4 * r ∧ (pNormal = y25 → yr 8 ≤ r)

theorem compose_loses_8y :
    nsfOK_A y25 150 ∧ saOK_eq 150 38 ∧ saOK_normal 150 150 38 ∧ 38 < yr 8 := by
  refine ⟨?_, ?_, ?_, by decide⟩ <;> simp [nsfOK_A, saOK_eq, saOK_normal, y25, yr]

theorem compose_normal_keeps_8y (r1 r2 : Nat) (h1 : nsfOK_A y25 r1) (h2 : saOK_normal y25 r1 r2) :
    yr 8 ≤ r2 ∧ r2 ≤ y25 := by
  obtain ⟨a1, _, _⟩ := h1; obtain ⟨b1, _, b3⟩ := h2; exact ⟨b3 rfl, by omega⟩

/-- Early admission before notification: "pode ser reduzido até um limite máximo de metade".
Source: Lei 81/2021 [decreto] art. 83 n.º 15 (vigor 1900-01-01) -/
def admitOK (p r : Nat) : Prop := r ≤ p ∧ p ≤ 2 * r

/-- Prompt admission: "período de suspensão de 4 ou mais anos … no prazo máximo de 20 dias …
redução de 1 ano …, não sendo admitida ulterior redução".
Source: Lei 81/2021 [decreto] art. 83 n.º 16 (vigor 1900-01-01) -/
def finalPrompt (p : Nat) : Nat := if yr 4 ≤ p then p - yr 1 else p

theorem prompt_cliff : finalPrompt 48 < finalPrompt 47 := by decide

theorem prompt_not_mono (p : Nat) (h1 : 37 ≤ p) (h2 : p < yr 4) : finalPrompt (yr 4) < finalPrompt p := by
  unfold finalPrompt; simp only [yr] at *; split <;> split <;> omega

theorem prompt_within_quarter (p : Nat) (h : yr 4 ≤ p) : 3 * p ≤ 4 * finalPrompt p := by
  simp [finalPrompt, yr] at *; split <;> omega

theorem prompt_ge_admit_floor (p : Nat) (h : yr 4 ≤ p) : admitOK p (finalPrompt p) := by
  simp [admitOK, finalPrompt, yr] at *; split <;> omega

/-- NSF for a specific substance is never more severe than NSF in a 4-year non-specific case. -/
theorem specific_le_nonspecific (r r' : Nat) (h : nsfSpecific.mem r) (h' : nsfOK_A (yr 4) r') : r ≤ r' := by
  obtain ⟨_, h2⟩ := h; obtain ⟨_, h3, _⟩ := h'; simp [nsfSpecific, yr] at *; omega

/-- Case resolution agreement: "deve ser de, pelo menos, metade do período acordado".
Source: Lei 81/2021 [decreto] art. 85 n.º 2 (vigor 1900-01-01) -/
def res85OK (agreed served : Nat) : Prop := served ≤ agreed ∧ agreed ≤ 2 * served

theorem res85_after_nsf (p r1 r2 : Nat) (h1 : nsfOK_A p r1) (h2 : res85OK r1 r2) : p ≤ 4 * r2 := by
  obtain ⟨_, a, _⟩ := h1; obtain ⟨_, b⟩ := h2; omega

/-! ## Arts. 47, 79 n.º 5, 80 n.º 4, 87, 88 — running of the period -/

/-- Breach of a suspension, art. 79 n.º 5 / art. 80 n.º 4: "será iniciada a contagem do período de
suspensão inicialmente imposto desde a data da violação do período de suspensão".
Source: Lei 81/2021 [decreto] art. 79 n.º 5; art. 80 n.º 4 (vigor 1900-01-01) -/
def endRestart (P v : Nat) : Nat := v + P

/-- Art. 88 n.º 7: "um novo período de suspensão de duração igual ao período original … é
adicionado no final do período original"; n.º 8: may be reduced (new period `N ≤ P`).
Source: Lei 81/2021 [decreto] art. 88 n.ºs 7–8 (vigor 1900-01-01) -/
def endAppend (s P N : Nat) : Nat := s + P + N

theorem restart_lt_append (s P v : Nat) (h2 : v < s + P) :
    endRestart P v < endAppend s P P := by
  simp [endRestart, endAppend]; omega

theorem append_reduced_eq_restart (s P v N : Nat) (h1 : s ≤ v) :
    endAppend s P N = endRestart P v ↔ N = v - s := by
  simp [endAppend, endRestart]; omega

/-- Credit for provisional suspension: deducted only if respected.
Source: Lei 81/2021 [decreto] art. 87 n.º 2; art. 47 n.ºs 8–9; art. 88 n.º 10 (vigor 1900-01-01) -/
def remaining (P served : Nat) (respected : Bool) : Nat := P - (if respected then served else 0)

theorem respect_never_worse (P served : Nat) : remaining P served true ≤ remaining P served false := by
  simp [remaining]

/-- New period after a final one: "só ocorre no primeiro dia após o final do período de suspensão
em curso". Unit: days (unlike the month-valued sanction periods elsewhere).
Source: Lei 81/2021 [decreto] art. 87 n.º 6 (vigor 1900-01-01) -/
def nextStart (curEnd : Nat) : Nat := curEnd + 1

theorem consecutive_total (s P Q : Nat) : nextStart (s + P) + Q = s + P + Q + 1 := by
  simp [nextStart]; omega

/-- Return to training: "durante os últimos dois meses … ou no último quarto …, consoante o que
seja menor". The quarter is rounded down to whole months (conservative modelling choice).
Source: Lei 81/2021 [decreto] art. 88 n.º 4 (vigor 1900-01-01) -/
def trainWindow (p : Nat) : Nat := min 2 (p / 4)

theorem train_window_le_quarter (p : Nat) : 4 * trainWindow p ≤ p := by
  unfold trainWindow; omega

theorem train_window_two (p : Nat) (h : 8 ≤ p) : trainWindow p = 2 := by
  unfold trainWindow; omega

/-- Local events allowed "após cumprir 4 anos" for periods "superior a 4 anos".
Source: Lei 81/2021 [decreto] art. 88 n.º 3 (vigor 1900-01-01) -/
def localEventsFrom (p : Nat) : Option Nat := if yr 4 < p then some (yr 4) else none

theorem local_before_training (p : Nat) (h : 50 ≤ p) :
    localEventsFrom p = some (yr 4) ∧ yr 4 ≤ p - trainWindow p := by
  simp [localEventsFrom, trainWindow, yr] at *; omega

/-- Opposition to a provisional suspension: defence within 10 days of notification, decision within
10 days of receipt of the defence.
Source: Lei 81/2021 [decreto] art. 47 n.ºs 6–7 (vigor 1900-01-01) -/
def provDecisionBy (defence : Nat) : Nat := defence + 10

theorem prov_decision_le (notif defence : Nat) (h : defence ≤ notif + 10) :
    provDecisionBy defence ≤ notif + 20 := by
  simp [provDecisionBy]; omega

/-- Appeal deadlines (days). Source: Lei 81/2021 [decreto] art. 76 n.º 1 ("no prazo de 10 dias")
and n.º 7 a)–b) ("o que ocorrer por último": 21 dias após o termo do prazo de recurso para qualquer
das outras partes; 21 dias após a receção … da documentação completa") (vigor 1900-01-01) -/
def partyDeadline (notif : Nat) : Nat := notif + 10
def amaDeadline (notif receipt : Nat) : Nat := max (partyDeadline notif + 21) (receipt + 21)

theorem ama_deadline_ge (notif receipt : Nat) :
    notif + 31 ≤ amaDeadline notif receipt ∧ receipt + 21 ≤ amaDeadline notif receipt ∧
    partyDeadline notif < amaDeadline notif receipt := by
  simp [amaDeadline, partyDeadline]; omega

theorem ama_deadline_mono (n n' r r' : Nat) (h1 : n ≤ n') (h2 : r ≤ r') :
    amaDeadline n r ≤ amaDeadline n' r' := by
  simp [amaDeadline, partyDeadline]; omega

/-! ## Crimes (arts. 57–59) against the Código Penal general part -/

/-- Prison frame in months. -/
structure Frame where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

/-- "agravada … nos seus limites mínimo e máximo, em um terço". -/
def agg3 (f : Frame) : Frame := ⟨f.lo * 4 / 3, f.hi * 4 / 3⟩
/-- "agravada, nos seus limites mínimo e máximo, para o dobro". -/
def dbl (f : Frame) : Frame := ⟨2 * f.lo, 2 * f.hi⟩

/-- Source: Lei 81/2021 [decreto] art. 57 n.º 1 (vigor 1900-01-01) "pena de prisão de 1 a 5 anos". -/
def f57 : Frame := ⟨yr 1, yr 5⟩
/-- Source: Lei 81/2021 [decreto] art. 57 n.º 2 (vigor 1900-01-01) "agravada … em um terço". -/
def f57_2 : Frame := agg3 f57
/-- Source: Lei 81/2021 [decreto] art. 58 n.º 1 (vigor 1900-01-01) "6 meses a 3 anos". -/
def f58 : Frame := ⟨6, yr 3⟩
/-- Source: Lei 81/2021 [decreto] art. 58 n.º 2 (vigor 1900-01-01) "para o dobro". -/
def f58_2 : Frame := dbl f58
/-- Source: Lei 81/2021 [decreto] art. 59 n.º 1 (vigor 1900-01-01) "6 meses a 5 anos". -/
def f59 : Frame := ⟨6, yr 5⟩
/-- Source: Lei 81/2021 [decreto] art. 59 n.º 2 (vigor 1900-01-01) "agravada de um terço". -/
def f59_2 : Frame := agg3 f59

/-- Source: DL 48/1995 [corpo] art. 41 n.ºs 1–2 (vigor 2007-09-15) "duração mínima de 1 mês e a
duração máxima de 20 anos" (re-stated locally). -/
def cpMin : Nat := 1
def cpMaxRule : Nat := yr 20

/-- Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01) "Salvo disposição em contrário, a
tentativa só é punível se ao crime consumado respectivo corresponder pena superior a 3 anos de
prisão." (re-stated locally) -/
def attemptDefault (f : Frame) : Bool := yr 3 < f.hi

/-- Explicit clause. Source: Lei 81/2021 [decreto] art. 58 n.º 3 (vigor 1900-01-01) "A tentativa é
punível." -/
def attemptClause58 : Bool := true

theorem clause58_3_needed : attemptDefault f58 = false := by decide
theorem clause58_3_redundant_aggravated : attemptDefault f58_2 = true := by decide
/-- With the explicit clause, attempt under 58.º n.º 1 is punishable. -/
theorem attempt58_punishable : (attemptDefault f58 || attemptClause58) = true := by decide

theorem attempt57_default : attemptDefault f57 = true ∧ attemptDefault f57_2 = true := by decide

theorem crimes_within_cp41 :
    ∀ f ∈ [f57, f57_2, f58, f58_2, f59, f59_2], cpMin ≤ f.lo ∧ f.lo ≤ f.hi ∧ f.hi ≤ cpMaxRule := by
  decide

theorem agg3_dominates (f : Frame) : f.lo ≤ (agg3 f).lo ∧ f.hi ≤ (agg3 f).hi := by
  simp [agg3]; omega

theorem dbl_dominates (f : Frame) : f.lo ≤ (dbl f).lo ∧ f.hi ≤ (dbl f).hi := by
  simp [dbl]; omega

theorem agg3_mono (f g : Frame) (h1 : f.lo ≤ g.lo) (h2 : f.hi ≤ g.hi) :
    (agg3 f).lo ≤ (agg3 g).lo ∧ (agg3 f).hi ≤ (agg3 g).hi := by
  simp [agg3]; omega

/-- Disciplinary floor inversion: supporting an association (59) vs trafficking itself (57 ↔ m)). -/
theorem disc_inversion_59_57 :
    f59.lo < f57.lo ∧ r79_4.lo < r79_6.lo ∧ coversLit .r79_4 .m = true := by decide

/-! ## Coimas (arts. 62–64, 67) against the RGCO -/

/-- Coima frame in half-UC. -/
structure CF where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def CF.mem (c : CF) (n : Nat) : Prop := c.lo ≤ n ∧ n ≤ c.hi

instance (c : CF) (n : Nat) : Decidable (c.mem n) := inferInstanceAs (Decidable (_ ∧ _))

/-- Source: Lei 81/2021 [decreto] art. 63 n.º 3 (vigor 1900-01-01) "leve … entre 5 UC e 19 UC". -/
def leve : CF := ⟨10, 38⟩
/-- Source: Lei 81/2021 [decreto] art. 63 n.º 2 (vigor 1900-01-01) "grave … entre 20 UC e 34 UC". -/
def grave : CF := ⟨40, 68⟩
/-- Source: Lei 81/2021 [decreto] art. 63 n.º 1 (vigor 1900-01-01) "muito grave … entre 35 UC e
98 UC". -/
def muitoGrave : CF := ⟨70, 196⟩

/-- Source: Lei 81/2021 [decreto] art. 63 n.º 4 (vigor 1900-01-01) "elevadas para o dobro nos seus
limites mínimo e máximo". -/
def dblC (c : CF) : CF := ⟨2 * c.lo, 2 * c.hi⟩
/-- Source: Lei 81/2021 [decreto] art. 64 n.º 2 (vigor 1900-01-01) "Tratando-se de negligência, os
limites mínimo e máximo da coima são reduzidos a metade." -/
def negC (c : CF) : CF := ⟨c.lo / 2, c.hi / 2⟩

theorem tiers_partition (n : Nat) (h1 : 5 ≤ n) (h2 : n ≤ 98) :
    (leve.mem (2 * n) ∧ ¬ grave.mem (2 * n) ∧ ¬ muitoGrave.mem (2 * n)) ∨
    (¬ leve.mem (2 * n) ∧ grave.mem (2 * n) ∧ ¬ muitoGrave.mem (2 * n)) ∨
    (¬ leve.mem (2 * n) ∧ ¬ grave.mem (2 * n) ∧ muitoGrave.mem (2 * n)) := by
  simp [CF.mem, leve, grave, muitoGrave]; omega

theorem tiers_negligent_disjoint :
    (negC leve).hi < (negC grave).lo ∧ (negC grave).hi < (negC muitoGrave).lo := by decide

theorem repeat_leve_exceeds_grave : ∀ g, grave.mem g → g < (dblC leve).hi := by
  intro g h; simp [CF.mem, grave, dblC, leve] at *; omega

theorem neg_dbl (c : CF) : negC (dblC c) = c := by
  simp [negC, dblC]

theorem dbl_neg_tiers : ∀ c ∈ [leve, grave, muitoGrave], dblC (negC c) = c := by decide

/-- RGCO default maxima (cents). Source: DL 433/1982 [corpo] art. 17 n.ºs 1–2 (vigor 2002-01-01)
"máximo de (euro) 3740,98" (pessoas singulares); "(euro) 44891,81" (pessoas colectivas); both "Se o
contrário não resultar de lei" (re-stated locally). -/
def rgcoIndMax : Nat := 374098
def rgcoColMax : Nat := 4489181

/-- Maximum in cents, UC `u` in cents. -/
def maxCents (c : CF) (u : Nat) : Nat := c.hi * u / 2

theorem mg_max_exceeds_rgco_individual_iff (u : Nat) :
    rgcoIndMax < maxCents muitoGrave u ↔ 3818 ≤ u := by
  simp [maxCents, muitoGrave, rgcoIndMax]; omega

theorem dbl_mg_within_rgco_collective_iff (u : Nat) :
    maxCents (dblC muitoGrave) u ≤ rgcoColMax ↔ u ≤ 22903 := by
  simp [maxCents, dblC, muitoGrave, rgcoColMax]; omega

/-- Source: Lei 81/2021 [decreto] art. 67 (vigor 1900-01-01) "reverte em 60 % para o Estado e em
40 % para a ADoP" (milli-percent). -/
def shareState : Int := 60000
def shareADoP : Int := 40000

theorem shares_split (x : Int) : scaled x shareState + scaled x shareADoP = scaled x 100000 := by
  unfold scaled shareState shareADoP; omega

end Law.Desporto.Antidopagem
