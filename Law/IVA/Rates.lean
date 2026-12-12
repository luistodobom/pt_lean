import Law.Common

/-!
# IVA rates (CIVA art. 18) and price-inclusive / exclusive conversions (art. 16)

## (1) What is formalized

* **CIVA art. 18** (`DL 102/2008 [anexo4] art. 18`, vigor 2025-03-29):
  n.º 1 (6 / 13 / 23 % by list I / list II / residual), n.º 2 (art objects under special
  legislation → 6 %), n.º 3 (regional rates, as a `RateTable` parameter), n.º 4 a) (bundles of
  goods that keep their individuality → the rate of the goods or, if different, the highest),
  n.º 4 b) (transformed bundles → the rate of the product as such), n.º 5 (finance leasing →
  rate of the leased goods), n.º 8 (small consignments / travellers' imports → 23 %), n.º 9
  (rate in force when the tax becomes chargeable), n.º 10 (art objects in the margin scheme → 23 %).
* **CIVA art. 16** (`DL 102/2008 [anexo4] art. 16`, vigor 2019-01-01): n.º 1 (taxable amount is
  the consideration) and n.º 13 (consideration "deduzido do montante do imposto"), i.e. the
  conversion of a VAT-inclusive price into a taxable amount.  Caveat: n.º 13 is textually limited
  to *multi-purpose vouchers* ("vales de finalidade múltipla"); `baseOf` models that extraction,
  and its use for ordinary VAT-inclusive prices is an extrapolation, not a rule of art. 16.

Units (Law.Common): cents and milli-percent.  The statute does not say how VAT is rounded to the
cent; where rounding is needed we use half-up to the cent and say so.

## (2) FINDINGS
* `bundleRate_ge`, `bundleRate_mem`, `bundleRate_perm`, `bundleRate_append_comm`: n.º 4 a)'s rate
  is the maximum of the component rates, is one of them, and is independent of the order in
  which the goods are listed.  `bundle_textual_eq_max`: the two-clause text ("a que lhes
  corresponder ou, se lhes couberem taxas diferentes, a mais elevada") is exactly that maximum.
* `bundle_tax_ge_separate`: under n.º 4 a) bundling can never lower the VAT due compared with
  selling the same goods separately at the same prices (anti-avoidance property);
  `bundle_b_can_be_lower`: n.º 4 b) can (a concrete 13 % < 23 % instance; a) and b) apply to
  mutually exclusive physical situations, so this is not a choice open to the taxpayer).
* `bundle_category_max`: for any monotone rate table (mainland or regional, n.º 3) the bundle's
  rate is the rate of the highest *category*, so the class of a bundle does not depend on region.
* `art_conflict`: n.º 2 (art under special legislation → 6 %) and n.º 10 (art in margin scheme →
  23 %) can both describe the same sale; `supplyRate` resolves it by specialty (n.º 10) and n.º 8
  overrides both for imports.  The theorem itself only checks 6 % ≠ 23 % for two hand-written
  precedence orders; the overlap is a reading of the text, not something proved.
* `supplyRate_mem_table`: every supply is taxed at one of the three rates of the table;
  `leasing_transparent`: n.º 5 is idempotent through nested leasing (immediate from the definition
  `supplyRate (.leasing s) = supplyRate s`; a sanity check, not a deep fact).
* `rateAt_one_change`: n.º 9 — the rate is a function of the chargeability date alone (by
  construction: `rateAt` takes no other date).
* `gross_strictMono`, `gross_step`: with cent rounding, price-inclusive is strictly increasing in
  the base and moves by 1 or 2 cents per cent of base; `base_of_gross`: extracting the base
  (art. 16 n.º 13) from a VAT-inclusive price computed this way recovers it exactly;
  `gross_not_surjective`: but some VAT-inclusive prices (e.g. 0,03 € at 23 %) correspond to no
  cent-exact base, so n.º 13 extraction necessarily involves a rounding the statute leaves open.

