import Law.Common

/-!
# IMT — rates (CIMT art. 17), taxable value (art. 12 n.º 1), young-buyer exemption (art. 9)

All statutory text below is transcribed from `DL 287/2003` ctx `anexo2` (the CIMT) in the DRE
snapshot: art. 17 (vigor 2026-05-25), art. 12 (vigor 2023-01-01), art. 9 (vigor 2024-07-26).

## Units
Values are integer cents (`Cents`). Because the "Média" column of art. 17 n.º 1 is printed with
four decimals (0,5379 %), rates here are in **10⁻⁴ %** (`Rate4`, 1 % = `10000`; i.e. ten times the
milli-percent `Rate` of `Law.Common`, see `ofRate`). A tax amount `v * r` is therefore in units of
10⁻⁶ cent (= 10⁻⁸ €). The statute never says how to round, so all amounts are exact.
Signatures use `Int` (= `Cents`/`Rate4`) because `omega` does not normalize numerals typed
through the `Cents` abbreviation.

## (1) What is formalized
* `taxB` — art. 17 n.º 1 a) and c) tables combined with the n.º 3 split rule ("dividido em duas
  partes ... taxa média ... taxa marginal"), as `tableA`/`tableC`; `taxJ` — table b) (young
  buyers, art. 9 n.º 2-5); flat d) 5 %, e) 6,5 %; n.º 4 (10 %), n.º 7, n.º 10 (7,5 %), n.º 11 refund.
* `taxA` — the competing reading of n.º 3 at exact bracket limits ("o maior dos escalões que nela
  couber": a limit equal to the value *fits*).
* `exactProg` — the exact marginal (bracket-by-bracket) tax the "Média" column summarizes.
* `select` — the rate-selection function (n.º 1, 4, 7, 10); `youngEligible` — art. 9 n.º 2-3.
* `base` — art. 12 n.º 1 (max of contract value and VPT).
* `coupleR1` / `coupleR2` — two readings of art. 9 n.º 4 (couples).

## (2) FINDINGS
1. Every printed "Média" equals the exact average rounded to 4 decimals (`avg_rounding_a`,
   `avg_rounding_c`); in c) row 4 the garbled "4, 157 8" can only be 4,1578 (`c_row4_garbled`).
   The rounding is not directional: 1,7274 (a) and every average of c) are rounded **down**.
2. Because of that rounding, the statutory n.º 3 formula is **not monotone**: one more cent of
   price *lowers* the tax by 8,6352 cents at 198 347 € in a) (`a_drop_198347`) and by
   7,067 / 7,135 cents at 145 470 € / 330 539 € in c) (`c_drop_145470`, `c_drop_330539`); the same
   holds under the competing reading (`taxA_drop_198347`). Hence art. 12 n.º 1's max(contract, VPT)
   can *lower* the tax (`base_can_lower_tax`), while for the exact marginal schedule it cannot
   (`exact_base_ge`, from `exactProg_mono_a`). Within a bracket the gap to the exact schedule is a
   constant (`taxB_sub_exact_a`).
3. "Taxa única" cliffs (one cent more): a) +543,674021 € at 660 982 € (`cliff_a_6`),
   +17 262,79575 € at 1 150 853 € (`cliff_a_75`, same for b), c)); c) only +21,350058 € at 633 931 €
   (`cliff_c_6`); b) **+13 223,4806 €** at 660 982 € (`cliff_b_6`): the young-buyer benefit, a
   constant 12 679,806579 € on (330 539, 660 982] (`b_benefit_const`), vanishes entirely
   (`b_benefit_zero_above`).
4. Windows where the extra tax exceeds the extra price (for q in the window, tax(q) − tax(T) >
   q − T): a) (660 982; 661 560,37] (`window_a_6`), (1 150 853; 1 169 515,48] for a), b), c)
   (`window_a_75`), c) (633 931; 633 953,71] (`window_c_6`), b) (660 982; 675 049,53]
   (`window_b_6`). Each bound is sharp (proved on both sides).
5. Despite the 633 931 vs 660 982 inconsistency, a) ≤ c) for every value (`a_le_c`), with c)
   strictly dearer on (0, 660 982] and equal above (`a_lt_c'`, `a_eq_c_above`); b) ≤ a) everywhere (`b_le_a`); b) is zero exactly
   up to 330 539 € (`b_zero_iff`), consistent with art. 9 n.º 2; art. 9 n.º 1 is redundant with a)'s
   0 % first bracket (`art9_1_redundant`).
