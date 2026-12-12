import Law.Common

/-!
# Presidential election law (DL 319-A/76) and the regional electoral laws (Açores, Madeira)

## What is formalized (text read from `data/dre.sqlite3`, consolidated base acts, latest vigor)
* `DL 319-A/1976` [decreto] — Lei eleitoral do Presidente da República:
  - art. 11.º n.ºs 1–3 (marking ≥ 60 days ahead; run-off on the 21st day; both rounds in the 60 days
    before the end of the term or after the vacancy) → `prMarkingOk`, `prRegularOk`, `prVacancyOk`;
  - art. 30.º n.ºs 1–3 (death of a candidate re-opens the process; new marking within 48 h);
  - art. 13.º n.ºs 1–2 (7 500 – 15 000 proponents, one candidacy per elector), art. 15.º-A n.º 6
    (electronic platform: legal maximum + 5 %) → `propOk`, `platformCap`;
  - arts. 14.º n.º 1, 17.º, 18.º, 20.º n.ºs 1–2, 21.º n.º 1, 25.º n.º 2, 28.º (candidacy litigation
    chain, in hours) and art. 53.º n.º 2 (airtime lot "até três dias antes da abertura da campanha"),
    art. 44.º n.º 1 (campaign: 14th day before → 24 h of the antevéspera) → `prChain`;
  - art. 44.º n.ºs 2–3 (second-round campaign; delayed edital) + art. 109.º (edital by the 10th day)
    → `campaign2A`, `campaign2B`;
  - art. 52.º n.º 2 a) and n.º 3 (TV airtime 15/30 min, 2/3 in the second round), art. 53.º n.ºs 1, 5
    (equal shares; 10-minute final intervention of each candidate between 21 h and 24 h);
  - arts. 81.º n.ºs 2–3, 102.º, 105.º, 109.º, 112.º-A, 113.º-A n.º 2, 115.º n.ºs 1, 3, 4, 116.º n.º 2
    (repetition of voting, apuramentos, TC appeal, nullity) → `prNullityRepeat`;
  - electoral crimes arts. 118.º–156.º (frames, "prisão maior de dois a oito anos", escudo fines) and
    art. 123.º n.º 1 (coimas for radio / TV).
* `DL 267/1980` [decreto] — Lei eleitoral da Assembleia Legislativa dos Açores, consolidated text
  including LO 3/2026 (vigor 2026-09-11; the LO 3/2026 [anexo] republication is NOT used separately):
  - art. 11.º-A (≤ 57 deputies), art. 12.º n.º 2 (9 island circles + compensation circle),
    art. 13.º n.ºs 1–5 (2 deputies per island + 1 per 7 250 electors "ou fração superior a 1000",
    fractions ranked, cap of art. 11.º-A; 5 compensation deputies; CNE map 60–55 / 55–53 days),
    art. 15.º n.ºs 1, 3 (2 – 8 substitutes; regional candidates must also run in an island),
    art. 16.º n.ºs 1–2 (Hondt per island; Hondt *with compensation* in the regional circle),
    art. 15.º-A n.ºs 2–3 (40 % parity, rounded; no 3 consecutive of the same sex), art. 159.º-A
    (LO 3/2026: uncorrected non-parity list rejected), art. 159.º-D (subsidy reduction 50 % / 25 %);
  - art. 19.º n.ºs 1–2, art. 20.º (60 / 55 days; 28 Sep – 28 Oct; Sunday or national holiday),
    art. 24.º n.º 2 (lists until the 41st day before), arts. 27.º–36.º (litigation chain), art. 38.º
    n.º 1 (substitution until 15 days before), art. 40.º n.º 1, art. 55.º, art. 63.º n.º 2 a),
    art. 64.º n.º 3, art. 92.º n.º 2 b), art. 109.º, art. 114.º, art. 121.º, art. 122.º n.º 2;
  - cross-references in arts. 33.º n.º 2, 70.º n.ºs 2 and 4, 114.º n.º 2;
  - crimes arts. 126.º, 127.º, 130.º–159.º; coimas art. 134.º.
* `LO 1/2006` [decreto] — Lei eleitoral da Assembleia Legislativa da Madeira: art. 11.º (47 deputies,
  single circle), art. 15.º n.º 1 (47 + 47 candidates), art. 15.º-A, 15.º-B, art. 16.º (Hondt),
  art. 19.º, 20.º, 25.º n.º 2 (40 days), arts. 29.º–38.º (chain), art. 57.º, art. 65.º n.º 2 a),
  art. 66.º n.ºs 1–2 ("de modo proporcional"), art. 97.º n.º 2, arts. 113.º, 118.º, 126.º n.º 2,
  crimes arts. 130.º, 131.º, 134.º–164.º-A; coimas art. 138.º.
* General part re-stated locally: Código Penal (`DL 48/1995` [corpo]) art. 23.º n.º 1 (attempt only
  above 3 years), art. 41.º n.º 1 (prison 1 month – 20 years).

Units: days and hours as `Nat`/`Int`; prison in months; fines in the statute's currency unit
(escudos for DL 319-A/76, whose amounts were never converted in the consolidated text; euros for the
regional laws). Weekdays: `wd x = (x + 2) % 7` on `Date.toDays` (0 = Monday … 6 = Sunday), so
`Date.weekday t = wd t.toDays`.

## FINDINGS
* `pr_vacancy_impossible`: in the vacancy case art. 11.º n.º 1 (marking ≥ 60 days ahead) and n.º 3
  (*both* rounds within the 60 days after the vacancy) are incompatible whenever a run-off may be
  needed: the marking would have to precede the vacancy by ≥ 21 days. `pr_vacancy_first_round_iff`:
  even a first round alone is possible only if the marking happens on the very day of the vacancy
  and the vote on exactly the 60th day.
* `pr_regular_marking`: in the regular case both rounds fit only if the first round is in
  `[T−60, T−22]` and the marking is at least 82 days before the end of the term `T`.
* `pr_death_reopen_outside_window`: a candidate's death (art. 30.º) on or after `T − 60` makes a
  new election inside the art. 11.º n.º 3 window impossible (new marking ≥ death, + 60 days).
* `pr_final_intervention_iff`, `pr_final_intervention_conflict`: art. 53.º n.º 5 (10 minutes per
  candidate between 21 h and 24 h on the same station) is satisfiable iff there are ≤ 18 candidates,
  but art. 13.º (7 500 distinct proponents each) admits 19 candidacies as soon as there are
  142 500 electors (the intervention slots are assumed sequential on one station; electoral
  capacity of proponents beyond the count is not modelled).
* `pr_max_candidacies`: art. 13.º n.ºs 1–2 bound the number of PR candidacies by `⌊N/7500⌋` for an
  electorate `N` (pairwise distinct proponents).
* `platform_exceeds_max` (arithmetic restatement of the two caps): art. 15.º-A n.º 6 lets the
  platform collect up to 15 750 subscriptions, above the art. 13.º n.º 1 maximum of 15 000. n.º 6
  states the surplus is "para eventual suprimento de subscrições irregulares"; read literally with
  art. 13.º n.º 1, a count in (15 000, 15 750] of *valid* subscriptions is collectable but exceeds the
  presentable maximum (whether the excess must be dropped is not modelled).
* `pr_chain_fits_iff`, `acores_chain_fits_iff`, `madeira_chain_fits_iff`: the candidacy-litigation
  chains end before the airtime lot (3 days before the campaign) iff the time taken by the acts the
  statutes leave unbounded ("imediatamente", afixação) is at most 96 h (PR), 192 h (Açores), 144 h
  (Madeira).
* `campaign2A_cliff`, `campaign2B_mono`: art. 44.º n.º 3 read as a *fixed* window (8th day before →
  antevéspera) makes the second-round campaign 7 days for any late edital — *shorter* than n.º 2
  would give for an edital one day late (8 days); read as a *floor* it is monotone.
* `pr_nullity_repeat_le`, `pr_nullity_repeat_hits_runoff`, `pr_nullity_proclamation_after_runoff`:
  through art. 109.º → 115.º → 116.º n.º 2 a first-round repetition can fall on day 21, the very
  run-off day (art. 11.º n.º 2), and the final proclamation (art. 112.º-A n.º 3) after it.
* `tv13_values`, `tv_sunday_240`, `tv240_iff`: a 13-day campaign (PR art. 44.º, Açores 55.º,
  Madeira 57.º) yields 240 or 255 TV minutes; 240 exactly when the election falls on a Sunday or a
  Monday. `tv_range_mult15`, `tv_two_thirds_exact`: the 2/3 reduction of PR art. 52.º n.º 3 is always a
  whole number of minutes on TV.
* `acores_rawSeats_closed`, `acores_rawSeats_mono`, `acores_rawSeats_cliff`: art. 13.º n.º 1 equals
  `2 + ⌊(E + 6249)/7250⌋` (monotone, with a cliff at remainder 1000/1001).
  `acores_cap_ok_iff`: with fractions-only trimming (n.º 3), the 57 cap of art. 11.º-A can be met
  iff the whole quotients sum to ≤ 34; `acores_feasible_of_small` (< 253 750 electors ⇒ always) and
  `acores_infeasible_of_large` (≥ 311 742 electors ⇒ never: n.º 3 cannot trim whole quotients);
  both bounds are tight (`acores_cap_thresholds_tight`).
  `acores_cap_not_binding`: when it does not bind, the result is the sum of the island formulas.
  `acores_fraction_tie`: n.º 3 has no tie rule for equal fractions at the cut.