## (3) Left out
Contents of lists I and II (categories are inputs), exemptions (art. 9 ff.), intra-EU rules,
the art. 16 n.º 2–12 special bases (other than n.º 2 h for leasing, which is a sum of rents),
and the actual regional rate values.
-/

namespace Law.IVA

/-- Category under art. 18 n.º 1. -/
inductive Category
  | listI     -- alínea a), lista I
  | listII    -- alínea b), lista II
  | other     -- alínea c), restantes
  deriving DecidableEq, Repr

/-- Rate table: three rates (mainland or a regional table under n.º 3). -/
structure RateTable where
  reduced : Int
  intermediate : Int
  normal : Int

/-- Source: DL 102/2008 [anexo4] art. 18 n.º 1 a), b), c) (vigor 2025-03-29): "a taxa de 6 %",
"a taxa de 13 %", "a taxa de 23 %". -/
def mainland : RateTable := ⟨6000, 13000, 23000⟩

/-- A table is well-formed if `0 ≤ reduced ≤ intermediate ≤ normal`. -/
def RateTable.ok (t : RateTable) : Prop :=
  0 ≤ t.reduced ∧ t.reduced ≤ t.intermediate ∧ t.intermediate ≤ t.normal

theorem mainland_ok : mainland.ok := by unfold RateTable.ok mainland; decide

def rateOf (t : RateTable) : Category → Int
  | .listI => t.reduced
  | .listII => t.intermediate
  | .other => t.normal

/-! ### n.º 4 a): bundles -/

/-- Maximum of a list of (non-negative) rates; `0` for the empty list. -/
def maxRate : List Int → Int
  | [] => 0
  | r :: rs => max r (maxRate rs)

/-- Source: DL 102/2008 [anexo4] art. 18 n.º 4 a) (vigor 2025-03-29): "a taxa aplicável ao valor
global das mercadorias é a que lhes corresponder ou, se lhes couberem taxas diferentes, a mais
elevada". -/
def bundleRate (t : RateTable) (cs : List Category) : Int := maxRate (cs.map (rateOf t))

/-- Literal two-clause version. -/
def bundleTextual (rs : List Int) : Int :=
  match rs with
  | [] => 0
  | r :: _ => if rs.all (· == r) then r else maxRate rs

theorem maxRate_ge {rs : List Int} {r : Int} (h : r ∈ rs) : r ≤ maxRate rs := by
  induction rs with
  | nil => simp at h
  | cons a rs ih =>
    simp only [List.mem_cons] at h
    simp only [maxRate]
    rcases h with rfl | h
    · omega
    · have := ih h; omega

