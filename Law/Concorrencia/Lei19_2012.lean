import Law.Common

/-!
# Lei da Concorrência (Lei 19/2012) — merger control, fines, leniency, settlement, prescription

## What is formalized (source: `Lei 19/2012 [corpo]`, consolidated text in `data/dre.sqlite3`,
vigor 2022-09-16 for the articles rewritten by Lei 17/2022, 1900-01-01 = original text otherwise)

* Art. 37.º n.º 1 a)–c): the prior-notification predicate (market share ≥ 50 %; 30–50 % plus two
  undertakings with > 5 M€ in Portugal; aggregate > 100 M€ plus two undertakings > 5 M€).
  Art. 38.º (series of operations within two years) with art. 39.º n.º 4 (asset acquisitions:
  only the transferred parcels count for the seller), under two readings of "o conjunto das
  operações atingir os valores de volume de negócios".
* Merger procedure clock (arts. 49.º n.ºs 1 and 4, 50.º n.ºs 1 and 4, 51.º n.º 2, 52.º n.ºs 1 and
  3, 53.º n.ºs 1 and 5, 54.º n.ºs 1, 3, 4, 55.º n.º 2): working-day clock with suspensions,
  30 wd phase 1, 90 (+ ≤ 20) wd phase 2 counted from the same starting point, tacit clearance,
  decision procedure and its outcomes; art. 56.º n.º 1 (5-year window for the oficioso procedure).
* Sanctions: art. 68.º n.º 1 a)–k) (catalogue), art. 69.º n.ºs 4, 5, 7, 8, 9, 10 (10 % turnover
  ceiling, association ceiling, pre-infraction-year cap, individuals 10 % income, 10–50 UC, 2–10 UC),
  art. 71.º n.º 2 (accessory ban ≤ 2 years), art. 72.º (periodic penalty ≤ 5 % of average daily
  turnover per day), art. 73.º n.º 3 (90 % presumption) against art. 3.º n.º 2 a), art. 84.º n.º 5
  (security = half of the fine).
* Leniency: arts. 77.º (immunity, conditions n.º 2 a)–e)), 78.º n.ºs 1, 2, 5 (reduction bands
  30–50 / 20–30 / ≤ 20 %, halved after the nota de ilicitude), 82.º n.º 2.
  Settlement: arts. 22.º n.º 14 and 27.º n.º 12 (settlement reduction "somada" to the art. 78.º one),
  27.º n.º 2 (suspension ≤ 30 wd).
* Prescription: art. 74.º n.ºs 1, 8, 9, 10; fallback to RGCO (`DL 433/1982` arts. 27.º, 28.º n.º 3,
  restated locally) through art. 59.º n.º 2.
* Procedural periods: arts. 15.º n.º 4, 22.º n.ºs 1, 3, 6, 9, 24.º n.º 1, 25.º n.ºs 1, 5, 27.º n.º 2,
  29.º n.º 1, 34.º n.º 2, 45.º n.º 2, 47.º n.º 2, 64.º n.º 2, 80.º-C n.ºs 1, 5, 6, 8, 84.º n.º 5,
  85.º n.º 1, 87.º n.º 1, 89.º n.ºs 3–5 (recorded as data in `periodos`; no theorem uses them).

Units: money in cents (`Int`), rates/shares in milli-percent (1 % = 1000), periods in working
days ("dias úteis"), months, or calendar days as the text says. The UC (unidade de conta) is a
parameter `u`.

## FINDINGS (all proved below)
* `upper_bound_redundant`: the "e inferior a 50 %" limit in art. 37.º n.º 1 b) is redundant: the
  predicate is equivalent to "share ≥ 30 % and two undertakings > 5 M€", because ≥ 50 % is already
  caught by a). `below30_only_c`: under 30 % only the turnover test c) can trigger.
* `sujeita_mono_quota`, `sujeita_mono_vn`, `sujeita_mono_add` (∀): notification duty is monotone in
  the share, in every participant's turnover, and in adding participants (turnover ≥ 0).
  `giant_alone_not_caught`: one undertaking with 20 000 M€ acquiring a firm with no turnover and no
  market share is not notifiable — the 100 M€ aggregate is met but the "two above 5 M€" proviso fails.
* `art38_B_sound` (∀): under the "each undertaking counted once, seller parcels summed" reading of
  art. 38.º, the aggregated series is caught only if the hypothetical single acquisition of the whole
  seller would have been caught (anti-splitting, never over-reaching), whereas
  `art38_A_overreach`: the "sum of each operation's turnover" reading double-counts the same buyers
  and catches three small parcel purchases (6 M€ each, by a 30 M€ buyer: 3 × 36 = 108 M€ > 100 M€,
  two-above-5 M€ proviso also met) from parties whose real combined turnover (60 M€) is below
  100 M€ even for the acquisition of the whole seller.
* `clock_le`, `clock_mono`, `clock_anti`, `expired_anti_susp`, `clock_ivt`, `union_le_sum` (∀):
  the working-day clock of arts. 49.º n.º 4 / 51.º n.º 2 / 54.º n.º 4 / 55.º n.º 2 never runs faster
  than real time, more suspension never advances a deadline, every intermediate count is attained, and
  the suspended time of overlapping suspensions (union) is at most the sum — so the "add up the
  suspension periods" reading over-extends deadlines whenever suspensions overlap (`overlap_strict`).
* `phase2_budget` (∀): a phase-2 opening decided within phase 1 leaves more than 60 and at most 110
  (the latter only with the full 20 wd art. 52.º n.º 3 extension) unsuspended working days, because
  52.º n.º 1 counts the 90 wd from the notification, not from the opening decision. (Pure arithmetic
  once the phase-2 deadline is modelled on the same clock as phase 1.)
* `prohibit_needs_phase2`, `outcome_stable_susp`, `outcome_stable_ext` (∀): a prohibition requires
  a timely phase-2 opening (silence ends in tacit non-opposition by construction of 50.º n.º 4 /
  53.º n.º 5); a timely outcome stays the same under more suspension or a longer extension.
  `unbounded_suspension_blocks_tacit`: if a commitments suspension (51.º n.º 2) were read as lasting
  until the AdC's communication with no 20 wd limit, the tacit clearance of 50.º n.º 4 could never
  occur; `bounded_suspension_expires` (∀): with suspensions bounded by k days it occurs by base + k.
* `cap_n7_growth` (∀): with art. 69.º n.º 7 the ceiling is 10 % of the *smaller* of the two
  reference turnovers, so turnover growth after the infraction never raises it.
  `assoc_cap_additive` (∀): the n.º 5 association ceiling equals the sum of the members' n.º 4
  ceilings, so the per-member limit at the end of n.º 5 is consistent with the aggregate one.
* `frame_gaps`: art. 69.º gives a ceiling for undertakings only for 68.º a)–g) (n.º 4) and k)
  (n.º 10, 2–10 UC, which — unlike n.º 9 — is not restricted to "pessoas singulares"), and for
  individuals for a)–k); **undertakings committing h)–j) (information requests, inspections,
  non-cooperation/obstruction) have no frame in art. 69.º** — the only (subject, infraction) pairs
  without a frame.
  `uc_frames_touch` (∀ u): the k) frame (2–10 UC) and the h)–j) frame (10–50 UC) meet at 10 UC.
