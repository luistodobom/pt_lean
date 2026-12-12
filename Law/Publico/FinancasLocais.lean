import Law.Common

/-!
# Regime Financeiro das Autarquias Locais (Lei 73/2013, "Lei das Finanças Locais")

## (1) What is formalized (all from `Lei 73/2013` [corpo], text as in the DRE snapshot)
* **Art. 52** (vigor 2024-01-01): the total-debt limit "1,5 vezes a média da receita corrente
  líquida cobrada nos três exercícios anteriores" (n.º 1), the excess-reduction duty (10 % of the
  excess, n.º 3 a)) and the growth cap for compliant municipalities (20 % of the margin, n.º 3 b)).
* **The debt-ratio ladder** built on the same base (average net current revenue of the last three
  years): art. 56 n.º 1/2 (alerts at 1× and 1,5×), art. 51 n.º 3 (refinancing only below 2,25×),
  art. 58 n.º 1 a)/b) and n.º 3 (saneamento: above the limit, non-loan debt above 0,75×, and
  "entre 2,25 e 3 vezes"), art. 61 n.º 2 (rutura above 3×).
* **Art. 51** n.º 3–4 (refinancing conditions a)–c) and the n.º 4 exception), n.º 10–11
  (deferral vs. minimum annual amortization).
* **Art. 40** (vigor 2019-01-01): current-balance rule n.º 2, average amortization n.º 4, the
  5 % tolerance of n.º 3 (two readings).
* **Art. 18** (vigor 2020-04-01): derrama cap 1,5 % (n.º 1), payroll apportionment (n.º 2, 13),
  the 30/70 and 50/25/25 formula (n.º 7, 9), the first-year 50 % transition (n.º 8), the
  reduced rate for turnover ≤ 150 000 € (n.º 24).
* **Art. 26** (vigor 2019-01-01): variable IRS participation up to 5 %, default 5 % (n.º 3),
  taxpayer deduction of the difference (n.º 4).
* **Arts. 25, 27, 32, 33, 34, 35, 36, 38** (vigor 1900-01-01 / 2019-01-01): FEF = 19,5 % and
  FFF = 2,5 % of the average of IRS/IRC/IVA, FEF = 50 % FGM + 50 % FCM, the FGM criteria and the
  marginal population weights, the fiscal compensation CF and CDO of the FCM, the FSM indicator
  weights, the maximum/minimum variations, and the FFF criteria/variations.
* **Art. 19-A** (vigor 2020-04-01): phased retention (≥ 20 % trigger, ≤ 30 % per month).

Units: money in cents (`Int`), percentages as integers with an explicit scale stated per def.
Fractions in the statute (averages, shares) are kept exact by cross-multiplying.

## (2) FINDINGS
* **The 10 % duty alone never restores compliance** (`art52_minPath_never_complies`): with a
  constant limit, a municipality that reduces exactly the minimum 10 % of the excess every year
  stays over the limit forever (exact arithmetic). With reductions rounded up to the cent an excess
  of 1 000 000 € takes 159 years (`art52_minPath_cents_1M`).
* **The two regimes of art. 52 n.º 3 glue continuously and monotonically**
  (`art52_maxNext_mono_debt`, `art52_maxNext_continuous`): the maximal next-year debt is a
  nondecreasing function of current debt across the limit, so the a)/b) switch has no cliff; and
  b) keeps a compliant municipality compliant when the limit does not fall
  (`art52_3b_preserves_compliance`), with the margin shrinking by at most 20 %
  (`art52_3b_margin`). The 3 b) cap depends on the *start-of-year* limit: if revenue falls, full
  use of the cap can breach n.º 1 (`art52_3b_breach_if_limit_falls`).
* **Art. 58 n.º 3 is subsumed by n.º 1 a)** (`art58_3_implies_58_1a`) and **rutura (art. 61)
  overlaps n.º 1 a)** (`art61_implies_58_1a`): every municipality in the 2,25–3× band (or above
  3×) already exceeds the art. 52 limit, so n.º 1 a) already *obliges* a saneamento loan; the
  "or recovery" alternative of n.º 3 is pre-empted by the unconditional n.º 1 a) duty unless n.º 3
  is read as lex specialis (an interpretive point, not proved).
* **"Entre 2,25 e 3" must be inclusive** (`art58_ladder_inclusive_partition`,
  `art58_ladder_exclusive_gap`): read inclusively, the bands art. 51 n.º 3 (< 2,25×), art. 58
  n.º 3 and art. 61 (> 3×) partition all debt levels; read exclusively, a debt of exactly 2,25× or
  exactly 3× falls in none of them.
* **Boundary of the debt limit** (`art56_2_alert_while_compliant_iff`): a municipality at exactly
  1,5× complies with art. 52 n.º 1 yet triggers the Banco de Portugal alert of art. 56 n.º 2
  ("atinja ou ultrapasse"); this is the only compliant debt level that does.
* **Saneamento without any alert** (`art58_1b_without_alert`): art. 58 n.º 1 b) (non-loan debt
  > 0,75×) forces a saneamento loan for municipalities that comply with art. 52 and are below the
  first early-warning threshold of art. 56 n.º 1.
* **Art. 51 n.º 3 c) is redundant** (`art51_3_c_redundant`): given a) and the n.º 4 exception,
  condition c) (debt service decreases) adds nothing; the refinancing test is exactly
  a) ∧ b) ∧ "PV saving > debt-service increase".
* **Art. 51 n.º 11 read literally ("amortizações anuais", every year) excludes the deferral that
  n.º 10 permits** (`art51_11_literal_excludes_deferral`).
* **Art. 40 n.º 3: only the "absolute value" reading is coherent** (`art40_3_readingAbs_mono`,
  `art40_3_readingBelow_not_mono`): reading "valor negativo inferior a 5 %" as "a deficit smaller
  than 5 % of current revenue" is monotone; reading it as "a value below −5 %" would allow large
  deficits but forbid small ones.
* **Longer contracts ease art. 40 n.º 2** (`art40_longer_term_easier`): because the average
  amortization divides capital by contract years regardless of payment (n.º 4).
* **Derrama**: the total derrama of a multi-municipality company never exceeds 1,5 % of its
  taxable profit (`derrama_total_le_cap`) and the payroll apportionment is exact
  (`derrama_apportion_exact`); but there are two cliffs: the n.º 2 trigger at 50 000 € of
  matéria coletável switches a non-seat municipality from 0 to its payroll share
  (`derrama_n2_cliff`), and the n.º 24 reduced rate creates a cliff of (r − r_red)·LT at
  150 000 € of turnover (`derrama_n24_cliff`, an algebraic identity: the jump is proportional to
  taxable profit, not to the one-cent turnover change). The apportionment, formula and
  transition totals are definitional sanity checks rather than findings. The n.º 8 transition preserves the total
  (`derrama_transition_total`), as does the 30/70 formula (`derrama_formula_total`).
* **IRS participation**: municipal share + taxpayer deduction is always 5 % of the coleta
  (`irs26_split`), and municipal silence yields the maximum (`irs26_default_is_max`).
* **FGM, art. 32 n.º 2 weights are neither sub- nor super-additive**
  (`fgm_wpop_merge_large_gain`, `fgm_wpop_split_small_gain`): merging two municipalities of
  ≥ 80 000 inhabitants adds 17 500 weighted inhabitants; splitting 10 000 into 2 × 5 000 adds
  10 000. The weighted population per inhabitant is minimal exactly at 80 000 inhabitants
  (`fgm_wpop_per_capita_min_80000`); the weighting is strictly increasing (`fgm_wpop_strictMono`).
* **FGM, art. 32 n.º 1 c)/d) does not sum to the fund** (`fgm_mixed_total`,
  `fgm_mixed_overdistributes`): applying 20/10 to municipalities with > 70 % Natura area and
  25/5 to the rest, the allocations sum to 30 % + 5 %·(Natura share − area share of the d)-group);
  whenever the national Natura share is ≤ 70 % and some municipality qualifies for d), more than
  the 30 % pool is distributed — under the simplification that the altimetric-weighted area equals
  the raw territory used by the 70 % test (with large amplitude factors in the d)-group the
  inequality can fail).
