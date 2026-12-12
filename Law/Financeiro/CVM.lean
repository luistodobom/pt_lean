import Law.Common

/-!
# Código dos Valores Mobiliários — qualified holdings, mandatory bids, squeeze-out, sanctions

## What is formalized (source: `DL 486/1999 [anexo]`, the Código dos Valores Mobiliários as
consolidated in `data/dre.sqlite3`, latest vigor per article; general-part rules re-stated from
`DL 48/1995 [corpo]`, the Código Penal, arts. 23, 41, 47, 118)

* Qualified holdings: art. 16 n.º 1 ladder (5/10/15/20/25 %, ⅓, ½, ⅔, 90 %) with exact rational
  thresholds; the notification duty as a predicate on a change of holding; art. 16 n.º 3 a)
  knowledge presumption, art. 17 n.º 1 disclosure deadline, art. 18 trading days.
* Imputation (art. 20 n.º 1 as titles over a set of shares, n.º 7 b) delta adjustment, no netting).
* Mandatory bid: art. 187 n.ºs 1, 5, 7 a); art. 188 n.ºs 1 and 4 (minimum consideration, highest
  price paid, VWAP, expert price); art. 190 n.º 1 (120 days); art. 192 n.ºs 1–2 (inhibition);
  art. 21-D n.º 1 (plural voting, ≤ 5 votes per share).
* Squeeze-out / sell-out: art. 194 n.ºs 1–2, art. 196 n.ºs 1–2.
* Crimes: arts. 378, 378-A, 379, 379-A, 379-B, 379-C, 379-E (incl. n.ºs 3 and 5 halving), 380
  (accessory penalties), against CP arts. 23, 41, 47, 118.
* Contraordenações: art. 388 n.ºs 1–2 (frames, elevated maximum), 389 n.ºs 1/3 a), 392 n.º 5,
  399 n.º 2, 399-A n.º 1, 400 (residual classification), 402-A, 403 n.º 4, 404 n.ºs 2–3,
  405-A n.ºs 1/3/4, 414 n.ºs 1/4, 414-A n.ºs 1/3/4, 415 n.º 3, 416 n.º 1, 418 n.ºs 1/5, 420 n.º 2.

Units: votes/shares are `Nat` counts, thresholds exact fractions compared by cross-multiplication;
prices and coimas in integer cents (elevated maxima in 10⁻⁵ cent because of 0,8 %); criminal
frames in months; deadlines in trading/working days as `Nat` offsets.

## FINDINGS (all proved below)
* `duty_up_iff_band`, `duty_down_iff_band` (∀ ladders, ∀ holdings): the art. 16 duty ("atinja ou
  ultrapasse … reduza para valor inferior") is exactly a change of band; `band_mono`,
  `ladder16_strict`: the ladder is strictly increasing and the band monotone.
* `opa_without_notification_only_at_exact` (∀ vo vn c) and `opa_without_notification_exists`:
  art. 16 uses "atinja ou ultrapasse", art. 187 "ultrapasse". A mandatory-bid duty with no art. 16
  notice arises *only* from a holding exactly at ⅓ or ½ (e.g. 100/300 → 101/300).
* `passive_trigger` (∀ v c): under the denominator reading of art. 187 n.º 5 any positive holding
  can be pushed over ⅓ and ½ without acquiring anything, by other holders being barred from
  voting — while the art. 16 percentage (16 n.º 3 b): suspension irrelevant) is unchanged.
  `exceeds187_of_exceeds`: the 187 base is never lower than the 16 base.
* `duty187_7_finer`: the 187 n.º 7 a) "aumento superior a 1 %" duty is strictly finer than art. 16.
* `imputedSum_exceeds_capital` / `imputedUnion_le`: reading art. 20 n.º 1 as a sum over titles is
  incoherent (60 shares under two titles count as 120 %); the union reading is bounded by the capital
  and monotone in the titles (`imputedUnion_mono`); imputation alone can trigger 16/187
  (`imputation_alone_triggers`, a witness).
* `clauses_conflict_iff` (∀ a b e): art. 188 n.º 4 a) and b) prescribe different prices exactly when
  the expert price is below both n.º 1 criteria. `expertPriceA_eq`: with a) prevailing the result is
  `max e a`; `expertPriceA_lt_min_iff`: it is below the n.º 1 minimum iff `e < b ∧ a < b`, i.e. the
  expert route drops the VWAP floor; `expertPriceB_violates_a`: the other priority undercuts the
  highest price paid. `readings_agree` outside the conflict region.
* `vwap_le_max` (∀ trades): the VWAP never exceeds the highest market price.
* `readingB_rewards_bigger_breach` (∀ c v1 v2): if art. 192 n.º 1 a) "limite a partir do qual o
  lançamento seria devido" is read as the highest bid threshold exceeded, a defaulter who jumps
  over ½ keeps ⌊c/2⌋ votes while one who only crosses ⅓ keeps ⌊c/3⌋ — a larger breach is rewarded;
  the first-threshold reading is neutral and never leaves a stake above ⅓ (`retainedA_not_exceeds`).
* `squeeze_exceeds_opa`: any 194 squeeze-out holder exceeds both bid thresholds and reaches the 90 %
  and ⅔ notification thresholds. `ninetyOfOffer_implies_votes` (∀ p acq cv): the 194 n.º 2 a) ii)
  test (90 % of the votes covered by the offer) implies the n.º 1 test (90 % of all votes); the
  converse fails (`votes_not_implies_ninetyOfOffer`).
* `plural_votes_capital_floor` (∀) and `plural_floor_tight`: with 21-D plural voting (≤ 5 votes per
  share) the 194 vote test and capital test are not redundant, but 90 % of votes still forces at least
  9/14 ≈ 64,3 % of the capital, and this bound is attained.
* `squeeze_ge_188`, `squeezePrice_mono`: squeeze-out/sell-out price after a 188-compliant bid is
  never below the 188 minimum.
* `qualified_dominate`, `catalogue_wellformed`, `fines_above_rule`, `attempt_all`: the result-
  qualified crimes dominate their bases; all frames respect CP arts. 41/47 except that 379 n.º 2 and
  379-A n.º 2 set a 600-day fine above the CP "em regra" 360; every intentional CVM crime has max
  > 3 years, so attempt is always punishable without an explicit clause.
* `halve_mono`, `double_halve_min` (∀ frames), `e379_double_halved`: 379-E n.ºs 3 and 5 can
  cumulate to 3–18 and 6–24 months, still above the CP 1-month minimum.
* `e379_prescription`: under CP 118 n.º 2 negligence (a type element) halves 379-E's limitation
  period (10 → 5 years) but repair (an attenuating circumstance) does not; the naive reading would
  let a post-fact repair shorten it retroactively.
* `accessory_parallel` (∀): art. 404 n.º 3 doubling of administrative accessory sanctions requires
  dolo + muito grave on top of a prior conviction, unlike the criminal doubling of art. 380 n.º 2;
  the limits coincide (the two "prior conviction" conditions are identified in one flag — they
  concern different prior offences).
* `coima_ratio_200`, `coima_overlap`: every coima frame spans exactly ×200 and every frame's minimum
  lies below every milder frame's maximum (a grave offence may be fined less than a menos grave).
* `readingR_lowers`: reading 388 n.º 2 as *replacing* the maximum by the greatest of a)–e) can lower
  it to 0; only the "elevado" (max with base) reading is coherent. `hiEl_mono`, `hiEl_sev_mono`:
  the elevated maximum is monotone in benefit, turnover and severity.
  `menosGrave_beats_muitoGrave_iff` (∀ T): a menos grave offence carries a higher maximum than the
  base muito grave maximum iff turnover > 625 M€.
* `cliff389`, `class389_mono`, `class389_cap_antitone`: art. 389 n.º 3 a) creates a cliff at an
  operation value of 2,5 M€ (one cent more doubles min and max); the elevated-cap reading only widens
  the downgrade.
* `classes400_conflict`: art. 400 a) applies to every residual violation, so with any other alínea
  the article assigns two or three classes to the same fact; it is a function only under a most-severe
  (or most-specific) reading (`classes400_conflict_all`, ∀ facts); under the most-severe reading
the supervised-agent flag is monotone (`maxRank400_agent_mono`).
* `mitigation_order` (∀ L > 0): 405-A n.º 4 (½) is *less* favourable than cumulating n.ºs 1 and 3
  (4/9), so n.º 4 only makes sense as excluding cumulation. `halved_muitoGrave_eq_grave` (∀ x): the
  n.º 4 halving maps the muito grave frame exactly onto the grave frame, whereas the halved grave
  frame is not the menos grave frame (`halved_grave_ne_menos`).
* `summary_nonempty`, `summaryCapEl_ge`, `summary_ladder`: the art. 414 ¼-ceiling is always inside
  the frame (ratio 200 ≥ 4), never lowered by the elevated reading.
* `witness_cap_binds_iff` (∀ n): the 414-A global cap of 12 witnesses binds iff ≥ 5 infractions;
  `witness_readings`: counting the 2 character witnesses on top always breaks one of the caps.
* `presc_inversion`, `presc_crime_lt_co_iff` (∀ max): limitation inversion — the crimes of 378 n.º 3
  and 379 n.º 5 (max 4 years ⇒ 5 years, CP 118) prescribe before the subsidiary muito grave
  contraordenação of 399-A (8 years, 418 n.º 1 a)); in general iff the prison maximum is < 5 years.
  `order_breach_presc_readings`: 399 n.º 2 leaves the limitation period ambiguous (5 vs 8 years).

## Left out (deliberately)
* Art. 16-A exemptions, 16-B transparency procedure, 19 agreements, 20-A, 21 (group relations) are
  procedural/qualitative; art. 189 derogations and 190 n.º 2 are recorded only in comments.
* Months-based windows (188 six months, 194/196 three months) — `Common.Date` has no month
  arithmetic; only the 120-day period of art. 190 is given as a date function (`cureDeadline`).
* Arts. 393–399-A, 396-A, 397-A/B list conducts by class; only their structure (class assignment)
  is used via 389, 392, 400 and 399-A; individual alíneas are not enumerated.
