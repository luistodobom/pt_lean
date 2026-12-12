import Law.Common

/-!
# IRS general rates (CIRS arts. 68, 68-A, 69) and special rates (art. 72)

Art. 72 is in namespace `Law.IRS.Art72` further down, with its own module docstring.

## (1) What is formalized
* A generic theory of progressive (marginal-rate) schedules: `Schedule`, `taxFrom`, written as a
  telescoping sum of hinge functions `max 0 (x - t)`. For any schedule whose rates are
  nondecreasing and nonnegative we prove: the bracket form agrees with the statute's clamp form
  (`taxFrom_cons_clamp`), monotonicity (`Schedule.tax_mono`), the Lipschitz bound by the top rate
  (`Schedule.tax_lipschitz`), midpoint convexity (`Schedule.tax_midConvex`) and its corollary,
  the *quociente familiar* never costs more than separate assessment (`Schedule.joint_le_separate`).
* `art68` — the art. 68 n.º 1 table, column A (marginal rates).
  Source: Lei 82-E/2014 [anexo] art. 68 n.º 1 (vigor 2026-11-05)
* `art68Rows`, `avgMethodLiteral`, `avgTax` — the art. 68 n.º 2 two-part method using
  column B (stated average rates, 3 decimals), literally and in its repaired reading.
  Source: Lei 82-E/2014 [anexo] art. 68 n.º 2 (vigor 2026-11-05)
* `art68A` — the solidarity surcharge (2,5 % on 80 000–250 000 €, 5 % above), from n.º 1–2,
  and its joint-taxation halving (n.º 3). Source: Lei 82-E/2014 [anexo] art. 68-A (vigor 2016-03-31)
* `jointTax` — quociente familiar, `2·T(x/2)`. Source: Lei 82-E/2014 [anexo] art. 69 n.º 1, 3
  (vigor 1900-01-01, i.e. original text)

## (2) FINDINGS
* **Stale threshold in art. 68 n.º 2** (`avgMethodLiteral_none_iff`): n.º 2 applies "quando
  superior a 8059 €" but the first bracket limit is 8 342 €. For every income in
  (8 059 €, 8 342 €) no bracket limit "fits" and the literal rule yields nothing; 8 059 € is the
  first-bracket limit of an earlier table that was not updated. The repaired reading
  (threshold = first limit) agrees with the literal text wherever the latter is defined
  (`avgTax_extends_literal`).
* **Column B is correctly rounded, not exact** (`colB_correctly_rounded`, `colB_not_exact`,
  `colB_rounds_up_at_12587`): every stated average rate is the exact average of column A at the
  bracket limit rounded to the nearest 0,001 %, but only the first is exact; the second is rounded
  *up* (13,211758… → 13,212), so it is not truncation either.
* **The average-rate method is off by a bracket-dependent constant** (`avgTax_sub_tax_region_*`,
  `avgTax_dev_bound`): for every income ≥ 0, `avgTax x − T(x)` ∈ [−0,21602 €, +0,03044 €].
* **The statutory n.º 2 method is not monotone** (`avgTax_not_monotone`): at 17 838 € (and also
  at 23 089 €, 43 090 €, 46 566 €) the offset drops by more than the marginal tax on 2 cents, so
  earning 2 cents more lowers the tax (by ~4 cents). The marginal method is monotone.
* **Solidarity surcharge, n.º 2** (`art68A_R1_coherent`): the text's second part, "igual ao
  rendimento coletável que exceda 250 000", is *income* over 250 000 € (R1); this reproduces the
  2,5 %/5 % schedule and is continuous. R2 (`art68A_R2_incoherent`, `art68A_R2_cliff`) is a
  deliberately strained foil, NOT a genuine reading: it replaces "rendimento coletável" in the second
  part by "excess over 80 000 €", contradicting the words of n.º 2 (and then the two parts no longer
  sum to the excess). The real syntactic ambiguity — whether "quando superior a 250 000" tests the
  income or the excess — is harmless for the amount: 170 000 + (x − 250 000) = x − 80 000 either way.
* **Top marginal rate 53 %** (`irsSingle_top_marginal`) for income ≥ 250 000 €; the combined
  rule (68 + 68-A, with both halvings) still satisfies joint ≤ separate
  (`irsJoint_le_separate`), and joint taxation can wipe out the surcharge entirely
  (`joint_kills_surcharge`).

## (3) Deliberately left out
* Rounding of the final *coleta* to cents (the statute does not say how); we keep exact values in
  units of 10⁻⁵ cent (`Cents × Rate`).
* `jointTax` halves the income with `Int` floor division (`x / 2`), so for an odd number of cents
  half a cent is dropped; the statute divides exactly.
* Theorems about "the art. 68 tax" (`art68.tax`, incl. `irsSingle`, art. 72 englobamento and n.º 17)
  use the *marginal* method of n.º 1 col. A, not the n.º 2 column-B method the statute prescribes;
  the two differ by at most 0,22 € (`avgTax_dev_bound`).
* The 68-A n.º 1 table itself ("ver documento original"); n.º 1–2 determine it.
* Art. 70 (mínimo de existência), deductions (art. 78 ss.), and art. 69 n.º 2/4/5 (revoked).
-/

namespace Law.IRS

/-! ## Generic progressive-schedule theory -/

/-- `max 0 (x - t)`: income above threshold `t`. -/
def hinge (x t : Int) : Int := max 0 (x - t)

theorem hinge_pos {x t : Int} (h : t ≤ x) : hinge x t = x - t := by unfold hinge; omega
theorem hinge_zero {x t : Int} (h : x ≤ t) : hinge x t = 0 := by unfold hinge; omega