* **FCM, art. 33 n.º 3: the formula contradicts the text** (`cf_formula_rank_reversal`,
  `cf_formula_cliff`, `cf_text_monotone`): the formula CFi = (1,25·CMN − CMMi)·Ni, applied below
  0,75·CMN, lifts every poor municipality to 1,25·CMN per capita — above every municipality between
  0,75 and 1,25·CMN that gets nothing — and jumps by 0,5·CMN·Ni at the threshold. The text's
  "diferença entre ambas" (0,75·CMN − CMMi) is continuous and order-preserving. The negative branch
  (n.º 4) is order-preserving and keeps contributors above 1,25·CMN (`cf_negative_order`).
* **FCM, art. 33 n.º 5: only one reading balances** (`cdo_readingA_balanced`,
  `cdo_readingB_unbalanced`): "FCM menos a CF a atribuir ... mais as compensações fiscais dos
  contribuintes líquidos" balances the FCM only if "CF a atribuir" means positive CFs only;
  subtracting the net CF and then adding contributors again overspends by their contribution.
* **Art. 35 n.º 1 a) classification has a gap** (`art35_literal_gap`): "superior a 1,25 ... em três
  anos consecutivos" vs "inferior a 1,25 ... durante aquele período" leaves municipalities that are
  above in some years and below in others in neither class (no floor). The complement reading
  partitions (`art35_complement_partition`).
* **Art. 35 floors are infeasible when the aggregate falls > 2,5 %** (`art35_floor_infeasible`):
  for any allocation meeting every municipality's minimum, the total is ≥ 97,5 % of last year's;
  same for freguesias at 95 % (`art38_floor_infeasible`).
* **Art. 19-A**: the cap is 30 % per month of "o valor total do imposto a transferir" `X`, so
  phasing a retention `T` needs at least `10T/(3X)` months (`art19A_months_bound`); at least 4
  months when `T > 0,9·X` (`art19A_min_months`), but one month suffices when `T ≤ 0,3·X`
  (`art19A_one_month`). Only if `X` is read as the retention total is the 4-month minimum general.
* Rounding: exact proportional shares rounded down to the cent never exceed the fund and leave
  less than one cent per beneficiary undistributed (`floorAlloc_le`, `floorAlloc_gap`).

## (3) Deliberately left out
* Art. 33 n.º 4's "três anos consecutivos" for the negative CF and the IDS index values
  (portaria); arts. 26-A/26-A n.º 3 (IVA criteria by portaria); art. 38 n.º 3 formula
  ("ver documento original"); art. 54 consolidation perimeter (qualitative); art. 52 n.º 5–6
  exclusions are modelled only as a subtraction; dates/deadlines of art. 18 n.º 4–6, 17.
* No statutory rounding rule exists for shares; we keep exact values except in the
  rounding lemmas.
-/

namespace Law.Publico.FinancasLocais

/-! ## Generic sums and proportional distribution -/

/-- Sum of an `Int` list. -/
def isum : List Int → Int
  | [] => 0
  | x :: xs => x + isum xs

/-- Sum of a `Nat` list. -/
def nsum : List Nat → Nat
  | [] => 0
  | x :: xs => x + nsum xs

theorem isum_map_mul (F : Int) (ws : List Int) : isum (ws.map (F * ·)) = F * isum ws := by
  induction ws with
  | nil => simp [isum]
  | cons w ws ih => simp only [List.map, isum, ih]; grind

/-- Exact proportional shares rounded down to the cent: `⌊F·wᵢ / W⌋`. -/
def floorAlloc (F W : Nat) (ws : List Nat) : List Nat := ws.map (fun w => F * w / W)

private theorem floorAlloc_decomp (F W : Nat) (ws : List Nat) :
    W * nsum (floorAlloc F W ws) + nsum (ws.map (fun w => F * w % W)) = F * nsum ws := by
  induction ws with
  | nil => simp [floorAlloc, nsum]
  | cons w ws ih =>
    simp only [floorAlloc, List.map, nsum] at ih ⊢
    have h := Nat.div_add_mod (F * w) W
    rw [Nat.mul_add, Nat.mul_add]; omega

private theorem mods_lt (F W : Nat) (hW : 0 < W) (ws : List Nat) :
    nsum (ws.map (fun w => F * w % W)) + ws.length ≤ W * ws.length := by
  induction ws with
  | nil => simp [nsum]
  | cons w ws ih =>
    simp only [List.map, nsum, List.length] at ih ⊢
    have := Nat.mod_lt (F * w) hW
    rw [Nat.mul_succ]; omega

/-- Rounded-down shares never exceed the fund. -/
theorem floorAlloc_le (F : Nat) (ws : List Nat) :
    nsum (floorAlloc F (nsum ws) ws) ≤ F := by
  rcases Nat.eq_zero_or_pos (nsum ws) with h | h
  · have : ∀ l : List Nat, nsum (l.map (fun w => F * w / 0)) = 0 := by
      intro l; induction l with
      | nil => rfl
      | cons _ _ ih => simp only [List.map, nsum, Nat.div_zero] at ih ⊢; omega
    simp only [floorAlloc, h, this]; omega
  · have d := floorAlloc_decomp F (nsum ws) ws
    have : nsum ws * nsum (floorAlloc F (nsum ws) ws) ≤ nsum ws * F := by
      rw [Nat.mul_comm (nsum ws) F]; omega
    exact Nat.le_of_mul_le_mul_left this h

/-- Rounded-down shares leave less than one cent per beneficiary undistributed. -/
theorem floorAlloc_gap (F : Nat) (ws : List Nat) (h : 0 < nsum ws) :
    F < nsum (floorAlloc F (nsum ws) ws) + ws.length := by
  have d := floorAlloc_decomp F (nsum ws) ws
  have m := mods_lt F (nsum ws) h ws
  have hl : 0 < ws.length := by cases ws <;> simp_all [nsum]
  have : nsum ws * F < nsum ws * (nsum (floorAlloc F (nsum ws) ws) + ws.length) := by
    rw [Nat.mul_add, Nat.mul_comm (nsum ws) F]; omega
  exact Nat.lt_of_mul_lt_mul_left this

/-! ## Art. 52 — limit of total debt -/

/-- Debt-limit compliance, literal: debt ≤ 1,5 × (r₁+r₂+r₃)/3, cross-multiplied (×30).
Source: Lei 73/2013 [corpo] art. 52 n.º 1 (vigor 2024-01-01) -/
def art52OK (debt r1 r2 r3 : Int) : Prop := 30 * debt ≤ 15 * (r1 + r2 + r3)

instance (d a b c : Int) : Decidable (art52OK d a b c) := by unfold art52OK; infer_instance

/-- "1,5 × the 3-year average" is exactly "half of the 3-year sum": no rounding issue arises. -/
theorem art52OK_iff (d r1 r2 r3 : Int) : art52OK d r1 r2 r3 ↔ 2 * d ≤ r1 + r2 + r3 := by
  unfold art52OK; omega

theorem art52OK_anti_debt {d d' r1 r2 r3 : Int} (h : d' ≤ d) :
    art52OK d r1 r2 r3 → art52OK d' r1 r2 r3 := by unfold art52OK; omega

theorem art52OK_mono_revenue {d r1 r2 r3 s1 s2 s3 : Int} (h1 : r1 ≤ s1) (h2 : r2 ≤ s2)
    (h3 : r3 ≤ s3) : art52OK d r1 r2 r3 → art52OK d s1 s2 s3 := by unfold art52OK; omega

/-- Counted debt after the n.º 5 exclusions (FEEI counterpart loans, reimbursable subsidies).
Source: Lei 73/2013 [corpo] art. 52 n.º 5 (vigor 2024-01-01) -/
def countedDebt (gross excluded : Int) : Int := gross - excluded