* Concrete sentencing (405), RGCO subsidiary rules (407), accessory publication, costs (414-B),
  procedure 408–413, 416 n.ºs 2–10, 417, 419.
-/

namespace Law.Financeiro.CVM

/-! ## 1. Qualified holdings: art. 16 ladder, art. 16 n.º 3, art. 17 -/

/-- A threshold `num/den` of the voting rights. -/
structure Frac where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- The art. 16 n.º 1 notification ladder.
Source: DL 486/1999 [anexo] art. 16 n.º 1 (vigor 2026-09-01)
"Quem atinja ou ultrapasse participação de 5 %, 10 %, 15 %, 20 %, 25 %, um terço, metade, dois
terços e 90 % dos direitos de voto correspondentes ao capital social [...] e quem reduza a sua
participação para valor inferior a qualquer daqueles limiares, comunica esse facto" -/
def ladder16 : List Frac :=
  [⟨5, 100⟩, ⟨10, 100⟩, ⟨15, 100⟩, ⟨20, 100⟩, ⟨25, 100⟩, ⟨1, 3⟩, ⟨1, 2⟩, ⟨2, 3⟩, ⟨90, 100⟩]

/-- `v` votes out of `c` reach ("atinja ou ultrapasse") threshold `f`: `v/c ≥ f`. -/
def Reaches (v c : Nat) (f : Frac) : Prop := c * f.num ≤ v * f.den

instance (v c : Nat) (f : Frac) : Decidable (Reaches v c f) :=
  inferInstanceAs (Decidable (c * f.num ≤ v * f.den))

/-- Number of thresholds of `L` reached by `v` out of `c` (the "band" of the holding). -/
def band (L : List Frac) (v c : Nat) : Nat :=
  L.foldr (fun f acc => (if Reaches v c f then 1 else 0) + acc) 0

/-- Art. 16 n.º 1 duty on a change from `vo` to `vn` votes (total `c`): some threshold is reached
that was not, or some threshold reached before is no longer reached.
Source: DL 486/1999 [anexo] art. 16 n.º 1 (vigor 2026-09-01). -/
def Duty16 (L : List Frac) (vo vn c : Nat) : Prop :=
  ∃ f ∈ L, (Reaches vn c f ∧ ¬ Reaches vo c f) ∨ (Reaches vo c f ∧ ¬ Reaches vn c f)

/-- The ladder is strictly increasing (each threshold strictly below the next). -/
theorem ladder16_strict :
    List.Pairwise (fun a b : Frac => a.num * b.den < b.num * a.den) ladder16 := by decide

/-- Every ladder threshold is a proper fraction in (0, 1). -/
theorem ladder16_proper : ∀ f ∈ ladder16, 0 < f.num ∧ f.num < f.den := by decide

theorem reaches_mono {v v' c : Nat} (f : Frac) (h : v ≤ v') (hr : Reaches v c f) :
    Reaches v' c f :=
  Nat.le_trans hr (Nat.mul_le_mul_right _ h)

/-- Monotone ladder: more votes never lowers the band (any list of thresholds). -/
theorem band_mono (L : List Frac) {v v' c : Nat} (h : v ≤ v') : band L v c ≤ band L v' c := by
  induction L with
  | nil => simp [band]
  | cons f L ih =>
    simp only [band, List.foldr] at ih ⊢
    have hm := @reaches_mono v v' c f h
    by_cases h1 : Reaches v c f
    · have h2 := hm h1; simp [h1, h2]; omega
    · by_cases h2 : Reaches v' c f <;> simp [h1, h2] <;> omega

/-- For an increase of the holding, the art. 16 duty arises exactly when the band strictly rises:
the reading "a threshold is newly reached" and "the band changes" coincide (any ladder). -/
theorem duty_up_iff_band (L : List Frac) {vo vn c : Nat} (h : vo ≤ vn) :
    Duty16 L vo vn c ↔ band L vo c < band L vn c := by
  induction L with
  | nil => simp [Duty16, band]
  | cons f L ih =>
    have hm := @reaches_mono vo vn c f h
    have hb := band_mono L (c := c) h
    simp only [band, List.foldr] at ih hb ⊢
    simp only [Duty16, List.mem_cons, exists_eq_or_imp] at ih ⊢
    by_cases h1 : Reaches vo c f
    · have h2 := hm h1
      simp only [h1, h2, not_true_eq_false, and_false, false_or, if_true]
      rw [ih]; omega
    · by_cases h2 : Reaches vn c f
      · simp only [h1, h2, not_false_eq_true, and_true, true_or, if_true, if_false, true_iff]
        omega
      · simp only [h1, h2, if_false]
        rw [ih]; simp

/-- Symmetric statement for a reduction of the holding. -/
theorem duty_down_iff_band (L : List Frac) {vo vn c : Nat} (h : vn ≤ vo) :
    Duty16 L vo vn c ↔ band L vn c < band L vo c := by
  rw [← duty_up_iff_band L h]
  unfold Duty16
  constructor
  · rintro ⟨f, hf, h1 | h1⟩
    · exact ⟨f, hf, Or.inr h1⟩
    · exact ⟨f, hf, Or.inl h1⟩
  · rintro ⟨f, hf, h1 | h1⟩
    · exact ⟨f, hf, Or.inr h1⟩
    · exact ⟨f, hf, Or.inl h1⟩

/-- Knowledge presumption. Source: DL 486/1999 [anexo] art. 16 n.º 3 a) (vigor 2026-09-01)
"Presume-se que o participante tem conhecimento do facto determinante do dever de comunicação no
prazo máximo de dois dias de negociação após a ocorrência daquele" -/
def knowledgeLag : Nat := 2
/-- Source: DL 486/1999 [anexo] art. 16 n.º 1 (vigor 2026-09-01)
"no prazo máximo de quatro dias de negociação após o dia da ocorrência do facto ou do seu
conhecimento" -/
def notifyLag : Nat := 4
/-- Source: DL 486/1999 [anexo] art. 17 n.º 1 (vigor 2022-01-01)
"no prazo de três dias de negociação após receção da comunicação prevista no artigo 16.º" -/
def discloseLag : Nat := 3

/-- Days are trading days (art. 18 n.º 1), modelled as an index `Nat`. A chain of compliant acts:
fact `t`, presumed knowledge `k`, notification `n`, market disclosure `d`. -/
def Compliant (t k n d : Nat) : Prop :=
  t ≤ k ∧ k ≤ t + knowledgeLag ∧ k ≤ n ∧ n ≤ k + notifyLag ∧ n ≤ d ∧ d ≤ n + discloseLag

/-- The market learns of a qualified holding at most 9 trading days after the fact … -/
theorem disclosure_within_9 {t k n d : Nat} (h : Compliant t k n d) : d ≤ t + 9 := by
  unfold Compliant knowledgeLag notifyLag discloseLag at h; omega

/-- … and the bound is attained by a compliant chain, so it is the exact worst case. -/
theorem disclosure_9_tight (t : Nat) : Compliant t (t + 2) (t + 6) (t + 9) := by
  unfold Compliant knowledgeLag notifyLag discloseLag; omega

/-! ## 2. Imputation (art. 20) -/

/-- Shares are identified by an index `i < c`; each title of imputation of art. 20 n.º 1 is a
predicate on shares. `own` = "acções de que o participante tenha a titularidade ou o usufruto".
Source: DL 486/1999 [anexo] art. 20 n.º 1 (vigor 2023-05-29)
"No cômputo das participações qualificadas consideram-se, além dos inerentes às acções de que o
participante tenha a titularidade ou o usufruto, os direitos de voto: a) Detidos por terceiros em
nome próprio, mas por conta do participante; b) Detidos por sociedade dominada [...]" -/
structure Imputation where
  own : Nat → Bool
  titles : List (Nat → Bool)

/-- Union reading: a share counts once if it falls under any title. -/
def imputedUnion (c : Nat) (I : Imputation) : Nat :=
  (List.range c).countP (fun i => I.own i || I.titles.any (fun t => t i))

/-- Sum reading: each title is counted separately. -/
def imputedSum (c : Nat) (I : Imputation) : Nat :=
  (List.range c).countP I.own + (I.titles.map (fun t => (List.range c).countP t)).sum

/-- The union reading never exceeds the capital. -/
theorem imputedUnion_le (c : Nat) (I : Imputation) : imputedUnion c I ≤ c := by
  unfold imputedUnion
  have := List.countP_le_length (p := fun i => I.own i || I.titles.any (fun t => t i))
    (l := List.range c)
  simpa using this

/-- Adding a title of imputation never lowers the (union) participation: imputation alone, without
any acquisition, can make a holder cross a 16/187 threshold. -/
theorem imputedUnion_mono (c : Nat) (o : Nat → Bool) (ts : List (Nat → Bool)) (t : Nat → Bool) :
    imputedUnion c ⟨o, ts⟩ ≤ imputedUnion c ⟨o, t :: ts⟩ := by
  unfold imputedUnion
  apply List.countP_mono_left
  intro i _ h
  simp only [List.any_cons, Bool.or_eq_true] at h ⊢
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inr h)

/-- FINDING: the sum reading of art. 20 n.º 1 is incoherent: when the same shares fall under two
titles (e.g. held by a subsidiary, b), which is also party to a voting agreement, c)), it reports a
"participation" above 100 % of the votes — 60 shares out of 100 counted as 120. -/
theorem imputedSum_exceeds_capital :
    imputedSum 100 ⟨fun _ => false, [fun i => decide (i < 60), fun i => decide (i < 60)]⟩ = 120 ∧
    imputedUnion 100 ⟨fun _ => false, [fun i => decide (i < 60), fun i => decide (i < 60)]⟩ = 60 := by
  decide

/-- Delta-adjusted count for cash-settled instruments (δ in thousandths, 0 ≤ δ ≤ 1000).
Source: DL 486/1999 [anexo] art. 20 n.º 7 b) (vigor 2023-05-29)
"numa base de correspondência ajustada ao delta (delta adjusted), multiplicando o número total de
direitos de voto inerentes às ações subjacentes pelo delta do instrumento [...] sendo apenas
consideradas as posições longas, que não devem ser compensadas com posições curtas" -/
def deltaVotes (n δ : Nat) : Nat := n * δ / 1000

