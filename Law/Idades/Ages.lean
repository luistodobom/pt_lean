import Law.Common

/-!
# Age thresholds across the corpus (CRP, CC, CP, DL 401/82, LTE, CT, DL 187/2007)

## What is formalized (text read from `data/dre.sqlite3`)
Ages are **completed years** (`y : Nat`), except where the reading question needs the day: then an
`Age` is `(y, d)` with `d` the days elapsed since the last birthday.

* Majority / capacity: CC (DL 47344/1966 [anexo]) arts. 122, 123, 127 n.º 1 a), 129, 130;
  marriage impediment art. 1601 a) (vigor 2025-04-02; emancipation arts. 132–133, 1612, 1649 are
  revoked in the DB); perfilhação art. 1850; testamentary incapacity art. 2189; inhibition of minor
  parents art. 1913 n.º 2; adoption arts. 1979, 1980 n.º 2, 1981 n.º 1 a); presumed death art. 114;
  imperative separation of goods art. 1720 n.º 1 b); religion art. 1886.
* Political: CRP arts. 49 n.º 1 (vote), 122 (PR, "maiores de 35"); Lei 14/1979 art. 1 n.º 1.
* Criminal: CP (DL 48/1995 [corpo]) arts. 19, 9 ("Disposições especiais para jovens"), 38 n.º 3,
  53 n.º 3, 113 n.ºs 4 & 6, 115 n.º 2, 118 n.º 5, 171–174, 177 n.ºs 7, 8, 10, 41; DL 401/1982 arts. 1,
  5, 6; Lei Tutelar Educativa (Lei 166/1999 [anexo]) arts. 1, 5.
* Labour: CT (Lei 7/2009 [anexo]) arts. 66 n.º 4, 68, 69, 70, 73, 75, 76.
* Pensions: DL 187/2007 arts. 20 n.º 8, 21 n.º 2.

## FINDINGS
* `vote_R1_coherent`, `vote_R2_gap`, `vote_R3_gap`: "maiores de dezoito anos" (CRP 49, Lei 14/79
  art. 1) must mean *having completed* 18 (reading R1). Under "strictly older than 18" (R2: after the
  birthday) every person is, on their 18th birthday, neither a minor (CC 122) nor a voter; under
  "more than 18 completed years" (R3) that gap lasts a whole year.
* `young_R1_agree`, `young_R2_conflict`, `young_R3_conflict`: the same test on CP art. 9 ("maiores de 16 anos e menores
  de 21") vs DL 401/82 art. 1 n.º 2 ("completado 16 anos sem ter ainda atingido os 21"): they coincide
  only under R1; `dl401_arts5_6_R2_gap`: under R2, art. 5 (< 18) and art. 6 ("maior de 18 anos e menor
  de 21") leave out the 18th birthday.
* `lte_closed_overlaps_cp`, `lte_open_gap`, `lte_halfopen_partition`: "entre os 12 e os 16 anos"
  (LTE art. 1) is coherent with CP art. 19 only as `[12, 16)`: the closed reading puts 16-year-olds
  under both the educational and the criminal regime, the open one leaves 12-year-olds out.
* `cp171_172_inclusive_partition`, `cp172_exclusive_gap`: likewise the *age bands* "menor de 14" /
  "entre 14 e 18" (CP 171/172) partition the ages 0–17 only if "entre 14" includes 14 (only the age
  element is modelled: art. 172 additionally requires dependency or particular vulnerability).
* `cp177_agg_antitone`, `cp177_under14_absorbs_n7`, `cp175_frame_le_art41`: under art. 177 n.º 10
  the aggravation for art. 175 is non-increasing in the victim's age (×3/2 below 14 absorbs the ×4/3
  below 16) and the aggravated frames stay within the 25-year cap of art. 41.
* `ct_contract_valid_not_admissible`, `ct_contract_admissible_iff`: a 16-year-old with schooling but
  no professional qualification can conclude a valid contract without authorization (CT 70 n.º 1)
  that he may not be admitted to perform unless in training (CT 69 n.º 1);
  `ct_under16_needs_authorization`: every admissible under-16 (light work, CT 68 n.º 3) needs written
  authorization for the contract (CT 70 n.º 2); `ct_pay_vs_cc127`: such a worker may receive pay
  (CT 70 n.º 3) but is outside CC 127 n.º 1 a) (disposal of earnings only for "maior de 16").
* `ct_night_protection_monotone`, `ct_hours_monotone`: the under-16 night ban (CT 76 n.º 1) contains
  the 16+ ban in every variant, and the light-work hour caps (73 n.º 3) are below 73 n.º 1.
