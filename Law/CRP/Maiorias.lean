import Law.Common

/-!
# Constituição — voting majorities of the Assembleia da República and their interactions

## What is formalized (act key `Decreto de aprovação da Constituição - Diário da República 86/1976`,
ctx `corpo`, text read from `data/dre.sqlite3`)
* art. 116.º n.ºs 2–3 (vigor 1997-10-05): quorum = majority of the legal number of members;
  deliberation "à pluralidade de votos, não contando as abstenções".
* art. 148.º (vigor 1997-10-05): 180 ≤ number of Deputados ≤ 230.
* art. 168.º n.ºs 5–6 (vigor 2004-07-29): organic laws need an absolute majority of the Deputados
  "em efectividade de funções" in the final global vote; matters a)–f) of n.º 6 need two thirds of
  those present "desde que superior à maioria absoluta dos Deputados em efectividade de funções".
* art. 166.º n.º 2 (vigor 1997-10-05) + art. 164.º (vigor 2004-07-29): which matters are organic laws.
* art. 136.º n.ºs 2–3 (vigor 1997-10-05): confirmation after a political veto (absolute majority,
  or the qualified two-thirds rule for organic laws and matters a)–c) of n.º 3).
* art. 279.º n.ºs 2, 4 (vigor 2004-07-29): confirmation after a finding of unconstitutionality.
* art. 284.º n.º 2 (vigor 1992-11-30): four fifths to assume extraordinary revision powers;
  art. 286.º n.º 1 (vigor 1989-08-07): two thirds of Deputados in office to approve revision.
* art. 130.º n.º 2, 163.º h), 175.º b), 192.º n.º 4, 194.º n.º 1, 195.º n.º 1 f), 278.º n.º 4,
  281.º n.º 2 f), 293.º n.º 1, 169.º n.º 1: the other thresholds that the Constitution uses.

A vote is `⟨n, p, yes, no⟩`: Deputados in office `n`, present `p`, votes for, votes against;
abstentions are `p - yes - no`. Well-formed: `yes + no ≤ p ≤ n`.
"Maioria de dois terços" is read as "at least two thirds" (`3·yes ≥ 2·k`); "maioria absoluta" as
"more than half" (`2·yes > k`) — art. 126.º n.º 1 spells the latter out as "mais de metade".

## FINDINGS
* `chain_fourFifths_twoThirds`, `chain_twoThirds_qualified`, `chain_qualified_absolute`,
  `chain_absolute_plurality` + `chain_strict_*`: the five constitutional majorities form a strict
  hierarchy 4/5 in office ⇒ 2/3 in office ⇒ (2/3 present ∧ > ½ in office) ⇒ > ½ in office ⇒
  plurality (116.º n.º 3), every implication strict at n = 230.
* `proviso_redundant`, `proviso_binding_iff`, `proviso_binding_230`: the proviso "desde que superior
  à maioria absoluta dos Deputados em efectividade de funções" is redundant whenever 4p > 3n, and is
  the binding constraint exactly when `2·⌈2p/3⌉ ≤ n`; with 230 Deputados: exactly when attendance
  p ≤ 172 (below 173 present, 116 votes are needed instead of ⌈2p/3⌉).
* `override_weaker_than_approval` / `gap_matters_exact`: for the matters of art. 168.º n.º 6 a), b),
  e), f) (media regulator, 118.º n.º 2 mandate limits, 164.º o) restrictions on military rights,
  regional statutes' legislative powers) the veto may be overridden (136.º n.º 2, absolute majority)
  by a vote that could **not** have approved the law in the first place (2/3 present). For every
  other matter, overriding ⇒ approving (`override_implies_approval_nonGap`).
* `tc_override_implies_veto_override`: confirmation after unconstitutionality (279.º n.º 2) always
  also meets the political-veto confirmation rule of 136.º for the same matter.
* `walkout_passes_qualified`, `opposition_blocks_iff`: a single party with an absolute majority
  of `n` passes any "2/3 of present" matter if the opposition stays away (quorum of 116.º n.º 2 is
  met by that party alone); with the party voting yes en bloc and `k` opposition members present
  voting no, the measure fails iff `2k > s` — whereas the 2/3-in-office rule of art. 286.º can never
  be met by such a party with s < 2n/3 (`revision_needs_twoThirds_seats`).
