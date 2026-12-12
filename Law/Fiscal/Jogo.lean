import Law.Common

/-!
# Lei do Jogo (DL 422/89) and online gambling (RJO, DL 66/2015) — special gaming tax, access, sanctions

## (1) What is formalized
Sources: `DL 422/1989 [corpo]` (Lei do Jogo, consolidated; vigor per docstring), `DL 66/2015 [anexo]`
(RJO, Regime Jurídico dos Jogos e Apostas Online), and, as general-part benchmarks restated
locally, `DL 48/1995 [corpo]` arts. 41, 47 (Código Penal) and `DL 433/1982 [corpo]` arts. 17, 21,
27 (RGCO).
* **Special gaming tax on banked games** (arts. 85 1)–4), 87 n.º 1 A), C)): the ten zones of
  art. 3 n.º 2, the quinquennial first-parcel rates on the capital em giro (bancas simples /
  duplas), the second-parcel rates on gross profit, the art. 87 presumed-profit percentages per
  casino, the resulting effective rate `eff`, the monthly tax `bancadoTax`, slot machines
  (`machineTax`, bancas simples bases).
* **Non-banked games and bingo** (art. 86 n.ºs 1–3): the points rates, the three bingo tiers with
  indexed thresholds as parameters, under the *whole-amount* (`wholeTax`) and *marginal*
  (`margTax`) readings; the "dezena de contos imediatamente inferior" rounding.
* **Allocation of the tax** (art. 84 n.ºs 3–5) with the € 3 500 000 cap of the casino-croupiers'
  social-security fund and the 80/20 redistribution of the surplus.
* Equity ratio of concessionaires (art. 17 n.º 1) vs online operators (RJO art. 16 n.º 2);
  payment date (art. 88; RJO art. 88 n.º 2); avença periods (art. 89 n.º 3); bet maxima (art. 58
  n.º 2); opening hours (art. 50 n.º 1); complaint deadlines (art. 29 n.ºs 5–7, art. 37 n.º 4);
  access prohibitions (art. 38 n.ºs 1–2).
* **Access** (arts. 29 n.º 2 a), 34 n.º 1 e) and n.º 2 a), 36 n.º 2 a), c), d), e)).
* **Crimes** (arts. 108–111, 115) as penal frames against CP arts. 41/47.
* **Concessionaires' fines** (arts. 118 n.ºs 7–8, 119 d), 121–130 incl. 122 c) and 127).
* **Contra-ordenações of employees and players** (arts. 138–142, 144–148) against RGCO arts. 17,
  21, 27.
* **RJO**: IEJO rates (arts. 89 n.º 2, 90 n.ºs 1–3, 7, 91 n.ºs 2, 6), their two-stage
  allocations (89 n.ºs 8–9, 90 n.ºs 9–10, 91 n.ºs 12–13), the coima frames of art. 61 n.ºs 1, 2, 4,
  6 under two readings, self-exclusion (art. 39 n.ºs 4–5).

Units: cents, milli-percent (1 % = 1000), escudos for the unconverted 1989 amounts; scaled
integers as stated per definition. The euro/escudo rate 200,482 (Reg. (CE) 2866/98) is not in
the DB and is used only in §8 and `rgco17_3_in_escudos`.

## (2) FINDINGS
* `dupla_gt_twice_iff` (∀ zone, quinquennium, capital > 0): a banca dupla costs **more than two
  bancas simples exactly in Tróia, Vidago-Pedras Salgadas and Porto Santo during the 2.º
  quinquénio** (0,5625 % vs 2 × 0,275 % of capital); everywhere else at most twice
  (`dupla_gt_simples`: always strictly more than one).
* `largest_step_iff`: in every favoured zone except the Algarve the 5.º→6.º quinquennium jump is the
  largest step of the schedule (`cliff_6th`: strict cliff, e.g. Tróia simples 0,45 % → 0,75 %);
  in the Algarve (`algarve_largest_step`) the strictly largest step is 3.º→4.º because its 10 %/15 % presumed profit amplifies the
  15 % → 20 % second-parcel jump.
* `converge_rates_not_burden` (∀ favoured zone, q ≥ 6): from the 6.º quinquénio the statutory
  percentages coincide with the "restantes zonas", but the effective burden stays strictly lower
  because art. 87 presumes lower gross profits; `estoril_heaviest`: Estoril is the heaviest zone at
  every age and model (full order: Tróia = Vidago = Porto Santo ≤ Funchal = Açores ≤ Algarve <
  Espinho = Figueira = Póvoa < Estoril). `eff_mono_q`, `bancadoTax_mono`: monotone in age and capital.
* `pontos_vs_p2`: the non-banked rate is exactly half the banked profit rate in every quinquennium
  but the 2.º (6 % vs 6,25 %), and equal from the 6.º on.
* `bingo_tiers`: art. 86 n.º 2's tiers overlap **exactly at the first threshold** ("até 150 000" and
  "entre 150 000 e 250 000" both include it; the second boundary is clean). `whole_net_cliff`
  (∀ r, thresholds): under the whole-amount reading, receipts just above the threshold leave
  *less* after tax; `marg_mono`: the marginal reading is monotone; `whole_minus_marg`: the
  readings differ by exactly r·t1 (tier 2) and r·(t1 + t2) (tier 3).
* Art. 84: `alloc_sum` (∀ tax: shares exhaust the tax), `alloc_mono` (each share monotone, the fund
  saturates), `marginal_above_cap` (∀ tax above € 125 M: each extra euro goes 77,94 % to Turismo de
  Portugal and 19,56 % to the OGE, since the surplus is split 80/20, not 75,7 : 19;
  `itp_total_above_iff`: ITP's *total* share only passes 77,5 % above € 636 363 636,36 of tax, the
  OGE's total share is always below 20 %), `art84_not_prorata` (the 2,8 % is
  taken 1,8 pp / 1 pp, not pro rata), `municipal_fits`.
* `art17_antitone`, `land_vs_online`: the casino equity test only tightens with time; from year 6 it
  implies the online 35 % test, before year 6 it is implied by it; neither converse holds.
* `due15_gap` (∀ year ≥ 1, month): the IEJ/IEJO is always due exactly 15 days after month-end.
* `maxStake_props` (∀ capital, odds): art. 58 n.º 2 bet maxima are antitone in the odds and sharp.
* `conflict_34_36` (∀ visitor): art. 34 free entry (police on duty, administrators' guests)
  collides with art. 36 n.º 2 (armed persons, minors); `readings_29a_differ`: the two readings of
  "maiores de 10 anos" differ exactly for accompanied 10-year-olds after 22h;
  `room_implies_casino`.
* `penal_ladder`: 111 < 110 < 108 = 115 < 108+109, all within CP limits; `third_integral`,
  `agg109_fraction`: art. 109's ⅓ aggravation of the 200-day fine gives 266⅔ days (not whole
  days); `halving_minima_breaks_CP`, `half_max_only_ok`: art. 111's "reduzida a metade" is only
  coherent on the maxima.
* `reduction_order` (∀): art. 118 grades no-fault (½) ≤ negligence (⅔) ≤ dolo; `cap118_idle_iff`
  (∀ cap): the n.º 7 RGCO cap binds on some art. 121–130 maximum iff it is below 3 333 333$33.
  `cap118_binds`: the cap n.º 7 names statically (RGCO art. 17 n.º 3 b) as worded by DL 356/89,
  3 000 000$) **binds** on the four 5 000 000$ maxima; only under a dynamic reading with today's
  € 22 445,91 (≥ 4 500 000$, `rgco17_3_in_escudos`) would it be idle.
* `daily_vs_rescission` (∀ days): the 180-day cap on art. 122 c) daily fines and art. 119 d)'s
  rescission ground "mais de 180 dias" hand over seamlessly; accumulated daily fines are capped at
  9 000 000$ (1,8 × the largest single fine). `multa127_props`: the 500 000$ floor binds iff the
  loan is ≤ 250 000$.
* `co_within_rgco`: all accessory sanctions ≤ RGCO's 2 years (5 exactly at it) and all escudo frames
  within RGCO art. 17 n.º 1; `co_rank_inversions`: coima and accessory sanction rank the
  infractions inconsistently in exactly 4 pairs (142/138, 145/138, 145/140, 145/148).
* `co_prescription`, `prescRound_ge`: the 500 000$ maxima (arts. 140, 141, 144, 147, 148) sit on the
  RGCO art. 27 b) threshold: with cent rounding they prescribe in **3 years**, at the exact rate
  (€ 2 493,9895) in **1 year**; rounding never shortens the period (∀ amount).
* `stake_tax_vs_ggr` (∀): the 8 % stake-based IEJO exceeds the operator's entire gross revenue when
  the hold margin is below 8 %, and exceeds the 25 % GGR tax below 32 %. `iejo_alloc_sum` (∀):
  the three two-stage IEJO allocations are exhaustive. `sicad_readings`.