6. Rate selection: a natural person never pays 10 % (`natural_never_10`); 10 % iff a non-natural
   buyer meets n.º 4 a) or b) (`flat10_iff`); n.º 4 beats n.º 10 (`n4_prevails`); 7,5 % only hits
   housing (`flat75_only_housing`); every table is ≤ 7,5 % flat (`tables_le_75`), so the n.º 11
   refund is never negative (`refund_nonneg`) and 10 % is the ceiling (`tax_le_10`).
7. Art. 9 n.º 4 (couples): taxing each spouse's half on the table (R2) never exceeds splitting the
   whole-value tax (R1) (`coupleR2_le_R1`), and can differ by the full 39 664,68 € (`couple_gap`).
   R1 matches art. 17 n.º 6 b) ("taxa correspondente ao valor global"); R2 the letter of art. 9
   n.º 4 ("apuramento ... individualmente"). Both are coherent; the text does not decide.
8. Reading A of n.º 3 (limit "fits" when equal) needs the "Média" of row 5 at exactly 660 982 €,
   which is printed as "−": reading A is undefined at that one point (we fall back to reading B
   there). Reading B is the one the AT's "parcela a abater" tables implement; A and B differ only
   at the limits (`taxA_eq_taxB_off_limits`).

## (3) Left out
n.º 2, 5, 6, 8, 9, 12 of art. 17 (partial rights, promissory contracts, parts of buildings, the
CSC art. 486 control test, swaps, the refund deadline); art. 12 n.º 2-6 (special valuation rules);
the DL 540/76 art. 7 exemption carve-out in n.º 4 a); the DL 97/2026 rent limits in n.º 10 c);
rounding of the final amount.
-/

namespace Law.IMT

/-- Rate in 10⁻⁴ % (1 % = 10000). -/
abbrev Rate4 := Int

/-- Conversion from the milli-percent `Rate` of `Law.Common`. -/
def ofRate (r : Rate) : Int := 10 * r

/-! ## Bracket limits (cents) -/

/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), c) "Até 106 346" (vigor 2026-05-25) -/
def l1 : Int := 10634600
/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), c) "até 145 470" (vigor 2026-05-25) -/
def l2 : Int := 14547000
/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), c) "até 198 347" (vigor 2026-05-25) -/
def l3 : Int := 19834700
/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), b), c) "até 330 539" (vigor 2026-05-25) -/
def l4 : Int := 33053900
/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), b), c) "Superior a 1 150 853" (vigor 2026-05-25) -/
def t75 : Int := 115085300

/-- Table parameters that differ between a) and c). Marginal rates 2/5/7/8 % are shared. -/
structure Table where
  /-- rate of the 1st bracket (marginal = average) -/
  m1 : Int
  /-- printed "Média" at 145 470, 198 347, 330 539 -/
  a2 : Int
  a3 : Int
  a4 : Int
  /-- the 6 % "taxa única" starts above this value -/
  t6 : Int

/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 a) (vigor 2026-05-25):
Marginal 0/2/5/7/8; Média 0 / 0,5379 / 1,7274 / 3,8361 / −; 6 % (taxa única) above 660 982. -/
def tableA : Table := ⟨0, 5379, 17274, 38361, 66098200⟩

/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1 c) (vigor 2026-05-25):
Marginal 1/2/5/7/8; Média 1 / 1,268 9 / 2,263 6 / "4, 157 8" (read 4,1578) / -;
6 % (taxa única) above 633 931. -/
def tableC : Table := ⟨10000, 12689, 22636, 41578, 63393100⟩

/-- Reading B of n.º 3 (the AT "parcela a abater" reading): a value in bracket k (upper limit
inclusive, "até") is split at the upper limit of bracket k−1.
Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), c) and n.º 3 (vigor 2026-05-25) -/
def taxB (T : Table) (v : Int) : Int :=
  if v ≤ l1 then T.m1 * v
  else if v ≤ l2 then T.m1 * l1 + 20000 * (v - l1)
  else if v ≤ l3 then T.a2 * l2 + 50000 * (v - l2)
  else if v ≤ l4 then T.a3 * l3 + 70000 * (v - l3)
  else if v ≤ T.t6 then T.a4 * l4 + 80000 * (v - l4)
  else if v ≤ t75 then 60000 * v
  else 75000 * v