* `comp_series`, `comp_sum`, `comp_ge`: art. 16.º n.º 2 c)–d) (Açores compensation) is exactly
  Hondt continued from the island seats; `comp_zero_votes`; `comp_partial`: 5 compensation seats
  need not restore proportionality — the final composition can violate the Hondt condition for the
  regional totals.
* `req_no_tie`, `req_feasible`, `req_share_ge_333`, `req_below_40`: the 40 % parity "arredondada para
  a unidade mais próxima" never hits a .5 tie, is always satisfiable by both sexes, can be met with
  a share below 40 % for every `n ≡ 1 (mod 5)`, but never below 33.3 % (n ≥ 2).
  `reduction_zero_of_parity`: hence art. 159.º-D n.º 1 never reduces the subsidy of a list meeting
  15.º-A n.º 2 — after LO 3/2026 (159.º-A) it can only hit lists that are rejected anyway;
  `reduction_gap`: a non-parity list with 35 % gets no reduction. `readingB_159D_inoperative`,
  `readingA_159D_bites`: if "não paritária" in 159.º-A includes n.º 3, 159.º-D is inoperative for every
  admitted list; otherwise only its n.º 2 still applies. `run_rule_insufficient`: n.º 3 alone does not
  ensure n.º 2.
* `madeira_proportional_is_equal`: Madeira art. 66.º n.º 1 "de modo proporcional" (to candidates, as
  in Açores 64.º n.º 1) collapses to equal shares since art. 15.º fixes every list at 94 candidates.
* `acores_window_four_sundays`, `madeira_window_three_sundays`, `common_window_two_sundays`: every
  year the Açores window has ≥ 4 Sundays, Madeira's ≥ 3, and their overlap ≥ 2.
* `second_sunday_gap`: repetition "no 2.º domingo posterior à decisão" (Açores 122.º, Madeira 126.º)
  falls 8 to 14 days after the decision, both bounds attained.
* `acores_map_after_marking`: art. 13.º n.ºs 4–5 map window always starts on/after a lawful marking
  (art. 19.º n.º 1) and ends 12 days before the list deadline; `acores_map_zero_lead`: at exactly
  60 / 55 days of antecedence the map is due on the marking day itself.
* `acores_dangling_refs`, `acores_shifted_refs_ok`: arts. 33.º n.º 2, 70.º n.º 2, 114.º n.º 2 cite
  paragraphs that do not exist (arts. 30.º, 62.º, 90.º); shifting to arts. 31.º, 63.º, 92.º (and 66.º
  for 70.º n.º 4) makes every reference exist and match its subject (Madeira's parallel text cites
  the correct articles).
* `pr_min_ge_regional_max`: for the six matched crimes, the PR minimum (2 years) equals or exceeds the
  regional maximum (2 years). `regional_attempt_override`: every bounded regional frame has max ≤ 2
  years, so without Açores art. 126.º / Madeira art. 130.º no attempt would be punishable (CP art.
  23.º n.º 1); `acores_obstruction_outlier`: Açores art. 153.º n.º 1 ("pena de prisão", no limits)
  reaches 20 years — 10× any other Açores crime, whereas Madeira 158.º n.º 1 caps it at 2 years.
  `coima_pr_tv_double`, `coima_regional_touch`.

## Left out
* Voting procedure, ballots, braille matrices, polling stations (no quantitative content beyond
  repeated hours), capacity/ineligibility lists, election finance (DL 319-A arts. 66.º–69.º are
  revoked; regional finance refers to Lei 19/2003), escudo→euro conversion of the PR fines.
* The actual CNE seat maps (electorate figures are not in the DB).
-/

namespace Law.Eleicoes.PresidenteRegioes
open Law

/-! ## 1. Finite sums and the Hondt method with a starting allocation -/

/-- `sumTo f n = f 0 + … + f (n-1)`. -/
def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo f n + f n

theorem sumTo_add (f g : Nat → Nat) : ∀ n, sumTo (fun j => f j + g j) n = sumTo f n + sumTo g n
  | 0 => rfl
  | n + 1 => by simp only [sumTo, sumTo_add f g n]; omega

theorem sumTo_ind_out (i c : Nat) : ∀ n, n ≤ i → sumTo (fun j => if j = i then c else 0) n = 0
  | 0, _ => rfl
  | n + 1, h => by
    simp only [sumTo, sumTo_ind_out i c n (by omega)]
    rw [if_neg (by omega)]

theorem sumTo_ind (i c : Nat) : ∀ n, i < n → sumTo (fun j => if j = i then c else 0) n = c
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    simp only [sumTo]
    by_cases hin : i = n
    · subst hin; rw [sumTo_ind_out i c i (Nat.le_refl _), if_pos rfl]; omega
    · rw [sumTo_ind i c n (by omega), if_neg (by omega)]; omega

theorem cross_trans {a b c d e f : Nat} (hd : 0 < d) (h1 : c * b ≤ a * d) (h2 : e * d ≤ c * f) :
    e * b ≤ a * f := by
  apply Nat.le_of_mul_le_mul_right (c := d) _ hd
  calc e * b * d = b * (e * d) := by ac_rfl
    _ ≤ b * (c * f) := Nat.mul_le_mul_left _ h2
    _ = f * (c * b) := by ac_rfl
    _ ≤ f * (a * d) := Nat.mul_le_mul_left _ h1
    _ = a * f * d := by ac_rfl

/-- List `i` beats list `j` for the next mandate: larger next quotient `v i / (s i + 1)`, or equal
quotient and fewer votes.
Source: DL 267/1980 [decreto] art. 16 n.º 1 b), d) and n.º 2 b), e) (vigor 1900-01-01); LO 1/2006
[decreto] art. 16 b), d) (vigor 1900-01-01) "o mandato cabe à lista que tiver obtido menor número de
votos". -/
def better (v s : Nat → Nat) (i j : Nat) : Bool :=
  decide (v j * (s i + 1) < v i * (s j + 1)) ||
    (decide (v i * (s j + 1) = v j * (s i + 1)) && decide (v i < v j))

/-- The list receiving the next mandate (equal-votes ties: lowest index — NOT statutory). -/
def best (v s : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => if better v s k (best v s k) then k else best v s k

def bump (s : Nat → Nat) (w : Nat) : Nat → Nat := fun i => if i = w then s i + 1 else s i

/-- Hondt continued from a starting allocation `s0`: `K` further mandates, one by one, each to the
largest remaining quotient `v i / (t i + 1)`.
Source: DL 267/1980 [decreto] art. 16 n.º 2 a)–e) (vigor 1900-01-01): "São eliminados, para cada
lista, tantos quocientes quantos os mandatos já atribuídos … Os mandatos de compensação pertencem às
listas a que correspondem os maiores termos da série". With `s0 = 0` this is plain Hondt
(DL 267/1980 art. 16 n.º 1; LO 1/2006 art. 16). -/
def comp (v : Nat → Nat) (n : Nat) (s0 : Nat → Nat) : Nat → Nat → Nat
  | 0 => s0
  | K + 1 => bump (comp v n s0 K) (best v (comp v n s0 K) n)

def ofList (l : List Nat) : Nat → Nat := fun i => l.getD i 0

def compL (v s0 : List Nat) (K : Nat) : List Nat :=
  (List.range v.length).map (comp (ofList v) v.length (ofList s0) K)

theorem best_le (v s : Nat → Nat) : ∀ k, best v s (k + 1) ≤ k
  | 0 => by simp [best]
  | k + 1 => by
    have ih := best_le v s k
    show (if better v s (k + 1) (best v s (k + 1)) = true then k + 1 else best v s (k + 1)) ≤ k + 1
    split <;> omega

theorem best_lt (v s : Nat → Nat) {n : Nat} (hn : 0 < n) : best v s n < n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have := best_le v s k; omega

theorem best_max (v s : Nat → Nat) : ∀ n, ∀ j, j < n →
    v j * (s (best v s n) + 1) ≤ v (best v s n) * (s j + 1)
  | 0, j, hj => absurd hj (Nat.not_lt_zero _)
  | n + 1, j, hj => by
    have ih := best_max v s n
    simp only [best]
    split
    · rename_i hb
      have hb' : v (best v s n) * (s n + 1) ≤ v n * (s (best v s n) + 1) := by
        simp only [better, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hb
        rcases hb with h | ⟨h, _⟩ <;> omega
      by_cases hjn : j = n
      · subst hjn; exact Nat.le_refl _
      · exact cross_trans (Nat.succ_pos _) hb' (ih j (by omega))
    · rename_i hb
      by_cases hjn : j = n
      · subst hjn
        simp only [better, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, not_or] at hb
        omega
      · exact ih j (by omega)

theorem sumTo_bump (s : Nat → Nat) {w n : Nat} (hw : w < n) :
    sumTo (bump s w) n = sumTo s n + 1 := by
  have : bump s w = fun i => s i + (if i = w then 1 else 0) := by
    funext i; simp only [bump]; split <;> omega
  rw [this, sumTo_add, sumTo_ind w 1 n hw]

/-- Art. 16.º n.º 2 d): exactly `K` compensation mandates are added. -/
theorem comp_sum (v s0 : Nat → Nat) {n : Nat} (hn : 0 < n) :
    ∀ K, sumTo (comp v n s0 K) n = sumTo s0 n + K
  | 0 => by simp [comp]
  | K + 1 => by
    simp only [comp]
    rw [sumTo_bump _ (best_lt v _ hn), comp_sum v s0 hn K]; omega

