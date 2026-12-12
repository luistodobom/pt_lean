import Law.Common

/-!
# Código Civil — direitos reais (usucapião, acessão, servidões, propriedade horizontal) and
# contratos (compra e venda, arrendamento urbano) + NRAU (Lei 6/2006) arithmetic

## What is formalized (text read from `data/dre.sqlite3`)
`DL 47344/1966 [anexo]` (Código Civil):
* Usucapião: arts. 1260.º n.ºs 2–3 (presumption of good faith; violence ⇒ bad faith), 1294.º a)–b),
  1295.º n.ºs 1–2, 1296.º, 1297.º (immovables), 1298.º a)–b), 1299.º, 1300.º n.ºs 1–2 (movables);
  art. 1569.º n.º 1 b) (extinction of servidões by 20 years of non-use).
* Acessão: art. 1340.º n.ºs 1–3 (works in good faith on another's land).
* Propriedade horizontal: arts. 1418.º n.º 1 (permilagem), 1419.º n.º 2 (< 1/10 dissent),
  1422.º n.º 3 (2/3 of value), 1424.º n.ºs 1, 4 (expense shares; lifts), 1425.º n.ºs 1–3
  (innovations), 1428.º n.º 1 (destruction ≥ 3/4), 1430.º n.º 2 (votes = whole units of the
  permilage), 1431.º n.º 2 (25 % to convene), 1432.º n.ºs 5–6 (majorities, second convocation),
  1434.º n.º 2 (penalties ≤ 1/4 of rendimento colectável).
* Compra e venda: arts. 887.º, 888.º n.ºs 1–2, 916.º n.ºs 2–3, 917.º, 921.º n.ºs 2–4, 929.º,
  934.º, 935.º.
* Locação / arrendamento urbano: arts. 1025.º, 1041.º n.ºs 1–2, 1045.º, 1054.º n.º 2, 1055.º n.º 1,
  1076.º, 1077.º n.º 2 d), 1083.º n.ºs 3–4, 1085.º n.º 2, 1094.º n.º 3, 1095.º n.º 2,
  1096.º n.º 1, 1097.º n.ºs 1, 3, 1098.º n.ºs 1, 3, 1100.º n.º 1, 1101.º c), 1102.º n.º 1,
  1103.º n.ºs 1, 6 a), 9, 10, 1104.º, 1110.º n.ºs 3–4.
`Lei 6/2006 [decreto]` (NRAU): arts. 25.º (rounding up to the cent), 31.º n.º 8, 33.º n.ºs 5 a), 6, 10,
  37.º, 51.º n.º 5 (microempresa), 54.º n.º 1.

Units: years / months / days as `Nat`; money in cents (`Nat`, non-negative). Calendar lengths that
the statute leaves to the calendar ("três meses", "seis meses", "um ano", "seis anos" counted
backwards from a term) are **parameters** (`Cal`) constrained to their possible Gregorian ranges.

## FINDINGS
Usucapião
* `immPeriod_bf_eq`: bad faith costs *exactly* 5 extra years in every immovable registration class
  (1294: 10→15, 1295: 5→10, 1296: 15→20).
* `title_useful_iff` (peaceful public possession, `c ≤ s`): registering the acquisition title (1294) shortens usucapião versus no
  registration (1296) **iff** it is registered less than 5 years after possession began — the same
  threshold in good and bad faith. `merePosse_useful_iff`: registering mere possession (1295)
  helps iff done less than 10 years after possession began (again faith-independent; combined
  with 1295 n.º 2 the useful window is registration in [s+5, s+10)).
* `merePosse_never_faster`, `merePosse_best_eq_title`: because 1295 n.º 2 only allows registering
  mere possession after ≥ 5 years of it, the "5-year" route of 1295 n.º 1 a) is never faster in total
  possession time than a title registered at the start (1294), and in the best case ties exactly
  (10 / 15 years from the start of possession).
* `regMov_unregistered_slowest`: an *unregistered* movable subject to registration (1298 b), 10 years)
  is always slower than any movable not subject to registration (1299, ≤ 6 years), even with title
  and good faith.
* `thirdParty_delay_le_one`, `thirdParty_binds_iff`: for a good-faith third party (1300 n.º 2) the
  violence of a predecessor can delay usucapião of a movable *not subject to registration* (1299)
  by at most one year (for registrable movables, 1298, the comparison is not modelled), and n.º 2 matters iff the
  violence/occultness lasts more than one year after the third party's possession began.
* `nonUse_ge_usucapiao`: 1569 b)'s 20 years of non-use equals the longest usucapião period.
Acessão
* `total_reading_n3_dead`, `increment_reading_all_reachable`: in 1340.º n.º 1 the comparison
  must be "value added vs. prior value" (works win iff v₁ > 2·v₀); reading "total value after vs
  before" makes n.º 3 (owner keeps works and pays their value) apply only to value-*destroying*
  works, which contradicts its own indemnity clause.
Arrendamento
* `landlord_notice_le_third`, `general_notice_le_third_iff`: the 1097 table never demands more than
  ⅓ of the period (its own d) envelope); the 1055 table violates this for a 89-day "três meses".
* `landlord_nonmono_iff`, `tenant_nonmono_iff`, `general_nonmono_iff`: **non-monotone notice**:
  because alínea d) is "⅓ of the period", a contract just below six months needs *more* notice than
  a six-month one (60⅓ > 60 days) iff the six months span ≥ 182 days (i.e. for every six-month
  span except those of exactly 181 days); for 1055 the same happens at three months iff they span 92 days.
* `landlord_cliff_oneY`, `landlord_cliff_sixY`: the landlord's notice doubles at 1 and 6 years.
* `t1100_readings_differ_iff`: 1100.º n.º 1 a) ("um ano ou mais") and b) ("até um ano") overlap
  exactly at one year of effective duration; nowhere else.
* `denuncia1103_earliest`: justified denúncia takes effect at max(t + 6 months, start + 2 years).
* `opposition_min_three_years`, `n3_redundant_iff`: 1097 n.º 3 guarantees 3 years and is
  redundant exactly for initial terms ≥ 3 years.
* `nonhab_R1_nonmono`, `nonhab_R2_mono`: for non-housing leases (1110 n.º 4) the reading "the
  renewal happens" (end = d + max(d,5y) for d < 5y) makes a 59-month lease last 119 months but a
  60-month lease only 60 — a cliff; the reading modelled on 1097 n.º 3 ("effective after 5 years")
  is monotone.
* `ground4_total_delay`, `ground4_without_ground3`, `ground3_without_ground4`: 1083 n.ºs 3 and 4
  are independent grounds; n.º 4 needs ≥ 45 days of cumulative delay and can be met with exactly
  45 (five 9-day delays) without any single delay reaching the three months of n.º 3. (The list of
  delays is taken to be the rents of one 12-month window; that window is not itself modelled.)
* `obras_floor_binds_iff`: the VPT floor of 1103 n.º 6 a) binds iff annual rent < VPT/15.
* `update_twice_ge`: rounding up each annual update (NRAU art. 25) never yields less than rounding
  the compounded update once.
