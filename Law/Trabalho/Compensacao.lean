import Law.Common

/-!
# Código do Trabalho — compensation for termination (art. 366.º and the articles that refer to it)

## What is formalized (sources, all `Lei 7/2009 [anexo]`, text read from `data/dre.sqlite3`)
* art. 366.º (vigor 2023-05-01) n.º 1 and n.º 2 a)–d): 14 days of *retribuição base e diuturnidades*
  per complete year; monthly base capped at 20 × RMMG (a); global cap 12 × monthly base or, when (a)
  applies, 240 × RMMG (b); daily value = monthly / 30 (c); fractions of a year pro rata (d).
* art. 344.º n.º 2 and 345.º n.ºs 4–5 (vigor 2023-05-01): **24** days per year for fixed-term
  contracts (termo certo / incerto), "calculada nos termos do artigo 366.º".
  (The 18-day figure of earlier versions is *not* the law in force; the DB text says 24.)
* art. 346.º n.º 5, 347.º n.º 5, 372.º, 379.º n.º 1, 164.º n.º 1 b)/c), 194.º n.º 5, 396.º n.º 5:
  compensation "nos termos do artigo 366.º" — i.e. the 14-day rule (`compCollective`).
* art. 148.º n.ºs 1, 5 (vigor 2019-10-01): maximum durations of fixed-term contracts (2 / 4 years).
* art. 391.º n.ºs 1, 3, art. 392.º n.º 3, art. 396.º n.ºs 1–2: court indemnities (15–45 / 30–60
  days per year, floors of 3 / 6 months) for comparison with the art. 366.º compensation.

Units: money in cents (ℕ, all amounts are non-negative); seniority `s` in days; a year of seniority is
365 days (see `AvisoPrevio.lean` for the leap-year reading issue). Since (c) divides by 30 and (d) is
pro rata by days/365, the exact compensation is a rational with denominator `den = 30·365 = 10950`;
we keep it exact as a natural number in units of `1/10950` cent and only round in `compCents`.
RMMG (`R`) is a parameter; theorems hold for every `R`.

## FINDINGS
* `globalCap_eq`, `globalCap_readings_agree`: the "240 × RMMG" branch of n.º 2 b) is **redundant**:
  under every reading of "quando seja aplicável o limite previsto na alínea anterior" (strict,
  non-strict, or `min`), the global cap equals exactly `12 × min(base, 20·RMMG)`. It is never an
  independent constraint.
* `comp_factor`: hence compensation factorizes as `cappedBase × min(D·s, 12·10950)` — the
  seniority effect and the pay effect are separable; the global cap is a pure seniority cap.
* `cap_binds_iff`, `collective_cap_threshold`, `fixedTerm_cap_threshold`: the global cap binds iff
  `D·s ≥ 131400`: for 14 days at ≥ 9386 days of seniority (25 years 261 days); for 24 days at exactly
  15 years (5475 days).
* `fixedTerm_cap_dead_letter`: since a fixed-term contract lasts at most 4 years (art. 148.º n.º 5),
  the n.º 2 b) global cap can never bind for the 24-day compensation of arts. 344/345.
* `comp_mono_seniority`, `comp_mono_base`, `comp_mono_days`, `comp_saturates`, `comp_le_240_rmmg`:
  monotone in seniority, pay and day-multiplier; constant once base ≥ 20·RMMG; never above 240·RMMG.
* `comp_lipschitz` vs `completeYears_cliff`: with (d) each extra day adds at most `D` days' pay / 365
  (no cliff); under the n.º 1-only reading (complete years) each anniversary is a cliff of `D` days' pay.
* `fixedTerm_ge_collective`, `fixedTerm_gt_collective_iff`: 24-day ≥ 14-day compensation, strictly
  unless pay or seniority is zero or *both* are at the global cap (i.e. the 14-day one too:
  ≥ 9386 days ≈ 25,7 years — impossible for a fixed-term contract by art. 148). Between 15 and
  25,7 years only the 24-day compensation is capped and the inequality is still strict.