theorem deltaVotes_le {n δ : Nat} (h : δ ≤ 1000) : deltaVotes n δ ≤ n := by
  unfold deltaVotes
  exact Nat.div_le_of_le_mul (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left n h)

/-- No-netting rule (n.º 7 b)): counting longs only is never below the netted count, and is
strictly above it as soon as there is any short on the same issuer that is not exceeded by longs. -/
theorem no_netting_ge (long short : Nat) : long - short ≤ long ∧
    (0 < short → 0 < long → long - short < long) := by omega

/-! ## 3. Mandatory bid (arts. 187–192) -/

/-- "ultrapasse [...] um terço ou metade": strict excess.
Source: DL 486/1999 [anexo] art. 187 n.º 1 (vigor 2022-01-01)
"Aquele cuja participação [...] ultrapasse, diretamente ou nos termos do n.º 1 do artigo 20.º, um
terço ou metade dos direitos de voto correspondentes ao capital social tem o dever de lançar
imediatamente oferta pública de aquisição sobre a totalidade das ações" -/
def Exceeds (v c : Nat) (f : Frac) : Prop := c * f.num < v * f.den

instance (v c : Nat) (f : Frac) : Decidable (Exceeds v c f) :=
  inferInstanceAs (Decidable (c * f.num < v * f.den))

/-- Source: DL 486/1999 [anexo] art. 187 n.º 1 (vigor 2022-01-01). -/
def opaThresholds : List Frac := [⟨1, 3⟩, ⟨1, 2⟩]

/-- The bid duty is triggered by a change `vo → vn` that newly exceeds 1/3 or 1/2. -/
def OpaTrigger (vo vn c : Nat) : Prop :=
  ∃ f ∈ opaThresholds, Exceeds vn c f ∧ ¬ Exceeds vo c f

/-- Both bid thresholds are also art. 16 thresholds. -/
theorem opa_thresholds_in_ladder : ∀ f ∈ opaThresholds, f ∈ ladder16 := by decide

/-- Witness for "imputation alone can trigger 16/187" (art. 20 n.º 1 × arts. 16, 187): a holder of
30 own shares out of 100 to whom 10 further shares become imputable under a new title (no
acquisition) newly exceeds 1/3 (bid duty) and newly reaches 1/3 (art. 16 notice). -/
theorem imputation_alone_triggers :
    imputedUnion 100 ⟨fun i => decide (i < 30), []⟩ = 30 ∧
    imputedUnion 100 ⟨fun i => decide (i < 30), [fun i => decide (30 ≤ i ∧ i < 40)]⟩ = 40 ∧
    OpaTrigger 30 40 100 ∧ Duty16 ladder16 30 40 100 := by
  refine ⟨by decide, by decide, ⟨⟨1, 3⟩, by decide, by decide⟩, ⟨⟨1, 3⟩, by decide, Or.inl (by decide)⟩⟩

/-- FINDING: "atinja ou ultrapasse" (16) vs "ultrapasse" (187). Whenever the bid duty arises from
a holding strictly below the threshold, an art. 16 notification is also due; the only bid triggers
with no notification duty are moves starting *exactly* at 1/3 or 1/2. -/
theorem opa_without_notification_only_at_exact {vo vn c : Nat}
    (ht : OpaTrigger vo vn c) (hn : ¬ Duty16 ladder16 vo vn c) : vo * 3 = c ∨ vo * 2 = c := by
  simp only [OpaTrigger, opaThresholds, List.mem_cons, List.not_mem_nil, or_false,
    exists_eq_or_imp, exists_eq_left, Exceeds] at ht
  simp only [Duty16, ladder16, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp,
    exists_eq_left, Reaches, not_or, not_and, Decidable.not_not] at hn
  omega

/-- … and such triggers really exist: 100/300 → 101/300 obliges a bid but no art. 16 notice. -/
theorem opa_without_notification_exists :
    OpaTrigger 100 101 300 ∧ ¬ Duty16 ladder16 100 101 300 := by
  refine ⟨⟨⟨1, 3⟩, by decide, by decide⟩, ?_⟩
  simp only [Duty16, ladder16, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp,
    exists_eq_left, Reaches]
  omega

/-- Art. 187 n.º 5, "denominator" reading: shares whose holders are legally barred from voting
(`s` of them, not held by the participant) leave the base.
Source: DL 486/1999 [anexo] art. 187 n.º 5 (vigor 2022-01-01)
"Para o cálculo da participação relevante para efeitos do n.º 1 não são tidas em conta as ações
cujos titulares estejam legalmente impedidos de votar." Contrast art. 16 n.º 3 b): "Os direitos de
voto são calculados com base na totalidade das acções com direitos de voto, não relevando para o
cálculo a suspensão do respectivo exercício." -/
def Exceeds187 (v c s : Nat) (f : Frac) : Prop := Exceeds v (c - s) f

/-- The 187 n.º 5 base never yields a lower percentage than the art. 16 base. -/
theorem exceeds187_of_exceeds {v c s : Nat} (f : Frac) (h : Exceeds v c f) :
    Exceeds187 v c s f := by
  unfold Exceeds187 Exceeds at *
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ (Nat.sub_le c s)) h

/-- FINDING (passive trigger): under the denominator reading, *any* positive holding can be pushed
over 1/3 and over 1/2 without acquiring a single share, by other holders becoming barred from
voting — while its art. 16 percentage (16 n.º 3 b)) is unchanged. -/
theorem passive_trigger (v c : Nat) (hv : 0 < v) (hc : v ≤ c) :
    ∃ s, s + v ≤ c ∧ Exceeds187 v c s ⟨1, 3⟩ ∧ Exceeds187 v c s ⟨1, 2⟩ := by
  refine ⟨c - v, by omega, ?_, ?_⟩ <;> simp only [Exceeds187, Exceeds] <;> omega

/-- Art. 187 n.º 7 a): after proving no dominant influence, every rise "superior a 1 %" over the
last communicated position must be reported.
Source: DL 486/1999 [anexo] art. 187 n.º 7 a) (vigor 2022-01-01)
"Comunicar imediatamente à CMVM qualquer alteração da percentagem de direitos de voto de que
resulte aumento superior a 1 % em relação à situação anteriormente comunicada" -/
def Duty187_7 (last v c : Nat) : Prop := c < (v - last) * 100

/-- The 187 n.º 7 a) duty is strictly finer than art. 16: a rise of 1 % + 1 vote between 1/3 and
1/2 triggers it with no art. 16 threshold crossed (c = 300 000: 110 000 → 113 001). -/
theorem duty187_7_finer :
    Duty187_7 110000 113001 300000 ∧ ¬ Duty16 ladder16 110000 113001 300000 := by
  refine ⟨by unfold Duty187_7; decide, ?_⟩
  simp only [Duty16, ladder16, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp,
    exists_eq_left, Reaches]
  omega

/-! ### Art. 188: minimum consideration -/

/-- Source: DL 486/1999 [anexo] art. 188 n.º 1 (vigor 2022-01-01)
"A contrapartida de oferta pública de aquisição obrigatória não pode ser inferior ao mais elevado
dos seguintes montantes: a) O maior preço pago pelo oferente [...] nos seis meses imediatamente
anteriores [...]; b) O preço médio ponderado desses valores mobiliários apurado em mercado
regulamentado durante o mesmo período." (prices in cents per security) -/
def minPrice (a b : Int) : Int := max a b

/-- Highest price paid in the reference window (alínea a)). -/
def highestPaid (ps : List Int) : Int := ps.foldr max 0

/-- Volume-weighted average price (alínea b)), as numerator/denominator: Σ pᵢqᵢ and Σ qᵢ. -/
def vwapNum (tr : List (Int × Nat)) : Int := (tr.map fun t => t.1 * (t.2 : Int)).sum
def vwapDen (tr : List (Int × Nat)) : Nat := (tr.map fun t => t.2).sum

theorem minPrice_ge_a (a b : Int) : a ≤ minPrice a b := Int.le_max_left a b
theorem minPrice_ge_b (a b : Int) : b ≤ minPrice a b := Int.le_max_right a b
theorem minPrice_mono {a a' b b' : Int} (ha : a ≤ a') (hb : b ≤ b') :
    minPrice a b ≤ minPrice a' b' := by unfold minPrice; omega

/-- Every recorded price is below the alínea a) amount. -/
theorem le_highestPaid (ps : List Int) : ∀ p ∈ ps, p ≤ highestPaid ps := by
  induction ps with
  | nil => simp
  | cons q ps ih =>
    intro p hp
    simp only [highestPaid, List.foldr, List.mem_cons] at hp ih ⊢
    rcases hp with rfl | hp
    · omega
    · have := ih p hp; omega

/-- The VWAP never exceeds the highest market price: if all trades are at prices ≤ `m` (with
`m ≥ 0`), then `Σ pq ≤ m · Σ q` (cross-multiplied form of VWAP ≤ m; no claim is made here about
how alíneas a) and b) interact). -/
theorem vwap_le_max (tr : List (Int × Nat)) (m : Int) (hm : ∀ t ∈ tr, t.1 ≤ m) :
    vwapNum tr ≤ m * (vwapDen tr : Int) := by
  induction tr with
  | nil => simp [vwapNum, vwapDen]
  | cons t tr ih =>
    simp only [vwapNum, vwapDen, List.map_cons, List.sum_cons] at ih ⊢
    have h1 : t.1 ≤ m := hm t (by simp)
    have h2 := ih (fun u hu => hm u (by simp [hu]))
    have h3 : t.1 * (t.2 : Int) ≤ m * (t.2 : Int) :=
      Int.mul_le_mul_of_nonneg_right h1 (Int.natCast_nonneg _)
    rw [Int.natCast_add, Int.mul_add]; omega

/-- Art. 188 n.º 4 clause a): applies when the expert price `e` is below `a`; prescribes `a`.
Source: DL 486/1999 [anexo] art. 188 n.º 4 (vigor 2022-01-01)
"Se a contrapartida fixada por perito nos termos do n.º 2 for: a) Inferior ao montante apurado nos
termos da alínea a) do n.º 1 do presente artigo, prevalece o maior preço pago [...]; b) Inferior ao
montante apurado nos termos da alínea b) do n.º 1 do presente artigo, prevalece o valor determinado
por perito." -/
def clauseA (a e : Int) : Option Int := if e < a then some a else none
/-- Art. 188 n.º 4 clause b): applies when `e` is below the VWAP `b`; prescribes `e`. -/
def clauseB (b e : Int) : Option Int := if e < b then some e else none

