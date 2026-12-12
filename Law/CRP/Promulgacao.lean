import Law.Common

/-!
# Constituição — promulgation, veto and preventive review: the deadlines (arts. 136.º, 278.º, 279.º, 233.º)

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 136.º n.ºs 1, 2, 4 (vigor 1997-10-05): 20 days to promulgate or veto a decree of the
  Assembleia (counted from receipt or from publication of a TC decision not finding
  unconstitutionality); 8 days to promulgate after confirmation; 40 days for decrees of the Government.
* art. 278.º n.ºs 1, 3–8 (vigor 2004-07-29): preventive review requested within 8 days of receipt; for
  organic laws also by the Prime Minister or 1/5 of the Deputados, within 8 days of the date on which
  the President of the Assembleia sends the decree; no promulgation of an organic law before 8 days
  after receipt; the TC decides within 25 days.
* art. 279.º n.º 1 (vigor 2004-07-29): mandatory veto after a finding of unconstitutionality.
* art. 233.º n.ºs 2–4 (vigor 2004-07-29): the Representante da República: 15 days (regional
  legislative decrees), 8 days after confirmation, 20 days (regional Government decrees).

Days are `Nat`; `r` = receipt by the President, `ℓ` = days between the TC decision and its publication
(not fixed by the Constitution; a parameter).

## FINDINGS
* `ar_deadline_no_review`, `ar_deadline_with_review`, `ar_deadline_tight`: the President's final
  decision on a decree of the Assembleia comes at most 20 days after receipt, or at most `53 + ℓ`
  days if he asks for preventive review, and this bound is attained.
* `gov_deadline_with_review` (73 + ℓ) and `rr_deadline_with_review` (48 + ℓ) for Government decrees and
  regional decrees.
* `organic_bar_covers_request_window`: reading both "oito dias" periods of 278.º n.ºs 6–7 with the
  same counting convention (Código Civil art. 279.º b)–c): the day of the event is not counted, the
  period ends at the end of its last day), the 8-day promulgation bar of 278.º n.º 7 (from *receipt*)
  always covers the whole request window of the Prime Minister / 1/5 of Deputados of 278.º n.º 6
  (from *dispatch*): no promulgation can pre-empt a still-possible request.
  `organic_overlap_inconsistent_counting` (audit note): an earlier version of this file let the bar end
  one day early (`x < r + 8`) while counting the request window inclusively (`x ≤ s + 8`); under that
  mixed convention a one-day overlap appears iff `s = r` — an artefact of the counting, not of the text.
* `organic_window_nonempty`: an organic law that nobody sends to the TC can be promulgated only in
  days 9–20 after receipt (a 12-day window, never empty).
* `review_request_before_decision`: the President's own review request deadline (8 days) always
  precedes his decision deadline (20 days), so 136.º n.º 1 and 278.º n.º 3 never conflict; the
  converse failure — `late_review_impossible` — is that from day 9 to day 20 he can still veto but no
  longer ask for review.
* `rr_faster_than_pr`: for every receipt date and publication lag, the Representante's maximal
  timeline for regional decrees is 5 days shorter than the President's for laws.

## Left out
* Treaties and international agreements (278.º n.º 1, 279.º n.º 4), the Government's legislative
  decrees' conversion (233.º n.º 4 second part), and the debated question whether a 279.º n.º 2
  confirmation obliges the President to promulgate.
-/

namespace Law.CRP.Promulgacao

/-- Source: CRP [corpo] art. 136 n.º 1 (vigor 1997-10-05) "No prazo de vinte dias contados da recepção
de qualquer decreto da Assembleia da República … ou da publicação da decisão do Tribunal Constitucional
que não se pronuncie pela inconstitucionalidade … deve o Presidente da República promulgá-lo ou exercer
o direito de veto". -/
def prDaysAR : Nat := 20
/-- Source: CRP [corpo] art. 136 n.º 4 (vigor 1997-10-05) "No prazo de quarenta dias contados da recepção de qualquer decreto do Governo". -/
def prDaysGov : Nat := 40
/-- Source: CRP [corpo] art. 136 n.º 2 (vigor 1997-10-05) "deverá promulgar o diploma no prazo de oito dias a contar da sua recepção". -/
def daysAfterConfirmation : Nat := 8
/-- Source: CRP [corpo] art. 278 n.º 3 (vigor 2004-07-29) "deve ser requerida no prazo de oito dias a contar da data da recepção do diploma". -/
def requestDays : Nat := 8
/-- Source: CRP [corpo] art. 278 n.º 8 (vigor 2004-07-29) "O Tribunal Constitucional deve pronunciar-se no prazo de 25 dias". -/
def tcDays : Nat := 25
/-- Source: CRP [corpo] art. 233 n.º 2 (vigor 2004-07-29) "No prazo de quinze dias, contados da recepção de qualquer decreto da Assembleia Legislativa". -/
def rrDays : Nat := 15

