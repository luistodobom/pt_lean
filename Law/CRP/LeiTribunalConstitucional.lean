import Law.Common

/-!
# Lei do Tribunal Constitucional (Lei n.º 28/82) — election, quorum, procedural deadlines, admissibility

## What is formalized
Text read from `data/dre.sqlite3`, act key `Lei 28/1982`, ctx `corpo` (one consolidated version per
article in the DB; the vigor date of each article is cited). Constitutional provisions are re-stated
locally from `Decreto de aprovação da Constituição - Diário da República 86/1976` (cited "CRP").

* Election of judges by the AR: art. 14.º n.ºs 1–3 (lists of 25–50 Deputados, one list per Deputado),
  art. 16.º n.ºs 3–4 (one list per ballot; ⅔ of present, > absolute majority in office).
* Co-optation: art. 17.º n.ºs 1, 3, art. 19.º n.ºs 3–4 (≤ v names per ballot, designated with ≥ 7 votes).
* Mandate and retirement: art. 21.º n.ºs 1–2, art. 23.º n.º 1, art. 23.º-A n.ºs 3–4, art. 114.º;
  CRP art. 222.º n.º 3.
* President and Vice-President: art. 37.º n.ºs 1, 4 (term), art. 38.º n.ºs 3, 5 (9 / 8 votes).
* Sections, quorum, votes: art. 39.º n.º 2, art. 41.º n.º 1, art. 42.º n.ºs 1–3, art. 43.º n.º 6
  (holidays keeping all quorums), art. 50.º n.ºs 2–3 (distribution share of the VP).
* Preventive review: CRP art. 278.º n.ºs 3, 8, art. 279.º n.º 2; LTC arts. 52.º n.º 3, 54.º,
  56.º n.ºs 3–4, 57.º n.ºs 1–3, 58.º n.ºs 1–2, 59.º n.ºs 1–3, 60.º.
* Successive review: arts. 62.º, 63.º n.º 2, 64.º n.º 3, 65.º n.ºs 1–3.
* Concrete review: CRP art. 280.º n.ºs 1–5 vs LTC art. 70.º n.ºs 1, 2, 5, art. 72.º n.ºs 1–4,
  art. 75.º n.º 1, art. 76.º n.º 2, art. 84.º n.ºs 1–3; art. 56.º n.º 2 (transfer of a term ending on
  a closed day).
* Processes on the PR and on mandates: arts. 88.º n.ºs 2–3, 89.º n.º 3, 91.º-A n.ºs 1–4, 102.º-B
  n.ºs 2, 5, 102.º-D n.ºs 2–4.
* Electoral processes: arts. 93.º n.ºs 3–4, 94.º n.ºs 1, 3–5, 95.º, 100.º n.ºs 2–4.
* Parties: art. 103.º-C n.ºs 4, 5, 8, art. 103.º-F a)–b).

## FINDINGS
* `at_most_one_list_elected`: under art. 16.º n.ºs 3–4 at most one list can be elected in a ballot
  (⅔ + ⅔ > 1, and the absolute-majority clause excludes the empty case `p = 0`), so with
  art. 14.º n.º 2 (lists as long as the vacancies) all vacancies are filled in one go or none.
  `lists_bound` / `lists_230`: art. 14.º n.ºs 1 and 3 allow at most ⌊D/25⌋ lists — 9 with 230.
  `opposing_dominates_absence` + `opposing_strictly_better`: a bloc blocks more effectively by attending
  and voting against than by staying away (60 Deputados block when present, not when absent).
* `coopt_designated_bound`, `coopt_no_overdesignation_le2`, `coopt_overdesignation`: art. 19.º n.º 4
  ("designado o indigitado que obtiver um mínimo de 7 votos") combined with n.º 3 (up to `v` names per
  ballot) can designate **more indigitados than vacancies**: with 10 co-opting judges and the 3
  co-opted seats vacant, four names can reach 7 votes (an explicit valid ballot profile is checked; the
  quota clause of n.º 3 only limits votes for non-judges, so it never binds if the four indigitados are
  judges of other courts; acceptance, n.º 4 in fine, is not modelled).
  With ≤ 2 vacancies this is impossible. The law has no tie-break for the surplus.
* `ten_year_branch_redundant` / `art114_makes_ten_year_branch_live`: in art. 23.º-A n.º 4, the
  alternative "ao menos, durante 10 anos, consecutivos ou interpolados" is implied by "até ao termo do
  respectivo mandato" for any service made of a single non-renewable mandate (art. 21.º n.º 2, CRP
  222.º n.º 3): 10 years of service require the 9-year term to have been reached (the surplus is the
  hold-over of art. 21.º n.º 1). It only has independent content through art. 114.º (time as vogal da
  Comissão Constitucional).
* `presidency_full_terms_halfmandate`, `presidency_full_terms_two_years`: art. 37.º n.º 1 (term =
  half the 9-year mandate) and n.º 4 (2 judicial years) are incompatible; under n.º 1 a judge can hold at
  most two full presidential terms (one reconduction) and two only if elected on the first day of his own
  mandate; under n.º 4 up to four. Months granularity (`e = 0` = elected in the first month); the
  hold-over of art. 21.º n.º 1 (functions continue until the successor's posse) is ignored.
* `pres_unique`, `pres_two_thirds`, `pres_blocking_six`, `pres_no_termination`,
  `pres_impossible_small_court`: the 9/8-vote rule of art. 38.º n.º 3 always yields at most one winner,
  9 is exactly ⅔ of 13, but the procedure has **no termination guarantee**: a bloc of 6 judges blocks
  every ballot forever, and with ≤ 7 judges in office no President can ever be elected although the
  plenary can still meet (art. 42.º n.º 1 quorum is relative, the 8/9 thresholds are absolute).
* `plenary_quorum_iff`, `section_quorum_iff`, `decision_min_votes`, `decision_min_votes_tight`:
  under art. 42.º any deliberation carried with quorum has more than a quarter of the members' votes,
  and this is tight: 4 of 13 judges (2 of 5 in a section, using the casting vote) suffice.
* `sections_need_vp_seat`: the composition of art. 41.º n.º 1 (3 sections × (P or VP + 4)) is only
  satisfiable with 13 judges if the VP occupies an ordinary seat in a section he does not preside —
  exactly the arrangement presupposed by art. 39.º n.º 2 ("presidindo a uma das secções a que não
  pertença"). `sections_quorum_imply_plenary`: with that arrangement, if all three sections keep their
  quorum (art. 43.º n.º 6) the plenary automatically has its quorum; `holiday_max_six` /
  `holiday_six_attained`: at most 6 judges can be on holiday simultaneously, and 6 is attainable;
  `plenary_quorum_not_sections`: the converse fails.
* `vp_share`: art. 50.º n.ºs 2–3 give the VP exactly 1/45 of the 3rd-species cases (the other 11
  judges 4/45 each).
* `prev_fits_crp`, `prev_tight`: every schedule respecting LTC arts. 57.º–59.º has the acórdão drafted
  by day 17 after receipt, i.e. within the 25 days of CRP 278.º n.º 8 with 8 days to spare (numerically
  the 8-day request term of CRP 278.º n.º 3, so it fits even counted from the PR's receipt of the
  diploma), whether the decision or the acórdão counts as the pronouncement; 17 is attainable. Caveats:
  art. 59.º n.º 3 times only the drafting ("no prazo de sete dias, e sua subsequente assinatura"), the
  signature itself has no term; and the model takes the decision at the session of 59.º n.º 1.
  `prev_decision_floor` / `urgency_reading_floor` / `urgency_reading_shortenable`: art. 59.º n.º 2
  (decision not before 2 days after the memo copies) forces the decision on day ≥ 2; if art. 60.º is
  read as not shortening that minimum, the PR's urgency power of CRP 278.º n.º 8 cannot be honoured for
  urgencies below 2 days — only the reading in which art. 60.º also shortens the 2-day wait is
  compatible with the Constitution for every urgency.
  `prev_decision_before_reply` / `prev_can_wait_reply`: nothing obliges the Court to wait for the
  3-day reply of art. 54.º (a compliant decision on day 2 precedes it), but the Court can always wait
  for it, even with the 2-day dilação and a deficiency round (`prev_can_wait_reply_correction`).
  `dilacao_literal_dead`: read literally ("Aos mesmos prazos" = prazos of secções III e IV of
  art. 56.º n.º 3) the preventive-review branch of art. 56.º n.º 4 can never apply.
* `successive_unbounded`, `successive_min`, `successive_min_shortened`: successive review has no
  maximum duration (arts. 63.º n.º 2, 65.º n.º 2 fix only minima); its minimum from the memo is 30
  days, 23 with art. 65.º n.º 3 ("até metade" of 15 days = 7,5, so 8 whole days, `half_of_fifteen`).
  `rehearing_choice`: in art. 64.º n.º 3 the 10-day extension ends no earlier than a fresh 15-day hearing
  iff the new request arrives by day 25 of the initial 30; `rehearing_choice_strict`: strictly later iff by
  day 24 (on day 25 both end on day 40).
* `crp280_injective`, `ltc_extra_grounds`, `ltc_d_wider`: the CRP 280.º grounds embed injectively in the
  LTC 70.º grounds (h) and i) are LTC-only);
  LTC 70.º n.º 1 d) still admits "lei geral da República" as an illegality parameter, which CRP 280.º
  n.º 2 b) (2004 text) no longer contains. `mp_duty_crp_subset_ltc`, `mp_duty_strictly_wider`: the
  MP's duty to appeal in LTC 72.º n.º 3 contains the CRP 280.º n.ºs 3 and 5 duties and is strictly wider;
  `mp_abstention_conflict_iff`: the n.º 4 dispensation (constant jurisprudence) collides with the
  unconditional constitutional duty exactly in conforming refusal cases of grounds a) and c) — under the
  modelling assumption `coherentCase` that a g) decision never conforms to constant jurisprudence (if the
  TC's jurisprudence later turned in favour of the norm, g) cases would collide too).
  `bf_needs_raiser` (even the MP may appeal under b)/f) only if it raised the question),
  `refusal_ignores_ordinary`, `mandatory_ordinary_excludes`, `admissible_days_mono`.
  `transfer_weekend_only`: with only weekends closed, the transferred term of art. 56.º n.º 2 is open and
  at most 2 days later.