/-- Reading 1 (alínea a) prevails): the expert price, floored by the highest price paid. -/
def expertPriceA (a b e : Int) : Int :=
  match clauseA a e, clauseB b e with
  | some x, _ => x
  | none, some y => y
  | none, none => e
/-- Reading 2 (alínea b) prevails). -/
def expertPriceB (a b e : Int) : Int :=
  match clauseB b e, clauseA a e with
  | some y, _ => y
  | none, some x => x
  | none, none => e

/-- FINDING: the two alíneas of 188 n.º 4 conflict (both apply and prescribe different prices)
exactly when the expert price is below *both* criteria of n.º 1. -/
theorem clauses_conflict_iff (a b e : Int) :
    (∃ x y, clauseA a e = some x ∧ clauseB b e = some y ∧ x ≠ y) ↔ (e < a ∧ e < b) := by
  unfold clauseA clauseB
  constructor
  · rintro ⟨x, y, hx, hy, _⟩
    by_cases h1 : e < a <;> by_cases h2 : e < b <;> simp_all
  · rintro ⟨h1, h2⟩
    exact ⟨a, e, by simp [h1], by simp [h2], by omega⟩

/-- Reading 1 is `max e a`: the VWAP floor of n.º 1 b) disappears once an expert is appointed. -/
theorem expertPriceA_eq (a b e : Int) : expertPriceA a b e = max e a := by
  unfold expertPriceA clauseA clauseB
  by_cases h1 : e < a <;> by_cases h2 : e < b <;> simp [h1, h2] <;> omega

/-- Reading 2 is the bare expert price whenever `e < b`, so it can undercut the highest price the
offeror itself paid — contradicting alínea a) and the n.º 1 a) floor. -/
theorem expertPriceB_violates_a : expertPriceB 1000 1200 900 = 900 ∧ 900 < (1000 : Int) := by
  decide

/-- Under reading 1 the price never falls below what the offeror paid (∀ a b e) … -/
theorem expertPriceA_ge_paid (a b e : Int) : a ≤ expertPriceA a b e := by
  rw [expertPriceA_eq]; omega

/-- … but FINDING: it falls below the n.º 1 statutory minimum exactly when the expert undercuts the
VWAP and the VWAP was the binding criterion. The expert route lowers the floor — which is what
alínea b) expressly provides ("prevalece o valor determinado por perito"); the finding is that
under reading 1 this is the *only* effect of the expert route below the n.º 1 minimum. -/
theorem expertPriceA_lt_min_iff (a b e : Int) :
    expertPriceA a b e < minPrice a b ↔ (e < b ∧ a < b) := by
  rw [expertPriceA_eq]; unfold minPrice; omega

/-- The two readings agree outside the conflict region. -/
theorem readings_agree (a b e : Int) (h : ¬ (e < a ∧ e < b)) :
    expertPriceA a b e = expertPriceB a b e := by
  unfold expertPriceA expertPriceB clauseA clauseB
  by_cases h1 : e < a <;> by_cases h2 : e < b
  · exact absurd ⟨h1, h2⟩ h
  all_goals simp only [h1, h2, if_true, if_false]

/-! ### Art. 192: inhibition of votes after a missed bid -/

/-- Votes retained (not inhibited) when the inhibition bites "acções que excedam o limite a partir do
qual o lançamento seria devido", with limit `f`: the largest count not exceeding `f` of `c`.
Source: DL 486/1999 [anexo] art. 192 n.º 1 a) (vigor 2022-01-01)
"O incumprimento do dever de lançamento de oferta pública de aquisição determina a imediata
inibição dos direitos de voto e a dividendos inerentes às acções: a) Que excedam o limite a partir
do qual o lançamento seria devido" -/
def retained (v c : Nat) (f : Frac) : Nat := min v (c * f.num / f.den)

/-- Reading A: the limit is the first threshold (1/3) whose crossing created the duty. -/
def retainedA (v c : Nat) : Nat := retained v c ⟨1, 3⟩
/-- Reading B: the limit is the highest bid threshold exceeded (1/2 if exceeded, else 1/3). -/
def retainedB (v c : Nat) : Nat :=
  if Exceeds v c ⟨1, 2⟩ then retained v c ⟨1, 2⟩ else retained v c ⟨1, 3⟩

/-- The inhibition never lets the defaulter keep a stake that would itself trigger the duty
(reading A): retained votes never exceed 1/3. -/
theorem retainedA_not_exceeds (v c : Nat) : ¬ Exceeds (retainedA v c) c ⟨1, 3⟩ := by
  simp only [retainedA, retained, Exceeds]; omega

/-- FINDING: under reading B a bigger breach is rewarded: a holder jumping from below 1/3 to above
1/2 without bidding keeps ⌊c/2⌋ votes (a blocking half), while one who only crosses 1/3 keeps
⌊c/3⌋. Reading A is breach-size neutral. (∀ c.) -/
theorem readingB_rewards_bigger_breach (c v1 v2 : Nat)
    (h1 : Exceeds v1 c ⟨1, 3⟩) (h1' : ¬ Exceeds v1 c ⟨1, 2⟩) (h2 : Exceeds v2 c ⟨1, 2⟩) :
    retainedB v1 c < retainedB v2 c ∧ retainedA v1 c = retainedA v2 c := by
  simp only [Exceeds] at h1 h1' h2
  simp only [retainedB, retainedA, retained, Exceeds, h1', h2, if_true, if_false]
  omega

/-- Source: DL 486/1999 [anexo] art. 192 n.º 2 (vigor 2022-01-01) "A inibição vigora durante cinco
anos". Source: art. 190 n.º 1 (vigor 2022-01-01) "se obrigar a pôr termo à situação nos 120 dias
subsequentes". -/
def inhibitionYears : Nat := 5
/-- Source: DL 486/1999 [anexo] art. 190 n.º 1 (vigor 2022-01-01). -/
def suspensionDays : Nat := 120

/-- End of the art. 190 cure period from the triggering date. -/
def cureDeadline (d : Date) : Date := d.addDays suspensionDays

/-! ## 4. Squeeze-out and sell-out (arts. 194–197) -/

/-- Source: DL 486/1999 [anexo] art. 194 n.º 1 (vigor 2026-09-01)
"Quem, na sequência do lançamento de oferta pública de aquisição geral [...] atinja ou ultrapasse,
diretamente ou nos termos do n.º 1 do artigo 20.º, 90 % dos direitos de voto correspondentes ao
capital social e 90 % do capital social até ao apuramento dos resultados da oferta pode, nos três
meses subsequentes, adquirir as ações remanescentes mediante contrapartida em dinheiro."
`v/cv` votes, `k/ck` shares (capital). -/
def SqueezeOut (v cv k ck : Nat) : Prop := cv * 90 ≤ v * 100 ∧ ck * 90 ≤ k * 100

/-- Consistency: a squeeze-out holder has necessarily exceeded both bid thresholds (so a holder who
climbs from below 1/3 by acquisitions outside a general bid would already have owed a mandatory
bid) and reached the top of the art. 16 ladder. -/
theorem squeeze_exceeds_opa {v cv k ck : Nat} (hc : 0 < cv) (h : SqueezeOut v cv k ck) :
    (∀ f ∈ opaThresholds, Exceeds v cv f) ∧ Reaches v cv ⟨90, 100⟩ ∧ Reaches v cv ⟨2, 3⟩ := by
  unfold SqueezeOut at h
  refine ⟨?_, ?_, ?_⟩
  · intro f hf
    simp only [opaThresholds, List.mem_cons, List.not_mem_nil, or_false] at hf
    rcases hf with rfl | rfl <;> simp only [Exceeds] <;> omega
  · simp only [Reaches]; omega
  · simp only [Reaches]; omega

/-- Source: DL 486/1999 [anexo] art. 194 n.º 2 a) ii) (vigor 2026-09-01)
"Tenha permitido ao oferente adquirir, pelo menos, 90 % dos direitos de voto correspondentes ao
capital social abrangidos pela oferta" — the base is the votes *covered by the offer*, `cv - p` for
an offeror who held `p` before. -/
def NinetyOfOffer (p acq cv : Nat) : Prop := (cv - p) * 90 ≤ acq * 100

/-- FINDING: the n.º 2 a) ii) condition (90 % of the offer) implies the n.º 1 vote condition (90 %
of all votes) for any prior stake `p` — the two 90 % tests are consistent, and ii) is the stricter
one. -/
theorem ninetyOfOffer_implies_votes {p acq cv : Nat} (hp : p ≤ cv)
    (h : NinetyOfOffer p acq cv) : cv * 90 ≤ (p + acq) * 100 := by
  unfold NinetyOfOffer at h; omega

/-- The converse fails: an offeror holding 85 % who buys 5 % of the votes (1/3 of the offer) reaches
90 % overall without 90 % acceptance. -/
theorem votes_not_implies_ninetyOfOffer :
    100 * 90 ≤ (85 + 5) * 100 ∧ ¬ NinetyOfOffer 85 5 100 := by
  unfold NinetyOfOffer; decide

/-- FINDING (21-D × 194): with plural voting (≤ 5 votes per share, art. 21-D n.º 1) the vote and
capital tests of 194 n.º 1 are not redundant, but the vote test still forces a capital share of at
least 9/14 ≈ 64.3 %: holder with `H` shares and `V ≤ 5H` votes, others `Q` shares with `Z ≥ Q`
votes (modelling choice: every other share carries ≥ 1 vote, i.e. no non-voting preference
shares, which would break the floor). Source: DL 486/1999 [anexo] art. 21-D n.º 1 (vigor 2026-09-01) "podem emitir ações com
direito especial ao voto plural, até ao limite de cinco votos por cada ação". -/
theorem plural_votes_capital_floor {H Q V Z : Nat} (hV : V ≤ 5 * H) (hZ : Q ≤ Z)
    (h90 : (V + Z) * 90 ≤ V * 100) : 9 * (H + Q) ≤ 14 * H := by omega

