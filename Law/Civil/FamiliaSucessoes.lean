import Law.Common

/-!
# Código Civil — family and succession (legítima, sucessão legítima, redução, regimes de bens,
# impedimentos, adoção, alimentos)

## What is formalized (all `DL 47344/1966 [anexo]`, text read from `data/dre.sqlite3`)
* **Sucessão legítima**: arts. 2131.º–2148.º, 2152.º: classes (2133.º n.ºs 1–2), preference of
  classes and degrees (2134.º, 2135.º), per-capita division (2136.º), acrescer (2137.º, 2143.º),
  representation by stirpes (2042.º, 2044.º, 2140.º), spouse + children with the 1/4 floor
  (2139.º), spouse + ascendants 2/3 – 1/3 (2142.º), spouse alone (2144.º), germanos / unilaterais
  2 : 1 (2146.º), other collaterals to the 4th degree (2147.º–2148.º), the State (2152.º).
  A family is a vector of counts; `alloc` returns every heir's share as an integer numerator over a
  common denominator (an exact rational).
* **Legítima**: arts. 2156.º–2161.º (in sixths of the estate), 2157.º (split per the rules of the
  sucessão legítima), 2160.º (stirpes), 2168.º n.º 2 + 1700.º n.º 1 c), n.º 3 (renúncia of the spouse).
* **Redução por inoficiosidade**: 2162.º n.º 1 (value of the estate), 2168.º n.º 1, 2169.º, 2171.º
  (order: heranças, legados, doações), 2172.º n.ºs 1–2 (proportional / preferential), 2173.º n.º 1
  (latest donation first), 2174.º n.º 2 (indivisible goods).
* **Regimes de bens**: 1717.º (supletivo), 1720.º n.º 1 (separação imperativa), 1700.º n.º 3,
  1722.º/1724.º (bens próprios / comuns), 1726.º (mixed acquisitions + compensation), 1730.º n.º 1 and
  1689.º n.º 1 (partilha by halves), 1732.º (comunhão geral), 1735.º (separação), 1790.º (divorce cap).
* **Impedimentos**: 1580.º–1581.º (lines and degrees), 1601.º a), 1602.º a)/c), 1604.º c).
* **Adoção**: 1979.º n.ºs 1, 3–6, 1980.º n.º 2.
* **Alimentos**: 2004.º n.º 1, 2009.º n.ºs 1, 3 (subsidiary order), 2016.º-A n.º 2 (child first),
  1905.º n.º 2 (pension to age 25).

## FINDINGS
* `alloc_total`, `alloc_den_pos`: for **every** family the intestate shares sum exactly to the whole
  estate (all classes, any numbers of heirs).
* `floor_binds_iff`, `perCapitaFloor_overallocates_iff`: the 1/4 floor of 2139.º n.º 1 binds iff there are
  ≥ 4 stirpes; the reading "children still take 1/(n+1) each and the spouse gets 1/4" over-allocates the
  estate exactly when the floor binds, so the floor must be read as cutting the children's per-capita
  shares (children share the remaining 3/4).
* `spouse_share_closed`: the spouse's share with n ≥ 1 stirpes is exactly 1/min(n+1, 4).
* `spouse_ge_quarter`: the spouse called to the succession receives ≥ 1/4 in **every** class (not only
  in 2139.º); `spouse_le_half_desc`: with descendants never more than 1/2, = 1/2 iff one stirpe; so a
  spouse always gets strictly more with ascendants (2/3) than with descendants.
* `child_share_strict_anti`: each stirpe's share strictly decreases with every extra stirpe (no plateau
  at the floor transition 3 → 4).
* `heads_reading_spouse_agrees_iff`: if 2139.º's "tantos partes quantos forem os herdeiros" counted heads
  (grandchildren individually) instead of stirpes (2044.º), the spouse's share would differ exactly when
  there are < 3 stirpes and some stirpe has several members; from 3 stirpes on, the ambiguity is
  immaterial for the spouse.
* `acrescer_readings_agree_iff`: when a child repudiates without representatives (2137.º n.º 2),
  "proportional accrual" and "recompute as if not called" agree iff there were ≤ 3 stirpes; with ≥ 4
  they always differ (`acrescer_proportional_unequal`: with 4 → 3 children, proportional accrual gives
  the spouse 4/13 and each child 3/13 — unequal, although 2139.º n.º 1 with 3 children requires equal
  1/4 shares; only the "recompute" reading is coherent with 2139.º).
* `ascendant_repudiation_coherent`: when `r` of `k` ascendants repudiate, 2143.º accrual (to the other
  ascendants, and to the spouse only when none remains) gives the spouse and each remaining ascendant
  exactly what recomputation under 2142.º (`k − r` ascendants) / 2144.º gives.
* `legit_le_whole`, `disposable_ge_third`: the legítima never exceeds the estate and the testator can
  always dispose of at least 1/3; `legit_mono`: adding legitimary heirs (spouse, stirpes, or
  ascendants of a nearer degree) never decreases the legítima.
* `child_legit_less_with_spouse`: each stirpe's individual legítima is strictly smaller when a spouse
  survives, for every number of stirpes; `spouse_legit_ge_sixth`: the spouse's individual legítima is
  always ≥ 1/6 of the estate.
* `heads_reading_2159_conflicts_2160`: counting grandchildren by heads in 2159.º n.º 2 would give a single
  stirpe 2/3 instead of the 1/2 its parent would have had, contradicting 2160.º.
* `renuncia_fits`: (2168.º n.º 2) the spouse's hypothetical legítima H plus the remaining legítima L_r of the
  other heirs is always strictly below the estate, so the immunity of liberalities to a renouncing
  spouse never makes the others' legítima unattainable **under the priority reading**;
  `additive_reading_impossible`: under the additive reading (H on top of the whole disposable portion)
  with spouse + grandparents the liberalities exceed the estate (10/9);
  `additive_reading_descendants`: and with one child the child would be guaranteed only 1/6 —
  less than the 1/3 it has without any renúncia, while for ≥ 2 stirpes the additive guarantee equals the
  descendants' legítima without renúncia (2/3 of the non-spouse share), still below the 2/3 of the
  estate the priority reading guarantees them.
* `waterfall_*` + `reduce_restores`, `reduce_exact`, `legitima_always_restorable`: the reduction
  procedure of 2169.º/2171.º/2173.º always restores the legítima, reduces exactly what is necessary
  (no more), and respects the order (`reduce_order_legados`, `reduce_order_doacoes`,
  `latest_donation_first`).
* `indivisible_value_neutral`, `indivisible_keeper`: under 2174.º n.º 2 the heir gets exactly the
  reduction amount in value whoever keeps the asset (near-definitional: `indivisible` encodes the
  money payment "o resto em dinheiro" as `value − red`); the asset goes to the party with the strictly
  larger stake, a tie going to the beneficiary.
* `mixed_neutral_iff`: under 1726.º with the n.º 2 compensation **at nominal value**, classifying a mixed acquisition as own or
  common changes a spouse's partilha only by half the asset's appreciation; so the unresolved tie case
  ("a mais valiosa das duas prestações" with equal contributions) matters iff the asset changed value.
* `art1790_forces_adquiridos`: the cap "não pode receber mais" of 1790.º, combined with the conservation of
  the partilha, forces each spouse to receive **exactly** the comunhão-de-adquiridos amount;
  `geral_divorce_shift`: without it, comunhão geral would move half the difference of premarital assets.
  `art1790_literal_conflicts_1735`: read on total holdings, 1790.º would contradict separação (1735.º)
  unless both spouses acquired equal amounts during marriage.
* `regime_60_separacao`, `renuncia_iff`: 1720.º n.º 1 b) + 1700.º n.º 3: anyone marrying at ≥ 60 can
  always renounce legitimary status; without convention and both < 60 it is never available.
* `collateral_grau_ge_two`, `collateral2_iff_siblings`, `collateral3_iff_uncle`, `kinImp_symm`: the
  collateral impediments are exactly siblings (dirimente) and uncle/aunt–nephew/niece (impediente);
  first cousins and every 4th-degree collateral sucessível of 2147.º may marry.
* `fifty_reading_immaterial`: "a partir dos 50 anos" (≥ 50 vs > 50) in 1979.º n.º 3 never matters
  (also at month precision, `fifty_reading_immaterial_months`);
  `diff_rule_binds_iff`: on completed years the 50-year difference rule excludes some adoptable child
  exactly for adopters aged 51–60; at month precision (`diff_rule_binds_iff_months`) it binds from
  50 years and 1 month; `joint_min_child_age`: in joint adoption the older spouse's age is the binding one.
* `alimentos_*`: 2009.º n.º 3 subsidiarity: the need is covered up to total capacity; a later obligor pays
  only when every earlier one is exhausted; nobody pays beyond their means (2004.º n.º 1);
  `exSpouse_after_child`: (2016.º-A n.º 2) an ex-spouse gets anything only once the child is fully covered.

## Left out
* Colação (2104.º ff.) and imputation rules beyond a sketch; deserdação/indignidade (only as removal of
  an heir); cautela sociniana (2164.º); testamentary interpretation.