* `daily30_favours_worker`: the "÷30" convention of (c) gives a daily value 365/360 times the
  "annual ÷ 365" convention (strictly larger for any positive pay).
* `ind391_ge_comp366`, `ind391_ge_ind396`, `ind392_ge_ind391`: a court indemnity under 391.º is
  never below the 366.º compensation (any 15–45 multiplier, any RMMG); 391.º counts a fraction as a
  whole year so it dominates the pro-rata 396.º formula; 392.º (≥30 days, ≥6 months) dominates 391.º at
  the 15-day floor; `ind391_floor_binds`: the 3-month floor of 391.º n.º 3 binds (at 15 days) for all seniority ≤ 6 years.

## Left out
* The pay components themselves (what counts as retribuição base / diuturnidades), the FGCT (n.º 3),
  the acceptance presumption (n.ºs 4–5), temporary-agency contracts (n.º 6 → art. 182.º etc.).
* Rounding: the statute does not say how to round; `compCents` floors, the theorems are on exact values.
* Transitional regimes of Lei 23/2012, 69/2013, 13/2023 for contracts concluded before those dates.
-/

namespace Law.Trabalho.Compensacao

/-- Denominator: (c) divides the monthly value by 30, (d) prorates days over a 365-day year. -/
def den : Nat := 30 * 365

/-- Day multipliers.
Source: Lei 7/2009 [anexo] art. 366 n.º 1 (vigor 2023-05-01)
"14 dias de retribuição base e diuturnidades por cada ano completo de antiguidade". -/
def daysCollective : Nat := 14

/-- Source: Lei 7/2009 [anexo] art. 344 n.º 2 (vigor 2023-05-01)
"24 dias de retribuição base e diuturnidades por cada ano completo de antiguidade, calculada nos
termos do artigo 366.º"; identically art. 345 n.ºs 4–5 (vigor 2023-05-01) for termo incerto. -/
def daysFixedTerm : Nat := 24

/-- Source: Lei 7/2009 [anexo] art. 366 n.º 2 a) (vigor 2023-05-01)
"O valor da retribuição base mensal e diuturnidades … não pode ser superior a 20 vezes a retribuição
mínima mensal garantida". -/
def capBase (R base : Nat) : Nat := min base (20 * R)

/-- Literal reading of n.º 2 b): the limit of (a) "is applicable" when the base exceeds it.
Source: Lei 7/2009 [anexo] art. 366 n.º 2 b) (vigor 2023-05-01)
"O montante global da compensação não pode ser superior a 12 vezes a retribuição base mensal e
diuturnidades do trabalhador ou, quando seja aplicável o limite previsto na alínea anterior, a 240
vezes a retribuição mínima mensal garantida". -/
def globalCap (R base : Nat) : Nat := if base > 20 * R then 240 * R else 12 * base

/-- Alternative reading: (a) "is applicable" already when base = 20·RMMG. -/
def globalCapNonStrict (R base : Nat) : Nat := if base ≥ 20 * R then 240 * R else 12 * base

/-- Alternative reading: both ceilings always apply cumulatively. -/
def globalCapMin (R base : Nat) : Nat := min (12 * base) (240 * R)

/-- Compensation (exact, in units of 1/10950 cent) for `D` days per year, monthly base `base`
(cents), seniority `s` days, RMMG `R`: n.º 1 × (a) × (c) × (d), then (b).
Source: Lei 7/2009 [anexo] art. 366 n.º 2 c)–d) (vigor 2023-05-01)
"O valor diário … é o resultante da divisão por 30 …"; "Em caso de fração de ano, o montante da
compensação é calculado proporcionalmente." -/
def comp (R D base s : Nat) : Nat := min (D * capBase R base * s) (globalCap R base * den)