/-- The 9/14 floor is attained: 9 plural shares (45 votes) against 5 ordinary shares. -/
theorem plural_floor_tight :
    (45 + 5) * 90 ≤ 45 * 100 ∧ 45 ≤ 5 * 9 ∧ 9 * (9 + 5) ≤ 14 * 9 ∧ ¬ (9 + 5) * 90 ≤ 9 * 100 := by
  decide

/-- Minimum squeeze-out consideration.
Source: DL 486/1999 [anexo] art. 194 n.º 2 (vigor 2026-09-01)
"a) Igual à da oferta pública de aquisição geral cuja contrapartida: i) Cumpra o disposto artigo
188.º; ou ii) [...]; b) Em qualquer caso, se mais elevado, o valor que o oferente [...] pagou ou se
obrigou a pagar [...] entre o apuramento de resultados da oferta e o registo da aquisição
potestativa pela CMVM." -/
def squeezePrice (offer postPaid : Int) : Int := max offer postPaid

/-- Sell-out uses the same computation. Source: DL 486/1999 [anexo] art. 196 n.º 2 b)
(vigor 2006-11-07) "Indicação da contrapartida calculada nos termos dos n.os 1 e 2 do artigo
194.º". -/
def sellOutPrice (offer postPaid : Int) : Int := squeezePrice offer postPaid

/-- When the bid followed route a) i) (the 188 minimum), the squeeze-out price is never below the
mandatory-bid minimum of 188 n.º 1, and buying more after the bid can only raise it. -/
theorem squeeze_ge_188 {a b offer post : Int} (h : minPrice a b ≤ offer) :
    minPrice a b ≤ squeezePrice offer post ∧ offer ≤ squeezePrice offer post := by
  unfold squeezePrice; omega

theorem squeezePrice_mono {o o' p p' : Int} (ho : o ≤ o') (hp : p ≤ p') :
    squeezePrice o p ≤ squeezePrice o' p' := by unfold squeezePrice; omega

/-- Sell-out window. Source: DL 486/1999 [anexo] art. 196 n.º 1 (vigor 2006-11-07)
"nos três meses subsequentes ao apuramento dos resultados [...] dirigir por escrito ao sócio
dominante convite para que, no prazo de oito dias, lhe faça proposta de aquisição" -/
def sellOutInviteDays : Nat := 8


/-! ## 5. Crimes (arts. 378–380) measured against the Código Penal general part -/

/-- A criminal frame in months; `fine = some m` is the alternative "pena de multa" with max `m`
days (min 10, CP art. 47 n.º 1). -/
structure CFrame where
  lo : Nat
  hi : Nat
  fine : Option Nat
  deriving DecidableEq, Repr

/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15) "A pena de prisão tem, em regra,
a duração mínima de 1 mês e a duração máxima de 20 anos." -/
def cpMinPrison : Nat := 1
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15) "sendo, em regra, o limite mínimo
de 10 dias e o máximo de 360." -/
def cpFineMax : Nat := 360
def cpFineMin : Nat := 10

/-- "pena de prisão até `y` anos ou com pena de multa [até `f` dias]". -/
def upTo (y : Nat) (f : Nat := cpFineMax) : CFrame := ⟨cpMinPrison, 12 * y, some f⟩
/-- "pena de prisão de `a` a `b` anos". -/
def rngY (a b : Nat) : CFrame := ⟨12 * a, 12 * b, none⟩

/-- Source: DL 486/1999 [anexo] art. 378 n.ºs 1–2 (vigor 2017-05-31) "é punido com pena de prisão
até 5 anos ou com pena de multa." -/
def c378_1 : CFrame := upTo 5
/-- Source: DL 486/1999 [anexo] art. 378 n.º 3 (vigor 2017-05-31) "é punida com pena de prisão até
4 anos ou com pena de multa até 240 dias." -/
def c378_3 : CFrame := upTo 4 240
/-- Source: DL 486/1999 [anexo] art. 378-A n.º 1 (vigor 2017-05-31) "até 5 anos ou com pena de
multa". -/
def c378A_1 : CFrame := upTo 5
/-- Source: DL 486/1999 [anexo] art. 378-A n.º 2 (vigor 2017-05-31) "até 4 anos ou com pena de
multa até 240 dias". -/
def c378A_2 : CFrame := upTo 4 240
/-- Source: DL 486/1999 [anexo] art. 379 n.º 1 (vigor 2017-05-31) "é punido com pena de prisão até
5 anos ou com pena de multa." -/
def c379_1 : CFrame := upTo 5
/-- Source: DL 486/1999 [anexo] art. 379 n.º 2 (vigor 2017-05-31) "Se a conduta descrita no
número anterior provocar ou contribuir para uma alteração artificial do regular funcionamento do
mercado, o agente é punido com pena de prisão até 8 anos ou pena de multa até 600 dias." -/
def c379_2 : CFrame := upTo 8 600
/-- Source: DL 486/1999 [anexo] art. 379 n.º 5 (vigor 2017-05-31) "são punidos com pena de prisão
até 4 anos ou pena de multa até 240 dias" (also by reference in 379-A n.º 4, 379-B n.º 3). -/
def c379_5 : CFrame := upTo 4 240
/-- Source: DL 486/1999 [anexo] art. 379-A n.ºs 1–2 (vigor 2017-05-31) (same as 379 n.ºs 1–2). -/
def c379A_1 : CFrame := upTo 5
def c379A_2 : CFrame := upTo 8 600
/-- Source: DL 486/1999 [anexo] art. 379-B n.º 1 (vigor 2017-05-31) "até 5 anos ou com pena de
multa". -/
def c379B_1 : CFrame := upTo 5
/-- Source: DL 486/1999 [anexo] art. 379-C (vigor 2017-05-31) "é punido com pena de prisão até 5
anos ou com pena de multa." -/
def c379C : CFrame := upTo 5
/-- Source: DL 486/1999 [anexo] art. 379-E n.º 1 (vigor 2017-05-31) "são punidos com pena de
prisão de 1 a 6 anos." -/
def c379E_1 : CFrame := rngY 1 6
/-- Source: DL 486/1999 [anexo] art. 379-E n.º 2 (vigor 2017-05-31) "o agente é punido com pena de
prisão de 2 a 8 anos." -/
def c379E_2 : CFrame := rngY 2 8

/-- "a pena é reduzida a metade nos seus limites mínimos e máximos".
Source: DL 486/1999 [anexo] art. 379-E n.º 3 (negligence) and n.º 5 (full repair before trial)
(vigor 2017-05-31). -/
def halve (f : CFrame) : CFrame := ⟨f.lo / 2, f.hi / 2, f.fine.map (· / 2)⟩

/-- Intentional (dolo) crimes of the catalogue, with names. -/
def intentional : List (String × CFrame) :=
  [("378-1", c378_1), ("378-3", c378_3), ("378A-1", c378A_1), ("378A-2", c378A_2),
   ("379-1", c379_1), ("379-2", c379_2), ("379-5", c379_5), ("379A-1", c379A_1),
   ("379A-2", c379A_2), ("379B-1", c379B_1), ("379C", c379C), ("379E-1", c379E_1),
   ("379E-2", c379E_2)]

/-- Frame dominance: both prison limits at least as high, fine alternative no milder (no fine is
the most severe). -/
def CDom (q b : CFrame) : Prop :=
  b.lo ≤ q.lo ∧ b.hi ≤ q.hi ∧
    (match q.fine, b.fine with
     | none, _ => True
     | some _, none => False
     | some x, some y => y ≤ x)

instance (q b : CFrame) : Decidable (CDom q b) := by unfold CDom; split <;> infer_instance

/-- The result-qualified and insider variants dominate their bases: 379 n.º 2 ≥ n.º 1, 379-A n.º 2
≥ n.º 1, 379-E n.º 2 ≥ n.º 1, insider 378 n.º 1 ≥ outsider 378 n.º 3, 378-A n.º 1 ≥ n.º 2, and the
supervisor omission (379 n.º 5) is dominated by the manipulation it fails to stop. -/
theorem qualified_dominate :
    CDom c379_2 c379_1 ∧ CDom c379A_2 c379A_1 ∧ CDom c379E_2 c379E_1 ∧ CDom c378_1 c378_3 ∧
    CDom c378A_1 c378A_2 ∧ CDom c379_1 c379_5 := by decide

/-- General-part compliance: every frame respects the CP minimum of 1 month and the 20-year rule;
fine alternatives have max ≥ the CP minimum of 10 days. The only fine above the CP "em regra" 360
days are the 600 days of 379 n.º 2 / 379-A n.º 2. -/
theorem catalogue_wellformed :
    ∀ p ∈ intentional, cpMinPrison ≤ p.2.lo ∧ p.2.lo ≤ p.2.hi ∧ p.2.hi ≤ 240 ∧
      (∀ m, p.2.fine = some m → cpFineMin ≤ m) := by
  decide

def fineAbove : Option Nat → Bool
  | some m => decide (cpFineMax < m)
  | none => false

theorem fines_above_rule :
    (intentional.filter (fun p => fineAbove p.2.fine)).map Prod.fst = ["379-2", "379A-2"] := by
  decide

/-- Attempt. Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01) "Salvo disposição em
contrário, a tentativa só é punível se ao crime consumado respectivo corresponder pena superior a 3
anos de prisão." -/
def attemptPunishable (f : CFrame) : Bool := decide (36 < f.hi)

/-- Every intentional CVM crime is punishable when attempted (no explicit clause is needed). -/
theorem attempt_all : ∀ p ∈ intentional, attemptPunishable p.2 = true := by decide

/-- Halving preserves dominance (∀ frames), so 379-E keeps n.º 2 ≥ n.º 1 under negligence and
repair. -/
theorem halve_mono {q b : CFrame} (h : CDom q b) : CDom (halve q) (halve b) := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨Nat.div_le_div_right h1, Nat.div_le_div_right h2, ?_⟩
  simp only [halve]
  revert h3
  cases q.fine <;> cases b.fine <;> simp <;> omega

