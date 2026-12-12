import Law.Common

/-!
# Constituição — dissolution of the Assembleia, legislature and legislative sessions

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 172.º n.ºs 1–2 (vigor 1997-10-05): no dissolution "nos seis meses posteriores à sua eleição,
  no último semestre do mandato do Presidente da República ou durante a vigência do estado de sítio
  ou do estado de emergência"; otherwise the decree is legally non-existent.
* art. 113.º n.º 6 (vigor 1997-10-05): new elections "nos sessenta dias seguintes" to a dissolution.
* art. 125.º n.ºs 2–3 (vigor 1997-10-05): the 90-day exclusion of presidential elections around
  Assembleia elections (interaction).
* art. 171.º n.ºs 1–2 (vigor 1997-10-05): legislature of four sessions; after a dissolution, plus the
  remainder of the session in course at the election.
* art. 174.º n.º 1 (vigor 1997-10-05): "A sessão legislativa tem a duração de um ano e inicia-se a 15 de Setembro."
* art. 194.º n.º 3 (vigor 1997-10-05), art. 169.º n.º 4, art. 115.º n.º 10 use "a mesma sessão
  legislativa" — the `sessionYear` function below is what they refer to.

Time for dissolution windows is in days (`Nat`): `A1` = election of the Assembleia, `T` = last day of
the President's mandate, `D` = dissolution, `A2` = the new election; "seis meses"/"semestre" are
parameters `H`, `S` ∈ [181, 184] days (the Constitution does not count them in days).