NRAU art. 33
* `ind33A_mono`, `ind33B_not_mono`: the "respetivamente" in 33 n.º 6 must pair 10 % → double,
  20 % → +50 %; the swapped pairing would make the indemnity *decrease* when the tenant's offer
  approaches the landlord's.  `ind33A_cliff`: at 90 % of the landlord's proposal one extra cent in
  the tenant's offer raises the indemnity by 28,5 monthly (landlord) rents + 45 cents.
* `micro_readings_agree`: the three readings of "não ultrapasse dois dos três limites" (51 n.º 5)
  coincide.
Propriedade horizontal
* `floorShares_le`, `floorShares_deficit`: cent-floored permilage shares (1424 n.º 1) never exceed
  the expense and lose < 1 cent per fraction.  `lift_share_ge`, `lift_share_ge_floor`: under 1424 n.º 4 a served fraction
  never pays less than under the general rule.
* `votes_deficit`, `vote_value_majority_differ`: 1430 n.º 2 (whole units only) loses < 1 vote per
  fraction, and a coalition holding 50,98 % of the value can fail to have a majority of votes.
* `approve2_gt_eighth`, `approve2_tight`: at a second convocation (1432 n.º 6) a deliberation can
  pass with just over 1/8 of the building's value — and no less.
* `r1425_chain`, `r1425_1_strict_1422`: 1425 n.º 1 ⇒ n.º 2 ⇒ n.º 3, and 1425 n.º 1 is strictly
  stronger than 1422 n.º 3 (headcount).
Compra e venda
* `price888_close`, `price888_cliff`: under 888.º the price deviates from proportional by at most
  5 % *of the declared price*, but at the 5 % threshold the whole difference (not only the excess) becomes due — a cliff
  of P/20.
* `installment934_iff`: with equal installments, 934.º protects the buyer iff there are ≥ 8.
* `defect_window_movable`, `defect_window_immovable`: anulação action for defects (916–917) is
  dead at most two "seis meses" spans (movables; ≤ 368 days in the model, which uses one fixed
  length for every "seis meses") / 5·oneY + sixM days (immovables; "cinco anos" modelled as 5 × "um
  ano") after delivery.

## Left out
Procedural parts (1084 n.º 1, NRAU 14–15-T), transmission by death (1106–1107, NRAU 57) beyond
dates, the RABC / RMNA definitions (parameters, out of the DB), the revoked art. 35 n.º 2 a)–b) NRAU
formulas (still cross-referenced by arts. 26 n.º 4 b), 33 n.º 5 b), 54 n.ºs 2, 6 c): the referenced
alíneas no longer exist in the text in force — a dangling reference noted here, not formalized),
servidões legais other than extinction periods, compropriedade (1403–1413), 1083 n.º 6 (registered
letter after the third delay), 1428 n.º 2 (reconstruction).
-/

namespace Law.Civil.ReaisContratos

/-! ## 1. Usucapião of immovables (arts. 1260, 1294–1297) -/

/-- Registration situation of an immovable possessor. -/
inductive Reg where
  | title      -- título de aquisição registado (1294)
  | merePosse  -- registo da mera posse (1295)
  | none       -- sem registo (1296)
  deriving DecidableEq, Repr

/-- Usucapião period in years for immovables.
Source: DL 47344/1966 [anexo] art. 1294 a)-b) (vigor 1900-01-01);
art. 1295 n.º 1 a)-b) (vigor 2002-01-01); art. 1296 (vigor 1900-01-01). -/
def immPeriod : Reg → Bool → Nat
  | .title, true => 10 | .title, false => 15
  | .merePosse, true => 5 | .merePosse, false => 10
  | .none, true => 15 | .none, false => 20

/-- Good faith presumption: titled possession presumed in good faith, untitled in bad faith;
violent possession always in bad faith.
Source: DL 47344/1966 [anexo] art. 1260 n.º 2, n.º 3 (vigor 1900-01-01). -/
def presumedGF (titled violent : Bool) : Bool := titled && !violent

/-- Start of the count: from registration (1294, 1295) or from the start of possession (1296),
but never before violence / occultness ceases (1297).
Source: DL 47344/1966 [anexo] art. 1294, 1295 n.º 1, 1297 (vigor 1900-01-01). -/
def countStart : Reg → Nat → Nat → Nat → Nat
  | .none, s, _, c => max s c
  | _, s, r, c => max (max s r) c

/-- Year in which usucapião is completed: `s` start of possession, `r` registration year,
`c` year violence/occultness ceases (`c ≤ s` if none). -/
def immAcq (reg : Reg) (gf : Bool) (s r c : Nat) : Nat := countStart reg s r c + immPeriod reg gf

/-- Mere possession can only be registered after ≥ 5 years of peaceful public possession.
Source: DL 47344/1966 [anexo] art. 1295 n.º 2 (vigor 2002-01-01). -/
def merePosseRegistrable (s c r : Nat) : Prop := max s c + 5 ≤ r

theorem immPeriod_gf_le (r : Reg) : immPeriod r true ≤ immPeriod r false := by
  cases r <;> decide

theorem immPeriod_bf_eq (r : Reg) : immPeriod r false = immPeriod r true + 5 := by
  cases r <;> decide

theorem immPeriod_le_20 (r : Reg) (gf : Bool) : immPeriod r gf ≤ 20 := by
  cases r <;> cases gf <;> decide

/-- Violence never helps: a violent possessor is presumed in bad faith. -/
theorem violent_bad_faith (titled : Bool) : presumedGF titled true = false := by
  cases titled <;> rfl

theorem immAcq_mono_gf (reg : Reg) (s r c : Nat) :
    immAcq reg true s r c ≤ immAcq reg false s r c := by
  have := immPeriod_gf_le reg
  simp only [immAcq]; omega

theorem immAcq_mono_violence (reg : Reg) (gf : Bool) (s r c c' : Nat) (h : c ≤ c') :
    immAcq reg gf s r c ≤ immAcq reg gf s r c' := by
  cases reg <;> simp only [immAcq, countStart] <;> omega

/-- Registering the title helps (versus no registration) iff done < 5 years after possession began.
Assumes peaceful public possession (`c ≤ s`, no 1297 delay). -/
theorem title_useful_iff (gf : Bool) (s r c : Nat) (hc : c ≤ s) :
    immAcq .title gf s r c < immAcq .none gf s r c ↔ r < s + 5 := by
  cases gf <;> simp only [immAcq, countStart, immPeriod] <;> omega

/-- Registering mere possession helps iff done < 10 years after possession began (assumes `c ≤ s`;
1295 n.º 2 is not imposed here — with it the useful window is `s + 5 ≤ r < s + 10`). -/
theorem merePosse_useful_iff (gf : Bool) (s r c : Nat) (hc : c ≤ s) :
    immAcq .merePosse gf s r c < immAcq .none gf s r c ↔ r < s + 10 := by
  cases gf <;> simp only [immAcq, countStart, immPeriod] <;> omega

/-- The 1295 route is never faster than a title registered when possession began. -/
theorem merePosse_never_faster (gf : Bool) (s r c : Nat) (h : merePosseRegistrable s c r) :
    immAcq .title gf s s c ≤ immAcq .merePosse gf s r c := by
  unfold merePosseRegistrable at h
  cases gf <;> simp only [immAcq, countStart, immPeriod] <;> omega