/-- Negligence (n.º 3) and repair (n.º 5) cumulated: the doubly-halved frames (3–18 and 6–24
months) still respect the CP 1-month minimum; in general double halving keeps the CP minimum iff
the original minimum is ≥ 4 months. -/
theorem double_halve_min (f : CFrame) : cpMinPrison ≤ (halve (halve f)).lo ↔ 4 ≤ f.lo := by
  simp only [halve, cpMinPrison]; omega

theorem e379_double_halved :
    halve (halve c379E_1) = ⟨3, 18, none⟩ ∧ halve (halve c379E_2) = ⟨6, 24, none⟩ := by decide

/-- Prescription of criminal procedure by abstract maximum (months).
Source: DL 48/1995 [corpo] art. 118 n.º 1 a) i), b)–d) (vigor 2024-02-14) "15 anos [...] cujo
limite máximo for superior a 10 anos"; "10 anos, [...] igual ou superior a 5 anos, mas que não
exceda 10 anos"; "5 anos, [...] igual ou superior a 1 ano, mas inferior a 5 anos"; "2 anos, nos
casos restantes". Art. 118 n.º 4: with alternative prison/fine "só a primeira é considerada". -/
def prescYears (hiMonths : Nat) : Nat :=
  if 120 < hiMonths then 15 else if 60 ≤ hiMonths then 10 else if 12 ≤ hiMonths then 5 else 2

theorem prescYears_mono {a b : Nat} (h : a ≤ b) : prescYears a ≤ prescYears b := by
  unfold prescYears; split <;> split <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- Art. 118 n.º 2: "são tomados em conta os elementos que pertençam ao tipo de crime, mas não as
circunstâncias agravantes ou atenuantes". Negligence (379-E n.º 3) is a type element, repair
(379-E n.º 5) a post-fact attenuating circumstance. Reading T (statute): only negligence counts.
Reading N (naive): both count. -/
def prescT (f : CFrame) (negligent _repaired : Bool) : Nat :=
  prescYears (if negligent then (halve f).hi else f.hi)
def prescN (f : CFrame) (negligent repaired : Bool) : Nat :=
  prescYears ((if repaired then halve else id) (if negligent then halve f else f)).hi

/-- FINDING: for 379-E, negligence halves the prescription period (10 → 5 years for both n.ºs),
while repair under n.º 5 does not touch it under art. 118 n.º 2; the naive reading would let a
post-fact repair shorten the limitation period retroactively from 10 to 5 years. -/
theorem e379_prescription :
    prescT c379E_1 false true = 10 ∧ prescT c379E_1 true false = 5 ∧
    prescT c379E_2 false true = 10 ∧ prescT c379E_2 true false = 5 ∧
    prescN c379E_1 false true = 5 ∧ prescN c379E_2 false true = 5 := by decide

/-- Accessory penalties (months). Source: DL 486/1999 [anexo] art. 380 n.º 1 a)–b), n.º 2
(vigor 2017-05-31) "Interdição, por prazo não superior a cinco anos [...]"; "Interdição, por prazo
não superior a 12 meses, de negociar por conta própria"; "Os prazos [...] são elevados ao dobro
[...] caso o arguido já tenha sido previamente condenado pela prática de abuso de informação
privilegiada ou por manipulação de mercado." -/
def crimeAccessoryMax (tradingBan prior : Bool) : Nat :=
  (if tradingBan then 12 else 60) * (if prior then 2 else 1)

/-- Administrative accessory sanctions. Source: DL 486/1999 [anexo] art. 404 n.ºs 2–3
(vigor 2023-05-29) "a) A cinco anos nos casos das sanções previstas nas alíneas b), c) e h); b) A 12
meses, no caso da sanção prevista na alínea f)"; "elevados ao dobro [...] caso a condenação respeite
à prática dolosa de contraordenação muito grave e o arguido já tenha sido previamente condenado pela
prática de uma infração dessa natureza." -/
def coimaAccessoryMax (tradingBan doloMuitoGrave priorSame : Bool) : Nat :=
  (if tradingBan then 12 else 60) * (if doloMuitoGrave && priorSame then 2 else 1)

/-- The two regimes coincide on the base limits and on the doubled limit, but the administrative
doubling needs an extra condition (dolo + muito grave), and is strictly lower without it.
Modelling choice: the single flag `ps` stands for both "prior conviction" conditions, although
380 n.º 2 (prior insider dealing / manipulation crime) and 404 n.º 3 (prior dolo muito grave
contraordenação) refer to different prior offences; the comparison is only of the structure. -/
theorem accessory_parallel (tb dmg ps : Bool) :
    coimaAccessoryMax tb dmg ps ≤ crimeAccessoryMax tb ps ∧
    coimaAccessoryMax tb true true = crimeAccessoryMax tb true ∧
    coimaAccessoryMax tb false true < crimeAccessoryMax tb true := by
  cases tb <;> cases dmg <;> cases ps <;> decide

/-! ## 6. Contraordenações: coima frames (art. 388) -/

inductive Sev
  | menosGrave
  | grave
  | muitoGrave
  deriving DecidableEq, Repr

def Sev.rank : Sev → Nat
  | .menosGrave => 0
  | .grave => 1
  | .muitoGrave => 2

/-- Minimum coima (cents). Source: DL 486/1999 [anexo] art. 388 n.º 1 (vigor 2026-09-01)
"a) Entre (euro) 25 000 e (euro) 5 000 000, quando sejam qualificadas como muito graves; b) Entre
(euro) 12 500 e (euro) 2 500 000, quando sejam qualificadas como graves; c) Entre (euro) 5 000 e
(euro) 1 000 000, quando sejam qualificadas como menos graves." -/
def coimaLo : Sev → Int
  | .muitoGrave => 2500000
  | .grave => 1250000
  | .menosGrave => 500000
/-- Maximum coima (cents). Source: DL 486/1999 [anexo] art. 388 n.º 1 (vigor 2026-09-01). -/
def coimaHi : Sev → Int
  | .muitoGrave => 500000000
  | .grave => 250000000
  | .menosGrave => 100000000

/-- Turnover rate (milli-percent). Source: DL 486/1999 [anexo] art. 388 n.º 2 b)–d)
(vigor 2026-09-01) "10 % do volume de negócios"; "2 %"; "0,8 %". -/
def turnoverRate : Sev → Int
  | .muitoGrave => 10000
  | .grave => 2000
  | .menosGrave => 800
/-- Source: DL 486/1999 [anexo] art. 388 n.º 2 e) (vigor 2026-09-01) "Nas contraordenações por uso
ou transmissão de informação privilegiada e manipulação de mercado, 15 % do volume de negócios". -/
def abuseRate : Int := 15000

/-- Elevated maximum (units of 10⁻⁵ cent), reading E ("é elevado ao maior"): the base maximum is
only ever raised. `b` = economic benefit (cents), `T` = turnover (cents), `abuse` = market abuse.
Source: DL 486/1999 [anexo] art. 388 n.º 2 (vigor 2026-09-01) "O limite máximo da coima aplicável
é elevado ao maior dos seguintes valores: a) O triplo do benefício económico obtido [...]". -/
def hiEl (s : Sev) (b T : Int) (abuse : Bool) : Int :=
  max (max (coimaHi s * 100000) (3 * b * 100000))
    (T * (if abuse then max abuseRate (turnoverRate s) else turnoverRate s))

/-- Reading R ("replaced by the greatest of a)–e)"), ignoring the n.º 1 maximum. -/
def hiR (s : Sev) (b T : Int) (abuse : Bool) : Int :=
  max (3 * b * 100000)
    (T * (if abuse then max abuseRate (turnoverRate s) else turnoverRate s))

theorem coima_lo_strict : coimaLo .menosGrave < coimaLo .grave ∧ coimaLo .grave < coimaLo .muitoGrave :=
  by decide
theorem coima_hi_strict : coimaHi .menosGrave < coimaHi .grave ∧ coimaHi .grave < coimaHi .muitoGrave :=
  by decide

/-- Every frame spans exactly a factor 200. -/
theorem coima_ratio_200 : ∀ s : Sev, coimaHi s = 200 * coimaLo s := by
  intro s; cases s <;> decide

/-- FINDING: the frames overlap massively: each frame's minimum lies below the maximum of every
milder frame, so a "grave" offence can be fined less than a "menos grave" one. -/
theorem coima_overlap : ∀ s s' : Sev, s.rank < s'.rank → coimaLo s' < coimaHi s := by
  intro s s' h; cases s <;> cases s' <;> simp [Sev.rank] at h <;> decide

/-- The elevated maximum is monotone in benefit and turnover (∀ severities). -/
theorem hiEl_mono {s : Sev} {b b' T T' : Int} {ab : Bool} (hb : b ≤ b') (hT : T ≤ T') : hiEl s b T ab ≤ hiEl s b' T' ab := by
  unfold hiEl
  have hr : 0 ≤ (if ab then max abuseRate (turnoverRate s) else turnoverRate s) := by
    cases s <;> cases ab <;> decide
  have h1 : T * (if ab then max abuseRate (turnoverRate s) else turnoverRate s) ≤
      T' * (if ab then max abuseRate (turnoverRate s) else turnoverRate s) :=
    Int.mul_le_mul_of_nonneg_right hT hr
  have h2 : 3 * b * 100000 ≤ 3 * b' * 100000 := by omega
  omega

/-- Severity order is preserved by the elevation for every benefit and turnover. -/
theorem hiEl_sev_mono (b T : Int) (ab : Bool) (h0 : 0 ≤ T) :
    hiEl .menosGrave b T ab ≤ hiEl .grave b T ab ∧ hiEl .grave b T ab ≤ hiEl .muitoGrave b T ab := by
  unfold hiEl turnoverRate abuseRate coimaHi
  cases ab <;> simp only [if_true, if_false, Bool.false_eq_true, show max (15000:Int) 10000 = 15000 from rfl, show max (15000:Int) 2000 = 15000 from rfl, show max (15000:Int) 800 = 15000 from rfl] <;> omega

/-- FINDING: reading R is incoherent with "elevado": with no benefit and small turnover it *lowers*
the maximum below the n.º 1 limit (even to 0). Reading E never does. -/
theorem readingR_lowers : hiR .muitoGrave 0 0 false = 0 ∧
    ∀ s b T ab, coimaHi s * 100000 ≤ hiEl s b T ab := by
  refine ⟨by decide, ?_⟩
  intro s b T ab; unfold hiEl; omega