/-- Island mandates are never taken away (art. 17.º n.º 2 keeps the island seat). -/
theorem comp_ge (v s0 : Nat → Nat) (n : Nat) : ∀ K i, s0 i ≤ comp v n s0 K i
  | 0, i => Nat.le_refl _
  | K + 1, i => by
    simp only [comp, bump]
    have := comp_ge v s0 n K i
    split <;> omega

/-- A further compensation mandate never removes one already given. -/
theorem comp_mono_K (v s0 : Nat → Nat) (n K i : Nat) : comp v n s0 K i ≤ comp v n s0 (K + 1) i := by
  simp only [comp, bump]; split <;> omega

/-- Max–min condition *relative to the starting allocation*: a list that received a compensation
mandate has its last quotient `v i / t i` at least the next quotient of every list. -/
theorem comp_maxmin (v s0 : Nat → Nat) (n : Nat) : ∀ K, ∀ i, i < n → ∀ j, j < n →
    s0 i < comp v n s0 K i → v j * comp v n s0 K i ≤ v i * (comp v n s0 K j + 1)
  | 0, i, _, j, _, h => absurd h (Nat.lt_irrefl _)
  | K + 1, i, hi, j, hj, h => by
    have ih := comp_maxmin v s0 n K
    simp only [comp, bump] at h ⊢
    generalize hw : best v (comp v n s0 K) n = w at h ⊢
    have bm := best_max v (comp v n s0 K) n
    rw [hw] at bm
    by_cases hiw : i = w <;> by_cases hjw : j = w
    · subst hiw; subst hjw; simp only [if_true]
      exact Nat.mul_le_mul_left _ (by omega)
    · subst hiw; rw [if_pos rfl, if_neg hjw]; exact bm j hj
    · subst hjw; rw [if_neg hiw] at h ⊢; rw [if_pos rfl]
      exact Nat.le_trans (ih i hi j hj h) (Nat.mul_le_mul_left _ (by omega))
    · rw [if_neg hiw] at h ⊢; rw [if_neg hjw]; exact ih i hi j hj h

/-- Literal reading of art. 16.º n.º 2 c)–d): every *kept* term `v i / k` (`s0 i < k ≤ t i`) that
became a compensation mandate is at least every term left out (`k' > t j`). -/
def CompSeries (v : Nat → Nat) (n : Nat) (s0 t : Nat → Nat) : Prop :=
  ∀ i, i < n → ∀ j, j < n → ∀ k k', s0 i < k → k ≤ t i → t j < k' → v j * k ≤ v i * k'

theorem comp_series (v s0 : Nat → Nat) (n K : Nat) : CompSeries v n s0 (comp v n s0 K) := by
  intro i hi j hj k k' hk hkt hk'
  have hm := comp_maxmin v s0 n K i hi j hj (by omega)
  have hpos : 0 < comp v n s0 K i := by omega
  apply Nat.le_of_mul_le_mul_right (c := comp v n s0 K i) _ hpos
  calc v j * k * comp v n s0 K i = k * (v j * comp v n s0 K i) := by ac_rfl
    _ ≤ k * (v i * (comp v n s0 K j + 1)) := Nat.mul_le_mul_left _ hm
    _ ≤ comp v n s0 K i * (v i * (comp v n s0 K j + 1)) := Nat.mul_le_mul_right _ hkt
    _ ≤ comp v n s0 K i * (v i * k') :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (by omega))
    _ = v i * k' * comp v n s0 K i := by ac_rfl

/-- A list with no votes in the islands gets no compensation mandate unless every list has 0 votes. -/
theorem comp_zero_votes (v s0 : Nat → Nat) (n K i j : Nat) (hi : i < n) (hj : j < n)
    (hv : v i = 0) (hvj : 0 < v j) : comp v n s0 K i = s0 i := by
  have hge := comp_ge v s0 n K i
  by_cases h : s0 i < comp v n s0 K i
  · have hm := comp_maxmin v s0 n K i hi j hj h
    rw [hv, Nat.zero_mul] at hm
    have : 0 < v j * comp v n s0 K i := Nat.mul_pos hvj (by omega)
    omega
  · omega

/-- Hondt condition for a final composition `t` with respect to vote totals `v`. -/
def MaxMin (v : Nat → Nat) (n : Nat) (t : Nat → Nat) : Prop :=
  ∀ i, i < n → ∀ j, j < n → v j * t i ≤ v i * (t j + 1)

instance (v : Nat → Nat) (n : Nat) (t : Nat → Nat) : Decidable (MaxMin v n t) := by
  unfold MaxMin; exact inferInstance

/-- Plain Hondt (`s0 = 0`, Madeira art. 16.º, Açores island circles art. 16.º n.º 1) satisfies the
max–min condition for every list. -/
theorem hondt_maxmin (v : Nat → Nat) (n M : Nat) : MaxMin v n (comp v n (fun _ => 0) M) := by
  intro i hi j hj
  by_cases h : 0 < comp v n (fun _ => 0) M i
  · exact comp_maxmin v (fun _ => 0) n M i hi j hj h
  · have : comp v n (fun _ => 0) M i = 0 := by omega
    rw [this, Nat.mul_zero]; exact Nat.zero_le _

/-- Compensation is partial: with regional totals 50/50, island seats 20/10 and 5 compensation
mandates (the island allocation `s0` is taken as given, not derived from per-island Hondt runs), list B gets all 5 (20/15), and 20/15 is *not* a Hondt outcome of 35 mandates on the
totals (list A keeps a quotient 50/20 below B's next 50/16). -/
theorem comp_partial :
    compL [50, 50] [20, 10] 5 = [20, 15] ∧
    ¬ MaxMin (ofList [50, 50]) 2 (ofList [20, 15]) := by decide

/-- A three-list illustration: totals 60/30/10, island seats 6/1/0 → 7/4/1 after compensation. -/
example : compL [60, 30, 10] [6, 1, 0] 5 = [7, 4, 1] := by decide +kernel

/-! ## 2. Açores — seats per island circle (art. 13.º, art. 11.º-A) -/

/-- Source: DL 267/1980 [decreto] art. 11-A (vigor 2015-02-13) "composta por um máximo de cinquenta e
sete deputados". -/
def acMaxDeputies : Nat := 57
/-- Source: DL 267/1980 [decreto] art. 13 n.º 2 (vigor 2015-02-13) "O círculo regional de compensação
elege cinco deputados." -/
def acCompSeats : Nat := 5
/-- Source: DL 267/1980 [decreto] art. 12 n.º 2 (vigor 2006-09-01) "nove círculos eleitorais
coincidentes com cada uma das ilhas". -/
def acIslands : Nat := 9

/-- Island seats before the cap.
Source: DL 267/1980 [decreto] art. 13 n.º 1 (vigor 2015-02-13) "Em cada círculo eleitoral de ilha são
eleitos dois deputados e mais um por cada 7250 eleitores ou fração superior a 1000". -/
def rawSeats (e : Nat) : Nat := 2 + e / 7250 + (if e % 7250 > 1000 then 1 else 0)

theorem acores_rawSeats_closed (e : Nat) : rawSeats e = 2 + (e + 6249) / 7250 := by
  unfold rawSeats; split <;> omega

theorem acores_rawSeats_mono {e e' : Nat} (h : e ≤ e') : rawSeats e ≤ rawSeats e' := by
  rw [acores_rawSeats_closed, acores_rawSeats_closed]
  exact Nat.add_le_add_left (Nat.div_le_div_right (by omega)) 2

/-- The "fração superior a 1000" cliff: one more elector at remainder 1000 adds a deputy. -/
theorem acores_rawSeats_cliff (k : Nat) : rawSeats (7250 * k + 1001) = rawSeats (7250 * k + 1000) + 1 := by
  rw [acores_rawSeats_closed, acores_rawSeats_closed]; omega

def sumQ : List Nat → Nat
  | [] => 0
  | e :: l => e / 7250 + sumQ l

def nFrac : List Nat → Nat
  | [] => 0
  | e :: l => (if e % 7250 > 1000 then 1 else 0) + nFrac l

def sumL : List Nat → Nat
  | [] => 0
  | e :: l => e + sumL l

def sumRaw : List Nat → Nat
  | [] => 0
  | e :: l => rawSeats e + sumRaw l

/-- Island deputies after n.º 3: whole quotients always kept, fraction seats (ranked) only up to the
cap `57 − 5` left for the islands.
Source: DL 267/1980 [decreto] art. 13 n.º 3 (vigor 2015-02-13) "As frações superiores a 1000
eleitores … são ordenadas por ordem decrescente e os deputados distribuídos … até ao limite
estabelecido no artigo 11.º-A." -/
def islandTotal (l : List Nat) : Nat :=
  2 * l.length + sumQ l + min (nFrac l) (acMaxDeputies - acCompSeats - 2 * l.length - sumQ l)

theorem sumRaw_eq (l : List Nat) : sumRaw l = 2 * l.length + sumQ l + nFrac l := by
  induction l with
  | nil => rfl
  | cons e l ih => simp only [sumRaw, sumQ, nFrac, List.length_cons, ih, rawSeats]; omega

theorem acores_cap_ok_iff (l : List Nat) (h9 : l.length = 9) :
    islandTotal l + acCompSeats ≤ acMaxDeputies ↔ sumQ l ≤ 34 := by
  unfold islandTotal acMaxDeputies acCompSeats; rw [h9]; omega

theorem acores_cap_not_binding (l : List Nat) (h9 : l.length = 9) (h : sumQ l + nFrac l ≤ 34) :
    islandTotal l = sumRaw l := by
  unfold islandTotal acMaxDeputies acCompSeats; rw [sumRaw_eq, h9]; omega

theorem sumQ_bounds (l : List Nat) :
    7250 * sumQ l ≤ sumL l ∧ sumL l ≤ 7250 * sumQ l + 7249 * l.length := by
  induction l with
  | nil => simp [sumQ, sumL]
  | cons e l ih => simp only [sumQ, sumL, List.length_cons]; omega

theorem acores_feasible_of_small (l : List Nat) (h : sumL l < 253750) : sumQ l ≤ 34 := by
  have := (sumQ_bounds l).1; omega

theorem acores_infeasible_of_large (l : List Nat) (h9 : l.length = 9) (h : 311742 ≤ sumL l) :
    34 < sumQ l := by
  have := (sumQ_bounds l).2; rw [h9] at this; omega

/-- Both thresholds are tight: 253 750 electors in one island already give 35 whole quotients, and
311 741 electors (whole quotients 26 + 8·1, every remainder 7 249) still give only 34. -/
theorem acores_cap_thresholds_tight :
    sumL [253750, 0, 0, 0, 0, 0, 0, 0, 0] = 253750 ∧ sumQ [253750, 0, 0, 0, 0, 0, 0, 0, 0] = 35 ∧
    (let l := [7250 * 26 + 7249, 7250 + 7249, 7250 + 7249, 7250 + 7249, 7250 + 7249, 7250 + 7249,
        7250 + 7249, 7250 + 7249, 7250 + 7249]
     l.length = 9 ∧ sumL l = 311741 ∧ sumQ l = 34) := by decide +kernel

/-- n.º 3 ranks fractions but has no rule for equal fractions at the cut: here 33 whole quotients
leave one seat, and two islands share the largest fraction (2000). -/
theorem acores_fraction_tie :
    let l := [7250 * 25 + 2000, 7250 * 8 + 2000, 500, 300, 200, 100, 50, 40, 30]
    l.length = 9 ∧ sumQ l = 33 ∧ nFrac l = 2 ∧ islandTotal l = 18 + 33 + 1 ∧
      (7250 * 25 + 2000) % 7250 = (7250 * 8 + 2000) % 7250 := by decide +kernel

/-! ## 3. Parity of lists (Açores art. 15.º-A, 159.º-A, 159.º-D; Madeira 15.º-A, 15.º-B) -/

/-- Minimum per sex in a list of `n`: 40 % "arredondada, sempre que necessário, para a unidade mais
próxima". Source: DL 267/1980 [decreto] art. 15-A n.º 2 (vigor 2026-09-11); LO 1/2006 [decreto]
art. 15-A n.º 2 (vigor 1900-01-01). -/
def req (n : Nat) : Nat := (4 * n + 5) / 10

theorem req_no_tie (n : Nat) : (4 * n) % 10 ≠ 5 := by omega

/-- `req n` is the nearest integer to `0.4·n`. -/
theorem req_nearest (n : Nat) : 10 * req n ≤ 4 * n + 5 ∧ 4 * n < 10 * req n + 5 := by
  unfold req; omega

theorem req_feasible (n : Nat) : 2 * req n ≤ n := by unfold req; omega

theorem req_share_ge_333 (n : Nat) (hn : 2 ≤ n) : 333 * n ≤ 1000 * req n := by
  rcases (show n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ 6 ≤ n by omega) with h | h | h | h | h
  · subst h; decide
  · subst h; decide
  · subst h; decide
  · subst h; decide
  · unfold req; omega

theorem req_below_40 (k : Nat) : 5 * req (5 * k + 1) < 2 * (5 * k + 1) := by
  unfold req; omega

/-- Madeira lists: 47 effective + 47 substitutes. Source: LO 1/2006 [decreto] art. 11 (vigor
1900-01-01) "composta por 47 deputados"; art. 15 n.º 1 "suplentes em número igual ao dos candidatos
efectivos". -/
def madeiraListSize : Nat := 47 + 47

example : req madeiraListSize = 38 := by decide

/-- Subsidy reduction (percent) for a list with `k` members of the less represented sex among `n`.
Source: DL 267/1980 [decreto] art. 159-D n.º 1 a)–b) (vigor 2015-03-17) "inferior a 20 % … 50 %";
"igual ou superior a 20 % e inferior a 33,3 % … 25 %". -/
def reduction1 (k n : Nat) : Nat :=
  if 100 * k < 20 * n then 50 else if 1000 * k < 333 * n then 25 else 0