* RJO art. 61: `maxA_coherent` (∀ tier, turnover) vs `maxB_incoherent`: if "caso este seja
  superior" refers to the turnover rather than to the % amount, every tier's ceiling collapses one
  cent above the fixed maximum and the grave frame is **empty** (max < min) for turnover between
  € 50 000 and € 100 000; `maxAB_agree`. `benefit_literal_void` (∀ M): n.º 6 read literally
  ("elevar-se até ao benefício … não podendo exceder um terço dos limites máximos") can never
  apply; `benefit_coherent` for the "+⅓" reading.
* `exclusion_props` (RJO art. 39), `complaint_window` (30-day outer bound), `schedule_core` (every
  12-hour schedule covers 18h–3h), `prohibition_vs_accessory`.

## (3) Deliberately left out
Concession procedure and goods (arts. 9–16, 18–26), staff and casino management (69–83 except as
sanction targets), inspection and guarantees (95–107, except fines), works plans (151–158),
art. 159–162 qualitative conditions (163 refers to the RJCE frames, not in this act), the
non-monetary sanctions of arts. 112–114 and 116–117 (by reference to other crimes), art. 86's
missing rate for non-favoured zones (n.º 1 lists only the favoured group: `pontosRate` returns
`none`), RJO arts. 56–58 catalogues (qualitative), RJO licensing. Amounts of the 1989 escudo
thresholds of art. 86 n.º 2 after indexation are parameters.
-/

namespace Law.Fiscal.Jogo

/-! ## 1. Zones and the art. 85 / 87 banked-game tax -/

/-- The ten gaming zones. Source: DL 422/1989 [corpo] art. 3 n.º 2 (vigor 1990-01-01). -/
inductive Zona
  | acores | algarve | espinho | estoril | figueira | funchal | portoSanto | povoa | troia | vidago
  deriving DecidableEq, Repr

def Zona.all : List Zona :=
  [.acores, .algarve, .espinho, .estoril, .figueira, .funchal, .portoSanto, .povoa, .troia, .vidago]

theorem Zona.mem_all (z : Zona) : z ∈ Zona.all := by cases z <;> decide

/-- The favoured group named in arts. 85 and 86 ("Funchal, Açores, Algarve, Troia,
Vidago-Pedras Salgadas e Porto Santo"). Source: DL 422/1989 [corpo] art. 85 1) (vigor 2017-01-01). -/
def favoured : Zona → Bool
  | .funchal | .acores | .algarve | .troia | .vidago | .portoSanto => true
  | _ => false

inductive Banca | simples | dupla deriving DecidableEq, Repr

/-- Quinquennium class: 0 = 1.º, 1 = 2.º, 2 = 3.º, 3 = 4.º and 5.º, 4 = "demais quinquénios".
`q` is the 1-based quinquennium of the concession (q = 0 is treated as the first).
Source: DL 422/1989 [corpo] art. 85 1)–2) (vigor 2017-01-01). -/
def qcls (q : Nat) : Nat :=
  if q ≤ 1 then 0 else if q ≤ 2 then 1 else if q ≤ 3 then 2 else if q ≤ 5 then 3 else 4

/-- First parcel: % of the initial *capital em giro* (milli-percent).
Source: DL 422/1989 [corpo] art. 85 1) a)–b) (vigor 2017-01-01). -/
def p1 (z : Zona) (b : Banca) (k : Nat) : Int :=
  match z, b with
  | .estoril, .simples => 750
  | .estoril, .dupla => 1200
  | z, .simples =>
    if favoured z then (match k with | 0 => 100 | 1 => 150 | 2 => 200 | 3 => 250 | _ => 550) else 550
  | z, .dupla =>
    if favoured z then (match k with | 0 => 150 | 1 => 250 | 2 => 300 | 3 => 350 | _ => 900) else 900

/-- Second parcel: % of the gross profit of the banks, "qualquer que seja o modelo das bancas".
Source: DL 422/1989 [corpo] art. 85 2) (vigor 2017-01-01). -/
def p2 (z : Zona) (k : Nat) : Int :=
  if favoured z then (match k with | 0 => 10000 | 1 => 12500 | 2 => 15000 | _ => 20000) else 20000

/-- Presumed gross profit as % of the capital em giro (milli-percent).
Source: DL 422/1989 [corpo] art. 87 n.º 1 A) b) (vigor 2017-01-01). -/
def gpct : Zona → Banca → Int
  | .algarve, .simples => 10000 | .algarve, .dupla => 15000
  | .espinho, .simples => 21000 | .espinho, .dupla => 35000
  | .estoril, .simples => 21000 | .estoril, .dupla => 35000
  | .figueira, .simples => 21000 | .figueira, .dupla => 35000
  | .funchal, .simples => 3000 | .funchal, .dupla => 4500
  | .troia, .simples => 1000 | .troia, .dupla => 2500
  | .vidago, .simples => 1000 | .vidago, .dupla => 2500
  | .portoSanto, .simples => 1000 | .portoSanto, .dupla => 2500
  | .povoa, .simples => 21000 | .povoa, .dupla => 35000
  | .acores, .simples => 3000 | .acores, .dupla => 4500

/-- Effective rate on the capital em giro, in units of 10⁻¹⁰ (so 1 % = 10⁸):
`p1 + gpct·p2` — the two parcels of art. 85 with the art. 87 A) presumed profit as second base.
Source: DL 422/1989 [corpo] arts. 85 1)–2), 87 n.º 1 A) a)–b) (vigor 2017-01-01). -/
def eff (z : Zona) (b : Banca) (k : Nat) : Int := p1 z b k * 100000 + gpct z b * p2 z k

/-- Monthly banked-game tax on capital `c` (cents) used in the previous month, in 10⁻¹⁰ cent.
Source: DL 422/1989 [corpo] art. 87 n.º 1 A) a) (vigor 2017-01-01); art. 88 (monthly payment). -/
def bancadoTax (c : Int) (z : Zona) (b : Banca) (q : Nat) : Int := c * eff z b (qcls q)

/-- Slot machines: banked-game regime with the *bancas simples* bases, on a capital fixed by the
inspectorate (a parameter `c`). Source: DL 422/1989 [corpo] art. 87 n.º 1 C) a)–b) (vigor 2017-01-01);
art. 85 4) (same bases for capital fixed by the IGJ). -/
def machineTax (c : Int) (z : Zona) (q : Nat) : Int := bancadoTax c z .simples q