/-- FINDING (turnover cliff): a "menos grave" offence by a firm with turnover above 625 M€ carries a
higher maximum than the base maximum of a "muito grave" one; precisely, ∀ T: -/
theorem menosGrave_beats_muitoGrave_iff (T : Int) :
    coimaHi .muitoGrave * 100000 < hiEl .menosGrave 0 T false ↔ 62500000000 < T := by
  unfold hiEl coimaHi turnoverRate; simp only [Bool.false_eq_true, if_false]; omega

/-- The benefit route raises the maximum iff the benefit exceeds a third of the base maximum. -/
theorem benefit_raises_iff (s : Sev) (b : Int) :
    coimaHi s * 100000 < 3 * b * 100000 ↔ 3 * b > coimaHi s := by omega

/-- Market abuse (15 %) always dominates the plain muito grave turnover route. -/
theorem abuse_dominates (b T : Int) (h0 : 0 ≤ T) :
    hiEl .muitoGrave b T false ≤ hiEl .muitoGrave b T true := by
  unfold hiEl turnoverRate abuseRate
  simp only [if_true, Bool.false_eq_true, if_false, show max (15000:Int) 10000 = 15000 from rfl]
  omega

/-! ### Classification rules (arts. 389, 392, 399, 400, 402-A, 403) -/

/-- Art. 389: information offences. `regulated` = instruments traded on a regulated market;
`value` = value of the operation (cents); `cap` = the "limite máximo da coima prevista para as
contra-ordenações graves" (base reading: `coimaHi .grave`).
Source: DL 486/1999 [anexo] art. 389 n.ºs 1, 3 a) (vigor 2022-01-01) "Constitui contra-ordenação
muito grave: a) A comunicação ou divulgação [...] de informação que não seja completa, verdadeira
[...]"; "Constitui contra-ordenação grave [...] a) Prática de factos referidos nos números
anteriores, se os valores mobiliários [...] não forem negociados em mercado regulamentado e se a
operação tiver valor igual ou inferior ao limite máximo da coima prevista para as contra-ordenações
graves" -/
def class389 (regulated : Bool) (value cap : Int) : Sev :=
  if !regulated && value ≤ cap then .grave else .muitoGrave

/-- FINDING (cliff, base reading): one cent above 2,5 M€ of operation value doubles the maximum coima
(2,5 M€ → 5 M€) and the minimum (12 500 € → 25 000 €). -/
theorem cliff389 :
    coimaHi (class389 false (coimaHi .grave) (coimaHi .grave)) = 250000000 ∧
    coimaHi (class389 false (coimaHi .grave + 1) (coimaHi .grave)) = 500000000 ∧
    coimaLo (class389 false (coimaHi .grave + 1) (coimaHi .grave)) =
      2 * coimaLo (class389 false (coimaHi .grave) (coimaHi .grave)) := by decide

/-- The 389 classification is monotone in the operation value for any cap (∀ v ≤ v'). -/
theorem class389_mono (r : Bool) {v v' cap : Int} (h : v ≤ v') :
    (class389 r v cap).rank ≤ (class389 r v' cap).rank := by
  unfold class389
  cases r <;> simp only [Bool.not_true, Bool.not_false, Bool.true_and, Bool.false_and]
  · by_cases h1 : v ≤ cap <;> by_cases h2 : v' ≤ cap <;> simp [h1, h2, Sev.rank] <;> omega
  · simp [Sev.rank]

/-- Elevated-cap reading: a larger cap (388 n.º 2 elevation) can only downgrade (∀ value). -/
theorem class389_cap_antitone (r : Bool) (v : Int) {cap cap' : Int} (h : cap ≤ cap') :
    (class389 r v cap').rank ≤ (class389 r v cap).rank := by
  unfold class389
  cases r <;> simp only [Bool.not_true, Bool.not_false, Bool.true_and, Bool.false_and]
  · by_cases h1 : v ≤ cap <;> by_cases h2 : v ≤ cap' <;> simp [h1, h2, Sev.rank] <;> omega
  · simp [Sev.rank]

/-- Facts relevant to the residual rule of art. 400. -/
structure Facts400 where
  /-- b) intermediary / managing entity / algorithmic trader … -/
  supervisedAgent : Bool
  /-- c) secrecy on CMVM supervision -/
  secrecy : Bool
  /-- d) duties under the market-abuse regulation -/
  mar : Bool
  /-- e) benchmarks -/
  benchmark : Bool
  /-- f) conflicts of interest of institutional investors -/
  instConflict : Bool
  /-- g) public offers / admission to trading -/
  offers : Bool
  /-- h) prudential matters -/
  prudential : Bool
  /-- i) collective investment undertakings -/
  oic : Bool
  /-- j) systematic internalisation; k) post-trade risk reduction -/
  internalOrPostTrade : Bool
  deriving DecidableEq, Repr

/-- Every class some alínea of art. 400 assigns.
Source: DL 486/1999 [anexo] art. 400 (vigor 2026-09-01) "a) Contraordenação menos grave; b)
Contraordenação grave, quando o agente seja intermediário financeiro [...]; c) [...] muito grave
[...] segredo [...]; d) [...] grave [...] abuso de mercado; e) [...] muito grave [...] índices de
referência; f) [...] grave [...] investidores institucionais; g) [...] muito grave [...] ofertas
[...]; h) [...] muito grave [...] prudencial; i) [...] grave [...] organismos de investimento
coletivo; j) [...] muito grave [...] internalização sistemática; k) [...] muito grave [...]". -/
def classes400 (x : Facts400) : List Sev :=
  [.menosGrave] ++
  (if x.supervisedAgent then [.grave] else []) ++
  (if x.secrecy then [.muitoGrave] else []) ++
  (if x.mar then [.grave] else []) ++
  (if x.benchmark then [.muitoGrave] else []) ++
  (if x.instConflict then [.grave] else []) ++
  (if x.offers then [.muitoGrave] else []) ++
  (if x.prudential then [.muitoGrave] else []) ++
  (if x.oic then [.grave] else []) ++
  (if x.internalOrPostTrade then [.muitoGrave] else [])

def maxRank (l : List Sev) : Nat := l.foldr (fun s m => max s.rank m) 0

/-- FINDING: alínea a) (menos grave) applies to every residual violation, so whenever any other
alínea applies art. 400 assigns two different classes to the same fact: the text only becomes a
function under a "most severe applicable" (or "most specific") reading. Example: an intermediary
breaching an offer duty is grave by b) and muito grave by g). -/
theorem classes400_conflict :
    classes400 ⟨true, false, false, false, false, true, false, false, false⟩ =
      [.menosGrave, .grave, .muitoGrave] := by decide

/-- General form (∀ facts): alínea a) always applies, and as soon as any of b)–k) applies the list
of classes contains a class other than menos grave, so the literal text assigns ≥ 2 distinct
classes (at most 3 exist). -/
theorem classes400_conflict_all (x : Facts400)
    (h : x ≠ ⟨false, false, false, false, false, false, false, false, false⟩) :
    Sev.menosGrave ∈ classes400 x ∧ ∃ s ∈ classes400 x, s ≠ Sev.menosGrave := by
  obtain ⟨a, b, c, d, e, f, g, i, j⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases i <;>
    cases j <;> first | exact absurd rfl h | decide

/-- Under the most-severe reading, being a supervised agent (alínea b)) never lowers the class
(∀ facts). Only this flag is proved monotone here. -/
theorem maxRank400_agent_mono (x : Facts400) :
    maxRank (classes400 { x with supervisedAgent := false }) ≤
      maxRank (classes400 { x with supervisedAgent := true }) := by
  obtain ⟨a, b, c, d, e, f, g, h, i⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;> cases i <;>
    decide

/-- Art. 392 n.º 5: closed companies / non-admitted securities are downgraded to menos grave.
Source: DL 486/1999 [anexo] art. 392 n.º 5 (vigor 2022-01-01) "Constituem contra-ordenação menos
grave os factos referidos nos número anteriores quando relativos a valores mobiliários emitidos por
sociedades fechadas ou não admitidos à negociação em mercado regulamentado." -/
def class392 (base : Sev) (closedOrNotAdmitted : Bool) : Sev :=
  if closedOrNotAdmitted then .menosGrave else base

/-- The 392 n.º 5 downgrade never raises the class (∀ base). -/
theorem class392_le (base : Sev) (c : Bool) : (class392 base c).rank ≤ base.rank := by
  unfold class392; cases c <;> cases base <;> decide

/-- Art. 399 n.º 2 escalation: persistent non-compliance after notification with an express
warning is punished with the muito grave coima. (403 n.º 4 — breach of an injunction — escalates
without any express-warning condition; it corresponds to `escalate s true true`.)
Source: DL 486/1999 [anexo] art. 399 n.º 2 (vigor 1900-01-01) "é aplicável a coima correspondente às
contra-ordenações muito graves, desde que a notificação da CMVM contenha a indicação expressa";
art. 403 n.º 4 (vigor 2017-05-31) "o agente incorre na sanção prevista para as contraordenações
muito graves". -/
def escalate (s : Sev) (persisted expressWarning : Bool) : Sev :=
  if persisted && expressWarning then .muitoGrave else s

theorem escalate_ge (s : Sev) (p w : Bool) : s.rank ≤ (escalate s p w).rank := by
  unfold escalate; cases s <;> cases p <;> cases w <;> decide

/-- Art. 402-A n.º 1: repeated homogeneous conduct is one offence "a que se aplica a sanção abstrata
mais grave". Source: DL 486/1999 [anexo] art. 402-A n.º 1 (vigor 2017-05-31). -/
theorem unity_dominates (l : List Sev) : ∀ s ∈ l, s.rank ≤ maxRank l := by
  induction l with
  | nil => simp
  | cons t l ih =>
    intro s hs
    simp only [List.mem_cons] at hs
    simp only [maxRank, List.foldr] at ih ⊢
    rcases hs with rfl | hs
    · omega
    · have := ih s hs; omega

/-! ### Extraordinary mitigation (art. 405-A) -/