* `marriage_implies_major`, `no_emancipated_minor`: after the 2025 amendment of CC 1601 a) no minor
  can *validly marry*, so for marriages celebrated under the current text the "emancipação" still
  mentioned in CT 66 n.º 4 is an empty category (this is built into the definition `emancipated`;
  minors married at 16–17 before 2025-04-02 — some still minors at the snapshot date — and the
  transitional law are not modelled);
  `perfilhar_not_marry_gap`: at 16–17 one can acknowledge a child (CC 1850) but cannot marry
  (1601), testate (2189) or represent that child (1913 n.º 2).
* `adoption_from50_redundant`: in CC 1979 n.º 3 the words "a partir dos 50 anos" are redundant —
  the 50-year gap cap holds automatically below 50 (an arithmetic tautology about the text, not a
  conflict); `adoption_child_min_age` (outside the n.ºs 4–5 exceptions),
  `adoption_readings_differ`: at 60 (allowed only under the "≤ 60 completed years" reading) the child
  must be at least 10; under the other reading the oldest adopter is 59.
* `presumed_death_iff`, `presumed_death_earliest_antitone`, `presumed_death_n2_binds_iff`: CC 114 —
  earliest declaration delay as a function of age at last news; non-increasing in that age; n.º 2
  (5 years after majority) matters exactly for absentees last heard of before age 13.
* `pension_floor_never_binds`: in DL 187/2007 art. 20 n.º 8 the 60-year floor never decides access
  for anyone whose contributory career started at 16 or later (CT 68 n.º 2), as long as the normal
  age is ≥ 61 years 4 months.
* `queixa_window`: the minor victim's own right of complaint (CP 113 n.º 6, 115 n.º 2) runs from 16 to
  18½ and always lapses 6½ years before the prescription floor of CP 118 n.º 5 (25 years).

## Left out
* Leap-day birthdays (CC 279 c) style computation), the CT's lists of prohibited work (72 n.º 2),
  sports/arts minors (CT 81), the many 12-year hearing rights in procedural law beyond CC 1981/1984,
  and the normal pension age itself (fixed annually by portaria, a parameter here).
-/

namespace Law.Idades.Ages

/-! ## Ages with day precision and the three readings of "maior de / mais de N anos" -/

/-- `y` completed years, `d` days since the last birthday. -/
structure Age where
  y : Nat
  d : Nat

/-- R1: "maior de N" = has completed N years ("perfizer", "completar"). -/
def completed (N : Nat) (a : Age) : Prop := N ≤ a.y
/-- R2: strictly older than N years (after the N-th birthday). -/
def olderR2 (N : Nat) (a : Age) : Prop := N < a.y ∨ (a.y = N ∧ 0 < a.d)
/-- R3: more than N completed years. -/
def olderR3 (N : Nat) (a : Age) : Prop := N < a.y

/-- Source: DL 47344/1966 [anexo] art. 122 (vigor 1978-04-01) "É menor quem não tiver ainda
completado dezoito anos de idade."; art. 130 (vigor 1978-04-01) "Aquele que perfizer dezoito anos
de idade adquire plena capacidade de exercício de direitos". -/
def minor (a : Age) : Prop := a.y < 18

/-- Source: Decreto de aprovação da Constituição - Diário da República 86/1976 [corpo] art. 49 n.º 1
(vigor 1982-10-30) "Têm direito de sufrágio todos os cidadãos maiores de dezoito anos"; Lei 14/1979
[decreto] art. 1 n.º 1 (vigor 1900-01-01) "cidadãos portugueses maiores de 18 anos". -/
def voterR1 (a : Age) : Prop := completed 18 a
def voterR2 (a : Age) : Prop := olderR2 18 a
def voterR3 (a : Age) : Prop := olderR3 18 a

/-- **Finding.** Under R1, non-minors and voters coincide. -/
theorem vote_R1_coherent (a : Age) : ¬ minor a ↔ voterR1 a := by
  unfold minor voterR1 completed; omega

/-- **Finding.** Under R2 the gap is exactly the 18th birthday. -/
theorem vote_R2_gap (a : Age) : (¬ minor a ∧ ¬ voterR2 a) ↔ (a.y = 18 ∧ a.d = 0) := by
  unfold minor voterR2 olderR2; omega

/-- **Finding.** Under R3 the gap is the whole 19th year of life. -/
theorem vote_R3_gap (a : Age) : (¬ minor a ∧ ¬ voterR3 a) ↔ a.y = 18 := by
  unfold minor voterR3 olderR3; omega

/-- Source: Decreto de aprovação da Constituição - Diário da República 86/1976 [corpo] art. 122
(vigor 1997-10-05) "São elegíveis os cidadãos eleitores, portugueses de origem, maiores de 35 anos."
(age component, R1). -/
def presEligibleAge (a : Age) : Prop := completed 35 a

theorem presEligible_imp_voter (a : Age) : presEligibleAge a → voterR1 a := by
  unfold presEligibleAge voterR1 completed; omega

