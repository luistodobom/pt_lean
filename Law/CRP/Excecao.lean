import Law.Common

/-!
# Constituição — state of siege and state of emergency (art. 19.º) and its circumstantial effects

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 19.º n.º 5 (vigor 1989-08-07): a declaration may not last "duração superior a quinze dias, ou à
  duração fixada por lei quando em consequência de declaração de guerra, sem prejuízo de eventuais
  renovações, com salvaguarda dos mesmos limites".
* art. 19.º n.ºs 3 and 6 (vigor 1989-08-07): emergency suspends only "alguns" rights; rights never
  affected (life, personal integrity, personal identity, civil capacity, citizenship,
  non-retroactivity of criminal law, defence of the accused, freedom of conscience and religion).
* art. 138.º n.º 1 (vigor 1997-10-05): each declaration depends on authorization of the Assembleia
  (or its Comissão Permanente).
* art. 172.º n.º 1 (vigor 1997-10-05): no dissolution during the state; art. 289.º (vigor
  1989-08-07): no act of constitutional revision during the state.

A declaration is a duration in days; a chain of renewals is a list of durations whose concatenation
covers a contiguous period.

## FINDINGS
* `chain_needs_declarations`: covering `N` consecutive days requires at least `⌈N/15⌉` declarations
  (outside war), hence (138.º n.º 1) at least `⌈N/15⌉` authorizations by the Assembleia
  (`chain_needs_authorizations`); `chain_achievable`: and that many always suffice — the bound is tight.
* `cumulative_reading_vacuous` / `per_declaration_reading_unbounded`: the clause "renovações, com
  salvaguarda dos mesmos limites" read as a *cumulative* 15-day cap makes renewals useless (exactly the
  same achievable total durations as without renewals), while read *per declaration* any length is
  achievable — so only the per-declaration reading gives the renewal clause content.
* `war_dominates`: with a war-time statutory limit `L ≥ 15` the minimum number of declarations is
  never larger than in peace-time.
* `emergency_strict_subset`: a valid emergency declaration suspends a proper subset of the
  suspendable rights and none of the 19.º n.º 6 rights (definitional: `validSuspension` encodes
  "alguns" as "not all", a modelling choice; the right list is illustrative); `siege_can_suspend_all_derogable`: siege may
  suspend every suspendable right, but still not those of n.º 6.
* `revision_blocked_days`, `dissolution_blocked` (definitional restatements of 289.º / 172.º n.º 1):
  during an authorized chain no dissolution and no revision act is valid — combined with the dissolution window of 172.º (see `Dissolucao.lean`):
  `chain_can_exhaust_window` — a chain of `⌈W/15⌉` declarations can cover a whole dissolution window
  of `W` days.

## Left out
* The Lei 44/86 regime (not part of this item), the proportionality test (19.º n.º 4), war (only as a
  parameter `L`).
-/

namespace Law.CRP.Excecao

/-- Source: CRP [corpo] art. 19 n.º 5 (vigor 1989-08-07) "não podendo o estado declarado ter duração
superior a quinze dias". -/
def maxDays : Nat := 15

/-- Per-declaration reading: every declaration/renewal respects the limit `lim`. -/
def chainOk (lim : Nat) (l : List Nat) : Prop := ∀ d ∈ l, 1 ≤ d ∧ d ≤ lim

/-- Cumulative reading: the limit applies to the total. -/
def chainOkCumulative (lim : Nat) (l : List Nat) : Prop := (∀ d ∈ l, 1 ≤ d) ∧ l.sum ≤ lim

theorem sum_le_of_chainOk (lim : Nat) (l : List Nat) (h : chainOk lim l) : l.sum ≤ lim * l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : chainOk lim t := fun d hd => h d (by simp [hd])
    have := ih ht
    simp [List.sum_cons, List.length_cons, Nat.mul_succ]; omega