theorem maxRate_mem {rs : List Int} (h : rs ≠ []) (hn : ∀ r ∈ rs, 0 ≤ r) : maxRate rs ∈ rs := by
  induction rs with
  | nil => exact absurd rfl h
  | cons a rs ih =>
    simp only [maxRate]
    cases rs with
    | nil => have := hn a (by simp); simp [maxRate]; omega
    | cons b rs' =>
      have := ih (by simp) (fun r hr => hn r (by simp [hr]))
      by_cases hab : a ≤ maxRate (b :: rs')
      · rw [Int.max_eq_right hab]; exact List.mem_cons_of_mem _ this
      · rw [Int.max_eq_left (by omega)]; exact List.mem_cons_self

theorem maxRate_le {rs : List Int} {m : Int} (h0 : 0 ≤ m) (h : ∀ r ∈ rs, r ≤ m) :
    maxRate rs ≤ m := by
  induction rs with
  | nil => simpa [maxRate]
  | cons a rs ih =>
    simp only [maxRate]
    have := h a (by simp)
    have := ih (fun r hr => h r (by simp [hr]))
    omega

theorem maxRate_perm {l₁ l₂ : List Int} (p : l₁.Perm l₂) : maxRate l₁ = maxRate l₂ := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [maxRate, ih]
  | swap x y l => simp only [maxRate]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- FINDING: the bundle rate is ≥ the rate of every component … -/
theorem bundleRate_ge (t : RateTable) {cs : List Category} {c : Category} (h : c ∈ cs) :
    rateOf t c ≤ bundleRate t cs :=
  maxRate_ge (List.mem_map_of_mem h)

/-- … is the rate of some component (nothing new is invented) … -/
theorem rateOf_nonneg (t : RateTable) (ht : t.ok) (c : Category) : 0 ≤ rateOf t c := by
  obtain ⟨h0, h1, h2⟩ := ht; cases c <;> simp [rateOf] <;> omega

theorem bundleRate_mem (t : RateTable) (ht : t.ok) {cs : List Category} (h : cs ≠ []) :
    ∃ c ∈ cs, bundleRate t cs = rateOf t c := by
  have := maxRate_mem (rs := cs.map (rateOf t)) (by simpa using h)
    (by intro r hr; obtain ⟨c, _, rfl⟩ := List.mem_map.1 hr; exact rateOf_nonneg t ht c)
  obtain ⟨c, hc, he⟩ := List.mem_map.1 this
  exact ⟨c, hc, he.symm⟩

/-- … and is order-independent. -/
theorem bundleRate_perm (t : RateTable) {cs ds : List Category} (p : cs.Perm ds) :
    bundleRate t cs = bundleRate t ds :=
  maxRate_perm (p.map _)

theorem bundleRate_append_comm (t : RateTable) (cs ds : List Category) :
    bundleRate t (cs ++ ds) = bundleRate t (ds ++ cs) :=
  bundleRate_perm t List.perm_append_comm

/-- FINDING: the literal two-clause text coincides with the maximum. -/
theorem bundle_textual_eq_max (rs : List Int) (hn : ∀ r ∈ rs, 0 ≤ r) :
    bundleTextual rs = maxRate rs := by
  cases rs with
  | nil => rfl
  | cons r rs =>
    simp only [bundleTextual]
    split
    · rename_i hall
      have hall' : ∀ x ∈ r :: rs, x = r := by
        intro x hx; have := List.all_eq_true.1 hall x hx; simpa using this
      have h1 := maxRate_ge (List.mem_cons_self (a := r) (l := rs))
      have h2 := maxRate_mem (rs := r :: rs) (by simp) hn
      have := hall' _ h2
      omega
    · rfl

/-- Category order. -/
def Category.rank : Category → Nat
  | .listI => 0 | .listII => 1 | .other => 2

def maxCat : List Category → Category
  | [] => .listI
  | c :: cs => if (maxCat cs).rank ≤ c.rank then c else maxCat cs

theorem rateOf_mono (t : RateTable) (ht : t.ok) {a b : Category} (h : a.rank ≤ b.rank) :
    rateOf t a ≤ rateOf t b := by
  obtain ⟨h0, h1, h2⟩ := ht
  cases a <;> cases b <;> simp [Category.rank, rateOf] at * <;> omega

/-- FINDING: for any well-formed (e.g. regional) table, the bundle rate is the rate of the highest
category, so which *class* of rate a bundle pays is region-independent. -/
theorem bundle_category_max (t : RateTable) (ht : t.ok) (cs : List Category) (h : cs ≠ []) :
    bundleRate t cs = rateOf t (maxCat cs) := by
  induction cs with
  | nil => exact absurd rfl h
  | cons c cs ih =>
    simp only [bundleRate, List.map, maxRate, maxCat] at *
    cases cs with
    | nil =>
      obtain ⟨h0, h1, h2⟩ := ht
      cases c <;> simp [maxRate, maxCat, Category.rank, rateOf] <;> omega
    | cons d ds =>
      rw [ih (by simp)]
      split
      · rename_i hr; have := rateOf_mono t ht hr; omega
      · rename_i hr; have := rateOf_mono t ht (show c.rank ≤ (maxCat (d :: ds)).rank by omega)
        omega

/-- VAT on separately priced goods: `Σ rateᵢ · priceᵢ` (10⁻⁵ cent). -/
def separateTax : List (Int × Int) → Int
  | [] => 0
  | (r, p) :: xs => r * p + separateTax xs

def totalPrice : List (Int × Int) → Int
  | [] => 0
  | (_, p) :: xs => p + totalPrice xs

/-- FINDING: with non-negative prices and rates, the n.º 4 a) VAT on the bundle
(`max rate × total value`) is never lower than the VAT on the same goods sold separately. -/
theorem bundle_tax_ge_separate (xs : List (Int × Int)) (hp : ∀ x ∈ xs, 0 ≤ x.2)
    (hr : ∀ x ∈ xs, 0 ≤ x.1) :
    separateTax xs ≤ maxRate (xs.map Prod.fst) * totalPrice xs := by
  have key : ∀ m, (∀ x ∈ xs, x.1 ≤ m) → separateTax xs ≤ m * totalPrice xs := by
    intro m hm
    induction xs with
    | nil => simp [separateTax, totalPrice]
    | cons x xs ih =>
      obtain ⟨r, p⟩ := x
      simp only [separateTax, totalPrice]
      have hrm : r ≤ m := hm (r, p) (by simp)
      have hp0 : 0 ≤ p := hp (r, p) (by simp)
      have h1 := Int.mul_le_mul_of_nonneg_right hrm hp0
      have h2 := ih (fun y hy => hp y (by simp [hy])) (fun y hy => hr y (by simp [hy]))
        (fun y hy => hm y (by simp [hy]))
      rw [Int.mul_add]; omega
  apply key
  intro x hx
  exact maxRate_ge (List.mem_map_of_mem hx)