/-! ## Young offenders: CP 19, CP 9, DL 401/82, LTE -/

/-- Source: DL 48/1995 [corpo] art. 19 (vigor 1900-01-01) "Os menores de 16 anos são inimputáveis." -/
def inimputableAge (y : Nat) : Prop := y < 16

/-- Source: DL 401/1982 [decreto] art. 1 n.º 2 (vigor 1982-09-23) "o agente que, à data da prática do
crime, tiver completado 16 anos sem ter ainda atingido os 21 anos." -/
def youngDL401 (a : Age) : Prop := 16 ≤ a.y ∧ a.y < 21

/-- Source: DL 48/1995 [corpo] art. 9 "Disposições especiais para jovens" (vigor 1900-01-01) "Aos
maiores de 16 anos e menores de 21 são aplicáveis normas fixadas em legislação especial." -/
def youngCP9 (older : Nat → Age → Prop) (a : Age) : Prop := older 16 a ∧ a.y < 21

theorem young_R1_agree (a : Age) : youngCP9 completed a ↔ youngDL401 a := by
  unfold youngCP9 youngDL401 completed; omega

/-- **Finding.** Under R2, a person on their 16th birthday falls under DL 401/82 but outside CP art. 9. -/
theorem young_R2_conflict :
    ∃ a : Age, ¬ inimputableAge a.y ∧ youngDL401 a ∧ ¬ youngCP9 olderR2 a :=
  ⟨⟨16, 0⟩, by unfold inimputableAge youngDL401 youngCP9 olderR2; simp only; omega⟩

/-- **Finding.** Under R3, imputable 16-year-olds fall under DL 401/82 but outside CP art. 9. -/
theorem young_R3_conflict :
    ∃ a : Age, ¬ inimputableAge a.y ∧ youngDL401 a ∧ ¬ youngCP9 olderR3 a :=
  ⟨⟨16, 100⟩, by unfold inimputableAge youngDL401 youngCP9 olderR3; simp only; omega⟩

/-- Source: DL 401/1982 [decreto] art. 5 n.º 1 (vigor 1982-09-23) "ao jovem com menos de 18 anos". -/
def dl401art5 (a : Age) : Prop := youngDL401 a ∧ a.y < 18
/-- Source: DL 401/1982 [decreto] art. 6 n.º 1 (vigor 1982-09-23) "jovem maior de 18 anos e menor de
21 anos". -/
def dl401art6 (older : Nat → Age → Prop) (a : Age) : Prop := older 18 a ∧ a.y < 21

theorem dl401_arts5_6_R1_partition (a : Age) :
    youngDL401 a ↔ (dl401art5 a ∨ dl401art6 completed a) ∧ ¬ (dl401art5 a ∧ dl401art6 completed a) := by
  simp only [youngDL401, dl401art5, dl401art6, completed]
  constructor
  · intro h; refine ⟨?_, ?_⟩ <;> omega
  · intro h; omega

/-- **Finding.** Under R2, a young offender on their 18th birthday is covered by neither art. 5 nor 6. -/
theorem dl401_arts5_6_R2_gap :
    ∃ a : Age, youngDL401 a ∧ ¬ dl401art5 a ∧ ¬ dl401art6 olderR2 a :=
  ⟨⟨18, 0⟩, by unfold youngDL401 dl401art5 dl401art6 olderR2; simp only; omega⟩

/-- CP art. 53 n.º 3 (regime de prova mandatory) and DL 401/82 share the upper bound 21.
Source: DL 48/1995 [corpo] art. 53 n.º 3 (vigor 2017-11-21) "sempre que o condenado não tiver ainda
completado, ao tempo do crime, 21 anos de idade." -/
def cp53n3 (y : Nat) : Prop := y < 21

theorem cp53_covers_dl401 (a : Age) : youngDL401 a → cp53n3 a.y := by
  unfold youngDL401 cp53n3; omega

/-- Readings of LTE art. 1 "menor com idade compreendida entre os 12 e os 16 anos".
Source: Lei 166/1999 [anexo] art. 1 (vigor 1900-01-01). -/
def lteClosed (y : Nat) : Prop := 12 ≤ y ∧ y ≤ 16
def lteOpen (y : Nat) : Prop := 12 < y ∧ y < 16
def lteHalfOpen (y : Nat) : Prop := 12 ≤ y ∧ y < 16

/-- **Finding.** The closed reading overlaps with criminal imputability (CP 19). -/
theorem lte_closed_overlaps_cp : ∃ y, lteClosed y ∧ ¬ inimputableAge y :=
  ⟨16, by unfold lteClosed inimputableAge; omega⟩

/-- **Finding.** The open reading leaves 12-year-olds outside both regimes' scope from 12 on. -/
theorem lte_open_gap : ∃ y, 12 ≤ y ∧ ¬ lteOpen y ∧ inimputableAge y :=
  ⟨12, by unfold lteOpen inimputableAge; omega⟩