* Representation is modelled by counting stirpes; the internal subdivision of a stirpe (2044.º n.º 2) is a
  per-capita split of the stirpe's share. Degrees of ascendants other than "nearest degree" (2135.º) and
  the paternal/maternal line split are not modelled.
* Rounding of shares in cents: all shares are exact rationals; the statute does not round.
* Dates of the periods (2178.º, 2059.º, 2167.º) are covered elsewhere (Prazos); 1733.º exceptions
  (incomunicáveis) are not modelled in the partilha arithmetic.
-/

namespace Law.Civil.FamiliaSucessoes

/-! ## 0. Generic arithmetic helpers -/

private theorem mul_lt_mul_left' {K a b : Nat} (hK : 0 < K) (h : a < b) : K * a < K * b :=
  Nat.mul_lt_mul_of_pos_left h hK

/-! ## 1. Sucessão legítima -/

/-- The surviving relatives relevant to the intestate succession.
* `spouse`: a spouse is called (not divorced/separated — 2133.º n.º 3);
* `stirpes`: children, counting a predeceased/repudiating child with descendants as one stirpe
  (2140.º, 2042.º, 2044.º n.º 1);
* `asc`, `ascDeg`: number of ascendants of the nearest degree and that degree (2135.º; 1 = parents);
* `germanos`, `unilaterais`: full / half siblings (or their stirpes, 2145.º);
* `coll`: other collaterals of the nearest degree ≤ 4 (2147.º). -/
structure Family where
  spouse : Bool
  stirpes : Nat
  asc : Nat
  ascDeg : Nat
  germanos : Nat
  unilaterais : Nat
  coll : Nat
  deriving Repr, DecidableEq

inductive Classe | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Source: DL 47344/1966 [anexo] art. 2133 n.º 1–2 (vigor 1978-04-01)
"a) Cônjuge e descendentes; b) Cônjuge e ascendentes; c) Irmãos e seus descendentes; d) Outros
colaterais até ao quarto grau; e) Estado. … O cônjuge sobrevivo integra a primeira classe de
sucessíveis, salvo se o autor da sucessão falecer sem descendentes e deixar ascendentes, caso em que
integra a segunda classe."; art. 2134 (vigor 1900-01-01) "preferem aos das classes imediatas". -/
def classe (f : Family) : Classe :=
  if f.stirpes > 0 then .a
  else if f.asc > 0 then .b
  else if f.spouse then .a
  else if f.germanos + f.unilaterais > 0 then .c
  else if f.coll > 0 then .d
  else .e

/-- A distribution: numerators over the common denominator `den`; `child`, `asc`, … are *per head*. -/
structure Alloc where
  den : Nat
  spouse : Nat := 0
  child : Nat := 0
  asc : Nat := 0
  germano : Nat := 0
  uni : Nat := 0
  coll : Nat := 0
  state : Nat := 0
  deriving Repr, DecidableEq

/-- Spouse numerator over `denDesc n` (spouse + n stirpes).
Source: DL 47344/1966 [anexo] art. 2139 n.º 1 (vigor 1978-04-01) "A partilha entre o cônjuge e os
filhos faz-se por cabeça, dividindo-se a herança em tantas partes quantos forem os herdeiros; a quota
do cônjuge, porém, não pode ser inferior a uma quarta parte da herança." -/
def spouseNum (n : Nat) : Nat := if n ≤ 3 then 4 * n else n * (n + 1)
/-- Per-stirpe numerator over `denDesc n` (same source; the children share the remainder). -/
def childNum (n : Nat) : Nat := if n ≤ 3 then 4 * n else 3 * (n + 1)
/-- Common denominator `4·n·(n+1)` (lcm of `n+1`, `4`, `4n`). -/
def denDesc (n : Nat) : Nat := 4 * n * (n + 1)

/-- The intestate distribution.
Sources (DL 47344/1966 [anexo]): art. 2139 n.ºs 1–2 (vigor 1978-04-01); art. 2142 n.ºs 1–2 (vigor
1978-04-01) "ao cônjuge pertencerão duas terças partes e aos ascendentes uma terça parte … Na falta de
cônjuge, os ascendentes são chamados à totalidade"; art. 2136 (vigor 1900-01-01) "sucedem por cabeça";
art. 2144 (vigor 1978-04-01) "o cônjuge é chamado à totalidade da herança"; art. 2146 (vigor
1978-04-01) "o quinhão de cada um dos irmãos germanos … é igual ao dobro do quinhão de cada um dos
outros"; art. 2147–2148 (vigor 1978-04-01); art. 2152 (vigor 1978-04-01) "é chamado à herança o Estado". -/
def alloc (f : Family) : Alloc :=
  if f.stirpes > 0 then
    if f.spouse then
      { den := denDesc f.stirpes, spouse := spouseNum f.stirpes, child := childNum f.stirpes }
    else { den := f.stirpes, child := 1 }
  else if f.asc > 0 then
    if f.spouse then { den := 3 * f.asc, spouse := 2 * f.asc, asc := 1 }
    else { den := f.asc, asc := 1 }
  else if f.spouse then { den := 1, spouse := 1 }
  else if f.germanos + f.unilaterais > 0 then
    { den := 2 * f.germanos + f.unilaterais, germano := 2, uni := 1 }
  else if f.coll > 0 then { den := f.coll, coll := 1 }
  else { den := 1, state := 1 }

/-- Sum of all the shares actually handed out to the family `f`. -/
def total (f : Family) (a : Alloc) : Nat :=
  (if f.spouse then a.spouse else 0) + f.stirpes * a.child + f.asc * a.asc
    + f.germanos * a.germano + f.unilaterais * a.uni + f.coll * a.coll + a.state

private theorem desc_sum (n : Nat) : spouseNum n + n * childNum n = denDesc n := by
  unfold spouseNum childNum denDesc
  by_cases h : n ≤ 3 <;> simp [h] <;> grind