/-- A lawful timeline for a decree with decision period `k` days:
`req` = optional review request day, `dec` = TC decision, `pub` = its publication, `fin` = final act.
Modelling note: the post-review branch applies the `k`-day period of 136.º n.º 1/4 (233.º n.º 2) that
runs from publication of a decision *not* finding unconstitutionality; after a finding of
unconstitutionality the veto of 279.º n.º 1 is mandatory and the Constitution sets no period for it,
so the bounds below cover only the former case. -/
inductive Timeline (k r ℓ : Nat) : Nat → Prop
  | direct (fin : Nat) : r ≤ fin → fin ≤ r + k → Timeline k r ℓ fin
  | reviewed (req dec fin : Nat) : r ≤ req → req ≤ r + requestDays → req ≤ dec → dec ≤ req + tcDays →
      dec + ℓ ≤ fin → fin ≤ dec + ℓ + k → Timeline k r ℓ fin

theorem timeline_bound (k r ℓ fin : Nat) (h : Timeline k r ℓ fin) : fin ≤ r + 33 + ℓ + k := by
  cases h <;> (try simp only [requestDays, tcDays] at *) <;> omega

theorem timeline_tight (k r ℓ : Nat) : Timeline k r ℓ (r + 33 + ℓ + k) :=
  .reviewed (r + 8) (r + 33) _ (by omega) (by simp [requestDays]) (by omega) (by simp [tcDays])
    (by omega) (by omega)

theorem ar_deadline_no_review (r fin : Nat) (h : r ≤ fin ∧ fin ≤ r + prDaysAR) : fin ≤ r + 20 := by
  simp [prDaysAR] at h; omega

theorem ar_deadline_with_review (r ℓ fin : Nat) (h : Timeline prDaysAR r ℓ fin) : fin ≤ r + 53 + ℓ := by
  have := timeline_bound _ _ _ _ h; simp [prDaysAR] at this; omega

theorem ar_deadline_tight (r ℓ : Nat) : Timeline prDaysAR r ℓ (r + 53 + ℓ) := by
  have := timeline_tight prDaysAR r ℓ; simpa [prDaysAR, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

theorem gov_deadline_with_review (r ℓ fin : Nat) (h : Timeline prDaysGov r ℓ fin) : fin ≤ r + 73 + ℓ := by
  have := timeline_bound _ _ _ _ h; simp [prDaysGov] at this; omega

theorem rr_deadline_with_review (r ℓ fin : Nat) (h : Timeline rrDays r ℓ fin) : fin ≤ r + 48 + ℓ := by
  have := timeline_bound _ _ _ _ h; simp [rrDays] at this; omega

theorem rr_faster_than_pr (r ℓ : Nat) :
    (∀ fin, Timeline rrDays r ℓ fin → fin + 5 ≤ r + 53 + ℓ) ∧ Timeline prDaysAR r ℓ (r + 53 + ℓ) :=
  ⟨fun fin h => by have := rr_deadline_with_review r ℓ fin h; omega, ar_deadline_tight r ℓ⟩

/-! ## Organic laws (278.º n.ºs 4–7) -/

/-- Source: CRP [corpo] art. 278 n.º 6 (vigor 2004-07-29) "A apreciação preventiva da
constitucionalidade prevista no n.º 4 deve ser requerida no prazo de oito dias a contar da data
prevista no número anterior" — i.e. the date `s` on which the President of the Assembleia sends the decree. -/
def organicRequestWindow (s x : Nat) : Prop := s ≤ x ∧ x ≤ s + 8

/-- Source: CRP [corpo] art. 278 n.º 7 (vigor 2004-07-29) "o Presidente da República não pode
promulgar os decretos a que se refere o n.º 4 sem que decorram oito dias após a respectiva recepção".
Counting as in `organicRequestWindow` (day of receipt not counted, the eighth day must have run out):
promulgation is barred up to and including day `r + 8`. -/
def organicPromulgationBarred (r x : Nat) : Prop := x ≤ r + 8

theorem organic_bar_covers_request_window (s r : Nat) (hsr : s ≤ r) :
    ¬ ∃ x, organicRequestWindow s x ∧ ¬ organicPromulgationBarred r x := by
  unfold organicRequestWindow organicPromulgationBarred
  rintro ⟨x, h1, h2⟩; omega

/-- Mixed-convention reading (bar ends one day early): a one-day overlap iff same-day receipt. -/
theorem organic_overlap_inconsistent_counting (s r : Nat) (hsr : s ≤ r) :
    (∃ x, organicRequestWindow s x ∧ ¬ x < r + 8) ↔ (s = r) := by
  unfold organicRequestWindow
  constructor
  · rintro ⟨x, h1, h2⟩; omega
  · intro h; exact ⟨s + 8, by omega, by omega⟩

/-- Without review, an organic law can be promulgated exactly on days 9..20 after receipt. -/
theorem organic_window_nonempty (r : Nat) :
    ∀ x, (¬ organicPromulgationBarred r x ∧ x ≤ r + prDaysAR) ↔ (r + 9 ≤ x ∧ x ≤ r + 20) := by
  intro x; simp only [organicPromulgationBarred, prDaysAR]; omega

theorem review_request_before_decision : requestDays < prDaysAR := by decide

theorem late_review_impossible (r x : Nat) (h : r + requestDays < x) (h2 : x ≤ r + prDaysAR) :
    ¬ (r ≤ x ∧ x ≤ r + requestDays) ∧ (r ≤ x ∧ x ≤ r + prDaysAR) := by
  simp only [requestDays, prDaysAR] at *; omega

end Law.CRP.Promulgacao