* `impediment_compatible_iff`: art. 89.º n.º 3 (decide within 5 days) is compatible with the expert
  pipeline of art. 88.º n.ºs 2–3 (applied by 89.º n.º 1) for every report timing iff the experts are
  designated by day 2. `loss_mandate_bound`: art. 91.º-A ends within 17 days of the AR deliberation;
  `ar_elections_bound`: art. 102.º-D within 15 days of the election; `cne_bound`: art. 102.º-B
  within 4 days of knowledge.
* `correction_fits_iff`: in PR candidacies, a 2-day correction (art. 93.º n.º 3) fits in the 6-day
  decision window (n.º 4) iff the irregularity is notified by day 4; `pr_candidacy_bound`: the
  definitive list is communicated within 12 days of the end of the filing period (arts. 93–95).
  `apuramento_bound`: art. 100.º judgment by the 3rd day after filing.
* `party_appeal_bound`: art. 103.º-C deadlines that are fixed add up to 20 days of party/appellant
  time (petition, response, appeal, counter-allegation: 4 × 5); the Court's 20-day terms run only from the end of the (unbounded) diligências.
* `pattern_never_triggers`, `pattern_rate`: art. 103.º-F a) (3 consecutive years or 5 in 10) never
  triggers for a party that skips its accounts 2 years out of every 5, forever — 40 % of the years.
  `five_in_ten_not_three`: the two triggers are independent.

## Deliberately left out
* Arts. 1–11-A (competences), 13 (eligibility), 22, 24–35 (status), 44–48, 47-A–47-F (finance),
  64-A, 66–69, 71, 73, 74, 75-A, 77–83, 85–87, 90–91, 92, 96–99, 101–103-B, 103-D–E, 104–115 —
  either non-quantitative, purely referential (to electoral laws, CPC, Lei 64/78), or with deadlines
  already captured by the pipelines above. Art. 99.º and 102.º-C are flagged revoked in the DB.
* Judicial holidays calendar (art. 43.º n.ºs 1–5, 56.º n.º 3) beyond the reading of 56.º n.º 4.
* The CRP composition results (222.º, 163.º h), 281.º n.º 3) already proved in
  `Law/CRP/TribunalConstitucional.lean` are not repeated.
-/

namespace Law.CRP.LeiTribunalConstitucional

/-! ## 1. Election of judges by the Assembleia da República (arts. 14.º, 16.º) -/

/-- Source: Lei 28/1982 [corpo] art. 14 n.º 1 (vigor 1998-02-27) "são apresentadas em lista completa
por um mínimo de 25 e um máximo de 50 Deputados"; n.º 3 "Nenhum Deputado pode subscrever mais de uma
lista de candidatura." Subscriber sets are therefore disjoint: their sizes add up to at most `D`. -/
def validSubscriptions (D : Nat) (ls : List Nat) : Prop :=
  (∀ x ∈ ls, 25 ≤ x ∧ x ≤ 50) ∧ ls.sum ≤ D

theorem length_mul_le_sum (ls : List Nat) (h : ∀ x ∈ ls, 25 ≤ x) : ls.length * 25 ≤ ls.sum := by
  induction ls with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [List.sum_cons, List.length_cons, Nat.succ_mul]; omega

theorem lists_bound (D : Nat) (ls : List Nat) (h : validSubscriptions D ls) : ls.length * 25 ≤ D := by
  have := length_mul_le_sum ls (fun x hx => (h.1 x hx).1); have := h.2; omega

theorem lists_230 (ls : List Nat) (h : validSubscriptions 230 ls) : ls.length ≤ 9 := by
  have := lists_bound 230 ls h; omega

theorem lists_230_tight : validSubscriptions 230 (List.replicate 9 25) := by
  refine ⟨?_, by decide⟩
  intro x hx; simp at hx; omega

/-- Source: Lei 28/1982 [corpo] art. 16 n.º 4 (vigor 1998-02-27) "Consideram-se eleitos os candidatos
que obtiverem o voto de dois terços dos deputados presentes, desde que superior à maioria absoluta dos
deputados em efectividade de funções." `v` votes, `p` present, `i` in office. -/
def electedAR (v p i : Nat) : Prop := 3 * v ≥ 2 * p ∧ 2 * v > i

/-- Source: Lei 28/1982 [corpo] art. 16 n.º 3 (vigor 1998-02-27) "não podendo votar em mais de uma
lista": votes for two lists add up to at most the number present. The "all vacancies or none" corollary
(art. 14.º n.º 2, lists as long as the vacancies) is a prose consequence, not a separate Lean statement. -/
theorem at_most_one_list_elected (v1 v2 p i : Nat) (h : v1 + v2 ≤ p)
    (h1 : electedAR v1 p i) (h2 : electedAR v2 p i) : False := by
  unfold electedAR at *; omega

/-- An election needs an absolute majority of those in office to be present. -/
theorem election_needs_attendance (v p i : Nat) (hv : v ≤ p) (h : electedAR v p i) : 2 * p > i := by
  unfold electedAR at h; omega

/-- A bloc of `b` opponents: attending and voting against is at least as effective as absence. -/
theorem opposing_dominates_absence (s o b i : Nat) (h : electedAR s (s + o + b) i) :
    electedAR s (s + o) i := by
  unfold electedAR at *; omega

theorem opposing_strictly_better :
    electedAR 140 (140 + 20) 230 ∧ ¬ electedAR 140 (140 + 20 + 60) 230 := by
  unfold electedAR; omega

/-! ## 2. Co-optation (arts. 17.º, 19.º) -/

/-- Source: Lei 28/1982 [corpo] art. 19 n.º 4 (vigor 1998-02-27) "Considera-se designado o indigitado
que obtiver um mínimo de 7 votos na mesma votação". -/
def designatedVotes : Nat := 7

/-- Number of indigitados reaching the threshold, given their vote counts. -/
def nDesignated (cs : List Nat) : Nat := (cs.filter (fun c => decide (designatedVotes ≤ c))).length