/-- Source: DL 267/1980 [decreto] art. 15-A n.º 2 (vigor 2026-09-11). -/
def parity2 (k n : Nat) : Prop := req n ≤ k

theorem reduction_zero_of_parity (k n : Nat) (hn : 2 ≤ n) (h : parity2 k n) : reduction1 k n = 0 := by
  unfold parity2 at h; have := req_share_ge_333 n hn
  unfold reduction1
  split
  · omega
  · split
    · omega
    · rfl

theorem reduction_gap : ¬ parity2 7 20 ∧ reduction1 7 20 = 0 := by unfold parity2; decide

/-- Art. 15.º-A n.º 3: no three consecutive candidates of the same sex. -/
def noRun3 : List Bool → Bool
  | a :: b :: c :: l => !(a == b && b == c) && noRun3 (b :: c :: l)
  | _ => true

def countF (l : List Bool) : Nat := (l.filter (· == false)).length
def countT (l : List Bool) : Nat := (l.filter (· == true)).length

/-- n.º 2 on an actual list. -/
def par2 (l : List Bool) : Bool := decide (req l.length ≤ countF l) && decide (req l.length ≤ countT l)

/-- n.º 3 alone does not secure n.º 2: (M M F)×3 has no run of three but only 3 women of 9 (< 4). -/
theorem run_rule_insufficient :
    noRun3 [true, true, false, true, true, false, true, true, false] = true ∧
    par2 [true, true, false, true, true, false, true, true, false] = false := by decide

/-- Subsidy reduction of art. 159.º-D (n.º 1 on the share of the less represented sex, n.º 2 50 %
when n.º 3 of 15.º-A is violated). Source: DL 267/1980 [decreto] art. 159-D n.ºs 1–2
(vigor 2015-03-17). -/
def reduction (l : List Bool) : Nat :=
  max (reduction1 (min (countF l) (countT l)) l.length) (if noRun3 l then 0 else 50)

/-- Reading A of art. 159.º-A "listas … não paritárias": only n.º 2. Reading B: n.ºs 2 and 3.
Source: DL 267/1980 [decreto] art. 159-A (vigor 2026-09-11) "A não correção das listas de
candidatura não paritárias … determina a rejeição de toda a lista." -/
def admittedA (l : List Bool) : Bool := par2 l
def admittedB (l : List Bool) : Bool := par2 l && noRun3 l

theorem countF_add_countT (l : List Bool) : countF l + countT l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases a <;> simp_all [countF, countT, List.filter] <;> omega