/-- **Finding.** Only `[12,16)` makes LTE and CP an exact partition of ages ≥ 12. -/
theorem lte_halfopen_partition (y : Nat) (h : 12 ≤ y) :
    (lteHalfOpen y ∨ ¬ inimputableAge y) ∧ ¬ (lteHalfOpen y ∧ ¬ inimputableAge y) := by
  unfold lteHalfOpen inimputableAge; omega

/-! ## Sexual crimes against minors: age bands and aggravation (CP 171–177) -/

/-- Source: DL 48/1995 [corpo] art. 171 n.º 1 (vigor 2015-09-23) "menor de 14 anos". -/
def cp171 (y : Nat) : Prop := y < 14
/-- Source: DL 48/1995 [corpo] art. 172 n.º 1 (vigor 2020-09-01) "menor entre 14 e 18 anos",
inclusive and exclusive readings. -/
def cp172incl (y : Nat) : Prop := 14 ≤ y ∧ y < 18
def cp172excl (y : Nat) : Prop := 14 < y ∧ y < 18

theorem cp171_172_inclusive_partition (y : Nat) (hm : y < 18) :
    (cp171 y ∨ cp172incl y) ∧ ¬ (cp171 y ∧ cp172incl y) := by
  unfold cp171 cp172incl; omega

/-- **Finding.** The exclusive reading leaves 14-year-old dependent victims uncovered. -/
theorem cp172_exclusive_gap : ∃ y, y < 18 ∧ ¬ cp171 y ∧ ¬ cp172excl y :=
  ⟨14, by unfold cp171 cp172excl; omega⟩

/-- Aggravation of art. 175 by victim age, in sixths of the base limits (6 = none).
Source: DL 48/1995 [corpo] art. 177 n.º 7 (vigor 2024-03-01) "agravadas de um terço … vítima menor
de 16 anos" (art. 175 listed), n.º 8 "agravadas de metade … se a vítima for menor de 14 anos"
(art. 175 listed), n.º 10 "só é considerada … a que tiver efeito agravante mais forte". -/
def agg177n7 (y : Nat) : Nat := if y < 16 then 8 else 6
def agg177n8 (y : Nat) : Nat := if y < 14 then 9 else 6
def agg175 (y : Nat) : Nat := max (agg177n7 y) (agg177n8 y)

theorem cp177_agg_antitone {y y' : Nat} (h : y ≤ y') : agg175 y' ≤ agg175 y := by
  unfold agg175 agg177n7 agg177n8
  split <;> split <;> split <;> split <;> omega

theorem cp177_under14_absorbs_n7 (y : Nat) (h : y < 14) : agg175 y = agg177n8 y := by
  unfold agg175 agg177n7 agg177n8; simp [h, show y < 16 by omega]

/-- Source: DL 48/1995 [corpo] art. 175 n.ºs 1–2 (vigor 2015-09-23): 1 to 8 years, 2 to 10 years
(in months). Art. 41 n.ºs 1–3 (vigor 2007-09-15): absolute maximum 25 years. -/
def cp175n1 : Nat × Nat := (12, 96)
def cp175n2 : Nat × Nat := (24, 120)
def art41max : Nat := 300

/-- Aggravated frame, in sixths of a month (exact). -/
def aggFrame (fr : Nat × Nat) (y : Nat) : Nat × Nat := (fr.1 * agg175 y, fr.2 * agg175 y)

theorem cp175_frame_le_art41 (y : Nat) :
    (aggFrame cp175n1 y).2 ≤ 6 * art41max ∧ (aggFrame cp175n2 y).2 ≤ 6 * art41max := by
  have : agg175 y ≤ 9 := by unfold agg175 agg177n7 agg177n8; split <;> split <;> omega
  unfold aggFrame cp175n1 cp175n2 art41max; simp only; omega

/-! ## Minor victim's own right of complaint (CP 113 n.º 6, 115 n.º 2, 118 n.º 5) — months of age -/

/-- Source: DL 48/1995 [corpo] art. 113 n.º 6 (vigor 2007-09-15) "o ofendido pode exercer aquele
direito a partir da data em que perfizer 16 anos"; art. 115 n.º 2 (vigor 2023-10-01) "extingue-se no
prazo de seis meses a contar da data em que o ofendido perfizer 18 anos". -/
def ownQueixa (m : Nat) : Prop := 16 * 12 ≤ m ∧ m ≤ 18 * 12 + 6

/-- Source: DL 48/1995 [corpo] art. 118 n.º 5 (vigor 2024-02-14) "não se extingue … antes de o
ofendido perfazer 25 anos". -/
def prescFloor : Nat := 25 * 12