/-- Separate sale at the same rate everywhere costs exactly the bundle VAT (no penalty when the
components share a rate). -/
theorem bundle_tax_eq_of_uniform (r : Int) (ps : List Int) :
    separateTax (ps.map (fun p => (r, p))) = r * totalPrice (ps.map (fun p => (r, p))) := by
  induction ps with
  | nil => simp [separateTax, totalPrice]
  | cons p ps ih => simp only [List.map, separateTax, totalPrice, ih, Int.mul_add]

/-! ### The supply-level rate: n.os 1, 2, 4, 5, 8, 10 -/

inductive Supply
  | goods (c : Category)                       -- n.º 1
  | bundleA (cs : List Category)               -- n.º 4 a)
  | bundleB (product : Category)               -- n.º 4 b): rate of the product "como tal"
  | art (marginScheme : Bool)                  -- n.º 2 (special legislation) / n.º 10
  | smallConsignmentImport (underlying : Supply)  -- n.º 8
  | leasing (underlying : Supply)              -- n.º 5

/-- Source: DL 102/2008 [anexo4] art. 18 n.os 1, 2, 4, 5, 8, 10 (vigor 2025-03-29).
n.º 8: "aplica-se a taxa referida na alínea c) do n.º 1, independentemente da sua natureza";
n.º 10: art objects under the margin scheme → "a taxa referida na alínea c) do n.º 1";
n.º 5: "o imposto é aplicado com a mesma taxa que seria aplicável no caso de transmissão dos bens
dados em locação financeira". -/
def supplyRate (t : RateTable) : Supply → Int
  | .goods c => rateOf t c
  | .bundleA cs => bundleRate t cs
  | .bundleB c => rateOf t c
  | .art ms => if ms then t.normal else t.reduced
  | .smallConsignmentImport _ => t.normal
  | .leasing s => supplyRate t s

/-- Reading where n.º 2 prevails over n.º 10 for art objects. -/
def artRateN2First (t : RateTable) (_marginScheme : Bool) : Int := t.reduced

/-- FINDING: n.º 2 and n.º 10 overlap on art objects sold under the margin scheme and, with the
mainland table, prescribe 6 % vs 23 %; the order of precedence is outcome-determinative. -/
theorem art_conflict : artRateN2First mainland true ≠ supplyRate mainland (.art true) := by decide