* `spc_reaches_cap` (∀ T > 0): accumulated art. 72.º periodic penalties at the maximum rate reach the
  10 % fine ceiling after exactly 730 days of delay (732 in a leap reference year, `spc_reaches_cap_leap`).
* `bands_ordered` (∀): any reduction granted to the 1st or 2nd applicant is ≥ any granted to a
  later one (same timing); `demais_unordered`: among the 3rd and later no order is guaranteed. `bands_touch_12`, `bands_touch_23`, `bands_disjoint_13` (∀ r): the bands
  are not disjoint — they share the endpoints 30 % and 20 %, so the 1st and 2nd (or 2nd and 3rd)
  applicant can receive the same reduction; only interiors are disjoint.
* `order_across_nota` (∀): reading 78.º n.º 5 per applicant, the guaranteed order between the first
  two ranks and any later rank survives the halving even when only the later applicant filed after
  the nota de ilicitude. `global_reading_disjoint` (∀ r): reading "de algum dos visados" globally,
  a later applicant filing after the nota moves the *first* applicant's band from 30–50 % to
  15–25 % — disjoint ranges, so the two readings can never give the first applicant the same result.
* `coercer_no_immunity_but_reduction`: 78.º n.º 1 b) imports 77.º n.º 2 a), b), d), e) but not c):
  a coercer (not first in the sense of 77.º n.º 1) is excluded from immunity but can obtain a
  reduction; every reduction band, whatever the rank and timing, tops at 50 % (`coercer_pays_half`,
  a property of the bands, not specific to coercers). `first_coercer_gap`: read literally, the
  78.º n.º 1 chapeau ("não reunindo todas as condições estabelecidas no n.º 1 do artigo anterior")
  excludes an applicant meeting 77.º n.º 1; a *first* applicant who coerced others then gets neither
  immunity (77.º n.º 2 c)) nor a reduction. Under the alternative reading "not qualifying for
  immunity" (`reducaoAlt`) it gets a reduction.
* `settlement_additive_le_mult` (∀): "somada" (22.º n.º 14, 27.º n.º 12) gives a fine never larger
  than compounding the reductions; `settlement_nonneg_iff` (∀): the additive fine is non-negative iff
  leniency + settlement ≤ 100 % (the law caps neither the settlement reduction nor the sum).
* `literal_74a_dead` (∀): read literally, art. 74.º n.º 1 applies to infractions of arts. 9.º, 11.º,
  12.º and 101.º/102.º TFUE (68.º a)–b)), while its alínea a) applies only to 68.º h)–k): the 3-year
  period would never apply. Coherent reading: the chapeau delimits the *proceedings*, which include
  procedural infractions h)–k) committed in them.
* `gunjumping_rgco_short` (∀ T): gun-jumping (68.º f)) is outside 74.º n.º 1 on either reading, so via
  59.º n.º 2 the RGCO art. 27.º scale applies to the 10 % ceiling: for an undertaking with world
  turnover below 498 797,90 € it prescribes in 3 years (1 year below 24 939,90 €), less than the
  5-year window of art. 56.º n.º 1 for the oficioso procedure (`gunjumping_5y_iff`).
* `cap74a_exceeds_rgco` (∀ e): the 74.º n.º 8 absolute limit for 3-year cases (5 years) exceeds the
  RGCO 28.º n.º 3 "prazo + metade" (4 y 6 m): between 54 and 59 months the RGCO limit would have
  run, 74.º n.º 8 has not; for 5-year cases both give 7 y 6 m (`cap74b_eq_rgco`).
* `n9_reading_excl_respects`, `n9_reading_incl_violates`: 74.º n.º 9 (appeal suspension "sem qualquer
  limitação temporal") is respected only if appeal time is excluded from the n.º 8 absolute limit.
* `n10_stale_refs`, `n10_intended`: 74.º n.º 10 refers to "n.os 6, 10 e 11 do artigo 69.º"; in the
  current numbering n.ºs 6 and 11 establish no sanction (turnover exclusion; payment by instalments);
  n.ºs 9 and 10 — the UC frames for h)–k), the infractions given 3 years in 74.º n.º 1 a) — are the
  coherent target.
* `presumption_strict` (∀): the 73.º n.º 3 presumption (≥ 90 %) is strictly narrower than the
  majority-holding criterion of 3.º n.º 2 a).
* `caucao_le_5pct` (∀): the 84.º n.º 5 security never exceeds 5 % of the reference turnover.

## Deliberately left out
* Arts. 36.º, 39.º n.ºs 1–3, 5 (control and turnover computation rules: group perimeters,
  banks/insurers substitutes) beyond the parcel rule; art. 41.º substantive test (qualitative).
* Search and seizure (17.º-A–21.º), confidentiality and access (30.º–33.º, 81.º), EU cooperation
  (35.º-A–35.º-E), procedure for leniency applications (80.º-A–80.º-E) beyond the periods listed.
* Calendar conversion of working days (holidays are not in the DB); the clock works on an abstract
  sequence of working days.
* The settlement percentage itself (not fixed by law) and the AdC fining guidelines (69.º n.º 13).
-/

namespace Law.Concorrencia

open Law

/-! ## Art. 37.º n.º 1 — prior notification -/

/-- 5 M€ in cents. Source: Lei 19/2012 [corpo] art. 37 n.º 1 b), c) (vigor 1900-01-01) -/
def limiar5M : Int := 500000000
/-- 100 M€ in cents. Source: Lei 19/2012 [corpo] art. 37 n.º 1 c) (vigor 1900-01-01) -/
def limiar100M : Int := 10000000000

/-- Number of participants whose Portuguese turnover exceeds `x`. -/
def cnt (x : Int) : List Int → Nat
  | [] => 0
  | t :: l => (if t > x then 1 else 0) + cnt x l

/-- Aggregate turnover. -/
def tot : List Int → Int
  | [] => 0
  | t :: l => t + tot l

/-- "pelo menos duas das empresas ... volume de negócios ... superior a cinco milhões de euros".
Source: Lei 19/2012 [corpo] art. 37 n.º 1 b), c) (vigor 1900-01-01) -/
def twoAbove5M (vn : List Int) : Bool := decide (2 ≤ cnt limiar5M vn)

/-- A notifiable-operation candidate. `quota`: the share (milli-percent) that is acquired, created
or reinforced (`adqCriaReforca`); `vn`: individual turnover in Portugal of each participant. -/
structure Operacao where
  quota : Int
  adqCriaReforca : Bool
  vn : List Int
  deriving Repr

/-- Source: Lei 19/2012 [corpo] art. 37 n.º 1 a) (vigor 1900-01-01) -/
def alA (o : Operacao) : Bool := o.adqCriaReforca && decide (o.quota ≥ 50000)
/-- Source: Lei 19/2012 [corpo] art. 37 n.º 1 b) (vigor 1900-01-01) -/
def alB (o : Operacao) : Bool :=
  o.adqCriaReforca && decide (30000 ≤ o.quota) && decide (o.quota < 50000) && twoAbove5M o.vn
