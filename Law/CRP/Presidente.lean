import Law.Common

/-!
# Constituição — election and mandate of the Presidente da República (arts. 121.º–131.º)

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, all vigor 1997-10-05, text read from `data/dre.sqlite3`)
* art. 126.º n.ºs 1–3: two-round majority system — elected with "mais de metade dos votos validamente
  expressos, não se considerando como tal os votos em branco"; otherwise a run-off "até ao vigésimo
  primeiro dia subsequente" between "os dois candidatos mais votados que não tenham retirado a candidatura".
* art. 125.º n.ºs 1–3: election date window (60 days before the end of the mandate / after a
  vacancy), the 90-day exclusion around elections to the Assembleia, and the 10-day shift with
  automatic prolongation of the outgoing mandate.
* art. 123.º n.ºs 1–2: no third consecutive mandate nor in the following quinquennium; resignation bar.
* art. 124.º n.ºs 1–2: 7 500 – 15 000 proposers; filing up to 30 days before the election.
* art. 122.º (age > 35), art. 127.º n.º 2 (posse), art. 128.º n.ºs 1–2 (five-year mandate).
Time is measured in days (`Nat`). `T` is the (nominal) last day of the outgoing mandate, `A` the
day of an election to the Assembleia da República, `V` the day of a vacancy.

## FINDINGS
* `first_round_unique`: at most one candidate can obtain more than half of the valid votes
  (any number of candidates, any vote profile).
* `first_round_needs_two`: if nobody wins in the first round (and some valid vote was cast), at
  least two candidates received votes — so a run-off always has two candidates with votes, unless
  withdrawals intervene.
* `runoff_decisive_iff`: in the run-off exactly one candidate has an absolute majority of valid
  votes iff the two counts differ; `runoff_tie_no_winner`: an exact tie produces no President and
  the Constitution has no tie-break; `two_candidate_loop`: with only two candidates in the first round,
  a run-off is needed only after an exact tie and repeats the same contest.
* `blank_exclusion_needed`: if blank votes counted as "validamente expressos", a two-candidate
  run-off could fail to produce an absolute majority — the exclusion in 126.º n.º 1 is what makes the
  second round decisive.
* `topTwo_ambiguous`: "os dois candidatos mais votados" is not well-defined when there is a tie for
  second place (two different admissible run-off pairs).
* `window_blocked_iff`: the 60-day window of 125.º n.º 1 is entirely excluded by 125.º n.º 2 iff
  `T − 91 ≤ A ≤ T + 30`; `shift_after_term`: in that case the shifted election (125.º n.º 3) always
  falls on or after `T` and at most `T + 130` — so the "automatic prolongation" is always needed.