theorem chain_needs_declarations (l : List Nat) (N : Nat) (h : chainOk maxDays l) (hN : N ≤ l.sum) :
    l.length ≥ (N + 14) / 15 := by
  have := sum_le_of_chainOk _ l h; unfold maxDays at this; omega

/-- Source: CRP [corpo] art. 138 n.º 1 (vigor 1997-10-05) "A declaração do estado de sítio ou do
estado de emergência depende de audição do Governo e de autorização da Assembleia da República".
One authorization per declaration or renewal. -/
def authorizations (l : List Nat) : Nat := l.length

theorem chain_needs_authorizations (l : List Nat) (N : Nat) (h : chainOk maxDays l) (hN : N ≤ l.sum) :
    authorizations l ≥ (N + 14) / 15 := chain_needs_declarations l N h hN

/-- `k` declarations of 15 days. -/
def fullChain (k : Nat) : List Nat := List.replicate k 15

theorem fullChain_ok (k : Nat) : chainOk maxDays (fullChain k) := by
  intro d hd; simp [fullChain, List.mem_replicate] at hd; simp [hd.2, maxDays]

theorem fullChain_sum (k : Nat) : (fullChain k).sum = 15 * k := by
  induction k with
  | zero => simp [fullChain]
  | succ k ih => simp [fullChain, List.replicate_succ, List.sum_cons] at *; omega

theorem chain_achievable (N : Nat) :
    chainOk maxDays (fullChain ((N + 14) / 15)) ∧ N ≤ (fullChain ((N + 14) / 15)).sum ∧
    (fullChain ((N + 14) / 15)).length = (N + 14) / 15 := by
  refine ⟨fullChain_ok _, ?_, by simp [fullChain]⟩
  rw [fullChain_sum]; omega

theorem cumulative_reading_vacuous (T : Nat) :
    (∃ l, chainOkCumulative maxDays l ∧ l.sum = T) ↔ T ≤ 15 := by
  constructor
  · rintro ⟨l, ⟨_, hs⟩, rfl⟩; exact hs
  · intro h
    by_cases h0 : T = 0
    · exact ⟨[], ⟨by simp, by simp⟩, by simp [h0]⟩
    · exact ⟨[T], ⟨by simp; omega, by simp [maxDays]; omega⟩, by simp⟩

theorem per_declaration_reading_unbounded (T : Nat) :
    ∃ l, chainOk maxDays l ∧ l.sum ≥ T :=
  ⟨fullChain ((T + 14) / 15), fullChain_ok _, by rw [fullChain_sum]; omega⟩