/-- Source: Lei 19/2012 [corpo] art. 37 n.º 1 c) (vigor 1900-01-01) -/
def alC (o : Operacao) : Bool := decide (tot o.vn > limiar100M) && twoAbove5M o.vn
/-- "sujeitas a notificação prévia quando preencham uma das seguintes condições".
Source: Lei 19/2012 [corpo] art. 37 n.º 1 (vigor 1900-01-01) -/
def sujeita (o : Operacao) : Bool := alA o || alB o || alC o

/-- The same predicate without the "inferior a 50 %" limit of b). -/
def sujeitaSimpl (o : Operacao) : Bool :=
  (o.adqCriaReforca && (decide (o.quota ≥ 50000) || (decide (o.quota ≥ 30000) && twoAbove5M o.vn)))
    || alC o

theorem upper_bound_redundant (o : Operacao) : sujeita o = sujeitaSimpl o := by
  unfold sujeita sujeitaSimpl alA alB
  cases o.adqCriaReforca <;> cases twoAbove5M o.vn <;> cases alC o <;>
    by_cases h1 : o.quota ≥ 50000 <;> by_cases h2 : (30000 : Int) ≤ o.quota <;>
    simp_all <;> omega

theorem below30_only_c (o : Operacao) (h : o.quota < 30000) : sujeita o = alC o := by
  unfold sujeita alA alB
  have h1 : ¬ o.quota ≥ 50000 := by omega
  have h2 : ¬ (30000 : Int) ≤ o.quota := by omega
  simp [h1, h2]

theorem sujeita_mono_quota (o : Operacao) (q : Int) (hq : o.quota ≤ q)
    (h : sujeita o = true) : sujeita { o with quota := q } = true := by
  rw [upper_bound_redundant] at h ⊢
  unfold sujeitaSimpl alC at *
  cases hr : o.adqCriaReforca <;> cases ht : twoAbove5M o.vn <;> simp_all <;> omega

/-- Pointwise ≤ between two turnover lists of the same length. -/
def le2 : List Int → List Int → Prop
  | [], [] => True
  | a :: l, b :: m => a ≤ b ∧ le2 l m
  | _, _ => False

theorem cnt_mono (x : Int) : ∀ l m, le2 l m → cnt x l ≤ cnt x m
  | [], [], _ => Nat.le_refl _
  | a :: l, b :: m, h => by
    have ih := cnt_mono x l m h.2
    have hab := h.1
    simp only [cnt]
    split <;> split <;> omega
  | [], _ :: _, h => absurd h id
  | _ :: _, [], h => absurd h id

theorem tot_mono : ∀ l m, le2 l m → tot l ≤ tot m
  | [], [], _ => Int.le_refl _
  | a :: l, b :: m, h => by
    have ih := tot_mono l m h.2
    have hab := h.1
    simp only [tot]; omega
  | [], _ :: _, h => absurd h id
  | _ :: _, [], h => absurd h id

theorem sujeita_mono_vn (o : Operacao) (m : List Int) (hm : le2 o.vn m)
    (h : sujeita o = true) : sujeita { o with vn := m } = true := by
  have hc := cnt_mono limiar5M _ _ hm
  have ht := tot_mono _ _ hm
  rw [upper_bound_redundant] at h ⊢
  unfold sujeitaSimpl alC twoAbove5M at *
  cases hr : o.adqCriaReforca <;> simp_all <;> omega

theorem cnt_append (x : Int) (l : List Int) (y : Int) :
    cnt x (l ++ [y]) = cnt x l + (if y > x then 1 else 0) := by
  induction l with
  | nil => simp [cnt]
  | cons a l ih => simp only [List.cons_append, cnt, ih]; omega

theorem tot_append (l : List Int) (y : Int) : tot (l ++ [y]) = tot l + y := by
  induction l with
  | nil => simp [tot]
  | cons a l ih => simp only [List.cons_append, tot, ih]; omega

theorem sujeita_mono_add (o : Operacao) (y : Int) (hy : 0 ≤ y)
    (h : sujeita o = true) : sujeita { o with vn := o.vn ++ [y] } = true := by
  have hc := cnt_append limiar5M o.vn y
  have ht := tot_append o.vn y
  rw [upper_bound_redundant] at h ⊢
  unfold sujeitaSimpl alC twoAbove5M at *
  cases hr : o.adqCriaReforca <;> split at hc <;> simp_all <;> omega

/-- One undertaking with 20 000 M€ in Portugal buys a firm with no turnover and no share. -/
theorem giant_alone_not_caught :
    sujeita ⟨0, true, [2000000000000, 0]⟩ = false ∧ tot [2000000000000, 0] > limiar100M := by
  decide

/-! ## Art. 38.º with art. 39.º n.º 4 — series of operations between the same parties -/

/-- Reading B: participants counted once; the seller's contribution is the sum of the parcels
transferred in the series (39.º n.º 4). `buyers`: turnovers of the acquiring side; `parcels`:
turnover attached to the assets transferred in each operation.
Source: Lei 19/2012 [corpo] art. 38 n.º 1 (vigor 1900-01-01); art. 39 n.º 4 (vigor 1900-01-01) -/
def serieB (buyers parcels : List Int) : List Int := buyers ++ [tot parcels]

/-- Reading A: the aggregate is the sum of each operation's own aggregate turnover (the buyers'
turnover is counted once per operation). -/
def totSerieA (buyers parcels : List Int) : Int := tot (parcels.map (fun p => tot buyers + p))

/-- Art. 38.º only uses the turnover values ("valores de volume de negócios") of 37.º n.º 1, i.e. c). -/
def turnoverTest (vn : List Int) : Bool := decide (tot vn > limiar100M) && twoAbove5M vn

/-- Reading B never over-reaches: if the series is caught, so would be the acquisition of the whole
seller (full turnover `P ≥` the sum of the transferred parcels). -/
theorem art38_B_sound (buyers parcels : List Int) (P : Int) (hP : tot parcels ≤ P)
    (h : turnoverTest (serieB buyers parcels) = true) : turnoverTest (buyers ++ [P]) = true := by
  have h1 := cnt_append limiar5M buyers (tot parcels)
  have h2 := cnt_append limiar5M buyers P
  have h3 := tot_append buyers (tot parcels)
  have h4 := tot_append buyers P
  unfold turnoverTest twoAbove5M serieB at *
  split at h1 <;> split at h2 <;> simp_all <;> omega

/-- Reading A over-reaches: buyer 30 M€, seller 30 M€ (whole), three parcels of 6 M€. The whole
acquisition (60 M€) is not caught and neither is reading B (30 + 18 = 48 M€); reading A sums
36 + 36 + 36 = 108 M€ > 100 M€. -/
theorem art38_A_overreach :
    let buyers : List Int := [3000000000]
    let parcels : List Int := [600000000, 600000000, 600000000]
    totSerieA buyers parcels > limiar100M ∧ twoAbove5M (buyers ++ parcels) = true ∧
    turnoverTest (serieB buyers parcels) = false ∧
    turnoverTest (buyers ++ [3000000000]) = false ∧ tot parcels ≤ 3000000000 := by
  decide

/-! ## Merger procedure clock (arts. 49.º–55.º) -/