/-- **Finding**: the shares always sum to the whole estate. -/
theorem alloc_total (f : Family) : total f (alloc f) = (alloc f).den := by
  unfold alloc total
  by_cases h1 : f.stirpes > 0
  · by_cases hs : f.spouse
    · simp [h1, hs, desc_sum]
    · simp [h1, hs]
  · have h0 : f.stirpes = 0 := by omega
    by_cases h2 : f.asc > 0
    · by_cases hs : f.spouse
      · simp [h0, h2, hs]; omega
      · simp [h0, h2, hs]
    · have h2' : f.asc = 0 := by omega
      by_cases hs : f.spouse
      · simp [h0, h2', hs]
      · by_cases h3 : f.germanos + f.unilaterais > 0
        · simp [h0, h2', hs, h3]; omega
        · by_cases h4 : f.coll > 0
          · simp [h0, h2', hs, h3, h4]
          · have : f.coll = 0 := by omega
            simp [h0, h2', hs, h3, this]

theorem alloc_den_pos (f : Family) : 0 < (alloc f).den := by
  unfold alloc denDesc
  by_cases h1 : f.stirpes > 0
  · by_cases hs : f.spouse
    · simp [h1, hs] <;> first | omega | exact Nat.mul_pos (by omega) (by omega)
    · simp [h1, hs] <;> omega
  · by_cases h2 : f.asc > 0
    · by_cases hs : f.spouse <;> simp [h1, h2, hs] <;> omega
    · by_cases hs : f.spouse
      · simp [h1, h2, hs]
      · by_cases h3 : f.germanos + f.unilaterais > 0
        · simp [h1, h2, hs, h3] <;> omega
        · by_cases h4 : f.coll > 0 <;> simp [h1, h2, hs, h3, h4]

/-- Preference of classes (2134.º) in the computed distribution: a relative of a later class gets
something only if every earlier class is empty, and the State only if nobody else exists. -/
theorem preference_2134 (f : Family) :
    ((alloc f).asc > 0 → f.stirpes = 0) ∧
    ((alloc f).germano + (alloc f).uni > 0 → f.stirpes = 0 ∧ f.asc = 0 ∧ f.spouse = false) ∧
    ((alloc f).coll > 0 → f.stirpes = 0 ∧ f.asc = 0 ∧ f.spouse = false ∧
        f.germanos + f.unilaterais = 0) ∧
    ((alloc f).state > 0 ↔ f.stirpes = 0 ∧ f.asc = 0 ∧ f.spouse = false ∧
        f.germanos + f.unilaterais = 0 ∧ f.coll = 0) := by
  unfold alloc
  by_cases h1 : f.stirpes > 0
  · by_cases hs : f.spouse <;> simp [h1, hs] <;> omega
  · by_cases h2 : f.asc > 0
    · by_cases hs : f.spouse <;> simp [h1, h2, hs] <;> omega
    · by_cases hs : f.spouse
      · simp [h1, h2, hs]
      · by_cases h3 : f.germanos + f.unilaterais > 0
        · simp [h1, h2, hs, h3]; omega
        · by_cases h4 : f.coll > 0 <;> simp [h1, h2, hs, h3, h4] <;> omega

/-- The spouse belongs to the class reported by 2133.º n.º 2. -/
theorem spouse_class (f : Family) (hs : f.spouse = true) :
    classe f = (if f.stirpes = 0 ∧ f.asc > 0 then .b else .a) := by
  unfold classe
  by_cases h1 : f.stirpes > 0
  · simp [h1]; omega
  · by_cases h2 : f.asc > 0 <;> simp [h1, h2, hs] <;> omega

private theorem small_cases {n : Nat} (h1 : 1 ≤ n) (h3 : n ≤ 3) : n = 1 ∨ n = 2 ∨ n = 3 := by omega

/-- **Finding**: the spouse's share with `n ≥ 1` stirpes is exactly `1 / min(n+1, 4)`. -/
theorem spouse_share_closed (n : Nat) (hn : 1 ≤ n) :
    spouseNum n * min (n + 1) 4 = denDesc n := by
  unfold spouseNum denDesc
  by_cases h : n ≤ 3
  · rcases small_cases hn h with rfl | rfl | rfl <;> decide
  · have : min (n + 1) 4 = 4 := by omega
    simp [h, this]; grind

/-- **Finding**: the spouse gets at least 1/4 of the estate in **every** class in which it is called. -/
theorem spouse_ge_quarter (f : Family) (hs : f.spouse = true) :
    (alloc f).den ≤ 4 * (alloc f).spouse := by
  unfold alloc
  by_cases h1 : f.stirpes > 0
  · simp [h1, hs]
    have := spouse_share_closed f.stirpes h1
    have hm : min (f.stirpes + 1) 4 ≤ 4 := Nat.min_le_right _ _
    calc denDesc f.stirpes = spouseNum f.stirpes * min (f.stirpes + 1) 4 := this.symm
      _ ≤ spouseNum f.stirpes * 4 := Nat.mul_le_mul_left _ hm
      _ = 4 * spouseNum f.stirpes := Nat.mul_comm _ _
  · by_cases h2 : f.asc > 0 <;> simp [h1, h2, hs] <;> omega

/-- **Finding**: with descendants the spouse never gets more than 1/2, and exactly 1/2 iff there is a
single stirpe. -/
theorem spouse_le_half_desc (n : Nat) (hn : 1 ≤ n) :
    2 * spouseNum n ≤ denDesc n ∧ (2 * spouseNum n = denDesc n ↔ n = 1) := by
  have h := spouse_share_closed n hn
  have hpos : 0 < spouseNum n := by
    unfold spouseNum; split
    · omega
    · exact Nat.mul_pos (by omega) (by omega)
  rw [← h, Nat.mul_comm 2]
  constructor
  · exact Nat.mul_le_mul_left _ (by omega)
  · constructor
    · intro he
      have : 2 = min (n + 1) 4 := Nat.eq_of_mul_eq_mul_left hpos he
      omega
    · intro he; subst he; rfl

/-- **Finding**: the 1/4 floor of 2139.º n.º 1 binds (the spouse gets more than a child) iff `n ≥ 4`. -/
theorem floor_binds_iff (n : Nat) (hn : 1 ≤ n) : childNum n < spouseNum n ↔ 4 ≤ n := by
  unfold childNum spouseNum
  by_cases h : n ≤ 3
  · simp [h]; omega
  · simp [h]
    constructor
    · intro; omega
    · intro h4; omega

/-- The spouse never gets less than any child. -/
theorem spouse_ge_child (n : Nat) : childNum n ≤ spouseNum n := by
  unfold childNum spouseNum
  by_cases h : n ≤ 3
  · simp [h]
  · simp [h]; exact Nat.mul_le_mul_right _ (by omega)

/-- Competing reading of 2139.º n.º 1: children keep their per-capita `1/(n+1)` and the spouse gets
`max(1/(n+1), 1/4)`; numerator of the total over `4(n+1)`. -/
def perCapitaFloorTotal (n : Nat) : Nat := max (n + 1) 4 + n * 4

/-- **Finding**: that reading allocates the whole estate iff the floor does not bind (`n ≤ 3`); for
`n ≥ 4` it over-allocates. Hence the floor must reduce the children's shares. -/
theorem perCapitaFloor_overallocates_iff (n : Nat) :
    perCapitaFloorTotal n = 4 * (n + 1) ↔ n ≤ 3 := by
  unfold perCapitaFloorTotal; omega

theorem perCapitaFloor_over (n : Nat) (h : 4 ≤ n) : perCapitaFloorTotal n > 4 * (n + 1) := by
  unfold perCapitaFloorTotal; omega

/-- Per-stirpe share with spouse in reduced form: `1/(n+1)` for `n ≤ 3`, `3/(4n)` for `n ≥ 4`. -/
theorem child_share_closed (n : Nat) (hn : 4 ≤ n) : childNum n * (4 * n) = 3 * denDesc n := by
  unfold childNum denDesc; simp [show ¬ n ≤ 3 by omega]; grind

/-- **Finding**: each stirpe's share (with a spouse) strictly decreases with every additional stirpe,
including across the floor transition `3 → 4`. Cross-multiplied: `c(n+1)/d(n+1) < c(n)/d(n)`. -/
theorem child_share_strict_anti (n : Nat) (hn : 1 ≤ n) :
    childNum (n + 1) * denDesc n < childNum n * denDesc (n + 1) := by
  unfold childNum denDesc
  by_cases h : n + 1 ≤ 3
  · have h' : n ≤ 3 := by omega
    rcases small_cases hn h' with rfl | rfl | rfl <;> simp_all
  · by_cases h3 : n = 3
    · subst h3; decide
    · have h4 : ¬ n ≤ 3 := by omega
      simp [h, h4]
      have e1 : 3 * (n + 1 + 1) * (4 * n * (n + 1)) = (12 * ((n + 1) * (n + 2))) * n := by grind
      have e2 : 3 * (n + 1) * (4 * (n + 1) * (n + 1 + 1)) = (12 * ((n + 1) * (n + 2))) * (n + 1) := by
        grind
      rw [e1, e2]
      exact mul_lt_mul_left' (Nat.mul_pos (by omega) (Nat.mul_pos (by omega) (by omega))) (by omega)

/-- Equality of fractions `p.1/p.2 = q.1/q.2` (cross-multiplied). -/
def fracEq (p q : Nat × Nat) : Prop := p.1 * q.2 = q.1 * p.2

instance (p q : Nat × Nat) : Decidable (fracEq p q) := inferInstanceAs (Decidable (_ = _))

private theorem spouseNum_pos (n : Nat) (hn : 1 ≤ n) : 0 < spouseNum n := by
  unfold spouseNum; split
  · omega
  · exact Nat.mul_pos (by omega) (by omega)

/-- **Finding**: with `n ≥ 1` stirpes containing `H ≥ n` heads in total, the heads reading of 2139.º
(spouse share `spouseNum H / denDesc H`) gives the spouse the same share as the stirpes reading
required by 2044.º n.º 1 (`spouseNum n / denDesc n`) iff `H = n` or `n ≥ 3`. (`H = n` ⇔ no stirpe has
several members, since every stirpe has at least one head.) -/
theorem heads_reading_spouse_agrees_iff (n H : Nat) (hn : 1 ≤ n) (hnH : n ≤ H) :
    fracEq (spouseNum n, denDesc n) (spouseNum H, denDesc H) ↔ (H = n ∨ 3 ≤ n) := by
  unfold fracEq; simp only
  have hn' := spouse_share_closed n hn
  have hH := spouse_share_closed H (by omega)
  have p := Nat.mul_pos (spouseNum_pos n hn) (spouseNum_pos H (by omega))
  rw [← hn', ← hH]
  have e1 : spouseNum n * (spouseNum H * min (H + 1) 4)
      = (spouseNum n * spouseNum H) * min (H + 1) 4 := by rw [Nat.mul_assoc]
  have e2 : spouseNum H * (spouseNum n * min (n + 1) 4)
      = (spouseNum n * spouseNum H) * min (n + 1) 4 := by
    rw [← Nat.mul_assoc, Nat.mul_comm (spouseNum H) (spouseNum n)]
  rw [e1, e2]
  constructor
  · intro h; have := Nat.eq_of_mul_eq_mul_left p h; omega
  · intro h; have : min (H + 1) 4 = min (n + 1) 4 := by omega
    rw [this]

/-! ### Acrescer (2137.º n.º 2, 2143.º) -/

/-- Reading P ("proportional accrual"): the repudiated share of one child is added to the other
heirs in proportion to their shares. Spouse's resulting share as a fraction `(num, den)`. -/
def propSpouse (n : Nat) : Nat × Nat := (spouseNum n, denDesc n - childNum n)
/-- Reading R ("recompute"): the repudiating child is treated as never called (2032.º n.º 2). -/
def recSpouse (n : Nat) : Nat × Nat := (spouseNum (n - 1), denDesc (n - 1))

/-- **Finding**: for `n ≥ 2` stirpes before one repudiates, the two readings of acrescer give the
spouse the same share iff `n ≤ 3`. -/
theorem acrescer_readings_agree_iff (n : Nat) (hn : 2 ≤ n) :
    fracEq (propSpouse n) (recSpouse n) ↔ n ≤ 3 := by
  unfold fracEq propSpouse recSpouse
  by_cases h : n ≤ 3
  · have : n = 2 ∨ n = 3 := by omega
    rcases this with rfl | rfl <;> decide
  · simp only [h, iff_false]
    by_cases h4 : n = 4
    · subst h4; decide
    · -- n ≥ 5: spouse 1/4 under recompute, and n/(4n-3) under proportional accrual
      have hn5 : 5 ≤ n := by omega
      unfold spouseNum childNum denDesc
      have h1 : ¬ n ≤ 3 := h
      have h2 : ¬ n - 1 ≤ 3 := by omega
      simp only [h1, h2, if_false]
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 5 := ⟨n - 5, by omega⟩
      have hm : m + 5 - 1 = m + 4 := by omega
      rw [hm]
      have e1 : 4 * (m + 5) * (m + 5 + 1) - 3 * (m + 5 + 1) = (4 * m + 17) * (m + 6) := by
        have : 4 * (m + 5) * (m + 5 + 1) = (4 * m + 17) * (m + 6) + 3 * (m + 6) := by grind
        omega
      rw [e1]
      intro heq
      have l : (m + 5) * (m + 5 + 1) * (4 * (m + 4) * (m + 4 + 1))
          = ((m + 4) * (m + 5) * (m + 6)) * (4 * m + 20) := by grind
      have r : (m + 4) * (m + 4 + 1) * ((4 * m + 17) * (m + 6))
          = ((m + 4) * (m + 5) * (m + 6)) * (4 * m + 17) := by grind
      rw [l, r] at heq
      have hp : 0 < (m + 4) * (m + 5) * (m + 6) :=
        Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)
      have := Nat.eq_of_mul_eq_mul_left hp heq
      omega

/-- **Finding**: with 4 children of which one repudiates, proportional accrual leaves the spouse
`4/13` and each remaining child `3/13` — unequal, although with 3 children 2139.º n.º 1 requires equal
per-capita shares (`1/4` each). -/
theorem acrescer_proportional_unequal :
    propSpouse 4 = (20, 65) ∧ childNum 4 = 15 ∧ fracEq (20, 65) (4, 13) ∧ fracEq (15, 65) (3, 13) ∧
    spouseNum 3 = childNum 3 := by decide

/-- Accrual under 2143.º, spouse's share: `k` ascendants concur with the spouse (2142.º n.º 1: spouse
`2k/3k`, each ascendant `1/3k`) and `r ≤ k` of them repudiate. The `r` repudiated shares accrue to
the remaining ascendants; only if none remains (`r = k`) do they accrue to the spouse. -/
def accrualSpouse (k r : Nat) : Nat × Nat := (2 * k + (if k - r = 0 then r else 0), 3 * k)
/-- Accrual under 2143.º, each remaining ascendant: own `1/3k` plus `r/3k` split among `k − r`, i.e.
`((k − r) + r) / (3k(k − r))`. -/
def accrualAsc (k r : Nat) : Nat × Nat := ((k - r) + r, 3 * k * (k - r))

/-- **Finding** (2143.º vs 2142.º/2144.º): accrual under 2143.º gives the spouse and every remaining
ascendant exactly what recomputing the distribution without the repudiating ascendants gives
(2142.º with `k − r` ascendants, or 2144.º when none remains). -/
theorem ascendant_repudiation_coherent (f : Family) (hs : f.spouse = true) (h0 : f.stirpes = 0)
    (_ha : 1 ≤ f.asc) (r : Nat) (hr : r ≤ f.asc) :
    let g : Family := { f with asc := f.asc - r }
    fracEq (accrualSpouse f.asc r) ((alloc g).spouse, (alloc g).den) ∧
    (r < f.asc → fracEq (accrualAsc f.asc r) ((alloc g).asc, (alloc g).den)) := by
  intro g
  unfold fracEq accrualSpouse accrualAsc alloc
  by_cases hrk : r < f.asc
  · have hg : f.asc - r > 0 := by omega
    have hne : f.asc - r ≠ 0 := by omega
    simp only [g, h0, hs, hg, hne, Nat.lt_irrefl, if_false, if_true, gt_iff_lt]
    simp
    have hk : f.asc - r + r = f.asc := by omega
    refine ⟨by grind, fun _ => ?_⟩
    rw [hk, Nat.mul_left_comm, ← Nat.mul_assoc]
  · have he : f.asc - r = 0 := by omega
    have hrr : r = f.asc := by omega
    simp only [g, h0, he, hs, if_true]
    simp [hrr]
    omega

/-! ## 2. Legítima (2156.º–2161.º) -/

/-- The legítima in sixths of the estate.
Sources (DL 47344/1966 [anexo]): art. 2158 (vigor 1978-04-01) "de metade da herança";
art. 2159 n.ºs 1–2 (vigor 1978-04-01) "dois terços … de metade ou dois terços da herança, conforme exista
um só filho ou existam dois ou mais"; art. 2160 (vigor 1978-04-01) "têm direito à legítima que caberia ao
seu ascendente"; art. 2161 n.ºs 1–2 (vigor 1978-04-01) "dois terços … metade ou de um terço da herança,
conforme forem chamados os pais ou os ascendentes do segundo grau e seguintes"; art. 2157 (vigor
1978-04-01): only spouse, descendants and ascendants are legitimários. -/
def legit6 (f : Family) : Nat :=
  if f.stirpes > 0 then (if f.spouse then 4 else if f.stirpes = 1 then 3 else 4)
  else if f.asc > 0 then (if f.spouse then 4 else if f.ascDeg ≤ 1 then 3 else 2)
  else if f.spouse then 3 else 0

/-- Quota disponível, in sixths. -/
def disp6 (f : Family) : Nat := 6 - legit6 f

theorem legit_le_whole (f : Family) : legit6 f ≤ 6 := by
  unfold legit6; repeat' split
  all_goals omega

/-- **Finding**: the testator can always dispose freely of at least one third of the estate. -/
theorem disposable_ge_third (f : Family) : 2 ≤ disp6 f ∧ legit6 f + disp6 f = 6 := by
  unfold disp6; have := legit_le_whole f
  refine ⟨?_, by omega⟩
  unfold legit6; repeat' split
  all_goals omega

/-- "g has at least the legitimary heirs of f" (siblings etc. are irrelevant for the legítima). -/
def MoreHeirs (f g : Family) : Prop :=
  (f.spouse = true → g.spouse = true) ∧ f.stirpes ≤ g.stirpes ∧
  (0 < f.asc → 0 < g.stirpes ∨ (0 < g.asc ∧ g.ascDeg ≤ f.ascDeg))

/-- **Finding**: the legítima is monotone: more legitimary heirs never lower it. "More heirs" here:
the spouse is kept, the number of stirpes does not drop, and if `f` has ascendants then `g` has
descendants or ascendants of a degree at least as near (their number is irrelevant). -/
theorem legit_mono (f g : Family) (h : MoreHeirs f g) : legit6 f ≤ legit6 g := by
  obtain ⟨hs, hc, hd⟩ := h
  unfold legit6
  cases hf : f.spouse <;> cases hg : g.spouse <;> simp only [hf, hg] at hs ⊢ <;>
    (try simp at hs) <;>
    (by_cases a1 : 0 < f.stirpes <;> by_cases a2 : 0 < g.stirpes <;>
      by_cases b1 : 0 < f.asc <;> by_cases b2 : 0 < g.asc <;>
      simp only [a1, a2, b1, b2, if_true, if_false, Bool.false_eq_true] <;>
      (repeat' split) <;> omega)

/-- Individual legítima of each stirpe, as a fraction `(num, den)` of the estate (2157.º: split per
the rules of the sucessão legítima). -/
def childLegit (f : Family) : Nat × Nat := (legit6 f * (alloc f).child, 6 * (alloc f).den)
/-- Individual legítima of the spouse. -/
def spouseLegit (f : Family) : Nat × Nat := (legit6 f * (alloc f).spouse, 6 * (alloc f).den)

def fracLt (p q : Nat × Nat) : Prop := p.1 * q.2 < q.1 * p.2

/-- **Finding**: for every number of stirpes, each stirpe's individual legítima is strictly smaller
when a spouse survives. -/
theorem child_legit_less_with_spouse (f : Family) (hn : 1 ≤ f.stirpes) (hs : f.spouse = true) :
    fracLt (childLegit f) (childLegit { f with spouse := false }) := by
  unfold fracLt childLegit legit6 alloc
  simp [hs, show f.stirpes > 0 by omega]
  unfold childNum denDesc
  by_cases h : f.stirpes ≤ 3
  · rcases small_cases hn h with h1 | h1 | h1 <;> simp [h1]
  · have hne : f.stirpes ≠ 1 := by omega
    simp [h, hne]
    have hp : 0 < f.stirpes * (f.stirpes + 1) := Nat.mul_pos (by omega) (by omega)
    have e1 : 4 * (3 * (f.stirpes + 1)) * (6 * f.stirpes) = 72 * (f.stirpes * (f.stirpes + 1)) := by
      grind
    have e2 : 4 * (6 * (4 * f.stirpes * (f.stirpes + 1))) = 96 * (f.stirpes * (f.stirpes + 1)) := by
      grind
    rw [e1, e2]; exact Nat.mul_lt_mul_of_pos_right (by omega) hp

/-- **Finding**: the spouse's individual legítima is always at least 1/6 of the estate. -/
theorem spouse_legit_ge_sixth (f : Family) (hs : f.spouse = true) :
    6 * (alloc f).den ≤ 6 * (legit6 f * (alloc f).spouse) := by
  have hq := spouse_ge_quarter f hs
  apply Nat.mul_le_mul_left
  unfold legit6
  by_cases h1 : f.stirpes > 0
  · simp [h1, hs]; omega
  · by_cases h2 : f.asc > 0
    · simp [h1, h2, hs]; omega
    · simp [h1, h2, hs]; unfold alloc at hq ⊢; simp [h1, h2, hs] at hq ⊢

/-- Reading "heads" of 2159.º n.º 2: the same `legit6` rule applied with every grandchild counted as
a head instead of by stirpes, sixths. -/
def legitHeads6 (f : Family) (heads : Nat) : Nat := legit6 { f with stirpes := heads }

/-- **Finding**: a single stirpe of `≥ 2` grandchildren (no spouse) would get 2/3 under the heads
reading, more than the 1/2 (`legit6` of the single child) its parent would have had, contradicting
2160.º ("têm direito à legítima que caberia ao seu ascendente"). -/
theorem heads_reading_2159_conflicts_2160 (f : Family) (hs : f.spouse = false) (h1 : f.stirpes = 1)
    (heads : Nat) (hh : 2 ≤ heads) : legit6 f = 3 ∧ legitHeads6 f heads = 4 := by
  unfold legitHeads6 legit6; simp [hs, h1, show 0 < heads by omega, show heads ≠ 1 by omega]

/-! ### Renúncia do cônjuge (1700.º n.º 1 c), 2168.º n.º 2) -/

/-- Source: DL 47344/1966 [anexo] art. 2168 n.º 2 (vigor 2018-09-01) "Não são inoficiosas as
liberalidades a favor do cônjuge sobrevivo que tenha renunciado à herança nos termos da alínea c) do
n.º 1 do artigo 1700.º, até à parte da herança correspondente à legítima do cônjuge caso a renúncia
não existisse." `H` = that hypothetical legítima (fraction). `Lr` = the legítima of the remaining
heirs given the renúncia (in sixths). -/
def hypSpouseLegit (f : Family) : Nat × Nat := spouseLegit f
def legitAfterRenuncia (f : Family) : Nat := legit6 { f with spouse := false }

/-- **Finding**: `H + L_r < 1` for every family with a spouse: the protected liberalities and the other
heirs' legítima always fit within the estate (priority reading: the protection only decides *which*
liberalities are reduced). -/
theorem renuncia_fits (f : Family) (hs : f.spouse = true) :
    (hypSpouseLegit f).1 * 6 + legitAfterRenuncia f * (hypSpouseLegit f).2 <
      6 * (hypSpouseLegit f).2 := by
  unfold hypSpouseLegit spouseLegit legitAfterRenuncia legit6 alloc
  by_cases h1 : f.stirpes > 0
  · simp [h1, hs]
    have hc := spouse_share_closed f.stirpes h1
    have hd : 0 < denDesc f.stirpes := by unfold denDesc; exact Nat.mul_pos (by omega) (by omega)
    by_cases hn1 : f.stirpes = 1
    · simp [hn1]; decide
    · simp [hn1]
      -- spouse share ≤ 1/3 when n ≥ 2
      have : 3 * spouseNum f.stirpes ≤ denDesc f.stirpes := by
        rw [← hc]; rw [Nat.mul_comm]; exact Nat.mul_le_mul_left _ (by omega)
      omega
  · by_cases h2 : f.asc > 0
    · simp [h1, h2, hs]
      by_cases hd : f.ascDeg ≤ 1 <;> simp [hd] <;> omega
    · simp [h1, h2, hs]

/-- **Finding**: under the *additive* reading (the protected amount `H` comes on top of the whole
quota disponível of the renounced succession), with spouse + grandparents the liberalities could
reach `4/9 + 2/3 = 10/9` of the estate — impossible; the additive reading is incoherent. -/
theorem additive_reading_impossible (f : Family) (hs : f.spouse = true) (h0 : f.stirpes = 0)
    (ha : 0 < f.asc) (hd : 2 ≤ f.ascDeg) :
    (hypSpouseLegit f).1 * 6 + (6 - legitAfterRenuncia f) * (hypSpouseLegit f).2 >
      6 * (hypSpouseLegit f).2 := by
  unfold hypSpouseLegit spouseLegit legitAfterRenuncia legit6 alloc
  simp [h0, hs, ha, show ¬ f.ascDeg ≤ 1 by omega]; omega

/-- **Finding**: under the additive reading descendants would be guaranteed only `L_r − H`. For one child
that is 1/6, strictly less than the child's 1/3 legítima without renúncia; for `n ≥ 2` stirpes it equals
the descendants' collective legítima without renúncia (`(2/3)(1 − s)`). Units: `6·den`. -/
theorem additive_reading_descendants (f : Family) (hs : f.spouse = true) (hn : 1 ≤ f.stirpes) :
    let D := (alloc f).den
    let guaranteed := legitAfterRenuncia f * D - legit6 f * (alloc f).spouse
    let without := legit6 f * (D - (alloc f).spouse)
    (f.stirpes = 1 → guaranteed < without) ∧ (2 ≤ f.stirpes → guaranteed = without) := by
  intro D guaranteed without
  have hc := spouse_share_closed f.stirpes hn
  have hsd : spouseNum f.stirpes ≤ denDesc f.stirpes := by
    rw [← hc]; exact Nat.le_mul_of_pos_right _ (by omega)
  refine ⟨?_, ?_⟩
  · intro h1
    simp only [guaranteed, without, D, legitAfterRenuncia, legit6, alloc]
    simp [hs, h1]; decide
  · intro h2
    simp only [guaranteed, without, D, legitAfterRenuncia, legit6, alloc]
    simp [hs, show f.stirpes > 0 by omega, show f.stirpes ≠ 1 by omega]
    rw [Nat.mul_sub]

/-! ## 3. Redução por inoficiosidade (2162.º, 2168.º–2174.º) -/

/-- Generic priority ("waterfall") allocation: take `r` from the items in order, each fully before the
next. Used for 2171.º/2173.º (reduction order), 2009.º n.º 3 (alimentos), 2016.º-A n.º 2. -/
def waterfall : Nat → List Nat → List Nat
  | _, [] => []
  | r, x :: xs => min r x :: waterfall (r - min r x) xs

theorem waterfall_sum (r : Nat) (xs : List Nat) : (waterfall r xs).sum = min r xs.sum := by
  induction xs generalizing r with
  | nil => simp [waterfall]
  | cons x xs ih => simp [waterfall, ih]; omega

theorem waterfall_length (r : Nat) (xs : List Nat) : (waterfall r xs).length = xs.length := by
  induction xs generalizing r with
  | nil => simp [waterfall]
  | cons x xs ih => simp [waterfall, ih]

/-- No item is cut beyond its value (each obligor pays at most its means). -/
theorem waterfall_le (r : Nat) (xs : List Nat) : ∀ p ∈ (waterfall r xs).zip xs, p.1 ≤ p.2 := by
  induction xs generalizing r with
  | nil => simp [waterfall]
  | cons x xs ih =>
    intro p hp
    simp only [waterfall, List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact Nat.min_le_right _ _
    · exact ih _ p hp

theorem sum_rev (l : List Nat) : l.reverse.sum = l.sum := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [ih]; omega

/-- Priority: a later item is touched only if the earlier one is fully exhausted. -/
theorem waterfall_priority (r x : Nat) (xs : List Nat) (h : 0 < (waterfall (r - min r x) xs).sum) :
    min r x = x := by
  rw [waterfall_sum] at h; omega

/-- The testamentary and inter vivos liberalities of the deceased. -/
structure Estate where
  /-- bens existentes, net of debts (2162.º n.º 1) -/
  relictum : Nat
  /-- disposições testamentárias a título de herança -/
  heranca : Nat
  legados : Nat
  /-- inter vivos liberalities in chronological order (oldest first) -/
  doacoes : List Nat
  deriving Repr

/-- Testamentary dispositions cannot exceed the existing assets. -/
def Estate.wf (e : Estate) : Prop := e.heranca + e.legados ≤ e.relictum

/-- Source: DL 47344/1966 [anexo] art. 2162 n.º 1 (vigor 1900-01-01) "deve atender-se ao valor dos bens
existentes no património do autor da sucessão à data da sua morte, ao valor dos bens doados, às despesas
sujeitas a colação e às dívidas da herança." -/
def valor (e : Estate) : Nat := e.relictum + e.doacoes.sum

/-- What remains for the legitimários before any reduction. -/
def livre (e : Estate) : Nat := e.relictum - e.heranca - e.legados

structure Cuts where
  heranca : Nat
  legados : Nat
  doacoes : List Nat
  deriving Repr

def Cuts.total (c : Cuts) : Nat := c.heranca + c.legados + c.doacoes.sum

/-- Reduction to fill a legítima `L`.
Sources (DL 47344/1966 [anexo], vigor 1900-01-01): art. 2169 "redutíveis … em tanto quanto for
necessário para que a legítima seja preenchida"; art. 2171 "A redução abrange em primeiro lugar as
disposições testamentárias a título de herança, em segundo lugar os legados, e por último as
liberalidades que hajam sido feitas em vida"; art. 2173 n.º 1 "começar-se-á pela última, no todo ou em
parte; se isso não bastar, passar-se-á à imediata". -/
def reduce (L : Nat) (e : Estate) : Cuts :=
  let n := L - livre e
  let cH := min n e.heranca
  let cL := min (n - cH) e.legados
  { heranca := cH, legados := cL, doacoes := (waterfall (n - cH - cL) e.doacoes.reverse).reverse }

/-- Source: art. 2168 n.º 1 (vigor 2018-09-01) "Dizem-se inoficiosas as liberalidades … que ofendam a
legítima". -/
def inoficioso (L : Nat) (e : Estate) : Prop := livre e < L

theorem reduce_total (L : Nat) (e : Estate) :
    (reduce L e).total = min (L - livre e) (e.heranca + e.legados + e.doacoes.sum) := by
  simp only [reduce, Cuts.total, sum_rev, waterfall_sum]
  omega

/-- **Finding**: reduction is exactly what is necessary (2169.º): if `L ≤ valor`, the total cut equals
the shortfall. -/
theorem reduce_exact (L : Nat) (e : Estate) (hw : e.wf) (hL : L ≤ valor e) :
    (reduce L e).total = L - livre e := by
  rw [reduce_total]; unfold valor at hL; unfold livre; unfold Estate.wf at hw; omega

/-- **Finding**: after reduction the legitimários hold at least the legítima. -/
theorem reduce_restores (L : Nat) (e : Estate) (hw : e.wf) (hL : L ≤ valor e) :
    L ≤ livre e + (reduce L e).total := by
  rw [reduce_exact L e hw hL]; omega

theorem reduce_none (L : Nat) (e : Estate) (h : ¬ inoficioso L e) : (reduce L e).total = 0 := by
  unfold inoficioso at h; rw [reduce_total]; omega

/-- Order of 2171.º: legados are reduced only after the heranças are exhausted. -/
theorem reduce_order_legados (L : Nat) (e : Estate) (h : 0 < (reduce L e).legados) :
    (reduce L e).heranca = e.heranca := by
  simp only [reduce] at *; omega

/-- Order of 2171.º: donations are reduced only after all testamentary dispositions are exhausted. -/
theorem reduce_order_doacoes (L : Nat) (e : Estate) (h : 0 < (reduce L e).doacoes.sum) :
    (reduce L e).heranca = e.heranca ∧ (reduce L e).legados = e.legados := by
  simp only [reduce, sum_rev, waterfall_sum] at *; omega

/-- 2173.º n.º 1: with the latest donation `d` appended, an earlier donation is cut only if `d` is
entirely reduced. -/
theorem latest_donation_first (m d : Nat) (ds : List Nat)
    (h : 0 < (waterfall (m - min m d) ds.reverse).sum) :
    (waterfall m (ds ++ [d]).reverse).head? = some d := by
  simp [List.reverse_append, waterfall, waterfall_priority m d _ h]

/-- **Finding**: combining legítima and reduction: for every family and every well-formed estate, the
reduction of 2169.º–2173.º restores the legítima of 2156.º–2161.º (units: sixths of a cent). -/
theorem legitima_always_restorable (f : Family) (e : Estate) (hw : e.wf) :
    let e6 : Estate := { relictum := 6 * e.relictum, heranca := 6 * e.heranca,
                         legados := 6 * e.legados, doacoes := e.doacoes.map (6 * ·) }
    legit6 f * valor e ≤ livre e6 + (reduce (legit6 f * valor e) e6).total := by
  intro e6
  have hw6 : e6.wf := by simp only [Estate.wf, e6] at *; omega
  have hsum : (e.doacoes.map (6 * ·)).sum = 6 * e.doacoes.sum := by
    induction e.doacoes with
    | nil => simp
    | cons x xs ih => simp [List.sum_cons, Nat.mul_add] at *; omega
  have hv : legit6 f * valor e ≤ valor e6 := by
    simp only [valor, e6, hsum]
    have := legit_le_whole f
    rw [← Nat.mul_add]; exact Nat.mul_le_mul_right _ this
  exact reduce_restores _ _ hw6 hv

/-- Proportional reduction (2172.º n.º 1) of a cut `c` among dispositions `ds`, in units of
`1/ds.sum`: disposition `d` loses `c·d`. -/
def propCuts (c : Nat) (ds : List Nat) : List Nat := ds.map (c * ·)

theorem propCuts_sum (c : Nat) (ds : List Nat) : (propCuts c ds).sum = c * ds.sum := by
  induction ds with
  | nil => simp [propCuts]
  | cons x xs ih => simp [propCuts, List.sum_cons, Nat.mul_add] at *; omega

/-- A proportional cut never exceeds any single disposition. -/
theorem propCut_le (c : Nat) (ds : List Nat) (hc : c ≤ ds.sum) (d : Nat) (_ : d ∈ ds) :
    c * d ≤ d * ds.sum := by
  rw [Nat.mul_comm]; exact Nat.mul_le_mul_left _ hc

/-- 2172.º n.º 2–3: preferred (and remuneratory) dispositions are reduced only if the others are not
enough: a two-tier waterfall. -/
theorem preferential_order (c np p : Nat) (h : 0 < (waterfall c [np, p]).getD 1 0) :
    (waterfall c [np, p]).getD 0 0 = np := by
  simp [waterfall] at *; omega

/-- Source: art. 2174 n.º 2 (vigor 1900-01-01) "Sendo os bens indivisíveis, se a importância da
redução exceder metade do valor dos bens, estes pertencem integralmente ao herdeiro legitimário, e o
legatário ou donatário haverá o resto em dinheiro; no caso contrário, os bens pertencem integralmente ao
legatário ou donatário, tendo este de pagar em dinheiro ao herdeiro legitimário a importância da
redução." Returns `(heir keeps asset?, value received by the heir)`. -/
def indivisible (value red : Nat) : Bool × Nat :=
  if 2 * red > value then (true, value - (value - red)) else (false, red)

/-- **Finding**: value neutrality — the heir receives exactly the reduction amount either way. -/
theorem indivisible_value_neutral (value red : Nat) (h : red ≤ value) :
    (indivisible value red).2 = red := by
  unfold indivisible; split <;> simp; omega

/-- **Finding**: the asset goes to the party with the strictly larger stake; a tie goes to the
legatee/donee. -/
theorem indivisible_keeper (value red : Nat) (h : red ≤ value) :
    (indivisible value red).1 = true ↔ value - red < red := by
  unfold indivisible; split <;> simp <;> omega

/-! ## 4. Impedimentos matrimoniais (1580.º–1581.º, 1601.º, 1602.º, 1604.º) -/

/-- A kinship link: generations from A up to the common ancestor, and from it down to B. -/
structure Kin where
  up : Nat
  down : Nat
  deriving Repr, DecidableEq

/-- Source: art. 1580 n.º 1 (vigor 1900-01-01) "A linha diz-se recta, quando um dos parentes descende do
outro; diz-se colateral, quando nenhum dos parentes descende do outro". -/
def Kin.recta (k : Kin) : Prop := k.up = 0 ∨ k.down = 0
/-- Source: art. 1581 n.ºs 1–2 (vigor 1900-01-01) "Na linha colateral os graus contam-se pela mesma
forma, subindo por um dos ramos e descendo pelo outro, mas sem contar o progenitor comum." -/
def Kin.grau (k : Kin) : Nat := k.up + k.down

inductive Imp | nenhum | impediente | dirimenteRelativo
  deriving DecidableEq, Repr

/-- Source: art. 1602 a), c) (vigor 1900-01-01) "O parentesco na linha recta; … O parentesco no
segundo grau da linha colateral"; art. 1604 c) (vigor 2025-04-02) "O parentesco no terceiro grau da
linha colateral". -/
def kinImp (k : Kin) : Imp :=
  if k.up + k.down = 0 then .nenhum
  else if k.up = 0 ∨ k.down = 0 then .dirimenteRelativo
  else if k.up + k.down = 2 then .dirimenteRelativo
  else if k.up + k.down = 3 then .impediente
  else .nenhum

theorem collateral_grau_ge_two (k : Kin) (h : ¬ k.recta) : 2 ≤ k.grau := by
  unfold Kin.recta at h; unfold Kin.grau; omega

/-- **Finding**: the 1602.º c) collateral impediment covers exactly siblings. -/
theorem collateral2_iff_siblings (k : Kin) : (¬ k.recta ∧ k.grau = 2) ↔ (k.up = 1 ∧ k.down = 1) := by
  unfold Kin.recta Kin.grau; omega