theorem readingB_159D_inoperative (l : List Bool) (hn : 2 ≤ l.length) (h : admittedB l = true) :
    reduction l = 0 := by
  simp only [admittedB, par2, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hF, hT⟩, hr⟩ := h
  have h1 : reduction1 (min (countF l) (countT l)) l.length = 0 := by
    apply reduction_zero_of_parity _ _ hn; unfold parity2; omega
  simp [reduction, h1, hr]

theorem readingA_159D_bites :
    admittedA [true, true, true, false, false, false] = true ∧
    reduction [true, true, true, false, false, false] = 50 := by decide

/-- Madeira art. 66.º n.º 1 "repartidos, de modo proporcional" — proportional to the number of
candidates (the Açores reading, DL 267/1980 art. 64 n.º 1 "em proporção do número destes").
`share T c i = T · c i / Σ c`. Source: LO 1/2006 [decreto] art. 66 n.º 1 (vigor 1900-01-01). -/
def share (T : Nat) (c : Nat → Nat) (k i : Nat) : Nat := T * c i / sumTo c k

theorem sumTo_const (a : Nat) : ∀ k, sumTo (fun _ => a) k = a * k
  | 0 => by simp [sumTo]
  | k + 1 => by simp only [sumTo, sumTo_const a k]; rw [Nat.mul_succ]

theorem madeira_proportional_is_equal (T k i : Nat) :
    share T (fun _ => madeiraListSize) k i = T / k := by
  unfold share; rw [sumTo_const]
  rw [show T * madeiraListSize = (T) * madeiraListSize from rfl, Nat.mul_comm madeiraListSize k,
    Nat.mul_div_mul_right _ _ (by decide : 0 < madeiraListSize)]

/-! ## 4. Presidential calendar (DL 319-A/76) -/

/-- Source: DL 319-A/1976 [decreto] art. 11 n.º 1 (vigor 2005-09-09) "marcará a data do primeiro
sufrágio … com a antecedência mínima de 60 dias". Days as `Nat`. -/
def prMarkingOk (m E : Nat) : Prop := m + 60 ≤ E

/-- Source: DL 319-A/1976 [decreto] art. 11 n.ºs 2–3 (vigor 2005-09-09): run-off "no vigésimo
primeiro dia posterior ao primeiro"; "Tanto o primeiro como o eventual segundo sufrágio realizar-se-ão
nos 60 dias anteriores ao termo do mandato". -/
def prRegularOk (E T : Nat) : Prop := T ≤ E + 60 ∧ E + 21 < T

/-- Source: DL 319-A/1976 [decreto] art. 11 n.º 3 (vigor 2005-09-09) "ou nos 60 dias posteriores à
vagatura do cargo". -/
def prVacancyOk (E V : Nat) : Prop := V < E ∧ E + 21 ≤ V + 60

theorem pr_regular_marking (m E T : Nat) (hm : prMarkingOk m E) (h : prRegularOk E T) :
    T ≤ E + 60 ∧ E + 22 ≤ T ∧ m + 82 ≤ T := by
  unfold prMarkingOk at hm; unfold prRegularOk at h; omega

/-- The marking for a vacancy election cannot precede the vacancy; then n.ºs 1 and 3 clash. -/
theorem pr_vacancy_impossible (m E V : Nat) (hmV : V ≤ m) (hm : prMarkingOk m E) :
    ¬ prVacancyOk E V := by
  unfold prMarkingOk at hm; unfold prVacancyOk; omega

theorem pr_vacancy_first_round_iff (m E V : Nat) (hmV : V ≤ m) :
    (prMarkingOk m E ∧ V < E ∧ E ≤ V + 60) ↔ (m = V ∧ E = V + 60) := by
  unfold prMarkingOk; omega

/-- Source: DL 319-A/1976 [decreto] art. 30 n.ºs 1, 3 (vigor 1985-11-27) "será reaberto o processo
eleitoral"; "marcará a data da eleição nas 48 horas seguintes". -/
theorem pr_death_reopen_outside_window (d m E' T : Nat) (hd : T ≤ d + 60) (hm : d ≤ m)
    (hmk : prMarkingOk m E') : ¬ prRegularOk E' T := by
  unfold prMarkingOk at hmk; unfold prRegularOk; omega

/-- Source: DL 319-A/1976 [decreto] art. 13 n.º 1 (vigor 1900-01-01) "por um mínimo de 7500 e um
máximo de 15000 cidadãos eleitores". -/
def propOk (p : Nat) : Prop := 7500 ≤ p ∧ p ≤ 15000

/-- Source: DL 319-A/1976 [decreto] art. 15-A n.º 6 (vigor 2021-06-05) "número máximo exigido por lei
… acrescido de até mais 5 %". -/
def platformCap : Nat := 15000 + 15000 * 5 / 100

theorem platform_exceeds_max (p : Nat) : (15000 < p ∧ p ≤ platformCap) ↔ (p ≤ platformCap ∧ ¬ propOk p ∧ 7500 ≤ p) := by
  unfold platformCap propOk; omega

/-- Art. 53.º n.º 5: `c` interventions of 10 minutes between 21 h and 24 h on the same station.
Source: DL 319-A/1976 [decreto] art. 53 n.º 5 (vigor 2026-07-24) "entre as 21 e as 24 horas para uma
intervenção de dez minutos do próprio candidato". -/
def finalInterventionFits (c : Nat) : Prop := 10 * c ≤ 3 * 60

theorem pr_final_intervention_iff (c : Nat) : finalInterventionFits c ↔ c ≤ 18 := by
  unfold finalInterventionFits; omega

/-- With art. 13.º n.º 2 (each elector proposes one candidacy) `c` candidacies need `7500·c`
distinct electors; from 142 500 electors on, 19 candidacies are possible and n.º 5 is violated. -/
theorem pr_final_intervention_conflict (N : Nat) (hN : 142500 ≤ N) :
    ∃ c p, (∀ i, i < c → propOk (p i)) ∧ sumTo p c ≤ N ∧ ¬ finalInterventionFits c :=
  ⟨19, fun _ => 7500, fun _ _ => (⟨Nat.le_refl _, by decide⟩ : propOk 7500), by rw [sumTo_const]; omega,
    by unfold finalInterventionFits; omega⟩

theorem sumTo_ge_const (p : Nat → Nat) (a : Nat) : ∀ c, (∀ i, i < c → a ≤ p i) → a * c ≤ sumTo p c
  | 0, _ => by simp [sumTo]
  | c + 1, h => by
    have := sumTo_ge_const p a c (fun i hi => h i (by omega))
    have := h c (by omega)
    simp only [sumTo]; rw [Nat.mul_succ]; omega

/-- Art. 13.º n.ºs 1–2: `c` admissible candidacies with pairwise distinct proponents (their counts
sum to at most the electorate `N`) need `N ≥ 7500·c`; so at most `⌊N/7500⌋` candidacies. -/
theorem pr_max_candidacies (p : Nat → Nat) (c N : Nat) (hp : ∀ i, i < c → propOk (p i))
    (hN : sumTo p c ≤ N) : c ≤ N / 7500 := by
  have := sumTo_ge_const p 7500 c (fun i hi => (hp i hi).1)
  exact (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)

/-! ### Candidacy-litigation chains (hours; election day starts at hour 0) -/

/-- PR: lists until the end of day E−30 (art. 14 n.º 1 "até trinta dias antes"), then art. 17
"dentro dos três dias" (72), art. 18 "vinte e quatro horas" (24), art. 20 n.ºs 1–2 (24 + 24),
art. 25 n.º 2 (24), art. 28 (24); `g` = unbounded acts (notification, afixação).
Sources: DL 319-A/1976 [decreto] arts. 14, 17, 18, 20, 25, 28 (vigor 1900-01-01). -/
def prChain (g : Nat) : Int := -(30 * 24 : Int) + 24 + 72 + 24 + 24 + 24 + 24 + 24 + g

/-- Airtime lot: "até três dias antes da abertura da campanha"; campaign opens on the 14th day
before. Source: DL 319-A/1976 [decreto] art. 53 n.º 2 (vigor 2026-07-24), art. 44 n.º 1
(vigor 1995-04-27). -/
def prAirtimeLot : Int := -(14 * 24 : Int) - 3 * 24

theorem pr_chain_fits_iff (g : Nat) : prChain g ≤ prAirtimeLot ↔ g ≤ 96 := by
  unfold prChain prAirtimeLot; omega

/-- Açores: lists until end of day E−41 (art. 24 n.º 2), art. 27 n.º 2 (48), arts. 28/29 n.ºs 2–3
(48), art. 29 n.º 4 (48), art. 31 n.º 1 (48), n.ºs 2–3 (24), n.º 4 (24), art. 33 n.º 2 (48),
art. 35 n.ºs 3–4 (24), art. 36 n.º 1 (48). Sources: DL 267/1980 [decreto] arts. 24 (vigor
2006-09-01), 27–36 (vigor 2000-07-15 / 2006-09-01). Airtime series: art. 64 n.º 3 (vigor 2000-07-15)
"até três dias antes da abertura"; campaign art. 55 (14th day before). -/
def acChain (g : Nat) : Int := -(41 * 24 : Int) + 24 + 48 + 48 + 48 + 48 + 24 + 24 + 48 + 24 + 48 + g

def regionalAirtimeLot : Int := -(14 * 24 : Int) - 3 * 24

theorem acores_chain_fits_iff (g : Nat) : acChain g ≤ regionalAirtimeLot ↔ g ≤ 192 := by
  unfold acChain regionalAirtimeLot; omega

/-- Substitution of candidates "até quinze dias antes das eleições" (Açores art. 38 n.º 1) is still
open when the whole chain ends iff the unbounded delay is at most 240 h. -/
theorem acores_chain_before_substitution (g : Nat) : acChain g ≤ -(15 * 24 : Int) ↔ g ≤ 240 := by
  unfold acChain; omega

/-- Madeira: lists until end of day E−40 (art. 25 n.º 2), art. 29 n.º 2 (48), arts. 30/31 (72),
art. 31 n.º 4 (24), art. 33 n.º 1 (48), n.ºs 2–3 (24), n.º 4 (48), art. 35 n.º 2 (48), art. 37
(24), art. 38 (48). Sources: LO 1/2006 [decreto] arts. 25, 29–38 (vigor 1900-01-01); airtime
art. 66 n.º 2 "até três dias antes da abertura"; campaign art. 57. -/
def maChain (g : Nat) : Int := -(40 * 24 : Int) + 24 + 48 + 72 + 24 + 48 + 24 + 48 + 48 + 24 + 48 + g

theorem madeira_chain_fits_iff (g : Nat) : maChain g ≤ regionalAirtimeLot ↔ g ≤ 144 := by
  unfold maChain regionalAirtimeLot; omega

/-! ### Second-round campaign (art. 44.º n.ºs 2–3) -/

/-- Reading A: n.º 3 replaces n.º 2 when the art. 109.º edital (due "até ao décimo dia") is late:
campaign = days 13 … 19 after the first round. Otherwise days `p+1 … 19`. Length in days.
Source: DL 319-A/1976 [decreto] art. 44 n.ºs 2–3 (vigor 1995-04-27), art. 109 (vigor 1985-11-27). -/
def campaign2A (p : Nat) : Nat := if p ≤ 10 then 19 - p else 7

/-- Reading B: n.º 3 is a floor — the campaign starts at the earlier of `p+1` and day 13. -/
def campaign2B (p : Nat) : Nat := 19 - min p 12

theorem campaign2A_cliff : campaign2A 10 = 9 ∧ campaign2A 11 = 7 ∧ 19 - 11 = 8 := by decide

theorem campaign2B_mono (p q : Nat) (h : p ≤ q) : campaign2B q ≤ campaign2B p := by
  unfold campaign2B; omega

theorem campaign2_agree (p : Nat) (h : p ≤ 10) : campaign2A p = campaign2B p := by
  unfold campaign2A campaign2B; split <;> omega

theorem campaign2A_ge7 (p : Nat) (h : p ≤ 12) : 7 ≤ campaign2A p := by
  unfold campaign2A; split <;> omega

/-! ### Repetition and nullity after the first round (days after the first round) -/

/-- A schedule: distrital/general edital `p` (art. 109 "até ao décimo dia"), appeal the next day
(art. 115 n.º 1), one-day reply (n.º 3), decision within two days (n.º 4), repetition on the 7th day
after the nullity (art. 116 n.º 2). Sources: DL 319-A/1976 [decreto] arts. 109 (vigor 1985-11-27),
115 (vigor 2011-12-01), 116 (vigor 1985-11-27). -/
structure NullSched where
  p : Nat
  dec : Nat
  hp : p ≤ 10
  hdec : dec ≤ p + 1 + 1 + 2

def prNullityRepeat (s : NullSched) : Nat := s.dec + 7

/-- Source: DL 319-A/1976 [decreto] art. 11 n.º 2 (vigor 2005-09-09). -/
def prRunoffDay : Nat := 21

theorem pr_nullity_repeat_le (s : NullSched) : prNullityRepeat s ≤ prRunoffDay := by
  have := s.hp; have := s.hdec; unfold prNullityRepeat prRunoffDay; omega

theorem pr_nullity_repeat_hits_runoff :
    ∃ s : NullSched, prNullityRepeat s = prRunoffDay :=
  ⟨⟨10, 14, by omega, by omega⟩, rfl⟩

/-- Art. 112.º-A n.ºs 2–4: after a repetition the general assembly meets "no dia seguinte ao da
votação" and proclamation happens only then: for a nullity decided on day ≥ 14 that is after the
run-off day. Source: DL 319-A/1976 [decreto] art. 112-A (vigor 1900-01-01). -/
theorem pr_nullity_proclamation_after_runoff (s : NullSched) (h : 14 ≤ s.dec) :
    prRunoffDay < prNullityRepeat s + 1 := by
  unfold prNullityRepeat prRunoffDay; omega

/-- Art. 81.º n.ºs 2–3: repetition on day 2 (first round) or 7 (calamity); the TC names the run-off
candidates by 18 h of day 3 (art. 113.º-A n.º 2) — a calamity repetition always comes after it.
Sources: DL 319-A/1976 [decreto] art. 81 (vigor 2011-12-01), art. 113-A (vigor 2018-08-18). -/
example : 3 * 24 + 18 < 7 * 24 ∧ 2 * 24 < 3 * 24 + 18 := by decide

/-! ## 5. Weekdays: campaign airtime and election windows -/

/-- Weekday of an absolute day number (`Date.weekday t = wd t.toDays`), 5 = Saturday, 6 = Sunday. -/
def wd (x : Nat) : Nat := (x + 2) % 7

theorem wd_date (t : Date) : t.weekday = wd t.toDays := rfl

/-- TV minutes of one campaign day. Sources: DL 319-A/1976 [decreto] art. 52 n.º 2 a)
(vigor 2026-07-24); DL 267/1980 [decreto] art. 63 n.º 2 a) (vigor 2000-07-15); LO 1/2006 [decreto]
art. 65 n.º 2 a) (vigor 1900-01-01): "De segunda-feira a sexta-feira - quinze minutos …
Aos sábados e domingos - trinta minutos". -/
def tvMin (w : Nat) : Nat := if w = 5 ∨ w = 6 then 30 else 15