theorem nDesignated_mul_le (cs : List Nat) : nDesignated cs * 7 ≤ cs.sum := by
  induction cs with
  | nil => simp [nDesignated]
  | cons a t ih =>
    unfold nDesignated at *
    by_cases ha : designatedVotes ≤ a
    · simp [ha, List.sum_cons, Nat.succ_mul]; unfold designatedVotes at ha; omega
    · simp [ha, List.sum_cons]; omega

/-- Source: Lei 28/1982 [corpo] art. 19 n.º 3 (vigor 1998-02-27) "não podendo votar num número de
indigitados superior ao das vagas a preencher": `n` cooptantes, `v` vacancies, so at most `n·v` votes. -/
theorem coopt_designated_bound (n v : Nat) (cs : List Nat) (h : cs.sum ≤ n * v) :
    nDesignated cs * 7 ≤ n * v := Nat.le_trans (nDesignated_mul_le cs) h

/-- Source: Lei 28/1982 [corpo] art. 17 n.º 3 (vigor 1900-01-01): AR vacancies are filled first, so the
co-opting body is the 10 elected judges. With ≤ 2 vacancies no over-designation is possible. -/
theorem coopt_no_overdesignation_le2 (v : Nat) (hv : v ≤ 2) (cs : List Nat) (h : cs.sum ≤ 10 * v) :
    nDesignated cs ≤ v := by
  have := coopt_designated_bound 10 v cs h; omega

/-- A ballot: the list of names (0..3) marked. Valid under 19.º n.º 3 with `v` vacancies if it has
no repetitions and at most `v` names. -/
def validBallot (v : Nat) (b : List Nat) : Bool := b.Nodup && decide (b.length ≤ v)

def votesFor (bs : List (List Nat)) (x : Nat) : Nat := bs.countP (fun b => b.contains x)

/-- Ten valid 3-name ballots under which four indigitados reach 7 votes for 3 vacancies (votes 8, 8, 7,
7). The quota clause of n.º 3 ("nem num número de indigitados que não sejam juízes dos restantes
tribunais que afecte a quota") is not modelled; it cannot bind when the four names are career judges. -/
def overBallots : List (List Nat) :=
  [[1,2,3],[1,2,3],[0,2,3],[0,2,3],[0,1,3],[0,1,3],[0,1,3],[0,1,2],[0,1,2],[0,1,2]]

theorem coopt_overdesignation :
    overBallots.length = 10 ∧ overBallots.all (validBallot 3) = true ∧
    (List.range 4).all (fun x => decide (designatedVotes ≤ votesFor overBallots x)) = true := by
  decide

/-! ## 3. Mandate, retirement (arts. 21.º, 23.º, 23.º-A, 114.º) — months -/

/-- Source: Lei 28/1982 [corpo] art. 21 n.º 1 (vigor 1998-02-27) "designados por um período de nove
anos, contados da data da posse, e cessam funções com a posse do juiz designado para ocupar o respectivo
lugar"; n.º 2 "não é renovável" (CRP [corpo] art. 222 n.º 3, vigor 1997-10-05). -/
def termMonths : Nat := 108

/-- A (single, non-renewable) mandate: months served and whether it reached its term. Early cessation
(art. 23.º n.º 1) means service shorter than the term; reaching the term means at least 108 months
(the excess is the hold-over until the successor's posse). -/
structure Mandate where
  served : Nat
  reachedTerm : Bool

def Mandate.consistent (m : Mandate) : Prop :=
  (m.reachedTerm = true → termMonths ≤ m.served) ∧ (m.reachedTerm = false → m.served < termMonths)

/-- Source: Lei 28/1982 [corpo] art. 23-A n.º 4 (vigor 1998-02-27) "a aposentação voluntária só pode
ser requerida ... quando o subscritor tiver exercido o cargo de juiz do Tribunal Constitucional até ao
termo do respectivo mandato ou, ao menos, durante 10 anos, consecutivos ou interpolados" (salvo
impossibilidade física permanente). `extra` = months counted by art. 114.º. -/
def retirementTCCondition (m : Mandate) (extra : Nat) (incapacity : Bool) : Prop :=
  incapacity = true ∨ m.reachedTerm = true ∨ 120 ≤ m.served + extra

/-- Source: Lei 28/1982 [corpo] art. 23-A n.º 3 (vigor 1998-02-27) a) "doze anos de serviço, qualquer
que seja a sua idade"; b) "40 anos de idade e reúnam dez anos de serviço" (years). -/
def retirementServiceCondition (yearsService age : Nat) : Prop :=
  12 ≤ yearsService ∨ (40 ≤ age ∧ 10 ≤ yearsService)

/-- Near-definitional: `Mandate.consistent` encodes that service is one non-renewable mandate (art. 21.º
n.º 2) and that early cessation means fewer than 108 months; transitional pre-1997 renewable mandates and
service in separate mandates are outside the model. -/
theorem ten_year_branch_redundant (m : Mandate) (hc : m.consistent) (h : 120 ≤ m.served) :
    m.reachedTerm = true := by
  cases hr : m.reachedTerm
  · have := hc.2 hr; unfold termMonths at this; omega
  · rfl

/-- Source: Lei 28/1982 [corpo] art. 114 (vigor 1995-09-06) "O tempo de exercício de funções como vogal
da Comissão Constitucional é equiparado ... ao tempo de exercício de funções como juiz". -/
theorem art114_makes_ten_year_branch_live :
    ∃ m : Mandate, m.consistent ∧ m.reachedTerm = false ∧ retirementTCCondition m 60 false := by
  refine ⟨⟨70, false⟩, ?_, rfl, ?_⟩
  · unfold Mandate.consistent termMonths; simp
  · unfold retirementTCCondition; simp

/-- Without art. 114.º time and without incapacity, the TC condition reduces to "reached the term". -/
theorem retirement_condition_reduces (m : Mandate) (hc : m.consistent) :
    retirementTCCondition m 0 false ↔ m.reachedTerm = true := by
  unfold retirementTCCondition
  constructor
  · rintro (h | h | h)
    · simp at h
    · exact h
    · exact ten_year_branch_redundant m hc (by omega)
  · intro h; exact Or.inr (Or.inl h)

/-! ## 4. President and Vice-President (arts. 37.º, 38.º) -/

/-- Source: Lei 28/1982 [corpo] art. 37 n.º 1 (vigor 1998-02-27) "exercem funções por um período igual
a metade do mandato de juiz do Tribunal Constitucional, podendo ser reconduzidos" (54 months). -/
def presTermHalf : Nat := termMonths / 2
/-- Source: Lei 28/1982 [corpo] art. 37 n.º 4 (vigor 1998-02-27) "O presidente e o vice-presidente são
eleitos por 2 anos judiciais e podem ser reconduzidos" (24 months). -/
def presTermTwoYears : Nat := 24

/-- Full presidential terms of length `L` that fit in the rest of the judge's mandate after month `e`. -/
def fullTerms (L e : Nat) : Nat := (termMonths - e) / L

theorem presidency_full_terms_halfmandate (e : Nat) :
    fullTerms presTermHalf e ≤ 2 ∧ (fullTerms presTermHalf e = 2 ↔ e = 0) := by
  unfold fullTerms presTermHalf termMonths; omega

theorem presidency_full_terms_two_years (e : Nat) :
    fullTerms presTermTwoYears e ≤ 4 ∧ (fullTerms presTermTwoYears e = 4 ↔ e ≤ 12) := by
  unfold fullTerms presTermTwoYears termMonths; omega

theorem art37_readings_incompatible : presTermHalf ≠ presTermTwoYears := by decide

/-- Source: Lei 28/1982 [corpo] art. 38 n.º 3 (vigor 1998-02-27) "Considera-se eleito presidente o juiz
que, na mesma votação, obtiver o mínimo de 9 votos; se, após 4 votações, ... somente os 2 nomes mais
votados ...; se, ao fim de mais 4 votações, ... considera-se eleito o juiz que primeiro obtiver 8 votos".
Threshold at ballot `b` (1-based). -/
def presThreshold (b : Nat) : Nat := if b ≤ 8 then 9 else 8

