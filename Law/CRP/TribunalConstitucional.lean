import Law.Common

/-!
# Constituição — composition of the Tribunal Constitucional (art. 222.º) and the AR election of judges

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 222.º n.ºs 1–3 (vigor 1997-10-05): 13 judges, "dez designados pela Assembleia da República e
  três cooptados por estes"; "Seis de entre os juízes … são obrigatoriamente escolhidos de entre juízes
  dos restantes tribunais e os demais de entre juristas"; nine-year, non-renewable mandate.
* art. 163.º h) (vigor 2004-07-29): the ten are elected "por maioria de dois terços dos Deputados
  presentes, desde que superior à maioria absoluta dos Deputados em efectividade de funções".
* art. 116.º n.ºs 2–3 (vigor 1997-10-05): quorum and plurality for collegial organs (applied to the
  Court as a collegial organ).
* art. 281.º n.º 3 (vigor 2004-07-29): generalization after three concrete judgments.
* art. 171.º n.º 1 / 174.º n.º 1 (four one-year sessions) and art. 128.º n.º 1 (five-year presidential
  mandate) for the overlap results.

## FINDINGS
* Modelling choice: "Seis … são obrigatoriamente escolhidos de entre juízes … e os demais de entre
  juristas" is read as *exactly* six career judges. Under the "at least six" reading `ar_min_career_judges`
  (≥ 3) survives but the upper bound 6 and `jurists_majority` do not.
* `composition_consistent`: the numbers of 222.º n.ºs 1–2 are jointly satisfiable and determine the
  split: 13 = 10 + 3 = 6 + 7; `career_judges_need_coopted`: if the AR designates `k` career judges,
  the co-opted must include exactly `6 − k` of them, so the AR must designate at least 3 career judges
  (`ar_min_career_judges`) and at most 6.
* `quorum_13`, `jurists_majority`: under 116.º, 7 judges are a quorum and a simple majority of the full
  bench; the 7 non-career jurists alone form a majority, the 6 career judges never do.
* `ar_election_threshold_230`: with 230 Deputados, electing a judge needs
  `max(⌈2p/3⌉, 116)` votes for attendance `p`; at full attendance 154 (blocking minority 77).
* `term_spans_legislatures`: on a regular 4-year cycle every nine-year mandate intersects *exactly*
  three legislatures, whatever its starting year; it intersects 3 five-year presidential terms iff it
  starts in the 3rd–5th year of a presidency, else 2 (`term_spans_presidencies`). Both are at *year*
  granularity with mandates starting on the same day of the year as the cycle; with day offsets a
  nine-year mandate can meet four 4-year legislatures (`term_spans_four_legislatures_days`).
  `nonrenewable_max_service` (definitional): no judge can serve more than 9 years.
* `generalization_threshold`: the abstract declaration of 281.º n.º 3 is available from the third
  concrete judgment on.

## Left out
* The Lei do Tribunal Constitucional (sections, quorum rules of its own), the President of the Court
  (222.º n.º 4), the status of judges (n.ºs 5–6).
-/

namespace Law.CRP.TribunalConstitucional

/-- Source: CRP [corpo] art. 222 n.º 1 (vigor 1997-10-05) "O Tribunal Constitucional é composto por treze juízes, sendo dez designados pela Assembleia da República e três cooptados por estes." -/
def judges : Nat := 13
def designated : Nat := 10
def coopted : Nat := 3
/-- Source: CRP [corpo] art. 222 n.º 2 (vigor 1997-10-05) "Seis de entre os juízes designados pela Assembleia da República ou cooptados são obrigatoriamente escolhidos de entre juízes dos restantes tribunais e os demais de entre juristas." -/
def careerJudges : Nat := 6
/-- Source: CRP [corpo] art. 222 n.º 3 (vigor 1997-10-05) "O mandato dos juízes do Tribunal Constitucional tem a duração de nove anos e não é renovável." -/
def termYears : Nat := 9

/-- A composition: career judges designated by the AR (`kd`), co-opted career judges (`kc`). -/
def validComposition (kd kc : Nat) : Prop :=
  kd ≤ designated ∧ kc ≤ coopted ∧ kd + kc = careerJudges