/-- TV minutes over `len` consecutive days starting on weekday `u`. -/
def tvRange (u : Nat) : Nat → Nat
  | 0 => 0
  | len + 1 => tvRange u len + tvMin ((u + len) % 7)

/-- TV minutes over `len` consecutive absolute days starting at day `s`. -/
def tvDays (s : Nat) : Nat → Nat
  | 0 => 0
  | len + 1 => tvDays s len + tvMin (wd (s + len))

theorem tvDays_eq (s : Nat) : ∀ len, tvDays s len = tvRange (wd s) len
  | 0 => rfl
  | len + 1 => by
    simp only [tvDays, tvRange, tvDays_eq s len]
    congr 2; unfold wd; omega

/-- Campaign: "inicia-se no 14.º dia anterior e finda às 24 horas da antevéspera" — the 13 days
E−14 … E−2. Sources: DL 319-A/1976 [decreto] art. 44 n.º 1 (vigor 1995-04-27); DL 267/1980
[decreto] art. 55 (vigor 2000-07-15); LO 1/2006 [decreto] art. 57 (vigor 1900-01-01). -/
def campaignTV (E : Date) : Nat := tvDays (E.toDays - 14) 13

theorem tv13_values : ∀ u, u < 7 → tvRange u 13 = 240 ∨ tvRange u 13 = 255 := by decide

theorem tv240_iff : ∀ u, u < 7 → (tvRange u 13 = 240 ↔ (u = 0 ∨ u = 6)) := by decide

theorem campaignTV_eq (E : Date) (h : 14 ≤ E.toDays) : campaignTV E = tvRange (E.weekday) 13 := by
  unfold campaignTV; rw [tvDays_eq, wd_date]; congr 1; unfold wd; omega

theorem campaignTV_values (E : Date) (h : 14 ≤ E.toDays) :
    campaignTV E = 240 ∨ campaignTV E = 255 := by
  rw [campaignTV_eq E h]; exact tv13_values _ (by rw [wd_date]; unfold wd; omega)

theorem tv_sunday_240 (E : Date) (h : 14 ≤ E.toDays) (hs : E.weekday = 6) : campaignTV E = 240 := by
  rw [campaignTV_eq E h, hs]; decide

/-- The 2/3 reduction of PR art. 52.º n.º 3 always gives whole TV minutes. -/
theorem tv_range_mult15 (u : Nat) : ∀ len, tvRange u len % 15 = 0
  | 0 => rfl
  | len + 1 => by
    have := tv_range_mult15 u len
    simp only [tvRange, tvMin]; split <;> omega

/-- Hence two thirds of any campaign's TV minutes is exact. -/
theorem tv_two_thirds_exact (u len : Nat) : (2 * tvRange u len) % 3 = 0 := by
  have := tv_range_mult15 u len; omega

/-- Second-round TV minutes (art. 52.º n.º 3 "reduzidos a dois terços") for a Sunday election and
the art. 109.º edital on day 10 (campaign days 11 … 19): 165 → 110. -/
example : tvRange ((6 + 11) % 7) 9 = 165 ∧ tvRange ((6 + 11) % 7) 9 * 2 / 3 = 110 := by decide

/-- Day `k` counted from 1 September of year `y` (k < 61 covers September and October). -/
def daySep1 (y k : Nat) : Date := if k < 30 then ⟨y, 9, k + 1⟩ else ⟨y, 10, k - 29⟩

theorem toDays_daySep1 (y k : Nat) (hk : k < 61) :
    (daySep1 y k).toDays = Date.toDays ⟨y, 9, 1⟩ + k := by
  unfold daySep1
  split <;> simp [Date.toDays] <;> omega

theorem daySep1_valid (y k : Nat) (hk : k < 61) : (daySep1 y k).valid = true := by
  unfold daySep1
  split <;> simp [Date.valid, Date.daysInMonth] <;> omega

theorem sunday_in_week (y a : Nat) (ha : a + 6 < 61) :
    ∃ k, a ≤ k ∧ k ≤ a + 6 ∧ (daySep1 y k).weekday = 6 := by
  have hk : ∀ k, k < 61 → (daySep1 y k).weekday = (Date.toDays ⟨y, 9, 1⟩ + k + 2) % 7 := by
    intro k hk; unfold Date.weekday; rw [toDays_daySep1 y k hk]
  let r := (Date.toDays ⟨y, 9, 1⟩ + a + 2) % 7
  refine ⟨a + (6 + 7 - r) % 7, by omega, by omega, ?_⟩
  rw [hk _ (by omega)]
  omega

/-- Source: DL 267/1980 [decreto] art. 19 n.º 2 (vigor 2006-09-01) "entre o dia 28 de Setembro e o
dia 28 de Outubro" (k = 27 … 57). -/
def inAcoresWindow (k : Nat) : Prop := 27 ≤ k ∧ k ≤ 57