* `abstain_eq_no_present`, `abstain_ne_no_plurality`: under the "of those present" rules an
  abstention has exactly the effect of a "no", whereas under 116.º n.º 3 it does not. (The first half
  is immediate from the definition of `qualPresent`, which does not mention `no`.)
* `ordinary_one_vote`: under 116.º n.ºs 2–3 an ordinary law can pass with a single vote in favour
  (quorum met, everyone else abstaining) for every legal size of the Assembleia (art. 148.º).
* `minVotes_*`, `blocking_*`: exact thresholds for every n ∈ [180, 230] (art. 148.º) as closed
  forms; e.g. with 230 Deputados: 116 (absolute), 154 (2/3), 184 (4/5); blocking minorities 77 for an
  ordinary revision, 47 for assuming extraordinary revision powers.

## Left out
* The Regimento's own rules (ties, second votes), the counting of Deputados "em efectividade de
  funções" (suspensions, vacancies), and regional assemblies (art. 233.º is in `Legislativo.lean`).
-/

namespace Law.CRP.Maiorias

/-- A vote in the Assembleia: in office, present, in favour, against. -/
structure Vote where
  n : Nat
  p : Nat
  yes : Nat
  no : Nat
  deriving DecidableEq, Repr

def Vote.wf (v : Vote) : Prop := v.yes + v.no ≤ v.p ∧ v.p ≤ v.n

/-- Source: CRP [corpo] art. 148 (vigor 1997-10-05)
"A Assembleia da República tem o mínimo de cento e oitenta e o máximo de duzentos e trinta Deputados". -/
def legalSizeOk (n : Nat) : Prop := 180 ≤ n ∧ n ≤ 230

/-- Source: CRP [corpo] art. 116 n.º 2 (vigor 1997-10-05)
"as deliberações dos órgãos colegiais são tomadas com a presença da maioria do número legal dos seus membros". -/
def quorum (legal : Nat) (v : Vote) : Prop := 2 * v.p > legal

/-- Source: CRP [corpo] art. 116 n.º 3 (vigor 1997-10-05)
"as deliberações … são tomadas à pluralidade de votos, não contando as abstenções para o apuramento da maioria". -/
def plurality (v : Vote) : Prop := v.yes > v.no

/-- Source: CRP [corpo] art. 168 n.º 5 (vigor 2004-07-29), art. 136 n.º 2 (vigor 1997-10-05),
art. 192 n.º 4, art. 195 n.º 1 f), art. 175 b), art. 293 n.º 1
"maioria absoluta dos Deputados em efectividade de funções". -/
def absInOffice (v : Vote) : Prop := 2 * v.yes > v.n

/-- Source: CRP [corpo] art. 168 n.º 6 (vigor 2004-07-29), art. 136 n.º 3, art. 279 n.ºs 2 e 4,
art. 163 h) "maioria de dois terços dos Deputados presentes, desde que superior à maioria absoluta
dos Deputados em efectividade de funções". -/
def qualPresent (v : Vote) : Prop := 3 * v.yes ≥ 2 * v.p ∧ 2 * v.yes > v.n

/-- Source: CRP [corpo] art. 286 n.º 1 (vigor 1989-08-07)
"As alterações da Constituição são aprovadas por maioria de dois terços dos Deputados em efectividade de funções";
also art. 130 n.º 2. -/
def twoThirdsInOffice (v : Vote) : Prop := 3 * v.yes ≥ 2 * v.n

/-- Source: CRP [corpo] art. 284 n.º 2 (vigor 1992-11-30)
"assumir em qualquer momento poderes de revisão extraordinária por maioria de quatro quintos dos Deputados em efectividade de funções". -/
def fourFifthsInOffice (v : Vote) : Prop := 5 * v.yes ≥ 4 * v.n