theorem qcls_le (q : Nat) : qcls q ≤ 4 := by unfold qcls; (repeat' split) <;> omega

theorem qcls_mono {q q' : Nat} (h : q ≤ q') : qcls q ≤ qcls q' := by
  unfold qcls; (repeat' split) <;> omega

def bancas : List Banca := [.simples, .dupla]
theorem Banca.mem (b : Banca) : b ∈ bancas := by cases b <;> decide

theorem eff_mono_cls_table :
    ∀ z ∈ Zona.all, ∀ b ∈ bancas, ∀ k < 5, ∀ k' < 5, k ≤ k' →
      p1 z b k ≤ p1 z b k' ∧ p2 z k ≤ p2 z k' ∧ eff z b k ≤ eff z b k' := by decide

/-- **Rates and the effective burden never decrease with the age of the concession** (∀ zone,
bank model, quinquennia q ≤ q'). -/
theorem eff_mono_q (z : Zona) (b : Banca) {q q' : Nat} (h : q ≤ q') :
    p1 z b (qcls q) ≤ p1 z b (qcls q') ∧ p2 z (qcls q) ≤ p2 z (qcls q') ∧
      eff z b (qcls q) ≤ eff z b (qcls q') :=
  eff_mono_cls_table z (Zona.mem_all z) b (Banca.mem b) _ (by have := qcls_le q; omega) _
    (by have := qcls_le q'; omega) (qcls_mono h)

theorem eff_nonneg_table : ∀ z ∈ Zona.all, ∀ b ∈ bancas, ∀ k < 5, 0 < eff z b k := by decide

theorem eff_pos (z : Zona) (b : Banca) (q : Nat) : 0 < eff z b (qcls q) :=
  eff_nonneg_table z (Zona.mem_all z) b (Banca.mem b) _ (by have := qcls_le q; omega)

/-- The banked tax is monotone in the capital and in the age of the concession (∀). -/
theorem bancadoTax_mono (z : Zona) (b : Banca) {c c' : Int} {q q' : Nat} (hc0 : 0 ≤ c)
    (hc : c ≤ c') (hq : q ≤ q') : bancadoTax c z b q ≤ bancadoTax c' z b q' := by
  unfold bancadoTax
  have h1 := (eff_mono_q z b hq).2.2
  have h2 := eff_pos z b q
  calc c * eff z b (qcls q) ≤ c * eff z b (qcls q') := Int.mul_le_mul_of_nonneg_left h1 hc0
    _ ≤ c' * eff z b (qcls q') := Int.mul_le_mul_of_nonneg_right hc (by omega)

theorem dupla_gt_simples_table :
    ∀ z ∈ Zona.all, ∀ k < 5, eff z .simples k < eff z .dupla k := by decide

/-- A *banca dupla* is always taxed more than a *banca simples* on the same capital (∀). -/
theorem dupla_gt_simples (z : Zona) (q : Nat) {c : Int} (hc : 0 < c) :
    bancadoTax c z .simples q < bancadoTax c z .dupla q := by
  unfold bancadoTax
  exact Int.mul_lt_mul_of_pos_left
    (dupla_gt_simples_table z (Zona.mem_all z) _ (by have := qcls_le q; omega)) hc

def smallThree (z : Zona) : Bool := z == .troia || z == .vidago || z == .portoSanto

theorem dupla_twice_table :
    ∀ z ∈ Zona.all, ∀ k < 5,
      (2 * eff z .simples k < eff z .dupla k ↔ (smallThree z = true ∧ k = 1)) := by decide

/-- **Double banks cost more than two single banks exactly in Tróia, Vidago-Pedras Salgadas and
Porto Santo during the 2.º quinquénio** (∀ capital > 0): 0,5625 % vs 2 × 0,275 %; everywhere
else a double bank costs at most twice a single one (equality in their 1.º quinquénio). -/
theorem dupla_gt_twice_iff (z : Zona) (q : Nat) {c : Int} (hc : 0 < c) :
    2 * bancadoTax c z .simples q < bancadoTax c z .dupla q ↔ (smallThree z = true ∧ q = 2) := by
  have hk := qcls_le q
  have ht := dupla_twice_table z (Zona.mem_all z) (qcls q) (by omega)
  unfold bancadoTax
  have e : 2 * (c * eff z .simples (qcls q)) = c * (2 * eff z .simples (qcls q)) := by
    rw [← Int.mul_assoc, Int.mul_comm 2 c, Int.mul_assoc]
  rw [e]
  have hq : qcls q = 1 ↔ q = 2 := by unfold qcls; (repeat' split) <;> omega
  constructor
  · intro h
    have := (Int.mul_lt_mul_left hc).1 h
    exact ⟨(ht.1 this).1, hq.1 (ht.1 this).2⟩
  · rintro ⟨h1, h2⟩
    exact Int.mul_lt_mul_of_pos_left (ht.2 ⟨h1, hq.2 h2⟩) hc

theorem zone_chain_table : ∀ b ∈ bancas, ∀ k < 5,
    eff .troia b k ≤ eff .funchal b k ∧ eff .funchal b k ≤ eff .algarve b k ∧
    eff .algarve b k < eff .espinho b k ∧ eff .espinho b k < eff .estoril b k ∧
    eff .vidago b k = eff .troia b k ∧ eff .portoSanto b k = eff .troia b k ∧
    eff .acores b k = eff .funchal b k ∧ eff .figueira b k = eff .espinho b k ∧
    eff .povoa b k = eff .espinho b k := by decide

/-- **Total burden order of the zones** (∀ bank model, quinquennium): Tróia = Vidago = Porto Santo
≤ Funchal = Açores ≤ Algarve < Espinho = Figueira = Póvoa < Estoril. In particular Estoril is the
heaviest zone at every age. -/
theorem estoril_heaviest (z : Zona) (b : Banca) (q : Nat) :
    eff z b (qcls q) ≤ eff .estoril b (qcls q) := by
  have hk := qcls_le q
  have h := zone_chain_table b (Banca.mem b) (qcls q) (by omega)
  cases z <;> omega

/-- **Rates converge, burdens do not.** From the 6.º quinquénio the favoured zones pay exactly the
"restantes zonas" percentages of art. 85 (both parcels), yet their effective burden stays strictly
lower, because art. 87 A) b) presumes a lower gross profit for them (∀ favoured zone, ∀ q ≥ 6). -/
theorem converge_rates_not_burden (z : Zona) (b : Banca) (hz : favoured z = true) {q : Nat}
    (hq : 6 ≤ q) :
    p1 z b (qcls q) = p1 .espinho b (qcls q) ∧ p2 z (qcls q) = p2 .espinho (qcls q) ∧
      eff z b (qcls q) < eff .espinho b (qcls q) := by
  have : qcls q = 4 := by unfold qcls; (repeat' split) <;> omega
  rw [this]
  have t : ∀ z ∈ Zona.all, ∀ b ∈ bancas, favoured z = true →
      p1 z b 4 = p1 .espinho b 4 ∧ p2 z 4 = p2 .espinho 4 ∧ eff z b 4 < eff .espinho b 4 := by
    decide
  exact t z (Zona.mem_all z) b (Banca.mem b) hz

/-- Size of each quinquennial step of the effective rate. -/
def step (z : Zona) (b : Banca) (k : Nat) : Int := eff z b (k + 1) - eff z b k

theorem largest_step_table : ∀ z ∈ Zona.all, ∀ b ∈ bancas, favoured z = true →
    ((∀ k < 3, step z b k ≤ step z b 3) ↔ z ≠ .algarve) := by decide

/-- **The 6.º-quinquénio cliff.** For every favoured zone except the Algarve, the jump into the
"demais quinquénios" (5.º → 6.º) is the largest increase of the whole schedule (Tróia, simples:
0,45 % → 0,75 %, ×5/3); in the Algarve the largest step is 3.º → 4.º, because its high presumed
profit (10 % / 15 %) makes the second parcel's jump from 15 % to 20 % dominate. -/
theorem largest_step_iff (z : Zona) (b : Banca) (hz : favoured z = true) :
    (∀ k < 3, step z b k ≤ step z b 3) ↔ z ≠ .algarve :=
  largest_step_table z (Zona.mem_all z) b (Banca.mem b) hz

/-- In the Algarve the 3.º → 4.º step (class 2 → 3) is strictly the largest, for both bank models. -/
theorem algarve_largest_step (b : Banca) :
    ∀ k < 4, k ≠ 2 → step .algarve b k < step .algarve b 2 := by
  cases b <;> decide

/-- Strict jump at the 6.º quinquénio for every favoured zone (∀ capital > 0). -/
theorem cliff_6th (z : Zona) (b : Banca) (hz : favoured z = true) {c : Int} (hc : 0 < c) :
    bancadoTax c z b 5 < bancadoTax c z b 6 := by
  unfold bancadoTax
  apply Int.mul_lt_mul_of_pos_left _ hc
  have t : ∀ z ∈ Zona.all, ∀ b ∈ bancas, favoured z = true → eff z b 3 < eff z b 4 := by decide
  exact t z (Zona.mem_all z) b (Banca.mem b) hz

/-! ## 2. Art. 86 — non-banked games and bingo -/

/-- % on the "receita cobrada dos pontos"; n.º 1 only lists the favoured zones, so other zones get
`none` (the consolidated text has no rate for Estoril, Espinho, Figueira da Foz, Póvoa).
Source: DL 422/1989 [corpo] art. 86 n.º 1 (vigor 2017-01-01). -/
def pontosRate (z : Zona) (k : Nat) : Option Int :=
  if favoured z then some (match k with | 0 => 5000 | 1 => 6000 | 2 => 7500 | 3 => 10000 | _ => 20000)
  else none

/-- **Non-banked vs banked rates.** In the favoured zones the non-banked rate is exactly half of
the banked second-parcel rate in every quinquennium except the 2.º (6 % instead of 6,25 %), and
equal to it from the 6.º on (∀ q). -/
theorem pontos_vs_p2 (z : Zona) (hz : favoured z = true) (q : Nat) :
    ∃ r, pontosRate z (qcls q) = some r ∧ r ≤ p2 z (qcls q) ∧
      (qcls q < 4 → (2 * r = p2 z (qcls q) ↔ q ≠ 2)) ∧ (6 ≤ q → r = p2 z (qcls q)) := by
  have hk := qcls_le q
  have hq2 : qcls q = 1 ↔ q = 2 := by unfold qcls; (repeat' split) <;> omega
  have hq6 : 6 ≤ q ↔ qcls q = 4 := by unfold qcls; (repeat' split) <;> omega
  unfold pontosRate p2; rw [hz]; simp only [if_true]
  rcases (show qcls q = 0 ∨ qcls q = 1 ∨ qcls q = 2 ∨ qcls q = 3 ∨ qcls q = 4 by omega)
    with h | h | h | h | h <;> rw [h] at hq2 hq6 ⊢ <;> simp <;> omega

/-- The three literal bingo tiers of art. 86 n.º 2 ("até", "entre … e", "superiores a"), with the
annual thresholds `t1 < t2` (150 000 / 250 000 contos of 1988, indexed by n.º 3: parameters).
Source: DL 422/1989 [corpo] art. 86 n.ºs 2–3 (vigor 2017-01-01). -/
def tier1 (t1 x : Int) : Prop := x ≤ t1
def tier2 (t1 t2 x : Int) : Prop := t1 ≤ x ∧ x ≤ t2
def tier3 (t2 x : Int) : Prop := t2 < x

/-- **The tiers overlap at exactly one point.** "até 150000" and "entre 150000 e 250000" both
include the first threshold, so at x = t1 two rates (r and 2r) are literally applicable; the
second boundary is clean ("superiores a"). The tiers cover every amount (∀ t1 < t2). -/
theorem bingo_tiers (t1 t2 x : Int) (h : t1 < t2) :
    ((tier1 t1 x ∧ tier2 t1 t2 x) ↔ x = t1) ∧ ¬ (tier2 t1 t2 x ∧ tier3 t2 x) ∧
      ¬ (tier1 t1 x ∧ tier3 t2 x) ∧ (tier1 t1 x ∨ tier2 t1 t2 x ∨ tier3 t2 x) := by
  unfold tier1 tier2 tier3; omega

/-- Reading W ("whole amount"): the multiple applies to the entire annual receipts.
Tax in 10⁻⁵ of the money unit, `r` in milli-percent. -/
def wholeTax (r t1 t2 x : Int) : Int :=
  if x ≤ t1 then r * x else if x ≤ t2 then 2 * r * x else 3 * r * x

/-- Reading M ("escalões"): each multiple applies only to the slice in its tier. -/
def margTax (r t1 t2 x : Int) : Int :=
  if x ≤ t1 then r * x else if x ≤ t2 then r * t1 + 2 * r * (x - t1)
  else r * t1 + 2 * r * (t2 - t1) + 3 * r * (x - t2)

/-- **Reading W has a net-income cliff** (∀ r, t1 < t2): just above the first threshold the
receipts net of tax fall whenever the excess d satisfies d·(1 − 2r) < r·t1.
So the whole-amount reading makes higher receipts yield less after-tax income. -/
theorem whole_net_cliff (r t1 t2 d : Int) (hr : 0 < r) (ht : 0 < t1) (hd : 0 < d) (h2 : t1 + d ≤ t2)
    (hsmall : d * (100000 - 2 * r) < r * t1) :
    (t1 + d) * 100000 - wholeTax r t1 t2 (t1 + d) < t1 * 100000 - wholeTax r t1 t2 t1 := by
  unfold wholeTax
  rw [if_neg (by omega), if_pos h2, if_pos (Int.le_refl _)]
  grind

/-- **Reading M is monotone** (∀ r ≥ 0, t1 ≤ t2): more receipts never mean less tax. -/
theorem marg_mono (r t1 t2 x y : Int) (hr : 0 ≤ r) (ht : t1 ≤ t2) (hxy : x ≤ y) :
    margTax r t1 t2 x ≤ margTax r t1 t2 y := by
  unfold margTax
  have m1 : ∀ a b : Int, a ≤ b → r * a ≤ r * b := fun a b h => Int.mul_le_mul_of_nonneg_left h hr
  have k2 : ∀ a b : Int, a ≤ b → 2 * r * a ≤ 2 * r * b :=
    fun a b h => Int.mul_le_mul_of_nonneg_left h (by omega)
  have k3 : ∀ a b : Int, a ≤ b → 3 * r * a ≤ 3 * r * b :=
    fun a b h => Int.mul_le_mul_of_nonneg_left h (by omega)
  have z2 : ∀ a : Int, 0 ≤ a → 0 ≤ 2 * r * a := fun a h => Int.mul_nonneg (by omega) h
  have z3 : ∀ a : Int, 0 ≤ a → 0 ≤ 3 * r * a := fun a h => Int.mul_nonneg (by omega) h
  have i1 := m1 x y hxy
  have i2 : x ≤ t1 → r * x ≤ r * t1 := m1 x t1
  have i3 : t1 ≤ x → x ≤ t2 → 2 * r * (x - t1) ≤ 2 * r * (t2 - t1) := fun _ h => k2 _ _ (by omega)
  have i4 := k2 (x - t1) (y - t1) (by omega)
  have i5 := k3 (x - t2) (y - t2) (by omega)
  have i6 : t1 ≤ y → 0 ≤ 2 * r * (y - t1) := fun h => z2 _ (by omega)
  have i7 : t2 ≤ y → 0 ≤ 3 * r * (y - t2) := fun h => z3 _ (by omega)
  have i8 := z2 (t2 - t1) (by omega)
  (repeat' split) <;> omega

/-- **Exact gap between the readings** (∀ r, t1, t2): in the 2nd tier W exceeds M by r·t1, in the
3rd tier by r·(t1 + t2). -/
theorem whole_minus_marg (r t1 t2 x : Int) :
    (t1 < x → x ≤ t2 → wholeTax r t1 t2 x - margTax r t1 t2 x = r * t1) ∧
    (t1 < x → t2 < x → wholeTax r t1 t2 x - margTax r t1 t2 x = r * (t1 + t2)) := by
  unfold wholeTax margTax
  constructor
  · intro h1 h2; rw [if_neg (by omega), if_pos h2, if_neg (by omega), if_pos h2]; grind
  · intro h1 h2; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]; grind

/-- Rounding of the indexed thresholds "para a dezena de contos imediatamente inferior"
(amounts in escudos; 1 dezena de contos = 10 000$00). Source: DL 422/1989 [corpo] art. 86 n.º 3. -/
def roundDezena (x : Int) : Int := x / 10000 * 10000

theorem roundDezena_props (x y : Int) (h : x ≤ y) :
    roundDezena x ≤ x ∧ x - roundDezena x < 10000 ∧ roundDezena x ≤ roundDezena y ∧
      roundDezena (roundDezena x) = roundDezena x := by
  unfold roundDezena; omega

/-! ## 3. Art. 84 — allocation of the special gaming tax -/

/-- Annual cap of the Fundo Especial de Segurança Social dos Profissionais de Banca dos Casinos:
€ 3 500 000 = 350 000 000 cents. Source: DL 422/1989 [corpo] art. 84 n.º 5 (vigor 2018-01-01). -/
def fundCap : Int := 350000000

/-- Uncapped fund share, 2,8 % of the tax `t` (cents), in 10⁻⁵ cent.
Source: DL 422/1989 [corpo] art. 84 n.º 4 (vigor 2018-01-01). -/
def fundRaw (t : Int) : Int := t * 2800

/-- Excess above the cap, in 10⁻⁵ cent. Source: art. 84 n.º 5. -/
def excess (t : Int) : Int := if fundRaw t ≤ fundCap * 100000 then 0 else fundRaw t - fundCap * 100000

/-- Shares in 10⁻⁷ cent (so that 80 %/20 % of the excess is exact).
Source: DL 422/1989 [corpo] art. 84 n.ºs 3–5 (vigor 2018-01-01): ITP 75,70 %, OGE 19 %,
FFC 2,5 %, fund 2,8 % capped at € 3 500 000, excess split 80 % / 20 % ITP / OGE. -/
def fund7 (t : Int) : Int := (fundRaw t - excess t) * 100
def itp7 (t : Int) : Int := t * 75700 * 100 + excess t * 80
def oge7 (t : Int) : Int := t * 19000 * 100 + excess t * 20
def ffc7 (t : Int) : Int := t * 2500 * 100

/-- **Conservation** (∀ tax amount): the four shares always add up to the whole tax. -/
theorem alloc_sum (t : Int) : fund7 t + itp7 t + oge7 t + ffc7 t = t * 10000000 := by
  unfold fund7 itp7 oge7 ffc7 excess fundRaw fundCap; split <;> omega

/-- n.º 4's deduction is not proportional: the 2,8 % comes 1,8 pp from the 77,5 % and 1 pp from
the 20 % (9 : 5), whereas a pro-rata deduction would take 2,8·77,5/97,5 ≈ 2,226 pp from the first.
Stated as: 75 700 / 19 000 ≠ 77 500 / 20 000, ∀-free but the point is n.º 4 overrides n.º 3. -/
theorem art84_not_prorata : 75700 * 20000 ≠ 77500 * 19000 ∧ 77500 - 75700 = 1800 ∧
    20000 - 19000 = 1000 := by decide

/-- **Monotone shares** (∀ t ≤ t', t ≥ 0): every beneficiary's share is non-decreasing in the tax;
the fund saturates at the cap. -/
theorem alloc_mono {t t' : Int} (h0 : 0 ≤ t) (h : t ≤ t') :
    fund7 t ≤ fund7 t' ∧ itp7 t ≤ itp7 t' ∧ oge7 t ≤ oge7 t' ∧ ffc7 t ≤ ffc7 t' ∧
      fund7 t' ≤ fundCap * 10000000 := by
  unfold fund7 itp7 oge7 ffc7 excess fundRaw fundCap; (repeat' split) <;> omega

/-- **Above the cap the marginal shares differ from both n.º 3 and n.º 4** (∀ t above the
threshold € 125 000 000, ∀ d ≥ 0): each extra euro goes 77,94 % to ITP and 19,56 % to the OGE (plus
2,5 % FFC, 0 % fund) — ITP's *marginal* share exceeds its n.º 3 share of 77,5 %, the OGE's is
below its 20 % (for totals see `itp_total_above_iff`), because the cap's surplus is split 80/20 rather than in the 75,7/19 ratio. -/
theorem marginal_above_cap {t d : Int} (ht : fundCap * 100000 ≤ fundRaw t) (hd : 0 ≤ d) :
    itp7 (t + d) - itp7 t = d * 7794000 ∧ oge7 (t + d) - oge7 t = d * 1956000 ∧
      fund7 (t + d) = fund7 t := by
  unfold itp7 oge7 fund7 excess fundRaw fundCap at *; (repeat' split) <;> omega

/-- **Total (not marginal) shares.** ITP's *total* share exceeds the n.º 3 figure of 77,5 % only
when the tax exceeds € 636 363 636,36 (∀ t ≥ 0, cents); the OGE's total share stays below 20 % for
every positive tax. -/
theorem itp_total_above_iff (t : Int) (h : 0 ≤ t) :
    (t * 7750000 < itp7 t ↔ 63636363636 < t) ∧ (0 < t → oge7 t < t * 2000000) := by
  unfold itp7 oge7 excess fundRaw fundCap; constructor <;> split <;> omega

/-- The 20 % of the whole tax that the tourism fund must apply in the casino municipalities
(n.º 3) always fits within ITP's share after the n.º 4/5 reallocation (∀ t ≥ 0). -/
theorem municipal_fits (t : Int) (h : 0 ≤ t) : t * 20000 * 100 ≤ itp7 t := by
  unfold itp7 excess fundRaw fundCap; split <;> omega

/-! ## 4. Art. 17 (equity), art. 88 (payment date), art. 89 (avença), art. 58 (bet maxima) -/

/-- Equity ratio requirement: ≥ 30 % of net assets, 40 % from the 6th year after the contract.
`y` = contract year (1-based); "a partir do sexto ano posterior à celebração" is read as y ≥ 6
(a modelling choice; counting the sexto ano *after* the signing year would give y ≥ 7).
Source: DL 422/1989 [corpo] art. 17 n.º 1 (vigor 2015-05-04). -/
def art17ok (y : Nat) (equity assets : Int) : Prop :=
  if 6 ≤ y then equity * 100 ≥ 40 * assets else equity * 100 ≥ 30 * assets

/-- Online operators' financial autonomy ≥ 35 % (the default; n.º 2 lets the regulator fix a
different percentage, not modelled). Source: DL 66/2015 [anexo] art. 16 n.º 2 (vigor 1900-01-01). -/
def rjo16ok (equity assets : Int) : Prop := equity * 100 ≥ 35 * assets

/-- **The land-based test only tightens over time** (∀ years y ≤ y', ∀ balance sheet with
non-negative assets): compliance in a later year implies compliance in every earlier year. -/
theorem art17_antitone {y y' : Nat} (h : y ≤ y') (e a : Int) (ha : 0 ≤ a) :
    art17ok y' e a → art17ok y e a := by
  unfold art17ok; (repeat' split) <;> omega

/-- **Land vs online** (∀ balance sheet, a ≥ 0): a casino concessionaire past its 5th year
necessarily satisfies the online 35 % test, and an online operator satisfies the casino test of
years 1–5, but neither converse holds (witnesses with ratios 32 % and 37 %). -/
theorem land_vs_online (e a : Int) (ha : 0 ≤ a) :
    (art17ok 6 e a → rjo16ok e a) ∧ (rjo16ok e a → art17ok 1 e a) ∧
      (art17ok 1 32 100 ∧ ¬ rjo16ok 32 100) ∧ (rjo16ok 37 100 ∧ ¬ art17ok 6 37 100) := by
  unfold art17ok rjo16ok; simp; omega

/-- Due date for month `m` of year `y`: day 15 of the following month.
Source: DL 422/1989 [corpo] art. 88 (vigor 1900-01-01); same rule for the IEJO in
DL 66/2015 [anexo] art. 88 n.º 2 (vigor 1900-01-01). -/
def due15 (y m : Nat) : Date := if m = 12 then ⟨y + 1, 1, 15⟩ else ⟨y, m + 1, 15⟩

def lastDay (y m : Nat) : Date := ⟨y, m, Date.daysInMonth y m⟩

theorem leap_iff (y : Nat) : Date.isLeap y = true ↔ ((y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0) := by
  simp [Date.isLeap]

theorem feb_gap (y : Nat) (hy : 1 ≤ y) :
    Date.toDays ⟨y, 3, 15⟩ = Date.toDays ⟨y, 2, Date.daysInMonth y 2⟩ + 15 := by
  have hl := leap_iff y
  have e1 : Date.toDays ⟨y, 3, 15⟩ = 365 * y + y / 4 - y / 100 + y / 400 + 14 := by
    simp [Date.toDays]
  have e2 : ∀ d, Date.toDays ⟨y, 2, d⟩ =
      365 * (y-1) + (y-1) / 4 - (y-1) / 100 + (y-1) / 400 + 337 + (d - 1) := by
    intro d; simp [Date.toDays]
  rw [e1, e2]
  unfold Date.daysInMonth
  cases h : Date.isLeap y
  · simp only [h, Bool.false_eq_true, false_iff] at hl; simp only [Bool.false_eq_true, if_false]; omega
  · simp only [h, true_iff] at hl; simp only [if_true]; omega

/-- **The payment window is always exactly 15 days after the month's end** (∀ year ≥ 1, month),
including February of leap years and December. -/
theorem due15_gap (y m : Nat) (hy : 1 ≤ y) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    (due15 y m).toDays = (lastDay y m).toDays + 15 := by
  unfold due15 lastDay
  rcases (show m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
    m = 11 ∨ m = 12 by omega) with h|h|h|h|h|h|h|h|h|h|h|h <;> subst h
  case inr.inl => exact feb_gap y hy
  all_goals (simp only [Date.toDays, Date.daysInMonth]; simp)

/-- Admissible avença periods (months). Source: DL 422/1989 [corpo] art. 89 n.º 3 (vigor 1900-01-01). -/
def avencaOk (permanent : Bool) (n : Nat) : Prop :=
  6 ≤ n ∧ (if permanent then n ≤ 24 else n ≤ 12)

theorem avenca_nested (n : Nat) : avencaOk false n → avencaOk true n := by
  unfold avencaOk; simp; omega

/-- Maximum stake on a marking paying `k` to 1: prize + stake ≤ 5,5 % of the bank's initial capital
`c` (cents, ≥ 0). Source: DL 422/1989 [corpo] art. 58 n.º 2 (vigor 2005-02-18). -/
def maxStake (c k : Nat) : Nat := c * 5500 / (100000 * (k + 1))

/-- **Bet maxima are antitone in the odds and the bound is sharp** (∀ c, k). -/
theorem maxStake_props (c k k' : Nat) (h : k ≤ k') :
    maxStake c k' ≤ maxStake c k ∧ maxStake c k * (k + 1) * 100000 ≤ c * 5500 ∧
      c * 5500 < (maxStake c k + 1) * (k + 1) * 100000 := by
  unfold maxStake
  refine ⟨Nat.div_le_div_left (Nat.mul_le_mul_left _ (by omega)) (by omega), ?_, ?_⟩
  · have := Nat.div_mul_le_self (c * 5500) (100000 * (k + 1))
    rw [Nat.mul_assoc, Nat.mul_comm (k+1)]; exact this
  · have := Nat.lt_div_mul_add (a := c * 5500) (b := 100000 * (k + 1)) (by omega)
    rw [Nat.mul_assoc, Nat.mul_comm (k+1), Nat.add_mul, Nat.one_mul]
    exact this

/-! ## 5. Access to casinos and gaming rooms (arts. 29, 34, 36; RJO art. 6) -/

structure Visitor where
  age : Nat
  after22 : Bool
  accompanied : Bool       -- by the encarregado de educação
  policeOnDuty : Bool      -- art. 34 n.º 2 a)
  adminGuest : Bool        -- art. 34 n.º 1 e), guest accompanied by an administrator
  armed : Bool             -- art. 36 n.º 2 e)
  uniformedMilitary : Bool -- art. 36 n.º 2 c)
  employeeOffDuty : Bool   -- art. 36 n.º 2 d)
  deriving DecidableEq, Repr

/-- Casino-entry bar of art. 29 n.º 2 a): after 22h, under 14, unless "maiores de 10 anos" and
accompanied. `strict = true` reads "maior de 10" as age > 10, `false` as age ≥ 10 (the complement
of "menor de 10"). Source: DL 422/1989 [corpo] art. 29 n.º 2 a) (vigor 2005-02-18). -/
def barred29a (strict : Bool) (v : Visitor) : Bool :=
  v.after22 && decide (v.age < 14) &&
    !((if strict then decide (10 < v.age) else decide (10 ≤ v.age)) && v.accompanied)

/-- Gaming-room bars. Source: DL 422/1989 [corpo] art. 36 n.º 2 a), c), d), e) (vigor 2019-02-10). -/
def barred36 (v : Visitor) : Bool :=
  decide (v.age < 18) || v.uniformedMilitary || v.employeeOffDuty || v.armed