* `regular_election_in_quinquennium`, `shift_reopens_eligibility` (modelling: the bar of 123.º n.º 1 is
  tested on the *election day*, and the successor's mandate is assumed to run exactly `Y` days from `E`):
  a President who completed two
  consecutive mandates is always barred from the next regular election (it falls in the quinquennium of
  123.º n.º 1) — **unless** an Assembleia election pushes it, via 125.º n.º 3, past the fifth
  anniversary, in which case he becomes eligible again for the very next election.
* `renuncia_immediate_redundant`: the bar "nas eleições imediatas" of 123.º n.º 2 is implied by the
  quinquennium bar: every vacancy election (normal or shifted) falls within 5 years of the resignation.
  (Arithmetically trivial — ≤ 250 days vs ≥ 1825 — and it assumes the vacancy occurs on the day of the
  resignation and the shift of 125.º n.º 3 is triggered only by a fully blocked window.)
* `runoff_after_term_possible`, `runoff_before_term_iff`, `election_overrun_le`: the run-off can fall
  after the nominal end of the mandate (first round in the last 21 days), and in the worst case
  (shift + run-off) the election ends at most 151 days after `T`.
* `vacancy_filing_needs_30`: candidacies (filed ≥ 30 days before the vote, 124.º n.º 2) can only be
  filed after the vacancy if the vacancy election is set more than 30 days after it.

## Left out
* Voting from abroad (121.º n.º 2), death/incapacity of candidates (124.º n.º 3), absence (129.º),
  criminal liability (130.º; the 2/3 threshold is in `Maiorias.lean`), interim substitution (132.º).
* Calendar arithmetic of "cinco anos" is abstracted by a parameter `Y ∈ [1825, 1827]` days.
-/

namespace Law.CRP.Presidente

/-! ## Vote profiles -/

/-- Votes of candidate `i` (0 beyond the list). -/
def votes (l : List Nat) (i : Nat) : Nat := l.getD i 0

theorem votes_le_sum (l : List Nat) (i : Nat) : votes l i ≤ l.sum := by
  induction l generalizing i with
  | nil => simp [votes]
  | cons a t ih =>
    cases i with
    | zero => simp [votes]
    | succ i => have := ih i; simp [votes] at *; omega

theorem votes_pair_le_sum (l : List Nat) (i j : Nat) (h : i ≠ j) : votes l i + votes l j ≤ l.sum := by
  induction l generalizing i j with
  | nil => simp [votes]
  | cons a t ih =>
    cases i with
    | zero =>
      cases j with
      | zero => exact absurd rfl h
      | succ j => have := votes_le_sum t j; simp [votes] at *; omega
    | succ i =>
      cases j with
      | zero => have := votes_le_sum t i; simp [votes] at *; omega
      | succ j => have := ih i j (by omega); simp [votes] at *; omega

/-- If every candidate other than `i` has zero votes, `i` has them all. -/
theorem votes_sum_of_others_zero (l : List Nat) (i : Nat) (h : ∀ j, j ≠ i → votes l j = 0) :
    l.sum = votes l i := by
  induction l generalizing i with
  | nil => simp [votes]
  | cons a t ih =>
    cases i with
    | zero =>
      have ht : ∀ j, votes t j = 0 := fun j => by have := h (j+1) (by omega); simpa [votes] using this
      have : t.sum = 0 := by
        have := ih 0 (fun j _ => ht j); rw [this, ht]
      simp [votes, this]
    | succ i =>
      have ha : a = 0 := by have := h 0 (by omega); simpa [votes] using this
      have := ih i (fun j hj => by have := h (j+1) (by omega); simpa [votes] using this)
      simp [votes, ha, this]

/-- Source: CRP [corpo] art. 126 n.º 1 (vigor 1997-10-05) "Será eleito Presidente da República o
candidato que obtiver mais de metade dos votos validamente expressos, não se considerando como tal os
votos em branco". `l` lists valid (non-blank) votes per candidate. -/
def electedFirst (l : List Nat) (i : Nat) : Prop := 2 * votes l i > l.sum

theorem first_round_unique (l : List Nat) (i j : Nat) (hi : electedFirst l i) (hj : electedFirst l j) :
    i = j := by
  unfold electedFirst at *
  false_or_by_contra
  have := votes_pair_le_sum l i j (by assumption); omega

theorem first_round_needs_two (l : List Nat) (hpos : l.sum > 0) (hno : ∀ i, ¬ electedFirst l i) :
    ∃ i j, i ≠ j ∧ votes l i > 0 ∧ votes l j > 0 := by
  -- some candidate has a vote
  have : ∃ i, votes l i > 0 := by
    false_or_by_contra
    rename_i hc
    have h0 : ∀ j, j ≠ 0 → votes l j = 0 := fun j _ => by
      have : ¬ votes l j > 0 := fun hh => hc ⟨j, hh⟩
      omega
    have := votes_sum_of_others_zero l 0 h0
    have : ¬ votes l 0 > 0 := fun hh => hc ⟨0, hh⟩
    omega
  obtain ⟨i, hi⟩ := this
  false_or_by_contra
  rename_i hc
  have h0 : ∀ j, j ≠ i → votes l j = 0 := fun j hj => by
    have : ¬ votes l j > 0 := fun hh => hc ⟨i, j, fun e => hj e.symm, hi, hh⟩
    omega
  have := votes_sum_of_others_zero l i h0
  exact hno i (by unfold electedFirst; omega)

/-- Run-off with valid votes `a`, `b`: candidate with `a` elected. -/
def runoffWins (a b : Nat) : Prop := 2 * a > a + b

theorem runoff_decisive_iff (a b : Nat) :
    ((runoffWins a b ∧ ¬ runoffWins b a) ∨ (runoffWins b a ∧ ¬ runoffWins a b)) ↔ a ≠ b := by
  unfold runoffWins; omega

theorem runoff_tie_no_winner (a : Nat) : ¬ runoffWins a a := by
  unfold runoffWins; omega

/-- With only two first-round candidates and no winner they are exactly tied. -/
theorem two_candidate_loop (a b : Nat) (h : ∀ i, ¬ electedFirst [a, b] i) : a = b := by
  have h0 := h 0; have h1 := h 1
  simp [electedFirst, votes] at h0 h1; omega

/-- Reading in which blanks count as validly expressed. -/
def runoffWinsWithBlanks (a b w : Nat) : Prop := 2 * a > a + b + w

theorem blank_exclusion_needed :
    ∃ a b w : Nat, a ≠ b ∧ ¬ runoffWinsWithBlanks a b w ∧ ¬ runoffWinsWithBlanks b a w :=
  ⟨50, 40, 20, by decide, by simp [runoffWinsWithBlanks], by simp [runoffWinsWithBlanks]⟩

/-- Source: CRP [corpo] art. 126 n.º 3 (vigor 1997-10-05) "A este sufrágio concorrerão apenas os
dois candidatos mais votados que não tenham retirado a candidatura." -/
def topTwo (l : List Nat) (withdrawn : Nat → Bool) (i j : Nat) : Prop :=
  i ≠ j ∧ i < l.length ∧ j < l.length ∧ withdrawn i = false ∧ withdrawn j = false ∧
  ∀ k, k < l.length → k ≠ i → k ≠ j → withdrawn k = false → votes l k ≤ votes l i ∧ votes l k ≤ votes l j

theorem topTwo_ambiguous :
    topTwo [40, 30, 30] (fun _ => false) 0 1 ∧ topTwo [40, 30, 30] (fun _ => false) 0 2 := by
  refine ⟨⟨by decide, by decide, by decide, rfl, rfl, ?_⟩, ⟨by decide, by decide, by decide, rfl, rfl, ?_⟩⟩ <;>
  · intro k hk h1 h2 _
    simp at hk
    match k, hk with
    | 0, _ => contradiction
    | 1, _ => first | contradiction | decide
    | 2, _ => first | contradiction | decide

/-- A withdrawal promotes the third: with 1 withdrawn, (0, 2) is the unique run-off pair. -/
theorem topTwo_withdrawal :
    topTwo [40, 35, 30] (fun k => k == 1) 0 2 ∧ ¬ topTwo [40, 35, 30] (fun k => k == 1) 0 1 := by
  refine ⟨⟨by decide, by decide, by decide, rfl, rfl, ?_⟩, fun h => absurd h.2.2.2.2.1 (by decide)⟩
  intro k hk h1 h2 hw
  simp at hk
  match k, hk with
  | 0, _ => contradiction
  | 1, _ => simp at hw
  | 2, _ => contradiction

/-! ## Election dates (art. 125.º) -/

/-- Source: CRP [corpo] art. 125 n.º 1 (vigor 1997-10-05) "será eleito nos sessenta dias anteriores
ao termo do mandato do seu antecessor ou nos sessenta dias posteriores à vagatura do cargo". -/
def regularWindow (T x : Nat) : Prop := T ≤ x + 60 ∧ x < T
def vacancyWindow (V x : Nat) : Prop := V < x ∧ x ≤ V + 60

/-- Source: CRP [corpo] art. 125 n.º 2 (vigor 1997-10-05) "A eleição não poderá efectuar-se nos
noventa dias anteriores ou posteriores à data de eleições para a Assembleia da República." -/
def forbidden (A x : Nat) : Prop := A ≤ x + 90 ∧ x ≤ A + 90

/-- Source: CRP [corpo] art. 125 n.º 3 (vigor 1997-10-05) "a eleição efectuar-se-á nos dez dias
posteriores ao final do período aí estabelecido, sendo o mandato do Presidente cessante
automaticamente prolongado pelo período necessário". -/
def shiftedWindow (A x : Nat) : Prop := A + 90 < x ∧ x ≤ A + 100

theorem window_blocked_iff (T A : Nat) (hT : T ≥ 200) :
    (∀ x, regularWindow T x → forbidden A x) ↔ (T ≤ A + 91 ∧ A ≤ T + 30) := by
  unfold regularWindow forbidden
  constructor
  · intro h
    have h1 := h (T - 60) (by omega)
    have h2 := h (T - 1) (by omega)
    omega
  · intro h x hx; omega

/-- The shifted election always lands in `[T, T + 130]`. -/
theorem shift_after_term (T A x : Nat) (hb : T ≤ A + 91 ∧ A ≤ T + 30) (hx : shiftedWindow A x) :
    T ≤ x ∧ x ≤ T + 130 := by
  unfold shiftedWindow at hx; omega

/-- When not fully blocked, a lawful day remains in the window. -/
theorem window_free_day (T A : Nat) (hT : T ≥ 200) (h : ¬ (T ≤ A + 91 ∧ A ≤ T + 30)) :
    ∃ x, regularWindow T x ∧ ¬ forbidden A x := by
  unfold regularWindow forbidden
  by_cases h1 : A + 91 < T
  · exact ⟨T - 1, by omega, by omega⟩
  · exact ⟨T - 60, by omega, by omega⟩

/-! ## Re-eligibility (art. 123.º) -/

/-- Five years in days. -/
def fiveYears (Y : Nat) : Prop := 1825 ≤ Y ∧ Y ≤ 1827

/-- Source: CRP [corpo] art. 123 n.º 1 (vigor 1997-10-05) "Não é admitida a reeleição para um
terceiro mandato consecutivo, nem durante o quinquénio imediatamente subsequente ao termo do segundo
mandato consecutivo." `E` = end of the second consecutive mandate. -/
def barredAfterTwo (Y E x : Nat) : Prop := E ≤ x ∧ x ≤ E + Y

/-- The successor takes office at `E` (127.º n.º 2) for five years (128.º n.º 1); the next regular
election is in the 60 days before `E + Y`: always within the quinquennium. -/
theorem regular_election_in_quinquennium (Y E x : Nat) (hY : fiveYears Y) (hx : regularWindow (E + Y) x) :
    barredAfterTwo Y E x := by
  unfold fiveYears regularWindow barredAfterTwo at *; omega

/-- … but an Assembleia election near the end of the successor's mandate can push the election out
of the quinquennium, making the two-term ex-President eligible again. -/
theorem shift_reopens_eligibility (Y E : Nat) :
    ∃ A x, (∀ z, regularWindow (E + Y) z → forbidden A z) ∧ shiftedWindow A x ∧ ¬ barredAfterTwo Y E x := by
  refine ⟨E + Y + 10, E + Y + 101, ?_, ?_, ?_⟩
  · intro z hz; unfold regularWindow forbidden at *; omega
  · unfold shiftedWindow; omega
  · unfold barredAfterTwo; omega

/-- Source: CRP [corpo] art. 123 n.º 2 (vigor 1997-10-05) "Se o Presidente da República renunciar
ao cargo, não poderá candidatar-se nas eleições imediatas nem nas que se realizem no quinquénio
imediatamente subsequente à renúncia." -/
def barredAfterResignation (Y R x : Nat) : Prop := R ≤ x ∧ x ≤ R + Y

/-- The vacancy election following a resignation at `R` (normal window, or shifted by an Assembleia
election that blocks the whole vacancy window) always lies within the quinquennium: the clause on
"eleições imediatas" adds nothing. -/
theorem renuncia_immediate_redundant (Y R A x : Nat) (hY : fiveYears Y)
    (hx : vacancyWindow R x ∨ ((∀ z, vacancyWindow R z → forbidden A z) ∧ shiftedWindow A x)) :
    barredAfterResignation Y R x := by
  unfold barredAfterResignation fiveYears at *
  rcases hx with hx | ⟨hb, hs⟩
  · unfold vacancyWindow at hx; omega
  · have := hb (R + 60) (by unfold vacancyWindow; omega)
    unfold forbidden shiftedWindow at *; omega

/-! ## Run-off timing (126.º n.º 2) and filing (124.º n.º 2) -/

/-- Source: CRP [corpo] art. 126 n.º 2 (vigor 1997-10-05) "proceder-se-á a segundo sufrágio até ao
vigésimo primeiro dia subsequente à primeira votação". -/
def runoffDay (x1 x2 : Nat) : Prop := x1 < x2 ∧ x2 ≤ x1 + 21

theorem runoff_after_term_possible (T : Nat) (hT : T ≥ 60) :
    ∃ x1 x2, regularWindow T x1 ∧ runoffDay x1 x2 ∧ x2 ≥ T :=
  ⟨T - 1, T + 20, by unfold regularWindow; omega, by unfold runoffDay; omega, by omega⟩

/-- A run-off is guaranteed to fall before the nominal end iff the first round is ≥ 22 days before it. -/
theorem runoff_before_term_iff (T x1 : Nat) :
    (∀ x2, runoffDay x1 x2 → x2 < T) ↔ x1 + 21 < T := by
  unfold runoffDay
  constructor
  · intro h; have := h (x1 + 21) (by omega); omega
  · intro h x2 hx; omega

/-- Worst case over all lawful schedules: the election (incl. run-off) ends ≤ 151 days after `T`. -/
theorem election_overrun_le (T A x1 x2 : Nat) (hT : T ≥ 200)
    (h1 : regularWindow T x1 ∨ ((∀ z, regularWindow T z → forbidden A z) ∧ shiftedWindow A x1))
    (h2 : runoffDay x1 x2) : x2 ≤ T + 151 := by
  unfold runoffDay at h2
  rcases h1 with h | ⟨hb, hs⟩
  · unfold regularWindow at h; omega
  · have := (window_blocked_iff T A hT).1 hb; have := shift_after_term T A x1 this hs; omega

/-- Source: CRP [corpo] art. 124 n.º 1 (vigor 1997-10-05) "propostas por um mínimo de 7500 e um máximo de 15000 cidadãos eleitores". -/
def proposersOk (k : Nat) : Prop := 7500 ≤ k ∧ k ≤ 15000

/-- Source: CRP [corpo] art. 124 n.º 2 (vigor 1997-10-05) "As candidaturas devem ser apresentadas
até trinta dias antes da data marcada para a eleição". -/
def filingOk (x f : Nat) : Prop := f + 30 ≤ x

theorem vacancy_filing_needs_30 (V x : Nat) (hx : vacancyWindow V x) :
    (∃ f, V < f ∧ filingOk x f) ↔ x > V + 30 := by
  unfold filingOk vacancyWindow at *
  constructor
  · rintro ⟨f, h1, h2⟩; omega
  · intro h; exact ⟨V + 1, by omega, by omega⟩

/-- Source: CRP [corpo] art. 122 (vigor 1997-10-05) "São elegíveis os cidadãos eleitores, portugueses de origem, maiores de 35 anos."
`age` = completed years. "Maior de N anos" in Portuguese legal usage means having completed N years
(cf. "maiores de 18 anos" for electoral capacity), so a 35-year-old is eligible: `age ≥ 35`
(audit fix: was `age > 35`, which would exclude 35-year-olds). -/
def eligibleAge (age : Nat) : Prop := age ≥ 35

end Law.CRP.Presidente