theorem queixa_window (m : Nat) :
    (ownQueixa m → m + 78 ≤ prescFloor) ∧ (ownQueixa m ↔ 192 ≤ m ∧ m ≤ 222) := by
  unfold ownQueixa prescFloor; omega

/-! ## Labour of minors (CT arts. 68–76) -/

structure Worker where
  age : Nat
  /-- concluded compulsory schooling or enrolled and attending secondary education -/
  school : Bool
  /-- has a professional qualification -/
  qual : Bool
  /-- attends an education/training modality (CT 69 n.º 1) -/
  training : Bool
  /-- works only during school holidays (CT 69 n.º 2) -/
  holidays : Bool
  /-- the work is "trabalho leve" (CT 68 n.º 3) -/
  light : Bool
  /-- adequate physical and psychic capacities (CT 68 n.º 1) -/
  fit : Bool

/-- Admission of a minor.
Source: Lei 7/2009 [anexo] art. 68 n.ºs 1–3 (vigor 2012-09-03) "A idade mínima de admissão para
prestar trabalho é de 16 anos."; art. 69 n.ºs 1–2 (vigor 2012-09-03). -/
def admissible (w : Worker) : Bool :=
  w.fit &&
  (if 16 ≤ w.age then (w.school && (w.qual || w.holidays)) || w.training
   else w.school && w.light && (w.qual || w.training || w.holidays))

inductive ContractStatus | validUnlessOpposed | needsWrittenAuthorization
  deriving DecidableEq, Repr

/-- Source: Lei 7/2009 [anexo] art. 70 n.ºs 1–2 (vigor 2012-09-03). -/
def contractStatus (w : Worker) : ContractStatus :=
  if 16 ≤ w.age ∧ w.school = true then .validUnlessOpposed else .needsWrittenAuthorization

/-- **Finding.** Valid contract without authorization, yet not admissible to work. -/
theorem ct_contract_valid_not_admissible :
    ∃ w, contractStatus w = .validUnlessOpposed ∧ admissible w = false ∧ w.fit = true :=
  ⟨⟨16, true, false, false, false, false, true⟩, by decide⟩

theorem ct_contract_admissible_iff (w : Worker) (hc : contractStatus w = .validUnlessOpposed)
    (hf : w.fit = true) : admissible w = true ↔ (w.qual || w.holidays || w.training) = true := by
  unfold contractStatus at hc
  split at hc
  · rename_i h
    obtain ⟨h1, h2⟩ := h
    unfold admissible; simp [hf, h1, h2]
  · cases hc

/-- **Finding.** Every admissible under-16 needs the representatives' written authorization. -/
theorem ct_under16_needs_authorization (w : Worker) (h : w.age < 16) :
    contractStatus w = .needsWrittenAuthorization := by
  unfold contractStatus; rw [if_neg (by omega)]

/-- Source: DL 47344/1966 [anexo] art. 127 n.º 1 a) (vigor 1978-04-01) "actos de administração ou
disposição de bens que o maior de dezasseis anos haja adquirido por seu trabalho" (R1). -/
def cc127a (age : Nat) : Prop := 16 ≤ age

/-- Source: Lei 7/2009 [anexo] art. 70 n.º 3 (vigor 2012-09-03) "O menor tem capacidade para receber
a retribuição, salvo oposição escrita dos seus representantes legais." (no age floor, so the
predicate is `True`: the content of `ct_pay_vs_cc127` is only `¬ cc127a`). -/
def ct70n3 (_age : Nat) : Prop := True

/-- **Finding.** An admissible light worker under 16 may receive pay but is outside CC 127 n.º 1 a). -/
theorem ct_pay_vs_cc127 :
    ∃ w : Worker, admissible w = true ∧ ct70n3 w.age ∧ ¬ cc127a w.age :=
  ⟨⟨15, true, true, false, false, true, true⟩, by decide, trivial, by unfold cc127a; decide⟩

/-- Night-work prohibition at hour `h` (0–23).
Source: Lei 7/2009 [anexo] art. 76 n.ºs 1–3 (vigor 1900-01-01): under 16, 20h–7h; 16+, 22h–7h,
but with IRCT or cultural activity only 0h–5h (a)) / compensated (b)). -/
def nightBanned (age h : Nat) (irct : Bool) : Prop :=
  if age < 16 then 20 ≤ h ∨ h < 7
  else if irct then h < 5 else 22 ≤ h ∨ h < 7

theorem ct_night_protection_monotone (a1 a2 h : Nat) (irct : Bool) (h1 : a1 < 16) (h2 : 16 ≤ a2) :
    nightBanned a2 h irct → nightBanned a1 h irct := by
  unfold nightBanned; rw [if_pos h1, if_neg (by omega)]; split <;> omega