/-- Free entry (without the right to play). Source: DL 422/1989 [corpo] art. 34 n.º 1 e),
n.º 2 a) (vigor 2011-12-01). -/
def free34 (v : Visitor) : Bool := v.policeOnDuty || v.adminGuest

/-- The two readings of "maiores de 10 anos" differ exactly for an accompanied 10-year-old after
22h (∀ visitors). -/
theorem readings_29a_differ (v : Visitor) :
    barred29a true v ≠ barred29a false v ↔ (v.after22 = true ∧ v.age = 10 ∧ v.accompanied = true) := by
  obtain ⟨a, b, c, _, _, _, _, _⟩ := v
  unfold barred29a
  rcases (show a < 10 ∨ a = 10 ∨ 10 < a by omega) with h | h | h
  · have h1 : ¬ 10 < a := by omega
    have h2 : ¬ 10 ≤ a := by omega
    cases b <;> cases c <;> simp [h1, h2] <;> omega
  · subst h; cases b <;> cases c <;> simp
  · have h1 : 10 ≤ a := by omega
    cases b <;> cases c <;> simp [h, h1] <;> omega

/-- Anyone admissible to a gaming room passes the casino-entry age test under either reading (∀). -/
theorem room_implies_casino (strict : Bool) (v : Visitor) (h : barred36 v = false) :
    barred29a strict v = false := by
  unfold barred36 at h; unfold barred29a
  simp at h ⊢; intro _ h2; omega

