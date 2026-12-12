import Law.Common

/-!
# Constituição — constitutional revision (arts. 284.º–289.º)

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 284.º n.ºs 1–2 (vigor 1992-11-30): ordinary revision "decorridos cinco anos sobre a data da
  publicação da última lei de revisão ordinária"; extraordinary revision powers "em qualquer momento"
  by four fifths of the Deputados in office.
* art. 285.º (vigor 1989-08-07): initiative of the Deputados; other projects within 30 days.
* art. 286.º n.º 1 (vigor 1989-08-07): approval by two thirds of the Deputados in office.
* art. 288.º (vigor 1989-08-07): the 14 material limits a)–o).
* art. 289.º (vigor 1989-08-07): circumstantial limit (see `Excecao.lean`).
* Revision history: the distinct `vigor` dates of the Constitution's fragments in the DB
  (`select distinct vigor from frags where act_id = 245`): 1982-10-30, 1989-08-07, 1992-11-30,
  1997-10-05, 2001-12-17, 2004-07-29, 2005-08-17 — the entry into force of the seven revision laws.
  These are used as a proxy for the publication dates that art. 284.º refers to (publication precedes
  entry into force by a few days); `margins_robust` shows no conclusion changes for any offset ≤ 30 days.
* Modelling choice: a revision is tested against 284.º at the date its law takes effect. The power
  "pode rever" is arguably exercised when the revision process opens (projects submitted under 285.º),
  often a year or more earlier; under that reading the classification is not established here.

## FINDINGS
* `history_classification`: applying the current text of 284.º, the revisions of 1992, 2001 and 2005
  came less than five years after the last ordinary revision, so they could only have been made under
  extraordinary powers (4/5), while 1989, 1997 and 2004 were eligible as ordinary revisions.
* `any_reading_classification`: under the alternative reading "five years after *any* revision law",
  the 1997 and 2004 revisions would *also* have required extraordinary powers (1997-10-05 falls 56
  days short of 1992-11-30 + 5 years) — the word "ordinária" in 284.º n.º 1 is what makes the history
  consistent with 1997/2004 being ordinary revisions.
* `margins_robust`: every one of these comparisons has a margin of at least 56 days, so the
  classification is unchanged if publication preceded entry into force by up to 30 days.
* `ordinary_open_since`, `ordinary_open_now`: the next ordinary revision has been possible since
  2009-07-29 and still is at the snapshot date.
* `extraordinary_gap_230`: with 230 Deputados, coalitions of 154–183 members can revise the
  Constitution only in an ordinary window; ≥ 184 at any time; ≤ 153 never.
* `extraordinary_needs_both` / `assumption_dominates`: in an extraordinary revision the 4/5
  assumption vote is the binding constraint: any amendment then needs 2/3, which the same coalition
  meets automatically.
* `ordinary_window_monotone`: once the ordinary window opens it stays open until the next ordinary
  revision; extraordinary revisions never close it (∀ dates).
* `material_limits_count`: art. 288.º has exactly 14 limits (letters a)–o) without k)).

## Left out
* Whether 288.º can itself be revised ("dupla revisão") — not formally decidable from the text.
* The pre-1992 text of 284.º (not in the DB; we apply the text in force retrospectively).
-/

namespace Law.CRP.Revisao

open Law

theorem date_le (a b : Date) : a ≤ b ↔ a.key ≤ b.key := Iff.rfl

/-- Calendar "cinco anos" after `d`. -/
def fiveYearsAfter (d : Date) : Date := ⟨d.y + 5, d.m, d.d⟩

/-- Source: CRP [corpo] art. 284 n.º 1 (vigor 1992-11-30) "A Assembleia da República pode rever a
Constituição decorridos cinco anos sobre a data da publicação da última lei de revisão ordinária." -/
def ordinaryAllowed (lastOrdinary d : Date) : Bool := decide (fiveYearsAfter lastOrdinary ≤ d)

/-- Entry into force of the revision laws (distinct `vigor` values of act 245 in the DB). -/
def revisions : List Date :=
  [⟨1982, 10, 30⟩, ⟨1989, 8, 7⟩, ⟨1992, 11, 30⟩, ⟨1997, 10, 5⟩, ⟨2001, 12, 17⟩, ⟨2004, 7, 29⟩, ⟨2005, 8, 17⟩]

/-- Classify each revision after the first: `true` = could be ordinary (then it resets the clock),
`false` = only possible with extraordinary powers (does not reset). -/
def classify (last : Date) : List Date → List Bool
  | [] => []
  | r :: rs => if ordinaryAllowed last r then true :: classify r rs else false :: classify last rs

/-- Alternative reading: the clock runs from *any* revision. -/
def classifyAny (last : Date) : List Date → List Bool
  | [] => []
  | r :: rs => ordinaryAllowed last r :: classifyAny r rs

theorem history_classification :
    classify ⟨1982, 10, 30⟩ (revisions.drop 1) = [true, false, true, false, true, false] := by decide

theorem any_reading_classification :
    classifyAny ⟨1982, 10, 30⟩ (revisions.drop 1) = [true, false, false, false, false, false] := by decide

/-- Signed margin in days between a revision and the opening of the ordinary window. -/
def margin (last r : Date) : Int := (r.toDays : Int) - ((fiveYearsAfter last).toDays : Int)