/-- A coima `x` (cents) is admissible in frame `s` reduced by the factor `p/q` (limits `lo·p/q`,
`hi·p/q`, compared exactly by cross-multiplication). -/
def AdmRed (s : Sev) (p q : Int) (x : Int) : Prop :=
  coimaLo s * p ≤ x * q ∧ x * q ≤ coimaHi s * p

/-- Source: DL 486/1999 [anexo] art. 405-A n.ºs 1, 3 (vigor 2017-05-31) "reduz a coima [...] de um
terço nos seus limites legais mínimos e máximos" (confession; and, separately, collaboration):
factor 2/3. Art. 405-A n.º 4: "se o arguido confessar os factos e, em simultâneo, colaborar [...] a
coima e as sanções acessórias previstas na lei são reduzidas a metade nos seus limites mínimos e
máximos": factor 1/2. Cumulating n.º 1 and n.º 3 multiplicatively gives (2/3)² = 4/9 (additively
1 − 1/3 − 1/3 = 1/3, still below 1/2, so the finding below holds under both readings). -/
def factorConfess : Int × Int := (2, 3)
def factorBoth : Int × Int := (1, 2)
def factorCumulative : Int × Int := (4, 9)

/-- FINDING: n.º 4 is *less* favourable than successive application of n.ºs 1 and 3: for every
positive limit `L`, `4L/9 < L/2 < 2L/3`. So n.º 4 only makes sense as a rule excluding cumulation;
read as an extra option, it would never be chosen. -/
theorem mitigation_order (L : Int) (h : 0 < L) : L * 4 * 2 < L * 1 * 9 ∧ L * 1 * 3 < L * 2 * 2 := by
  omega

/-- FINDING: the n.º 4 halving maps the muito grave frame exactly onto the grave frame (∀ x). -/
theorem halved_muitoGrave_eq_grave (x : Int) :
    AdmRed .muitoGrave 1 2 x ↔ (coimaLo .grave ≤ x ∧ x ≤ coimaHi .grave) := by
  simp only [AdmRed, coimaLo, coimaHi]; omega

/-- … but the halved grave frame is not the menos grave frame (6 250 € … 1 250 000 € vs 5 000 € …
1 000 000 €): neither contains the other. -/
theorem halved_grave_ne_menos :
    (AdmRed .grave 1 2 112500000 ∧ ¬ (112500000 ≤ coimaHi .menosGrave)) ∧
    (coimaLo .menosGrave ≤ 600000 ∧ ¬ AdmRed .grave 1 2 600000) := by
  simp only [AdmRed, coimaLo, coimaHi]; omega

/-- Reductions by any non-negative factor never empty a frame (∀ s, p ≥ 0). -/
theorem red_nonempty (s : Sev) (p : Int) (hp : 0 ≤ p) :
    coimaLo s * p ≤ coimaHi s * p := by
  cases s <;> simp only [coimaLo, coimaHi] <;> omega

/-! ### Summary procedure (art. 414) and defence (art. 414-A) -/

/-- Summary ceiling, base reading: one quarter of the n.º 1 maximum.
Source: DL 486/1999 [anexo] art. 414 n.º 1 (vigor 1900-01-01) "aplicar uma coima cuja medida
concreta não exceda um quarto do limite máximo da moldura abstratamente prevista para a infração."
-/
def summaryCap (s : Sev) : Int := coimaHi s / 4

/-- Elevated reading: one quarter of the 388 n.º 2 elevated maximum (units of 10⁻⁵ cent). -/
def summaryCapEl (s : Sev) (b T : Int) (ab : Bool) : Int := hiEl s b T ab / 4

/-- The summary procedure is always available inside the frame: a quarter of the maximum is above
the minimum for every class (because each frame spans ×200 ≥ ×4) … -/
theorem summary_nonempty (s : Sev) : coimaLo s ≤ summaryCap s := by
  cases s <;> decide

/-- … and this holds for any frame with ratio ≥ 4 (∀ lo hi). -/
theorem summary_nonempty_general (lo hi : Int) (h : 4 * lo ≤ hi) : lo ≤ hi / 4 := by omega

/-- The elevated reading never lowers the summary ceiling (∀ s b T). -/
theorem summaryCapEl_ge (s : Sev) (b T : Int) (ab : Bool) :
    summaryCap s * 100000 ≤ summaryCapEl s b T ab := by
  unfold summaryCap summaryCapEl
  have := (readingR_lowers).2 s b T ab
  cases s <;> simp only [coimaHi] at this ⊢ <;> omega

/-- Summary ceilings are ordered by severity, and the muito grave summary ceiling (1,25 M€) lies
inside the grave frame, the grave one (625 k€) inside the menos grave frame. -/
theorem summary_ladder :
    summaryCap .menosGrave < summaryCap .grave ∧ summaryCap .grave < summaryCap .muitoGrave ∧
    summaryCap .muitoGrave ≤ coimaHi .grave ∧ summaryCap .grave ≤ coimaHi .menosGrave := by decide

/-- Source: DL 486/1999 [anexo] art. 414 n.ºs 4–5 (vigor 1900-01-01) "o direito de a recusar ou a
aceitar, no prazo de 10 dias, pagando nesse prazo a respetiva coima". -/
def summaryAcceptDays : Nat := 10

/-- Witnesses. Source: DL 486/1999 [anexo] art. 414-A n.ºs 3–4 (vigor 1900-01-01) "O arguido pode
indicar até três testemunhas por cada infração que lhe é imputada, não podendo exceder, no total, o
número de 12 testemunhas."; "[...] depor exclusivamente sobre a sua situação económica [...] não
podem exceder o número de duas." Reading I: the two character witnesses are inside the 12;
reading O: on top. -/
def witnessesI (n : Nat) : Nat := min (3 * n) 12
def witnessesO (n : Nat) : Nat := min (3 * n) 12 + 2

/-- The global cap of 12 binds exactly from the 5th imputed infraction on (∀ n). -/
theorem witness_cap_binds_iff (n : Nat) : witnessesI n < 3 * n ↔ 5 ≤ n := by
  unfold witnessesI; omega

/-- Under reading O, a single infraction allows 5 witnesses, more than the per-infraction cap of 3:
reading O always exceeds one of the two caps (∀ n); reading I respects both. -/
theorem witness_readings (n : Nat) :
    (witnessesI n ≤ 3 * n ∧ witnessesI n ≤ 12) ∧ (3 * n < witnessesO n ∨ 12 < witnessesO n) := by
  unfold witnessesI witnessesO; omega

/-- Defence period. Source: DL 486/1999 [anexo] art. 414-A n.º 1 (vigor 1900-01-01) "em prazo
fixado pela CMVM entre 10 e 30 dias úteis". -/
def defenceOk (d : Nat) : Prop := 10 ≤ d ∧ d ≤ 30

/-- Suspension of the sanction (months). Source: DL 486/1999 [anexo] art. 415 n.º 3
(vigor 2022-01-01) "O tempo de suspensão da sanção é fixado entre três meses e cinco anos". -/
def suspensionOk (m : Nat) : Prop := 3 ≤ m ∧ m ≤ 60

/-- Source: DL 486/1999 [anexo] art. 416 n.º 1 (vigor 2022-01-01) "esta remete os autos ao
Ministério Público no prazo de 20 dias úteis". -/
def remitWorkdays : Nat := 20

/-! ### Limitation (art. 418) and crime/contraordenação concurrence (art. 420) -/

/-- Source: DL 486/1999 [anexo] art. 418 n.º 1 (vigor 1900-01-01) "a) No prazo de oito anos, nas
contraordenações muito graves; e b) No prazo de cinco anos, nas contraordenações graves e menos
graves." -/
def prescCO : Sev → Nat
  | .muitoGrave => 8
  | _ => 5

/-- Source: DL 486/1999 [anexo] art. 418 n.º 5 (vigor 1900-01-01) "O prazo de prescrição das
sanções é de cinco anos". -/
def prescSanction : Nat := 5

theorem prescCO_mono (s s' : Sev) (h : s.rank ≤ s'.rank) : prescCO s ≤ prescCO s' := by
  cases s <;> cases s' <;> simp [Sev.rank] at h <;> decide

/-- Art. 399 n.º 2: the offence stays "grave" (n.º 1) but takes the muito grave coima. Reading C
(prescription follows the classification) vs reading S (follows the sanction frame): they differ by
3 years. -/
theorem order_breach_presc_readings :
    prescCO .grave = 5 ∧ prescCO (escalate .grave true true) = 8 := by decide

/-- Market-abuse contraordenações of 399-A n.º 1 a)–b) are muito grave and subsidiary to the crime.
Source: DL 486/1999 [anexo] art. 399-A n.º 1 a) (vigor 1900-01-01) "O uso ou transmissão de
informação privilegiada, exceto se tal facto constituir também crime"; art. 420 n.º 2
(vigor 2017-05-31) "há lugar apenas ao procedimento de natureza criminal". -/
def sev399A_1 : Sev := .muitoGrave

/-- FINDING: limitation inversion. The crime of insider dealing by a secondary insider (378 n.º 3,
max 4 years ⇒ 5 years under CP 118) prescribes *sooner* than the muito grave contraordenação of
insider dealing (399-A n.º 1 a), 8 years, 418 n.º 1 a)), which however applies only when the fact
is not also a crime; the supervisor omission (379 n.º 5) is included only as a comparison of
periods (it has no 399-A counterpart). For primary insiders and manipulation (max 5 or 8 years)
the crime lasts longer (10 years). -/
theorem presc_inversion :
    prescYears c378_3.hi < prescCO sev399A_1 ∧ prescYears c379_5.hi < prescCO sev399A_1 ∧
    prescCO sev399A_1 < prescYears c378_1.hi ∧ prescCO sev399A_1 < prescYears c379_2.hi := by
  decide

/-- Generic form (∀ max): a crime prescribes before the 8-year contraordenação iff its abstract
prison maximum is below 5 years. -/
theorem presc_crime_lt_co_iff (hi : Nat) : prescYears hi < prescCO .muitoGrave ↔ hi < 60 := by
  show prescYears hi < 8 ↔ _
  unfold prescYears; split <;> (try split) <;> (try split) <;> omega

end Law.Financeiro.CVM