/-- **Finding**: the 1604.º c) impediment covers exactly uncle/aunt – nephew/niece. -/
theorem collateral3_iff_uncle (k : Kin) :
    (¬ k.recta ∧ k.grau = 3) ↔ ((k.up = 1 ∧ k.down = 2) ∨ (k.up = 2 ∧ k.down = 1)) := by
  unfold Kin.recta Kin.grau; omega

theorem kinImp_symm (a b : Nat) : kinImp ⟨a, b⟩ = kinImp ⟨b, a⟩ := by
  unfold kinImp; simp only
  by_cases h0 : a + b = 0
  · simp [h0, show b + a = 0 by omega]
  · simp [Nat.add_comm b a, or_comm]

/-- Every collateral of degree ≥ 4 — in particular every 4th-degree collateral sucessível of 2147.º —
can marry the deceased's relative freely; every collateral of degree ≤ 3 is impeded. -/
theorem collateral_marriage_iff (k : Kin) (h : ¬ k.recta) :
    kinImp k = .nenhum ↔ 4 ≤ k.grau := by
  unfold Kin.recta at h; unfold kinImp Kin.grau
  have hu : k.up ≠ 0 := by omega
  have hd : k.down ≠ 0 := by omega
  have h0 : k.up + k.down ≠ 0 := by omega
  by_cases h2 : k.up + k.down = 2
  · simp [h2, hu, hd]
  · by_cases h3 : k.up + k.down = 3
    · simp [h3, hu, hd]
    · simp [h2, h3, hu, hd]; omega