/-- No empty bundles. -/
def Supply.wf : Supply → Prop
  | .bundleA cs => cs ≠ []
  | .smallConsignmentImport s => s.wf
  | .leasing s => s.wf
  | _ => True

/-- Every (well-formed) supply is taxed at one of the three rates of the table. -/
theorem supplyRate_mem_table (t : RateTable) (ht : t.ok) (s : Supply) (hs : s.wf) :
    supplyRate t s = t.reduced ∨ supplyRate t s = t.intermediate ∨ supplyRate t s = t.normal := by
  induction s with
  | goods c => cases c <;> simp [supplyRate, rateOf]
  | bundleA cs =>
    obtain ⟨c, _, hc⟩ := bundleRate_mem t ht (show cs ≠ [] from hs)
    simp only [supplyRate, hc]; cases c <;> simp [rateOf]
  | bundleB c => cases c <;> simp [supplyRate, rateOf]
  | art ms => cases ms <;> simp [supplyRate]
  | smallConsignmentImport _ _ => simp [supplyRate]
  | leasing s ih => exact ih hs

/-- No rule of art. 18 ever exceeds the normal rate. -/
theorem supplyRate_le_normal (t : RateTable) (ht : t.ok) (s : Supply) (hs : s.wf) :
    supplyRate t s ≤ t.normal := by
  obtain ⟨h0, h1, h2⟩ := ht
  rcases supplyRate_mem_table t ⟨h0, h1, h2⟩ s hs with h | h | h <;> omega

/-- n.º 8 never lowers the rate of an import ("independentemente da sua natureza"). -/
theorem smallConsignment_ge (t : RateTable) (ht : t.ok) (s : Supply) (hs : s.wf) :
    supplyRate t s ≤ supplyRate t (.smallConsignmentImport s) :=
  supplyRate_le_normal t ht s hs

/-- n.º 5: leasing is transparent, however deeply nested (e.g. sub-leasing structures). -/
theorem leasing_transparent (t : RateTable) (s : Supply) (n : Nat) :
    supplyRate t (Nat.repeat Supply.leasing n s) = supplyRate t s := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Nat.repeat, supplyRate, ih]

/-- Leasing a bundle is taxed at least at the rate of each component (n.º 5 then n.º 4 a)). -/
theorem leasing_bundle (t : RateTable) (cs : List Category) (c : Category) (h : c ∈ cs) :
    rateOf t c ≤ supplyRate t (.leasing (.bundleA cs)) := bundleRate_ge t h

/-- n.º 4 b) can yield a lower rate than n.º 4 a) on the same inputs (e.g. ingredients in the
normal rate transformed into a list II product). -/
theorem bundle_b_can_be_lower :
    supplyRate mainland (.bundleB .listII) < supplyRate mainland (.bundleA [.other, .listI]) := by
  decide

/-! ### n.º 9: rate at chargeability -/

/-- A rate history: `(start date, table)` in chronological order. -/
def rateAt (h : List (Date × RateTable)) (default : RateTable) (e : Date) : RateTable :=
  h.foldl (fun acc st => if st.1 ≤ e then st.2 else acc) default

/-- Source: DL 102/2008 [anexo4] art. 18 n.º 9 (vigor 2025-03-29): "A taxa aplicável é a que
vigora no momento em que o imposto se torna exigível."  With one change at date `c`, the rate
depends only on whether the chargeability date `e` is before `c`, whatever the supply date. -/
theorem rateAt_one_change (c0 c : Date) (t0 t1 : RateTable) (e : Date) (he : c0 ≤ e) :
    rateAt [(c0, t0), (c, t1)] t0 e = if c ≤ e then t1 else t0 := by
  simp [rateAt, he]

/-! ### Price-inclusive / exclusive (art. 16 n.º 1 and n.º 13) -/

/-- VAT on base `b` cents at rate `r` (milli-percent), rounded half-up to the cent. -/
def vat (b r : Int) : Int := (b * r + 50000) / 100000

/-- VAT-inclusive price. -/
def gross (b r : Int) : Int := b + vat b r