/-- A progressive schedule: brackets `(upper limit, marginal rate)` in ascending order, then a
rate applying above the last limit. -/
structure Schedule where
  -- plain `Int` (cents / milli-percent) rather than `Cents`/`Rate`: `omega` does not see through
  -- the abbreviations.
  brackets : List (Int × Int)
  top : Int

/-- Marginal-method tax, starting at lower limit `lo`; in units of 10⁻⁵ cent. -/
def taxFrom (lo : Int) : List (Int × Int) → Int → Int → Int
  | [], top, x => top * hinge x lo
  | (u, r) :: bs, top, x => r * (hinge x lo - hinge x u) + taxFrom u bs top x

def Schedule.tax (s : Schedule) (x : Int) : Int := taxFrom 0 s.brackets s.top x

/-- Limits ascending from `lo`. -/
def Sorted : Int → List (Int × Int) → Prop
  | _, [] => True
  | lo, (u, _) :: bs => lo ≤ u ∧ Sorted u bs

/-- Rates nondecreasing: `c ≤ r₁ ≤ … ≤ rₙ ≤ top`. -/
def RatesUp : Int → List (Int × Int) → Int → Prop
  | c, [], top => c ≤ top
  | c, (_, r) :: bs, top => c ≤ r ∧ RatesUp r bs top

theorem RatesUp.le_top : ∀ {c bs top}, RatesUp c bs top → c ≤ top
  | _, [], _, h => h
  | _, (_, _) :: _, _, h => Int.le_trans h.1 (RatesUp.le_top h.2)

/-- The hinge-difference definition is the statute's "portion of income inside the bracket ×
rate". -/
theorem taxFrom_cons_clamp {lo u r : Int} {bs top x} (h : lo ≤ u) :
    taxFrom lo ((u, r) :: bs) top x = r * (min (max x lo) u - lo) + taxFrom u bs top x := by
  simp only [taxFrom]
  have : hinge x lo - hinge x u = min (max x lo) u - lo := by unfold hinge; omega
  rw [this]