/-- Absolute impediments of a nubente.
Source: art. 1601 (vigor 2025-04-02) "a) A idade inferior a 18 anos; b) A demência notória … c) O
casamento anterior não dissolvido". -/
def absImp (age : Nat) (dementia priorMarriage : Bool) : Bool :=
  decide (age < 18) || dementia || priorMarriage

/-- Source: art. 122 (vigor 1978-04-01) "É menor quem não tiver ainda completado dezoito anos". -/
def menor (age : Nat) : Prop := age < 18

/-- With 1612.º (parental authorization 16–17) revoked on 2025-04-02, capacity to marry implies
majority: no age below 18 escapes 1601.º a). -/
theorem marriage_requires_majority (age : Nat) (d p : Bool) (h : absImp age d p = false) :
    ¬ menor age := by
  unfold absImp at h; unfold menor; simp at h; omega

/-! ## 5. Adoção (1979.º, 1980.º) -/

/-- Source: art. 1979 n.ºs 3–5 (vigor 2023-08-18) "Só pode adotar quem não tiver mais de 60 anos à data
em que a criança lhe tenha sido confiada …, sendo que a partir dos 50 anos a diferença de idades entre o
adotante e o adotando não pode ser superior a 50 anos. … Pode, no entanto, a diferença de idades ser
superior a 50 anos quando, a título excecional, motivos ponderosos … O disposto no n.º 3 não se aplica
quando o adoptando for filho do cônjuge do adoptante." `from50` selects the reading of "a partir dos 50
anos": `true` = age ≥ 50, `false` = age > 50.
Modelling choice: `A`, `c` are ages in **completed years** and the age difference is `A − c` on completed
years. So "> 50" here means "completed 51", and an adopter aged 50y6m counts as `A = 50`. The
consequences of this granularity are checked against a month-precision model in `ageLimitOKm`. -/
def ageLimitOK (from50 : Bool) (A c : Nat) (exceptional stepchild : Bool) : Prop :=
  stepchild = true ∨
    (A ≤ 60 ∧ ((if from50 then 50 ≤ A else 50 < A) → A ≤ c + 50 ∨ exceptional = true))