/-- Working-day clock: number of unsuspended working days in `[0, t)`, counted from the date on
which the notification produces effects (art. 45.º). `s d = true` iff working day `d` is suspended
(49.º n.º 4 information requests; 51.º n.º 2 commitments; 54.º n.º 4 hearing; 55.º n.º 2 binding
opinion). Source: Lei 19/2012 [corpo] art. 49 n.ºs 1, 4 (vigor 2022-09-16) -/
def clock (s : Nat → Bool) : Nat → Nat
  | 0 => 0
  | t + 1 => clock s t + (if s t then 0 else 1)

/-- A deadline of `base` working days has run out at `t`. -/
def expired (s : Nat → Bool) (base t : Nat) : Prop := base ≤ clock s t

theorem clock_le (s : Nat → Bool) (t : Nat) : clock s t ≤ t := by
  induction t with
  | zero => simp [clock]
  | succ t ih => simp only [clock]; split <;> omega

theorem clock_mono (s : Nat → Bool) {t t' : Nat} (h : t ≤ t') : clock s t ≤ clock s t' := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => simp only [clock]; split <;> omega

theorem clock_none (t : Nat) : clock (fun _ => false) t = t := by
  induction t with
  | zero => rfl
  | succ t ih => simp [clock, ih]

/-- More suspension never makes the clock run faster. -/
theorem clock_anti (s s' : Nat → Bool) (hs : ∀ d, s d = true → s' d = true) (t : Nat) :
    clock s' t ≤ clock s t := by
  induction t with
  | zero => simp [clock]
  | succ t ih =>
    simp only [clock]
    cases h : s t <;> cases h' : s' t <;> simp_all <;> omega

theorem expired_anti_susp (s s' : Nat → Bool) (hs : ∀ d, s d = true → s' d = true)
    (base t : Nat) (h : expired s' base t) : expired s base t :=
  Nat.le_trans h (clock_anti s s' hs t)

/-- Every intermediate count is attained (the clock moves by at most one per day). -/
theorem clock_ivt (s : Nat → Bool) (t : Nat) : ∀ k, k ≤ clock s t → ∃ t', t' ≤ t ∧ clock s t' = k := by
  induction t with
  | zero => intro k hk; refine ⟨0, Nat.le_refl _, ?_⟩; simp only [clock] at hk ⊢; omega
  | succ t ih =>
    intro k hk
    by_cases hk' : k ≤ clock s t
    · obtain ⟨t', h1, h2⟩ := ih k hk'
      exact ⟨t', by omega, h2⟩
    · refine ⟨t + 1, Nat.le_refl _, ?_⟩
      cases hs : s t <;> simp [clock, hs] at hk ⊢ <;> omega

/-- Suspended days among `[0,t)` of the union of two suspensions ≤ sum of each one's. -/
theorem union_le_sum (s1 s2 : Nat → Bool) (t : Nat) :
    t - clock (fun d => s1 d || s2 d) t ≤ (t - clock s1 t) + (t - clock s2 t) := by
  induction t with
  | zero => simp [clock]
  | succ t ih =>
    have a := clock_le (fun d => s1 d || s2 d) t
    have b := clock_le s1 t
    have c := clock_le s2 t
    simp only [clock]
    by_cases h1 : s1 t = true <;> by_cases h2 : s2 t = true <;> simp [h1, h2] <;> omega

/-- Overlapping suspensions: days 0–9 (information request) and 5–14 (commitments). The union
suspends 15 days, the sum of the periods is 20. -/
theorem overlap_strict :
    30 - clock (fun d => decide (d < 10) || decide (5 ≤ d ∧ d < 15)) 30 = 15 ∧
    (30 - clock (fun d => decide (d < 10)) 30) + (30 - clock (fun d => decide (5 ≤ d ∧ d < 15)) 30) = 20 := by
  decide

/-- Phase 1: 30 working days. Source: Lei 19/2012 [corpo] art. 49 n.º 1 (vigor 2022-09-16) -/
def prazoFase1 : Nat := 30
/-- Phase 2: 90 working days from the notification. Source: Lei 19/2012 [corpo] art. 52 n.º 1 (vigor 1900-01-01) -/
def prazoFase2 : Nat := 90
/-- Extension "até um máximo de 20 dias úteis". Source: Lei 19/2012 [corpo] art. 52 n.º 3 (vigor 1900-01-01) -/
def prorrogMax : Nat := 20
/-- Phase-2 hearing at the latest at 75 wd. Source: Lei 19/2012 [corpo] art. 54 n.º 2 (vigor 1900-01-01) -/
def prazoAudiencia2 : Nat := 75

/-- Remaining unsuspended budget for the in-depth investigation when the opening decision is
taken at day `t` with phase 1 still running. -/
theorem phase2_budget (s : Nat → Bool) (t e : Nat) (h1 : clock s t < prazoFase1) (he : e ≤ prorrogMax) :
    60 < prazoFase2 + e - clock s t ∧ prazoFase2 + e - clock s t ≤ 110 := by
  unfold prazoFase1 prazoFase2 prorrogMax at *; omega

/-- Phase-1 decisions. Source: Lei 19/2012 [corpo] art. 50 n.º 1 a)–c), n.º 2 (vigor 1900-01-01) -/
inductive Dec1 | naoAbrangida | naoOposicao (condicoes : Bool) | investigacao
  deriving DecidableEq, Repr

/-- Phase-2 decisions. Source: Lei 19/2012 [corpo] art. 53 n.º 1 a)–b), n.º 3 (vigor 1900-01-01) -/
inductive Dec2 | naoOposicao (condicoes : Bool) | proibicao
  deriving DecidableEq, Repr

inductive Resultado | naoAbrangida | naoOposicao (condicoes : Bool) (tacita : Bool) | proibicao
  deriving DecidableEq, Repr

/-- Outcome of the procedure: a decision counts only if taken while the relevant clock has not run
out ("até ao termo do prazo"); otherwise silence is non-opposition (50.º n.º 4, 53.º n.º 5).
`e` is the 52.º n.º 3 extension. Source: Lei 19/2012 [corpo] arts. 50 n.ºs 1, 4; 52 n.ºs 1, 3;
53 n.ºs 1, 5 (vigor 1900-01-01) -/
def resultado (s : Nat → Bool) (e : Nat) (d1 : Option (Nat × Dec1)) (d2 : Option (Nat × Dec2)) :
    Resultado :=
  match d1 with
  | some (t, dec) =>
    if clock s t < prazoFase1 then
      match dec with
      | .naoAbrangida => .naoAbrangida
      | .naoOposicao c => .naoOposicao c false
      | .investigacao =>
        match d2 with
        | some (t2, dec2) =>
          if clock s t2 < prazoFase2 + min e prorrogMax then
            match dec2 with
            | .naoOposicao c => .naoOposicao c false
            | .proibicao => .proibicao
          else .naoOposicao false true
        | none => .naoOposicao false true
    else .naoOposicao false true
  | none => .naoOposicao false true

theorem silence_is_clearance (s : Nat → Bool) (e : Nat) (d2 : Option (Nat × Dec2)) :
    resultado s e none d2 = .naoOposicao false true := rfl

