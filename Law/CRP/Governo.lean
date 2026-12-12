import Law.Common

/-!
# Constituição — political responsibility of the Government (arts. 192.º, 194.º, 195.º)

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, all vigor 1997-10-05, text read from `data/dre.sqlite3`)
* art. 192.º n.ºs 1, 3, 4: programme presented within 10 days of appointment; debate ≤ 3 days;
  rejection "exige maioria absoluta dos Deputados em efectividade de funções".
* art. 194.º n.ºs 1–3: censure motions on the initiative "de um quarto dos Deputados em efectividade de
  funções ou de qualquer grupo parlamentar"; debated 48 hours after presentation, ≤ 3 days; if not
  approved "os seus signatários não podem apresentar outra durante a mesma sessão legislativa".
* art. 195.º n.º 1 d)–f): dismissal of the Government on rejection of the programme, failure of a
  confidence vote, or approval of a censure motion by absolute majority of Deputados in office.
* art. 148.º: 180–230 Deputados.

## FINDINGS
* `quarter_route_max_motions`: through the "one quarter" route, the number of *failed* censure motions
  in one session is at most 4 — and at most 3 whenever the number of Deputados in office is not a
  multiple of 4 (in particular with 230: `max_failed_230`), because each failed motion permanently
  uses up ⌈n/4⌉ signatories; `quarter_route_four_attained` shows 4 is reached when `4 ∣ n`.
* `confidence_weaker_than_censure`: rejection of the programme (192.º n.º 4) and censure (195.º
  n.º 1 f)) need an absolute majority of Deputados in office, while a confidence vote (195.º n.º 1 e))
  is lost by simple non-approval: there are votes in which a confidence vote fails (so the Government
  falls) though the same "no" votes would not approve a censure motion.
* `initiative_cannot_pass_alone`: a quarter-group that initiates a censure motion never suffices to
  pass it (needs ⌊n/2⌋+1 > ⌈n/4⌉ for every legal size).
* `censure_debate_window`: *if the debate opens as early as allowed* (48 hours after presentation),
  the vote takes place between 48 and 120 hours after presentation; the Constitution fixes no latest
  start, so without that hypothesis there is no upper bound.
* Modelling note for `quarter_route_*`: only the "um quarto" route is counted; motions by a
  "grupo parlamentar" and the reading of 194.º n.º 3 for them are left out.

## Left out
* Appointment of the Prime Minister (187.º), the "gestão" regime (186.º n.º 5), criminal
  responsibility (196.º).
-/

namespace Law.CRP.Governo

def legalSize (n : Nat) : Prop := 180 ≤ n ∧ n ≤ 230

/-- Source: CRP [corpo] art. 194 n.º 1 (vigor 1997-10-05) "por iniciativa de um quarto dos Deputados em efectividade de funções". -/
def quarter (n : Nat) : Nat := (n + 3) / 4

/-- Source: CRP [corpo] art. 195 n.º 1 f) (vigor 1997-10-05) "A aprovação de uma moção de censura por
maioria absoluta dos Deputados em efectividade de funções"; art. 192 n.º 4 "A rejeição do programa do
Governo exige maioria absoluta dos Deputados em efectividade de funções." -/
def censureApproved (n yes : Nat) : Prop := 2 * yes > n
def programmeRejected (n yes : Nat) : Prop := 2 * yes > n

/-- Source: CRP [corpo] art. 195 n.º 1 e) (vigor 1997-10-05) "A não aprovação de uma moção de
confiança" (approval by plurality, art. 116 n.º 3). -/
def confidenceFails (yes no : Nat) : Prop := ¬ yes > no

/-- Signatory groups of the failed motions presented by the quarter route within one session:
by 194.º n.º 3 they are pairwise disjoint, so their sizes add up to at most `n`. -/
def admissibleFailedMotions (n : Nat) (sizes : List Nat) : Prop :=
  (∀ s ∈ sizes, s ≥ quarter n) ∧ sizes.sum ≤ n

theorem len_mul_le_sum (q : Nat) (l : List Nat) (h : ∀ s ∈ l, s ≥ q) : l.length * q ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have := ih (fun s hs => h s (by simp [hs])); have := h a (by simp)
    simp [Nat.succ_mul]; omega

theorem quarter_route_max_motions (n : Nat) (hn : legalSize n) (sizes : List Nat)
    (h : admissibleFailedMotions n sizes) :
    sizes.length ≤ 4 ∧ (n % 4 ≠ 0 → sizes.length ≤ 3) := by
  have hm := len_mul_le_sum _ _ h.1
  have hs := h.2
  unfold legalSize at hn
  constructor
  · false_or_by_contra
    have : 5 * quarter n ≤ sizes.length * quarter n := Nat.mul_le_mul_right _ (by omega)
    unfold quarter at *; omega
  · intro h4; false_or_by_contra
    have : 4 * quarter n ≤ sizes.length * quarter n := Nat.mul_le_mul_right _ (by omega)
    unfold quarter at *; omega

theorem max_failed_230 (sizes : List Nat) (h : admissibleFailedMotions 230 sizes) : sizes.length ≤ 3 :=
  (quarter_route_max_motions 230 (by unfold legalSize; omega) sizes h).2 (by decide)

theorem quarter_route_four_attained (n : Nat) (h4 : n % 4 = 0) :
    admissibleFailedMotions n (List.replicate 4 (quarter n)) := by
  constructor
  · intro s hs; simp at hs; omega
  · simp [List.replicate_succ, quarter]; omega

theorem confidence_weaker_than_censure :
    ∃ yes no n, yes + no ≤ n ∧ confidenceFails yes no ∧ ¬ censureApproved n no :=
  ⟨80, 90, 230, by decide, by simp [confidenceFails], by simp [censureApproved]⟩

theorem initiative_cannot_pass_alone (n : Nat) (hn : legalSize n) : ¬ censureApproved n (quarter n) := by
  unfold legalSize censureApproved quarter at *; omega

/-- Source: CRP [corpo] art. 194 n.º 2 (vigor 1997-10-05) "As moções de censura só podem ser
apreciadas quarenta e oito horas após a sua apresentação, em debate de duração não superior a três dias."
Times in hours: presentation `t`, debate start `a`, vote `v`. -/
def censureTiming (t a v : Nat) : Prop := t + 48 ≤ a ∧ a ≤ v ∧ v ≤ a + 72

theorem censure_debate_window (t a v : Nat) (h : censureTiming t a v) (ha : a = t + 48) :
    t + 48 ≤ v ∧ v ≤ t + 120 := by
  unfold censureTiming at h; omega

end Law.CRP.Governo