/-- **Art. 34 and art. 36 collide** (∀ visitor): an on-duty police agent carrying a weapon, or a
minor guest of an administrator, has free entry under art. 34 and is barred by art. 36 n.º 2,
whose "independentemente" only overrides its own n.º 1, not art. 34. -/
theorem conflict_34_36 (v : Visitor)
    (h : (v.policeOnDuty = true ∧ v.armed = true) ∨ (v.adminGuest = true ∧ v.age < 18)) :
    free34 v = true ∧ barred36 v = true := by
  unfold free34 barred36
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> simp [h1, h2]

/-! ## 6. Crimes (arts. 108–111, 115) against the Código Penal general part -/

/-- A penal frame: maximum prison and maximum fine, both in sixths (of a month / of a day) so that
"agravadas de um terço" and "reduzida a metade" are exact. Minima are the CP general ones. -/
structure PFrame where
  pmax : Nat
  fmax : Nat
  deriving DecidableEq, Repr

/-- Source: DL 422/1989 [corpo] art. 108 n.º 1 (vigor 1900-01-01): "prisão até 2 anos e multa até 200 dias". -/
def f108 : PFrame := ⟨24 * 6, 200 * 6⟩
/-- Source: DL 422/1989 [corpo] art. 110 (vigor 1900-01-01): "prisão até 6 meses e multa até 50 dias". -/
def f110 : PFrame := ⟨6 * 6, 50 * 6⟩
/-- Source: DL 422/1989 [corpo] art. 115 (vigor 1900-01-01): same as art. 108. -/
def f115 : PFrame := ⟨24 * 6, 200 * 6⟩
/-- "agravadas de um terço". Source: DL 422/1989 [corpo] art. 109 (vigor 1900-01-01). -/
def agg3 (f : PFrame) : PFrame := ⟨f.pmax + f.pmax / 3, f.fmax + f.fmax / 3⟩
/-- "reduzida a metade" (of the maxima). Source: DL 422/1989 [corpo] art. 111 (vigor 1900-01-01). -/
def half (f : PFrame) : PFrame := ⟨f.pmax / 2, f.fmax / 2⟩
def f111 : PFrame := half f110