/-- The compensation "nos termos do artigo 366.º" (366/1, 346/5, 347/5, 372, 379/1, 164/1, 194/5,
396/5). -/
def compCollective (R base s : Nat) : Nat := comp R daysCollective base s

/-- Arts. 344/2, 345/4. -/
def compFixedTerm (R base s : Nat) : Nat := comp R daysFixedTerm base s

/-- Rounded down to cents (the statute is silent on rounding). -/
def compCents (R D base s : Nat) : Nat := comp R D base s / den

/-- Competing reading ignoring n.º 2 d): only complete years count (n.º 1 alone). -/
def compCompleteYears (R D base s : Nat) : Nat :=
  min (D * capBase R base * ((s / 365) * 365)) (globalCap R base * den)

/-! ### The two caps of n.º 2 -/

theorem globalCap_eq (R base : Nat) : globalCap R base = 12 * capBase R base := by
  unfold globalCap capBase; split <;> omega

theorem globalCap_readings_agree (R base : Nat) :
    globalCapNonStrict R base = globalCap R base ∧ globalCapMin R base = globalCap R base := by
  unfold globalCapNonStrict globalCapMin globalCap
  constructor
  · split <;> split <;> omega
  · split <;> omega

/-- The 240×RMMG branch is never a separate constraint: it is exactly 12 × the (a)-capped base. -/
theorem cap240_redundant (R base : Nat) (_h : base > 20 * R) :
    globalCap R base = 12 * capBase R base ∧ 240 * R = 12 * (20 * R) := by
  exact ⟨globalCap_eq R base, by omega⟩

theorem capDen (R base : Nat) : 12 * capBase R base * den = capBase R base * (12 * den) := by
  rw [Nat.mul_comm 12, Nat.mul_assoc]

theorem comp_factor (R D base s : Nat) :
    comp R D base s = capBase R base * min (D * s) (12 * den) := by
  have e1 : D * capBase R base * s = capBase R base * (D * s) := by
    rw [Nat.mul_comm D, Nat.mul_assoc]
  unfold comp; rw [globalCap_eq, e1, capDen, Nat.mul_min_mul_left]

theorem cap_binds_iff (R D base s : Nat) (hb : 0 < capBase R base) :
    comp R D base s = globalCap R base * den ↔ 12 * den ≤ D * s := by
  rw [comp_factor, globalCap_eq, capDen]
  constructor
  · intro h
    have := Nat.eq_of_mul_eq_mul_left hb h
    omega
  · intro h; rw [show min (D * s) (12 * den) = 12 * den by omega]

theorem collective_cap_threshold (R base s : Nat) (hb : 0 < capBase R base) :
    compCollective R base s = globalCap R base * den ↔ 9386 ≤ s := by
  unfold compCollective daysCollective; rw [cap_binds_iff R 14 base s hb]; unfold den; omega

theorem fixedTerm_cap_threshold (R base s : Nat) (hb : 0 < capBase R base) :
    compFixedTerm R base s = globalCap R base * den ↔ 15 * 365 ≤ s := by
  unfold compFixedTerm daysFixedTerm; rw [cap_binds_iff R 24 base s hb]; unfold den; omega

/-- Source: Lei 7/2009 [anexo] art. 148 n.º 1 (vigor 2019-10-01) "não pode ser superior a dois
anos"; n.º 5 "A duração do contrato de trabalho a termo incerto não pode ser superior a quatro anos". -/
def maxFixedTermDays : Nat := 4 * 365 + 1  -- 4 years, allowing one leap day

/-- Within art. 148.º limits the global cap of 366.º n.º 2 b) never binds for arts. 344/345. -/
theorem fixedTerm_cap_dead_letter (R base s : Nat) (hs : s ≤ maxFixedTermDays) :
    compFixedTerm R base s = daysFixedTerm * capBase R base * s := by
  rw [compFixedTerm, comp_factor]
  have : min (daysFixedTerm * s) (12 * den) = daysFixedTerm * s := by
    unfold maxFixedTermDays at hs; unfold daysFixedTerm den; omega
  rw [this, Nat.mul_comm (capBase R base), Nat.mul_assoc, Nat.mul_comm s, ← Nat.mul_assoc]