/-- Source: Lei 28/1982 [corpo] art. 38 n.º 5 (vigor 1998-02-27) "Considera-se eleito vice-presidente o
juiz que obtiver o mínimo de 8 votos". -/
def vpThreshold : Nat := 8

theorem presThreshold_ge_vp (b : Nat) : vpThreshold ≤ presThreshold b := by
  unfold presThreshold vpThreshold; split <;> omega

/-- Each judge casts one vote: at most one name reaches the threshold in a ballot. -/
theorem pres_unique (b v1 v2 : Nat) (h : v1 + v2 ≤ 13) (h1 : presThreshold b ≤ v1)
    (h2 : presThreshold b ≤ v2) : False := by
  have := presThreshold_ge_vp b; unfold vpThreshold at this; omega

/-- 9 votes is exactly a ⅔ majority of the 13 judges. -/
theorem pres_two_thirds (v : Nat) : 3 * v ≥ 2 * 13 ↔ presThreshold 1 ≤ v := by
  unfold presThreshold; simp; omega

/-- A bloc of 6 judges never voting for `X` blocks `X` in every ballot. -/
theorem pres_blocking_six (b v : Nat) (h : v + 6 ≤ 13) : v < presThreshold b := by
  unfold presThreshold; split <;> omega

/-- With a stable 7–6 split, no ballot ever elects: the procedure has no termination guarantee. -/
theorem pres_no_termination : ∀ b : Nat, ¬ (presThreshold b ≤ 7) ∧ ¬ (presThreshold b ≤ 6) := by
  intro b; unfold presThreshold; split <;> omega

/-- Source: Lei 28/1982 [corpo] art. 42 n.º 1 (vigor 1900-01-01) "só pode funcionar estando presente a
maioria dos respectivos membros em efectividade de funções, incluindo o presidente ou o vice-presidente". -/
def quorum (members present : Nat) (presOrVP : Bool) : Prop := 2 * present > members ∧ presOrVP = true

/-- With ≤ 7 judges in office the plenary can meet but can never elect a President or a VP. -/
theorem pres_impossible_small_court (n p b v : Nat) (hn : n ≤ 7) (hp : p ≤ n) (hv : v ≤ p) :
    v < presThreshold b ∧ v < vpThreshold := by
  have := presThreshold_ge_vp b; unfold vpThreshold at *; omega

theorem small_court_has_quorum : quorum 7 4 true := by unfold quorum; decide

/-! ## 5. Quorum, deliberation, sections, holidays, distribution (arts. 39.º, 41.º–43.º, 50.º) -/

theorem plenary_quorum_iff (p : Nat) : quorum 13 p true ↔ 7 ≤ p := by unfold quorum; simp; omega
theorem section_quorum_iff (p : Nat) : quorum 5 p true ↔ 3 ≤ p := by unfold quorum; simp; omega

/-- Source: Lei 28/1982 [corpo] art. 42 n.º 2 (vigor 1900-01-01) "As deliberações são tomadas à
pluralidade de votos dos membros presentes"; n.º 3 "o presidente, ou o vice-presidente, quando o
substitua, dispõe de voto de qualidade". All present vote yes/no; `chairYes` = chair voted yes. -/
def carried (yes no : Nat) (chairYes : Bool) : Prop := yes > no ∨ (yes = no ∧ chairYes = true)

theorem decision_min_votes (m yes no : Nat) (chair : Bool) (hq : quorum m (yes + no) true)
    (hc : carried yes no chair) : 4 * yes > m := by
  unfold quorum carried at *; omega

theorem decision_min_votes_tight :
    (quorum 13 (4 + 4) true ∧ carried 4 4 true) ∧ (quorum 5 (2 + 2) true ∧ carried 2 2 true) := by
  unfold quorum carried; decide

/-- A binary question put to a quorate body is always decided one way or the other. -/
theorem binary_always_decided (yes no : Nat) (chair : Bool) :
    carried yes no chair ∨ carried no yes (!chair) := by
  unfold carried; cases chair <;> simp <;> omega

/-- Source: Lei 28/1982 [corpo] art. 41 n.º 1 (vigor 1998-02-27) "Haverá três secções não
especializadas, cada uma delas constituída pelo presidente ou pelo vice-presidente do Tribunal e por mais
quatro juízes." 12 ordinary seats must be filled by distinct judges other than the President (who
presides); `vpSeat` = 1 if the VP also takes an ordinary seat. -/
theorem sections_need_vp_seat (vpSeat : Nat) (hv : vpSeat ≤ 1) :
    3 * 4 ≤ (13 - 2) + vpSeat ↔ vpSeat = 1 := by omega

/-- Absences with the arrangement forced above (art. 39.º n.º 2): section 1 = P (presiding) + VP + 3,
section 2 = P (presiding) + 4, section 3 = VP (presiding) + 4. `pA`, `vA` ∈ {0,1}. -/
structure Absence where
  pA : Nat
  vA : Nat
  a : Nat
  b : Nat
  c : Nat

def Absence.wf (x : Absence) : Prop := x.pA ≤ 1 ∧ x.vA ≤ 1 ∧ x.a ≤ 3 ∧ x.b ≤ 4 ∧ x.c ≤ 4

def Absence.total (x : Absence) : Nat := x.pA + x.vA + x.a + x.b + x.c

/-- Source: Lei 28/1982 [corpo] art. 43 n.º 6 (vigor 2015-04-11) "devendo ficar assegurada a permanente
existência do quórum de funcionamento do plenário e de cada uma das secções do Tribunal". -/
def Absence.sectionsOK (x : Absence) : Prop :=
  quorum 5 (5 - (x.pA + x.vA + x.a)) (decide (x.pA + x.vA < 2)) ∧
  quorum 5 (5 - (x.pA + x.b)) (decide (x.pA + x.vA < 2)) ∧
  quorum 5 (5 - (x.vA + x.c)) (decide (x.pA + x.vA < 2))

def Absence.plenaryOK (x : Absence) : Prop := quorum 13 (13 - x.total) (decide (x.pA + x.vA < 2))

theorem sections_quorum_imply_plenary (x : Absence) (hw : x.wf) (h : x.sectionsOK) : x.plenaryOK := by
  unfold Absence.sectionsOK Absence.plenaryOK Absence.total quorum Absence.wf at *
  obtain ⟨⟨h1, h1'⟩, ⟨h2, _⟩, ⟨h3, _⟩⟩ := h
  exact ⟨by omega, h1'⟩

theorem holiday_max_six (x : Absence) (hw : x.wf) (h : x.sectionsOK) : x.total ≤ 6 := by
  unfold Absence.sectionsOK Absence.total quorum Absence.wf at *
  obtain ⟨⟨h1, _⟩, ⟨h2, _⟩, ⟨h3, _⟩⟩ := h
  omega

theorem holiday_six_attained : (⟨0, 0, 2, 2, 2⟩ : Absence).sectionsOK ∧
    (⟨0, 0, 2, 2, 2⟩ : Absence).total = 6 := by
  unfold Absence.sectionsOK Absence.total quorum; decide

theorem plenary_quorum_not_sections : (⟨0, 0, 0, 2, 4⟩ : Absence).plenaryOK ∧
    ¬ (⟨0, 0, 0, 2, 4⟩ : Absence).sectionsOK := by
  unfold Absence.sectionsOK Absence.plenaryOK Absence.total quorum; decide

/-- Source: Lei 28/1982 [corpo] art. 50 n.º 2 (vigor 1998-02-27) "Ao presidente não são distribuídos
processos para relato"; n.º 3 "sendo-lhe [ao vice-presidente] distribuído apenas um quarto dos
processos da 3.ª espécie que couberem a cada um dos restantes juízes". `x` = share of each of the 11
other judges, `y` = VP share, `N` total. -/
theorem vp_share (N x y : Nat) (hy : 4 * y = x) (hN : N = 11 * x + y) : 45 * y = N ∧ 45 * x = 4 * N := by
  omega

/-! ## 6. Preventive review (CRP 278.º–279.º; LTC 52.º–61.º) — days after receipt of the request -/