theorem art52_exclusion_helps {g e e' r1 r2 r3 : Int} (h : e ≤ e') :
    art52OK (countedDebt g e) r1 r2 r3 → art52OK (countedDebt g e') r1 r2 r3 := by
  unfold art52OK countedDebt; omega

/-- Maximal debt allowed at the end of the next exercise, times 10, given current debt `d` and
the start-of-year limit `L`: if over, reduce ≥ 10 % of the excess; if within, increase ≤ 20 % of
the margin. Source: Lei 73/2013 [corpo] art. 52 n.º 3 a), b) (vigor 2024-01-01) -/
def maxNext10 (d L : Int) : Int := if d ≤ L then 10 * d + 2 * (L - d) else 10 * d - (d - L)

theorem art52_maxNext_mono_debt {d d' L : Int} (h : d ≤ d') : maxNext10 d L ≤ maxNext10 d' L := by
  unfold maxNext10; split <;> split <;> omega

theorem art52_maxNext_mono_limit {d L L' : Int} (h : L ≤ L') : maxNext10 d L ≤ maxNext10 d L' := by
  unfold maxNext10; split <;> split <;> omega

/-- The a) and b) regimes meet at the limit: no cliff (both give `L`). -/
theorem art52_maxNext_continuous (L : Int) :
    maxNext10 L L = 10 * L ∧ maxNext10 (L + 1) L = 10 * L + 9 ∧ maxNext10 (L - 1) L = 10 * L - 8 := by
  unfold maxNext10; refine ⟨?_, ?_, ?_⟩ <;> split <;> omega

/-- Under b), a compliant municipality stays compliant whenever the limit does not fall. -/
theorem art52_3b_preserves_compliance {d d' L L' : Int} (hd : d ≤ L) (hL : L ≤ L')
    (h : 10 * d' ≤ maxNext10 d L) : d' ≤ L' := by
  unfold maxNext10 at h; split at h <;> omega

/-- Under b), the margin shrinks by at most 20 % per year (so it is never exhausted). -/
theorem art52_3b_margin {d d' L : Int} (hd : d ≤ L) (h : 10 * d' ≤ maxNext10 d L) :
    8 * (L - d) ≤ 10 * (L - d') := by
  unfold maxNext10 at h; split at h <;> omega

/-- Under a), the excess shrinks by at least 10 % per year. -/
theorem art52_3a_excess {d d' L : Int} (hd : L < d) (h : 10 * d' ≤ maxNext10 d L) :
    10 * (d' - L) ≤ 9 * (d - L) := by
  unfold maxNext10 at h; split at h <;> omega

/-- The b) cap is computed on the start-of-year margin: using it fully breaches the next limit
`L'` exactly when `10·L' < 8·d + 2·L`, i.e. when the limit falls by more than 80 % of the margin. -/
theorem art52_3b_breach_if_limit_falls (d L L' : Int) (hd : d ≤ L) :
    (10 * L' < maxNext10 d L) ↔ 10 * L' < 8 * d + 2 * L := by
  unfold maxNext10; split <;> omega

/-- Excess after `k` years of the *minimal* reduction (exactly 10 % a year), scaled by `10^k`:
`e_k · 10^k = 9^k · E`. -/
def minPathScaled (E : Nat) : Nat → Nat
  | 0 => E
  | k + 1 => 9 * minPathScaled E k

theorem minPathScaled_eq (E k : Nat) : minPathScaled E k = 9 ^ k * E := by
  induction k with
  | zero => simp [minPathScaled]
  | succ k ih => simp [minPathScaled, ih, Nat.pow_succ]; grind

/-- The scaled sequence really is the 10 %-reduction path: `10·(10^k e_k) − (10^k e_k) = 10^{k+1} e_{k+1}`. -/
theorem minPath_step (E k : Nat) : 10 * minPathScaled E k - minPathScaled E k = minPathScaled E (k + 1) := by
  simp only [minPathScaled]; omega

/-- The scaled path really follows `maxNext10`: with excess `e > 0`, the minimal next debt (×10)
is `L·10 + 9·e`, i.e. the excess is multiplied by 9/10. -/
theorem maxNext10_excess (L e : Int) (he : 0 < e) : maxNext10 (L + e) L = 10 * L + 9 * e := by
  unfold maxNext10; split <;> omega

/-- **Finding.** With a constant limit, reducing exactly the minimum required 10 % of the excess
every year never brings the municipality back under the limit. -/
theorem art52_minPath_never_complies (E : Nat) (hE : 0 < E) (k : Nat) : 0 < minPathScaled E k := by
  rw [minPathScaled_eq]; exact Nat.mul_pos (Nat.pow_pos (by decide : 0 < 9)) hE

/-- Minimal reduction in cents (10 % of the excess rounded *up* to the cent). -/
def minStepCents (e : Nat) : Nat := e - (e + 9) / 10

/-- Years needed to clear an excess at the minimal pace (with fuel). -/
def yearsToClear : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, e => if e = 0 then 0 else 1 + yearsToClear fuel (minStepCents e)

/-- An excess of 1 000 000 € takes 159 years to clear at the minimal pace. -/
theorem art52_minPath_cents_1M : yearsToClear 400 100000000 = 159 := by decide +kernel

/-! ## The debt-ratio ladder (arts. 51, 52, 56, 58, 61)
`S` = sum of net current revenue of the last three years; a debt `d` is "≥ m/100 × average"
iff `300·d ≥ m·S`. -/

/-- Source: Lei 73/2013 [corpo] art. 56 n.º 1 (vigor 2019-01-01) — "atinja ou ultrapasse a média" -/
def alert56_1 (d S : Int) : Prop := 300 * d ≥ 100 * S
/-- Source: Lei 73/2013 [corpo] art. 56 n.º 2 (vigor 2019-01-01) — "atinja ou ultrapasse 1,5 vezes" -/
def alert56_2 (d S : Int) : Prop := 300 * d ≥ 150 * S
/-- Source: Lei 73/2013 [corpo] art. 52 n.º 1 (vigor 2024-01-01) — "não pode ultrapassar" -/
def exceeds52 (d S : Int) : Prop := 300 * d > 150 * S
/-- Source: Lei 73/2013 [corpo] art. 51 n.º 3 (vigor 2024-01-01) — "inferior a 2,25 vezes" -/
def refin51_3 (d S : Int) : Prop := 300 * d < 225 * S
/-- Source: Lei 73/2013 [corpo] art. 58 n.º 3 (vigor 2019-01-01) — "entre 2,25 e 3", inclusive -/
def san58_3_incl (d S : Int) : Prop := 225 * S ≤ 300 * d ∧ 300 * d ≤ 300 * S
/-- Same, exclusive reading of "entre". -/
def san58_3_excl (d S : Int) : Prop := 225 * S < 300 * d ∧ 300 * d < 300 * S
/-- Source: Lei 73/2013 [corpo] art. 61 n.º 2 (vigor 2019-01-01) — "superior ... a 3 vezes" -/
def rutura61 (d S : Int) : Prop := 300 * d > 300 * S
/-- Source: Lei 73/2013 [corpo] art. 58 n.º 1 b) (vigor 2019-01-01) — non-loan debt > 0,75 × -/
def san58_1b (nonLoan S : Int) : Prop := 300 * nonLoan > 75 * S

theorem exceeds52_iff_not_art52OK (d r1 r2 r3 : Int) :
    exceeds52 d (r1 + r2 + r3) ↔ ¬ art52OK d r1 r2 r3 := by
  unfold exceeds52 art52OK; omega

theorem exceeds52_imp_alerts {d S : Int} (hS : 0 ≤ S) (h : exceeds52 d S) :
    alert56_1 d S ∧ alert56_2 d S := by unfold exceeds52 alert56_1 alert56_2 at *; omega

/-- **Finding.** The Banco de Portugal alert (56.2) fires for a compliant municipality exactly when
its debt is *exactly* 1,5 × the average. -/
theorem art56_2_alert_while_compliant_iff (d S : Int) :
    (alert56_2 d S ∧ ¬ exceeds52 d S) ↔ 2 * d = S := by
  unfold alert56_2 exceeds52; omega

/-- **Finding.** Art. 58 n.º 3 (2,25–3×) is subsumed by n.º 1 a): such a municipality exceeds the
art. 52 limit, so n.º 1 a) already obliges the saneamento loan. -/
theorem art58_3_implies_58_1a {d S : Int} (hS : 0 < S) (h : san58_3_incl d S) : exceeds52 d S := by
  unfold san58_3_incl exceeds52 at *; omega