theorem prohibit_needs_phase2 (s : Nat → Bool) (e : Nat) (d1 : Option (Nat × Dec1))
    (d2 : Option (Nat × Dec2)) (h : resultado s e d1 d2 = .proibicao) :
    ∃ t t2, d1 = some (t, .investigacao) ∧ clock s t < prazoFase1 ∧
      d2 = some (t2, .proibicao) ∧ clock s t2 < prazoFase2 + min e prorrogMax := by
  rcases d1 with _ | ⟨t, dec⟩
  · simp [resultado] at h
  · simp only [resultado] at h
    split at h
    · rename_i h1
      cases dec with
      | naoAbrangida => simp at h
      | naoOposicao c => simp at h
      | investigacao =>
        rcases d2 with _ | ⟨t2, dec2⟩
        · simp at h
        · simp only at h
          split at h
          · rename_i h2
            cases dec2 with
            | naoOposicao c => simp at h
            | proibicao => exact ⟨t, t2, rfl, h1, rfl, h2⟩
          · simp at h
    · simp at h

/-- A result reached by timely decisions is unchanged by more suspension or a longer extension. -/
theorem outcome_stable_susp (s s' : Nat → Bool) (hs : ∀ d, s d = true → s' d = true) (e : Nat)
    (t : Nat) (dec : Dec1) (t2 : Nat) (dec2 : Dec2)
    (h1 : clock s t < prazoFase1) (h2 : clock s t2 < prazoFase2 + min e prorrogMax) :
    resultado s' e (some (t, dec)) (some (t2, dec2)) = resultado s e (some (t, dec)) (some (t2, dec2)) := by
  have a1 := clock_anti s s' hs t
  have a2 := clock_anti s s' hs t2
  have h1' : clock s' t < prazoFase1 := by omega
  have h2' : clock s' t2 < prazoFase2 + min e prorrogMax := by omega
  simp only [resultado, if_pos h1, if_pos h1', if_pos h2, if_pos h2']

theorem outcome_stable_ext (s : Nat → Bool) (e e' : Nat) (he : e ≤ e') (t : Nat) (dec : Dec1)
    (t2 : Nat) (dec2 : Dec2) (h1 : clock s t < prazoFase1)
    (h2 : clock s t2 < prazoFase2 + min e prorrogMax) :
    resultado s e' (some (t, dec)) (some (t2, dec2)) = resultado s e (some (t, dec)) (some (t2, dec2)) := by
  have h2' : clock s t2 < prazoFase2 + min e' prorrogMax := by
    have : min e prorrogMax ≤ min e' prorrogMax := by omega
    omega
  simp only [resultado, if_pos h1, if_pos h2, if_pos h2']

/-- Reading of 51.º n.º 2 without the 20 wd limit: suspension from day `a` until a communication
that never comes. The phase-1 clock never reaches 30 if fewer than 30 days ran before `a`. -/
theorem unbounded_suspension_blocks_tacit (a : Nat) (ha : a < prazoFase1) (t : Nat) :
    ¬ expired (fun d => decide (a ≤ d)) prazoFase1 t := by
  unfold expired
  have : ∀ t, clock (fun d => decide (a ≤ d)) t ≤ a := by
    intro t
    induction t with
    | zero => simp [clock]
    | succ t ih =>
      have := clock_le (fun d => decide (a ≤ d)) t
      simp only [clock]
      by_cases h : a ≤ t
      · simp [h]; omega
      · simp [h]; omega
  have := this t; omega

/-- With at most `k` suspended days in total, a `base`-day deadline has run by `base + k`. -/
theorem bounded_suspension_expires (s : Nat → Bool) (k base : Nat)
    (hk : ∀ t, t - clock s t ≤ k) : expired s base (base + k) := by
  unfold expired; have := hk (base + k); have := clock_le s (base + k); omega

/-- Hearing obligation: dispensable only for an unconditional non-opposition with no opponents.
Source: Lei 19/2012 [corpo] art. 54 n.ºs 1, 3 (vigor 1900-01-01) -/
def audienciaObrigatoria (r : Resultado) (opositores : Bool) : Bool :=
  match r with
  | .naoOposicao false false => opositores
  | .naoOposicao _ true => false   -- tacit: no decision is taken
  | _ => true

theorem hearing_for_prohibition (op : Bool) : audienciaObrigatoria .proibicao op = true := rfl

/-! ## Arts. 68.º–74.º — sanctions -/

/-- Infractions of art. 68.º n.º 1 a)–k). Source: Lei 19/2012 [corpo] art. 68 n.º 1 (vigor 2022-09-16) -/
inductive Infr | a | b | c | d | e | f | g | h | i | j | k
  deriving DecidableEq, Repr

def Infr.all : List Infr := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k]

def Infr.aG : Infr → Bool
  | .a | .b | .c | .d | .e | .f | .g => true
  | _ => false

def Infr.hK (x : Infr) : Bool := !x.aG

/-- 68.º n.º 1 h)–j) (the infractions of 69.º n.º 9). -/
def Infr.hJ (x : Infr) : Bool := x.hK && x != .k

inductive Sujeito | empresa | singular
  deriving DecidableEq, Repr

/-- Ceiling kinds of art. 69.º. -/
inductive Moldura
  | pctVN (r : Int)        -- % of worldwide turnover (n.ºs 4–5)
  | pctRendimento (r : Int) -- % of annual work income (n.º 8)
  | uc (lo hi : Nat)       -- UC frame (n.ºs 9–10)
  deriving DecidableEq, Repr

/-- The frame of art. 69.º for each (subject, infraction). N.º 9 (10–50 UC, h)–j)) is limited to
"pessoas singulares"; n.º 10 (2–10 UC, k)) names no subject, so it applies to undertakings too.
Source: Lei 19/2012 [corpo] art. 69 n.ºs 4, 8, 9, 10 (vigor 2022-09-16) -/
def moldura : Sujeito → Infr → Option Moldura
  | _, .k => some (.uc 2 10)
  | .empresa, x => if x.aG then some (.pctVN 10000) else none
  | .singular, x => if x.aG then some (.pctRendimento 10000) else some (.uc 10 50)

theorem frame_gaps : ∀ p ∈ [Sujeito.empresa, .singular], ∀ x ∈ Infr.all,
    (moldura p x = none ↔ (p = .empresa ∧ x.hJ = true)) := by decide

/-- UC frames (n.ºs 9–10), amounts in cents for UC value `u > 0`: the k) frame [2u, 10u] and the
h)–j) frame [10u, 50u] share exactly the point 10 UC. -/
theorem uc_frames_touch (u : Int) (hu : 0 < u) (x : Int) :
    ((2 * u ≤ x ∧ x ≤ 10 * u) ∧ (10 * u ≤ x ∧ x ≤ 50 * u)) ↔ x = 10 * u := by
  omega

/-- 10 % ceiling in 10⁻⁵ cent. Source: Lei 19/2012 [corpo] art. 69 n.º 4 (vigor 2022-09-16) -/
def tetoVN (T : Int) : Int := scaled T 10000

/-- With n.º 7: `Tdec` turnover of the year before the decision, `Tinf` of the year before the
infraction. Source: Lei 19/2012 [corpo] art. 69 n.ºs 4, 7 (vigor 2022-09-16) -/
def tetoN7 (Tdec Tinf : Int) : Int := min (tetoVN Tdec) (tetoVN Tinf)