/-- Source: art. 1980 n.º 2 (vigor 2025-04-02) "O adotando deve ter menos de 18 anos". -/
def adoptable (c : Nat) : Prop := c < 18

/-- **Finding**: the inclusive and exclusive readings of "a partir dos 50 anos" are equivalent. -/
theorem fifty_reading_immaterial (A c : Nat) (ex st : Bool) :
    ageLimitOK true A c ex st ↔ ageLimitOK false A c ex st := by
  unfold ageLimitOK
  by_cases hA : A ≤ 60 <;> by_cases h50 : 50 < A <;> by_cases hc : A ≤ c + 50 <;>
    cases st <;> cases ex <;> simp [hA, hc, h50] <;> omega

/-- **Finding** (whole-year granularity): the 50-year difference rule actually excludes some adoptable
child iff the adopter's completed age is 51–60 (outside the stepchild and exceptional cases). At month
precision it already binds from 50 years and 1 month (`diff_rule_binds_iff_months`). -/
theorem diff_rule_binds_iff (A : Nat) :
    (∃ c, adoptable c ∧ A ≤ 60 ∧ ¬ ageLimitOK true A c false false) ↔ (51 ≤ A ∧ A ≤ 60) := by
  unfold adoptable ageLimitOK
  constructor
  · rintro ⟨c, hc, hA, h⟩; simp at h; omega
  · rintro ⟨h1, h2⟩; exact ⟨0, by omega, h2, by simp; omega⟩