/-! ### Monotonicity, saturation, ceiling -/

theorem capBase_mono (R : Nat) {b b' : Nat} (h : b ≤ b') : capBase R b ≤ capBase R b' := by
  unfold capBase; omega

theorem comp_mono_seniority (R D base : Nat) {s s' : Nat} (h : s ≤ s') :
    comp R D base s ≤ comp R D base s' := by
  rw [comp_factor, comp_factor]
  apply Nat.mul_le_mul_left
  have := Nat.mul_le_mul_left D h
  omega

theorem comp_mono_days (R base s : Nat) {D D' : Nat} (h : D ≤ D') :
    comp R D base s ≤ comp R D' base s := by
  rw [comp_factor, comp_factor]
  apply Nat.mul_le_mul_left
  have := Nat.mul_le_mul_right s h
  omega

theorem comp_mono_base (R D s : Nat) {b b' : Nat} (h : b ≤ b') :
    comp R D b s ≤ comp R D b' s := by
  rw [comp_factor, comp_factor]
  exact Nat.mul_le_mul_right _ (capBase_mono R h)

theorem compCents_mono_seniority (R D base : Nat) {s s' : Nat} (h : s ≤ s') :
    compCents R D base s ≤ compCents R D base s' :=
  Nat.div_le_div_right (comp_mono_seniority R D base h)

theorem compCents_mono_base (R D s : Nat) {b b' : Nat} (h : b ≤ b') :
    compCents R D b s ≤ compCents R D b' s :=
  Nat.div_le_div_right (comp_mono_base R D s h)

/-- Above 20·RMMG pay is irrelevant. -/
theorem comp_saturates (R D base s : Nat) (h : 20 * R ≤ base) :
    comp R D base s = comp R D (20 * R) s := by
  rw [comp_factor, comp_factor]; unfold capBase
  rw [Nat.min_eq_right h, Nat.min_self]

/-- Absolute ceiling: at most 240 × RMMG (in units of 1/10950 cent), whatever pay and seniority. -/
theorem comp_le_240_rmmg (R D base s : Nat) : comp R D base s ≤ 240 * R * den := by
  rw [comp_factor]
  have h1 : capBase R base ≤ 20 * R := by unfold capBase; omega
  have h2 : min (D * s) (12 * den) ≤ 12 * den := by omega
  calc capBase R base * min (D * s) (12 * den) ≤ (20 * R) * (12 * den) := Nat.mul_le_mul h1 h2
    _ = 240 * R * den := by unfold den; omega

/-- …and the ceiling is attained (so it is sharp): pay ≥ 20·RMMG and ≥ 15 years at 24 days. -/
theorem comp_240_attained (R : Nat) :
    comp R 24 (20 * R) (15 * 365) = 240 * R * den := by
  rw [comp_factor]; unfold capBase den
  rw [Nat.min_self]
  have : min (24 * (15 * 365)) (12 * (30 * 365)) = 12 * (30 * 365) := by decide
  rw [this]; omega

/-! ### No cliff with (d); a cliff without it -/

theorem comp_lipschitz (R D base s : Nat) :
    comp R D base (s + 1) ≤ comp R D base s + D * capBase R base := by
  rw [comp_factor, comp_factor, Nat.mul_comm D (capBase R base), ← Nat.mul_add]
  apply Nat.mul_le_mul_left
  rw [Nat.mul_succ]; omega