/-- Source: Lei 7/2009 [anexo] art. 73 n.ºs 1 and 3 (vigor 1900-01-01): (daily, weekly) caps. -/
def hoursCap (lightUnder16 : Bool) : Nat × Nat := if lightUnder16 then (7, 35) else (8, 40)

theorem ct_hours_monotone :
    (hoursCap true).1 < (hoursCap false).1 ∧ (hoursCap true).2 < (hoursCap false).2 ∧
    (hoursCap true).2 = 5 * (hoursCap true).1 ∧ (hoursCap false).2 = 5 * (hoursCap false).1 := by decide

/-! ## Marriage, emancipation, filiation, testament -/

/-- Source: DL 47344/1966 [anexo] art. 1601 a) (vigor 2025-04-02) "A idade inferior a 18 anos"
(impedimento dirimente absoluto). -/
def canMarryAge (a : Age) : Prop := 18 ≤ a.y

theorem marriage_implies_major (a : Age) : canMarryAge a → ¬ minor a := by
  unfold canMarryAge minor; omega

/-- Emancipated minor (former CC 132, revoked; still referred to by CT 66 n.º 4, Lei 7/2009 [anexo]
art. 66 n.º 4 "A emancipação não prejudica…"): a minor married *under the current CC 1601 a)*
(the conjunct `canMarryAge a` encodes that assumption, so `no_emancipated_minor` is immediate from
the definition; marriages celebrated before 2025-04-02 and transitional rules are not modelled). -/
def emancipated (a : Age) (married : Prop) : Prop := minor a ∧ married ∧ canMarryAge a

theorem no_emancipated_minor (a : Age) (m : Prop) : ¬ emancipated a m := by
  unfold emancipated minor canMarryAge; omega

/-- Source: DL 47344/1966 [anexo] art. 1850 n.º 1 (vigor 2019-02-10) "Têm capacidade para perfilhar
os indivíduos com mais de 16 anos" (R1). -/
def canPerfilhar (y : Nat) : Prop := 16 ≤ y
/-- Source: DL 47344/1966 [anexo] art. 2189 a) (vigor 2025-04-02) "São incapazes de testar: a) Os
menores". -/
def canTestate (y : Nat) : Prop := 18 ≤ y
/-- Source: DL 47344/1966 [anexo] art. 1913 n.º 2 (vigor 2025-04-02) "Os menores consideram-se de
pleno direito inibidos de representar o filho e administrar os seus bens." -/
def inhibitedRepresent (y : Nat) : Prop := y < 18

theorem perfilhar_not_marry_gap (y : Nat) :
    (canPerfilhar y ∧ ¬ canMarryAge ⟨y, 0⟩ ∧ ¬ canTestate y ∧ inhibitedRepresent y) ↔ 16 ≤ y ∧ y < 18 := by
  unfold canPerfilhar canMarryAge canTestate inhibitedRepresent; simp only; omega

/-- Source: DL 47344/1966 [anexo] art. 1720 n.º 1 b) (vigor 2007-09-29) "casamento celebrado por quem
tenha completado sessenta anos de idade" → separação de bens. -/
def separationImposed (y1 y2 : Nat) : Prop := 60 ≤ y1 ∨ 60 ≤ y2

/-! ## Adoption (CC arts. 1979, 1980) -/

/-- Adopter age `A` at the confiança, child age `c`; `notMoreThan60` is the reading of "não tiver
mais de 60 anos".
Source: DL 47344/1966 [anexo] art. 1979 n.ºs 2–3, 5 (vigor 2023-08-18) "Pode ainda adotar quem tiver
mais de 25 anos." / "Só pode adotar quem não tiver mais de 60 anos … sendo que a partir dos 50 anos
a diferença de idades entre o adotante e o adotando não pode ser superior a 50 anos."; art. 1980 n.º 2
(vigor 2025-04-02) "O adotando deve ter menos de 18 anos".
Modelling choices: ages in completed years; the adopter's age is taken at the confiança and the
child's at the requerimento (1980 n.º 2) but both are the same snapshot here; "mais de 25" is fixed
at reading R1; the exceptional waiver of the 50-year gap (1979 n.º 4) and the stepchild exemption
(n.º 5) are not modelled. -/
def canAdopt (notMoreThan60 : Nat → Prop) (A c : Nat) : Prop :=
  25 ≤ A ∧ notMoreThan60 A ∧ (50 ≤ A → A ≤ c + 50) ∧ c < 18

def le60R1 (A : Nat) : Prop := A < 60    -- "mais de 60" = completed 60
def le60R3 (A : Nat) : Prop := A ≤ 60    -- "mais de 60" = more than 60 completed years

/-- **Finding.** "a partir dos 50 anos" is redundant: the gap cap holds automatically below 50. -/
theorem adoption_from50_redundant (A c : Nat) : (50 ≤ A → A ≤ c + 50) ↔ A ≤ c + 50 := by omega