/-- Month-precision version of `ageLimitOK`: `Am`, `cm` are ages in completed months; "não tiver mais de
60 anos" is kept as in `ageLimitOK` (completed years ≤ 60, i.e. `Am < 732`); "a partir dos 50 anos" is
`600 ≤ Am` (`from50 = true`) or `600 < Am` (strictly after the 50th birthday month); a difference "não
superior a 50 anos" is `Am − cm ≤ 600`. -/
def ageLimitOKm (from50 : Bool) (Am cm : Nat) (exceptional stepchild : Bool) : Prop :=
  stepchild = true ∨
    (Am < 732 ∧ ((if from50 then 600 ≤ Am else 600 < Am) → Am ≤ cm + 600 ∨ exceptional = true))

/-- The two readings of "a partir dos 50 anos" stay equivalent at month precision (when "> 50" is read
as "strictly after the 50th birthday"): at exactly 50 years the difference never exceeds 50. -/
theorem fifty_reading_immaterial_months (Am cm : Nat) (ex st : Bool) :
    ageLimitOKm true Am cm ex st ↔ ageLimitOKm false Am cm ex st := by
  unfold ageLimitOKm
  by_cases h : 600 < Am <;> cases st <;> cases ex <;> simp [h] <;> omega

/-- **Finding**: at month precision the difference rule excludes some adoptable child (`cm < 216`,
1980.º n.º 2) exactly for adopters aged from 50 years and 1 month up to the ceiling — the whole-year
statement `diff_rule_binds_iff` ("51–60") is an artefact of counting in completed years. -/
theorem diff_rule_binds_iff_months (Am : Nat) :
    (∃ cm, cm < 216 ∧ Am < 732 ∧ ¬ ageLimitOKm true Am cm false false) ↔ (601 ≤ Am ∧ Am < 732) := by
  unfold ageLimitOKm
  constructor
  · rintro ⟨cm, _, hA, h⟩; simp at h; omega
  · rintro ⟨h1, h2⟩; exact ⟨0, by omega, h2, by simp; omega⟩

/-- Joint adoption: art. 1979 n.ºs 1, 6 (vigor 2023-08-18) "duas pessoas casadas há mais de quatro anos
… se ambas tiverem mais de 25 anos. … Releva para efeito da contagem do prazo do n.º 1 o tempo de
vivência em união de facto imediatamente anterior". Modelling choice: durations and ages in whole
completed years, so "há mais de quatro anos" is `4 < yMarried + yUniao` (≥ 5 completed years), which
excludes couples married 4 years and some months. -/
def jointOK (A1 A2 yMarried yUniao c : Nat) : Prop :=
  4 < yMarried + yUniao ∧ 25 < A1 ∧ 25 < A2 ∧ adoptable c ∧
    ageLimitOK true A1 c false false ∧ ageLimitOK true A2 c false false

/-- **Finding**: in joint adoption the binding constraint is the older adopter: the youngest admissible
child is `max(A1, A2) − 50`, and nobody over 60 can be a joint adopter of a non-stepchild. -/
theorem joint_min_child_age (A1 A2 yM yU c : Nat) :
    jointOK A1 A2 yM yU c ↔
      (4 < yM + yU ∧ 25 < A1 ∧ 25 < A2 ∧ max A1 A2 ≤ 60 ∧ max A1 A2 ≤ c + 50 ∧ c < 18) := by
  unfold jointOK ageLimitOK adoptable; simp; omega

/-- The stepchild exemption (1979.º n.º 5) removes the 60-year ceiling: any adopter > 25 (n.º 2) may
adopt the spouse's minor child. -/
theorem stepchild_no_ceiling (A c : Nat) (ex : Bool) : ageLimitOK true A c ex true := by
  unfold ageLimitOK; simp

/-! ## 6. Regimes de bens (1717.º–1735.º, 1689.º, 1790.º) -/

inductive Regime | adquiridos | geral | separacao
  deriving DecidableEq, Repr

/-- Sources: art. 1717 (vigor 1900-01-01) "Na falta de convenção antenupcial … o casamento considera-se
celebrado sob o regime da comunhão de adquiridos"; art. 1720 n.º 1 (vigor 2007-09-29) "Consideram-se
sempre contraídos sob o regime da separação de bens: a) O casamento celebrado sem precedência do processo
preliminar de casamento; b) O casamento celebrado por quem tenha completado sessenta anos de idade." -/
def regime (conv : Option Regime) (age1 age2 : Nat) (semProcesso : Bool) : Regime :=
  if semProcesso = true ∨ 60 ≤ age1 ∨ 60 ≤ age2 then .separacao else conv.getD .adquiridos