theorem composition_consistent :
    designated + coopted = judges ∧ judges - careerJudges = 7 ∧ ∃ kd kc, validComposition kd kc := by
  refine ⟨rfl, rfl, 6, 0, ?_⟩; simp [validComposition, designated, coopted, careerJudges]

theorem career_judges_need_coopted (kd kc : Nat) (h : validComposition kd kc) : kc = 6 - kd := by
  unfold validComposition careerJudges at h; omega

theorem ar_min_career_judges (kd kc : Nat) (h : validComposition kd kc) : 3 ≤ kd ∧ kd ≤ 6 := by
  unfold validComposition careerJudges coopted designated at h; omega

/-- Every `kd ∈ [3, 6]` is realizable. -/
theorem ar_career_range (kd : Nat) (h : 3 ≤ kd ∧ kd ≤ 6) : validComposition kd (6 - kd) := by
  unfold validComposition careerJudges coopted designated; omega

/-- Source: CRP [corpo] art. 116 n.ºs 2–3 (vigor 1997-10-05). -/
def quorum (legal present : Nat) : Prop := 2 * present > legal

theorem quorum_13 (p : Nat) : quorum judges p ↔ p ≥ 7 := by unfold quorum judges; omega

theorem jurists_majority : 2 * (judges - careerJudges) > judges ∧ ¬ 2 * careerJudges > judges := by decide

/-- Source: CRP [corpo] art. 163 h) (vigor 2004-07-29) "Eleger, por maioria de dois terços dos
Deputados presentes, desde que superior à maioria absoluta dos Deputados em efectividade de funções,
dez juízes do Tribunal Constitucional". -/
def electedByAR (n p y : Nat) : Prop := 3 * y ≥ 2 * p ∧ 2 * y > n

theorem ar_election_threshold_230 (p y : Nat) :
    electedByAR 230 p y ↔ (y ≥ (2 * p + 2) / 3 ∧ y ≥ 116) := by
  unfold electedByAR; omega

theorem ar_election_full_attendance (y : Nat) : electedByAR 230 230 y ↔ y ≥ 154 := by
  unfold electedByAR; omega

/-- Number of consecutive blocks of length `L` (aligned at multiples of `L` after an offset) met by the
half-open interval `[s, s + d)`, `d ≥ 1`. -/
def blocksMet (L s d : Nat) : Nat := (s + d - 1) / L - s / L + 1

theorem term_spans_legislatures (s : Nat) : blocksMet 4 s termYears = 3 := by
  unfold blocksMet termYears; omega

theorem term_spans_presidencies (s : Nat) : (blocksMet 5 s termYears = 3 ↔ s % 5 ≥ 2) ∧
    (blocksMet 5 s termYears = 2 ↔ s % 5 < 2) := by
  unfold blocksMet termYears; omega

/-- At day granularity (4-year cycle = 1461 days, 9 years ≥ 3287 days) four legislatures can be met. -/
theorem term_spans_four_legislatures_days : blocksMet 1461 1460 3287 = 4 := by decide

/-- A sequence of mandates of one judge: non-renewable means at most one. -/
def totalService (mandates : List Nat) : Nat := mandates.sum

theorem nonrenewable_max_service (mandates : List Nat) (h1 : mandates.length ≤ 1)
    (h2 : ∀ m ∈ mandates, m ≤ termYears) : totalService mandates ≤ 9 := by
  match mandates, h1 with
  | [], _ => simp [totalService]
  | [m], _ => have := h2 m (by simp); simp [totalService]; unfold termYears at this; omega

/-- Source: CRP [corpo] art. 281 n.º 3 (vigor 2004-07-29) "desde que tenha sido por ele julgada
inconstitucional ou ilegal em três casos concretos". -/
def generalizable (concreteJudgments : Nat) : Prop := concreteJudgments ≥ 3

theorem generalization_threshold (k : Nat) : generalizable k ↔ 2 < k := by unfold generalizable; omega

end Law.CRP.TribunalConstitucional