/-- Rutura (art. 61) also falls under art. 58 n.º 1 a). -/
theorem art61_implies_58_1a {d S : Int} (hS : 0 ≤ S) (h : rutura61 d S) : exceeds52 d S := by
  unfold rutura61 exceeds52 at *; omega

/-- Inclusive reading: refinancing band, saneamento-or-recovery band and rutura partition all debt
levels (exactly one holds). -/
theorem art58_ladder_inclusive_partition (d S : Int) :
    (refin51_3 d S ∨ san58_3_incl d S ∨ rutura61 d S) ∧
    ¬ (refin51_3 d S ∧ san58_3_incl d S) ∧ ¬ (san58_3_incl d S ∧ rutura61 d S) ∧
    ¬ (refin51_3 d S ∧ rutura61 d S ∧ 0 ≤ S) := by
  unfold refin51_3 san58_3_incl rutura61; omega

/-- Exclusive reading: debts of exactly 2,25× and exactly 3× the average fall in no band. -/
theorem art58_ladder_exclusive_gap (k : Int) (hk : 0 < k) :
    (¬ refin51_3 (9 * k) (12 * k) ∧ ¬ san58_3_excl (9 * k) (12 * k) ∧ ¬ rutura61 (9 * k) (12 * k)) ∧
    (¬ refin51_3 (12 * k) (12 * k) ∧ ¬ san58_3_excl (12 * k) (12 * k) ∧ ¬ rutura61 (12 * k) (12 * k)) := by
  unfold refin51_3 san58_3_excl rutura61; omega

/-- **Finding.** Art. 58 n.º 1 b) obliges a saneamento loan for municipalities that comply with
art. 52 and are below the first early-warning threshold: for every revenue base `S = 12k`
(k > 1), a debt of `3k+1` consisting only of non-loan debt. -/
theorem art58_1b_without_alert (k : Int) (hk : 1 < k) :
    san58_1b (3 * k + 1) (12 * k) ∧ ¬ alert56_1 (3 * k + 1) (12 * k) ∧ ¬ exceeds52 (3 * k + 1) (12 * k) := by
  unfold san58_1b alert56_1 exceeds52; omega

/-! ## Art. 51 — medium/long-term loans -/

/-- Refinancing test: a) PV of new charges < PV of old; b) total debt does not increase;
c) debt service decreases, or (n.º 4) the PV reduction exceeds the debt-service variation.
Source: Lei 73/2013 [corpo] art. 51 n.º 3, n.º 4 (vigor 2024-01-01) -/
def refin51OK (pvOld pvNew debtOld debtNew dsOld dsNew : Int) : Prop :=
  pvNew < pvOld ∧ debtNew ≤ debtOld ∧ (dsNew < dsOld ∨ pvOld - pvNew > dsNew - dsOld)

/-- **Finding.** Condition c) is redundant given a) and the n.º 4 exception. -/
theorem art51_3_c_redundant (pvOld pvNew debtOld debtNew dsOld dsNew : Int) :
    refin51OK pvOld pvNew debtOld debtNew dsOld dsNew ↔
      (pvNew < pvOld ∧ debtNew ≤ debtOld ∧ pvOld - pvNew > dsNew - dsOld) := by
  unfold refin51OK; omega

/-- Maximum maturity in years. Source: Lei 73/2013 [corpo] art. 51 n.º 7 (vigor 2024-01-01) -/
inductive LoanPurpose | general | housing | bei
def maxTerm : LoanPurpose → Nat
  | .general => 20
  | .housing => 50
  | .bei => 30

/-- Saneamento loans: max 14 years. Source: Lei 73/2013 [corpo] art. 58 n.º 6 (vigor 2019-01-01) -/
def maxTermSaneamento : Nat := 14

theorem saneamento_within_general : ∀ p, maxTermSaneamento ≤ maxTerm p := by
  intro p; cases p <;> decide

/-- Art. 51 n.º 11 read literally: *every* annual amortization ≥ 80 % of capital/years
(n.º 4 of art. 40), cross-multiplied. Source: Lei 73/2013 [corpo] art. 51 n.º 11 (vigor 2024-01-01) -/
def art51_11_literal (C : Int) (sched : List Int) : Prop :=
  ∀ a ∈ sched, 80 * C ≤ 100 * (sched.length : Int) * a

/-- **Finding.** The literal reading excludes any year of deferred amortization (which n.º 10
allows for up to three years) for any loan with positive capital. -/
theorem art51_11_literal_excludes_deferral (C : Int) (hC : 0 < C) (rest : List Int) :
    ¬ art51_11_literal C (0 :: rest) := by
  intro h; have := h 0 (by simp); omega

/-! ## Art. 40 — budget equilibrium -/

/-- Source: Lei 73/2013 [corpo] art. 40 n.º 2 (vigor 2019-01-01) -/
def equil40 (receitaCorrente despesaCorrente amortMedia : Int) : Prop :=
  receitaCorrente ≥ despesaCorrente + amortMedia

/-- With a single loan of capital `C` over `N` years, average amortization `C/N` (n.º 4),
cross-multiplied. Source: Lei 73/2013 [corpo] art. 40 n.º 2, n.º 4 (vigor 2019-01-01) -/
def equil40Loan (rc dc C : Int) (N : Int) : Prop := N * rc ≥ N * dc + C

/-- **Finding.** A longer contract (same capital) can only ease the art. 40 n.º 2 test. -/
theorem art40_longer_term_easier {rc dc C N N' : Int} (hC : 0 ≤ C) (hN : 0 < N) (hNN : N ≤ N')
    (h : equil40Loan rc dc C N) : equil40Loan rc dc C N' := by
  unfold equil40Loan at *
  have hx : 0 ≤ rc - dc := by
    rcases Int.lt_or_le (rc - dc) 0 with hl | hl
    · have : N * (rc - dc) < 0 := Int.mul_neg_of_pos_of_neg hN hl
      rw [Int.mul_sub] at this; omega
    · exact hl
  have := Int.mul_le_mul_of_nonneg_right hNN hx
  rw [Int.mul_sub, Int.mul_sub] at this; omega

theorem equil40_mono {rc rc' dc dc' a a' : Int} (h1 : rc ≤ rc') (h2 : dc' ≤ dc) (h3 : a' ≤ a) :
    equil40 rc dc a → equil40 rc' dc' a' := by unfold equil40; omega

/-- n.º 3, reading "absolute": the current balance `s` (net of amortizations) may be negative if
the deficit is smaller than 5 % of current revenue `rc`.
Source: Lei 73/2013 [corpo] art. 40 n.º 3 (vigor 2019-01-01) -/
def tol40Abs (s rc : Int) : Prop := 0 ≤ s ∨ 100 * (-s) < 5 * rc
/-- n.º 3, reading "below": a negative value *below* −5 % of revenue. -/
def tol40Below (s rc : Int) : Prop := 0 ≤ s ∨ 100 * s < -5 * rc

theorem art40_3_readingAbs_mono {s s' rc : Int} (h : s ≤ s') : tol40Abs s rc → tol40Abs s' rc := by
  unfold tol40Abs; omega

/-- The "below" reading is incoherent: a larger deficit passes while a smaller one fails. -/
theorem art40_3_readingBelow_not_mono (rc : Int) (hrc : 21 ≤ rc) :
    tol40Below (-rc) rc ∧ ¬ tol40Below (-1) rc ∧ tol40Abs (-1) rc ∧ ¬ tol40Abs (-rc) rc := by
  unfold tol40Below tol40Abs; omega

/-! ## Art. 18 — derrama -/

/-- Rate cap 1,5 % (milli-percent). Source: Lei 73/2013 [corpo] art. 18 n.º 1 (vigor 2020-04-01) -/
def derramaCap : Int := 1500