private theorem incr_step (c r top p q D : Int) (hcr : c ≤ r) (hrt : r ≤ top) (hq : 0 ≤ q)
    (hpq : 0 ≤ p - q) (ih1 : r * q ≤ D) (ih2 : D ≤ top * q) :
    c * p ≤ r * (p - q) + D ∧ r * (p - q) + D ≤ top * p := by
  have h1 := Int.mul_le_mul_of_nonneg_right hcr (show 0 ≤ p by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right hrt hpq
  simp only [Int.mul_sub] at h2 ⊢
  omega

/-- Two-sided increment bound: between rates `c` (the rate below) and `top`. -/
theorem taxFrom_incr : ∀ (bs : List (Int × Int)) (lo c top x y : Int),
    Sorted lo bs → RatesUp c bs top → x ≤ y →
    c * (hinge y lo - hinge x lo) ≤ taxFrom lo bs top y - taxFrom lo bs top x ∧
    taxFrom lo bs top y - taxFrom lo bs top x ≤ top * (hinge y lo - hinge x lo)
  | [], lo, c, top, x, y, _, hr, hxy => by
    have hr' : c ≤ top := hr
    have hd : 0 ≤ hinge y lo - hinge x lo := by unfold hinge; omega
    have := Int.mul_le_mul_of_nonneg_right hr' hd
    simp only [taxFrom]
    rw [Int.mul_sub, Int.mul_sub] at *; omega
  | (u, r) :: bs, lo, c, top, x, y, hs, hr, hxy => by
    have hs' : lo ≤ u ∧ Sorted u bs := hs
    have hr' : c ≤ r ∧ RatesUp r bs top := hr
    have ih := taxFrom_incr bs u r top x y hs'.2 hr'.2 hxy
    have hq : 0 ≤ hinge y u - hinge x u := by unfold hinge; omega
    have hpq : 0 ≤ (hinge y lo - hinge x lo) - (hinge y u - hinge x u) := by
      have := hs'.1; unfold hinge; omega
    have key := incr_step c r top (hinge y lo - hinge x lo) (hinge y u - hinge x u)
      (taxFrom u bs top y - taxFrom u bs top x) hr'.1 hr'.2.le_top hq hpq ih.1 ih.2
    simp only [taxFrom]
    simp only [Int.mul_sub] at key ⊢
    omega

theorem Schedule.tax_incr (s : Schedule) (hs : Sorted 0 s.brackets)
    (hr : RatesUp 0 s.brackets s.top) {x y : Int} (hxy : x ≤ y) :
    0 ≤ s.tax y - s.tax x ∧ s.tax y - s.tax x ≤ s.top * (hinge y 0 - hinge x 0) := by
  have := taxFrom_incr s.brackets 0 0 s.top x y hs hr hxy
  simp only [Int.zero_mul] at this
  exact this

/-- Monotonicity of the marginal method. -/
theorem Schedule.tax_mono (s : Schedule) (hs : Sorted 0 s.brackets)
    (hr : RatesUp 0 s.brackets s.top) {x y : Int} (hxy : x ≤ y) : s.tax x ≤ s.tax y := by
  have := (s.tax_incr hs hr hxy).1; omega

/-- Lipschitz by the top rate: one more cent never costs more than the top rate. -/
theorem Schedule.tax_lipschitz (s : Schedule) (hs : Sorted 0 s.brackets)
    (hr : RatesUp 0 s.brackets s.top) {x y : Int} (hxy : x ≤ y) :
    s.tax y - s.tax x ≤ s.top * (y - x) := by
  have h := (s.tax_incr hs hr hxy).2
  have h0 : 0 ≤ s.top := hr.le_top
  have hd : hinge y 0 - hinge x 0 ≤ y - x := by unfold hinge; omega
  have := Int.mul_le_mul_of_nonneg_left hd h0
  omega

/-- Midpoint convexity (with integer midpoint `m`, `2m ≤ a + b`; this also encodes monotonicity). -/
def MidConvex (f : Int → Int) : Prop := ∀ a b m : Int, 2 * m ≤ a + b → 2 * f m ≤ f a + f b

theorem MidConvex.add {f g : Int → Int} (hf : MidConvex f) (hg : MidConvex g) :
    MidConvex (fun x => f x + g x) := by
  intro a b m h; have := hf a b m h; have := hg a b m h; simp only; omega

theorem MidConvex.smul {f : Int → Int} (k : Int) (hk : 0 ≤ k) (hf : MidConvex f) :
    MidConvex (fun x => k * f x) := by
  intro a b m h
  have := Int.mul_le_mul_of_nonneg_left (hf a b m h) hk
  simp only [Int.mul_add] at *
  rw [show 2 * (k * f m) = k * (2 * f m) by
    rw [← Int.mul_assoc, ← Int.mul_assoc, Int.mul_comm 2 k]]
  exact this

theorem hinge_midConvex (t : Int) : MidConvex (fun x => hinge x t) := by
  intro a b m h; simp only [hinge]; omega

theorem taxFrom_sub_midConvex : ∀ (bs : List (Int × Int)) (lo c top : Int),
    RatesUp c bs top → MidConvex (fun x => taxFrom lo bs top x - c * hinge x lo)
  | [], lo, c, top, hr => by
    have hr' : c ≤ top := hr
    have := (hinge_midConvex lo).smul (top - c) (by omega)
    intro a b m h
    have := this a b m h
    simp only [taxFrom, Int.sub_mul] at *
    omega
  | (u, r) :: bs, lo, c, top, hr => by
    have hr : c ≤ r ∧ RatesUp r bs top := hr
    have h1 := (hinge_midConvex lo).smul (r - c) (by omega)
    have h2 := taxFrom_sub_midConvex bs u r top hr.2
    have h3 := h1.add h2
    intro a b m h
    have := h3 a b m h
    simp only [taxFrom, Int.sub_mul, Int.mul_sub] at *
    omega

/-- Convexity of the marginal method when rates are nondecreasing (sorting is not even needed). -/
theorem Schedule.tax_midConvex (s : Schedule) (hr : RatesUp 0 s.brackets s.top) :
    MidConvex s.tax := by
  intro a b m h
  have := taxFrom_sub_midConvex s.brackets 0 0 s.top hr a b m h
  simp only [Int.zero_mul, Int.sub_zero] at this
  exact this

/-- Quociente familiar: tax rates applied to half the income, result doubled.
Source: Lei 82-E/2014 [anexo] art. 69 n.º 1, n.º 3 (vigor 1900-01-01) -/
def Schedule.jointTax (s : Schedule) (x : Int) : Int := 2 * s.tax (x / 2)

/-- Joint assessment under art. 69 never costs more than two separate assessments, for every
split `a`, `b` of the household income. -/
theorem Schedule.joint_le_separate (s : Schedule) (hr : RatesUp 0 s.brackets s.top)
    (a b : Int) : s.jointTax (a + b) ≤ s.tax a + s.tax b :=
  s.tax_midConvex hr a b ((a + b) / 2) (by omega)

/-! ## Art. 68 n.º 1 — the table, column A -/

/-- Column A (marginal rates), limits in cents.
Source: Lei 82-E/2014 [anexo] art. 68 n.º 1 (vigor 2026-11-05) -/
def art68 : Schedule :=
  ⟨[(834200, 12200), (1258700, 15200), (1783800, 20700), (2308900, 23600),
    (2939700, 30600), (4309000, 34600), (4656600, 43100), (8663400, 44600)], 48000⟩

theorem art68_sorted : Sorted 0 art68.brackets := by simp [Sorted, art68]
theorem art68_ratesUp : RatesUp 0 art68.brackets art68.top := by simp [RatesUp, art68]

/-- One cent of extra income never costs more than 0,48 cent under art. 68 (marginal method). -/
theorem art68_lipschitz {x y : Int} (h : x ≤ y) : art68.tax y - art68.tax x ≤ 48000 * (y - x) :=
  art68.tax_lipschitz art68_sorted art68_ratesUp h

theorem art68_mono {x y : Int} (h : x ≤ y) : art68.tax x ≤ art68.tax y :=
  art68.tax_mono art68_sorted art68_ratesUp h

/-- Art. 69: for every split of a couple's income, joint ≤ separate under the art. 68 table. -/
theorem art69_joint_le_separate (a b : Int) :
    art68.jointTax (a + b) ≤ art68.tax a + art68.tax b :=
  art68.joint_le_separate art68_ratesUp a b

macro "region68" : tactic =>
  `(tactic| (simp (disch := omega) only [Schedule.tax, art68, taxFrom, hinge_pos, hinge_zero]; omega))

/-- Closed form of the marginal method on each bracket (`T(L_k)` precomputed). -/
theorem art68_tax_cases (x : Int) (hx : 0 ≤ x) :
    (x ≤ 834200 ∧ art68.tax x = 12200 * x) ∨
    (834200 ≤ x ∧ x ≤ 1258700 ∧ art68.tax x = 10177240000 + 15200 * (x - 834200)) ∨
    (1258700 ≤ x ∧ x ≤ 1783800 ∧ art68.tax x = 16629640000 + 20700 * (x - 1258700)) ∨
    (1783800 ≤ x ∧ x ≤ 2308900 ∧ art68.tax x = 27499210000 + 23600 * (x - 1783800)) ∨
    (2308900 ≤ x ∧ x ≤ 2939700 ∧ art68.tax x = 39891570000 + 30600 * (x - 2308900)) ∨
    (2939700 ≤ x ∧ x ≤ 4309000 ∧ art68.tax x = 59194050000 + 34600 * (x - 2939700)) ∨
    (4309000 ≤ x ∧ x ≤ 4656600 ∧ art68.tax x = 106571830000 + 43100 * (x - 4309000)) ∨
    (4656600 ≤ x ∧ x ≤ 8663400 ∧ art68.tax x = 121553390000 + 44600 * (x - 4656600)) ∨
    (8663400 ≤ x ∧ art68.tax x = 300256670000 + 48000 * (x - 8663400)) := by
  by_cases h1 : x ≤ 834200
  · left; exact ⟨h1, by region68⟩
  by_cases h2 : x ≤ 1258700
  · right; left; exact ⟨by omega, h2, by region68⟩
  by_cases h3 : x ≤ 1783800
  · right; right; left; exact ⟨by omega, h3, by region68⟩
  by_cases h4 : x ≤ 2308900
  · right; right; right; left; exact ⟨by omega, h4, by region68⟩
  by_cases h5 : x ≤ 2939700
  · right; right; right; right; left; exact ⟨by omega, h5, by region68⟩
  by_cases h6 : x ≤ 4309000
  · right; right; right; right; right; left; exact ⟨by omega, h6, by region68⟩
  by_cases h7 : x ≤ 4656600
  · right; right; right; right; right; right; left; exact ⟨by omega, h7, by region68⟩
  by_cases h8 : x ≤ 8663400
  · right; right; right; right; right; right; right; left; exact ⟨by omega, h8, by region68⟩
  · right; right; right; right; right; right; right; right; exact ⟨by omega, by region68⟩

/-! ## Art. 68 n.º 2 — the column-B (average-rate) method -/

/-- A row of the art. 68 table for n.º 2: bracket limit, its column-B average rate, and the
column-A rate of the *next* bracket. -/
structure Row where
  lim : Int
  avg : Int
  next : Int

/-- Source: Lei 82-E/2014 [anexo] art. 68 n.º 1 columns A and B (vigor 2026-11-05) -/
def art68Rows : List Row :=
  [⟨834200, 12200, 15200⟩, ⟨1258700, 13212, 20700⟩, ⟨1783800, 15416, 23600⟩,
   ⟨2308900, 17277, 30600⟩, ⟨2939700, 20136, 34600⟩, ⟨4309000, 24732, 43100⟩,
   ⟨4656600, 26103, 44600⟩, ⟨8663400, 34658, 48000⟩]

/-- "o limite do maior dos escalões que nele couber": the last row whose limit is ≤ x. -/
def largestFit : List Row → Int → Option Row
  | [], _ => none
  | r :: rs, x => if r.lim ≤ x then some ((largestFit rs x).getD r) else none

/-- Art. 68 n.º 2 read literally (threshold 8 059 €); `none` = the rule gives no answer.
Source: Lei 82-E/2014 [anexo] art. 68 n.º 2 (vigor 2026-11-05) -/
def avgMethodLiteral (x : Int) : Option Int :=
  if 805900 < x then (largestFit art68Rows x).map (fun r => r.avg * r.lim + r.next * (x - r.lim))
  else some (12200 * x)

/-- Repaired reading: two-part method whenever some limit fits, column A of bracket 1 otherwise. -/
def avgTax (x : Int) : Int :=
  match largestFit art68Rows x with
  | some r => r.avg * r.lim + r.next * (x - r.lim)
  | none => 12200 * x

theorem largestFit_none_iff (x : Int) : largestFit art68Rows x = none ↔ x < 834200 := by
  by_cases h : 834200 ≤ x
  · simp [largestFit, art68Rows, h]
  · simp [largestFit, art68Rows, h]; omega

/-- FINDING: the literal n.º 2 is undefined exactly on (8 059 €, 8 342 €). -/
theorem avgMethodLiteral_none_iff (x : Int) :
    avgMethodLiteral x = none ↔ 805900 < x ∧ x < 834200 := by
  unfold avgMethodLiteral
  by_cases h : 805900 < x
  · simp only [h, if_true, Option.map_eq_none_iff, largestFit_none_iff, true_and]
  · simp only [h, if_false, reduceCtorEq, false_and]

/-- The repaired reading agrees with the literal text wherever the latter is defined. -/
theorem avgTax_extends_literal (x v : Int) (h : avgMethodLiteral x = some v) : avgTax x = v := by
  unfold avgMethodLiteral at h
  unfold avgTax
  split at h
  · cases hf : largestFit art68Rows x with
    | none => simp [hf] at h
    | some r => simp [hf] at h; exact h
  · have hn : largestFit art68Rows x = none := (largestFit_none_iff x).2 (by omega)
    simp only [hn]; simp at h; exact h

/-- Column B is the exact column-A average at each limit, correctly rounded to 0,001 %:
`|B·L − T(L)| ≤ L/2` in units of milli-percent × cent. -/
theorem colB_correctly_rounded :
    art68Rows.all (fun r =>
      2 * (r.avg * r.lim - art68.tax r.lim) ≤ r.lim ∧
      -(r.lim : Int) ≤ 2 * (r.avg * r.lim - art68.tax r.lim)) = true := by decide

/-- Only the first column-B rate is exact. -/
theorem colB_not_exact :
    (art68Rows.map (fun r => decide (r.avg * r.lim = art68.tax r.lim))) =
      [true, false, false, false, false, false, false, false] := by decide

/-- 13,211758…% was rounded *up* to 13,212 %: column B is not a truncation. -/
theorem colB_rounds_up_at_12587 : art68.tax 1258700 < 13212 * 1258700 := by decide

macro "regionAvg" : tactic =>
  `(tactic| (simp (disch := omega) only [avgTax, largestFit, art68Rows, if_pos, if_neg,
      Option.getD_some, Option.getD_none, Schedule.tax, art68, taxFrom, hinge_pos,
      hinge_zero] <;> omega))

/-- Closed forms of the n.º 2 method; the offset `avgTax − T` is constant on each bracket. -/
theorem avgTax_sub_tax (x : Int) (hx : 0 ≤ x) :
    (x < 834200 ∧ avgTax x - art68.tax x = 0) ∨
    (834200 ≤ x ∧ x < 1258700 ∧ avgTax x - art68.tax x = 0) ∨
    (1258700 ≤ x ∧ x < 1783800 ∧ avgTax x - art68.tax x = 304400) ∨
    (1783800 ≤ x ∧ x < 2308900 ∧ avgTax x - art68.tax x = -149200) ∨
    (2308900 ≤ x ∧ x < 2939700 ∧ avgTax x - art68.tax x = -704700) ∨
    (2939700 ≤ x ∧ x < 4309000 ∧ avgTax x - art68.tax x = -250800) ∨
    (4309000 ≤ x ∧ x < 4656600 ∧ avgTax x - art68.tax x = -1642000) ∨
    (4656600 ≤ x ∧ x < 8663400 ∧ avgTax x - art68.tax x = -2160200) ∨
    (8663400 ≤ x ∧ avgTax x - art68.tax x = -552800) := by
  by_cases h0 : x < 834200
  · left; exact ⟨h0, by regionAvg⟩
  by_cases h1 : x < 1258700
  · right; left; exact ⟨by omega, h1, by regionAvg⟩
  by_cases h2 : x < 1783800
  · right; right; left; exact ⟨by omega, h2, by regionAvg⟩
  by_cases h3 : x < 2308900
  · right; right; right; left; exact ⟨by omega, h3, by regionAvg⟩
  by_cases h4 : x < 2939700
  · right; right; right; right; left; exact ⟨by omega, h4, by regionAvg⟩
  by_cases h5 : x < 4309000
  · right; right; right; right; right; left; exact ⟨by omega, h5, by regionAvg⟩
  by_cases h6 : x < 4656600
  · right; right; right; right; right; right; left; exact ⟨by omega, h6, by regionAvg⟩
  by_cases h7 : x < 8663400
  · right; right; right; right; right; right; right; left; exact ⟨by omega, h7, by regionAvg⟩
  · right; right; right; right; right; right; right; right; exact ⟨by omega, by regionAvg⟩

/-- For every income, the column-B method deviates from the marginal method by at most
0,21602 € downwards and 0,03044 € upwards (1 € = 10⁷ units). -/
theorem avgTax_dev_bound (x : Int) (hx : 0 ≤ x) :
    -2160200 ≤ avgTax x - art68.tax x ∧ avgTax x - art68.tax x ≤ 304400 := by
  rcases avgTax_sub_tax x hx with h | h | h | h | h | h | h | h | h <;> omega

/-- FINDING: the n.º 2 method is not monotone — 2 more cents around 17 838 € lower the tax. -/
theorem avgTax_not_monotone : avgTax 1783801 < avgTax 1783799 := by decide

/-- The drop is not a one-off: it also occurs at 23 089 €, 43 090 € and 46 566 €. -/
theorem avgTax_drops :
    avgTax 2308901 < avgTax 2308899 ∧ avgTax 4309001 < avgTax 4308999 ∧
    avgTax 4656601 < avgTax 4656599 := by decide

/-- …but the drop is bounded: over any step, the n.º 2 method loses at most 0,24646 € of
monotonicity (the spread of the offsets). -/
theorem avgTax_almost_mono {x y : Int} (hx : 0 ≤ x) (hxy : x ≤ y) :
    avgTax x ≤ avgTax y + 2464600 := by
  have := avgTax_dev_bound x hx
  have := avgTax_dev_bound y (by omega)
  have := art68_mono hxy
  omega

/-! ## Art. 68-A — solidarity surcharge -/

/-- 0 % up to 80 000 €, 2,5 % on 80 000–250 000 €, 5 % above.
Source: Lei 82-E/2014 [anexo] art. 68-A n.º 1, n.º 2 (vigor 2016-03-31) -/
def art68A : Schedule := ⟨[(8000000, 0), (25000000, 2500)], 5000⟩

theorem art68A_sorted : Sorted 0 art68A.brackets := by simp [Sorted, art68A]
theorem art68A_ratesUp : RatesUp 0 art68A.brackets art68A.top := by simp [RatesUp, art68A]

macro "region68A" : tactic =>
  `(tactic| (simp (disch := omega) only [Schedule.tax, art68A, taxFrom, hinge_pos, hinge_zero]; omega))

/-- n.º 2 literally: above 250 000 €, 170 000 € at 2,5 % plus the excess over 250 000 € at 5 %. -/
theorem art68A_n2 (x : Int) (h : 25000000 < x) :
    art68A.tax x = 2500 * 17000000 + 5000 * (x - 25000000) := by region68A

theorem art68A_n1 (x : Int) (h1 : 8000000 ≤ x) (h2 : x ≤ 25000000) :
    art68A.tax x = 2500 * (x - 8000000) := by region68A

theorem art68A_zero (x : Int) (h : x ≤ 8000000) : art68A.tax x = 0 := by region68A

/-- n.º 2, reading R1: the second part is the *income* exceeding 250 000 €.
Source: Lei 82-E/2014 [anexo] art. 68-A n.º 2 (vigor 2016-03-31) -/
def art68A_n2R1 (x : Int) : Int := 2500 * 17000000 + 5000 * (x - 25000000)

/-- n.º 2, foil R2 (NOT a reading the text supports): the second part is taken as the part *of
the excess over 80 000 €* that exceeds 250 000 €. This contradicts the explicit words "outra, igual
ao rendimento coletável que exceda (euro) 250 000"; it is kept only to show that n.º 2 cannot be
rewritten that way. -/
def art68A_n2R2 (x : Int) : Int := 2500 * 17000000 + 5000 * ((x - 8000000) - 25000000)

/-- R1 is exactly the schedule (2,5 % / 5 %) above 250 000 € and joins n.º 1 continuously. -/
theorem art68A_R1_coherent (x : Int) (h : 25000000 ≤ x) :
    art68A.tax x = art68A_n2R1 x ∧ art68A_n2R1 25000000 = 2500 * (25000000 - 8000000) := by
  refine ⟨?_, by decide⟩
  unfold art68A_n2R1
  by_cases e : x = 25000000
  · subst e; decide
  · exact art68A_n2 x (by omega)

/-- R2 is incoherent: on (250 000 €, 330 000 €) it yields less than the 2,5 % of n.º 1 would. -/
theorem art68A_R2_incoherent (x : Int) (h1 : 25000000 < x) (h2 : x < 33000000) :
    art68A_n2R2 x < 2500 * (x - 8000000) := by unfold art68A_n2R2; omega

/-- Under R2, earning one more cent above 250 000 € cuts the surcharge by ~4 000 €. -/
theorem art68A_R2_cliff :
    art68A.tax 25000000 - art68A_n2R2 25000001 = 39999995000 := by decide

/-- Combined single-taxpayer coleta under arts. 68 + 68-A. -/
def irsSingle (x : Int) : Int := art68.tax x + art68A.tax x

/-- Joint: art. 69 n.º 3 and art. 68-A n.º 3 both halve the income and double the result. -/
def irsJoint (x : Int) : Int := art68.jointTax x + art68A.jointTax x

theorem irsJoint_eq (x : Int) : irsJoint x = 2 * irsSingle (x / 2) := by
  simp only [irsJoint, irsSingle, Schedule.jointTax]; omega

/-- Above 250 000 € every extra cent costs exactly 53 %. -/
theorem irsSingle_top_marginal (x d : Int) (hx : 25000000 ≤ x) (hd : 0 ≤ d) :
    irsSingle (x + d) - irsSingle x = 53000 * d := by
  unfold irsSingle
  rcases art68_tax_cases x (by omega) with h|h|h|h|h|h|h|h|h <;>
  rcases art68_tax_cases (x + d) (by omega) with h'|h'|h'|h'|h'|h'|h'|h'|h' <;>
  (try omega) <;>
  · by_cases e : x = 25000000
    · subst e
      by_cases e' : d = 0
      · subst e'; simp
      · rw [art68A_n2 _ (by omega)]; simp only [art68A_n1 25000000 (by omega) (by omega)]; omega
    · rw [art68A_n2 _ (by omega), art68A_n2 _ (by omega)]; omega

/-- The combined rule is still Lipschitz with constant 53 %. -/
theorem irsSingle_lipschitz {x y : Int} (h : x ≤ y) : irsSingle y - irsSingle x ≤ 53000 * (y - x) := by
  have := art68_lipschitz h
  have := art68A.tax_lipschitz art68A_sorted art68A_ratesUp h
  simp only [art68A] at this
  unfold irsSingle; simp only [art68A]; omega

/-- Joint ≤ separate for the combined 68 + 68-A liability, for every split. -/
theorem irsJoint_le_separate (a b : Int) : irsJoint (a + b) ≤ irsSingle a + irsSingle b := by
  have h1 := art68.joint_le_separate art68_ratesUp a b
  have h2 := art68A.joint_le_separate art68A_ratesUp a b
  unfold irsJoint irsSingle; omega

/-- A single earner of 160 000 € married to a non-earner pays no surcharge when jointly taxed,
versus 2 000 € when assessed alone. -/
theorem joint_kills_surcharge :
    art68A.jointTax 16000000 = 0 ∧ art68A.tax 16000000 = 2500 * 8000000 := by decide

/-- The autonomous 60 % rate of art. 72 n.º 17 always exceeds the general average rate. -/
theorem irsSingle_lt_60 (x : Int) (hx : 0 < x) : irsSingle x < 60000 * x := by
  have := irsSingle_lipschitz (Int.le_of_lt hx)
  have h0 : irsSingle 0 = 0 := by decide
  omega

end Law.IRS

/-!
# IRS special (autonomous) rates — CIRS art. 72

## (1) What is formalized
All from Lei 82-E/2014 [anexo] art. 72 (vigor 2026-01-01):
* flat autonomous rates of n.º 1 (28 %), n.º 2 (25 %), n.º 6 (25 %), n.º 7 (10 %), n.º 9 (20 %),
  n.º 17 (60 %), n.º 18 (35 %);
* the residential-lease rate `leaseRate`: n.º 2 base 25 %, reductions of n.º 3 (−10 pp, −2 pp per
  equal-length renewal, renewal reductions capped at 10 pp), n.º 4 (−15 pp), n.º 5 (−20 pp),
  the extra −5 pp of n.º 24, the exclusion of n.º 23 and the loss of reductions of n.º 20;
* the englobamento option of n.º 13 compared against the art. 68 schedule (`Law.IRS.art68`);
* the n.º 17 threshold (100 000 €) against general taxation (arts. 68 + 68-A).

## (2) FINDINGS
* **The lease reductions stack to a 0 % rate** (`leaseRate_zero_5y`, `leaseRate_zero_20y`,
  `leaseRate_bounds`): 25 − 10 − 10 − 5 = 0 and 25 − 20 − 5 = 0. The rate never goes negative,
  but the floor is reached exactly.
* **Longer leases are not always favoured** (`short_renewed_beats_ten_year`): in its 3rd and later
  renewal periods a 5-year lease is taxed below *any* 10-to-20-year lease, however many times the
  latter is renewed (n.º 4 grants no renewal reduction); in years 16–20 of occupation the shorter
  contract pays 9 % against 10 % (`twenty_years_two_ways`). This compares the rate of one period,
  not the cumulative burden: over the full 20 years the 5-year contract averages 12 % (15/13/11/9).
* **Renewal reductions saturate after 5 renewals** (`leaseRate_renewals_saturate`).
* **Dangling cross-references in n.º 13** (`n13_cites_revoked`): n.º 13 lets holders opt for
  englobamento of the income "nos n.os 9, 10 e 12", but n.os 10 and 12 are revoked.
* **Englobamento break-even** (`englobar_28_iff`, `englobar_25_iff`): for a taxpayer whose only
  income is `x`, the art. 68 marginal-method tax is ≤ 28 % iff `x ≤ 51 886,12 €`, and ≤ 25 % iff
  `x ≤ 43 727,11 €`; under the statutory n.º 2 (column-B) method the break-evens shift to
  51 887,42 € and 43 728,01 € (`englobar_28_iff_avg`, `englobar_25_iff_avg`). With other income of
  at least 43 090 €, englobing 28 %-income never pays (`englobar_never_pays_above_43090`).
* **The 60 % cliff of n.º 17** (`n17_cliff`, `n17_always_worse`): unjustified increments
  ≤ 100 000 € go to the general rates; one cent more switches to 60 % on the whole amount,
  raising the tax by more than 23 058 €; above the threshold the 60 % rate always exceeds the
  general (68 + 68-A) tax on the same amount.

## (3) Deliberately left out
* Which incomes fall under each alínea (arts. 5, 8, 9, 10 references), residence, EU/EEA option of
  n.º 15–16, the date condition of n.º 23 (modelled as a Boolean), compensatory interest of n.º 20.
* Interaction of englobamento with deductions and with the other income's brackets beyond the
  stated theorems.
-/

namespace Law.IRS.Art72

open Law.IRS

/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 1 (vigor 2026-01-01) -/
def rate_n1 : Int := 28000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 2 (vigor 2026-01-01) -/
def rate_n2 : Int := 25000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 6 (vigor 2026-01-01) -/
def rate_n6 : Int := 25000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 7 (vigor 2026-01-01) -/
def rate_n7 : Int := 10000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 9 (vigor 2026-01-01) -/
def rate_n9 : Int := 20000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 17 (vigor 2026-01-01) -/
def rate_n17 : Int := 60000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 17 (vigor 2026-01-01) — "de valor superior a 100 000". -/
def threshold_n17 : Int := 10000000
/-- Source: Lei 82-E/2014 [anexo] art. 72 n.º 18 (vigor 2026-01-01) -/
def rate_n18 : Int := 35000

/-! ## Residential leases (n.º 2–5, 20, 23, 24) -/

structure Lease where
  /-- contracted duration in years -/
  years : Nat
  /-- renewals of equal duration (relevant only to n.º 3) -/
  renewals : Nat
  /-- n.º 24: new contract whose rent is ≥ 5 pp below the previous contract's rent -/
  lowerRent : Bool
  /-- n.º 23: contract from 2024-01-01 with rent > 150 % of the Portaria 176/2019 limits -/
  excessRent : Bool
  /-- n.º 20: early termination attributable to the landlord -/
  landlordTermination : Bool

/-- Reduction in milli-percent from n.º 3–5.
Source: Lei 82-E/2014 [anexo] art. 72 n.º 3, 4, 5 (vigor 2026-01-01) -/
def baseReduction (l : Lease) : Int :=
  if 20 ≤ l.years then 20000
  else if 10 ≤ l.years then 15000
  else if 5 ≤ l.years then 10000 + min (2000 * (l.renewals : Int)) 10000
  else 0

/-- Autonomous rate on residential rents.
Source: Lei 82-E/2014 [anexo] art. 72 n.º 2, 3, 4, 5, 20, 23, 24 (vigor 2026-01-01) -/
def leaseRate (l : Lease) : Int :=
  if l.excessRent || l.landlordTermination || l.years < 5 then rate_n2
  else rate_n2 - baseReduction l - (if l.lowerRent then 5000 else 0)

theorem leaseRate_bounds (l : Lease) : 0 ≤ leaseRate l ∧ leaseRate l ≤ 25000 := by
  unfold leaseRate baseReduction rate_n2
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem leaseRate_zero_5y :
    leaseRate ⟨5, 5, true, false, false⟩ = 0 := by decide

theorem leaseRate_zero_20y :
    leaseRate ⟨20, 0, true, false, false⟩ = 0 := by decide

/-- Characterisation of the zero rate: only via n.º 24 plus either ≥ 5 renewals of a 5–10-year
lease or a ≥ 20-year lease. -/
theorem leaseRate_eq_zero_iff (l : Lease) :
    leaseRate l = 0 ↔
      (l.excessRent = false ∧ l.landlordTermination = false ∧ l.lowerRent = true ∧
        (20 ≤ l.years ∨ (5 ≤ l.years ∧ l.years < 10 ∧ 5 ≤ l.renewals))) := by
  unfold leaseRate baseReduction rate_n2
  cases l.excessRent <;> cases l.landlordTermination <;> cases l.lowerRent <;>
    simp <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem leaseRate_renewals_saturate (l : Lease) (h : 5 ≤ l.renewals) :
    leaseRate l = leaseRate { l with renewals := 5 } := by
  unfold leaseRate baseReduction
  simp only
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- A 5-year lease renewed at least 3 times beats every 10–20-year lease with the same flags. -/
theorem short_renewed_beats_ten_year (k n y : Nat) (b : Bool) (hk : 3 ≤ k) (hy1 : 10 ≤ y)
    (hy2 : y < 20) :
    leaseRate ⟨5, k, b, false, false⟩ < leaseRate ⟨y, n, b, false, false⟩ := by
  unfold leaseRate baseReduction rate_n2
  cases b <;> simp <;> omega

/-- Rate in years 16–20 of occupation: 5 y lease in its 3rd renewal vs 10 y lease in its 1st
renewal (a per-period rate, not the cumulative 20-year burden). -/
theorem twenty_years_two_ways :
    leaseRate ⟨5, 3, false, false, false⟩ = 9000 ∧
    leaseRate ⟨10, 1, false, false, false⟩ = 10000 := by decide

/-! ## n.º 13 cross-references -/

/-- Paragraphs of art. 72 shown as "(Revogado.)" in the consolidated text.
Source: Lei 82-E/2014 [anexo] art. 72 (vigor 2026-01-01) -/
def revokedNumbers : List Nat := [8, 10, 11, 12, 19]

/-- Paragraph numbers whose income n.º 13 makes eligible for englobamento ("nos n.os 2 a 5 e nos
n.os 9, 10 e 12"). Source: Lei 82-E/2014 [anexo] art. 72 n.º 13 (vigor 2026-01-01) -/
def n13Cited : List Nat := [2, 3, 4, 5, 9, 10, 12]

theorem n13_cites_revoked : n13Cited.filter (· ∈ revokedNumbers) = [10, 12] := by decide

/-! ## Englobamento (n.º 13) vs the art. 68 schedule -/

/-- Sole income `x`: the general rates (marginal method) are no worse than 28 % iff
`x ≤ 51 886,12 €`. -/
theorem englobar_28_iff (x : Int) (hx : 0 ≤ x) : art68.tax x ≤ 28000 * x ↔ x ≤ 5188612 := by
  rcases art68_tax_cases x hx with h|h|h|h|h|h|h|h|h <;> omega

/-- Sole income `x`: the general rates are no worse than 25 % iff `x ≤ 43 727,11 €`. -/
theorem englobar_25_iff (x : Int) (hx : 0 ≤ x) : art68.tax x ≤ 25000 * x ↔ x ≤ 4372711 := by
  rcases art68_tax_cases x hx with h|h|h|h|h|h|h|h|h <;> omega

/-- Same break-even under the statutory n.º 2 (column-B) method: `x ≤ 51 887,42 €`. -/
theorem englobar_28_iff_avg (x : Int) (hx : 0 ≤ x) : avgTax x ≤ 28000 * x ↔ x ≤ 5188742 := by
  rcases art68_tax_cases x hx with h|h|h|h|h|h|h|h|h <;>
  rcases avgTax_sub_tax x hx with h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

/-- Same break-even under the statutory n.º 2 (column-B) method: `x ≤ 43 728,01 €`. -/
theorem englobar_25_iff_avg (x : Int) (hx : 0 ≤ x) : avgTax x ≤ 25000 * x ↔ x ≤ 4372801 := by
  rcases art68_tax_cases x hx with h|h|h|h|h|h|h|h|h <;>
  rcases avgTax_sub_tax x hx with h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

/-- With other taxable income `y ≥ 43 090 €`, adding `x > 0` of 28 %-income to the
englobamento always costs more than the autonomous 28 %. -/
theorem englobar_never_pays_above_43090 (x y : Int) (hy : 4309000 ≤ y) (hx : 0 < x) :
    28000 * x < art68.tax (y + x) - art68.tax y := by
  rcases art68_tax_cases y (by omega) with h|h|h|h|h|h|h|h|h <;>
  rcases art68_tax_cases (y + x) (by omega) with h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

/-! ## n.º 17 — unjustified wealth increments -/

/-- Increments ≤ 100 000 € are englobed (here: as sole income, arts. 68 + 68-A); above, 60 %.
Source: Lei 82-E/2014 [anexo] art. 72 n.º 17 (vigor 2026-01-01) -/
def n17Tax (x : Int) : Int := if threshold_n17 < x then rate_n17 * x else irsSingle x

/-- One cent across the threshold costs more than 23 058 € (1 € = 10⁷ units). -/
theorem n17_cliff : n17Tax 10000001 - n17Tax 10000000 > 230580000000 := by decide

/-- Above the threshold, 60 % always exceeds what general taxation would have charged. -/
theorem n17_always_worse (x : Int) (h : threshold_n17 < x) : irsSingle x < n17Tax x := by
  unfold n17Tax; simp only [h, if_true]
  exact irsSingle_lt_60 x (by unfold threshold_n17 at h; omega)

end Law.IRS.Art72