theorem cap_n7_growth (Tdec Tinf : Int) (h : Tinf ≤ Tdec) : tetoN7 Tdec Tinf = tetoVN Tinf := by
  unfold tetoN7 tetoVN scaled; omega

theorem cap_n7_mono (Tdec Tinf Tdec' Tinf' : Int) (h1 : Tdec ≤ Tdec') (h2 : Tinf ≤ Tinf') :
    tetoN7 Tdec Tinf ≤ tetoN7 Tdec' Tinf' := by
  unfold tetoN7 tetoVN scaled; omega

/-- Association ceiling: 10 % of the aggregate turnover of the members active in the market.
Source: Lei 19/2012 [corpo] art. 69 n.º 5 (vigor 2022-09-16) -/
def tetoAssoc (membros : List Int) : Int := tetoVN (tot membros)

theorem assoc_cap_additive (membros : List Int) :
    tetoAssoc membros = tot (membros.map tetoVN) := by
  unfold tetoAssoc
  induction membros with
  | nil => simp [tot, tetoVN, scaled]
  | cons a l ih => simp only [tot, List.map, ← ih]; unfold tetoVN scaled; rw [Int.add_mul]

/-- Periodic penalty: ≤ 5 % of average daily turnover (`T / diasAno`) per day of delay.
Accumulated after `d` days, compared with the 10 % ceiling, both scaled by `diasAno`.
Modelling choice: the same turnover `T` is used for both (art. 72.º refers to the year before the
penalty decision, 69.º n.º 4 to the year before the final decision); art. 72.º applies "sem prejuízo"
of art. 69.º, so the comparison is illustrative, not a legal cap on the penalty.
Source: Lei 19/2012 [corpo] art. 72 (vigor 2022-09-16) -/
def spcAcumEscalada (T : Int) (d : Nat) : Int := (d : Int) * scaled T 5000

theorem spc_reaches_cap (T : Int) (hT : 0 < T) (d : Nat) :
    spcAcumEscalada T d ≤ 365 * tetoVN T ↔ d ≤ 730 := by
  unfold spcAcumEscalada tetoVN scaled
  have e1 : (d : Int) * (T * 5000) = ((d : Int) * 5000) * T := by grind
  have e2 : (365 : Int) * (T * 10000) = 3650000 * T := by grind
  rw [e1, e2, Int.mul_le_mul_right hT]; omega

theorem spc_reaches_cap_leap (T : Int) (hT : 0 < T) (d : Nat) :
    spcAcumEscalada T d ≤ 366 * tetoVN T ↔ d ≤ 732 := by
  unfold spcAcumEscalada tetoVN scaled
  have e1 : (d : Int) * (T * 5000) = ((d : Int) * 5000) * T := by grind
  have e2 : (366 : Int) * (T * 10000) = 3660000 * T := by grind
  rw [e1, e2, Int.mul_le_mul_right hT]; omega

/-- Accessory ban: at most two years (months). Source: Lei 19/2012 [corpo] art. 71 n.º 2 (vigor 1900-01-01) -/
def sancaoAcessoriaMaxMeses : Nat := 24

/-- Security for suspensive effect: half the fine. Source: Lei 19/2012 [corpo] art. 84 n.º 5 (vigor 2022-09-16) -/
def caucaoEscalada (coimaEscalada : Int) : Int := coimaEscalada / 2

theorem caucao_le_5pct (T coima : Int) (h : coima ≤ tetoVN T) :
    caucaoEscalada coima ≤ scaled T 5000 := by
  unfold caucaoEscalada; unfold tetoVN scaled at h; unfold scaled; omega

/-- Decisive-influence presumption (capital in milli-percent). Source: Lei 19/2012 [corpo] art. 73 n.º 3 (vigor 2022-09-16) -/
def presumeInfluencia (cap : Int) : Bool := decide (cap ≥ 90000)
/-- Majority holding. Source: Lei 19/2012 [corpo] art. 3 n.º 2 a) (vigor 2022-09-16) -/
def participacaoMaioritaria (cap : Int) : Bool := decide (cap > 50000)

theorem presumption_strict :
    (∀ c, presumeInfluencia c = true → participacaoMaioritaria c = true) ∧
    (∀ c, 50000 < c → c < 90000 → participacaoMaioritaria c = true ∧ presumeInfluencia c = false) := by
  unfold presumeInfluencia participacaoMaioritaria
  constructor <;> intro c <;> simp <;> omega

/-! ## Arts. 77.º–78.º — leniency; arts. 22.º n.º 14, 27.º n.º 12 — settlement -/

/-- Reduction band (milli-percent) of the applicant of rank `i` (0 = first), halved if the
application follows the nota de ilicitude. Source: Lei 19/2012 [corpo] art. 78 n.ºs 2, 5 (vigor 2022-09-16) -/
def banda (i : Nat) (aposNota : Bool) : Int × Int :=
  let b : Int × Int := match i with
    | 0 => (30000, 50000)
    | 1 => (20000, 30000)
    | _ => (0, 20000)
  if aposNota then (b.1 / 2, b.2 / 2) else b

def naBanda (i : Nat) (n : Bool) (r : Int) : Prop := (banda i n).1 ≤ r ∧ r ≤ (banda i n).2

theorem banda_cases (i : Nat) (n : Bool) :
    banda i n = (if n then (if i = 0 then (15000, 25000) else if i = 1 then (10000, 15000) else (0, 10000))
                 else (if i = 0 then (30000, 50000) else if i = 1 then (20000, 30000) else (0, 20000))) := by
  unfold banda
  match i with
  | 0 => cases n <;> rfl
  | 1 => cases n <;> rfl
  | i + 2 => cases n <;> rfl

theorem bands_ordered (i j : Nat) (hi1 : i ≤ 1) (hij : i < j) (n : Bool) (ri rj : Int)
    (hi : naBanda i n ri) (hj : naBanda j n rj) : rj ≤ ri := by
  unfold naBanda at *; rw [banda_cases] at hi hj
  have hj0 : j ≠ 0 := by omega
  rcases (show i = 0 ∨ i = 1 by omega) with h | h
  · subst h
    rcases (show j = 1 ∨ 2 ≤ j by omega) with h' | h'
    · subst h'; cases n <;> simp at hi hj <;> omega
    · have hj1 : j ≠ 1 := by omega
      cases n <;> simp [hj0, hj1] at hi hj <;> omega
  · subst h
    have hj1 : j ≠ 1 := by omega
    cases n <;> simp [hj0, hj1] at hi hj <;> omega

/-- Among the "demais" (rank ≥ 3) no order is guaranteed: a later applicant may get more. -/
theorem demais_unordered : naBanda 2 false 0 ∧ naBanda 3 false 20000 := by
  unfold naBanda; decide

theorem bands_touch_12 (r : Int) : naBanda 0 false r ∧ naBanda 1 false r ↔ r = 30000 := by
  unfold naBanda; simp [banda]; omega