/-- CP general limits in the same units. Source: DL 48/1995 [corpo] art. 41 n.º 1 and art. 47
n.º 1 (vigor 2007-09-15): prison 1 month – 20 years, fine 10 – 360 days. -/
def cpPmin : Nat := 6
def cpPmax : Nat := 20 * 12 * 6
def cpFmin : Nat := 10 * 6
def cpFmax : Nat := 360 * 6

def PFrame.le (a b : PFrame) : Prop := a.pmax ≤ b.pmax ∧ a.fmax ≤ b.fmax
instance (a b : PFrame) : Decidable (a.le b) := inferInstanceAs (Decidable (_ ∧ _))

/-- **Penal ladder**: presence (111) < practice (110) < exploitation (108) = material (115) <
exploitation with minors (109), all within the CP general maxima and above its minima. -/
theorem penal_ladder :
    f111.le f110 ∧ f111 ≠ f110 ∧ f110.le f108 ∧ f110 ≠ f108 ∧ f108 = f115 ∧ f108.le (agg3 f108) ∧ agg3 f108 ≠ f108 ∧
    (agg3 f108).pmax ≤ cpPmax ∧ (agg3 f108).fmax ≤ cpFmax ∧ cpPmin ≤ f111.pmax ∧ cpFmin ≤ f111.fmax := by
  decide

/-- "Agravada de um terço" keeps a whole number of days iff the base is divisible by 3 (∀ n); so
art. 109 on the 200-day fine of art. 108 yields 266⅔ days, not a whole number of fine-days. -/
theorem third_integral (n : Nat) : (n + n / 3) * 3 = 4 * n ↔ n % 3 = 0 := by omega

theorem agg109_fraction : (agg3 f108).fmax = 1600 ∧ 1600 % 6 ≠ 0 := by decide

/-- **"Reduzida a metade" must apply to the maxima only.** If both limits were halved, art. 111's
minima (from the CP general part) would fall below the CP minima of art. 41 n.º 1 / 47 n.º 1;
halved minima would be ½ month of prison and 5 fine-days. -/
theorem halving_minima_breaks_CP :
    (half ⟨cpPmin, cpFmin⟩).pmax < cpPmin ∧ (half ⟨cpPmin, cpFmin⟩).fmax < cpFmin := by decide

theorem half_max_only_ok : cpPmin ≤ f111.pmax ∧ cpFmin ≤ f111.fmax ∧ cpPmin / 2 < cpPmin ∧
    cpFmin / 2 < cpFmin := by decide

/-! ## 7. Concessionaires' administrative fines (arts. 118–137) -/

/-- Maxima (escudos) of the per-infraction fines of arts. 121–130.
Source: DL 422/1989 [corpo] arts. 121, 122 a)–b), 123 a)–c), 124 n.ºs 1–2, 125, 128, 129,
130 n.ºs 1–2 (vigor 1990-01-01). Left out: art. 122 c) (per day, see `dailyMax`), art. 126 (already
in euros, € 1 500) and art. 127 (no maximum, see `multa127`). -/
def multaMax : List Int :=
  [5000000, 2500000, 5000000, 5000000, 2500000, 500000, 5000000, 2500000, 250000, 2500000, 400000,
   2000000, 600000]

/-- Fine limits under the three liability modes, in sixths of an escudo: dolo ×1, negligence ×⅔
(n.º 7), strict liability ×½ (n.º 8). Source: DL 422/1989 [corpo] art. 118 n.ºs 7–8 (vigor 1990-01-01). -/
def reduced (mode : Nat) (m : Int) : Int := if mode = 0 then 6 * m else if mode = 1 then 4 * m else 3 * m

/-- **Liability-mode ordering** (∀ limit ≥ 0): no-fault ≤ negligence ≤ dolo; the 2/3 – 1/2 scheme
grades strict liability below negligence. -/
theorem reduction_order (m : Int) (h : 0 ≤ m) : reduced 2 m ≤ reduced 1 m ∧ reduced 1 m ≤ reduced 0 m := by
  unfold reduced; simp; omega

/-- **The art. 118 n.º 7 cap is idle iff it is ≥ 3 333 333$33** (∀ cap C in escudos): it binds on
some art. 121–130 negligence maximum iff 3·C < 10 000 000. -/
theorem cap118_idle_iff (C : Int) : (∀ m ∈ multaMax, 2 * m ≤ 3 * C) ↔ 10000000 ≤ 3 * C := by
  simp [multaMax]; omega

/-- The cap n.º 7 actually names: "alínea b) do n.º 3 do artigo 17.º do DL 433/82 … com a redacção
que lhe foi dada pelo DL 356/89" (a static reference). Source: DL 356/1989 [decreto] art. 17
(n.º 3 b), as rewritten by that act): "3000000$00, em caso de negligência". -/
def cap118 : Int := 3000000

/-- **Under the static reference the cap binds** on exactly the four 5 000 000$ maxima (arts. 121,
122 b), 123 a), 124 n.º 1): ⅔ of them is 3 333 333$33 > 3 000 000$. The capped negligence maximum
still stays above the no-fault maximum of n.º 8 (½) for every listed fine. -/
theorem cap118_binds :
    ¬ (∀ m ∈ multaMax, 2 * m ≤ 3 * cap118) ∧
      (multaMax.filter (fun m => decide (3 * cap118 < 2 * m))) = [5000000, 5000000, 5000000, 5000000] ∧
      (∀ m ∈ multaMax, m ≤ 2 * cap118) := by
  refine ⟨?_, by decide, by decide⟩
  rw [cap118_idle_iff]; decide

/-- Dynamic reading (not the one n.º 7 writes): the *current* DL 433/1982 [corpo] art. 17 n.º 3
(vigor 2002-01-01) negligence maximum for legal persons, € 22 445,91, is ≥ 4 500 000$ at 200,482
PTE/€ (Reg. (CE) 2866/98, a parameter not in the DB), so under that reading the cap would be idle. -/
theorem rgco17_3_in_escudos : 4500000 * 100000 ≤ 2244591 * 200482 ∧
    (∀ m ∈ multaMax, 2 * m ≤ 3 * 4500000) := by decide