/-- Source: CRP [corpo] art. 278 n.º 3 (vigor 2004-07-29) "deve ser requerida no prazo de oito dias a
contar da data da recepção do diploma"; Lei 28/1982 [corpo] art. 57 n.º 1 (vigor 1989-09-12) "devem ser
apresentados no prazo de oito dias referido ... nos n.os 3 e 6 do mesmo artigo". -/
def requestDays : Nat := 8
/-- Source: CRP [corpo] art. 278 n.º 8 (vigor 2004-07-29) "O Tribunal Constitucional deve pronunciar-se
no prazo de 25 dias, o qual, no caso do n.º 1, pode ser encurtado pelo Presidente da República, por
motivo de urgência." -/
def crpDecisionDays : Nat := 25

/-- A preventive-review schedule (days counted from the entry of the request).
* Source: Lei 28/1982 [corpo] art. 57 n.º 2 (vigor 1989-09-12) "É de 1 dia o prazo para o presidente
  ... admitir o pedido".
* Source: Lei 28/1982 [corpo] art. 58 n.º 1 (vigor 1989-09-12) "A distribuição é feita no prazo de 1 dia,
  contado do dia da entrada do pedido"; n.º 2 "no prazo de cinco dias, elaborar um memorando".
* Source: Lei 28/1982 [corpo] art. 59 n.º 1 (vigor 1989-09-12) "sessão plenária a realizar no prazo de
  dez dias a contar do recebimento do pedido"; n.º 2 "A decisão não deve ser proferida antes de decorridos
  dois dias sobre a entrega das cópias do memorando"; n.º 3 "elaboração do acórdão, no prazo de sete
  dias". -/
structure PrevSchedule where
  adm : Nat
  dist : Nat
  memo : Nat
  session : Nat
  acordao : Nat

def PrevSchedule.valid (s : PrevSchedule) : Prop :=
  s.adm ≤ 1 ∧ s.dist ≤ 1 ∧ s.dist ≤ s.memo ∧ s.memo ≤ s.dist + 5 ∧ s.memo + 2 ≤ s.session ∧
  s.session ≤ 10 ∧ s.session ≤ s.acordao ∧ s.acordao ≤ s.session + 7

/-- The acórdão is drafted by day 17 (`s.acordao ≤ 17` is the content), leaving 8 days of the 25; the
slack equals the 8-day request term (`requestDays`), so the bound also holds counting from the PR's receipt
of the diploma. Modelling: the decision is taken at the session of art. 59.º n.º 1; the signature
("subsequente assinatura", 59.º n.º 3) is untimed and not covered. -/
theorem prev_fits_crp (s : PrevSchedule) (h : s.valid) :
    s.session ≤ s.acordao ∧ s.acordao + requestDays ≤ crpDecisionDays := by
  unfold PrevSchedule.valid at h; unfold requestDays crpDecisionDays; omega

theorem prev_tight : (⟨1, 1, 6, 10, 17⟩ : PrevSchedule).valid := by
  unfold PrevSchedule.valid; decide

theorem prev_decision_floor (s : PrevSchedule) (h : s.valid) : 2 ≤ s.session := by
  unfold PrevSchedule.valid at h; omega

/-- Source: Lei 28/1982 [corpo] art. 60 (vigor 1989-09-12) "Os prazos referidos nos artigos anteriores
são encurtados pelo presidente do Tribunal, quando o Presidente da República haja usado a faculdade ...
do n.º 8 do artigo 278.º". Reading A: the 2-day wait of 59.º n.º 2 stays (only maxima shrink to `k`). -/
def urgentA (k : Nat) (s : PrevSchedule) : Prop :=
  s.dist ≤ s.memo ∧ s.memo + 2 ≤ s.session ∧ s.session ≤ k

/-- Reading B: the 2-day wait is itself a "prazo" shortened under art. 60.º. -/
def urgentB (k : Nat) (s : PrevSchedule) : Prop :=
  s.dist ≤ s.memo ∧ s.memo ≤ s.session ∧ s.session ≤ k

theorem urgency_reading_floor (k : Nat) : (∃ s, urgentA k s) ↔ 2 ≤ k := by
  constructor
  · rintro ⟨s, h1, h2, h3⟩; omega
  · intro hk; exact ⟨⟨0, 0, 0, 2, 2⟩, by unfold urgentA; simp; omega⟩

/-- Trivial witness (everything on day 0): under reading B no fixed minimum survives. -/
theorem urgency_reading_shortenable (k : Nat) : ∃ s, urgentB k s :=
  ⟨⟨0, 0, 0, 0, 0⟩, by unfold urgentB; simp⟩

/-- Source: Lei 28/1982 [corpo] art. 54 (vigor 1900-01-01) "para, querendo, se pronunciar sobre ele no
prazo de 30 dias ou, tratando-se de fiscalização preventiva, de 3 dias"; art. 56 n.º 4 (vigor
1998-02-27) dilação "de 2 dias" for organs outside the continent (reading where it applies). -/
def replyEnd (adm : Nat) (outside : Bool) : Nat := adm + 3 + (if outside then 2 else 0)

theorem prev_decision_before_reply :
    ∃ s : PrevSchedule, s.valid ∧ s.session < replyEnd s.adm false := by
  exact ⟨⟨0, 0, 0, 2, 2⟩, by unfold PrevSchedule.valid; decide, by unfold replyEnd; decide⟩

theorem prev_can_wait_reply (adm : Nat) (outside : Bool) (ha : adm ≤ 1) :
    ∃ s : PrevSchedule, s.valid ∧ s.adm = adm ∧ replyEnd adm outside ≤ s.session := by
  refine ⟨⟨adm, 1, 6, 10, 10⟩, ?_, rfl, ?_⟩
  · unfold PrevSchedule.valid; simp only; omega
  · unfold replyEnd; simp only; split <;> omega

/-- Source: Lei 28/1982 [corpo] art. 57 n.º 3 (vigor 1989-09-12) "O prazo para o autor do pedido suprir
deficiências é de 2 dias", after which the president again has 1 day (n.º 2): admission by day 4. -/
theorem prev_can_wait_reply_correction (adm : Nat) (outside : Bool) (ha : adm ≤ 1 + 2 + 1) :
    replyEnd adm outside ≤ 10 := by
  unfold replyEnd; split <;> omega

/-- Source: Lei 28/1982 [corpo] art. 52 n.º 3 (vigor 1998-02-27) "O Tribunal decide no prazo de 10 dias
ou, tratando-se de fiscalização preventiva, de 2 dias": non-admission is decided by day 6 at worst. -/
theorem prev_nonadmission_bound (p c q f : Nat) (hp : p ≤ 1) (hc : c ≤ p + 2) (hq : q ≤ c + 1)
    (hf : f ≤ q + 2) : f + requestDays ≤ crpDecisionDays ∧ f ≤ 6 := by
  unfold requestDays crpDecisionDays; omega

/-- The sections of Subcapítulo I of Título III, Capítulo II: II preventive, III successive, IV omission. -/
inductive Sec | preventive | successive | omission
  deriving DecidableEq

/-- Source: Lei 28/1982 [corpo] art. 56 n.º 3 (vigor 1998-02-27) "Os prazos nos processos regulados
nas secções III e IV suspendem-se ... durante as férias judiciais"; n.º 4 "Aos mesmos prazos acresce a
dilação de 10 dias ou, tratando-se de fiscalização preventiva, de 2 dias". Literal reading: "mesmos
prazos" = those of secções III–IV. -/
def dilacaoLiteral (s : Sec) (outside : Bool) : Nat :=
  if outside && (s == .successive || s == .omission) then
    (if s == .preventive then 2 else 10) else 0

/-- Coherent reading: "mesmos prazos" = all the prazos of n.º 1. -/
def dilacaoAll (s : Sec) (outside : Bool) : Nat :=
  if outside then (if s == .preventive then 2 else 10) else 0

/-- Holds by construction of `dilacaoLiteral` (its guard excludes the preventive section, so the inner
2-day branch is dead code); the substance is the textual reading itself: n.º 4 "Aos mesmos prazos" follows
n.º 3, which names only the processes of secções III (arts. 62–66) and IV (67–68), while preventive review
is secção II (arts. 57–61). -/
theorem dilacao_literal_dead (s : Sec) (o : Bool) : dilacaoLiteral s o ≠ 2 := by
  cases s <;> cases o <;> decide

