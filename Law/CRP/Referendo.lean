import Law.Common

/-!
# Constituição — the national referendum (art. 115.º)

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 115.º n.º 11 (vigor 2004-07-29): "O referendo só tem efeito vinculativo quando o número de
  votantes for superior a metade dos eleitores inscritos no recenseamento."
* art. 115.º n.º 6: answers "sim ou não"; n.º 4: excluded matters; n.º 7: no referendum between the
  calling and the holding of general elections; n.º 10: refused / rejected proposals cannot be renewed
  in the same legislative session (unless a new Assembleia is elected or the Government is dismissed).
* art. 174.º n.º 1 (vigor 1997-10-05): sessions begin on 15 September (for n.º 10).

A result is `⟨E, yes, no, blank, null⟩` (registered electors, and the four kinds of ballots);
"votantes" = all who voted, blank and null ballots included. The answer prevailing is decided by
yes vs no (the Constitution does not say more; the organic law is not in this item).

## FINDINGS
* `binding_monotone_turnout`: bindingness is monotone in participation, of any kind.
* `no_show_paradox`: there are results where "yes" wins *bindingly* only because "no" voters
  turned out — had they abstained, the result would not bind. Opponents of a proposal can therefore do
  strictly better by abstaining than by voting "no".
* `binding_yes_share_bound`: if nobody casts blank/null ballots, a binding "yes" needs more than a
  quarter of the registered electorate; `blank_breaks_bound`: once blank ballots count as
  "votantes", a binding "yes" can rest on a single vote.
* `exclusion_matters_count`: 115.º n.º 4 excludes 4 classes of matters (a)–d)).
* `renewal_next_session`, `renewal_wait_le_year`: a rejected proposal may be renewed, absent a new
  election or dismissal, from the next 15 September — never more than one calendar year later and never
  in the same session.

## Left out
* Regional referendums (n.º 13), emigrant participation (n.º 12), preventive review (n.º 8), the
  Lei Orgânica do Regime do Referendo.
-/

namespace Law.CRP.Referendo

open Law

structure Result where
  E : Nat
  yes : Nat
  no : Nat
  blank : Nat
  null : Nat
  deriving DecidableEq, Repr

def Result.voters (r : Result) : Nat := r.yes + r.no + r.blank + r.null
def Result.wf (r : Result) : Prop := r.voters ≤ r.E

/-- Source: CRP [corpo] art. 115 n.º 11 (vigor 2004-07-29) "O referendo só tem efeito vinculativo
quando o número de votantes for superior a metade dos eleitores inscritos no recenseamento." -/
def binding (r : Result) : Prop := 2 * r.voters > r.E

def yesWins (r : Result) : Prop := r.yes > r.no

instance (r : Result) : Decidable r.wf := inferInstanceAs (Decidable (_ ≤ _))
instance (r : Result) : Decidable (binding r) := inferInstanceAs (Decidable (_ > _))
instance (r : Result) : Decidable (yesWins r) := inferInstanceAs (Decidable (_ > _))

theorem binding_monotone_turnout (r : Result) (a b c d : Nat) (h : binding r) :
    binding { r with yes := r.yes + a, no := r.no + b, blank := r.blank + c, null := r.null + d } := by
  unfold binding Result.voters at *; simp only at *; omega

theorem no_show_paradox :
    ∃ r : Result, r.wf ∧ yesWins r ∧ binding r ∧ ¬ binding { r with no := 0 } :=
  ⟨⟨100, 40, 20, 0, 0⟩, by decide, by decide, by decide, by decide⟩

theorem binding_yes_share_bound (r : Result) (hb : r.blank = 0) (hn : r.null = 0)
    (hy : yesWins r) (h : binding r) : 4 * r.yes > r.E := by
  unfold binding yesWins Result.voters at *; omega

theorem blank_breaks_bound :
    ∃ r : Result, r.wf ∧ binding r ∧ yesWins r ∧ r.yes = 1 :=
  ⟨⟨100, 1, 0, 60, 0⟩, by decide, by decide, by decide, rfl⟩

/-- Source: CRP [corpo] art. 115 n.º 4 (vigor 2004-07-29) "São excluídas do âmbito do referendo:
a) As alterações à Constituição; b) As questões e os actos de conteúdo orçamental, tributário ou
financeiro; c) As matérias previstas no artigo 161.º …; d) As matérias previstas no artigo 164.º …". -/
inductive Excluded | constitution | budgetTaxFinance | art161 | art164 deriving DecidableEq, Repr

def allExcluded : List Excluded := [.constitution, .budgetTaxFinance, .art161, .art164]

theorem exclusion_matters_count : allExcluded.length = 4 ∧ allExcluded.Nodup := by decide

/-! ## Renewal (n.º 10) and blackout (n.º 7) -/

/-- Source: CRP [corpo] art. 174 n.º 1 (vigor 1997-10-05). -/
def sessionYear (d : Date) : Nat := if d.m * 100 + d.d ≥ 915 then d.y else d.y - 1

def ok (d : Date) : Prop := 1 ≤ d.y ∧ 1 ≤ d.m ∧ d.m ≤ 12 ∧ 1 ≤ d.d ∧ d.d ≤ 31

theorem date_lt (a b : Date) : a < b ↔ a.key < b.key := Iff.rfl
theorem date_le (a b : Date) : a ≤ b ↔ a.key ≤ b.key := Iff.rfl

/-- Source: CRP [corpo] art. 115 n.º 10 (vigor 2004-07-29) "As propostas de referendo recusadas pelo
Presidente da República ou objecto de resposta negativa do eleitorado não podem ser renovadas na mesma
sessão legislativa, salvo nova eleição da Assembleia da República, ou até à demissão do Governo." -/
def renewable (rejected d : Date) (newElectionOrDismissal : Bool) : Prop :=
  newElectionOrDismissal = true ∨ sessionYear d ≠ sessionYear rejected

/-- Earliest renewal date absent a new election / dismissal. -/
def earliestRenewal (rejected : Date) : Date := ⟨sessionYear rejected + 1, 9, 15⟩

theorem renewal_next_session (rej d : Date) (h1 : ok rej) (h2 : ok d) (hle : rej ≤ d) :
    renewable rej d false ↔ earliestRenewal rej ≤ d := by
  obtain ⟨y, m, dd⟩ := rej; obtain ⟨y', m', d'⟩ := d
  unfold ok at h1 h2
  simp only [renewable, earliestRenewal, sessionYear, date_le, Date.key] at *
  simp only [Bool.false_eq_true, false_or]
  split <;> split <;> omega

theorem renewal_wait_le_year (rej : Date) (h : ok rej) :
    rej < earliestRenewal rej ∧ earliestRenewal rej ≤ ⟨rej.y + 1, rej.m, rej.d⟩ := by
  obtain ⟨y, m, dd⟩ := rej
  unfold ok at h
  simp only [earliestRenewal, sessionYear, date_lt, date_le, Date.key] at *
  split <;> omega

/-- Source: CRP [corpo] art. 115 n.º 7 (vigor 2004-07-29) "São excluídas a convocação e a efectivação
de referendos entre a data da convocação e a da realização de eleições gerais …". Days as `Nat`. -/
def blackout (conv elec x : Nat) : Prop := conv ≤ x ∧ x ≤ elec

example : earliestRenewal ⟨2026, 12, 9⟩ = ⟨2027, 9, 15⟩ := by decide

end Law.CRP.Referendo