/-- Reading A of n.º 3: "o limite do maior dos escalões que nela couber" — when the value equals a
bracket limit, that limit fits, so the whole value takes the printed average. At v = t6 reading A
would need the row-5 "Média", printed "−"; we fall back to `taxB` there (FINDING 8).
Source: DL 287/2003 [anexo2] art. 17 n.º 3 (vigor 2026-05-25) -/
def taxA (T : Table) (v : Int) : Int :=
  if v = l2 then T.a2 * l2
  else if v = l3 then T.a3 * l3
  else if v = l4 then T.a4 * l4
  else taxB T v

/-- The exact marginal schedule the "Média" column summarizes (no rounding), with the same flat
tails. Source: DL 287/2003 [anexo2] art. 17 n.º 1 a), c) "Marginal" column (vigor 2026-05-25) -/
def exactProg (T : Table) (v : Int) : Int :=
  if v ≤ l1 then T.m1 * v
  else if v ≤ l2 then T.m1 * l1 + 20000 * (v - l1)
  else if v ≤ l3 then T.m1 * l1 + 20000 * (l2 - l1) + 50000 * (v - l2)
  else if v ≤ l4 then T.m1 * l1 + 20000 * (l2 - l1) + 50000 * (l3 - l2) + 70000 * (v - l3)
  else if v ≤ T.t6 then
    T.m1 * l1 + 20000 * (l2 - l1) + 50000 * (l3 - l2) + 70000 * (l4 - l3) + 80000 * (v - l4)
  else if v ≤ t75 then 60000 * v
  else 75000 * v

/-- Table b) (young first-time buyers, art. 9 n.º 2-5): Marginal 0 / 8 / 6 (única) / 7,5 (única);
Média 0 up to 330 539. Below 330 539 the art. 9 n.º 2 exemption applies (b) itself only covers
values exceeding the 1.º escalão), giving 0 either way.
Source: DL 287/2003 [anexo2] art. 17 n.º 1 b) and n.º 3 (vigor 2026-05-25);
DL 287/2003 [anexo2] art. 9 n.º 2 (vigor 2024-07-26) -/
def taxJ (v : Int) : Int :=
  if v ≤ l4 then 0
  else if v ≤ 66098200 then 80000 * (v - l4)
  else if v ≤ t75 then 60000 * v
  else 75000 * v

/-! ## Finding 1: the "Média" column is the 4-decimal rounding of the exact average -/

/-- `a` is a correct 4-decimal rounding of the exact average `E / L`: |a − E/L| ≤ ½. -/
def roundsTo (a : Int) (L E : Int) : Prop := (2 * (a * L - E)).natAbs ≤ L.natAbs

instance (a : Int) (L E : Int) : Decidable (roundsTo a L E) := by unfold roundsTo; infer_instance

theorem avg_rounding_a :
    roundsTo tableA.a2 l2 (exactProg tableA l2) ∧ roundsTo tableA.a3 l3 (exactProg tableA l3) ∧
    roundsTo tableA.a4 l4 (exactProg tableA l4) := by decide +kernel

theorem avg_rounding_c :
    roundsTo tableC.a2 l2 (exactProg tableC l2) ∧ roundsTo tableC.a3 l3 (exactProg tableC l3) ∧
    roundsTo tableC.a4 l4 (exactProg tableC l4) := by decide +kernel

/-- 1,7274 is rounded *down* (exact 1,72744…): the printed average undercharges at 198 347. -/
theorem a3_rounded_down : tableA.a3 * l3 < exactProg tableA l3 := by decide +kernel

/-- c) row 4 "4, 157 8": among all 4-decimal rates, 4,1578 is the only correct rounding, so the
garbled cell is unambiguous (and e.g. "4" % or "157,8" % are not). -/
theorem c_row4_garbled (a : Int) : roundsTo a l4 (exactProg tableC l4) ↔ a = 41578 := by
  simp only [roundsTo, exactProg, tableC, l1, l2, l3, l4]
  omega