theorem dilacao_all_live : dilacaoAll .preventive true = 2 := by decide

/-- Source: CRP [corpo] art. 279 n.º 2 (vigor 2004-07-29) "o confirme por maioria de dois terços dos
Deputados presentes, desde que superior à maioria absoluta dos Deputados em efectividade de funções".
The confirmation rule coincides with LTC art. 16.º n.º 4, so `at_most_one_list_elected` and
`opposing_dominates_absence` transfer to the override of a TC veto. -/
def confirm279 (v p i : Nat) : Prop := 3 * v ≥ 2 * p ∧ 2 * v > i

theorem confirm279_eq_electedAR (v p i : Nat) : confirm279 v p i ↔ electedAR v p i := Iff.rfl

/-! ## 7. Successive abstract review (arts. 62.º–65.º) — days -/

/-- A successive-review schedule after the reply (or the end of its term), day 0 = memo delivered.
* Source: Lei 28/1982 [corpo] art. 63 n.º 2 (vigor 1998-02-27) "Decorridos 15 dias, pelo menos, sobre a
  entrega do memorando, é o mesmo submetido a debate".
* Source: Lei 28/1982 [corpo] art. 65 n.º 1 (vigor 1998-02-27) "no prazo de 40 dias, um projecto de
  acórdão"; n.º 2 "sessão do Tribunal que se realize decorridos 15 dias, pelo menos, sobre a distribuição
  das cópias"; n.º 3 "pode o presidente ... encurtar até metade os prazos referidos nos números
  anteriores". `w` is the (possibly shortened) wait of n.º 2 and `pj` the project term. -/
structure SuccSchedule where
  debate : Nat
  project : Nat
  session : Nat

def SuccSchedule.valid (pj w : Nat) (s : SuccSchedule) : Prop :=
  15 ≤ s.debate ∧ s.debate ≤ s.project ∧ s.project ≤ s.debate + pj ∧ s.project + w ≤ s.session

theorem successive_min (s : SuccSchedule) (h : s.valid 40 15) : 30 ≤ s.session := by
  unfold SuccSchedule.valid at h; omega

/-- "até metade" of 15 whole days: the least admissible wait is 8 days. -/
theorem half_of_fifteen (w : Nat) : 2 * w ≥ 15 ↔ 8 ≤ w := by omega

theorem successive_min_shortened (s : SuccSchedule) (w : Nat) (hw : 2 * w ≥ 15)
    (h : s.valid 20 w) : 23 ≤ s.session := by
  unfold SuccSchedule.valid at h; omega

theorem successive_unbounded (N : Nat) : ∃ s : SuccSchedule, s.valid 40 15 ∧ N < s.session :=
  ⟨⟨15, 15, N + 31⟩, by unfold SuccSchedule.valid; simp only; omega, by simp⟩

/-- Source: Lei 28/1982 [corpo] art. 64 n.º 3 (vigor 1998-02-27) "é concedido para o efeito o prazo de
15 dias, ou prorrogado por 10 dias o prazo inicial, se ainda não estiver esgotado" (initial term 30,
art. 54.º); new request at day `t < 30`. -/
theorem rehearing_choice (t : Nat) (_ht : t < 30) : t + 15 ≤ 30 + 10 ↔ t ≤ 25 := by omega

/-- Strict version: the extension ends strictly later than a fresh hearing iff `t ≤ 24`. -/
theorem rehearing_choice_strict (t : Nat) (_ht : t < 30) : t + 15 < 30 + 10 ↔ t ≤ 24 := by omega

/-! ## 8. Concrete review (CRP 280.º; LTC 70.º–84.º) -/

/-- Grounds of LTC art. 70.º n.º 1 a)–i).
Source: Lei 28/1982 [corpo] art. 70 n.º 1 (vigor 1998-02-27). -/
inductive Ground | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Grounds of CRP art. 280.º: n.º 1 a)–b), n.º 2 a)–d), n.º 5.
Source: CRP [corpo] art. 280 n.ºs 1, 2, 5 (vigor 2004-07-29). -/
inductive CrpGround | n1a | n1b | n2a | n2b | n2c | n2d | n5
  deriving DecidableEq, Repr

def CrpGround.toLtc : CrpGround → Ground
  | .n1a => .a | .n1b => .b | .n2a => .c | .n2b => .d | .n2c => .e | .n2d => .f | .n5 => .g

/-- The illegality parameter for a refusal of a regional norm. -/
inductive Param | statute | leiGeral
  deriving DecidableEq

/-- Source: Lei 28/1982 [corpo] art. 70 n.º 1 d) (vigor 1998-02-27) "por violação do estatuto da
região autónoma ou de lei geral da República". -/
def ltcD (p : Param) : Bool := match p with | .statute => true | .leiGeral => true
/-- Source: CRP [corpo] art. 280 n.º 2 b) (vigor 2004-07-29) "por violação do estatuto da região
autónoma". -/
def crpN2b (p : Param) : Bool := match p with | .statute => true | .leiGeral => false

theorem crp280_injective (g1 g2 : CrpGround) (h : g1.toLtc = g2.toLtc) : g1 = g2 := by
  cases g1 <;> cases g2 <;> simp_all [CrpGround.toLtc]

/-- h) and i) have no CRP 280.º counterpart (they rest on CRP 223.º n.º 3). -/
theorem ltc_extra_grounds (g : CrpGround) : g.toLtc ≠ .h ∧ g.toLtc ≠ .i := by
  cases g <;> simp [CrpGround.toLtc]

theorem ltc_d_wider : (∀ p, crpN2b p = true → ltcD p = true) ∧ ltcD .leiGeral = true ∧
    crpN2b .leiGeral = false := by
  refine ⟨?_, rfl, rfl⟩; intro p; cases p <;> simp [crpN2b, ltcD]

/-- Source of the refused norm. -/
inductive Src | convention | legislative | regulatoryDecree | other
  deriving DecidableEq

def Src.listed : Src → Bool
  | .convention => true | .legislative => true | .regulatoryDecree => true | .other => false

def Ground.isRefusal : Ground → Bool
  | .a => true | .c => true | .d => true | .e => true | _ => false

/-- Source: CRP [corpo] art. 280 n.º 3 (vigor 2004-07-29) "Quando a norma cuja aplicação tiver sido
recusada constar de convenção internacional, de acto legislativo ou de decreto regulamentar, os recursos
previstos na alínea a) do n.º 1 e na alínea a) do n.º 2 são obrigatórios para o Ministério Público";
n.º 5 "Cabe ainda recurso ..., obrigatório para o Ministério Público, das decisões dos tribunais que
apliquem norma anteriormente julgada inconstitucional ou ilegal pelo próprio Tribunal Constitucional." -/
def crpMandatory (g : Ground) (s : Src) : Bool :=
  ((g == .a || g == .c) && s.listed) || g == .g

/-- Source: Lei 28/1982 [corpo] art. 72 n.º 3 (vigor 1998-02-27) "O recurso é obrigatório para o
Ministério Público quando a norma cuja aplicação haja sido recusada, por inconstitucionalidade ou
ilegalidade, conste de convenção internacional, acto legislativo ou decreto regulamentar, ou quando se
verifiquem os casos previstos nas alíneas g), h) e i) do n.º 1 do artigo 70.º, salvo o disposto no número
seguinte"; n.º 4 "O Ministério Público pode abster-se de interpor recurso de decisões conformes com a
orientação que se encontre já estabelecida ... em jurisprudência constante do Tribunal Constitucional". -/
def ltcDutyBase (g : Ground) (s : Src) : Bool :=
  (g.isRefusal && s.listed) || g == .g || g == .h || g == .i

def ltcMandatory (g : Ground) (s : Src) (conforms : Bool) : Bool := ltcDutyBase g s && !conforms

/-- Modelling constraint: a decision applying a norm already judged unconstitutional by the TC (g) cannot
conform to constant TC jurisprudence against that norm. -/
def coherentCase (g : Ground) (conforms : Bool) : Bool := !(g == .g && conforms)