## FINDINGS
* `dissolution_never_fully_blocks`: an election caused by any lawful dissolution can never exclude
  the whole 60-day *end-of-term* presidential window of 125.º n.º 1 — so the 125.º n.º 3 shift (and
  the automatic prolongation of the President's mandate) is never triggered by a dissolution for a
  regular election. It *can* be for a vacancy election: `dissolution_blocks_vacancy_window` (a
  President who dissolves and then resigns or dies within days). Throughout, the shift is assumed to
  apply only when the whole window is excluded (a modelling reading of "no caso previsto no número
  anterior").
* `dissolution_partial_clash`: but it can exclude part of that window (the window is not free).
* `semester_slack`: the guarantee holds for a ban of `S` days iff `S ≥ 152`: the "último semestre"
  (181–184 days) has about 30 days of slack.
* `dissolution_window_iff`: a lawful dissolution date exists iff `A1 + H + S < T`; hence
  `immune_if_elected_late`: an Assembleia elected within the last `H + S` (≈ one year) of the
  President's mandate cannot be dissolved by that President at all.
* `elections_spacing`: two consecutive dissolution-triggered elections are more than `H` days apart.
* `legislature_after_dissolution_bounds`: a legislature beginning after a dissolution (171.º n.º 2)
  ends strictly more than four and at most five calendar years after the election date
  (`= 5` exactly iff the election is on 15 September: `legislature_five_years_iff`).
* `sessionYear_mono`, `nextSession_within_year`: "same legislative session" is monotone in the date
  and the bar it creates (115.º n.º 10, 169.º n.º 4, 194.º n.º 3) ends at the next 15 September, at
  most one calendar year later.

## Left out
* Dissolution of the regional assemblies (133.º j)), the Comissão Permanente (172.º n.º 3, 179.º),
  the date of the first meeting (173.º).
-/

namespace Law.CRP.Dissolucao

/-- "seis meses" / "semestre" in days. -/
def sixMonths (H : Nat) : Prop := 181 ≤ H ∧ H ≤ 184

/-- Source: CRP [corpo] art. 172 n.º 1 (vigor 1997-10-05) "A Assembleia da República não pode ser
dissolvida nos seis meses posteriores à sua eleição, no último semestre do mandato do Presidente da
República ou durante a vigência do estado de sítio ou do estado de emergência."
`exc D` = a state of siege / emergency is in force on day `D`. -/
def lawful (H S A1 T D : Nat) (exc : Nat → Prop) : Prop :=
  A1 + H < D ∧ D + S ≤ T ∧ ¬ exc D

/-- Source: CRP [corpo] art. 113 n.º 6 (vigor 1997-10-05) "No acto de dissolução de órgãos colegiais
baseados no sufrágio directo tem de ser marcada a data das novas eleições, que se realizarão nos
sessenta dias seguintes". -/
def newElection (D A2 : Nat) : Prop := D < A2 ∧ A2 ≤ D + 60

/-- Source: CRP [corpo] art. 125 n.ºs 1–2 (vigor 1997-10-05) (as in `Presidente.lean`). -/
def regularWindow (T x : Nat) : Prop := T ≤ x + 60 ∧ x < T
def forbidden (A x : Nat) : Prop := A ≤ x + 90 ∧ x ≤ A + 90

theorem dissolution_never_fully_blocks (H S A1 T D A2 : Nat) (exc : Nat → Prop)
    (hS : sixMonths S) (hl : lawful H S A1 T D exc) (he : newElection D A2) :
    ∃ x, regularWindow T x ∧ ¬ forbidden A2 x :=
  ⟨T - 1, by unfold lawful newElection sixMonths regularWindow at *; omega,
    by unfold lawful newElection sixMonths forbidden at *; omega⟩

def vacancyWindow (V x : Nat) : Prop := V < x ∧ x ≤ V + 60

/-- A dissolution-triggered election can exclude the whole 60-day vacancy window of 125.º n.º 1. -/
theorem dissolution_blocks_vacancy_window (H S A1 T : Nat) (hT : A1 + H + S < T) :
    ∃ D A2 V, lawful H S A1 T D (fun _ => False) ∧ newElection D A2 ∧ D ≤ V ∧
      ∀ x, vacancyWindow V x → forbidden A2 x :=
  ⟨A1 + H + 1, A1 + H + 31, A1 + H + 1, ⟨by omega, by omega, id⟩, by unfold newElection; omega, by omega,
    fun x hx => by unfold vacancyWindow at hx; unfold forbidden; omega⟩

theorem dissolution_partial_clash (H S : Nat) (hS : sixMonths S) (A1 T : Nat) (hT : A1 + H + S < T) :
    ∃ D A2 x, lawful H S A1 T D (fun _ => False) ∧ newElection D A2 ∧ regularWindow T x ∧ forbidden A2 x :=
  ⟨T - S, T - S + 60, T - 60, ⟨by omega, by omega, id⟩, by unfold newElection; omega,
    by unfold regularWindow; unfold sixMonths at hS; omega, by unfold forbidden; unfold sixMonths at hS; omega⟩

/-- For a ban of `S` days in the last part of the mandate, lawful dissolutions never fully block the
presidential window iff `S ≥ 152`. -/
theorem semester_slack (S : Nat) :
    (∀ H A1 T D A2, T ≥ 400 → lawful H S A1 T D (fun _ => False) → newElection D A2 →
      ∃ x, regularWindow T x ∧ ¬ forbidden A2 x) ↔ S ≥ 152 := by
  constructor
  · intro h
    false_or_by_contra
    by_cases h30 : S ≥ 30
    · obtain ⟨x, hx, hf⟩ := h 0 0 400 (400 - S) (460 - S) (by omega)
        ⟨by omega, by omega, id⟩ (by unfold newElection; omega)
      unfold regularWindow forbidden at *; omega
    · obtain ⟨x, hx, hf⟩ := h 0 0 400 (400 - S) (401 - S) (by omega)
        ⟨by omega, by omega, id⟩ (by unfold newElection; omega)
      unfold regularWindow forbidden at *; omega
  · intro hS H A1 T D A2 hT hl he
    exact ⟨T - 1, by unfold regularWindow; omega, by unfold lawful newElection forbidden at *; omega⟩

theorem dissolution_window_iff (H S A1 T : Nat) :
    (∃ D, lawful H S A1 T D (fun _ => False)) ↔ A1 + H + S < T := by
  constructor
  · rintro ⟨D, hl⟩; unfold lawful at hl; omega
  · intro h; exact ⟨A1 + H + 1, by omega, by omega, id⟩

theorem immune_if_elected_late (H S A1 T : Nat) (hH : sixMonths H) (hS : sixMonths S)
    (h : T ≤ A1 + 362) : ∀ D exc, ¬ lawful H S A1 T D exc := by
  intro D exc hl; unfold lawful sixMonths at *; omega

theorem elections_spacing (H S A1 T D A2 : Nat) (exc : Nat → Prop)
    (hl : lawful H S A1 T D exc) (he : newElection D A2) : A2 > A1 + H + 1 := by
  unfold lawful newElection at *; omega

/-! ## Legislative sessions and legislature (arts. 171.º, 174.º) -/

open Law

/-- The year in which the legislative session containing `d` began.
Source: CRP [corpo] art. 174 n.º 1 (vigor 1997-10-05) "A sessão legislativa tem a duração de um ano e
inicia-se a 15 de Setembro." -/
def sessionYear (d : Date) : Nat := if d.m * 100 + d.d ≥ 915 then d.y else d.y - 1

/-- First day of the next session. -/
def nextSession (d : Date) : Date := ⟨sessionYear d + 1, 9, 15⟩

/-- First day after a legislature started by an election on `e` after a dissolution.
Source: CRP [corpo] art. 171 n.ºs 1–2 (vigor 1997-10-05) "A legislatura tem a duração de quatro sessões
legislativas." / "No caso de dissolução, a Assembleia então eleita inicia nova legislatura cuja duração
será inicialmente acrescida do tempo necessário para se completar o período correspondente à sessão
legislativa em curso à data da eleição." -/
def legislatureEnd (e : Date) : Date := ⟨sessionYear e + 5, 9, 15⟩

def plusYears (d : Date) (k : Nat) : Date := ⟨d.y + k, d.m, d.d⟩

theorem date_lt (a b : Date) : a < b ↔ a.key < b.key := Iff.rfl
theorem date_le (a b : Date) : a ≤ b ↔ a.key ≤ b.key := Iff.rfl

/-- A well-formed date (enough for the key arithmetic). -/
def ok (d : Date) : Prop := 1 ≤ d.y ∧ 1 ≤ d.m ∧ d.m ≤ 12 ∧ 1 ≤ d.d ∧ d.d ≤ 31

theorem legislature_after_dissolution_bounds (e : Date) (h : ok e) :
    plusYears e 4 < legislatureEnd e ∧ legislatureEnd e ≤ plusYears e 5 := by
  obtain ⟨y, m, d⟩ := e
  unfold ok at h
  simp only [plusYears, legislatureEnd, sessionYear, date_lt, date_le, Date.key] at *
  split <;> omega

theorem legislature_five_years_iff (e : Date) (h : ok e) :
    legislatureEnd e = plusYears e 5 ↔ (e.m = 9 ∧ e.d = 15) := by
  obtain ⟨y, m, d⟩ := e
  unfold ok at h
  simp only [plusYears, legislatureEnd, sessionYear, Date.mk.injEq] at *
  split <;> omega

theorem sessionYear_mono (a b : Date) (ha : ok a) (hb : ok b) (h : a ≤ b) :
    sessionYear a ≤ sessionYear b := by
  obtain ⟨y, m, d⟩ := a; obtain ⟨y', m', d'⟩ := b
  unfold ok at ha hb
  simp only [sessionYear, date_le, Date.key] at *
  split <;> split <;> omega

theorem nextSession_within_year (d : Date) (h : ok d) :
    d < nextSession d ∧ nextSession d ≤ plusYears d 1 ∧ sessionYear (nextSession d) = sessionYear d + 1 := by
  obtain ⟨y, m, dd⟩ := d
  unfold ok at h
  simp only [nextSession, plusYears, sessionYear, date_lt, date_le, Date.key] at *
  split <;> simp <;> omega

/-- Same session iff no 15 September in between. -/
theorem sameSession_iff (a b : Date) (ha : ok a) (hb : ok b) (h : a ≤ b) :
    sessionYear a = sessionYear b ↔ b < nextSession a := by
  obtain ⟨y, m, d⟩ := a; obtain ⟨y', m', d'⟩ := b
  unfold ok at ha hb
  simp only [nextSession, sessionYear, date_lt, date_le, Date.key] at *
  split <;> split <;> omega

example : legislatureEnd ⟨2025, 5, 18⟩ = ⟨2029, 9, 15⟩ := by decide
example : sessionYear ⟨2026, 12, 9⟩ = 2026 := by decide

end Law.CRP.Dissolucao