/-- Source: art. 1700 n.º 3 (vigor 2018-09-01) "A estipulação referida na alínea c) do n.º 1 apenas é
admitida caso o regime de bens, convencional ou imperativo, seja o da separação." -/
def renunciaAdmitida (r : Regime) : Prop := r = .separacao

/-- **Finding**: anyone marrying at ≥ 60 may always renounce legitimary status, whatever convention. -/
theorem regime_60_separacao (conv : Option Regime) (a1 a2 : Nat) (sp : Bool) (h : 60 ≤ a1 ∨ 60 ≤ a2) :
    renunciaAdmitida (regime conv a1 a2 sp) := by
  unfold renunciaAdmitida regime; simp; omega

/-- **Finding**: the renúncia is admissible iff the marriage is under separação, which (for spouses both
under 60 with the processo preliminar) requires an express convention choosing it. -/
theorem renuncia_iff (conv : Option Regime) (a1 a2 : Nat) (h1 : a1 < 60) (h2 : a2 < 60) :
    renunciaAdmitida (regime conv a1 a2 false) ↔ conv = some .separacao := by
  unfold renunciaAdmitida regime
  simp [show ¬ 60 ≤ a1 by omega, show ¬ 60 ≤ a2 by omega]
  cases conv with
  | none => simp
  | some r => cases r <;> simp

/-- The patrimony at dissolution: `own*` = premarital + gratuitous (1722.º n.º 1 a)–b)); `acq*` = product
of work and onerous acquisitions during the marriage (1724.º), by spouse. -/
structure Patrimonio where
  ownA : Nat
  ownB : Nat
  acqA : Nat
  acqB : Nat
  deriving Repr

/-- Twice what spouse A takes in the partilha.
Sources: art. 1689 n.º 1 (vigor 1900-01-01) "recebem os seus bens próprios e a sua meação no
património comum"; art. 1730 n.º 1 (vigor 1900-01-01) "Os cônjuges participam por metade no activo e no
passivo da comunhão"; art. 1724 (vigor 1900-01-01); art. 1732 (vigor 1900-01-01) "o património comum é
constituído por todos os bens presentes e futuros"; art. 1735 (vigor 1900-01-01) "cada um deles conserva
o domínio e fruição de todos os seus bens". -/
def partA2 : Regime → Patrimonio → Nat
  | .adquiridos, p => 2 * p.ownA + (p.acqA + p.acqB)
  | .geral, p => p.ownA + p.ownB + p.acqA + p.acqB
  | .separacao, p => 2 * (p.ownA + p.acqA)

def partB2 : Regime → Patrimonio → Nat
  | .adquiridos, p => 2 * p.ownB + (p.acqA + p.acqB)
  | .geral, p => p.ownA + p.ownB + p.acqA + p.acqB
  | .separacao, p => 2 * (p.ownB + p.acqB)

/-- Conservation: in every regime the partilha hands out exactly the whole patrimony. -/
theorem partilha_conserves (r : Regime) (p : Patrimonio) :
    partA2 r p + partB2 r p = 2 * (p.ownA + p.ownB + p.acqA + p.acqB) := by
  cases r <;> simp [partA2, partB2] <;> omega

/-- **Finding** (art. 1790 (vigor 2008-11-30) "nenhum dos cônjuges pode na partilha receber mais do que
receberia se o casamento tivesse sido celebrado segundo o regime da comunhão de adquiridos"): any
partilha of the whole patrimony respecting the cap gives each spouse **exactly** the adquiridos amount. -/
theorem art1790_forces_adquiridos (p : Patrimonio) (xA xB : Nat)
    (hcons : xA + xB = 2 * (p.ownA + p.ownB + p.acqA + p.acqB))
    (hA : xA ≤ partA2 .adquiridos p) (hB : xB ≤ partB2 .adquiridos p) :
    xA = partA2 .adquiridos p ∧ xB = partB2 .adquiridos p := by
  have := partilha_conserves .adquiridos p; omega

/-- **Finding**: without 1790.º, divorce under comunhão geral would shift half the difference in
premarital/gratuitous assets from the richer spouse to the other. -/
theorem geral_divorce_shift (p : Patrimonio) :
    partA2 .geral p + 2 * p.ownA = partA2 .adquiridos p + (p.ownA + p.ownB) := by
  simp [partA2]; omega

/-- **Finding**: read on total holdings, 1790.º would cap a separação partilha; that cap is compatible
with 1735.º (each keeps all own goods) iff both spouses acquired the same amount during the marriage. -/
theorem art1790_literal_conflicts_1735 (p : Patrimonio) :
    (partA2 .separacao p ≤ partA2 .adquiridos p ∧ partB2 .separacao p ≤ partB2 .adquiridos p) ↔
      p.acqA = p.acqB := by
  simp [partA2, partB2]; omega

/-- Mixed acquisition (art. 1726 (vigor 1900-01-01) "revestem a natureza da mais valiosa das duas
prestações … Fica, porém, sempre salva a compensação devida"): A pays `x` own money and `y` common money
for an asset worth `v` at the partilha; `a` = A's other own goods, `C` = other common goods.
Modelling choice: the compensation of n.º 2 is the **nominal** amount contributed (`x` or `y`), not a
share of the asset's current value; under a value-indexed compensation the classification would be
neutral in every case, so the finding below depends on this choice.
Twice A's final partilha if the asset is classified as A's own (compensation `y` owed to the common). -/
def mixedOwn (a C _x y v : Nat) : Int := 2 * ((a : Int) + v - y) + ((C : Int) + y)
/-- … and if it is classified as common (compensation `x` owed to A). -/
def mixedCommon (a C x _y v : Nat) : Int := 2 * ((a : Int) + x) + ((C : Int) + v - x)

/-- **Finding**: the two classifications differ for A by exactly the appreciation `v − (x+y)` (in
half-units), so the tie case left open by 1726.º n.º 1 matters iff the asset changed value. -/
theorem mixed_neutral_iff (a C x y v : Nat) :
    mixedOwn a C x y v - mixedCommon a C x y v = (v : Int) - (x + y) ∧
    (mixedOwn a C x y v = mixedCommon a C x y v ↔ v = x + y) := by
  unfold mixedOwn mixedCommon; omega

/-! ## 7. Alimentos (2004.º, 2009.º, 2016.º-A, 1905.º) -/

/-- Source: art. 2009 n.ºs 1, 3 (vigor 1978-04-01) "Estão vinculados à prestação de alimentos, pela
ordem indicada: a) O cônjuge ou o ex-cônjuge; b) Os descendentes; c) Os ascendentes; d) Os irmãos; e)
Os tios …; f) O padrasto e a madrasta … Se algum dos vinculados não puder prestar os alimentos ou não
puder saldar integralmente a sua responsabilidade, o encargo recai sobre os onerados subsequentes.";
art. 2004 n.º 1 (vigor 1900-01-01) "proporcionados aos meios daquele que houver de prestá-los e à
necessidade". `caps` = means of the obligors in the legal order. -/
def alimentos (need : Nat) (caps : List Nat) : List Nat := waterfall need caps

theorem alimentos_covered (need : Nat) (caps : List Nat) :
    (alimentos need caps).sum = min need caps.sum := waterfall_sum _ _

theorem alimentos_within_means (need : Nat) (caps : List Nat) :
    ∀ p ∈ (alimentos need caps).zip caps, p.1 ≤ p.2 := waterfall_le _ _

theorem alimentos_subsidiary (need c : Nat) (caps : List Nat)
    (h : 0 < (alimentos (need - min need c) caps).sum) : min need c = c :=
  waterfall_priority _ _ _ h

/-- Source: art. 2016-A n.º 2 (vigor 1900-01-01) "O tribunal deve dar prevalência a qualquer obrigação
de alimentos relativamente a um filho do cônjuge devedor sobre a obrigação emergente do divórcio em
favor do ex-cônjuge." Debtor means `M`, child need `k`, ex-spouse need `e`. -/
def divorceAlimentos (M k e : Nat) : List Nat := waterfall M [k, e]

theorem exSpouse_after_child (M k e : Nat) (h : 0 < (divorceAlimentos M k e).getD 1 0) :
    (divorceAlimentos M k e).getD 0 0 = k := by
  unfold divorceAlimentos at *; simp [waterfall] at *; omega

/-- Source: art. 1905 n.º 2 (vigor 2015-10-01) "mantém-se para depois da maioridade, e até que o filho
complete 25 anos de idade, a pensão fixada em seu benefício durante a menoridade, salvo se o respetivo
processo de educação ou formação profissional estiver concluído antes daquela data, se tiver sido
livremente interrompido ou ainda se … o obrigado … fizer prova da irrazoabilidade". -/
def pensionContinues (age : Nat) (concluded interrupted unreasonable : Bool) : Prop :=
  age < 25 ∧ concluded = false ∧ interrupted = false ∧ unreasonable = false

theorem pension_ends_by_25 (age : Nat) (a b c : Bool) (h : pensionContinues age a b c) : age ≤ 24 := by
  unfold pensionContinues at h; omega

end Law.Civil.FamiliaSucessoes