/-- A municipality's apportioned derrama (units 10⁻⁵ cent × total payroll `M`):
rate × LT × payroll in the municipality. Source: Lei 73/2013 [corpo] art. 18 n.º 1, 2 (vigor 2020-04-01) -/
def derramaScaled (LT : Int) (munis : List (Int × Int)) : Int :=
  isum (munis.map (fun rm => rm.1 * (LT * rm.2)))

/-- Apportioned taxable profit sums back to LT (scaled by M = total payroll). -/
theorem derrama_apportion_exact (LT : Int) (payroll : List Int) :
    isum (payroll.map (LT * ·)) = LT * isum payroll := isum_map_mul LT payroll

/-- **Total derrama ≤ 1,5 % of LT** whatever the payroll split, if every rate respects the cap. -/
theorem derrama_total_le_cap (LT : Int) (hLT : 0 ≤ LT) (munis : List (Int × Int))
    (hr : ∀ m ∈ munis, m.1 ≤ derramaCap ∧ 0 ≤ m.2) :
    derramaScaled LT munis ≤ derramaCap * (LT * isum (munis.map Prod.snd)) := by
  induction munis with
  | nil => simp [derramaScaled, isum]
  | cons m ms ih =>
    simp only [derramaScaled, List.map, isum] at ih ⊢
    have h1 := hr m (by simp)
    have ih' := ih (fun x hx => hr x (by simp [hx]))
    have hp : 0 ≤ LT * m.2 := Int.mul_nonneg hLT h1.2
    have := Int.mul_le_mul_of_nonneg_right h1.1 hp
    rw [Int.mul_add, Int.mul_add]; omega

/-- Taxable profit attributed to a non-seat municipality `j` (scaled by total payroll `M`):
n.º 2 applies only with several municipalities and matéria coletável > 50 000 €; otherwise
everything goes to the seat (n.º 13). Source: Lei 73/2013 [corpo] art. 18 n.º 2, 13 (vigor 2020-04-01) -/
def nonSeatBase (multi : Bool) (MC LT mj : Int) : Int :=
  if multi ∧ MC > 5000000 then LT * mj else 0

/-- **Finding.** One cent of matéria coletável above 50 000 € switches a non-seat municipality from
nothing to its full payroll share of the whole taxable profit. -/
theorem derrama_n2_cliff (LT mj : Int) (hLT : 0 < LT) (hm : 0 < mj) :
    nonSeatBase true 5000000 LT mj = 0 ∧ nonSeatBase true 5000001 LT mj = LT * mj ∧ 0 < LT * mj := by
  simp [nonSeatBase]; exact Int.mul_pos hLT hm

/-- Rate applicable under the n.º 24 transitional reduced rate (turnover ≤ 150 000 €).
Source: Lei 73/2013 [corpo] art. 18 n.º 24 (vigor 2020-04-01) -/
def derramaRate24 (r rRed VN : Int) : Int := if VN ≤ 15000000 then rRed else r

/-- A cent of turnover above 150 000 € raises the derrama by `(r − r_red)·LT` (the criterion is
turnover, the base is profit). This is the algebraic identity only: it proves no bound on `LT`
(in practice LT is bounded by the company's income, so the jump is not literally unbounded). -/
theorem derrama_n24_cliff (r rRed LT : Int) :
    derramaRate24 r rRed 15000001 * LT - derramaRate24 r rRed 15000000 * LT = (r - rRed) * LT := by
  simp [derramaRate24]; grind

/-- Weights of the special apportionment formula (percent).
Source: Lei 73/2013 [corpo] art. 18 n.º 7 a), b) and n.º 9 b) (vigor 2020-04-01) -/
def formula7 : List Int := [30, 70]
def margem9b : List Int := [50, 25, 25]
theorem formula_weights_sum : isum formula7 = 100 ∧ isum margem9b = 100 := by decide

/-- Municipality share under the 30/70 formula, scaled by `100·A·B` (A = total payroll+services,
B = total gross margin). Source: Lei 73/2013 [corpo] art. 18 n.º 7 (vigor 2020-04-01) -/
def formulaShare (A B : Int) (ab : Int × Int) : Int := 30 * ab.1 * B + 70 * ab.2 * A

private theorem formula_sum_gen (A B : Int) (l : List (Int × Int)) :
    isum (l.map (formulaShare A B)) = 30 * isum (l.map Prod.fst) * B + 70 * isum (l.map Prod.snd) * A := by
  induction l with
  | nil => simp [isum]
  | cons x xs ih => simp only [List.map, isum, ih, formulaShare]; grind

/-- The 30/70 formula distributes exactly 100 % of the derrama. -/
theorem derrama_formula_total (l : List (Int × Int)) :
    isum (l.map (formulaShare (isum (l.map Prod.fst)) (isum (l.map Prod.snd)))) =
      100 * isum (l.map Prod.fst) * isum (l.map Prod.snd) := by
  rw [formula_sum_gen]; grind

/-- First-year transition: half of the old-rule share plus half of the formula share (×2).
Source: Lei 73/2013 [corpo] art. 18 n.º 8 (vigor 2020-04-01) -/
def transitionShare2 (oldNew : Int × Int) : Int := oldNew.1 + oldNew.2

theorem derrama_transition_total (l : List (Int × Int)) (T : Int)
    (hOld : isum (l.map Prod.fst) = T) (hNew : isum (l.map Prod.snd) = T) :
    isum (l.map transitionShare2) = 2 * T := by
  have : ∀ l : List (Int × Int), isum (l.map transitionShare2) = isum (l.map Prod.fst) + isum (l.map Prod.snd) := by
    intro l; induction l with
    | nil => simp [isum]
    | cons x xs ih => simp only [List.map, isum, ih, transitionShare2]; omega
  rw [this]; omega

/-! ## Art. 26 — variable participation in IRS -/

/-- Maximum participation (milli-percent). Source: Lei 73/2013 [corpo] art. 26 n.º 1 (vigor 2019-01-01) -/
def irsMax : Int := 5000

/-- Effective rate: deliberated rate, or 5 % in the absence of deliberation/communication.
Source: Lei 73/2013 [corpo] art. 26 n.º 2, 3 (vigor 2019-01-01) -/
def irsRate : Option Int → Int
  | none => irsMax
  | some p => p

/-- Municipal share and taxpayer deduction (units 10⁻⁵ cent).
Source: Lei 73/2013 [corpo] art. 26 n.º 1, 4 (vigor 2019-01-01) -/
def irsShare (o : Option Int) (coleta : Int) : Int := irsRate o * coleta
def irsDeduction (o : Option Int) (coleta : Int) : Int := (irsMax - irsRate o) * coleta

/-- Municipal share + taxpayer deduction is always 5 % of the coleta, whatever the deliberation. -/
theorem irs26_split (o : Option Int) (c : Int) : irsShare o c + irsDeduction o c = irsMax * c := by
  unfold irsShare irsDeduction; grind

def irsValid : Option Int → Prop
  | none => True
  | some p => 0 ≤ p ∧ p ≤ irsMax

/-- Silence gives the municipality the maximum participation; the deduction is nonnegative. -/
theorem irs26_default_is_max (o : Option Int) (h : irsValid o) (c : Int) (hc : 0 ≤ c) :
    irsShare o c ≤ irsShare none c ∧ 0 ≤ irsDeduction o c := by
  cases o with
  | none => simp [irsShare, irsDeduction, irsRate]
  | some p =>
    simp only [irsValid] at h
    simp only [irsShare, irsDeduction, irsRate]
    exact ⟨Int.mul_le_mul_of_nonneg_right h.2 hc, Int.mul_nonneg (by unfold irsMax at *; omega) hc⟩

/-! ## Arts. 25, 27, 36 — FEF and FFF -/

/-- FEF ×3 (19,5 % of the simple average of IRS, IRC, IVA), in milli-percent·cents.
Source: Lei 73/2013 [corpo] art. 25 n.º 1 a) (vigor 2019-01-01) -/
def fef3 (irs irc iva : Int) : Int := 19500 * (irs + irc + iva)
/-- FFF ×3 (2,5 % of the same average). Source: Lei 73/2013 [corpo] art. 36 (vigor 2019-01-01) -/
def fff3 (irs irc iva : Int) : Int := 2500 * (irs + irc + iva)
/-- FEF = 50 % FGM + 50 % FCM. Source: Lei 73/2013 [corpo] art. 27 n.º 1 (vigor 1900-01-01) -/
def fefSplit : List Int := [50, 50]