theorem merePosse_best_eq_title (gf : Bool) (s : Nat) :
    immAcq .merePosse gf s (s + 5) s = immAcq .title gf s s s := by
  cases gf <;> simp only [immAcq, countStart, immPeriod] <;> omega

/-! ## 2. Usucapião of movables (arts. 1298–1300) and servidões (1569) -/

/-- Movables subject to registration.
Source: DL 47344/1966 [anexo] art. 1298 a)-b) (vigor 1900-01-01). -/
def regMovPeriod (titleReg gf : Bool) : Nat := if titleReg then (if gf then 2 else 4) else 10

/-- Movables not subject to registration.
Source: DL 47344/1966 [anexo] art. 1299 (vigor 1900-01-01). -/
def unregMovPeriod (titled gf : Bool) : Nat := if titled && gf then 3 else 6

/-- Good-faith third party who received the thing before violence/occultness ceased: 1297 (via
1300 n.º 1) or, alternatively, 4 / 7 years from the constitution of his possession.
Modelling choice: only movables *not* subject to registration (1299 periods) are modelled; for a
registrable movable (1298) the n.º 2 alternative can differ from the ordinary period by more than
one year (e.g. 1298 a) good faith: 2 vs 4 years).
Source: DL 47344/1966 [anexo] art. 1300 n.º 1, n.º 2 (vigor 1900-01-01). -/
def thirdPartyAcq (titled : Bool) (s c : Nat) : Nat :=
  min (max s c + unregMovPeriod titled true) (s + if titled then 4 else 7)

/-- Non-use period extinguishing a servidão.
Source: DL 47344/1966 [anexo] art. 1569 n.º 1 b) (vigor 1900-01-01). -/
def nonUseYears : Nat := 20

theorem regMov_unregistered_slowest (gf titled gf' : Bool) :
    unregMovPeriod titled gf' < regMovPeriod false gf := by
  cases titled <;> cases gf' <;> simp [unregMovPeriod, regMovPeriod]

theorem regMov_gf_le (t : Bool) : regMovPeriod t true ≤ regMovPeriod t false := by
  cases t <;> decide

theorem movable_lt_immovable (gf : Bool) :
    regMovPeriod true gf < immPeriod .title gf ∧ regMovPeriod false gf < immPeriod .none gf ∧
    unregMovPeriod true gf < immPeriod .title gf ∧ unregMovPeriod false gf < immPeriod .none gf := by
  cases gf <;> decide

theorem thirdParty_delay_le_one (titled : Bool) (s c : Nat) :
    thirdPartyAcq titled s c ≤ s + unregMovPeriod titled true + 1 := by
  cases titled <;> simp [thirdPartyAcq, unregMovPeriod] <;> omega

theorem thirdParty_binds_iff (titled : Bool) (s c : Nat) :
    thirdPartyAcq titled s c < max s c + unregMovPeriod titled true ↔ s + 1 < c := by
  cases titled <;> simp [thirdPartyAcq, unregMovPeriod] <;> omega

theorem nonUse_ge_usucapiao (r : Reg) (gf : Bool) :
    immPeriod r gf ≤ nonUseYears ∧ ∃ r' gf', immPeriod r' gf' = nonUseYears :=
  ⟨immPeriod_le_20 r gf, .none, false, rfl⟩

/-! ## 3. Acessão industrial imobiliária (art. 1340) -/

inductive Out1340 where | builderAcquires | licitacao | ownerKeeps
  deriving DecidableEq, Repr

/-- Reading I (increment): compare the value the works added (`v1 - v0`) with the prior value `v0`.
Source: DL 47344/1966 [anexo] art. 1340 n.ºs 1-3 (vigor 1900-01-01). -/
def out1340I (v0 v1 : Nat) : Out1340 :=
  if v1 - v0 > v0 then .builderAcquires else if v1 - v0 = v0 then .licitacao else .ownerKeeps

/-- Reading T (total): compare the total value after with the value before. -/
def out1340T (v0 v1 : Nat) : Out1340 :=
  if v1 > v0 then .builderAcquires else if v1 = v0 then .licitacao else .ownerKeeps

theorem increment_builder_iff (v0 v1 : Nat) :
    out1340I v0 v1 = .builderAcquires ↔ 2 * v0 < v1 := by
  unfold out1340I; split <;> (try split) <;> simp <;> omega

/-- Under reading T, n.º 3 is dead for works that do not destroy value. -/
theorem total_reading_n3_dead (v0 v1 : Nat) (h : v0 ≤ v1) : out1340T v0 v1 ≠ .ownerKeeps := by
  unfold out1340T; split <;> (try split) <;> simp_all <;> omega

/-- Under reading I all three outcomes arise for value-*adding* works (`v1 > v0`), whenever the
prior value is at least 2 units (with `v0 = 1` there is no integer strictly between `v0` and `2·v0`). -/
theorem increment_reading_all_reachable (v0 : Nat) (h : 2 ≤ v0) :
    out1340I v0 (3 * v0) = .builderAcquires ∧ out1340I v0 (2 * v0) = .licitacao ∧
    out1340I v0 (v0 + 1) = .ownerKeeps := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold out1340I <;> split <;> (try split) <;> simp_all <;> omega

/-! ## 4. Locação and arrendamento urbano: durations and renewals -/

/-- Max duration of any lease (months). Source: DL 47344/1966 [anexo] art. 1025 (vigor 1900-01-01). -/
def clamp1025 (d : Nat) : Nat := min d 360

/-- Prazo certo for housing clamped to [1, 30] years (no minimum for special/transitory purposes).
Source: DL 47344/1966 [anexo] art. 1095 n.º 2, n.º 3 (vigor 2024-01-01). -/
def clamp1095 (special : Bool) (d : Nat) : Nat := if special then min d 360 else min (max d 12) 360

/-- Default duration (months). Source: DL 47344/1966 [anexo] art. 1094 n.º 3 (vigor 2017-06-15);
art. 1110 n.º 2 (vigor 2019-02-13). -/
def default1094 : Nat := 60

/-- Renewal period, housing: equal duration or 3 years if shorter.
Source: DL 47344/1966 [anexo] art. 1096 n.º 1 (vigor 2019-02-13). -/
def renewal1096 (d : Nat) : Nat := max d 36

/-- Renewal period, non-housing: equal duration or 5 years if shorter.
Source: DL 47344/1966 [anexo] art. 1110 n.º 3 (vigor 2019-02-13). -/
def renewal1110 (d : Nat) : Nat := max d 60

/-- Renewal period, general locação: equal, but only one year if longer.
Source: DL 47344/1966 [anexo] art. 1054 n.º 2 (vigor 2012-11-12). -/
def renewal1054 (d : Nat) : Nat := min d 12

theorem clamp1095_compatible_1025 (s : Bool) (d : Nat) :
    clamp1025 (clamp1095 s d) = clamp1095 s d ∧ clamp1095 s d ≤ clamp1025 (max d 12) := by
  cases s <;> simp [clamp1025, clamp1095] <;> omega

theorem renewal_hierarchy (d : Nat) :
    renewal1054 d ≤ 12 ∧ 36 ≤ renewal1096 d ∧ renewal1096 d ≤ renewal1110 d := by
  simp [renewal1054, renewal1096, renewal1110]; omega

/-- End (months from celebration) when the landlord opposes the first renewal of a housing lease.
Source: DL 47344/1966 [anexo] art. 1097 n.º 3 (vigor 2019-02-13). -/
def endOnOpposition1097 (d : Nat) : Nat := max d 36

theorem opposition_min_three_years (d : Nat) : 36 ≤ endOnOpposition1097 d :=
  Nat.le_max_right _ _

theorem n3_redundant_iff (d : Nat) : endOnOpposition1097 d = d ↔ 36 ≤ d := by
  simp [endOnOpposition1097]; omega

/-- Non-housing, reading R1: in the first five years the landlord cannot oppose, so the lease
renews (1110 n.º 3) and the earliest landlord-forced end is `d + max d 60`.
Source: DL 47344/1966 [anexo] art. 1110 n.ºs 3-4 (vigor 2019-02-13). -/
def nonhabEndR1 (d : Nat) : Nat := if 60 ≤ d then d else d + renewal1110 d

/-- Reading R2 (by analogy with 1097 n.º 3): opposition only produces effects after 5 years. -/
def nonhabEndR2 (d : Nat) : Nat := max d 60

theorem nonhab_R1_nonmono : nonhabEndR1 59 = 119 ∧ nonhabEndR1 60 = 60 := by decide

theorem nonhab_R1_cliff (d : Nat) (h : d < 60) : nonhabEndR1 (d + 1) < nonhabEndR1 d ↔ d = 59 := by
  simp [nonhabEndR1, renewal1110]; split <;> split <;> omega

theorem nonhab_R2_mono (d d' : Nat) (h : d ≤ d') : nonhabEndR2 d ≤ nonhabEndR2 d' := by
  simp [nonhabEndR2]; omega

/-! ## 5. Notice periods (arts. 1055, 1097, 1098, 1100) -/

/-- Calendar lengths, in days, of "três meses", "seis meses", "um ano", "seis anos". -/
structure Cal where
  threeM : Nat
  sixM : Nat
  oneY : Nat
  sixY : Nat

def Cal.ok (c : Cal) : Prop :=
  89 ≤ c.threeM ∧ c.threeM ≤ 92 ∧ 181 ≤ c.sixM ∧ c.sixM ≤ 184 ∧
  365 ≤ c.oneY ∧ c.oneY ≤ 366 ∧ 2191 ≤ c.sixY ∧ c.sixY ≤ 2192

/-- Landlord's opposition notice, in *thirds of a day*, for a period of `d` days.
Source: DL 47344/1966 [anexo] art. 1097 n.º 1 a)-d) (vigor 2019-02-13). -/
def landlord1097 (c : Cal) (d : Nat) : Nat :=
  if c.sixY ≤ d then 3 * 240 else if c.oneY ≤ d then 3 * 120 else if c.sixM ≤ d then 3 * 60 else d