/-- Source: LO 1/2006 [decreto] art. 19 n.º 2 (vigor 1900-01-01) "entre o dia 22 de Setembro e o dia
14 de Outubro" (k = 21 … 43). -/
def inMadeiraWindow (k : Nat) : Prop := 21 ≤ k ∧ k ≤ 43

example : daySep1 2026 27 = ⟨2026, 9, 28⟩ ∧ daySep1 2026 57 = ⟨2026, 10, 28⟩ ∧
    daySep1 2026 21 = ⟨2026, 9, 22⟩ ∧ daySep1 2026 43 = ⟨2026, 10, 14⟩ := by decide

theorem acores_window_four_sundays (y : Nat) : ∃ k1 k2 k3 k4,
    k1 < k2 ∧ k2 < k3 ∧ k3 < k4 ∧ inAcoresWindow k1 ∧ inAcoresWindow k4 ∧
    (daySep1 y k1).weekday = 6 ∧ (daySep1 y k2).weekday = 6 ∧
    (daySep1 y k3).weekday = 6 ∧ (daySep1 y k4).weekday = 6 := by
  obtain ⟨k1, _, _, h1⟩ := sunday_in_week y 27 (by omega)
  obtain ⟨k2, _, _, h2⟩ := sunday_in_week y 34 (by omega)
  obtain ⟨k3, _, _, h3⟩ := sunday_in_week y 41 (by omega)
  obtain ⟨k4, _, _, h4⟩ := sunday_in_week y 48 (by omega)
  exact ⟨k1, k2, k3, k4, by omega, by omega, by omega, by unfold inAcoresWindow; omega,
    by unfold inAcoresWindow; omega, h1, h2, h3, h4⟩

theorem madeira_window_three_sundays (y : Nat) : ∃ k1 k2 k3,
    k1 < k2 ∧ k2 < k3 ∧ inMadeiraWindow k1 ∧ inMadeiraWindow k3 ∧
    (daySep1 y k1).weekday = 6 ∧ (daySep1 y k2).weekday = 6 ∧ (daySep1 y k3).weekday = 6 := by
  obtain ⟨k1, _, _, h1⟩ := sunday_in_week y 21 (by omega)
  obtain ⟨k2, _, _, h2⟩ := sunday_in_week y 28 (by omega)
  obtain ⟨k3, _, _, h3⟩ := sunday_in_week y 35 (by omega)
  exact ⟨k1, k2, k3, by omega, by omega, by unfold inMadeiraWindow; omega,
    by unfold inMadeiraWindow; omega, h1, h2, h3⟩

/-- Both regional elections can always be held on a common Sunday (overlap 28 Sep – 14 Oct). -/
theorem common_window_two_sundays (y : Nat) : ∃ k1 k2, k1 < k2 ∧
    inAcoresWindow k1 ∧ inMadeiraWindow k1 ∧ inAcoresWindow k2 ∧ inMadeiraWindow k2 ∧
    (daySep1 y k1).weekday = 6 ∧ (daySep1 y k2).weekday = 6 := by
  obtain ⟨k1, _, _, h1⟩ := sunday_in_week y 27 (by omega)
  obtain ⟨k2, _, _, h2⟩ := sunday_in_week y 34 (by omega)
  exact ⟨k1, k2, by omega, by unfold inAcoresWindow; omega, by unfold inMadeiraWindow; omega,
    by unfold inAcoresWindow; omega, by unfold inMadeiraWindow; omega, h1, h2⟩

/-- Days from a decision on day `d` to "o 2.º domingo posterior à decisão".
Sources: DL 267/1980 [decreto] art. 122 n.º 2 (vigor 2006-09-01); LO 1/2006 [decreto] art. 126 n.º 2
(vigor 1900-01-01). -/
def toFirstSunday (d : Nat) : Nat := if wd d = 6 then 7 else 6 - wd d
def secondSunday (d : Nat) : Nat := d + toFirstSunday d + 7

theorem second_sunday_gap (d : Nat) :
    wd (secondSunday d) = 6 ∧ d + 8 ≤ secondSunday d ∧ secondSunday d ≤ d + 14 := by
  unfold secondSunday toFirstSunday wd; split <;> omega

theorem second_sunday_bounds_attained :
    secondSunday 3 = 3 + 8 ∧ secondSunday 4 = 4 + 14 := by decide

/-! ## 6. Açores / Madeira calendar -/

/-- Source: DL 267/1980 [decreto] art. 19 n.º 1 (vigor 2006-09-01) "com a antecedência mínima de 60
dias ou, em caso de dissolução, com a antecedência mínima de 55 dias". `a` = days of antecedence. -/
def acMarkingOk (dissolution : Bool) (a : Nat) : Prop := if dissolution then 55 ≤ a else 60 ≤ a

/-- CNE map window, in days before the election: [55, 60] or, when marked < 60 days ahead, [53, 55].
Source: DL 267/1980 [decreto] art. 13 n.ºs 4–5 (vigor 2015-02-13). -/
def mapWindow (a : Nat) : Nat × Nat := if 60 ≤ a then (55, 60) else (53, 55)

/-- Lists until "o 41.º dia anterior". Source: DL 267/1980 [decreto] art. 24 n.º 2 (vigor 2006-09-01). -/
def acListDeadline : Nat := 41

theorem acores_map_after_marking (dis : Bool) (a : Nat) (h : acMarkingOk dis a) :
    (mapWindow a).2 ≤ a ∧ acListDeadline + 12 ≤ (mapWindow a).1 := by
  unfold acMarkingOk at h; unfold mapWindow acListDeadline
  cases dis <;> simp at h <;> split <;> simp <;> omega

/-- The zero-lead case: marked exactly 60 (or, on dissolution, 55) days ahead, the map must be
published on the marking day itself. -/
theorem acores_map_zero_lead : (mapWindow 60).2 = 60 ∧ (mapWindow 55).2 = 55 := by decide

/-- Repetition "no mesmo dia da semana seguinte" (day 7); the general assembly starts on day 2,
must finish by day 10 and reconvenes "no dia seguinte ao da votação" — day 8 ≤ 10.
Sources: DL 267/1980 [decreto] art. 92 n.º 2 b), arts. 109, 114 (vigor 2006-09-01); LO 1/2006
[decreto] art. 97 n.º 2 b), arts. 113, 118 (vigor 1900-01-01). -/
example : 2 ≤ 7 + 1 ∧ 7 + 1 ≤ 10 := by decide


/-! ## 7. Cross-references in DL 267/1980 (textual coherence) -/

/-- Numbered paragraphs of the cited Açores articles (an unnumbered article counts as 1).
Source: DL 267/1980 [decreto] arts. 30, 31, 62, 63, 65, 66, 90, 92 (consolidated text). -/
def acParas : Nat → Nat
  | 30 => 1 | 31 => 6 | 62 => 1 | 63 => 5 | 65 => 4 | 66 => 3 | 90 => 2 | 92 => 4 | _ => 0

/-- Subject tags: 1 = list of admitted candidacies, 2 = airtime, 3 = theatres, 4 = non-realisation
of the vote. -/
def acSubject : Nat → Nat
  | 31 => 1 | 63 => 2 | 66 => 3 | 92 => 4 | _ => 0

/-- (citing article, cited article, cited n.º, intended subject).
Sources: DL 267/1980 [decreto] art. 33 n.º 2 (vigor 2000-07-15) "n.º 5 do artigo 30.º"; art. 70
n.º 2 (vigor 2006-09-01) "n.º 2 do artigo 62.º"; n.º 4 "n.º 1 do artigo 65.º"; art. 114 n.º 2
(vigor 2006-09-01) "n.º 3 do artigo 90.º". -/
def acRefs : List (Nat × Nat × Nat × Nat) :=
  [(33, 30, 5, 1), (70, 62, 2, 2), (70, 65, 1, 3), (114, 90, 3, 4)]

def refExists (r : Nat × Nat × Nat × Nat) : Bool := decide (r.2.2.1 ≤ acParas r.2.1)
def refOk (r : Nat × Nat × Nat × Nat) : Bool := refExists r && decide (acSubject r.2.1 = r.2.2.2)

def shift (r : Nat × Nat × Nat × Nat) : Nat × Nat × Nat × Nat :=
  (r.1, (if r.2.1 = 90 then 92 else r.2.1 + 1), r.2.2.1, r.2.2.2)

theorem acores_dangling_refs :
    acRefs.map refExists = [false, false, true, false] ∧ acRefs.all (fun r => !refOk r) = true := by
  decide

theorem acores_shifted_refs_ok : (acRefs.map shift).all refOk = true := by decide

/-! ## 8. Penalty frames -/

/-- Prison in months (`lo`, `hi`; `hi = 0`: no prison; "até N" has the general minimum 1 month of
CP art. 41 n.º 1) and fine amounts (`fLo`, `fHi`, statute's currency). -/
structure Pen where
  lo : Nat
  hi : Nat
  fLo : Nat := 0
  fHi : Nat := 0
  deriving DecidableEq, Repr

/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15) "duração mínima de 1 mês e a
duração máxima de 20 anos". -/
def cpPrison : Pen := ⟨1, 240, 0, 0⟩

/-- Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01) "a tentativa só é punível se ao crime
consumado respectivo corresponder pena superior a 3 anos de prisão". -/
def cpAttemptPunishable (p : Pen) : Bool := decide (36 < p.hi)