theorem fef_fff_ratio (a b c : Int) : 25 * fef3 a b c = 195 * fff3 a b c := by
  unfold fef3 fff3; grind

/-! ## Art. 32 — distribution of the FGM -/

/-- Criteria percentages, regime c) and regime d).
Source: Lei 73/2013 [corpo] art. 32 n.º 1 (vigor 2019-01-01) -/
def fgmC : List Int := [5, 65, 25, 5]
def fgmD : List Int := [5, 65, 20, 10]
theorem fgm_percent_sums : isum fgmC = 100 ∧ isum fgmD = 100 := by decide

/-- Portion of `p` inside the band `(a, b]`. -/
def band (p a b : Int) : Int := max 0 (min p b - a)

/-- Weighted population ×4 (marginal weights 3, 1, 0,25, 0,5, 0,75, 1).
Source: Lei 73/2013 [corpo] art. 32 n.º 2 (vigor 2019-01-01) -/
def wpop4 (p : Int) : Int :=
  12 * band p 0 5000 + 4 * band p 5000 10000 + 1 * band p 10000 20000 + 2 * band p 20000 40000 +
  3 * band p 40000 80000 + 4 * max 0 (p - 80000)

theorem fgm_wpop_values :
    wpop4 5000 = 60000 ∧ wpop4 10000 = 80000 ∧ wpop4 20000 = 90000 ∧ wpop4 40000 = 130000 ∧
    wpop4 80000 = 250000 := by decide

theorem fgm_wpop_strictMono {p q : Int} (hp : 0 ≤ p) (h : p < q) : wpop4 p < wpop4 q := by
  unfold wpop4 band; omega

theorem fgm_wpop_lipschitz (p : Int) (hp : 0 ≤ p) : wpop4 (p + 1) - wpop4 p ≤ 12 := by
  unfold wpop4 band; omega

/-- Above 80 000 inhabitants the weighted population is `p − 17 500`. -/
theorem fgm_wpop_large (p : Int) (hp : 80000 ≤ p) : wpop4 p = 4 * (p - 17500) := by
  unfold wpop4 band; omega

/-- **Finding.** Merging two municipalities of ≥ 80 000 inhabitants *gains* 17 500 weighted
inhabitants (not subadditive). -/
theorem fgm_wpop_merge_large_gain (a b : Int) (ha : 80000 ≤ a) (hb : 80000 ≤ b) :
    wpop4 (a + b) = wpop4 a + wpop4 b + 4 * 17500 := by
  rw [fgm_wpop_large a ha, fgm_wpop_large b hb, fgm_wpop_large (a + b) (by omega)]; omega

theorem fgm_wpop_small (p : Int) (h0 : 0 ≤ p) (h : p ≤ 5000) : wpop4 p = 12 * p := by
  unfold wpop4 band; omega
theorem fgm_wpop_second (p : Int) (h0 : 5000 ≤ p) (h : p ≤ 10000) : wpop4 p = 60000 + 4 * (p - 5000) := by
  unfold wpop4 band; omega

/-- **Finding.** Splitting small municipalities gains (not superadditive): for `a, b ≤ 5000`
with `a + b ≥ 5000`, `wpop(a) + wpop(b) − wpop(a+b) = 8·(a + b − 5000)` (×4), e.g. splitting
10 000 into 2 × 5 000 gains 10 000 weighted inhabitants. -/
theorem fgm_wpop_split_small_gain (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (ha5 : a ≤ 5000)
    (hb5 : b ≤ 5000) (hab : 5000 ≤ a + b) :
    wpop4 a + wpop4 b - wpop4 (a + b) = 8 * (a + b - 5000) := by
  rw [fgm_wpop_small a ha ha5, fgm_wpop_small b hb hb5, fgm_wpop_second (a + b) hab (by omega)]; omega

/-- **Finding.** Weighted population per inhabitant is minimal at exactly 80 000 inhabitants:
`wpop(p)/p ≥ wpop(80000)/80000` for all `p > 0`. -/
theorem fgm_wpop_per_capita_min_80000 (p : Int) (hp : 0 ≤ p) :
    80000 * wpop4 p ≥ p * wpop4 80000 := by
  have : wpop4 80000 = 250000 := by decide
  rw [this]; unfold wpop4 band; omega

/-- Area/Natura allocation of the 30 % pool under the per-municipality reading of n.º 1 c)/d),
for a municipality with area `a` and Natura+protected area `r`, scaled by `100·A·R`.
Modelling simplification: the same `a` is used both as the altimetric-amplitude-weighted area of
the c)/d) criteria and as the raw territory of the "mais de 70 %" test (amplitude factor 1).
`fgm_mixed_total` survives with weighted areas, but `fgm_mixed_overdistributes` relies on it.
Source: Lei 73/2013 [corpo] art. 32 n.º 1 c), d) (vigor 2019-01-01) -/
def isD (ar : Int × Int) : Bool := decide (10 * ar.2 > 7 * ar.1)
def fgmAreaShare (A R : Int) (ar : Int × Int) : Int :=
  if isD ar then 20 * ar.1 * R + 10 * ar.2 * A else 25 * ar.1 * R + 5 * ar.2 * A

def sumD (f : Int × Int → Int) : List (Int × Int) → Int
  | [] => 0
  | x :: xs => (if isD x then f x else 0) + sumD f xs

private theorem fgm_mixed_gen (A R : Int) (l : List (Int × Int)) :
    isum (l.map (fgmAreaShare A R)) =
      25 * isum (l.map Prod.fst) * R + 5 * isum (l.map Prod.snd) * A
        + 5 * (sumD Prod.snd l * A - sumD Prod.fst l * R) := by
  induction l with
  | nil => simp [isum, sumD]
  | cons x xs ih =>
    simp only [List.map, isum, sumD, fgmAreaShare, ih]
    split <;> grind

/-- **Finding.** Total area/Natura allocation = 30 % + 5 %·(Rd/R − Ad/A) of the FGM. -/
theorem fgm_mixed_total (l : List (Int × Int)) :
    let A := isum (l.map Prod.fst); let R := isum (l.map Prod.snd)
    isum (l.map (fgmAreaShare A R)) = 30 * A * R + 5 * (sumD Prod.snd l * A - sumD Prod.fst l * R) := by
  intro A R; rw [fgm_mixed_gen]; grind

private theorem sumD_bound (l : List (Int × Int)) (h : ∀ x ∈ l, 0 ≤ x.1 ∧ 0 ≤ x.2) :
    7 * sumD Prod.fst l ≤ 10 * sumD Prod.snd l ∧
      ((∃ x ∈ l, isD x = true) → 7 * sumD Prod.fst l < 10 * sumD Prod.snd l) := by
  induction l with
  | nil => simp [sumD]
  | cons x xs ih =>
    have ih' := ih (fun y hy => h y (by simp [hy]))
    simp only [sumD, List.mem_cons]
    by_cases hx : isD x = true
    · simp only [hx, if_true]
      have : 10 * x.2 > 7 * x.1 := by simpa [isD] using hx
      constructor
      · omega
      · intro _; omega
    · simp only [Bool.not_eq_true] at hx; simp only [hx]
      constructor
      · simp; omega
      · rintro ⟨y, hy | hy, hyd⟩
        · subst hy; simp [hx] at hyd
        · have := ih'.2 ⟨y, hy, hyd⟩; simp; omega

private theorem sumD_range (f : Int × Int → Int) (l : List (Int × Int)) (h : ∀ x ∈ l, 0 ≤ f x) :
    0 ≤ sumD f l ∧ sumD f l ≤ isum (l.map f) := by
  induction l with
  | nil => simp [sumD, isum]
  | cons x xs ih =>
    have ih' := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    simp only [sumD, List.map, isum]; split <;> omega