/-- Under the reading that ignores (d), every anniversary below the cap is a jump of D days' pay
(D × base/30), i.e. `D * base * 365` units. -/
theorem completeYears_cliff (R D base k : Nat) (hk : D * (365 * (k + 1)) ≤ 12 * den) :
    compCompleteYears R D base (365 * (k + 1))
      = compCompleteYears R D base (365 * (k + 1) - 1) + D * capBase R base * 365 := by
  unfold compCompleteYears
  have e1 : 365 * (k + 1) / 365 * 365 = 365 * (k + 1) := by omega
  have e2 : (365 * (k + 1) - 1) / 365 * 365 = 365 * k := by omega
  rw [e1, e2, globalCap_eq]
  have hk' : D * (365 * k) ≤ 12 * den := by
    have := Nat.mul_le_mul_left D (show 365 * k ≤ 365 * (k + 1) by omega); omega
  have a1 : D * capBase R base * (365 * (k + 1)) ≤ 12 * capBase R base * den := by
    rw [Nat.mul_comm D, Nat.mul_assoc, Nat.mul_comm 12, Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ hk
  have a2 : D * capBase R base * (365 * k) ≤ 12 * capBase R base * den := by
    rw [Nat.mul_comm D, Nat.mul_assoc, Nat.mul_comm 12, Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ hk'
  rw [Nat.min_eq_left a1, Nat.min_eq_left a2]
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]

/-! ### Fixed-term (24 days) vs collective (14 days) -/

theorem fixedTerm_ge_collective (R base s : Nat) :
    compCollective R base s ≤ compFixedTerm R base s :=
  comp_mono_days R base s (by decide)

theorem fixedTerm_gt_collective_iff (R base s : Nat) :
    compCollective R base s < compFixedTerm R base s ↔
      0 < capBase R base ∧ 0 < s ∧ 14 * s < 12 * den := by
  unfold compCollective compFixedTerm daysCollective daysFixedTerm
  rw [comp_factor, comp_factor]
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · rcases Nat.eq_zero_or_pos (capBase R base) with h0 | h0
      · rw [h0] at h; simp at h
      · exact h0
    · rcases Nat.eq_zero_or_pos s with h0 | h0
      · subst h0; simp at h
      · exact h0
    · have := Nat.lt_of_mul_lt_mul_left h; unfold den at *; omega
  · rintro ⟨hb, hs, hc⟩
    apply Nat.mul_lt_mul_of_pos_left _ hb
    unfold den at *; omega

/-! ### Daily value convention (c) -/

/-- (c) "divisão por 30" gives a daily value ≥ the annual/365 convention: base/30 ≥ 12·base/365,
i.e. `12·base·30 ≤ 365·base`, strictly for positive pay (factor 365/360). -/
theorem daily30_favours_worker (base : Nat) (h : 0 < base) : 12 * base * 30 < 365 * base := by
  omega

/-- Consequence of (c): 30 days of compensation is exactly one monthly base; so the 12-month cap of
(b) is exactly 360 days of compensation. -/
theorem thirty_days_is_one_month (R base : Nat) (h : base ≤ 20 * R) :
    comp R 30 base 365 = base * den := by
  rw [comp_factor]; unfold capBase den
  rw [Nat.min_eq_left h]
  have : min (30 * 365) (12 * (30 * 365)) = 30 * 365 := by decide
  rw [this]

/-! ### Court indemnities (391.º, 392.º, 396.º) vs the 366.º compensation -/

/-- Years counted "por cada ano completo ou fracção" (391.º, 392.º): a started year counts whole. -/
def yearsCeil (s : Nat) : Nat := (s + 364) / 365

/-- Source: Lei 7/2009 [anexo] art. 391 n.º 1 (vigor 1900-01-01) "entre 15 e 45 dias de retribuição
base e diuturnidades por cada ano completo ou fracção de antiguidade"; n.º 3 "não pode ser inferior a
três meses de retribuição base e diuturnidades". Units: 1/10950 cent; 3 months = 3·base·den. -/
def ind391 (d base s : Nat) : Nat := max (d * base * (yearsCeil s * 365)) (3 * base * den)

/-- Source: Lei 7/2009 [anexo] art. 392 n.º 3 (vigor 1900-01-01) "entre 30 e 60 dias … por cada ano
completo ou fracção de antiguidade … não podendo ser inferior ao valor correspondente a seis meses". -/
def ind392 (d base s : Nat) : Nat := max (d * base * (yearsCeil s * 365)) (6 * base * den)

/-- Source: Lei 7/2009 [anexo] art. 396 n.º 1 (vigor 2018-03-20) "entre 15 e 45 dias … por cada ano
completo de antiguidade … não podendo ser inferior a três meses"; n.º 2 "No caso de fracção de ano de
antiguidade, o valor da indemnização é calculado proporcionalmente." -/
def ind396 (d base s : Nat) : Nat := max (d * base * s) (3 * base * den)

theorem ind391_ge_comp366 (R d base s : Nat) (hd : 15 ≤ d) :
    compCollective R base s ≤ ind391 d base s := by
  have h1 : compCollective R base s ≤ 14 * capBase R base * s := by
    unfold compCollective comp daysCollective; omega
  have h2 : 14 * capBase R base * s ≤ d * base * (yearsCeil s * 365) := by
    apply Nat.mul_le_mul
    · apply Nat.mul_le_mul (by omega); unfold capBase; omega
    · unfold yearsCeil; omega
  unfold ind391; omega

theorem ind391_ge_ind396 (d base s : Nat) : ind396 d base s ≤ ind391 d base s := by
  unfold ind396 ind391
  have : d * base * s ≤ d * base * (yearsCeil s * 365) :=
    Nat.mul_le_mul_left _ (by unfold yearsCeil; omega)
  omega

theorem ind392_ge_ind391 (base s : Nat) : ind391 15 base s ≤ ind392 30 base s := by
  unfold ind391 ind392
  have a : 15 * base * (yearsCeil s * 365) ≤ 30 * base * (yearsCeil s * 365) :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide))
  have b : 3 * base * den ≤ 6 * base * den :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide))
  omega