/-- Tenant's opposition notice (thirds of a day).
Source: DL 47344/1966 [anexo] art. 1098 n.º 1 a)-d) (vigor 2019-02-13). -/
def tenant1098 (c : Cal) (d : Nat) : Nat :=
  if c.sixY ≤ d then 3 * 120 else if c.oneY ≤ d then 3 * 90 else if c.sixM ≤ d then 3 * 60 else d

/-- General locação opposition notice (thirds of a day).
Source: DL 47344/1966 [anexo] art. 1055 n.º 1 a)-d) (vigor 2012-11-12). -/
def general1055 (c : Cal) (d : Nat) : Nat :=
  if c.sixY ≤ d then 3 * 120 else if c.oneY ≤ d then 3 * 60 else if c.threeM ≤ d then 3 * 30 else d

theorem tenant_le_landlord (c : Cal) (d : Nat) : tenant1098 c d ≤ landlord1097 c d := by
  simp only [tenant1098, landlord1097]; split <;> (try split) <;> (try split) <;> omega

theorem landlord_minus_tenant (c : Cal) (d : Nat) :
    landlord1097 c d - tenant1098 c d =
      if c.sixY ≤ d then 3 * 120 else if c.oneY ≤ d then 3 * 30 else 0 := by
  simp only [tenant1098, landlord1097]; split <;> (try split) <;> (try split) <;> omega

theorem landlord_notice_le_third (c : Cal) (h : c.ok) (d : Nat) : landlord1097 c d ≤ d := by
  unfold Cal.ok at h
  simp only [landlord1097]; split <;> (try split) <;> (try split) <;> omega

theorem tenant_notice_le_third (c : Cal) (h : c.ok) (d : Nat) : tenant1098 c d ≤ d :=
  Nat.le_trans (tenant_le_landlord c d) (landlord_notice_le_third c h d)

theorem general_notice_le_third_iff (c : Cal) (h : c.ok) :
    (∀ d, general1055 c d ≤ d) ↔ 90 ≤ c.threeM := by
  unfold Cal.ok at h
  constructor
  · intro H; have := H c.threeM; simp only [general1055] at this
    split at this <;> (try split at this) <;> (try split at this) <;> omega
  · intro h' d; simp only [general1055]; split <;> (try split) <;> (try split) <;> omega

theorem landlord_nonmono_iff (c : Cal) (h : c.ok) :
    (∃ d, d < c.sixM ∧ landlord1097 c c.sixM < landlord1097 c d) ↔ 182 ≤ c.sixM := by
  unfold Cal.ok at h
  constructor
  · rintro ⟨d, hd, hlt⟩; simp only [landlord1097] at hlt
    split at hlt <;> (try split at hlt) <;> (try split at hlt) <;>
      (try split at hlt) <;> (try split at hlt) <;> (try split at hlt) <;> omega
  · intro h'; refine ⟨c.sixM - 1, by omega, ?_⟩; simp only [landlord1097]
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem tenant_nonmono_iff (c : Cal) (h : c.ok) :
    (∃ d, d < c.sixM ∧ tenant1098 c c.sixM < tenant1098 c d) ↔ 182 ≤ c.sixM := by
  unfold Cal.ok at h
  constructor
  · rintro ⟨d, hd, hlt⟩; simp only [tenant1098] at hlt
    split at hlt <;> (try split at hlt) <;> (try split at hlt) <;>
      (try split at hlt) <;> (try split at hlt) <;> (try split at hlt) <;> omega
  · intro h'; refine ⟨c.sixM - 1, by omega, ?_⟩; simp only [tenant1098]
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem general_nonmono_iff (c : Cal) (h : c.ok) :
    (∃ d, d < c.threeM ∧ general1055 c c.threeM < general1055 c d) ↔ 92 ≤ c.threeM := by
  unfold Cal.ok at h
  constructor
  · rintro ⟨d, hd, hlt⟩; simp only [general1055] at hlt
    split at hlt <;> (try split at hlt) <;> (try split at hlt) <;>
      (try split at hlt) <;> (try split at hlt) <;> (try split at hlt) <;> omega
  · intro h'; refine ⟨c.threeM - 1, by omega, ?_⟩; simp only [general1055]
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem landlord_mono_above_sixM (c : Cal) (d d' : Nat) (h1 : c.sixM ≤ d) (h2 : d ≤ d') :
    landlord1097 c d ≤ landlord1097 c d' := by
  simp only [landlord1097]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem landlord_cliff_oneY (c : Cal) (h : c.ok) :
    landlord1097 c c.oneY = 2 * landlord1097 c (c.oneY - 1) := by
  unfold Cal.ok at h
  simp only [landlord1097]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem landlord_cliff_sixY (c : Cal) (h : c.ok) :
    landlord1097 c c.sixY = 2 * landlord1097 c (c.sixY - 1) := by
  unfold Cal.ok at h
  simp only [landlord1097]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Tenant's denúncia of an open-ended lease, notice in days, reading A (n.º 1 a) prevails at