/-- Daily fine for investment delays: up to 50 000$ per day "até ao limite de 180 dias".
Source: DL 422/1989 [corpo] art. 122 c) (vigor 1990-01-01). -/
def dailyMax (n : Nat) : Int := 50000 * (min n 180 : Nat)

/-- Rescission ground: "o decurso de mais de 180 dias". Source: DL 422/1989 [corpo] art. 119 d). -/
def rescission (n : Nat) : Prop := 180 < n

/-- **Seamless hand-over** (∀ days of delay n ≥ 1): either the daily fine still accrues or the
rescission ground has opened, never both and never neither; the accumulated daily fine is monotone
and capped at 9 000 000$ — 1,8 × the largest single fine of the section. -/
theorem daily_vs_rescission (n n' : Nat) (h : 1 ≤ n) (hn : n ≤ n') :
    ((n ≤ 180 ∧ dailyMax n = 50000 * n) ↔ ¬ rescission n) ∧ dailyMax n ≤ dailyMax n' ∧
      dailyMax n ≤ 9000000 := by
  unfold dailyMax rescission; omega

/-- Loans in the casino: twice the amount lent, minimum 500 000$.
Source: DL 422/1989 [corpo] art. 127 (vigor 1990-01-01). -/
def multa127 (l : Int) : Int := max (2 * l) 500000

theorem multa127_props (l l' : Int) (h : l ≤ l') :
    multa127 l ≤ multa127 l' ∧ (multa127 l = 500000 ↔ l ≤ 250000) := by
  unfold multa127; omega

/-! ## 8. Contra-ordenações of employees and players (arts. 138–148) vs RGCO -/

structure CO where
  art : Nat
  minE : Int   -- escudos
  maxE : Int   -- escudos
  acc : Nat    -- accessory sanction, days (1 year = 365)
  deriving DecidableEq, Repr

/-- Source: DL 422/1989 [corpo] arts. 138 n.º 1, 139 (b and c), 140 n.º 1, 141 n.º 1, 142 n.º 1,
144 n.º 1, 145 n.º 1, 147 n.º 1, 148 (all vigor 1990-01-01). Art. 139 is split as 1390 (al. b))
and 1391 (al. c)). -/
def coTable : List CO :=
  [⟨138, 30000, 300000, 120⟩, ⟨1390, 10000, 100000, 90⟩, ⟨1391, 10000, 100000, 60⟩,
   ⟨140, 50000, 500000, 365⟩, ⟨141, 50000, 500000, 730⟩, ⟨142, 10000, 100000, 180⟩,
   ⟨144, 50000, 500000, 730⟩, ⟨145, 20000, 100000, 730⟩, ⟨147, 50000, 500000, 730⟩,
   ⟨148, 50000, 500000, 365⟩]

/-- Art. 146 (already in euros), in cents. Source: DL 422/1989 [corpo] art. 146 n.ºs 1, 3
(vigor 2005-02-18): € 300–1300 + 2 years; € 150–650 + 1 year. -/
def co146 : List (Int × Int × Nat) := [(30000, 130000, 730), (15000, 65000, 365)]

/-- RGCO art. 21 n.º 2: accessory sanctions b)–g) last at most two years.
Source: DL 433/1982 [corpo] art. 21 n.º 2 (vigor 1995-10-01). -/
def rgcoAccMax : Nat := 730

/-- **All accessory sanctions respect the RGCO two-year ceiling, five of them exactly at it**
(141, 144, 145, 147 and 146 n.º 1);
every escudo frame lies inside the RGCO art. 17 n.º 1 default range for natural persons
(€ 3,74 – € 3 740,98 at 200,482 PTE/€); 146 n.º 3 is exactly half of 146 n.º 1. -/
theorem co_within_rgco :
    (∀ c ∈ coTable, c.acc ≤ rgcoAccMax ∧ 374 * 200482 ≤ c.minE * 100000 ∧
        c.maxE * 100000 ≤ 374098 * 200482 ∧ c.minE < c.maxE) ∧
    (∀ c ∈ co146, c.2.2 ≤ rgcoAccMax) ∧
    (coTable.filter (fun c => c.acc == rgcoAccMax)).length = 4 ∧
    co146 = [(30000, 130000, 730), (30000 / 2, 130000 / 2, 730 / 2)] := by decide

/-- **Coima and accessory sanction rank the infractions inconsistently.** Number of ordered pairs
(a, b) of the table where a has a strictly lower maximum coima but a strictly longer accessory
sanction: exactly 4 — 142 vs 138 (100 000$ + 180 days vs 300 000$ + 120 days), and 145 vs 138, 140
and 148 (100 000$ + 2 years vs up to 500 000$ + ≤ 1 year). -/
theorem co_rank_inversions :
    ((coTable.flatMap fun a => coTable.map fun b => (a, b)).filter
      (fun p => decide (p.1.maxE < p.2.maxE) && decide (p.2.acc < p.1.acc))).map
        (fun p => (p.1.art, p.2.art)) = [(142, 138), (145, 138), (145, 140), (145, 148)] := by decide

/-- All frames have max = 10 × min except art. 145 (5 ×). -/
theorem co_ratio : ∀ c ∈ coTable, (c.maxE = 10 * c.minE ↔ c.art ≠ 145) := by decide

/-- RGCO art. 27 limitation periods (years) on a maximum in cents.
Source: DL 433/1982 [corpo] art. 27 a)–c) (vigor 2001-12-29): ≥ € 49 879,79 → 5; ≥ € 2 493,99 → 3; else 1. -/
def presc (cents : Int) : Nat := if 4987979 ≤ cents then 5 else if 249399 ≤ cents then 3 else 1

/-- Exact reading: compare escudos with the euro thresholds at the exact rate. -/
def prescExact (e : Int) : Nat :=
  if 4987979 * 200482 ≤ e * 100000 then 5 else if 249399 * 200482 ≤ e * 100000 then 3 else 1

/-- Rounded reading: first convert to the nearest cent (Reg. (CE) 1103/97 art. 5), then compare. -/
def toCentsRound (e : Int) : Int := (e * 200000 + 200482) / 400964
def prescRound (e : Int) : Nat := presc (toCentsRound e)

/-- **Rounding never shortens the limitation period** (∀ escudo amount). -/
theorem prescRound_ge (e : Int) : prescExact e ≤ prescRound e := by
  unfold prescExact prescRound presc toCentsRound; (repeat' split) <;> omega

/-- **The 500 000$ maxima sit on the RGCO threshold** (arts. 140, 141, 144, 147, 148; these are in
Secções III–IV, so art. 137's 5-year term does not reach them): with cent rounding they are
€ 2 493,99 and prescribe in 3 years, with the exact rate (2 493,9895 €) in 1 year. All the other
employee/player maxima prescribe in 1 year under both readings. -/
theorem co_prescription :
    ∀ c ∈ coTable, prescExact c.maxE = 1 ∧ prescRound c.maxE = (if c.maxE = 500000 then 3 else 1) := by
  decide

/-! ## 9. RJO (DL 66/2015) — IEJO and coimas -/

/-- IEJO rates (milli-percent). Source: DL 66/2015 [anexo] art. 89 n.º 2 (25 % of gross revenue,
fortuna ou azar), art. 90 n.ºs 1–3 (8 % of stakes, sports à cota), n.º 7 (35 % of commissions,
P2P), art. 91 n.º 2 (25 %, hippic mutual), n.º 6 (8 %, hippic à cota) (vigor 2020-04-01). -/
def iejoGGR : Int := 25000
def iejoStake : Int := 8000
def iejoP2P : Int := 35000

/-- **A stake-based IEJO can exceed the operator's whole revenue** (∀ stakes S ≥ 0, gross revenue
G): 8 % of stakes exceeds G iff the hold margin is below 8 %, and it exceeds the 25 % GGR tax
iff the margin is below 32 %. -/
theorem stake_tax_vs_ggr (S G : Int) :
    (G * 100000 < S * iejoStake ↔ 100 * G < 8 * S) ∧
      (G * iejoGGR < S * iejoStake ↔ 25 * G < 8 * S) := by
  unfold iejoGGR iejoStake; omega

/-- Final shares (units 10⁻⁸ of the IEJO) for fortuna ou azar: 37 % SRIJ, then 77 / 20 / 2,5 / 0,5 %
of the net. Source: DL 66/2015 [anexo] art. 89 n.ºs 8–9 (vigor 2020-04-01). -/
def casinoShares (t : Int) : List Int :=
  [t * 3700 * 10000, t * 6300 * 7700, t * 6300 * 2000, t * 6300 * 250, t * 6300 * 50]
/-- Sports à cota: 25 % SRIJ, 37,5 % sports entities, net split 3,17/48,05/22,88/5,24/20,66 %.
Source: DL 66/2015 [anexo] art. 90 n.ºs 9–10 (vigor 2020-04-01). -/
def sportsShares (t : Int) : List Int :=
  [t * 2500 * 10000, t * 3750 * 10000, t * 3750 * 317, t * 3750 * 4805, t * 3750 * 2288,
   t * 3750 * 524, t * 3750 * 2066]
/-- Hippic: 15 % SRIJ, 42,5 % equine sector, net 59/40/1 %.
Source: DL 66/2015 [anexo] art. 91 n.ºs 12–13 (vigor 2020-04-01). -/
def hippicShares (t : Int) : List Int :=
  [t * 1500 * 10000, t * 4250 * 10000, t * 4250 * 5900, t * 4250 * 4000, t * 4250 * 100]

/-- **All three two-stage IEJO allocations are exhaustive** (∀ IEJO amount): the shares add to
exactly 100 % (including the five-way 3,17 + 48,05 + 22,88 + 5,24 + 20,66 split of art. 90). -/
theorem iejo_alloc_sum (t : Int) :
    (casinoShares t).sum = t * 100000000 ∧ (sportsShares t).sum = t * 100000000 ∧
      (hippicShares t).sum = t * 100000000 := by
  simp [casinoShares, sportsShares, hippicShares]; omega

/-- The "dos quais 1 % se destinam ao SICAD" in art. 90 n.º 10 d): 1 % of the net IEJO (A) or
1 % of the 22,88 % health share (B). Both fit inside the health share; they differ ∀ t > 0. -/
theorem sicad_readings (t : Int) (ht : 0 < t) :
    t * 3750 * 100 ≤ t * 3750 * 2288 ∧ t * 3750 * 2288 / 100 < t * 3750 * 100 := by omega