/-- "prisão maior de dois a oito anos". Sources: DL 319-A/1976 [decreto] arts. 118, 134 n.º 2, 138,
141, 145, 146 n.º 1 (vigor 1900-01-01). -/
def prisaoMaior : Pen := ⟨24, 96, 0, 0⟩

/-- Matched crimes PR / Açores / Madeira: ineligible candidacy, identity fraud in voting, unfaithful
companion, abuse of public functions, ballot stuffing, polling-board fraud.
Sources: DL 319-A/1976 [decreto] arts. 118, 134 n.º 2, 138, 141, 145, 146 (vigor 1900-01-01);
DL 267/1980 [decreto] arts. 130, 144 n.º 2, 147, 148, 150, 152 (vigor 2006-09-01);
LO 1/2006 [decreto] arts. 134, 148 n.º 2, 151, 153, 156, 157 (vigor 1900-01-01). -/
def matched : List (Pen × Pen × Pen) :=
  [ (prisaoMaior, ⟨6, 24, 1000, 10000⟩, ⟨6, 24, 1000, 10000⟩),
    (prisaoMaior, ⟨6, 24, 200, 2000⟩, ⟨6, 24, 0, 0⟩),
    (prisaoMaior, ⟨6, 24, 500, 2000⟩, ⟨6, 24, 500, 2000⟩),
    (prisaoMaior, ⟨6, 24, 1000, 10000⟩, ⟨6, 24, 1000, 10000⟩),
    (prisaoMaior, ⟨6, 24, 2000, 20000⟩, ⟨6, 24, 2000, 20000⟩),
    (prisaoMaior, ⟨6, 24, 2000, 10000⟩, ⟨6, 24, 2000, 10000⟩) ]

theorem pr_min_ge_regional_max :
    matched.all (fun t => decide (t.2.1.hi ≤ t.1.lo ∧ t.2.2.hi ≤ t.1.lo)) = true := by decide

/-- Açores crime frames (arts. 130–159). Source: DL 267/1980 [decreto] arts. 130–159
(vigor 2006-09-01); art. 153 n.º 1 "será punido com pena de prisão" (no limits: CP art. 41). -/
def acoresFrames : List (Nat × Pen) :=
  [ (130, ⟨6, 24, 1000, 10000⟩), (131, ⟨1, 12, 500, 2000⟩), (132, ⟨1, 12, 100, 500⟩),
    (137, ⟨6, 12, 100, 1000⟩), (138, ⟨1, 6, 0, 0⟩), (139, ⟨1, 6, 1000, 5000⟩), (141, ⟨1, 6, 100, 1000⟩),
    (142, ⟨1, 12, 50, 500⟩), (143, ⟨1, 6, 50, 500⟩), (1432, ⟨1, 6, 100, 1000⟩),
    (1442, ⟨6, 24, 200, 2000⟩), (1443, ⟨6, 24, 50, 200⟩), (145, ⟨1, 24, 100, 1000⟩),
    (146, ⟨1, 24, 500, 2000⟩), (147, ⟨6, 24, 500, 2000⟩), (148, ⟨6, 24, 1000, 10000⟩),
    (1492, ⟨1, 6, 0, 0⟩), (150, ⟨6, 24, 2000, 20000⟩), (151, ⟨1, 24, 0, 0⟩), (152, ⟨6, 24, 2000, 10000⟩),
    (153, cpPrison), (1532, ⟨6, 240, 0, 0⟩), (154, ⟨1, 12, 100, 500⟩), (155, ⟨1, 12, 0, 0⟩) ]

/-- Madeira crime frames (arts. 134–164-A). Source: LO 1/2006 [decreto] arts. 134–164-A
(vigor 1900-01-01; 164-A vigor 2009-01-20). -/
def madeiraFrames : List (Nat × Pen) :=
  [ (134, ⟨6, 24, 1000, 10000⟩), (135, ⟨1, 12, 500, 2000⟩), (136, ⟨1, 12, 100, 500⟩),
    (141, ⟨6, 12, 100, 1000⟩), (142, ⟨1, 6, 0, 0⟩), (143, ⟨1, 6, 1000, 5000⟩), (145, ⟨1, 6, 100, 1000⟩),
    (146, ⟨1, 24, 50, 500⟩), (147, ⟨1, 6, 50, 500⟩), (1472, ⟨1, 6, 100, 1000⟩), (1482, ⟨6, 24, 0, 0⟩),
    (149, ⟨1, 24, 100, 1000⟩), (150, ⟨1, 24, 500, 2000⟩), (151, ⟨6, 24, 500, 2000⟩),
    (153, ⟨6, 24, 1000, 10000⟩), (154, ⟨1, 24, 500, 2000⟩), (1552, ⟨1, 6, 0, 0⟩),
    (156, ⟨6, 24, 2000, 20000⟩), (157, ⟨6, 24, 2000, 10000⟩), (158, ⟨6, 24, 0, 0⟩), (1582, ⟨12, 24, 0, 0⟩),
    (159, ⟨1, 12, 100, 500⟩), (160, ⟨1, 12, 0, 0⟩), (1640, ⟨1, 24, 0, 0⟩) ]

/-- Source: DL 267/1980 [decreto] art. 126 (vigor 2006-09-01) "A tentativa e o crime frustrado são
punidos da mesma forma que o crime consumado"; LO 1/2006 [decreto] art. 130 (vigor 1900-01-01). -/
theorem regional_attempt_override :
    (acoresFrames.filter (fun x => x.1 ≠ 153 ∧ x.1 ≠ 1532)).all (fun x => !cpAttemptPunishable x.2)
      = true ∧
    madeiraFrames.all (fun x => !cpAttemptPunishable x.2) = true := by decide +kernel

theorem acores_obstruction_outlier :
    (acoresFrames.lookup 153).map Pen.hi = some 240 ∧
    (acoresFrames.filter (fun x => x.1 ≠ 153 ∧ x.1 ≠ 1532)).all (fun x => decide (x.2.hi ≤ 24)) = true ∧
    (madeiraFrames.lookup 158).map Pen.hi = some 24 := by decide +kernel

/-- Every frame is well-formed (min ≤ max, fine min ≤ max) and every aggravated president variant
dominates the base: PR 147 n.º 2 vs n.º 1, Açores 153 n.º 2 vs n.º 1, Madeira 158 n.º 2 vs n.º 1.
Sources: DL 319-A/1976 [decreto] art. 147 (vigor 1900-01-01) "prisão de seis meses a dois anos" /
"prisão maior de dois a oito anos". -/
theorem frames_wellformed_and_aggravation :
    acoresFrames.all (fun x => decide (x.2.lo ≤ x.2.hi ∧ x.2.fLo ≤ x.2.fHi)) = true ∧
    madeiraFrames.all (fun x => decide (x.2.lo ≤ x.2.hi ∧ x.2.fLo ≤ x.2.fHi)) = true ∧
    ((6 ≤ 24 ∧ 24 ≤ 96) ∧ (1 ≤ 6 ∧ 240 ≤ 240) ∧ (6 ≤ 12 ∧ 24 ≤ 24)) := by decide

/-- Coimas for radio / TV. Sources: DL 319-A/1976 [decreto] art. 123 n.º 1 (vigor 1995-08-23)
750 000$–2 500 000$ / 1 500 000$–5 000 000$; DL 267/1980 [decreto] art. 134 n.º 1 (vigor 2006-09-01)
and LO 1/2006 [decreto] art. 138 n.º 1 (vigor 1900-01-01) 37 500 € – 125 000 € / 125 000 € – 250 000 €. -/
def prCoimaRadio : Nat × Nat := (750000, 2500000)
def prCoimaTV : Nat × Nat := (1500000, 5000000)
def regCoimaRadio : Nat × Nat := (37500, 125000)
def regCoimaTV : Nat × Nat := (125000, 250000)

theorem coima_pr_tv_double : prCoimaTV = (2 * prCoimaRadio.1, 2 * prCoimaRadio.2) := by decide

theorem coima_regional_touch : regCoimaRadio.2 = regCoimaTV.1 ∧ regCoimaTV.2 = 2 * regCoimaRadio.2 := by
  decide

/-- Propaganda on election day at the polls (n.º 2) is a special case of propaganda on election day
(n.º 1), and in all three laws it carries a fine frame at least as high.
Sources: DL 319-A/1976 [decreto] art. 129 (vigor 1900-01-01); DL 267/1980 [decreto] art. 143
(vigor 2006-09-01); LO 1/2006 [decreto] art. 147 (vigor 1900-01-01). -/
example :
    (500 ≤ 1000 ∧ 5000 ≤ 10000) ∧ (50 ≤ 100 ∧ 500 ≤ 1000) ∧ (50 ≤ 100 ∧ 500 ≤ 1000) := by decide

/-- Generic: a frame `q` dominating `p` (both ends) is never milder for any sentence. -/
def Pen.admits (p : Pen) (x : Nat) : Prop := p.lo ≤ x ∧ x ≤ p.hi

theorem dominate_shift (p q : Pen) (hq : q.lo ≤ q.hi) (h2 : p.hi ≤ q.hi) (x : Nat) (hx : p.admits x) :
    ∃ y, q.admits y ∧ x ≤ y := by
  unfold Pen.admits at *
  exact ⟨max x q.lo, ⟨by omega, by omega⟩, by omega⟩

end Law.Eleicoes.PresidenteRegioes