exactly one year). Source: DL 47344/1966 [anexo] art. 1100 n.º 1 a)-b) (vigor 2012-11-12). -/
def t1100A (c : Cal) (e : Nat) : Nat := if c.oneY ≤ e then 120 else 60

/-- Reading B (n.º 1 b) "até um ano" inclusive prevails at exactly one year). -/
def t1100B (c : Cal) (e : Nat) : Nat := if c.oneY < e then 120 else 60

theorem t1100_readings_differ_iff (c : Cal) (e : Nat) : t1100A c e ≠ t1100B c e ↔ e = c.oneY := by
  simp only [t1100A, t1100B]; split <;> split <;> omega

/-- Landlord's free denúncia: 5 years' notice (months), confirmed between 15 and 12 months before.
Source: DL 47344/1966 [anexo] art. 1101 c), art. 1104 (vigor 2019-02-13). -/
def denuncia1101cValid (t e conf : Nat) : Prop := t + 60 ≤ e ∧ e ≤ conf + 15 ∧ conf + 12 ≤ e

theorem confirmation_inside_notice (t e conf : Nat) (h : denuncia1101cValid t e conf) :
    t + 45 ≤ conf ∧ conf ≤ e - 12 := by
  unfold denuncia1101cValid at h; omega

/-- Justified denúncia (1101 a)/b)): ≥ 6 months' notice and total duration ≥ 2 years (months).
Source: DL 47344/1966 [anexo] art. 1103 n.º 1, n.º 10 (vigor 2019-02-13). -/
def denuncia1103Valid (start t e : Nat) : Prop := t + 6 ≤ e ∧ start + 24 ≤ e

theorem denuncia1103_earliest (start t e : Nat) :
    denuncia1103Valid start t e ↔ max (t + 6) (start + 24) ≤ e := by
  unfold denuncia1103Valid; omega

/-! ## 6. Rent, arrears and indemnities (arts. 1041, 1045, 1076, 1083, 1085, 1102, 1103) -/

/-- Indemnity for tenant's mora: 20 % of what is due (in cents ×5).
Source: DL 47344/1966 [anexo] art. 1041 n.º 1 (vigor 2019-02-13). -/
def mora1041x5 (due : Nat) : Nat := due

/-- Whether the 20 % indemnity / resolution right survives: mora not cured within 8 days.
Source: DL 47344/1966 [anexo] art. 1041 n.º 2 (vigor 2019-02-13). -/
def moraEffective (delayDays : Nat) : Bool := delayDays > 8

/-- Late restitution: rent, doubled once in mora. Source: DL 47344/1966 [anexo] art. 1045 n.ºs 1-2. -/
def late1045 (rent : Nat) (mora : Bool) : Nat := if mora then 2 * rent else rent

/-- Advance payment ≤ 2 months; security ≤ 2 rents.
Source: DL 47344/1966 [anexo] art. 1076 n.ºs 1-2 (vigor 2023-01-01). -/
def caucaoOk (rent caucao advMonths : Nat) : Prop := caucao ≤ 2 * rent ∧ advMonths ≤ 2

/-- Number of rents in a 12-month window paid more than 8 days late (the list is assumed to hold
exactly the delays, in days, of the rents falling in one 12-month window).
Source: DL 47344/1966 [anexo] art. 1083 n.º 4 (vigor 2019-02-13). -/
def lateCount : List Nat → Nat
  | [] => 0
  | x :: xs => (if x > 8 then 1 else 0) + lateCount xs

def sumL : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumL xs

/-- Ground of n.º 4: mora > 8 days more than four times in 12 months. -/
def ground4 (ds : List Nat) : Prop := 4 < lateCount ds

/-- Ground of n.º 3: mora ≥ three months. Source: DL 47344/1966 [anexo] art. 1083 n.º 3. -/
def ground3 (c : Cal) (moraDays : Nat) : Prop := c.threeM ≤ moraDays

/-- Caducidade of resolution on grounds 3/4: 3 months from knowledge.
Source: DL 47344/1966 [anexo] art. 1085 n.º 2 (vigor 2012-11-12). -/
def resolutionInTime (knowM resolveM : Nat) : Prop := resolveM ≤ knowM + 3

theorem lateCount_sum (ds : List Nat) : 9 * lateCount ds ≤ sumL ds := by
  induction ds with
  | nil => simp [lateCount, sumL]
  | cons x xs ih => simp only [lateCount, sumL]; split <;> omega

theorem ground4_total_delay (ds : List Nat) (h : ground4 ds) : 45 ≤ sumL ds := by
  have := lateCount_sum ds; unfold ground4 at h; omega

/-- n.º 4 without n.º 3: five 9-day delays, never three months of mora. -/
theorem ground4_without_ground3 (c : Cal) (h : c.ok) :
    ground4 [9, 9, 9, 9, 9] ∧ ∀ x ∈ [9, 9, 9, 9, 9], ¬ ground3 c x := by
  unfold Cal.ok at h
  refine ⟨by unfold ground4; decide, ?_⟩
  intro x hx; simp at hx; subst hx; unfold ground3; omega

/-- n.º 3 without n.º 4: a tenant who stops paying: at the moment the first rent reaches three
months of mora only 3 later rents are more than 8 days late (the 4th just fell due). -/
theorem ground3_without_ground4 (c : Cal) (h : c.ok) :
    ground3 c c.threeM ∧ ¬ ground4 [c.threeM, c.threeM - 30, c.threeM - 60, 0] := by
  unfold Cal.ok at h
  refine ⟨Nat.le_refl _, ?_⟩
  simp only [ground4, lateCount]; split <;> split <;> split <;> split <;> omega

/-- Cured within 8 days ⇒ never counts for n.º 4 (consistency of 1041 n.º 2 with 1083 n.º 4). -/
theorem cured_never_counts (ds : List Nat) (h : ∀ x ∈ ds, moraEffective x = false) :
    lateCount ds = 0 := by
  induction ds with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp); simp [moraEffective] at hx
    simp only [lateCount]
    rw [ih (fun y hy => h y (by simp [hy]))]; split <;> omega

/-- Denúncia for own housing: one year's rent (cents). Source: art. 1102 n.º 1 (vigor 2012-11-12). -/
def ind1102 (monthly : Nat) : Nat := 12 * monthly