/-- Coima tiers. Source: DL 66/2015 [anexo] art. 61 n.ºs 1, 2, 4 (vigor 1900-01-01), cents and
milli-percent: muito grave € 50 000 – € 1 000 000 or 10 % of turnover; grave € 5 000 – € 50 000 or
5 %; leve up to € 5 000 or 0,5 %. -/
structure Tier where
  min : Int
  fixedMax : Int
  pct : Int
  deriving DecidableEq, Repr

def muitoGrave : Tier := ⟨5000000, 100000000, 10000⟩
def grave : Tier := ⟨500000, 5000000, 5000⟩
def leve : Tier := ⟨0, 500000, 500⟩
def tiers : List Tier := [muitoGrave, grave, leve]

/-- Reading A: "caso este [the % of turnover] seja superior" to the fixed maximum (10⁻⁵ cent). -/
def maxA (t : Tier) (vn : Int) : Int :=
  if t.fixedMax * 100000 < vn * t.pct then vn * t.pct else t.fixedMax * 100000

/-- Reading B: "caso este [the turnover] seja superior" to the fixed maximum. -/
def maxB (t : Tier) (vn : Int) : Int :=
  if t.fixedMax < vn then vn * t.pct else t.fixedMax * 100000

/-- **Reading A is coherent** (∀ tier, turnover): the maximum is monotone in turnover and never
below the fixed maximum, hence never below the minimum. -/
theorem maxA_coherent (t : Tier) (ht : t ∈ tiers) (vn vn' : Int) (h : vn ≤ vn') :
    maxA t vn ≤ maxA t vn' ∧ t.min * 100000 ≤ maxA t vn := by
  simp [tiers] at ht
  rcases ht with rfl | rfl | rfl <;> simp [maxA, muitoGrave, grave, leve] <;> (repeat' split) <;> omega

/-- **Reading B breaks monotonicity in every tier** (one cent of extra turnover above the fixed
maximum collapses the ceiling, e.g. muito grave: € 1 000 000 → € 100 000,001), and **empties the
grave frame** for turnover strictly between € 50 000 and € 100 000 (max 5 % < € 5 000 minimum). -/
theorem maxB_incoherent :
    (∀ t ∈ tiers, maxB t (t.fixedMax + 1) < maxB t t.fixedMax) ∧
    (∀ vn : Int, 5000000 < vn → vn < 10000000 → maxB grave vn < grave.min * 100000) := by
  refine ⟨by decide, ?_⟩
  intro vn h1 h2; simp [maxB, grave]; rw [if_pos h1]; omega

/-- The readings agree exactly when turnover ≤ fixed max or the % already exceeds it (∀). -/
theorem maxAB_agree (t : Tier) (ht : t ∈ tiers) (vn : Int) :
    maxA t vn = maxB t vn ↔ (vn ≤ t.fixedMax ∨ t.fixedMax * 100000 ≤ vn * t.pct) := by
  simp [tiers] at ht
  rcases ht with rfl | rfl | rfl <;> simp [maxA, maxB, muitoGrave, grave, leve] <;>
    (repeat' split) <;> omega

/-- **Art. 61 n.º 6 read literally is void** (∀ maximum M ≥ 0): an amount that "elevates" the coima
above M can never be ≤ one third of M. The coherent reading caps the elevation at M + M/3. -/
theorem benefit_literal_void (M x : Int) (hM : 0 ≤ M) : ¬ (M < x ∧ 3 * x ≤ M) := by omega

def benefitCap (M b : Int) : Int := if b ≤ M then M else min b (M + M / 3)

theorem benefit_coherent (M b b' : Int) (hM : 0 ≤ M) (h : b ≤ b') :
    M ≤ benefitCap M b ∧ benefitCap M b ≤ M + M / 3 ∧ benefitCap M b ≤ benefitCap M b' := by
  unfold benefitCap; (repeat' split) <;> omega

/-- Self-exclusion end (months): minimum 3 months from start `s`; a termination communicated at
month `c ≥ s` takes effect one month later. Source: DL 66/2015 [anexo] art. 39 n.ºs 4–5
(vigor 1900-01-01). -/
def exclusionEnd (s c : Nat) : Nat := max (s + 3) (c + 1)

theorem exclusion_props (s c c' : Nat) (h : c ≤ c') :
    s + 3 ≤ exclusionEnd s c ∧ c + 1 ≤ exclusionEnd s c ∧ exclusionEnd s c ≤ exclusionEnd s c' ∧
      (exclusionEnd s c = c + 1 ↔ s + 2 ≤ c) := by
  unfold exclusionEnd; omega

/-! ## 10. Procedural deadlines and opening hours -/

/-- Complaint timeline against an access refusal or expulsion (days from the decision `d`):
request for grounds within 10 days, answer within 10 days, complaint within 10 days of the
notification. Source: DL 422/1989 [corpo] art. 29 n.ºs 5–6 (vigor 2005-02-18), applied to
expulsions by art. 37 n.º 4 (vigor 2005-02-18). -/
def complaintOk (d r n c : Nat) : Prop := d ≤ r ∧ r ≤ d + 10 ∧ r ≤ n ∧ n ≤ r + 10 ∧ n ≤ c ∧ c ≤ n + 10

/-- **The latest possible complaint is 30 days after the decision, and the bound is reached**
(∀ decision day). Since the complaint has no suspensive effect (n.º 7), a refused visitor can be
kept out for up to 30 days before even complaining. -/
theorem complaint_window (d r n c : Nat) (h : complaintOk d r n c) :
    c ≤ d + 30 ∧ complaintOk d (d + 10) (d + 20) (d + 30) := by
  unfold complaintOk at *; omega

/-- Access prohibitions by the inspector-general: at most 5 years, at most 2 when preventive.
Source: DL 422/1989 [corpo] art. 38 n.ºs 1–2 (vigor 1990-01-01) (months). -/
def prohibitionOk (preventive : Bool) (months : Nat) : Prop :=
  months ≤ 60 ∧ (preventive = true → months ≤ 24)

/-- A preventive prohibition never outlasts the longest accessory entry ban of arts. 144–147
(2 years), while a definitive one may outlast it 2,5× (∀). -/
theorem prohibition_vs_accessory (m : Nat) :
    (prohibitionOk true m → m * 365 ≤ rgcoAccMax * 12) ∧ prohibitionOk false 60 ∧ 60 * 365 > rgcoAccMax * 12 := by
  unfold prohibitionOk rgcoAccMax; simp; omega

/-- Gaming-room opening: at most 12 hours, inside the window 15h – 6h of the next day (hours
counted from midnight of the first day, so 6h next day = 30). Modelling choice: one contiguous
daily block `[o, c]` (n.º 1 does not say whether the twelve hours may be split). Source: DL 422/1989 [corpo] art. 50
n.º 1 (vigor 1990-01-01). -/
def scheduleOk (o c : Nat) : Prop := 15 ≤ o ∧ o ≤ c ∧ c ≤ 30 ∧ c - o ≤ 12

/-- **Every full 12-hour schedule covers 18h–3h** (∀ schedules): the window is 15 hours long, so a
12-hour schedule can only slide by 3 hours; the "a definir pela concessionária" freedom is confined
to the first and last three hours. -/
theorem schedule_core (o c : Nat) (h : scheduleOk o c) (hfull : c - o = 12) : o ≤ 18 ∧ 27 ≤ c := by
  unfold scheduleOk at h; omega

end Law.Fiscal.Jogo