/-- Within each bracket, statutory (reading B) minus exact is a constant: the rounding error of the
previous bracket's printed average times its limit. -/
theorem taxB_sub_exact_a (v : Int) :
    (v ≤ l2 → taxB tableA v = exactProg tableA v) ∧
    (l2 < v → v ≤ l3 → taxB tableA v - exactProg tableA v = 313000) ∧
    (l3 < v → v ≤ l4 → taxB tableA v - exactProg tableA v = -8392200) ∧
    (l4 < v → v ≤ tableA.t6 → taxB tableA v - exactProg tableA v = 3657900) ∧
    (tableA.t6 < v → taxB tableA v = exactProg tableA v) := by
  simp only [taxB, exactProg, tableA, l1, l2, l3, l4, t75]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> (repeat' split) <;> omega

/-! ## Finding 2: non-monotonicity from the printed averages -/

theorem a_drop_198347 : taxB tableA (l3 + 1) - taxB tableA l3 = -8635200 := by decide +kernel
theorem c_drop_145470 : taxB tableC (l2 + 1) - taxB tableC l2 = -7067000 := by decide +kernel
theorem c_drop_330539 : taxB tableC (l4 + 1) - taxB tableC l4 = -7135000 := by decide +kernel

/-- Under reading A the drop moves to the step *into* the limit, but survives. -/
theorem taxA_drop_198347 : taxA tableA l3 < taxA tableA (l3 - 1) := by decide +kernel

/-- Readings A and B coincide except at the three inner limits. -/
theorem taxA_eq_taxB_off_limits (T : Table) (v : Int) (h2 : v ≠ l2) (h3 : v ≠ l3)
    (h4 : v ≠ l4) : taxA T v = taxB T v := by
  simp [taxA, h2, h3, h4]

/-- Reading A is affine on [l3, l4) — the bracket's lower limit already carries the right-hand
formula — whereas reading B is affine on (l3, l4] and jumps at l3 (`a_drop_198347`). -/
theorem taxA_affine_closed (v : Int) (h1 : l3 ≤ v) (h2 : v < l4) :
    taxA tableA v = taxA tableA l3 + 70000 * (v - l3) := by
  have e : taxA tableA l3 = 17274 * 19834700 := by decide +kernel
  rw [e]
  simp only [taxA, taxB, tableA, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

/-- Reading B is monotone inside every bracket of a). -/
theorem taxB_a_mono_within (v w : Int) (h : v ≤ w) (h0 : 0 ≤ v)
    (hs : (w ≤ l1) ∨ (l1 < v ∧ w ≤ l2) ∨ (l2 < v ∧ w ≤ l3) ∨ (l3 < v ∧ w ≤ l4) ∨
      (l4 < v ∧ w ≤ tableA.t6) ∨ (tableA.t6 < v ∧ w ≤ t75) ∨ t75 < v) :
    taxB tableA v ≤ taxB tableA w := by
  simp only [taxB, tableA, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

/-- The exact marginal schedule (with its flat tails) is monotone. -/
theorem exactProg_mono_a (v w : Int) (h : v ≤ w) (h0 : 0 ≤ v) :
    exactProg tableA v ≤ exactProg tableA w := by
  simp only [exactProg, tableA, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

theorem exactProg_mono_c (v w : Int) (h : v ≤ w) (h0 : 0 ≤ v) :
    exactProg tableC v ≤ exactProg tableC w := by
  simp only [exactProg, tableC, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

/-! ## Art. 12 n.º 1 -/

/-- Source: DL 287/2003 [anexo2] art. 12 n.º 1 (vigor 2023-01-01): "sobre o valor constante do acto
ou do contrato ou sobre o valor patrimonial tributário dos imóveis, consoante o que for maior". -/
def base (contract vpt : Int) : Int := max contract vpt

/-- A VPT one cent above the contract value *lowers* the statutory tax (a), reading B). -/
theorem base_can_lower_tax :
    ∃ c vpt : Int, c < vpt ∧ taxB tableA (base c vpt) < taxB tableA c :=
  ⟨l3, l3 + 1, by decide +kernel, by decide⟩

/-- For the exact schedule, art. 12 n.º 1 can only raise the tax. -/
theorem exact_base_ge (c vpt : Int) (h : 0 ≤ c) :
    exactProg tableA c ≤ exactProg tableA (base c vpt) :=
  exactProg_mono_a _ _ (Int.le_max_left _ _) h

/-! ## Finding 3: the "taxa única" cliffs (exact, units 10⁻⁸ €) -/

theorem cliff_a_6 : taxB tableA (tableA.t6 + 1) - taxB tableA tableA.t6 = 54367402100 := by decide +kernel
theorem cliff_a_75 : taxB tableA (t75 + 1) - taxB tableA t75 = 1726279575000 := by decide +kernel
theorem cliff_c_6 : taxB tableC (tableC.t6 + 1) - taxB tableC tableC.t6 = 2135005800 := by decide +kernel
theorem cliff_c_75 : taxB tableC (t75 + 1) - taxB tableC t75 = 1726279575000 := by decide +kernel
theorem cliff_b_6 : taxJ (66098200 + 1) - taxJ 66098200 = 1322348060000 := by decide +kernel
theorem cliff_b_75 : taxJ (t75 + 1) - taxJ t75 = 1726279575000 := by decide +kernel

/-- The young-buyer advantage over a) is a constant 12 679,806579 € on (330 539, 660 982] … -/
theorem b_benefit_const (v : Int) (h1 : l4 < v) (h2 : v ≤ 66098200) :
    taxB tableA v - taxJ v = 1267980657900 := by
  simp only [taxB, taxJ, tableA, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

/-- … and is exactly zero one cent later. -/
theorem b_benefit_zero_above (v : Int) (h : 66098200 < v) : taxB tableA v = taxJ v := by
  simp only [taxB, taxJ, tableA, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

/-! ## Finding 4: windows where the extra tax exceeds the extra price
`tax q − tax T > 10⁶ · (q − T)` (tax in 10⁻⁶ cent, price in cents). -/

theorem window_a_6 (q : Int) :
    (tableA.t6 < q ∧ q ≤ 66156037) ↔
      (tableA.t6 < q ∧ q ≤ t75 ∧
        taxB tableA q - taxB tableA tableA.t6 > 1000000 * (q - tableA.t6)) := by
  simp only [taxB, tableA, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

theorem window_a_75 (q : Int) :
    (t75 < q ∧ q ≤ 116951548) ↔
      (t75 < q ∧ taxB tableA q - taxB tableA t75 > 1000000 * (q - t75)) := by
  simp only [taxB, tableA, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

theorem window_c_6 (q : Int) :
    (tableC.t6 < q ∧ q ≤ 63395371) ↔
      (tableC.t6 < q ∧ q ≤ t75 ∧
        taxB tableC q - taxB tableC tableC.t6 > 1000000 * (q - tableC.t6)) := by
  simp only [taxB, tableC, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

theorem window_b_6 (q : Int) :
    (66098200 < q ∧ q ≤ 67504953) ↔
      (66098200 < q ∧ q ≤ t75 ∧ taxJ q - taxJ 66098200 > 1000000 * (q - 66098200)) := by
  simp only [taxJ, l4, t75]
  (repeat' split) <;> omega

/-! ## Finding 5: ordering of the tables -/

theorem a_le_c (v : Int) (h0 : 0 ≤ v) : taxB tableA v ≤ taxB tableC v := by
  simp only [taxB, tableA, tableC, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

/-- In fact c) is strictly dearer on (0, 660 982]; the tables coincide above 660 982. -/
theorem a_lt_c' (v : Int) (h0 : 0 < v) (h : v ≤ tableA.t6) : taxB tableA v < taxB tableC v := by
  simp only [taxB, tableA, tableC, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

theorem a_eq_c_above (v : Int) (h : tableA.t6 < v) : taxB tableA v = taxB tableC v := by
  simp only [taxB, tableA, tableC, l1, l2, l3, l4, t75] at *
  (repeat' split) <;> omega

theorem b_le_a (v : Int) (h0 : 0 ≤ v) : taxJ v ≤ taxB tableA v := by
  simp only [taxB, taxJ, tableA, l1, l2, l3, l4, t75]
  (repeat' split) <;> omega

theorem b_zero_iff (v : Int) (h0 : 0 ≤ v) : taxJ v = 0 ↔ v ≤ l4 := by
  simp only [taxJ, l4, t75]
  (repeat' split) <;> omega

/-- b) is monotone (it has no printed averages to round), unlike a) and c). -/
theorem taxJ_mono (v w : Int) (h : v ≤ w) : taxJ v ≤ taxJ w := by
  simp only [taxJ, l4, t75]
  (repeat' split) <;> omega

/-- Art. 9 n.º 1 exempts HPP acquisitions up to the a) 1.º escalão, where a) already charges 0 %.
Source: DL 287/2003 [anexo2] art. 9 n.º 1 (vigor 2024-07-26) -/
theorem art9_1_redundant (v : Int) (h : v ≤ l1) : taxB tableA v = 0 := by
  simp [taxB, tableA, h]

/-! ## Art. 9 n.º 2-3: young-buyer eligibility -/

/-- Source: DL 287/2003 [anexo2] art. 9 n.º 2 and n.º 3 (vigor 2024-07-26): first acquisition of
HPP, age ≤ 35 at the transfer, not a dependant (CIRS art. 13) that year, and no ownership (or
partial right) of an urban dwelling at the transfer or in the three previous years. -/
def youngEligible (firstAcq : Bool) (age : Nat) (dependent ownedLast3y : Bool) : Bool :=
  firstAcq && decide (age ≤ 35) && !dependent && !ownedLast3y

theorem young_age_bound (f : Bool) (a : Nat) (d o : Bool) (h : youngEligible f a d o = true) :
    a ≤ 35 := by
  simp [youngEligible] at h; omega

/-! ## Rate selection (n.º 1, 4, 7, 10, 11) -/

inductive Kind
  /-- urban, exclusively habitação própria e permanente (a)/b)) -/
  | hpp
  /-- urban, exclusively housing, not HPP (c)) -/
  | housing
  /-- rústico (d)) -/
  | rustic
  /-- other urban / other onerous acquisitions (e)) -/
  | other
  deriving DecidableEq, Repr

structure Buyer where
  natural : Bool
  /-- n.º 4 a): fiscal domicile in a listed favourable regime -/
  havenDomicile : Bool
  /-- n.º 4 b): controlled by such an entity -/
  havenControlled : Bool
  resident : Bool
  /-- n.º 10 a) / b) / c) exceptions -/
  exA : Bool
  exB : Bool
  exC : Bool
  /-- art. 9 n.º 2-3 met -/
  young : Bool
  deriving DecidableEq, Repr