/-- Source: DL 102/2008 [anexo4] art. 16 n.º 13 (vigor 2019-01-01), which concerns multi-purpose
vouchers: "a contraprestação paga, quando da cessão do vale, … deduzido do montante do imposto
devido": base = P · 100 / (100 + rate), rounded half-up to the cent (our choice). -/
def baseOf (p r : Int) : Int := (p * 100000 + (100000 + r) / 2) / (100000 + r)

theorem vat_step (b r : Int) (h0 : 0 ≤ r) (h1 : r ≤ 100000) :
    vat b r ≤ vat (b + 1) r ∧ vat (b + 1) r ≤ vat b r + 1 := by
  unfold vat
  rw [Int.add_mul, Int.one_mul]
  omega

/-- Price-inclusive moves by 1 or 2 cents for each cent of base (rates up to 100 %). -/
theorem gross_step (b r : Int) (h0 : 0 ≤ r) (h1 : r ≤ 100000) :
    gross b r + 1 ≤ gross (b + 1) r ∧ gross (b + 1) r ≤ gross b r + 2 := by
  have := vat_step b r h0 h1; unfold gross; omega

theorem gross_strictMono (r : Int) (h0 : 0 ≤ r) (h1 : r ≤ 100000) (b c : Int) (h : b < c) :
    gross b r < gross c r := by
  have key : ∀ n : Nat, gross b r + n ≤ gross (b + n) r := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have := (gross_step (b + n) r h0 h1).1
      have e : b + ((n + 1 : Nat) : Int) = b + n + 1 := by omega
      rw [e]; omega
  have := key (c - b).toNat
  have e : b + ((c - b).toNat : Int) = c := by omega
  rw [e] at this; omega

/-- FINDING: extracting the base from a VAT-inclusive price (n.º 13 method) recovers the original base
exactly, for every base and every rate `0 ≤ r`. -/
theorem base_of_gross (b r : Int) (h0 : 0 ≤ r) : baseOf (gross b r) r = b := by
  unfold baseOf gross vat
  have hN : 0 < 100000 + r := by omega
  have hbr : b * (100000 + r) = 100000 * b + b * r := by
    rw [Int.mul_add, Int.mul_comm b 100000]
  rw [Int.ediv_eq_iff_of_pos hN]
  rw [Int.add_mul]
  constructor
  · have := Int.emod_nonneg (b * r + 50000) (show (100000 : Int) ≠ 0 by decide)
    have := Int.emod_lt_of_pos (b * r + 50000) (show (0 : Int) < 100000 by decide)
    have := Int.ediv_add_emod (b * r + 50000) 100000
    omega
  · have := Int.emod_nonneg (b * r + 50000) (show (100000 : Int) ≠ 0 by decide)
    have := Int.ediv_add_emod (b * r + 50000) 100000
    by_cases hr : r = 0
    · subst hr; simp at *
    · omega

/-- FINDING: not every VAT-inclusive price has a cent-exact base: at 23 % no base yields 0,03 €. -/
theorem gross_not_surjective : ∀ b : Int, gross b 23000 ≠ 3 := by
  intro b hb
  have h2 : gross 2 23000 = 2 := by decide
  have h3 : gross 3 23000 = 4 := by decide
  by_cases h : b ≤ 2
  · rcases Int.lt_or_eq_of_le h with h | h
    · have := gross_strictMono 23000 (by decide) (by decide) b 2 h; omega
    · subst h; omega
  · rcases Int.lt_or_eq_of_le (show 3 ≤ b by omega) with h' | h'
    · have := gross_strictMono 23000 (by decide) (by decide) 3 b h'; omega
    · subst h'; omega

/-- … and extracting then re-adding VAT does not return the advertised price. -/
example : gross (baseOf 3 23000) 23000 ≠ 3 := by decide

-- 100,00 € + 23 % = 123,00 €; and back.
example : gross 10000 23000 = 12300 ∧ baseOf 12300 23000 = 10000 := by decide

end Law.IVA