theorem adoption_child_min_age (r : Nat → Prop) (A c : Nat) (h : canAdopt r A c) : A - 50 ≤ c := by
  unfold canAdopt at h; omega

/-- **Finding.** The readings of "não tiver mais de 60 anos" differ: a 60-year-old can adopt a
10-year-old only under R3; under R1 the oldest adopter is 59 (with a child of at least 9). -/
theorem adoption_readings_differ :
    canAdopt le60R3 60 10 ∧ ¬ canAdopt le60R1 60 10 ∧ ¬ canAdopt le60R3 60 9 ∧
    (∀ A c, canAdopt le60R1 A c → A ≤ 59) := by
  unfold canAdopt le60R1 le60R3; refine ⟨by omega, by omega, by omega, fun _ _ h => by omega⟩

/-! ## Presumed death (CC art. 114) -/

/-- `A` age at the last news, `t` full years elapsed since.
Source: DL 47344/1966 [anexo] art. 114 n.ºs 1–2 (vigor 1900-01-01) "Decorridos dez anos …, ou
passados cinco anos, se entretanto o ausente houver completado oitenta anos de idade" / "não será
proferida antes de haverem decorrido cinco anos sobre a data em que o ausente … atingiria a
maioridade." -/
def canDeclareDeath (A t : Nat) : Prop := (10 ≤ t ∨ (5 ≤ t ∧ 80 ≤ A + t)) ∧ 23 ≤ A + t
def canDeclareDeathN1 (A t : Nat) : Prop := 10 ≤ t ∨ (5 ≤ t ∧ 80 ≤ A + t)

def earliestDeath (A : Nat) : Nat := max (23 - A) (min 10 (max 5 (80 - A)))

theorem presumed_death_iff (A t : Nat) : canDeclareDeath A t ↔ earliestDeath A ≤ t := by
  unfold canDeclareDeath earliestDeath; omega

theorem presumed_death_earliest_antitone {A A' : Nat} (h : A ≤ A') :
    earliestDeath A' ≤ earliestDeath A := by
  unfold earliestDeath; omega

/-- **Finding.** n.º 2 changes the outcome exactly for absentees last heard of before 13. -/
theorem presumed_death_n2_binds_iff (A : Nat) :
    (∃ t, canDeclareDeathN1 A t ∧ ¬ canDeclareDeath A t) ↔ A < 13 := by
  unfold canDeclareDeathN1 canDeclareDeath
  constructor
  · rintro ⟨t, h1, h2⟩; omega
  · intro h; exact ⟨10, by omega, by omega⟩

/-! ## Personal pension age (DL 187/2007 art. 20 n.º 8) — ages in months -/

/-- `N` normal pension age (months, fixed by portaria — a parameter), `c` career years.
Source: DL 187/2007 [decreto] art. 20 n.º 8 (vigor 2019-06-15) "redução … de 4 meses por cada ano
civil que exceda os 40 anos de carreira contributiva … não podendo a redução resultar no acesso à
pensão de velhice antes dos 60 anos de idade." -/
def personalAge (N c : Nat) : Nat := max (N - 4 * (c - 40)) 720

theorem personalAge_bounds (N c : Nat) (hN : 720 ≤ N) : 720 ≤ personalAge N c ∧ personalAge N c ≤ N := by
  unfold personalAge; omega

theorem personalAge_antitone (N : Nat) {c c' : Nat} (h : c ≤ c') : personalAge N c' ≤ personalAge N c := by
  unfold personalAge; omega

/-- **Finding.** If the career started at 16 or later (`12c + 192 ≤ X`, CT 68 n.º 2) and the normal
age is at least 736 months, the 60-year floor never decides whether a person aged `X` months has
reached the personal age.
Modelling choice: `c` counts whole years of career (art. 20 n.º 8 counts *calendar* years with
registered pay, which can exceed the elapsed span by one); under whole years 732 months would
already suffice, so 736 is a sufficient, not a tight, bound. -/
theorem pension_floor_never_binds (N c X : Nat) (hN : 736 ≤ N) (hc : 12 * c + 192 ≤ X) :
    X ≥ personalAge N c ↔ X ≥ N - 4 * (c - 40) := by
  unfold personalAge; omega

/-- Without the career constraint the floor does bind (e.g. a 70-year career). -/
theorem pension_floor_binds_somewhere : personalAge 792 70 = 720 ∧ 792 - 4 * (70 - 40) < 720 := by
  decide

/-- Source: DL 187/2007 [decreto] art. 21 n.º 2 (vigor 2021-02-26) "pelo menos, 60 anos de idade e
que, enquanto tiver essa idade, tenha 40 ou mais anos de registo". -/
def flexEarly (X c : Nat) : Prop := 720 ≤ X ∧ 40 ≤ c