inductive Regime
  | tableA | tableB | tableC
  | flat (r : Int)
  deriving DecidableEq, Repr

/-- Source: DL 287/2003 [anexo2] art. 17 n.º 1, n.º 4, n.º 7, n.º 10 (vigor 2026-05-25).
n.º 4 ("A taxa é sempre de 10 %") unless n.º 7 ("não se aplica quando o adquirente seja pessoa
singular"); then n.º 10 ("Sem prejuízo do disposto no n.º 4, a taxa é sempre de 7,5 %" for housing
bought by a non-resident, save a)–c)); otherwise n.º 1 a)–e). -/
def select (k : Kind) (b : Buyer) : Regime :=
  if !b.natural && (b.havenDomicile || b.havenControlled) then .flat 100000
  else if (k = .hpp || k = .housing) && !b.resident && !(b.exA || b.exB || b.exC) then
    .flat 75000
  else match k with
    | .hpp => if b.young then .tableB else .tableA
    | .housing => .tableC
    | .rustic => .flat 50000
    | .other => .flat 65000

/-- Tax (10⁻⁶ cent) under a regime. -/
def taxOf : Regime → Cents → Int
  | .tableA, v => taxB tableA v
  | .tableB, v => taxJ v
  | .tableC, v => taxB tableC v
  | .flat r, v => r * v