/-- **Finding.** If the national Natura share is ≤ 70 % and at least one municipality qualifies for
regime d), the per-municipality reading distributes *more* than the 30 % pool. -/
theorem fgm_mixed_overdistributes (l : List (Int × Int)) (h : ∀ x ∈ l, 0 ≤ x.1 ∧ 0 ≤ x.2)
    (hnat : 10 * isum (l.map Prod.snd) ≤ 7 * isum (l.map Prod.fst))
    (hd : ∃ x ∈ l, isD x = true) :
    isum (l.map (fgmAreaShare (isum (l.map Prod.fst)) (isum (l.map Prod.snd)))) >
      30 * isum (l.map Prod.fst) * isum (l.map Prod.snd) := by
  have ht := fgm_mixed_total l; simp only at ht; rw [ht]
  have hb := (sumD_bound l h).2 hd
  have hAd0 := (sumD_range Prod.fst l (fun x hx => (h x hx).1)).1
  have hRdR := (sumD_range Prod.snd l (fun x hx => (h x hx).2)).2
  generalize isum (l.map Prod.fst) = A at *
  generalize isum (l.map Prod.snd) = R at *
  generalize sumD Prod.fst l = Ad at *
  generalize sumD Prod.snd l = Rd at *
  -- sign facts: 0 ≤ Ad, Rd ≤ R, hence A > 0
  have hAd := hAd0; have hRd := hRdR
  have hA : 0 < A := by omega
  have h1 : 7 * Ad * A < 10 * Rd * A := Int.mul_lt_mul_of_pos_right hb hA
  have h2 : 10 * R * Ad ≤ 7 * A * Ad := Int.mul_le_mul_of_nonneg_right hnat hAd
  grind

/-! ## Art. 33 — fiscal compensation (CF) and CDO -/

/-- Positive CF per the *formula* of n.º 3, as a function of `x = 100·CMMi`, national `c = CMN`,
and `n = Nᵢ`; scaled by 100. Source: Lei 73/2013 [corpo] art. 33 n.º 3 (vigor 2019-01-01) -/
def cfFormula (c x n : Int) : Int := if x < 75 * c then (125 * c - x) * n else 0
/-- Positive CF per one reading of the *text* of n.º 3 ("diferença entre ambas" taken as
0,75·CMN − CMMi; "ambas" could also mean CMN and CMMi, a reading not formalized here). -/
def cfText (c x n : Int) : Int := if x < 75 * c then (75 * c - x) * n else 0

/-- Post-CF per-capita resources ×100 (`x + CF/n`), per reading. -/
def postFormula (c x : Int) : Int := if x < 75 * c then 125 * c else x
def postText (c x : Int) : Int := if x < 75 * c then 75 * c else x

theorem postFormula_spec (c x n : Int) (hn : 0 < n) : x * n + cfFormula c x n = postFormula c x * n := by
  unfold cfFormula postFormula; split <;> grind
theorem postText_spec (c x n : Int) : x * n + cfText c x n = postText c x * n := by
  unfold cfText postText; split <;> grind

/-- **Finding.** Under the formula, a poor municipality overtakes every municipality in
[0,75; 1,25)·CMN that receives no CF. -/
theorem cf_formula_rank_reversal (c xi xj : Int) (hi : xi < 75 * c) (hj1 : 75 * c ≤ xj)
    (hj2 : xj < 125 * c) : xi < xj ∧ postFormula c xi > postFormula c xj := by
  unfold postFormula; simp [hi, Int.not_lt.mpr hj1]; omega

/-- The text reading is order-preserving. -/
theorem cf_text_monotone (c x y : Int) (h : x ≤ y) : postText c x ≤ postText c y := by
  unfold postText; split <;> split <;> omega

/-- **Finding.** The formula jumps by `(50·CMN + 1)·Nᵢ` (×100) across the 0,75 threshold;
the text reading by only `Nᵢ` (one unit of `x`). -/
theorem cf_formula_cliff (c n : Int) :
    cfFormula c (75 * c - 1) n - cfFormula c (75 * c) n = (50 * c + 1) * n ∧
    cfText c (75 * c - 1) n - cfText c (75 * c) n = n := by
  unfold cfFormula cfText; simp; constructor <;> grind

/-- Negative CF (n.º 4), post-CF resources ×100: `x − 0,22·(x − 125c)`, i.e. ×100: `78x + 2750c`.
Source: Lei 73/2013 [corpo] art. 33 n.º 4 (vigor 2019-01-01) -/
def postNeg100 (c x : Int) : Int := 100 * x + 22 * (125 * c - x)

theorem cf_negative_order (c x y : Int) (hx : 125 * c < x) (hxy : x ≤ y) :
    postNeg100 c x ≤ postNeg100 c y ∧ postNeg100 c x > 100 * (125 * c) ∧ postNeg100 c x < 100 * x := by
  unfold postNeg100; omega

/-- Sum of positive and of (absolute) negative CFs. -/
def posSum : List Int → Int
  | [] => 0
  | x :: xs => max x 0 + posSum xs
def negAbs : List Int → Int
  | [] => 0
  | x :: xs => max (-x) 0 + negAbs xs

theorem isum_pos_neg (l : List Int) : isum l = posSum l - negAbs l := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [isum, posSum, negAbs, ih]; omega

/-- CDO pool, reading A: "CF a atribuir" = positive CFs only; then add back contributions.
Source: Lei 73/2013 [corpo] art. 33 n.º 5 (vigor 2019-01-01) -/
def cdoA (fcm : Int) (cfs : List Int) : Int := fcm - posSum cfs + negAbs cfs
/-- Reading B: subtract the *net* CF, then add contributions again. -/
def cdoB (fcm : Int) (cfs : List Int) : Int := fcm - isum cfs + negAbs cfs

theorem cdo_readingA_balanced (fcm : Int) (cfs : List Int) : isum cfs + cdoA fcm cfs = fcm := by
  unfold cdoA; rw [isum_pos_neg]; omega

theorem cdo_readingB_unbalanced (fcm : Int) (cfs : List Int) :
    isum cfs + cdoB fcm cfs = fcm + negAbs cfs := by
  unfold cdoB; omega

theorem negAbs_nonneg (l : List Int) : 0 ≤ negAbs l := by
  induction l with
  | nil => decide
  | cons x xs ih => simp only [negAbs]; omega

/-- Reading B overspends exactly when there is a net contributor. -/
theorem cdo_readingB_balanced_iff (fcm : Int) (cfs : List Int) :
    isum cfs + cdoB fcm cfs = fcm ↔ negAbs cfs = 0 := by
  rw [cdo_readingB_unbalanced]; omega

/-- CDO weight `Nᵢ·(IDS − IDSᵢ)` (n.º 6): negative for any municipality above the national IDS. -/
def cdoWeight (n ids idsI : Int) : Int := n * (ids - idsI)

theorem cdoWeight_neg_iff (n ids idsI : Int) (hn : 0 < n) : cdoWeight n ids idsI < 0 ↔ ids < idsI := by
  unfold cdoWeight
  constructor
  · intro h; rcases Int.lt_or_le ids idsI with h' | h'
    · exact h'
    · have := Int.mul_nonneg (Int.le_of_lt hn) (Int.sub_nonneg_of_le h'); omega
  · intro h; exact Int.mul_neg_of_pos_of_neg hn (by omega)

/-! ## Art. 34 — FSM indicator weights (×10, so 32,5 % = 325) -/

/-- Source: Lei 73/2013 [corpo] art. 34 n.º 1 a), b), c) (vigor 2019-01-01) -/
def fsmA : List Int := [40, 120, 190]
def fsmB : List Int := [105, 220]
def fsmC : List Int := [50, 125, 150]
def fsmGroups : List Int := [350, 325, 325]

theorem fsm_weights_consistent :
    isum fsmA = 350 ∧ isum fsmB = 325 ∧ isum fsmC = 325 ∧ isum fsmGroups = 1000 := by decide

/-! ## Art. 35 — maximum and minimum variations -/