instance (v : Vote) : Decidable v.wf := inferInstanceAs (Decidable (_ ∧ _))
instance (n : Nat) : Decidable (legalSizeOk n) := inferInstanceAs (Decidable (_ ∧ _))
instance (l : Nat) (v : Vote) : Decidable (quorum l v) := inferInstanceAs (Decidable (_ > _))
instance (v : Vote) : Decidable (plurality v) := inferInstanceAs (Decidable (_ > _))
instance (v : Vote) : Decidable (absInOffice v) := inferInstanceAs (Decidable (_ > _))
instance (v : Vote) : Decidable (qualPresent v) := inferInstanceAs (Decidable (_ ∧ _))
instance (v : Vote) : Decidable (twoThirdsInOffice v) := inferInstanceAs (Decidable (_ ≥ _))
instance (v : Vote) : Decidable (fourFifthsInOffice v) := inferInstanceAs (Decidable (_ ≥ _))

/-! ## The hierarchy of majorities -/

theorem chain_fourFifths_twoThirds (v : Vote) : fourFifthsInOffice v → twoThirdsInOffice v := by
  unfold fourFifthsInOffice twoThirdsInOffice; omega

theorem chain_twoThirds_qualified (v : Vote) (hw : v.wf) (hn : 0 < v.n) :
    twoThirdsInOffice v → qualPresent v := by
  unfold twoThirdsInOffice qualPresent Vote.wf at *; omega

theorem chain_qualified_absolute (v : Vote) : qualPresent v → absInOffice v := by
  unfold qualPresent absInOffice; omega

theorem chain_absolute_plurality (v : Vote) (hw : v.wf) : absInOffice v → plurality v := by
  unfold absInOffice plurality Vote.wf at *; omega

/-- Each implication is strict, already for the current Assembleia of 230. -/
theorem chain_strict_fourFifths : twoThirdsInOffice ⟨230, 230, 154, 76⟩ ∧ ¬ fourFifthsInOffice ⟨230, 230, 154, 76⟩ := by
  decide
theorem chain_strict_twoThirds : qualPresent ⟨230, 150, 116, 34⟩ ∧ ¬ twoThirdsInOffice ⟨230, 150, 116, 34⟩ := by
  decide
theorem chain_strict_qualified : absInOffice ⟨230, 230, 116, 114⟩ ∧ ¬ qualPresent ⟨230, 230, 116, 114⟩ := by
  decide
theorem chain_strict_absolute : plurality ⟨230, 200, 90, 80⟩ ∧ ¬ absInOffice ⟨230, 200, 90, 80⟩ := by
  decide

/-! ## The proviso "desde que superior à maioria absoluta …" -/

/-- If more than three quarters attend, two thirds of those present is automatically an absolute
majority of those in office: the proviso is redundant. -/
theorem proviso_redundant (v : Vote) (h : 4 * v.p > 3 * v.n) (h2 : 3 * v.yes ≥ 2 * v.p) :
    2 * v.yes > v.n := by omega

/-- The proviso is the binding constraint (some vote meets 2/3 of present but not the absolute
majority) iff `2·⌈2p/3⌉ ≤ n`. -/
theorem proviso_binding_iff (n p : Nat) :
    (∃ y, y ≤ p ∧ 3 * y ≥ 2 * p ∧ ¬ 2 * y > n) ↔ 2 * ((2 * p + 2) / 3) ≤ n := by
  constructor
  · rintro ⟨y, h1, h2, h3⟩; omega
  · intro h; exact ⟨(2 * p + 2) / 3, by omega, by omega, by omega⟩

/-- With 230 Deputados: the proviso binds exactly when at most 172 are present. -/
theorem proviso_binding_230 (p : Nat) :
    (∃ y, y ≤ p ∧ 3 * y ≥ 2 * p ∧ ¬ 2 * y > 230) ↔ p ≤ 172 := by
  rw [proviso_binding_iff]; omega

/-- General minimum of votes under the qualified rule: `max ⌈2p/3⌉ (⌊n/2⌋+1)`. -/
theorem qualPresent_iff_min (v : Vote) :
    qualPresent v ↔ v.yes ≥ (2 * v.p + 2) / 3 ∧ v.yes ≥ v.n / 2 + 1 := by
  unfold qualPresent; omega