theorem mp_duty_crp_subset_ltc (g : Ground) (s : Src) (h : crpMandatory g s = true) :
    ltcDutyBase g s = true := by
  cases g <;> cases s <;> simp_all [crpMandatory, ltcDutyBase, Ground.isRefusal, Src.listed]

theorem mp_duty_strictly_wider :
    ltcDutyBase .d .legislative = true ∧ crpMandatory .d .legislative = false ∧
    ltcDutyBase .h .other = true ∧ crpMandatory .h .other = false := by decide

theorem mp_abstention_conflict_iff (g : Ground) (s : Src) (conf : Bool)
    (hc : coherentCase g conf = true) :
    (crpMandatory g s = true ∧ ltcMandatory g s conf = false) ↔
      ((g = .a ∨ g = .c) ∧ s.listed = true ∧ conf = true) := by
  cases g <;> cases s <;> cases conf <;>
    simp_all [crpMandatory, ltcMandatory, ltcDutyBase, Ground.isRefusal, Src.listed, coherentCase]

def Ground.isBF : Ground → Bool | .b => true | .f => true | _ => false

/-- A concrete appeal to be assessed by the court a quo (art. 76.º). -/
structure Appeal where
  g : Ground
  ordinaryAvailable : Bool
  ordinaryMandatory : Bool
  byMP : Bool
  raisedByAppellant : Bool
  hasStanding : Bool
  days : Nat
  manifestlyUnfounded : Bool
  requisitesOk : Bool

/-- Admissibility.
* Source: Lei 28/1982 [corpo] art. 70 n.º 2 (vigor 1998-02-27) "Os recursos previstos nas alíneas b) e
  f) ... apenas cabem de decisões que não admitam recurso ordinário"; n.º 5 "Não é admitido recurso ...
  de decisões sujeitas a recurso ordinário obrigatório".
* Source: Lei 28/1982 [corpo] art. 72 n.º 1 (vigor 1998-02-27) a) MP, b) persons with standing; n.º 2
  "só podem ser interpostos pela parte que haja suscitado a questão".
* Source: Lei 28/1982 [corpo] art. 75 n.º 1 (vigor 1998-02-27) "O prazo de interposição de recurso para
  o Tribunal Constitucional é de 10 dias".
* Source: Lei 28/1982 [corpo] art. 76 n.º 2 (vigor 1998-02-27) rejection when requisites of 75.º-A fail,
  out of time, no standing, or (b)/f)) "manifestamente infundados". -/
def admissible (x : Appeal) : Bool :=
  !x.ordinaryMandatory &&
  (if x.g.isBF then !x.ordinaryAvailable && x.raisedByAppellant && !x.manifestlyUnfounded else true) &&
  (x.byMP || x.hasStanding) && decide (x.days ≤ 10) && x.requisitesOk

theorem bf_needs_raiser (x : Appeal) (hbf : x.g.isBF = true) (h : admissible x = true) :
    x.raisedByAppellant = true ∧ x.ordinaryAvailable = false := by
  unfold admissible at h
  cases hr : x.raisedByAppellant <;> cases ho : x.ordinaryAvailable <;> simp_all

theorem refusal_ignores_ordinary (x : Appeal) (hbf : x.g.isBF = false) (o : Bool) :
    admissible { x with ordinaryAvailable := o } = admissible x := by
  unfold admissible; simp [hbf]

theorem mandatory_ordinary_excludes (x : Appeal) (h : x.ordinaryMandatory = true) :
    admissible x = false := by
  unfold admissible; simp [h]

theorem admissible_days_mono (x : Appeal) (d : Nat) (hd : d ≤ x.days) (h : admissible x = true) :
    admissible { x with days := d } = true := by
  unfold admissible at *; simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨h.1.1, by omega⟩, h.2⟩

theorem out_of_time (x : Appeal) (h : 10 < x.days) : admissible x = false := by
  unfold admissible; simp; intro _ _ _; omega

/-- Source: Lei 28/1982 [corpo] art. 84 n.º 1 (vigor 1998-02-27) "Os recursos ... são isentos de custas,
salvo ..."; n.º 2 "condenará em custas a parte que decair, nos recursos previstos nas alíneas b) e f) ...
em que conheça do respectivo objecto"; n.º 3 "condenará o recorrente em custas quando não tomar
conhecimento do recurso". Returns whether `party` (true = recorrente) pays. -/
def paysCosts (g : Ground) (known lost : Bool) (recorrente : Bool) : Bool :=
  if !known then recorrente else g.isBF && lost

theorem costs_merits_only_bf (g : Ground) (lost r : Bool) (h : paysCosts g true lost r = true) :
    g.isBF = true ∧ lost = true := by
  unfold paysCosts at h; simp at h; exact h

theorem costs_unknown_recorrente (g : Ground) (lost : Bool) :
    paysCosts g false lost true = true ∧ paysCosts g false lost false = false := by
  unfold paysCosts; simp

/-- Weekday of an absolute day number (same convention as `Law.Date.weekday`: 0 = Monday). -/
def wd (n : Nat) : Nat := (n + 2) % 7

/-- Source: Lei 28/1982 [corpo] art. 56 n.º 2 (vigor 1998-02-27) "Quando o prazo para a prática de acto
processual terminar em dia em que o Tribunal esteja encerrado ... transfere-se o seu termo para o
primeiro dia útil seguinte." `fuel` bounds the search. -/
def nextOpen (closed : Nat → Bool) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => if closed n then nextOpen closed k (n + 1) else n

def weekendClosed (n : Nat) : Bool := decide (5 ≤ wd n)

theorem nextOpen_ge (closed : Nat → Bool) (k n : Nat) : n ≤ nextOpen closed k n := by
  induction k generalizing n with
  | zero => simp [nextOpen]
  | succ k ih => simp only [nextOpen]; split
                 · have := ih (n + 1); omega
                 · exact Nat.le_refl n

theorem transfer_weekend_only (n : Nat) :
    weekendClosed (nextOpen weekendClosed 2 n) = false ∧ nextOpen weekendClosed 2 n ≤ n + 2 := by
  simp only [nextOpen, weekendClosed, wd]
  split <;> (try split) <;> simp_all <;> omega

/-- The 10-day appeal term of art. 75.º n.º 1 notified on Friday 2026-12-04 ends Monday 2026-12-14. -/
example : Law.Date.addDays ⟨2026, 12, 4⟩ 10 = ⟨2026, 12, 14⟩ ∧
    Law.Date.weekday ⟨2026, 12, 14⟩ = 0 := by decide

/-! ## 9. Processes on the PR and on mandates (arts. 88.º–91.º-A, 102.º-B, 102.º-D) -/

/-- Source: Lei 28/1982 [corpo] art. 88 n.º 2 (vigor 1900-01-01) "procede de imediato à designação de
3 peritos médicos, os quais devem apresentar um relatório no prazo de 2 dias"; n.º 3 "decide em plenário
no dia seguinte ao da apresentação do relatório"; art. 89 n.º 3 "decide no prazo de 5 dias a contar da
apresentação do requerimento" (89.º n.º 1 applies art. 88.º). `δ` = designation day. -/
def impedimentDecision (δ report : Nat) : Nat := δ + report + 1

theorem impediment_compatible_iff (δ : Nat) :
    (∀ report, report ≤ 2 → impedimentDecision δ report ≤ 5) ↔ δ ≤ 2 := by
  unfold impedimentDecision
  constructor
  · intro h; have := h 2 (by omega); omega
  · intro h r hr; omega

/-- Source: Lei 28/1982 [corpo] art. 91-A n.º 1 (vigor 1998-02-27) "no prazo de cinco dias a contar da
data da mesma"; n.º 3 "distribuído e autuado no prazo de dois dias, ... para responder ..., no prazo de
cinco dias"; n.º 4 "sendo de cinco dias o prazo para a decisão". -/
theorem loss_mandate_bound (f d r dec : Nat) (hf : f ≤ 5) (hd : d ≤ f + 2) (hr : r ≤ d + 5)
    (hdec : dec ≤ r + 5) : dec ≤ 17 := by omega