/-- Capitation above 1,25× national average in each of three consecutive years
(`cᵢ` relative to national average `m`). Source: Lei 73/2013 [corpo] art. 35 n.º 1 a) (vigor 2019-01-01) -/
def rich35 (m c1 c2 c3 : Int) : Prop := 100 * c1 > 125 * m ∧ 100 * c2 > 125 * m ∧ 100 * c3 > 125 * m
/-- "Inferior a 1,25 vezes aquela média durante aquele período" — literal: in all three years. -/
def poor35Lit (m c1 c2 c3 : Int) : Prop := 100 * c1 < 125 * m ∧ 100 * c2 < 125 * m ∧ 100 * c3 < 125 * m

/-- **Finding.** The literal classes leave a gap: above in one year, below in another. -/
theorem art35_literal_gap (m : Int) (hm : 0 < m) :
    ¬ rich35 m (2 * m) 0 0 ∧ ¬ poor35Lit m (2 * m) 0 0 := by
  unfold rich35 poor35Lit; omega

/-- The literal classes are disjoint, so the complement reading ("poor" := not rich) extends the
literal "poor" class and yields a partition. -/
theorem art35_complement_partition (m c1 c2 c3 : Int) :
    poor35Lit m c1 c2 c3 → ¬ rich35 m c1 c2 c3 := by
  unfold rich35 poor35Lit; omega

/-- Minimum guaranteed (×10000 of previous year): 97,5 % for rich, 98,75 % otherwise; cap 105 %.
Source: Lei 73/2013 [corpo] art. 35 n.º 1 a), b) (vigor 2019-01-01) -/
def floor35x10 (rich : Bool) : Int := if rich then 9750 else 9875
def cap35x10 : Int := 10500

/-- Allocation meets every municipality's floor (list of `(rich, prev, new)`). -/
def meetsFloors : List (Bool × Int × Int) → Prop
  | [] => True
  | (r, p, n) :: xs => floor35x10 r * p ≤ 10000 * n ∧ meetsFloors xs

def prevTot : List (Bool × Int × Int) → Int
  | [] => 0
  | (_, p, _) :: xs => p + prevTot xs
def newTot : List (Bool × Int × Int) → Int
  | [] => 0
  | (_, _, n) :: xs => n + newTot xs

/-- **Finding.** Any allocation honouring the art. 35 n.º 1 a) floors totals ≥ 97,5 % of last
year's; so the floors are infeasible if the aggregate (FEF+FSM+IRS) falls by more than 2,5 %. -/
theorem art35_floor_infeasible (l : List (Bool × Int × Int)) (hp : ∀ x ∈ l, 0 ≤ x.2.1)
    (h : meetsFloors l) : 9750 * prevTot l ≤ 10000 * newTot l := by
  induction l with
  | nil => simp [prevTot, newTot]
  | cons x xs ih =>
    obtain ⟨r, p, n⟩ := x
    simp only [meetsFloors, prevTot, newTot] at h ⊢
    have hp0 : 0 ≤ p := hp (r, p, n) (by simp)
    have := ih (fun y hy => hp y (by simp [hy])) h.2
    have hf : 9750 * p ≤ floor35x10 r * p := by
      cases r <;> simp [floor35x10] <;> omega
    omega

/-- Caps (n.º 1 b)): totals ≤ 105 % of last year's; the rest is surplus distributed under n.º 3. -/
def meetsCaps : List (Bool × Int × Int) → Prop
  | [] => True
  | (_, p, n) :: xs => 10000 * n ≤ cap35x10 * p ∧ meetsCaps xs

theorem art35_cap_total (l : List (Bool × Int × Int)) (h : meetsCaps l) :
    10000 * newTot l ≤ 10500 * prevTot l := by
  induction l with
  | nil => simp [prevTot, newTot]
  | cons x xs ih =>
    obtain ⟨r, p, n⟩ := x
    simp only [meetsCaps, prevTot, newTot, cap35x10] at h ⊢
    have := ih h.2; omega

/-! ## Art. 38 — FFF distribution -/

/-- Source: Lei 73/2013 [corpo] art. 38 n.º 1 and n.º 8 (vigor 2019-01-01) -/
def fffCriteria : List Int := [20, 50, 30]
def fffSurplus : List Int := [70, 30]
theorem fff_percent_sums : isum fffCriteria = 100 ∧ isum fffSurplus = 100 := by decide

/-- Freguesia floors (×1000): 95 % (rich municipality) or 97,5 %.
Source: Lei 73/2013 [corpo] art. 38 n.º 5 a) (vigor 2019-01-01) -/
def floor38 (rich : Bool) : Int := if rich then 950 else 975

/-- Same infeasibility for freguesias: floors force totals ≥ 95 % of last year's. -/
theorem art38_floor_infeasible (l : List (Bool × Int × Int)) (hp : ∀ x ∈ l, 0 ≤ x.2.1)
    (h : ∀ x ∈ l, floor38 x.1 * x.2.1 ≤ 1000 * x.2.2) : 950 * prevTot l ≤ 1000 * newTot l := by
  induction l with
  | nil => simp [prevTot, newTot]
  | cons x xs ih =>
    obtain ⟨r, p, n⟩ := x
    simp only [prevTot, newTot]
    have hp0 : 0 ≤ p := hp (r, p, n) (by simp)
    have h0 := h (r, p, n) (by simp)
    have := ih (fun y hy => hp y (by simp [hy])) (fun y hy => h y (by simp [hy]))
    have hf : 950 * p ≤ floor38 r * p := by cases r <;> simp [floor38] <;> omega
    simp at h0; omega

/-! ## Art. 19-A — phased retention -/

/-- Trigger: retention ≥ 20 % of the 3-year average of transferred revenue of the same tax.
Source: Lei 73/2013 [corpo] art. 19-A n.º 1 (vigor 2020-04-01) -/
def phasing19A (ret t1 t2 t3 : Int) : Prop := 300 * ret ≥ 20 * (t1 + t2 + t3)

/-- Monthly cap: the retention in each month may not exceed 30 % of `X`, "o valor total do imposto a
transferir para o município" (the tax amount to be transferred — *not* the retention total).
Source: Lei 73/2013 [corpo] art. 19-A n.º 4 (vigor 2020-04-01) -/
def monthlyOK (X : Int) (months : List Int) : Prop := ∀ r ∈ months, 10 * r ≤ 3 * X

private theorem sum_le_len (T : Int) (l : List Int) (h : monthlyOK T l) :
    10 * isum l ≤ 3 * T * l.length := by
  induction l with
  | nil => simp [isum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have := ih (fun r hr => h r (by simp [hr]))
    simp only [isum, List.length]; push_cast; rw [Int.mul_add, Int.mul_add, Int.mul_one]; omega

/-- Phasing a retention `T` under the cap needs `10·T ≤ 3·X·(months)`. -/
theorem art19A_months_bound (X T : Int) (l : List Int) (h : monthlyOK X l) (hs : isum l = T) :
    10 * T ≤ 3 * X * l.length := by
  have := sum_le_len X l h; rw [hs] at this; exact this

/-- **Finding (conditional).** If the retention exceeds 90 % of the tax amount to be transferred
(`10·T > 9·X`), phasing takes at least 4 months. (If `X` is read as the retention total itself,
`X = T`, this holds for every positive retention.) -/
theorem art19A_min_months (X T : Int) (hX : 0 ≤ X) (hT : 9 * X < 10 * T) (l : List Int)
    (h : monthlyOK X l) (hs : isum l = T) : 4 ≤ l.length := by
  have := art19A_months_bound X T l h hs
  rcases Nat.lt_or_ge l.length 4 with hl | hl
  · have hl' : (l.length : Int) ≤ 3 := by omega
    have := Int.mul_le_mul_of_nonneg_left hl' (by omega : (0:Int) ≤ 3 * X)
    omega
  · exact hl

/-- But a retention of at most 30 % of the tax to transfer can be taken in a single month. -/
theorem art19A_one_month (X T : Int) (hT : 10 * T ≤ 3 * X) : monthlyOK X [T] ∧ isum [T] = T := by
  refine ⟨?_, by simp [isum]⟩
  intro r hr; simp at hr; subst hr; exact hT

end Law.Publico.FinancasLocais