/-! ## Matters, approval rules and confirmation rules -/

/-- Kinds of decrees of the Assembleia relevant for the majority rules. -/
inductive Matter
  | ordinary            -- any other law (116.º n.º 3)
  | organic             -- 166.º n.º 2: 164.º a)–f), h), j), l) 1.ª parte, q), t), 255.º
  | externalRelations   -- 136.º n.º 3 a)
  | sectors             -- 136.º n.º 3 b), modelled as the lei-quadro das reprivatizações (293.º n.º 1);
                        -- a generic sectors law (165.º n.º 1 j)) is approved by plurality instead —
                        -- no theorem below changes, since qualPresent ⇒ plurality as well
  | electoralNonOrganic -- 136.º n.º 3 c)
  -- 168.º n.º 6 c), d) are omitted: their laws are organic (164.º a)), so no gap can arise.
  -- Modelling: a), b), e), f) are assumed not to be organic nor 136.º n.º 3 matters (if, e.g.,
  -- 118.º n.º 2 norms sit inside an organic electoral law, the override rule is 2/3 and no gap exists).
  | q168_6a             -- entidade de regulação da comunicação social
  | q168_6b             -- normas do n.º 2 do 118.º (limits to renewal of mandates)
  | q168_6e             -- 164.º o) (restrictions on rights of military / security agents)
  | q168_6f             -- statutes: matters of regional legislative power
  deriving DecidableEq, Repr

/-- Approval rule in the final global vote.
Source: CRP [corpo] art. 116 n.º 3 (vigor 1997-10-05), art. 168 n.ºs 5–6 (vigor 2004-07-29),
art. 293 n.º 1 (vigor 2004-07-29) "Lei-quadro, aprovada por maioria absoluta dos Deputados em efectividade de funções". -/
def approves : Matter → Vote → Prop
  | .ordinary, v => plurality v
  | .organic, v => absInOffice v
  | .externalRelations, v => plurality v
  | .sectors, v => absInOffice v
  | .electoralNonOrganic, v => plurality v
  | .q168_6a, v => qualPresent v
  | .q168_6b, v => qualPresent v
  | .q168_6e, v => qualPresent v
  | .q168_6f, v => qualPresent v

/-- Confirmation after a political veto.
Source: CRP [corpo] art. 136 n.º 2 (vigor 1997-10-05) "Se a Assembleia da República confirmar o voto
por maioria absoluta dos Deputados em efectividade de funções"; n.º 3 "Será, porém, exigida a maioria
de dois terços dos Deputados presentes, desde que superior à maioria absoluta … para a confirmação dos
decretos que revistam a forma de lei orgânica, bem como dos que respeitem às seguintes matérias: a)
Relações externas; b) Limites entre o sector público, o sector privado e o sector cooperativo e social
…; c) Regulamentação dos actos eleitorais previstos na Constituição, que não revista a forma de lei orgânica". -/
def overrides : Matter → Vote → Prop
  | .organic, v | .externalRelations, v | .sectors, v | .electoralNonOrganic, v => qualPresent v
  | _, v => absInOffice v

/-- Confirmation after unconstitutionality.
Source: CRP [corpo] art. 279 n.º 2 (vigor 2004-07-29) "o confirme por maioria de dois terços dos
Deputados presentes, desde que superior à maioria absoluta dos Deputados em efectividade de funções". -/
def tcOverrides (_ : Matter) (v : Vote) : Prop := qualPresent v

/-- The matters whose approval rule is stricter than their veto-override rule. -/
def gap : Matter → Bool
  | .q168_6a | .q168_6b | .q168_6e | .q168_6f => true
  | _ => false

theorem override_weaker_than_approval :
    ∀ m, gap m = true → ∃ v : Vote, v.wf ∧ legalSizeOk v.n ∧ quorum v.n v ∧ overrides m v ∧ ¬ approves m v := by
  intro m hm
  refine ⟨⟨230, 230, 116, 114⟩, by decide, by decide, by decide, ?_⟩
  cases m <;> simp [gap] at hm <;> simp [overrides, approves, qualPresent, absInOffice]