/-- Denúncia for works, alínea a): two years' rent, not below 2 × VPT/15 (in units of 1/15 cent).
Source: DL 47344/1966 [anexo] art. 1103 n.º 6 a) (vigor 2019-02-13). -/
def ind1103x15 (monthly vpt : Nat) : Nat := max (15 * (24 * monthly)) (2 * vpt)

/-- Breach of 1103 n.º 5 or works not started: 10 years' rent. Source: art. 1103 n.º 9. -/
def ind1103n9 (monthly : Nat) : Nat := 120 * monthly

theorem obras_floor_binds_iff (monthly vpt : Nat) :
    ind1103x15 monthly vpt ≠ 15 * (24 * monthly) ↔ 180 * monthly < vpt := by
  simp only [ind1103x15]; omega

theorem ind_ordering (monthly vpt : Nat) :
    15 * ind1102 monthly ≤ ind1103x15 monthly vpt ∧ ind1103x15 monthly vpt ≤ 15 * ind1103n9 monthly
      ∨ 15 * ind1103n9 monthly < 2 * vpt := by
  simp only [ind1102, ind1103x15, ind1103n9]; omega

/-! ## 7. Rent update and rounding (art. 1077; NRAU arts. 24–25, 31 n.º 8, 33, 37) -/

/-- Ceiling division. -/
def cdiv (x m : Nat) : Nat := (x + m - 1) / m

theorem cdiv_le_iff (x m e : Nat) (hm : 0 < m) : cdiv x m ≤ e ↔ x ≤ e * m := by
  unfold cdiv
  rw [Nat.div_le_iff_le_mul_add_pred hm]; have := Nat.mul_comm m e; omega

theorem le_cdiv_mul (x m : Nat) (hm : 0 < m) : x ≤ cdiv x m * m :=
  (cdiv_le_iff x m _ hm).1 (Nat.le_refl _)

/-- Annual update with coefficient `k` in units of 10⁻⁴, rounded *up* to the cent.
Source: Lei 6/2006 [decreto] art. 25 n.º 1 (vigor 2012-11-12); art. 24 n.º 1. -/
def update (R k : Nat) : Nat := cdiv (R * k) 10000

theorem update_bounds (R k : Nat) :
    R * k ≤ update R k * 10000 ∧ update R k * 10000 < R * k + 10000 := by
  unfold update cdiv
  generalize R * k = x
  omega

theorem update_twice_ge (R k1 k2 : Nat) :
    cdiv (R * k1 * k2) (10000 * 10000) ≤ update (update R k1) k2 := by
  rw [cdiv_le_iff _ _ _ (by decide)]
  have h1 : R * k1 ≤ update R k1 * 10000 := le_cdiv_mul _ _ (by decide)
  have h2 : update R k1 * k2 ≤ update (update R k1) k2 * 10000 := le_cdiv_mul _ _ (by decide)
  generalize update R k1 = u at *
  generalize update u k2 = v at *
  calc R * k1 * k2 ≤ u * 10000 * k2 := Nat.mul_le_mul_right _ h1
    _ = u * k2 * 10000 := Nat.mul_right_comm _ _ _
    _ ≤ v * 10000 * 10000 := Nat.mul_le_mul_right _ h2
    _ = v * (10000 * 10000) := Nat.mul_assoc _ _ _

/-- Catch-up of omitted updates allowed only within 3 years of first possibility.
Source: DL 47344/1966 [anexo] art. 1077 n.º 2 d) (vigor 2006-06-27). -/
def catchUpAllowed (firstPossible applyYear : Nat) : Prop := applyYear ≤ firstPossible + 3

/-- Recovery of a VPT-correction overpayment deducted ≤ half the rent per month.
Source: Lei 6/2006 [decreto] art. 31 n.º 8 (vigor 2015-01-18). -/
theorem recovery_months (X R : Nat) (ds : List Nat) (hd : ∀ x ∈ ds, 2 * x ≤ R)
    (hrec : X ≤ sumL ds) : 2 * X ≤ ds.length * R := by
  induction ds generalizing X with
  | nil => simp [sumL] at hrec; simp [hrec]
  | cons y ys ih =>
    have hy := hd y (by simp)
    have := ih (sumL ys) (fun x hx => hd x (by simp [hx])) (Nat.le_refl _)
    simp only [sumL] at hrec; simp only [List.length_cons, Nat.succ_mul]; omega

/-- Multiplier (in tenths) of the 5-year indemnity, reading A of "respetivamente":
tenant's offer within 10 % ⇒ double; within 20 % ⇒ +50 %.
Source: Lei 6/2006 [decreto] art. 33 n.º 6 (vigor 1900-01-01). -/
def mult33A (L T : Nat) : Nat := if 9 * L ≤ 10 * T then 20 else if 8 * L ≤ 10 * T then 15 else 10

/-- Swapped pairing (reading B). -/
def mult33B (L T : Nat) : Nat := if 9 * L ≤ 10 * T then 15 else if 8 * L ≤ 10 * T then 20 else 10

/-- Indemnity: five years (60 months) of the mean of the two proposals, times the multiplier:
`60 · (L+T)/2 · m/10 = 3·(L+T)·m` cents.
Source: Lei 6/2006 [decreto] art. 33 n.º 5 a), n.º 6 (vigor 1900-01-01). -/
def ind33 (m L T : Nat) : Nat := 3 * (L + T) * m

/-- Rent pending the effects of the denúncia. Source: Lei 6/2006 [decreto] art. 33 n.º 10. -/
def rent33n10 (old T : Nat) : Nat := max old T

/-- Floor of the annual update. Source: Lei 6/2006 [decreto] art. 37 (vigor 2023-10-07). -/
def rent37 (computed updated : Nat) : Nat := max computed updated