theorem bands_touch_23 (r : Int) (j : Nat) (hj : 2 ≤ j) :
    naBanda 1 false r ∧ naBanda j false r ↔ r = 20000 := by
  unfold naBanda; rw [banda_cases, banda_cases]
  have h0 : j ≠ 0 := by omega
  have h1 : j ≠ 1 := by omega
  simp [h0, h1]; omega

theorem bands_disjoint_13 (r : Int) (j : Nat) (hj : 2 ≤ j) : ¬ (naBanda 0 false r ∧ naBanda j false r) := by
  unfold naBanda; rw [banda_cases, banda_cases]
  have h0 : j ≠ 0 := by omega
  have h1 : j ≠ 1 := by omega
  simp [h0, h1]; omega

/-- Per-applicant reading of 78.º n.º 5: if the earlier applicant filed after the nota, so did the
later one. Then the guaranteed minimum of ranks 1–2 dominates the maximum of any later rank. -/
theorem order_across_nota (i j : Nat) (hi2 : i ≤ 1) (hij : i < j) (ni nj : Bool)
    (htime : ni = true → nj = true) : (banda j nj).2 ≤ (banda i ni).1 := by
  rw [banda_cases, banda_cases]
  have hj0 : j ≠ 0 := by omega
  cases ni <;> cases nj <;> simp at htime <;>
    (rcases (show i = 0 ∨ i = 1 by omega) with h | h) <;> subst h <;> simp [hj0] <;>
    split <;> (try simp) <;> omega

/-- Global reading ("se o pedido de algum dos visados for apresentado após …"): the first
applicant's band depends on a later applicant's timing, and the two possible bands are disjoint. -/
theorem global_reading_disjoint (r : Int) : ¬ (naBanda 0 false r ∧ naBanda 0 true r) := by
  unfold naBanda; simp [banda]; omega

/-- Immunity conditions of 77.º n.º 2 a)–e) and the subset imported by 78.º n.º 1 b).
Source: Lei 19/2012 [corpo] art. 77 n.º 2 (vigor 2022-09-16); art. 78 n.º 1 (vigor 2022-09-16) -/
structure Condicoes where
  coopera : Bool          -- 77.º n.º 2 a)
  cessou : Bool           -- b)
  semCoacao : Bool        -- c)
  semDestruicao : Bool    -- d)
  semRevelacao : Bool     -- e)
  primeiro : Bool         -- 77.º n.º 1 (first, a) or b))
  valorAdicional : Bool   -- 78.º n.º 1 a)
  revela : Bool           -- 78.º n.º 1 c) / 77.º n.º 1

def dispensa (c : Condicoes) : Bool :=
  c.primeiro && c.revela && c.coopera && c.cessou && c.semCoacao && c.semDestruicao && c.semRevelacao

/-- 78.º n.º 1, literal chapeau: "não reunindo todas as condições estabelecidas no n.º 1 do artigo
anterior" (77.º n.º 1 = first + revealing), plus a)–c). -/
def reducao (c : Condicoes) : Bool :=
  !(c.primeiro && c.revela) && c.valorAdicional && c.coopera && c.cessou && c.semDestruicao && c.semRevelacao && c.revela

/-- Alternative reading of the chapeau: "not qualifying for immunity" (77.º n.ºs 1 and 2). -/
def reducaoAlt (c : Condicoes) : Bool :=
  !dispensa c && c.valorAdicional && c.coopera && c.cessou && c.semDestruicao && c.semRevelacao && c.revela

theorem coercer_no_immunity_but_reduction :
    ∃ c : Condicoes, c.semCoacao = false ∧ dispensa c = false ∧ reducao c = true ∧ reducaoAlt c = true :=
  ⟨⟨true, true, false, true, true, false, true, true⟩, rfl, rfl, rfl, rfl⟩

/-- A first applicant who coerced others: no immunity; under the literal chapeau no reduction either,
whatever the other conditions; under the alternative reading a reduction is possible. -/
theorem first_coercer_gap :
    (∀ c : Condicoes, c.primeiro = true → c.revela = true → c.semCoacao = false →
      dispensa c = false ∧ reducao c = false) ∧
    reducaoAlt ⟨true, true, false, true, true, true, true, true⟩ = true := by
  refine ⟨?_, rfl⟩
  intro c h1 h2 h3; simp [dispensa, reducao, h1, h2, h3]

/-- Every reduction band tops at 50 %, whatever the rank and timing (so in particular a coercer
admitted to a reduction pays at least half the fine). -/
theorem coercer_pays_half (i : Nat) (n : Bool) (r : Int) (h : naBanda i n r) : r ≤ 50000 := by
  unfold naBanda at h; rw [banda_cases] at h
  cases n <;> simp at h <;> split at h <;> (try split at h) <;> simp at h <;> omega

/-- Fine after leniency `r` and settlement `s` reductions (milli-percent), additive reading
("somada"), scaled by 10¹⁰ (both readings use the same scale). Source: Lei 19/2012 [corpo] art. 22 n.º 14; art. 27 n.º 12 (vigor 1900-01-01);
art. 82 n.º 2 (vigor 1900-01-01) -/
def coimaAditiva (B r s : Int) : Int := B * (100000 * (100000 - r - s))
/-- Compounding reading (settlement applied to the already reduced fine), same scale. -/
def coimaComposta (B r s : Int) : Int := B * ((100000 - r) * (100000 - s))

theorem settlement_additive_le_mult (B r s : Int) (hB : 0 ≤ B) (hr : 0 ≤ r) (hs : 0 ≤ s) :
    coimaAditiva B r s ≤ coimaComposta B r s := by
  unfold coimaAditiva coimaComposta
  have : (100000 - r) * (100000 - s) = 100000 * (100000 - r - s) + r * s := by grind
  rw [this]; apply Int.mul_le_mul_of_nonneg_left _ hB; have := Int.mul_nonneg hr hs; omega

theorem settlement_nonneg_iff (B r s : Int) (hB : 0 < B) :
    0 ≤ coimaAditiva B r s ↔ r + s ≤ 100000 := by
  unfold coimaAditiva
  constructor
  · intro h
    have h' : 0 ≤ 100000 * (100000 - r - s) := by
      rcases Int.lt_or_le (100000 * (100000 - r - s)) 0 with hl | hl
      · have h2 := Int.mul_lt_mul_of_pos_left hl hB
        rw [Int.mul_zero] at h2
        exact absurd (Int.lt_of_le_of_lt h h2) (Int.lt_irrefl _)
      · exact hl
    omega
  · intro h; apply Int.mul_nonneg (Int.le_of_lt hB); omega

/-! ## Art. 74.º — prescription; RGCO fallback -/

/-- Literal scope of the 74.º n.º 1 chapeau: infractions of arts. 9, 11, 12 and 101/102 TFUE,
i.e. 68.º n.º 1 a) and b). Source: Lei 19/2012 [corpo] art. 74 n.º 1 (vigor 2022-09-16) -/
def ambito74Literal : Infr → Bool
  | .a | .b => true
  | _ => false

/-- Period (months). Source: Lei 19/2012 [corpo] art. 74 n.º 1 a), b) (vigor 2022-09-16) -/
def prazo74 (x : Infr) : Nat := if x.hK then 36 else 60