theorem natural_never_10 (k : Kind) (b : Buyer) (h : b.natural = true) :
    select k b ≠ .flat 100000 := by
  cases k <;> simp [select, h] <;> (repeat' split) <;> simp_all

theorem flat10_iff (k : Kind) (b : Buyer) :
    select k b = .flat 100000 ↔ (b.natural = false ∧ (b.havenDomicile || b.havenControlled) = true) := by
  obtain ⟨n, hd, hc, r, ea, eb, ec, y⟩ := b
  cases k <;> cases n <;> cases hd <;> cases hc <;> cases r <;> cases ea <;> cases eb <;>
    cases ec <;> cases y <;> decide

/-- n.º 4 prevails over n.º 10: a non-natural haven buyer of housing pays 10 %, not 7,5 %,
whatever its residence or the n.º 10 exceptions. -/
theorem n4_prevails (k : Kind) (b : Buyer) (hn : b.natural = false) (hh : b.havenDomicile = true) :
    select k b = .flat 100000 := by simp [select, hn, hh]

theorem flat75_only_housing (k : Kind) (b : Buyer) (h : select k b = .flat 75000) :
    (k = .hpp ∨ k = .housing) ∧ b.resident = false := by
  cases k <;> simp [select] at h <;> (repeat' split at h) <;> simp_all

/-- Every n.º 1 table is bounded by the 7,5 % flat rate. -/
theorem tables_le_75 (v : Int) (h0 : 0 ≤ v) :
    taxB tableA v ≤ 75000 * v ∧ taxB tableC v ≤ 75000 * v ∧ taxJ v ≤ 75000 * v := by
  simp only [taxB, taxJ, tableA, tableC, l1, l2, l3, l4, t75]
  refine ⟨?_, ?_, ?_⟩ <;> (repeat' split) <;> omega

theorem tables_nonneg (v : Int) (h0 : 0 ≤ v) :
    0 ≤ taxB tableA v ∧ 0 ≤ taxB tableC v ∧ 0 ≤ taxJ v := by
  simp only [taxB, taxJ, tableA, tableC, l1, l2, l3, l4, t75]
  refine ⟨?_, ?_, ?_⟩ <;> (repeat' split) <;> omega

/-- 10 % is the ceiling of every regime. -/
theorem tax_le_10 (k : Kind) (b : Buyer) (v : Int) (h0 : 0 ≤ v) :
    taxOf (select k b) v ≤ 100000 * v := by
  have := tables_le_75 v h0
  unfold select
  (repeat' split) <;> simp [taxOf] <;> omega

/-- At assessment only n.º 10 a) is known; b) (becoming resident within 2 years) and c) (renting
within 6 months, 36 months in 5 years) are future events, handled by the n.º 11 refund. -/
def atAssessment (b : Buyer) : Buyer := { b with exB := false, exC := false }

/-- Source: DL 287/2003 [anexo2] art. 17 n.º 11 (vigor 2026-05-25): "anula ... a diferença entre o
imposto pago e o montante que resultaria da aplicação das taxas previstas no n.º 1". -/
def refund (k : Kind) (b : Buyer) (v : Int) : Int :=
  taxOf (select k (atAssessment b)) v - taxOf (select k b) v

theorem refund_nonneg (k : Kind) (b : Buyer) (v : Int) (h0 : 0 ≤ v) : 0 ≤ refund k b v := by
  have := tables_le_75 v h0
  have := tables_nonneg v h0
  unfold refund select atAssessment
  cases k <;> simp <;> (repeat' split) <;> simp_all [taxOf] <;> omega

/-! ## Art. 9 n.º 4: couples — two readings -/

/-- R1: the tax is computed on the whole value and borne in equal halves (total shown).
Source: DL 287/2003 [anexo2] art. 9 n.º 4 (vigor 2024-07-26); art. 17 n.º 6 b) (vigor 2026-05-25) -/
def coupleR1 (v : Int) : Int := taxJ v

/-- R2: each spouse is assessed "individualmente ... em partes iguais" on half the value
(total for a property of value `2 * h`).
Source: DL 287/2003 [anexo2] art. 9 n.º 4 (vigor 2024-07-26) -/
def coupleR2 (h : Int) : Int := 2 * taxJ h

theorem coupleR2_le_R1 (h : Int) (h0 : 0 ≤ h) : coupleR2 h ≤ coupleR1 (2 * h) := by
  simp only [coupleR1, coupleR2, taxJ, l4, t75]
  (repeat' split) <;> omega

/-- At 661 078 € (each half exactly 330 539 €) R2 gives 0 and R1 gives 39 664,68 €. -/
theorem couple_gap : coupleR2 l4 = 0 ∧ coupleR1 (2 * l4) = 3966468000000 := by decide +kernel

end Law.IMT