/-- War: the statute may fix a longer limit `L`. -/
theorem war_dominates (L N : Nat) (hL : 15 ≤ L) (hL' : 0 < L) :
    (N + L - 1) / L ≤ (N + 14) / 15 := by
  -- ⌈N/L⌉ ≤ ⌈N/15⌉ for L ≥ 15
  have h1 : N + L - 1 < L * ((N + 14) / 15 + 1) := by
    have : N ≤ 15 * ((N + 14) / 15) := by omega
    have : 15 * ((N + 14) / 15) ≤ L * ((N + 14) / 15) := Nat.mul_le_mul_right _ hL
    rw [Nat.mul_succ]; omega
  have := (Nat.div_lt_iff_lt_mul hL').2 (by rw [Nat.mul_comm] at h1; exact h1)
  omega

/-! ## Rights (19.º n.ºs 3, 6) -/

inductive Right
  | vida | integridade | identidade | capacidadeCivil | cidadania | naoRetroactividadePenal
  | defesaArguidos | consciencia
  | deslocacao | reuniao | manifestacao | greve | propriedade | inviolabilidadeDomicilio
  deriving DecidableEq, Repr

def allRights : List Right :=
  [.vida, .integridade, .identidade, .capacidadeCivil, .cidadania, .naoRetroactividadePenal,
   .defesaArguidos, .consciencia, .deslocacao, .reuniao, .manifestacao, .greve, .propriedade,
   .inviolabilidadeDomicilio]

/-- Source: CRP [corpo] art. 19 n.º 6 (vigor 1989-08-07) "em nenhum caso pode afectar os direitos à
vida, à integridade pessoal, à identidade pessoal, à capacidade civil e à cidadania, a não
retroactividade da lei criminal, o direito de defesa dos arguidos e a liberdade de consciência e de
religião". (The derogable rights listed are illustrative.) -/
def nonDerogable : Right → Bool
  | .vida | .integridade | .identidade | .capacidadeCivil | .cidadania | .naoRetroactividadePenal
  | .defesaArguidos | .consciencia => true
  | _ => false

inductive Kind | siege | emergency deriving DecidableEq

/-- Source: CRP [corpo] art. 19 n.ºs 3 and 6 (vigor 1989-08-07) — emergency "apenas pode determinar a
suspensão de alguns dos direitos, liberdades e garantias susceptíveis de serem suspensos". -/
def validSuspension (k : Kind) (s : Right → Bool) : Prop :=
  (∀ r, s r = true → nonDerogable r = false) ∧
  (k = .emergency → ∃ r, nonDerogable r = false ∧ s r = false)

theorem emergency_strict_subset (s : Right → Bool) (h : validSuspension .emergency s) :
    (∀ r, s r = true → nonDerogable r = false) ∧ ∃ r, nonDerogable r = false ∧ s r = false :=
  ⟨h.1, h.2 rfl⟩

theorem siege_can_suspend_all_derogable :
    validSuspension .siege (fun r => !nonDerogable r) ∧ ¬ validSuspension .emergency (fun r => !nonDerogable r) := by
  refine ⟨⟨fun r h => by cases r <;> simp_all [nonDerogable], fun h => by cases h⟩, ?_⟩
  rintro ⟨-, h⟩
  obtain ⟨r, h1, h2⟩ := h rfl
  simp [h1] at h2

theorem nonDerogable_count : (allRights.filter nonDerogable).length = 8 := by decide

/-! ## Circumstantial effects (172.º, 289.º) -/

/-- Days covered by a chain starting at day `s`. -/
def covered (s : Nat) (l : List Nat) (x : Nat) : Prop := s ≤ x ∧ x < s + l.sum

/-- Source: CRP [corpo] art. 289 (vigor 1989-08-07) "Não pode ser praticado nenhum acto de revisão
constitucional na vigência de estado de sítio ou de estado de emergência." -/
def revisionActAllowed (s : Nat) (l : List Nat) (x : Nat) : Prop := ¬ covered s l x

/-- Source: CRP [corpo] art. 172 n.º 1 (vigor 1997-10-05) "… ou durante a vigência do estado de sítio
ou do estado de emergência". -/
def dissolutionAllowedExc (s : Nat) (l : List Nat) (x : Nat) : Prop := ¬ covered s l x

theorem revision_blocked_days (s : Nat) (l : List Nat) :
    ∀ x, s ≤ x → x < s + l.sum → ¬ revisionActAllowed s l x := by
  intro x h1 h2 h; exact h ⟨h1, h2⟩

theorem dissolution_blocked (s : Nat) (l : List Nat) (x : Nat) (hx : covered s l x) :
    ¬ dissolutionAllowedExc s l x := fun h => h hx

/-- A dissolution window `[a, a + W)` can be fully covered by `⌈W/15⌉` declarations. -/
theorem chain_can_exhaust_window (a W : Nat) :
    let l := fullChain ((W + 14) / 15)
    chainOk maxDays l ∧ ∀ x, a ≤ x → x < a + W → ¬ dissolutionAllowedExc a l x := by
  refine ⟨fullChain_ok _, fun x h1 h2 h => h ⟨h1, ?_⟩⟩
  rw [fullChain_sum]; omega

example : (45 + 14) / 15 = 3 := by decide

end Law.CRP.Excecao