theorem mult33A_mono (L T T' : Nat) (h : T ≤ T') : mult33A L T ≤ mult33A L T' := by
  simp only [mult33A]; split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem ind33A_mono (L T T' : Nat) (h : T ≤ T') :
    ind33 (mult33A L T) L T ≤ ind33 (mult33A L T') L T' := by
  unfold ind33
  exact Nat.mul_le_mul (Nat.mul_le_mul_left 3 (by omega)) (mult33A_mono L T T' h)

theorem ind33B_not_mono :
    ind33 (mult33B 100 89) 100 89 > ind33 (mult33B 100 90) 100 90 := by decide

theorem ind33A_cliff (k : Nat) (hk : 1 ≤ k) :
    ind33 (mult33A (10 * k) (9 * k)) (10 * k) (9 * k) =
      ind33 (mult33A (10 * k) (9 * k - 1)) (10 * k) (9 * k - 1) + 285 * k + 45 := by
  simp only [ind33, mult33A]
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem rent33n10_ge (old T : Nat) : old ≤ rent33n10 old T ∧ T ≤ rent33n10 old T := by
  simp [rent33n10]; omega

/-- Microempresa: number of the three limits (balance 2 M€, turnover 2 M€, 10 employees) exceeded.
Source: Lei 6/2006 [decreto] art. 51 n.º 5 (vigor 2017-06-24). -/
def exceeded (bal turn emp : Nat) : Nat :=
  (if bal > 200000000 then 1 else 0) + (if turn > 200000000 then 1 else 0) + (if emp > 10 then 1 else 0)

theorem micro_readings_agree (b t e : Nat) :
    (¬ 2 ≤ exceeded b t e ↔ exceeded b t e ≤ 1) ∧ (2 ≤ 3 - exceeded b t e ↔ exceeded b t e ≤ 1) := by
  have : exceeded b t e ≤ 3 := by simp only [exceeded]; split <;> split <;> split <;> omega
  omega

/-- Transition to NRAU deferred 10 years for microempresas etc. (years).
Source: Lei 6/2006 [decreto] art. 54 n.º 1 (vigor 2017-06-15). -/
def transition54 (answerYear : Nat) : Nat := answerYear + 10

/-! ## 8. Propriedade horizontal (arts. 1418–1434) -/

/-- Exact expense shares in units of 1/1000 cent: `E · pᵢ`.
Source: DL 47344/1966 [anexo] art. 1424 n.º 1 (vigor 2022-04-10); art. 1418 n.º 1. -/
def shares (E : Nat) (ps : List Nat) : List Nat := ps.map (E * ·)

theorem shares_sum (E : Nat) (ps : List Nat) : sumL (shares E ps) = E * sumL ps := by
  induction ps with
  | nil => simp [shares, sumL]
  | cons p ps ih => simp only [shares, List.map, sumL] at *; rw [ih, Nat.mul_add]

theorem shares_sum_total (E : Nat) (ps : List Nat) (h : sumL ps = 1000) :
    sumL (shares E ps) = 1000 * E := by rw [shares_sum, h, Nat.mul_comm]

/-- Shares floored to the cent. -/
def floorShares (E : Nat) (ps : List Nat) : List Nat := ps.map (fun p => E * p / 1000)

theorem floorShares_bounds (E : Nat) (ps : List Nat) :
    1000 * sumL (floorShares E ps) ≤ E * sumL ps ∧
    E * sumL ps ≤ 1000 * sumL (floorShares E ps) + 999 * ps.length := by
  induction ps with
  | nil => simp [floorShares, sumL]
  | cons p ps ih =>
    simp only [floorShares, List.map, sumL, List.length_cons] at *
    rw [Nat.mul_add E]
    have hp : (E * p / 1000) * 1000 ≤ E * p ∧ E * p ≤ (E * p / 1000) * 1000 + 999 := by
      generalize E * p = x; omega
    omega

theorem floorShares_le (E : Nat) (ps : List Nat) (h : sumL ps = 1000) :
    sumL (floorShares E ps) ≤ E := by
  have hb := floorShares_bounds E ps; rw [h] at hb; omega

theorem length_pos_of_sum (ps : List Nat) (h : 0 < sumL ps) : 0 < ps.length := by
  cases ps with
  | nil => simp [sumL] at h
  | cons _ _ => simp

theorem floorShares_deficit (E : Nat) (ps : List Nat) (h : sumL ps = 1000) :
    E < sumL (floorShares E ps) + ps.length := by
  have hb := floorShares_bounds E ps; rw [h] at hb
  have := length_pos_of_sum ps (by omega); omega

/-- Lift expenses: only served fractions pay, in proportion among themselves (`S` = sum of their
permilages). Compared by cross-multiplication with the general share `E·p/1000`.
Source: DL 47344/1966 [anexo] art. 1424 n.º 4 (vigor 2022-04-10). -/
theorem lift_share_ge (E p S : Nat) (hS : S ≤ 1000) : E * p * S ≤ E * p * 1000 :=
  Nat.mul_le_mul_left _ hS

/-- Lift share floored to the cent: `E·p/S` (only served fractions, permilage sum `S`). -/
def liftShare (E p S : Nat) : Nat := E * p / S

/-- Same comparison with floored cent shares: the lift share is never below the general share. -/
theorem lift_share_ge_floor (E p S : Nat) (h0 : 0 < S) (hS : S ≤ 1000) :
    floorShares E [p] = [E * p / 1000] ∧ E * p / 1000 ≤ liftShare E p S :=
  ⟨rfl, Nat.div_le_div_left hS h0⟩

/-- Votes: whole units of the value (value given in hundredths of a unit).
Source: DL 47344/1966 [anexo] art. 1430 n.º 2 (vigor 1900-01-01). -/
def votes (vs : List Nat) : List Nat := vs.map (· / 100)

theorem votes_deficit (vs : List Nat) :
    100 * sumL (votes vs) ≤ sumL vs ∧ sumL vs ≤ 100 * sumL (votes vs) + 99 * vs.length := by
  induction vs with
  | nil => simp [votes, sumL]
  | cons v vs ih => simp only [votes, List.map, sumL, List.length_cons] at *; omega

/-- Ordinary deliberation: majority of the votes (n.º 5). -/
def approve1 (totalVotes yes : Nat) : Prop := totalVotes < 2 * yes

/-- 50,98 % of the value (B 25,99 %, C 24,99 %) against A (49,02 %): 49 votes vs 49 votes. -/
theorem vote_value_majority_differ :
    10000 < 2 * (2599 + 2499) ∧ sumL (votes [4902, 2599, 2499]) = 98 ∧
    ¬ approve1 (sumL (votes [4902, 2599, 2499])) (2599 / 100 + 2499 / 100) := by
  unfold approve1; decide

/-- Second convocation: majority of present votes, present ≥ 1/4 of the total value.
Source: DL 47344/1966 [anexo] art. 1432 n.º 6 (vigor 2022-04-10). -/
def approve2 (total present yes : Nat) : Prop := total ≤ 4 * present ∧ present < 2 * yes ∧ yes ≤ present

theorem approve2_gt_eighth (total present yes : Nat) (h : approve2 total present yes) :
    total < 8 * yes := by unfold approve2 at h; omega

theorem approve2_tight (k : Nat) (hk : 1 ≤ k) : approve2 (8 * k) (2 * k) (k + 1) := by
  unfold approve2; omega

/-- Innovations. `n` = number of condóminos, also used as the number of fractions in n.º 2's
"pelo menos oito frações" (modelling choice: one owner per fraction); "maioria simples" in n.º 3 is
modelled as a majority of all condóminos. Source: DL 47344/1966 [anexo] art. 1425 n.ºs 1-3 (vigor 2026-07-01). -/
def r1425_1 (n yesN total yesV : Nat) : Prop := n < 2 * yesN ∧ 2 * total ≤ 3 * yesV
def r1425_2 (n yesN total yesV : Nat) : Prop := 8 ≤ n ∧ n < 2 * yesN ∧ total < 2 * yesV
def r1425_3 (n yesN : Nat) : Prop := 2 ≤ n ∧ n < 2 * yesN

/-- Works altering the architectural line: 2/3 of the value.
Source: DL 47344/1966 [anexo] art. 1422 n.º 3 (vigor 2024-01-01). -/
def r1422_3 (total yesV : Nat) : Prop := 2 * total ≤ 3 * yesV

theorem r1425_chain (n yesN total yesV : Nat) (hn : 8 ≤ n) (ht : 0 < total) :
    (r1425_1 n yesN total yesV → r1425_2 n yesN total yesV) ∧
    (r1425_2 n yesN total yesV → r1425_3 n yesN) := by
  unfold r1425_1 r1425_2 r1425_3; constructor <;> intro h <;> omega

theorem r1425_1_strict_1422 :
    (∀ n yesN total yesV, r1425_1 n yesN total yesV → r1422_3 total yesV) ∧
    (r1422_3 1000 700 ∧ ¬ r1425_1 5 1 1000 700) := by
  refine ⟨fun _ _ _ _ h => h.2, ?_⟩; unfold r1422_3 r1425_1; omega

/-- Judicial supply of consent: dissenters < 1/10. Source: art. 1419 n.º 2 (vigor 2022-04-10). -/
def supr1419 (total dissent : Nat) : Prop := 10 * dissent < total
/-- Convening by owners of ≥ 25 %. Source: art. 1431 n.º 2 (vigor 2022-04-10). -/
def convene1431 (total v : Nat) : Prop := total ≤ 4 * v
/-- Destruction of ≥ 3/4 of the value ⇒ any owner may demand sale.
Source: art. 1428 n.º 1 (vigor 1900-01-01). -/
def sale1428 (total destroyed : Nat) : Prop := 3 * total ≤ 4 * destroyed
/-- Annual penalties ≤ 1/4 of the fraction's rendimento colectável. Source: art. 1434 n.º 2. -/
def penalty1434 (rc pen : Nat) : Prop := 4 * pen ≤ rc

/-- Anything that can be supplied judicially under 1419 n.º 2 has > 9/10 consent, hence also
meets every majority of 1422/1425 by value. -/
theorem supr_implies_value_majorities (total dissent : Nat) (h : supr1419 total dissent) :
    r1422_3 total (total - dissent) ∧ total < 2 * (total - dissent) := by
  unfold supr1419 at h; unfold r1422_3; omega

/-! ## 9. Compra e venda (arts. 887, 888, 916–917, 921, 929, 934, 935) -/

/-- |a - b| on ℕ. -/
def absDiff (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- Price × Q for a sale of a declared quantity `Q` at global price `P`, actual quantity `q`.
Source: DL 47344/1966 [anexo] art. 888 n.ºs 1-2 (vigor 1900-01-01). -/
def price888x (P Q q : Nat) : Nat :=
  if Q < 20 * absDiff Q q then P * q else P * Q

/-- Unit-priced sale: always proportional. Source: art. 887 (vigor 1900-01-01). -/
def price887x (P q : Nat) : Nat := P * q

theorem price888_close (P Q q : Nat) :
    20 * (P * q) ≤ 20 * price888x P Q q + P * Q ∧ 20 * price888x P Q q ≤ 20 * (P * q) + P * Q := by
  unfold price888x
  split
  · omega
  · rename_i h
    unfold absDiff at h
    by_cases hq : Q ≤ q
    · rw [if_pos hq] at h
      obtain ⟨d, rfl⟩ : ∃ d, q = Q + d := ⟨q - Q, by omega⟩
      have h3 : P * (20 * d) ≤ P * Q := Nat.mul_le_mul_left P (by omega)
      rw [Nat.mul_left_comm] at h3
      rw [Nat.mul_add]; omega
    · rw [if_neg hq] at h
      obtain ⟨d, rfl⟩ : ∃ d, Q = q + d := ⟨Q - q, by omega⟩
      have h3 : P * (20 * d) ≤ P * (q + d) := Nat.mul_le_mul_left P (by omega)
      rw [Nat.mul_left_comm] at h3
      rw [Nat.mul_add] at h3 ⊢; omega

theorem price888_cliff (P k : Nat) (hk : 1 ≤ k) :
    price888x P (20 * k) (21 * k) = P * (20 * k) ∧
    price888x P (20 * k) (21 * k + 1) = P * (20 * k) + P * k + P := by
  simp only [price888x, absDiff]
  constructor
  · rw [if_neg (by split <;> omega)]
  · rw [if_pos (by split <;> omega), Nat.mul_add, Nat.mul_left_comm P 21 k,
      Nat.mul_left_comm P 20 k]; omega

/-- Equal installments: one missing installment ≤ 1/8 of the price ⇒ no resolution.
Source: DL 47344/1966 [anexo] art. 934 (vigor 1900-01-01). -/
def protected934 (P n : Nat) : Prop := 8 * (P / n) ≤ P

theorem installment934_iff (k n : Nat) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    protected934 (n * k) n ↔ 8 ≤ n := by
  unfold protected934
  rw [Nat.mul_div_cancel_left _ (by omega)]
  constructor
  · intro h; exact Nat.le_of_mul_le_mul_right h (by omega)
  · intro h; exact Nat.mul_le_mul_right k h

/-- Penal clause capped at half the price (in half-cents). Source: art. 935 n.ºs 1-2. -/
def penal935x2 (P pen : Nat) : Nat := min (2 * pen) P

theorem penal935_le_half (P pen : Nat) : penal935x2 P pen ≤ P := Nat.min_le_right _ _

/-- A retro resolution period clamped to 2 / 5 years (months). Source: art. 929 n.ºs 1-2. -/
def retro929 (immovable : Bool) (stip : Nat) : Nat := min stip (if immovable then 60 else 24)

/-- Defect claim: denúncia ≤ 30 days after knowledge and ≤ 6 months after delivery (movable) /
1 year and 5 years (immovable); action caduca 6 months after the denúncia. Days; `c` calendar.
Source: DL 47344/1966 [anexo] art. 916 n.ºs 2-3 (vigor 1995-01-01); art. 917 (vigor 1900-01-01). -/
def denunciaOk (c : Cal) (immovable : Bool) (deliver know den : Nat) : Prop :=
  if immovable then den ≤ know + c.oneY ∧ den ≤ deliver + 5 * c.oneY
  else den ≤ know + 30 ∧ den ≤ deliver + c.sixM

def actionDeadline917 (c : Cal) (den : Nat) : Nat := den + c.sixM

theorem defect_window_movable (c : Cal) (h : c.ok) (deliver know den : Nat)
    (hd : denunciaOk c false deliver know den) :
    actionDeadline917 c den ≤ deliver + 2 * c.sixM ∧ actionDeadline917 c den ≤ deliver + 2 * 184 := by
  unfold Cal.ok at h; simp [denunciaOk] at hd; unfold actionDeadline917; omega

theorem defect_window_immovable (c : Cal) (deliver know den : Nat)
    (hd : denunciaOk c true deliver know den) :
    actionDeadline917 c den ≤ deliver + 5 * c.oneY + c.sixM := by
  simp [denunciaOk] at hd; unfold actionDeadline917; omega

/-- Guarantee of good functioning: 6 months by default, denúncia within it and ≤ 30 days of
knowledge, action within 6 months of the denúncia.
Source: DL 47344/1966 [anexo] art. 921 n.ºs 2-4 (vigor 1900-01-01). -/
def guarantee921Ok (c : Cal) (deliver know den : Nat) : Prop :=
  den ≤ deliver + c.sixM ∧ den ≤ know + 30

theorem guarantee921_same_window (c : Cal) (deliver know den : Nat) :
    guarantee921Ok c deliver know den ↔ denunciaOk c false deliver know den := by
  simp [guarantee921Ok, denunciaOk]; omega

end Law.Civil.ReaisContratos