theorem margins_values :
    margin ⟨1982, 10, 30⟩ ⟨1989, 8, 7⟩ = 647 ∧ margin ⟨1989, 8, 7⟩ ⟨1992, 11, 30⟩ = -615 ∧
    margin ⟨1989, 8, 7⟩ ⟨1997, 10, 5⟩ = 1155 ∧ margin ⟨1997, 10, 5⟩ ⟨2001, 12, 17⟩ = -292 ∧
    margin ⟨1997, 10, 5⟩ ⟨2004, 7, 29⟩ = 663 ∧ margin ⟨2004, 7, 29⟩ ⟨2005, 8, 17⟩ = -1442 ∧
    margin ⟨1992, 11, 30⟩ ⟨1997, 10, 5⟩ = -56 ∧ margin ⟨2001, 12, 17⟩ ⟨2004, 7, 29⟩ = -871 := by
  decide

/-- Shifting each date earlier by any offset ≤ 30 days changes no sign. -/
theorem margins_robust (m δ₁ δ₂ : Int) (hm : m ≥ 56 ∨ m ≤ -56) (h1 : 0 ≤ δ₁ ∧ δ₁ ≤ 30) (h2 : 0 ≤ δ₂ ∧ δ₂ ≤ 30) :
    (m - δ₁ + δ₂ ≥ 0 ↔ m ≥ 0) := by omega

theorem ordinary_open_since : fiveYearsAfter ⟨2004, 7, 29⟩ = ⟨2009, 7, 29⟩ := rfl

theorem ordinary_open_now : ordinaryAllowed ⟨2004, 7, 29⟩ snapshot = true := by decide

theorem ordinary_window_monotone (last d d' : Date) (h : ordinaryAllowed last d = true) (h' : d ≤ d') :
    ordinaryAllowed last d' = true := by
  simp only [ordinaryAllowed, decide_eq_true_eq, date_le] at *; omega

/-- An extraordinary revision does not change `last`, so the window stays as it was. -/
theorem extraordinary_keeps_window (last r : Date) (rs : List Date) (h : ordinaryAllowed last r = false) :
    classify last (r :: rs) = false :: classify last rs := by
  simp [classify, h]

/-! ## Majorities (284.º n.º 2, 286.º n.º 1) -/

/-- Source: CRP [corpo] art. 286 n.º 1 (vigor 1989-08-07) "As alterações da Constituição são
aprovadas por maioria de dois terços dos Deputados em efectividade de funções." -/
def approves (n y : Nat) : Prop := 3 * y ≥ 2 * n

/-- Source: CRP [corpo] art. 284 n.º 2 (vigor 1992-11-30) "assumir em qualquer momento poderes de
revisão extraordinária por maioria de quatro quintos dos Deputados em efectividade de funções". -/
def assumes (n y : Nat) : Prop := 5 * y ≥ 4 * n

/-- Can a coalition of `y` (voting en bloc) revise at date `d`? -/
def canRevise (n y : Nat) (ordinaryOpen : Bool) : Prop :=
  approves n y ∧ (ordinaryOpen = true ∨ assumes n y)

theorem extraordinary_gap_230 (y : Nat) :
    (154 ≤ y ∧ y ≤ 183 → canRevise 230 y true ∧ ¬ canRevise 230 y false) ∧
    (184 ≤ y → canRevise 230 y true ∧ canRevise 230 y false) ∧
    (y ≤ 153 → ¬ canRevise 230 y true ∧ ¬ canRevise 230 y false) := by
  simp only [canRevise, approves, assumes]
  refine ⟨fun h => ⟨⟨by omega, Or.inl trivial⟩, fun ⟨_, h2⟩ => by cases h2 <;> simp_all <;> omega⟩, fun h => ⟨⟨by omega, Or.inl trivial⟩, ⟨by omega, Or.inr (by omega)⟩⟩,
    fun h => ⟨fun ⟨h1, _⟩ => by omega, fun ⟨h1, _⟩ => by omega⟩⟩

theorem assumption_dominates (n y : Nat) : assumes n y → approves n y := by
  unfold assumes approves; omega

theorem extraordinary_needs_both (n y : Nat) : canRevise n y false ↔ assumes n y := by
  unfold canRevise; constructor
  · rintro ⟨_, h | h⟩ <;> simp_all
  · intro h; exact ⟨assumption_dominates n y h, Or.inr h⟩

/-! ## Projects (285.º n.º 2) -/

/-- Source: CRP [corpo] art. 285 n.º 2 (vigor 1989-08-07) "Apresentado um projecto de revisão
constitucional, quaisquer outros terão de ser apresentados no prazo de trinta dias." -/
def projectDeadline (first : Date) : Date := first.addDays 30

example : projectDeadline ⟨2026, 12, 9⟩ = ⟨2027, 1, 8⟩ := by decide

/-! ## Material limits (288.º) -/

/-- Source: CRP [corpo] art. 288 (vigor 1989-08-07) "As leis de revisão constitucional terão de
respeitar: a) … o)". -/
inductive Limit
  | independencia | republicana | separacaoIgrejas | dlg | trabalhadores | coexistenciaSectores
  | planos | sufragio | pluralismo | separacaoOrgaos | fiscalizacao | tribunais | autarquias | regioes
  deriving DecidableEq, Repr

def allLimits : List Limit :=
  [.independencia, .republicana, .separacaoIgrejas, .dlg, .trabalhadores, .coexistenciaSectores,
   .planos, .sufragio, .pluralismo, .separacaoOrgaos, .fiscalizacao, .tribunais, .autarquias, .regioes]

/-- A revision law is valid iff it respects every limit (`violates` = limits it would breach). -/
def respectsLimits (violates : Limit → Bool) : Prop := ∀ l ∈ allLimits, violates l = false

theorem material_limits_count : allLimits.length = 14 ∧ allLimits.Nodup := by decide

end Law.CRP.Revisao