/-- Source: Lei 28/1982 [corpo] art. 91-A n.º 2 (vigor 1998-02-27) "Têm legitimidade para recorrer o
Deputado cujo mandato haja sido declarado perdido, qualquer grupo parlamentar ou um mínimo de 10
Deputados no exercício efectivo de funções." -/
def lossStanding (isTheDeputy isGroup : Bool) (deputies : Nat) : Bool :=
  isTheDeputy || isGroup || decide (10 ≤ deputies)

theorem lossStanding_mono (a b : Bool) (n m : Nat) (h : n ≤ m) (hs : lossStanding a b n = true) :
    lossStanding a b m = true := by
  unfold lossStanding at *; simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rcases hs with (h1 | h1) | h1
  · exact Or.inl (Or.inl h1)
  · exact Or.inl (Or.inr h1)
  · exact Or.inr (by omega)

/-- Source: Lei 28/1982 [corpo] art. 102-B n.º 2 (vigor 1900-01-01) "O prazo para a interposição do
recurso é de um dia a contar da data do conhecimento"; n.º 3 "remeterá imediatamente"; n.º 5 "nunca
superior a três dias". -/
theorem cne_bound (f dec : Nat) (hf : f ≤ 1) (hdec : dec ≤ f + 3) : dec ≤ 4 := by omega

/-- Source: Lei 28/1982 [corpo] art. 102-D n.º 2 (vigor 1998-02-27) "cinco dias a contar da data da
realização da eleição"; n.º 3 "no prazo de cinco dias, remeterá os autos"; n.º 4 "decisão ... no prazo
de cinco dias". -/
theorem ar_elections_bound (f t dec : Nat) (hf : f ≤ 5) (ht : t ≤ f + 5) (hdec : dec ≤ t + 5) :
    dec ≤ 15 := by omega

/-! ## 10. PR candidacies and apuramento (arts. 93.º–95.º, 100.º) — days after the filing deadline -/

/-- Source: Lei 28/1982 [corpo] art. 93 n.º 3 (vigor 1985-11-27) "será notificado imediatamente o
mandatário do candidato para as suprir no prazo de 2 dias"; n.º 4 "A decisão é proferida no prazo de 6
dias a contar do termo do prazo para a apresentação de candidaturas". -/
theorem correction_fits_iff (x : Nat) : x + 2 ≤ 6 ↔ x ≤ 4 := by omega

/-- Source: Lei 28/1982 [corpo] art. 94 n.º 1 (vigor 1985-11-27) "recurso para o plenário ... no prazo
de um dia"; n.ºs 3–4 response "no prazo de um dia"; n.º 5 "decidido no prazo de um dia"; art. 95
(vigor 2011-12-01) "no prazo de três dias". -/
theorem pr_candidacy_bound (dec ap resp fin com : Nat) (h1 : dec ≤ 6) (h2 : ap ≤ dec + 1)
    (h3 : resp ≤ ap + 1) (h4 : fin ≤ resp + 1) (h5 : com ≤ fin + 3) : fin ≤ 9 ∧ com ≤ 12 := by
  omega

/-- Source: Lei 28/1982 [corpo] art. 100 n.º 2 (vigor 1900-01-01) "para responderem no dia seguinte ao
da notificação"; n.º 3 "projecto de acórdão no prazo de 1 dia, a contar do termo do prazo para as
respostas"; n.º 4 "sessão plenária ... no dia seguinte ao da distribuição das cópias". Day 0 = filing
(notification is immediate). -/
theorem apuramento_bound (resp proj sess : Nat) (h1 : resp ≤ 1) (h2 : proj ≤ resp + 1)
    (h3 : sess = proj + 1) : sess ≤ 3 := by omega

/-! ## 11. Parties (arts. 103.º-C, 103.º-F) -/

/-- Source: Lei 28/1982 [corpo] art. 103-C n.º 4 (vigor 1998-02-27) petition "no prazo de cinco dias";
n.º 5 response "no prazo de cinco dias"; n.º 8 appeal "no prazo de 5 dias ..., sendo igualmente de 5
dias o prazo para contra-alegar". The Court's two 20-day terms (n.ºs 6, 8) run from the end of
diligências that have no fixed term, so only the party-side time is bounded. -/
theorem party_appeal_bound (pet resp app counter : Nat) (h1 : pet ≤ 5) (h2 : resp ≤ 5) (h3 : app ≤ 5)
    (h4 : counter ≤ 5) : pet + resp + app + counter ≤ 20 ∧ pet + resp ≤ 10 := by omega

/-- Source: Lei 28/1982 [corpo] art. 103-F a) (vigor 2018-04-20) "Não apresentem as suas contas em três
anos consecutivos ou cinco interpolados num período de 10 anos". `missed y` = accounts of year `y` not
presented. -/
def missedIn (missed : Nat → Bool) (s n : Nat) : Nat :=
  ((List.range n).filter (fun k => missed (s + k))).length

def threeConsec (missed : Nat → Bool) (y : Nat) : Bool := missed y && missed (y + 1) && missed (y + 2)

def extinctionA (missed : Nat → Bool) : Prop :=
  (∃ y, threeConsec missed y = true) ∨ (∃ s, 5 ≤ missedIn missed s 10)

/-- Source: Lei 28/1982 [corpo] art. 103-F b) (vigor 2018-04-20) "Não procedam à anotação dos titulares
dos seus órgãos centrais, num período superior a seis anos". -/
def extinctionB (yearsWithoutAnnotation : Nat) : Prop := 6 < yearsWithoutAnnotation

/-- Skipping two years out of every five. -/
def pattern (y : Nat) : Bool := decide (y % 5 < 2)

theorem pattern_shift (s : Nat) : missedIn pattern s 10 = missedIn pattern (s % 5) 10 := by
  unfold missedIn pattern
  congr 1
  apply List.filter_congr
  intro k _
  have : (s + k) % 5 = (s % 5 + k) % 5 := by omega
  rw [this]

theorem pattern_rate (s : Nat) : missedIn pattern s 10 = 4 := by
  rw [pattern_shift]
  have : s % 5 < 5 := Nat.mod_lt _ (by decide)
  generalize s % 5 = r at this
  have : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
  rcases this with h | h | h | h | h <;> subst h <;> decide

theorem pattern_no_three (y : Nat) : threeConsec pattern y = false := by
  unfold threeConsec pattern
  have : y % 5 < 5 := Nat.mod_lt _ (by decide)
  have e1 : (y + 1) % 5 = (y % 5 + 1) % 5 := by omega
  have e2 : (y + 2) % 5 = (y % 5 + 2) % 5 := by omega
  rw [e1, e2]
  generalize y % 5 = r at this
  have : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
  rcases this with h | h | h | h | h <;> subst h <;> decide

theorem pattern_never_triggers : ¬ extinctionA pattern := by
  rintro (⟨y, hy⟩ | ⟨s, hs⟩)
  · rw [pattern_no_three] at hy; exact Bool.false_ne_true hy
  · rw [pattern_rate] at hs; omega

/-- Five isolated misses in ten years trigger a) without three consecutive ones, and vice versa. -/
def alt (y : Nat) : Bool := decide (y < 10 ∧ y % 2 = 0)
def three (y : Nat) : Bool := decide (y < 3)

theorem five_in_ten_not_three :
    5 ≤ missedIn alt 0 10 ∧ (∀ y, threeConsec alt y = false) ∧
    threeConsec three 0 = true ∧ (∀ s, missedIn three s 10 < 5) := by
  refine ⟨by decide, ?_, by decide, ?_⟩
  · intro y; unfold threeConsec alt; by_cases h : y % 2 = 0
    · have : (y + 1) % 2 = 1 := by omega
      simp [this]
    · have : y % 2 = 1 := by omega
      simp [this]
  · intro s
    by_cases hs : s < 3
    · have : s = 0 ∨ s = 1 ∨ s = 2 := by omega
      rcases this with h | h | h <;> subst h <;> decide
    · have : (List.range 10).filter (fun k => three (s + k)) = [] := by
        rw [List.filter_eq_nil_iff]; intro k _; simp [three]; omega
      unfold missedIn; rw [this]; decide

end Law.CRP.LeiTribunalConstitucional