theorem override_implies_approval_nonGap (m : Matter) (hm : gap m = false) (v : Vote) (hw : v.wf) :
    overrides m v → approves m v := by
  simp only [Vote.wf] at hw
  cases m <;> simp [gap] at hm <;> simp only [overrides, approves, qualPresent, absInOffice, plurality] <;> omega

theorem gap_matters_exact (m : Matter) :
    gap m = true ↔ ∃ v : Vote, v.wf ∧ overrides m v ∧ ¬ approves m v := by
  constructor
  · intro h
    obtain ⟨v, hw, -, -, h1, h2⟩ := override_weaker_than_approval m h
    exact ⟨v, hw, h1, h2⟩
  · rintro ⟨v, hw, h1, h2⟩
    cases hg : gap m
    · exact absurd (override_implies_approval_nonGap m hg v hw h1) h2
    · rfl

theorem tc_override_implies_veto_override (m : Matter) (v : Vote) :
    tcOverrides m v → overrides m v := by
  intro h; cases m <;> simp only [overrides, tcOverrides] at * <;> first | exact h | exact h.2

/-- Approval of a 168.º n.º 6 matter always meets its override rule (so the gap is one-sided). -/
theorem approval_implies_override (m : Matter) (v : Vote) (hm : gap m = true) :
    approves m v → overrides m v := by
  cases m <;> simp [gap] at hm <;> simp only [approves, overrides] <;> exact fun h => h.2

/-! ## Attendance, abstention and walkouts -/

/-- A party with an absolute majority passes a "two thirds of those present" law alone when the
opposition is absent; quorum (116.º n.º 2) is met by the party alone. -/
theorem walkout_passes_qualified (n s : Nat) (hs : 2 * s > n) (hsn : s ≤ n) :
    let v : Vote := ⟨n, s, s, 0⟩
    v.wf ∧ quorum n v ∧ qualPresent v := by
  simp only [Vote.wf, quorum, qualPresent]; omega

/-- Party of `s` voting yes en bloc, `k` opposition members present voting no. -/
theorem opposition_blocks_iff (n s k : Nat) (hs : 2 * s > n) :
    ¬ qualPresent ⟨n, s + k, s, k⟩ ↔ 2 * k > s := by
  simp only [qualPresent]; omega

/-- But no single party below two thirds of the seats can revise the Constitution (art. 286.º). -/
theorem revision_needs_twoThirds_seats (n s : Nat) (hs : 3 * s < 2 * n) (v : Vote) (hy : v.yes ≤ s)
    (hn : v.n = n) : ¬ twoThirdsInOffice v := by
  unfold twoThirdsInOffice; omega

/-- Turning an abstention into a "no" never changes a "2/3 of present" outcome. -/
theorem abstain_eq_no_present (v : Vote) (_h : v.yes + v.no < v.p) :
    qualPresent v ↔ qualPresent { v with no := v.no + 1 } := by
  simp only [qualPresent]

/-- … but it can change a plurality outcome (116.º n.º 3). -/
theorem abstain_ne_no_plurality :
    ∃ v : Vote, v.wf ∧ v.yes + v.no < v.p ∧ plurality v ∧ ¬ plurality { v with no := v.no + 1 } :=
  ⟨⟨230, 200, 50, 49⟩, by decide, by decide, by decide, by decide⟩

/-- An ordinary law passes with a single favourable vote whenever quorum is met. -/
theorem ordinary_one_vote (n : Nat) (h : legalSizeOk n) :
    let v : Vote := ⟨n, n / 2 + 1, 1, 0⟩
    v.wf ∧ quorum n v ∧ approves .ordinary v := by
  simp only [Vote.wf, quorum, approves, plurality, legalSizeOk] at *; omega

/-! ## Exact thresholds for every legal size (art. 148.º) -/

theorem minVotes_abs (v : Vote) : absInOffice v ↔ v.yes ≥ v.n / 2 + 1 := by
  unfold absInOffice; omega