/-- The 3-month floor of 391.º n.º 3 binds at the 15-day minimum exactly for seniority up to 6 years
(15 days × 6 started years = 90 days = 3 months; tie at 5 years + a fraction .. 6 years). -/
theorem ind391_floor_binds (base s : Nat) (hb : 0 < base) :
    ind391 15 base s = 3 * base * den ↔ s ≤ 6 * 365 := by
  unfold ind391 den yearsCeil
  have e : 15 * base * ((s + 364) / 365 * 365) = base * (15 * ((s + 364) / 365 * 365)) := by
    rw [Nat.mul_comm 15 base, Nat.mul_assoc]
  have f : 3 * base * (30 * 365) = base * (3 * (30 * 365)) := by
    rw [Nat.mul_comm 3 base, Nat.mul_assoc]
  rw [e, f]
  constructor
  · intro h
    have h1 : base * (15 * ((s + 364) / 365 * 365)) ≤ base * (3 * (30 * 365)) := by omega
    have := Nat.le_of_mul_le_mul_left h1 hb
    omega
  · intro h
    have : base * (15 * ((s + 364) / 365 * 365)) ≤ base * (3 * (30 * 365)) :=
      Nat.mul_le_mul_left _ (by omega)
    omega

/-! ### Concrete sanity checks (RMMG = 870 €, pay 1500 €) -/

/-- 10 years, 1500 €: 14 × 10 × 1500/30 = 7000 €. -/
example : compCents 87000 14 150000 (10 * 365) = 700000 := by decide
/-- Pay 30 000 € > 20 × 870 €: base capped at 17 400 €; 30 years capped at 240 × 870 € = 208 800 €. -/
example : compCents 87000 14 3000000 (30 * 365) = 240 * 87000 := by decide
/-- Fixed-term, 2 years, 1000 €: 24 × 2 × 1000/30 = 1600 €. -/
example : compCents 87000 24 100000 (2 * 365) = 160000 := by decide

end Law.Trabalho.Compensacao