/-- Absolute limit after interruption/suspension (months). Source: Lei 19/2012 [corpo] art. 74 n.º 8 (vigor 2022-09-16) -/
def limite74 (x : Infr) : Nat := if x.hK then 60 else 90

theorem literal_74a_dead (x : Infr) : ¬ (ambito74Literal x = true ∧ x.hK = true) := by
  cases x <;> decide

/-- RGCO art. 27.º: period (months) by the maximum applicable fine (cents).
Source: DL 433/1982 [corpo] art. 27 a)–c) (vigor 2001-12-29) -/
def prazoRGCO (maxCoima : Int) : Nat :=
  if maxCoima ≥ 4987979 then 60 else if maxCoima ≥ 249399 then 36 else 12

/-- RGCO art. 28.º n.º 3: "prazo da prescrição acrescido de metade".
Source: DL 433/1982 [corpo] art. 28 n.º 3 (vigor 2001-12-29) -/
def limiteRGCO (p : Nat) : Nat := p + p / 2

/-- Window for the oficioso merger procedure (months). Source: Lei 19/2012 [corpo] art. 56 n.º 1 (vigor 1900-01-01) -/
def janelaOficioso : Nat := 60

/-- Gun-jumping (68.º f)) by an undertaking with world turnover `T` (cents): maximum fine = 10 % T.
Comparison done in 10⁻⁵ cent to avoid rounding: max ≥ 49 879,79 € ↔ `T * 10000 ≥ 4987979 * 100000`. -/
def prazoGunJumping (T : Int) : Nat :=
  if tetoVN T ≥ 4987979 * 100000 then 60 else if tetoVN T ≥ 249399 * 100000 then 36 else 12

theorem gunjumping_outside_74 : ambito74Literal .f = false ∧ Infr.hK .f = false := by decide

theorem gunjumping_5y_iff (T : Int) : prazoGunJumping T = 60 ↔ T ≥ 49879790 := by
  unfold prazoGunJumping tetoVN scaled
  constructor
  · intro h; split at h
    · omega
    · split at h <;> simp at h
  · intro h; rw [if_pos (by omega)]

theorem gunjumping_rgco_short (T : Int) (h : T < 49879790) : prazoGunJumping T < janelaOficioso := by
  unfold prazoGunJumping tetoVN scaled janelaOficioso
  rw [if_neg (by omega)]; split <;> omega

/-- Elapsed `e` months (net of n.º 9 suspension): procedure prescribed by the absolute limit. -/
def prescritoLimite (lim e : Nat) : Prop := lim ≤ e

theorem cap74a_exceeds_rgco (x : Infr) (hx : x.hK = true) (e : Nat) :
    (prescritoLimite (limite74 x) e → prescritoLimite (limiteRGCO (prazo74 x)) e) ∧
    (54 ≤ e ∧ e < 60 → prescritoLimite (limiteRGCO (prazo74 x)) e ∧ ¬ prescritoLimite (limite74 x) e) := by
  unfold prescritoLimite limite74 limiteRGCO prazo74; simp [hx]; omega

theorem cap74b_eq_rgco (x : Infr) (hx : x.hK = false) : limite74 x = limiteRGCO (prazo74 x) := by
  unfold limite74 limiteRGCO prazo74; simp [hx]

/-- Two readings of the n.º 8 limit vis-à-vis n.º 9 (`a` = months under judicial appeal). -/
def prescritoExcl (lim e a : Nat) : Prop := lim + a ≤ e
def prescritoIncl (lim e _a : Nat) : Prop := lim ≤ e

/-- 74.º n.º 9 requires that appeal time never contributes to prescription. -/
def respeitaN9 (P : Nat → Nat → Nat → Prop) : Prop := ∀ lim e a, P lim (e + a) a ↔ P lim e 0

theorem n9_reading_excl_respects : respeitaN9 prescritoExcl := by
  intro lim e a; unfold prescritoExcl; omega

theorem n9_reading_incl_violates : ¬ respeitaN9 prescritoIncl := by
  intro h; have := (h 60 0 60).1 (by unfold prescritoIncl; omega); unfold prescritoIncl at this; omega

/-- Paragraphs of art. 69.º (current numbering) that establish a sanction frame.
Source: Lei 19/2012 [corpo] art. 69 (vigor 2022-09-16) -/
def n69Sancao (n : Nat) : Bool := n ∈ [4, 5, 8, 9, 10]
/-- The infractions whose frame a paragraph of art. 69.º sets (empty if none). -/
def n69Infr : Nat → List Infr
  | 4 | 5 | 8 => [.a, .b, .c, .d, .e, .f, .g]
  | 9 => [.h, .i, .j]
  | 10 => [.k]
  | _ => []

/-- Literal references of 74.º n.º 10. Source: Lei 19/2012 [corpo] art. 74 n.º 10 (vigor 2022-09-16) -/
def refs74n10 : List Nat := [6, 10, 11]

theorem n10_stale_refs : refs74n10.filter n69Sancao = [10] := by decide

/-- Reading [9, 10]: exactly the frames of h)–k), which are also the 3-year cases of 74.º n.º 1 a). -/
theorem n10_intended :
    ([9, 10].flatMap n69Infr) = [Infr.h, .i, .j, .k] ∧
    (∀ x ∈ Infr.all, x ∈ [9, 10].flatMap n69Infr ↔ prazo74 x = 36) := by decide

/-! ## Procedural periods (recorded for reference) -/

/-- (article, minimum?, value, unit) for the periods quoted in the module docstring; units: du =
working days, d = days, m = months. 24.º n.º 1 and 29.º n.º 1 are "sempre que possível" targets.
Source: Lei 19/2012 [corpo] arts. 15 n.º 4, 22 n.ºs 1, 3, 6, 9, 24 n.º 1, 25 n.ºs 1, 5, 27 n.º 2,
29 n.º 1, 34 n.º 2, 45 n.º 2, 47 n.º 2, 64 n.º 2, 80-C n.ºs 1, 5, 6, 8, 84 n.º 5, 85 n.º 1, 87 n.º 1,
89 n.ºs 3–5 (vigor per article) -/
def periodos : List (String × Bool × Nat × String) :=
  [("15.4", true, 10, "du"), ("22.1", true, 10, "du"), ("22.6", true, 10, "du"),
   ("22.9", true, 10, "du"), ("25.1", true, 30, "du"), ("25.5", true, 10, "du"),
   ("27.2", false, 30, "du"), ("45.2", false, 7, "du"), ("47.2-pub", false, 5, "du"),
   ("47.2-obs", true, 10, "du"), ("64.2", true, 10, "du"), ("80-C.1", true, 15, "d"),
   ("80-C.6", false, 20, "du"), ("85.1", false, 20, "du"), ("87.1", false, 60, "d"),
   ("89.3", false, 30, "d"), ("89.4", false, 20, "d"), ("89.5", false, 10, "d"),
   ("22.3", true, 10, "du"),     -- information given 10 du before the conversations start
   ("24.1", false, 18, "m"), ("29.1", false, 12, "m"), ("34.2", false, 90, "d"),
   ("80-C.5", false, 10, "du"), ("80-C.8", false, 10, "du"), ("84.5", false, 20, "d")]

end Law.Concorrencia