theorem minVotes_twoThirds (v : Vote) : twoThirdsInOffice v ↔ v.yes ≥ (2 * v.n + 2) / 3 := by
  unfold twoThirdsInOffice; omega
theorem minVotes_fourFifths (v : Vote) : fourFifthsInOffice v ↔ v.yes ≥ (4 * v.n + 4) / 5 := by
  unfold fourFifthsInOffice; omega

/-- Blocking minority (members who, by voting no or staying away, defeat the measure). -/
theorem blocking_revision (n b : Nat) :
    (∀ v : Vote, v.n = n → v.yes + b ≤ n → ¬ twoThirdsInOffice v) ↔ b ≥ n - (2 * n + 2) / 3 + 1 := by
  constructor
  · intro h; false_or_by_contra
    exact h ⟨n, n, n - b, 0⟩ rfl (by simp; omega) (by simp [twoThirdsInOffice]; omega)
  · intro hb v hv hy; unfold twoThirdsInOffice; omega

theorem blocking_extraordinary (n b : Nat) :
    (∀ v : Vote, v.n = n → v.yes + b ≤ n → ¬ fourFifthsInOffice v) ↔ b ≥ n - (4 * n + 4) / 5 + 1 := by
  constructor
  · intro h; false_or_by_contra
    exact h ⟨n, n, n - b, 0⟩ rfl (by simp; omega) (by simp [fourFifthsInOffice]; omega)
  · intro hb v hv hy; unfold fourFifthsInOffice; omega

/-- Concrete thresholds for the present Assembleia of 230 Deputados. -/
theorem thresholds_230 :
    230 / 2 + 1 = 116 ∧ (2 * 230 + 2) / 3 = 154 ∧ (4 * 230 + 4) / 5 = 184 ∧
    230 - 154 + 1 = 77 ∧ 230 - 184 + 1 = 47 := by decide

/-- Across all legal sizes the extraordinary-revision blocking minority is always strictly smaller
than the ordinary-revision one, and the two thirds threshold is always above 120. -/
theorem thresholds_all_sizes (n : Nat) (h : legalSizeOk n) :
    n - (4 * n + 4) / 5 + 1 < n - (2 * n + 2) / 3 + 1 ∧ (2 * n + 2) / 3 ≥ 120 ∧ (4 * n + 4) / 5 ≤ 184 := by
  unfold legalSizeOk at h; omega

/-! ## Initiative thresholds -/

/-- Source: CRP [corpo] art. 278 n.º 4 (vigor 2004-07-29) "um quinto dos Deputados … em efectividade de funções";
art. 130 n.º 2 "mediante proposta de um quinto". -/
def fifth (n k : Nat) : Prop := 5 * k ≥ n
/-- Source: CRP [corpo] art. 281 n.º 2 f) (vigor 2004-07-29) "Um décimo dos Deputados à Assembleia da República". -/
def tenth (n k : Nat) : Prop := 10 * k ≥ n
/-- Source: CRP [corpo] art. 194 n.º 1 (vigor 1997-10-05) "por iniciativa de um quarto dos Deputados em efectividade de funções". -/
def quarter (n k : Nat) : Prop := 4 * k ≥ n

/-- Initiative thresholds for 230 Deputados: preventive review of an organic law (278.º n.º 4) 46,
successive review (281.º n.º 2 f)) 23, censure motion (194.º n.º 1) 58 seats. -/
theorem initiative_230 : (∀ k, fifth 230 k ↔ k ≥ 46) ∧ (∀ k, tenth 230 k ↔ k ≥ 23) ∧ (∀ k, quarter 230 k ↔ k ≥ 58) := by
  refine ⟨fun k => ?_, fun k => ?_, fun k => ?_⟩ <;> simp only [fifth, tenth, quarter] <;> omega

/-- Impeachment (130.º n.º 2): a coalition meeting the 2/3-in-office deliberation threshold (the same
threshold as `twoThirdsInOffice` for revision) is always large enough to make the 1/5 proposal. -/
theorem impeachment_le_revision (n y : Nat) (h : 3 * y ≥ 2 * n) : fifth n y := by
  unfold fifth; omega

end Law.CRP.Maiorias