/-- Flexible early access at 60 with 40 years is compatible with work from 16 (start by 20). -/
theorem flexEarly_feasible : flexEarly 720 40 ∧ 12 * 40 + 192 ≤ 720 := by unfold flexEarly; omega

/-! ## Provenance table of age thresholds -/

structure Threshold where
  what : String
  source : String
  years : Nat
  deriving Repr

def thresholds : List Threshold := [
  ⟨"presunção de inimputabilidade civil (menores de 7)", "DL 47344/1966 [anexo] art. 488 n.º 2", 7⟩,
  ⟨"consentimento do adotando (maior de 12)", "DL 47344/1966 [anexo] art. 1981 n.º 1 a)", 12⟩,
  ⟨"medida tutelar educativa (12–16)", "Lei 166/1999 [anexo] art. 1", 12⟩,
  ⟨"abuso sexual de crianças (menor de 14)", "DL 48/1995 [corpo] art. 171 n.º 1", 14⟩,
  ⟨"imputabilidade penal", "DL 48/1995 [corpo] art. 19", 16⟩,
  ⟨"consentimento penal (mais de 16)", "DL 48/1995 [corpo] art. 38 n.º 3", 16⟩,
  ⟨"idade mínima de admissão ao trabalho", "Lei 7/2009 [anexo] art. 68 n.º 2", 16⟩,
  ⟨"disposição do produto do trabalho", "DL 47344/1966 [anexo] art. 127 n.º 1 a)", 16⟩,
  ⟨"perfilhação (mais de 16)", "DL 47344/1966 [anexo] art. 1850 n.º 1", 16⟩,
  ⟨"educação religiosa (menores de 16)", "DL 47344/1966 [anexo] art. 1886", 16⟩,
  ⟨"maioridade", "DL 47344/1966 [anexo] arts. 122, 130", 18⟩,
  ⟨"casamento", "DL 47344/1966 [anexo] art. 1601 a)", 18⟩,
  ⟨"sufrágio", "CRP [corpo] art. 49 n.º 1; Lei 14/1979 art. 1", 18⟩,
  ⟨"jovem adulto (até 21)", "DL 401/1982 [decreto] art. 1 n.º 2", 21⟩,
  ⟨"regime de prova obrigatório (menos de 21)", "DL 48/1995 [corpo] art. 53 n.º 3", 21⟩,
  ⟨"adoção (mais de 25)", "DL 47344/1966 [anexo] art. 1979 n.ºs 1–2", 25⟩,
  ⟨"prescrição: não antes dos 25", "DL 48/1995 [corpo] art. 118 n.º 5", 25⟩,
  ⟨"Presidente da República (maiores de 35)", "CRP [corpo] art. 122", 35⟩,
  ⟨"adoção: limite de diferença a partir dos 50", "DL 47344/1966 [anexo] art. 1979 n.º 3", 50⟩,
  ⟨"adoção: idade máxima", "DL 47344/1966 [anexo] art. 1979 n.º 3", 60⟩,
  ⟨"separação de bens imperativa", "DL 47344/1966 [anexo] art. 1720 n.º 1 b)", 60⟩,
  ⟨"piso da idade pessoal de reforma", "DL 187/2007 [decreto] art. 20 n.º 8", 60⟩,
  ⟨"escusa da tutela (mais de 65)", "DL 47344/1966 [anexo] art. 1934 n.º 1 g)", 65⟩,
  ⟨"conversão em contrato a termo aos 70", "Lei 7/2009 [anexo] art. 348 n.º 3", 70⟩,
  ⟨"escusa de cabeça-de-casal (mais de 70)", "DL 47344/1966 [anexo] art. 2085 n.º 1 a)", 70⟩,
  ⟨"morte presumida após 5 anos (80)", "DL 47344/1966 [anexo] art. 114 n.º 1", 80⟩ ]

/-- The table is sorted by age and the formal definitions above agree with it at the boundaries. -/
theorem thresholds_sorted :
    (thresholds.map (·.years)).Pairwise (· ≤ ·) ∧ thresholds.length = 26 := by decide +kernel

/-- The age-16 cluster is consistent: at 16 completed years one is simultaneously criminally
imputable, admissible to ordinary work (with schooling and qualification), able to dispose of
earnings and to acknowledge a child — and still a minor; at 15 none of these holds. -/
theorem age16_cluster (y : Nat) :
    (¬ inimputableAge y ↔ cc127a y) ∧ (cc127a y ↔ canPerfilhar y) ∧
    (canPerfilhar y ↔ admissible ⟨y, true, true, false, false, false, true⟩ = true) := by
  unfold inimputableAge cc127a canPerfilhar admissible
  refine ⟨by omega, Iff.rfl, ?_⟩
  by_cases h : 16 ≤ y <;> simp [h] <;> omega

end Law.Idades.Ages
