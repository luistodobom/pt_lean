import Law.Common

/-!
# Código do Trabalho — labour contra-ordenações (coima frames, measure, reincidence, publicity),
# the procedure of Lei 107/2009, and the RGCO general part (arts. 17–19) for comparison

## What is formalized (text read from `data/dre.sqlite3`)
* `Lei 7/2009 [anexo]` (Código do Trabalho, consolidated, latest vigor): art. 550 (negligence always
  punishable, built into `Culpa`), 553 (three severity steps), **554 n.ºs 1–9** (the full coima table: severity ×
  turnover band × negligence/dolo, in UC; turnover reference year, start-of-activity and
  "not indicated" rules), **555** (agents without workers), **556** n.º 1 (doubling of muito grave
  maxima in minors / SST / workers' representation / strike), n.º 2 (plurality of agents),
  558 n.º 3 (single coima for a plurality of affected workers, ≤ 2 × the concrete maximum), 559 n.º 3
  (holiday violations paid at the leve value), 560 (dispensa), **561** (reincidence: eligibility,
  + 1/3, floor at the previous coima), **562** n.ºs 1–2 (publicity; interdiction ≤ 2 years),
  **563** n.ºs 1–3 (dispensa / elimination of publicity), 564 n.º 1, 566 n.º 1 (destination of the
  product of the coima).
* `Lei 7/2009 [decreto]` (approving law): art. 3 n.º 1 (autonomous work of a minor), art. 7 n.º 6
  (six-year count for pre-existing term-incerto contracts), art. 10 n.ºs 2–3 (transitional
  caducity of conventions with a "substitution-only" clause).
* `Lei 107/2009 [corpo]` (procedure of labour and social-security contra-ordenações): art. 6 n.º 2,
  17 n.ºs 1–3 and 18 (15 days; witnesses), **19** n.ºs 1–4 (voluntary payment), 24 n.º 1 (60 days of
  instruction), 25 n.ºs 2 and 4 (cúmulo material; 10 days to pay), **27** n.º 1 (instalments ≤ 1
  year), **27-A** (deadlines ending in August move to the first working day of September), 28 n.º 2,
  29 n.º 2 and **30** (special process: 75 % of the legal minimum), 33 n.º 2 (20 days), 48
  (admoestação), **49** n.º 1 a) (appeal above 25 UC), 50 n.º 1, **52–57** (prescription of the
  procedure and of the coima: 5 years, + half, suspension caps).
* `DL 433/1982 [corpo]` (RGCO), re-stated locally: art. 17 n.ºs 2 and 4 (vigor 2002-01-01),
  art. 18 n.º 3 and art. 19 n.ºs 1–3 (vigor 1995-10-01).

Units: coima amounts are in **half-UC** (`hUC`, ℕ), because art. 555 n.º 2 has 3,5 UC; reincidence
(+1/3) statements are multiplied by 3 to stay in ℕ. The UC itself (art. 554 n.º 9, "unidade de
conta processual") is not in the DB: it is a parameter `uc` (cents per UC) and every theorem holds
for all values. Turnover is in cents. Time spans of Lei 107/2009 are in months (ℕ) or `Law.Date`.

## FINDINGS
* `f554_mono_band`, `band_mono`, `f554_mono_turnover`: every minimum and maximum of art. 554 is
  monotone in turnover (for each severity and culpa). `f554_strict_level`: the six levels
  leve-neg < leve-dolo < grave-neg < grave-dolo < mg-neg < mg-dolo are strictly increasing in both
  limits in every turnover band, with **exactly one exception**: in the < 500 000 € band a leve
  infraction with dolo and a grave one with negligence share the same minimum (6 UC).
* `f554_neg_dolo_gap`: in art. 554 the negligence frame lies entirely below the dolo frame; they
  touch (neg. maximum = dolo minimum) **only** for muito graves in the 2,5–5 M€ band (120 UC) and in
  the ≥ 10 M€ band (300 UC). `f555_neg_dolo_touch`: in art. 555 they touch for all three severities.
* `f555_below_554`: the art. 555 frames (no workers / non-profit natural person) are strictly below
  the lowest art. 554 band in both limits, for every severity and culpa.
* `notIndicated_dominates`, `startYear_minimal`: n.º 8 (turnover not indicated → ≥ 10 M€ limits)
  is never more favourable than declaring any turnover; n.º 7 (first year → < 500 000 €) is never less
  favourable. `plural_agents_max`: art. 556 n.º 2 (largest turnover) yields exactly the pointwise
  maximum of the agents' frames — a consequence of monotonicity, not a choice.
* `half_rule_fails_iff_leve`, `f555_half_rule_fails_iff_leve`, `half_rule_equality_cells`,
  `f555_half_rule_equality`: measured against RGCO art. 17 n.º 4 (negligence ≤ half of the dolo
  maximum — a yardstick only: 17 n.º 4 itself applies only where the law does not distinguish), the CT departs from the general-part proportion **only for
  leve infractions** (all bands, and art. 555); for graves and muito graves the negligence maximum is
  ≤ half the dolo maximum, with equality in exactly grave/5–10 M€ and mg/≥ 10 M€ (and 555 grave, mg).
* `doubled_neg_overlaps_dolo`: after the art. 556 n.º 1 doubling, the negligent muito grave frame
  overlaps the dolo frame in every band (doubled neg. maximum > dolo minimum).
* `plurality_cap_binds`, `plurality_cap_tight`: with ≥ 7 affected workers the art. 558 n.º 3 cap
  (2 × maximum) is below the sum of the per-worker *minimum* coimas in every cell of art. 554, and 7
  is tight (mg/neg/≥ 10 M€: 6 × 90 ≤ 600). `plurality_cap_binds_doubled`, `..._tight_doubled`: with the
  556 n.º 1 doubling the threshold rises to 14 workers.
* `cumulo_ge_rgco19`, `cumulo_strict_iff`, `plurality_vs_concurso` (near-definitional: `min ≤ sum`,
  `2·max < n·max`; the RGCO 19 n.º 3 lower bound is not modelled): Lei 107/2009 art. 25 n.º 2
  (cúmulo material) is never milder than RGCO art. 19 and is strictly harsher iff the sum exceeds
  2 × the highest maximum; n infractions of one frame at its maximum cost n × max under 25 n.º 2 but
  a plurality of affected workers (one violation, CT 558 n.º 3) is capped at 2 × max — strictly less
  from n = 3.
* `floorC_coherent`, `floorU_incoherent`, `floorR_incoherent`, `floorC_binds`: art. 561 n.º 2's floor
  ("não podendo esta ser inferior ao valor da coima aplicada pela contra-ordenação anterior desde
  que os limites … desta não sejam superiores aos daquela"): with "desta" = previous, "daquela" =
  current (compared with the current *unraised* limits), the floor never exceeds the raised maximum
  as long as the previous coima lay in its (possibly reincidence-raised) frame — but not when the
  previous coima was an art. 558 n.º 3 single coima (`floorC_558_overflow`); dropping the proviso, or swapping the
  referents, yields empty frames for table values (previous 600 UC mg; current grave). The proviso
  is not idle.
* `reinc_never_dispensable`, `reinc_dispensable_decision_reading`: since the reincidence window of
  art. 561 n.º 1 is the prescription (5 years, Lei 107 art. 52), a reincident can never get the
  publicity dispensa of art. 563 n.º 1 if "cinco anos anteriores" is counted back from the new
  infraction; counted back from the decision it can.
* `pubB_gross_dead`, `pubA_gross_matters`: in art. 562 n.º 1, if "praticada com dolo ou negligência
  grosseira" qualifies only "reincidência em contra-ordenação grave", the words "negligência
  grosseira" have no effect (561 makes grave reincidence dolo-only); only the reading that also
  qualifies the muito grave branch gives them effect.
* `vp_le_decision_floor`, `vp_onTime_le_late`, `vp_n4_ceiling_coherent`: Lei 107 art. 19 voluntary
  payment (negligence minimum, +1/3 if reincident) never exceeds the minimum of a decision for the
  actual culpa; the n.º 4 ceiling (dolo minimum) is ≥ the reincident payment in every cell (554 and
  555). `vpA_reinc_only_mg`: under the reading of n.º 1 where "praticada com negligência" qualifies
  all three severities, the reincidence clause of a)/b) can only ever apply to muito graves.
* `art30_K_worse_than_art19`: if the special process's "75 % do montante mínimo legal aplicável"
  (art. 30) is the minimum of the *dolo* frame, the "reduced" payment exceeds the ordinary voluntary
  payment of art. 19 for every leve/grave dolo cell (where 19 is available under reading B); the
  reduction is a reduction only when read as the negligence minimum (`art30_N_better`).
* `witB_dead`, `witA_lt`, `witA_mono`: art. 17 n.º 3 / 18 n.º 2 ("até ao máximo de cinco
  testemunhas por todas as infracções" for ≥ 3 infractions) is dead text as an extension (2 per
  infraction already gives ≥ 6) and can only operate as a cap, reducing the allowance; the capped
  count stays monotone.
* `leve_single_never_appealable`, `leve_plural_appealable_iff`, `mg_appealable_iff`,
  `grave_neg_appealable_iff`: under art. 49 n.º 1 a) (> 25 UC) a single leve coima is never appealable;
  a 558 single coima for leve is appealable only for dolo with ≥ 10 M€ turnover; any muito grave coima
  is appealable except mg/neg/< 500 000 €; a negligent grave coima only in the ≥ 10 M€ band.
* `attenuated_dolo_below_neg_iff`: RGCO art. 18 n.º 3 halving of a dolo frame takes its minimum
  below the unattenuated negligence minimum only for leve infractions of ≥ 10 M€ firms.
* `holidayVP_saves`: art. 559 n.º 3 (grave holiday violations paid at the leve value) is a strict
  saving in every band.
* `ct_top_exceeds_rgco`: the CT top maximum (600 UC) exceeds the RGCO art. 17 n.º 2 default
  maximum for legal persons (44 891,81 €) iff UC ≥ 74,82 €.
* `august_shift`: art. 27-A moves any deadline ending on August d to 1, 2 or 3 September, a delay of
  exactly 32 − d (+0/1/2) days, ≤ 33 days, for every year.
* `procTotal_le_procEach`, `proc_readings_differ`: Lei 107 art. 53 n.º 2 ("a suspensão não pode
  ultrapassar seis meses") read per cause allows up to 18 months beyond the absolute 7,5-year limit
  of art. 54 n.º 3, read globally only 6.
* `caduc_readings_agree`, `caduc_readings_differ`: Lei 7/2009 art. 10 n.º 3 — whether condition a)
  (6,5 years since the last full publication) is checked at entry into force or at the later date
  changes the outcome exactly when a) fails at entry into force.

## Deliberately left out
* Arts. 546–547 (crimes), 548–549, 551–552, 557, 559 n.ºs 1–2, 565 (definitions, solidary liability,
  non-numeric criteria, register); 564 n.ºs 2–3; 562 n.ºs 3–4 (publication mechanics).
* The concrete classification (leve/grave/muito grave) of each CT offence (spread over hundreds of
  articles); only 238/239/244 (grave, read from the DB) are used for 559 n.º 3.
* Lei 107/2009 arts. 1–16, 20–23, 26, 31–47, 51, 58–65 (competence, forms, notifications, hearing
  procedure); Lei 7/2009 [decreto] arts. 1–2, 4–6, 8–9, 11–14 (approval, transposition, transitional
  references, revocations, entry into force) — nothing quantitative beyond trivial deadlines.
* Calendar-exact year arithmetic for prescription (months are used); holidays in 27-A (only weekends).
-/

namespace Law.Trabalho.Contraordenacoes

/-! ## Severity, culpa, turnover band -/

/-- Source: Lei 7/2009 [anexo] art. 553 (vigor 1900-01-01): "classificam-se em leves, graves e muito graves". -/
inductive Grav | leve | grave | mg
  deriving DecidableEq, Repr

/-- Source: Lei 7/2009 [anexo] art. 554 n.º 1 (vigor 1900-01-01) ("grau da culpa"); art. 550
("A negligência nas contra-ordenações laborais é sempre punível"). -/
inductive Culpa | neg | dolo
  deriving DecidableEq, Repr

def Grav.rank : Grav → Nat | .leve => 0 | .grave => 1 | .mg => 2
def Culpa.rank : Culpa → Nat | .neg => 0 | .dolo => 1
/-- Combined level, lexicographic (severity first). -/
def lvl (g : Grav) (c : Culpa) : Nat := 2 * g.rank + c.rank

/-- Turnover bands of art. 554 n.º 3–4: < 500 000 €, < 2,5 M€, < 5 M€, < 10 M€, ≥ 10 M€.
(The leve table of n.º 2 only distinguishes < 10 M€ / ≥ 10 M€, i.e. b0–b3 vs b4.) -/
inductive Band | b0 | b1 | b2 | b3 | b4
  deriving DecidableEq, Repr

def Band.idx : Band → Nat | .b0 => 0 | .b1 => 1 | .b2 => 2 | .b3 => 3 | .b4 => 4

/-- Source: Lei 7/2009 [anexo] art. 554 n.ºs 2–4 (vigor 1900-01-01): "volume de negócios inferior a
(euro) 500 000 … igual ou superior a (euro) 500 000 e inferior a (euro) 2 500 000 … 5 000 000 …
10 000 000". Turnover in cents. -/
def band (vn : Int) : Band :=
  if vn < 50000000 then .b0
  else if vn < 250000000 then .b1
  else if vn < 500000000 then .b2
  else if vn < 1000000000 then .b3
  else .b4

/-- A coima frame, in half-UC. -/
structure Frame where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

/-! ## Art. 554 — the table -/

/-- Source: Lei 7/2009 [anexo] art. 554 n.ºs 2–4 (vigor 1900-01-01). Values in **half-UC**:
leve: < 10 M€ "de 2 UC a 5 UC em caso de negligência e de 6 UC a 9 UC em caso de dolo", ≥ 10 M€
"de 6 UC a 9 UC … de 10 UC a 15 UC"; grave a)–e): 6–12 / 13–26, 7–14 / 15–40, 10–20 / 21–45,
12–25 / 26–50, 15–40 / 55–95; muito grave a)–e): 20–40 / 45–95, 32–80 / 85–190, 42–120 / 120–280,
55–140 / 145–400, 90–300 / 300–600. -/
def f554 : Grav → Band → Culpa → Frame
  | .leve, .b4, .neg => ⟨12, 18⟩
  | .leve, .b4, .dolo => ⟨20, 30⟩
  | .leve, _, .neg => ⟨4, 10⟩
  | .leve, _, .dolo => ⟨12, 18⟩
  | .grave, .b0, .neg => ⟨12, 24⟩
  | .grave, .b0, .dolo => ⟨26, 52⟩
  | .grave, .b1, .neg => ⟨14, 28⟩
  | .grave, .b1, .dolo => ⟨30, 80⟩
  | .grave, .b2, .neg => ⟨20, 40⟩
  | .grave, .b2, .dolo => ⟨42, 90⟩
  | .grave, .b3, .neg => ⟨24, 50⟩
  | .grave, .b3, .dolo => ⟨52, 100⟩
  | .grave, .b4, .neg => ⟨30, 80⟩
  | .grave, .b4, .dolo => ⟨110, 190⟩
  | .mg, .b0, .neg => ⟨40, 80⟩
  | .mg, .b0, .dolo => ⟨90, 190⟩
  | .mg, .b1, .neg => ⟨64, 160⟩
  | .mg, .b1, .dolo => ⟨170, 380⟩
  | .mg, .b2, .neg => ⟨84, 240⟩
  | .mg, .b2, .dolo => ⟨240, 560⟩
  | .mg, .b3, .neg => ⟨110, 280⟩
  | .mg, .b3, .dolo => ⟨290, 800⟩
  | .mg, .b4, .neg => ⟨180, 600⟩
  | .mg, .b4, .dolo => ⟨600, 1200⟩

/-- Source: Lei 7/2009 [anexo] art. 555 n.ºs 1–4 (vigor 1900-01-01), half-UC: leve "1 UC a 2 UC …
negligência ou de 2 UC a 3,5 UC em caso de dolo"; grave "3 UC a 7 UC … 7 UC a 14 UC"; muito grave
"10 UC a 25 UC … 25 UC a 50 UC". -/
def f555 : Grav → Culpa → Frame
  | .leve, .neg => ⟨2, 4⟩
  | .leve, .dolo => ⟨4, 7⟩
  | .grave, .neg => ⟨6, 14⟩
  | .grave, .dolo => ⟨14, 28⟩
  | .mg, .neg => ⟨20, 50⟩
  | .mg, .dolo => ⟨50, 100⟩

/-- Source: Lei 7/2009 [anexo] art. 554 n.º 1 (vigor 1900-01-01) "salvo o disposto no artigo
seguinte" + art. 555 n.º 1: agents without workers, or natural persons without profit activity. -/
def frameOf (noWorkersOrNonProfit : Bool) (g : Grav) (b : Band) (c : Culpa) : Frame :=
  if noWorkersOrNonProfit then f555 g c else f554 g b c

theorem f554_wf : ∀ g b c, (f554 g b c).lo ≤ (f554 g b c).hi := by
  intro g b c; cases g <;> cases b <;> cases c <;> decide

theorem f555_wf : ∀ g c, (f555 g c).lo ≤ (f555 g c).hi := by
  intro g c; cases g <;> cases c <;> decide

/-- Monotonicity in the band, both limits, every severity and culpa. -/
theorem f554_mono_band : ∀ g c (b b' : Band), b.idx ≤ b'.idx →
    (f554 g b c).lo ≤ (f554 g b' c).lo ∧ (f554 g b c).hi ≤ (f554 g b' c).hi := by
  intro g c b b'; cases g <;> cases c <;> cases b <;> cases b' <;> decide

theorem band_mono : ∀ v w : Int, v ≤ w → (band v).idx ≤ (band w).idx := by
  intro v w h
  unfold band
  repeat' split
  all_goals simp only [Band.idx]
  all_goals omega

/-- **Finding**: the coima frames are monotone in turnover. -/
theorem f554_mono_turnover : ∀ g c (v w : Int), v ≤ w →
    (f554 g (band v) c).lo ≤ (f554 g (band w) c).lo ∧
    (f554 g (band v) c).hi ≤ (f554 g (band w) c).hi :=
  fun g c v w h => f554_mono_band g c _ _ (band_mono v w h)

/-- **Finding**: the six (severity, culpa) levels are strictly increasing in both limits in every
band, except the single tie of minima leve-dolo / grave-neg in the lowest band. -/
theorem f554_strict_level : ∀ (b : Band) g c g' c', lvl g c < lvl g' c' →
    (f554 g b c).hi < (f554 g' b c').hi ∧
    ((f554 g b c).lo < (f554 g' b c').lo ∨
      (b = .b0 ∧ g = .leve ∧ c = .dolo ∧ g' = .grave ∧ c' = .neg)) := by
  intro b g c g' c'
  cases b <;> cases g <;> cases c <;> cases g' <;> cases c' <;> decide

theorem f554_level_tie : (f554 .leve .b0 .dolo).lo = (f554 .grave .b0 .neg).lo := by decide

/-- **Finding**: negligence frame ≤ dolo frame with a shared endpoint only for mg in b2 and b4. -/
theorem f554_neg_dolo_gap : ∀ g b, (f554 g b .neg).hi ≤ (f554 g b .dolo).lo ∧
    ((f554 g b .neg).hi = (f554 g b .dolo).lo ↔ (g = .mg ∧ (b = .b2 ∨ b = .b4))) := by
  intro g b; cases g <;> cases b <;> decide

theorem f555_neg_dolo_touch : ∀ g, (f555 g .neg).hi = (f555 g .dolo).lo := by
  intro g; cases g <;> decide

/-- **Finding**: art. 555 frames are strictly below the lowest art. 554 band. -/
theorem f555_below_554 : ∀ g c (b : Band),
    (f555 g c).lo < (f554 g b c).lo ∧ (f555 g c).hi < (f554 g b c).hi := by
  intro g c b; cases g <;> cases c <;> cases b <;> decide

/-! ### Art. 554 n.ºs 5–8 — which turnover -/

/-- Source: Lei 7/2009 [anexo] art. 554 n.ºs 5–8 (vigor 1900-01-01): previous civil year (n.º 5),
most recent year if no activity in the previous one (n.º 6), "No ano de início de actividade …
inferior a (euro) 500 000" (n.º 7), "Se o empregador não indicar o volume de negócios … igual ou
superior a (euro) 10 000 000" (n.º 8). -/
inductive VNInfo
  | prevYear (vn : Int)
  | mostRecent (vn : Int)
  | startYear
  | notIndicated

def effBand : VNInfo → Band
  | .prevYear v => band v
  | .mostRecent v => band v
  | .startYear => .b0
  | .notIndicated => .b4

theorem band_idx_le4 : ∀ b : Band, b.idx ≤ 4 := by intro b; cases b <;> decide

/-- **Finding**: not indicating the turnover is never better than any declaration. -/
theorem notIndicated_dominates : ∀ g c (i : VNInfo),
    (f554 g (effBand i) c).lo ≤ (f554 g (effBand .notIndicated) c).lo ∧
    (f554 g (effBand i) c).hi ≤ (f554 g (effBand .notIndicated) c).hi :=
  fun g c _ => f554_mono_band g c _ .b4 (band_idx_le4 _)

theorem startYear_minimal : ∀ g c (i : VNInfo),
    (f554 g (effBand .startYear) c).lo ≤ (f554 g (effBand i) c).lo ∧
    (f554 g (effBand .startYear) c).hi ≤ (f554 g (effBand i) c).hi :=
  fun g c _ => f554_mono_band g c .b0 _ (Nat.zero_le _)

/-! ### Art. 556 -/

/-- Source: Lei 7/2009 [anexo] art. 556 n.º 2 (vigor 1900-01-01): "Em caso de pluralidade de agentes
responsáveis pela mesma contra-ordenação é aplicável a coima correspondente à empresa com maior volume
de negócios." (two agents; iterate for more) -/
def pluralFrame (g : Grav) (c : Culpa) (v w : Int) : Frame := f554 g (band (max v w)) c

/-- **Finding**: the "largest turnover" rule equals the pointwise maximum of the agents' frames. -/
theorem plural_agents_max : ∀ g c (v w : Int),
    (pluralFrame g c v w).lo = max (f554 g (band v) c).lo (f554 g (band w) c).lo ∧
    (pluralFrame g c v w).hi = max (f554 g (band v) c).hi (f554 g (band w) c).hi := by
  intro g c v w
  unfold pluralFrame
  by_cases h : v ≤ w
  · have hm : max v w = w := by omega
    have := f554_mono_turnover g c v w h
    rw [hm]; omega
  · have hm : max v w = v := by omega
    have := f554_mono_turnover g c w v (by omega)
    rw [hm]; omega

/-- Source: Lei 7/2009 [anexo] art. 556 n.º 1 (vigor 1900-01-01): "Os valores máximos das coimas
aplicáveis a contra-ordenações muito graves previstas no n.º 4 do artigo 554.º são elevados para o
dobro em situação de violação de normas sobre trabalho de menores, segurança e saúde no trabalho,
direitos de estruturas de representação colectiva dos trabalhadores e direito à greve." -/
def f556 (special : Bool) (g : Grav) (b : Band) (c : Culpa) : Frame :=
  let f := f554 g b c
  if special && g == .mg then ⟨f.lo, 2 * f.hi⟩ else f

/-- **Finding**: with doubling, negligent mg overlaps dolo mg in every band. -/
theorem doubled_neg_overlaps_dolo : ∀ b,
    (f556 true .mg b .neg).hi > (f556 true .mg b .dolo).lo := by
  intro b; cases b <;> decide

theorem f556_mono_band : ∀ s g c (b b' : Band), b.idx ≤ b'.idx →
    (f556 s g b c).lo ≤ (f556 s g b' c).lo ∧ (f556 s g b c).hi ≤ (f556 s g b' c).hi := by
  intro s g c b b'; cases s <;> cases g <;> cases c <;> cases b <;> cases b' <;> decide

/-! ### Art. 558 — plurality of affected workers -/

/-- Source: Lei 7/2009 [anexo] art. 558 n.º 3 (vigor 1900-01-01): "coima única que não pode exceder
o dobro da coima máxima aplicável em concreto". -/
def cap558 (f : Frame) : Nat := 2 * f.hi

/-- **Finding**: from 7 affected workers on, the cap is below the sum of per-worker minima. -/
theorem plurality_cap_binds : ∀ g b c (n : Nat), 7 ≤ n → cap558 (f554 g b c) < n * (f554 g b c).lo := by
  intro g b c n hn
  have key : cap558 (f554 g b c) < 7 * (f554 g b c).lo := by
    cases g <;> cases b <;> cases c <;> decide
  have : 7 * (f554 g b c).lo ≤ n * (f554 g b c).lo := Nat.mul_le_mul_right _ hn
  omega

theorem plurality_cap_tight : 6 * (f554 .mg .b4 .neg).lo ≤ cap558 (f554 .mg .b4 .neg) := by decide

theorem plurality_cap_binds_doubled : ∀ s g b c (n : Nat), 14 ≤ n →
    cap558 (f556 s g b c) < n * (f556 s g b c).lo := by
  intro s g b c n hn
  have key : cap558 (f556 s g b c) < 14 * (f556 s g b c).lo := by
    cases s <;> cases g <;> cases b <;> cases c <;> decide
  have : 14 * (f556 s g b c).lo ≤ n * (f556 s g b c).lo := Nat.mul_le_mul_right _ hn
  omega

theorem plurality_cap_tight_doubled :
    13 * (f556 true .mg .b4 .neg).lo ≤ cap558 (f556 true .mg .b4 .neg) := by decide

/-! ### Art. 559 n.º 3 — holiday violations paid at the leve value -/

/-- Source: Lei 7/2009 [anexo] art. 559 n.º 3 (vigor 1900-01-01): on termination, paying voluntarily a
coima for violation of 238 n.ºs 1/5, 239 n.ºs 1/4/5, 244 n.ºs 1/2/3 (graves: "Constitui contra-ordenação
grave", arts. 238, 239, 244) "esta é liquidada pelo valor correspondente à contra-ordenação leve". -/
def holidayVP (b : Band) (paysAndComplies245 : Bool) : Nat :=
  if paysAndComplies245 then (f554 .leve b .neg).lo else (f554 .grave b .neg).lo

theorem holidayVP_saves : ∀ b, holidayVP b true < holidayVP b false := by
  intro b; cases b <;> decide

/-! ### Art. 561 — reincidence -/

/-- Source: Lei 7/2009 [anexo] art. 561 n.º 1 (vigor 1900-01-01): "contra-ordenação grave praticada
com dolo ou uma contra-ordenação muito grave" (both for the new and the previous one). -/
def reincEligible (g : Grav) (c : Culpa) : Bool :=
  (g == .grave && c == .dolo) || g == .mg

/-- Source: Lei 7/2009 [anexo] art. 561 n.º 1 + Lei 107/2009 [corpo] art. 52 (vigor 1900-01-01):
window "não superior ao da prescrição da primeira" = five years. Dates by `key` (yyyymmdd). -/
def withinFiveYears (p c : Date) : Prop := p.key < c.key ∧ c.key ≤ p.key + 50000

/-- Source: Lei 7/2009 [anexo] art. 561 n.º 2 (vigor 1900-01-01): "os limites mínimo e máximo da coima
são elevados em um terço do respectivo valor" — in thirds of a half-UC. -/
def reincLo (f : Frame) : Nat := 4 * f.lo
def reincHi (f : Frame) : Nat := 4 * f.hi

/-- Art. 561 n.º 2, reading C (literal): floor at the previous coima `x` (half-UC) "desde que os
limites mínimo e máximo desta [anterior] não sejam superiores aos daquela [actual]". In thirds of hUC. -/
def floorC (prev cur : Frame) (x : Nat) : Nat :=
  if prev.lo ≤ cur.lo ∧ prev.hi ≤ cur.hi then max (reincLo cur) (3 * x) else reincLo cur

/-- Reading U: the floor without the proviso. -/
def floorU (cur : Frame) (x : Nat) : Nat := max (reincLo cur) (3 * x)

/-- Reading R: referents swapped (the current limits not above the previous). -/
def floorR (prev cur : Frame) (x : Nat) : Nat :=
  if cur.lo ≤ prev.lo ∧ cur.hi ≤ prev.hi then max (reincLo cur) (3 * x) else reincLo cur

/-- **Finding**: reading C always leaves a non-empty frame, provided the previous coima `x` was within
the previous frame, possibly itself raised by reincidence (`3x ≤ 4·prev.hi`, thirds of hUC). It does
**not** cover a previous art. 558 n.º 3 single coima (up to 2 × max): see `floorC_558_overflow`. -/
theorem floorC_coherent : ∀ (prev cur : Frame) (x : Nat), 3 * x ≤ 4 * prev.hi → cur.lo ≤ cur.hi →
    floorC prev cur x ≤ reincHi cur := by
  intro prev cur x hx hc
  unfold floorC reincLo reincHi
  split <;> omega

/-- Limit of `floorC_coherent`: if the previous coima was an art. 558 n.º 3 single coima at its cap
(2 × the maximum), the literal floor exceeds the raised maximum even with identical frames. -/
theorem floorC_558_overflow :
    floorC (f554 .grave .b0 .dolo) (f554 .grave .b0 .dolo) (cap558 (f554 .grave .b0 .dolo)) >
      reincHi (f554 .grave .b0 .dolo) := by decide

theorem floorU_incoherent :
    reincEligible .mg .dolo = true ∧ reincEligible .grave .dolo = true ∧
    floorU (f554 .grave .b0 .dolo) (f554 .mg .b4 .dolo).hi > reincHi (f554 .grave .b0 .dolo) := by
  decide

theorem floorR_incoherent :
    floorR (f554 .mg .b4 .dolo) (f554 .grave .b4 .dolo) (f554 .mg .b4 .dolo).hi >
      reincHi (f554 .grave .b4 .dolo) := by decide

theorem floorC_binds :
    floorC (f554 .grave .b0 .dolo) (f554 .grave .b0 .dolo) (f554 .grave .b0 .dolo).hi >
      reincLo (f554 .grave .b0 .dolo) := by decide

/-! ### Arts. 562–563 — publicity -/

/-- Source: Lei 7/2009 [anexo] art. 562 n.º 1 (vigor 1900-01-01): "No caso de contra-ordenação muito
grave ou reincidência em contra-ordenação grave, praticada com dolo ou negligência grosseira, é aplicada
ao agente a sanção acessória de publicidade." Reading A: the qualifier governs both branches. -/
def pubA (g : Grav) (c : Culpa) (gross reinc : Bool) : Bool :=
  (g == .mg || (reinc && g == .grave)) && (c == .dolo || gross)

/-- Reading B: the qualifier governs only "reincidência em contra-ordenação grave". -/
def pubB (g : Grav) (c : Culpa) (gross reinc : Bool) : Bool :=
  g == .mg || (reinc && g == .grave && (c == .dolo || gross))

/-- **Finding**: under reading B, given 561 n.º 1 (a reincident current infraction is grave-with-dolo
or mg), "negligência grosseira" never changes the outcome. -/
theorem pubB_gross_dead : ∀ g c (reinc : Bool), (reinc = true → reincEligible g c = true) →
    pubB g c true reinc = pubB g c false reinc := by
  intro g c reinc h; cases g <;> cases c <;> cases reinc <;> simp_all [pubB, reincEligible]

theorem pubA_gross_matters : pubA .mg .neg true false ≠ pubA .mg .neg false false := by decide

/-- Source: Lei 7/2009 [anexo] art. 563 n.º 1 (vigor 1900-01-01): dispensa "se o agente tiver pago
imediatamente a coima … e se não tiver praticado qualquer contra-ordenação grave ou muito grave nos
cinco anos anteriores"; n.º 3: not for the contra-ordenação of art. 29 n.º 5. `anchor` is the date the
five years are counted back from; `p` the date of a previous grave/mg infraction. -/
def dispensable (paidImmediately art29n5 : Bool) (p anchor : Date) : Prop :=
  paidImmediately = true ∧ art29n5 = false ∧ ¬ (anchor.key ≤ p.key + 50000)

/-- **Finding**: counted from the new infraction, a reincident (561) never gets the dispensa. -/
theorem reinc_never_dispensable : ∀ (pay a : Bool) (p c : Date),
    withinFiveYears p c → ¬ dispensable pay a p c := by
  intro pay a p c h hd
  unfold withinFiveYears at h; unfold dispensable at hd; omega

theorem reinc_dispensable_decision_reading :
    withinFiveYears ⟨2018, 1, 10⟩ ⟨2022, 6, 1⟩ ∧
      dispensable true false ⟨2018, 1, 10⟩ ⟨2024, 3, 1⟩ := by
  unfold withinFiveYears dispensable Date.key; decide

/-- Source: Lei 7/2009 [anexo] art. 562 n.º 2 (vigor 1900-01-01) "por um período até dois anos" and
art. 563 n.º 2: elimination "Decorrido um ano" — in months. -/
def interdictionMax : Nat := 24
def publicityEliminationMonths : Nat := 12

/-! ### Art. 566 — destination -/

/-- Source: Lei 7/2009 [anexo] art. 566 n.º 1 (vigor 1900-01-01): "metade … reverte para este
[ACT]"; a) FAT (SST coimas) or b) "35 % … segurança social e 15 % para o Orçamento do Estado".
Shares of amount `x` (cents) in milli-percent units (x × rate). -/
def shares (sst : Bool) (x : Int) : List Int :=
  if sst then [x * 50000, x * 50000] else [x * 50000, x * 35000, x * 15000]

theorem shares_total : ∀ s x, (shares s x).foldr (· + ·) 0 = x * 100000 := by
  intro s x; cases s <;> simp [shares] <;> omega

/-! ### Art. 560 and 564 (qualitative) -/

/-- Source: Lei 7/2009 [anexo] art. 560 (vigor 2012-08-01): the coima for the listed violations of
the dismissal procedures "não se aplica caso o empregador assegure ao trabalhador os direitos a que se
refere o artigo 389.º". -/
def coima560Applies (assures389 : Bool) : Bool := !assures389

/-- Source: Lei 7/2009 [anexo] art. 564 n.º 1 (vigor 1900-01-01): payment does not dispense the
omitted duty "se este ainda for possível". -/
def dutyStillOwed (omission stillPossible : Bool) : Bool := omission && stillPossible

/-! ## RGCO (DL 433/82) arts. 17–19, re-stated -/

/-- Source: DL 433/1982 [corpo] art. 17 n.º 2 (vigor 2002-01-01): "o montante máximo da coima
aplicável às pessoas colectivas é de (euro) 44891,81" (cents). -/
def rgco17MaxColectiva : Nat := 4489181

/-- Source: DL 433/1982 [corpo] art. 17 n.º 4 (vigor 2002-01-01): negligence "só pode ser sancionado
até metade daquele montante". Note: n.º 4 applies only "se a lei, relativamente ao montante máximo,
não distinguir o comportamento doloso do negligente"; the CT does distinguish, so 17 n.º 4 is not
*violated* by the CT — it is used here only as a yardstick of the general-part proportion. -/
def rgcoHalfRuleOk (negHi doloHi : Nat) : Prop := 2 * negHi ≤ doloHi

/-- **Finding**: the CT breaks the RGCO half proportion exactly for leve infractions. -/
theorem half_rule_fails_iff_leve : ∀ g b,
    ¬ rgcoHalfRuleOk (f554 g b .neg).hi (f554 g b .dolo).hi ↔ g = .leve := by
  intro g b; unfold rgcoHalfRuleOk; cases g <;> cases b <;> decide

theorem half_rule_equality_cells : ∀ g b,
    2 * (f554 g b .neg).hi = (f554 g b .dolo).hi ↔ ((g = .grave ∧ b = .b3) ∨ (g = .mg ∧ b = .b4)) := by
  intro g b; cases g <;> cases b <;> decide

theorem f555_half_rule_fails_iff_leve : ∀ g,
    ¬ rgcoHalfRuleOk (f555 g .neg).hi (f555 g .dolo).hi ↔ g = .leve := by
  intro g; unfold rgcoHalfRuleOk; cases g <;> decide

theorem f555_half_rule_equality : ∀ g, 2 * (f555 g .neg).hi = (f555 g .dolo).hi ↔ g ≠ .leve := by
  intro g; cases g <;> decide

/-- **Finding**: the CT top maximum (600 UC) exceeds the RGCO default legal-person maximum iff
UC ≥ 74,82 € (`uc` in cents). -/
theorem ct_top_exceeds_rgco : ∀ uc : Nat,
    (f554 .mg .b4 .dolo).hi * uc > 2 * rgco17MaxColectiva ↔ 7482 ≤ uc := by
  intro uc; simp only [f554, rgco17MaxColectiva]; omega

/-- Source: DL 433/1982 [corpo] art. 18 n.º 3 (vigor 1995-10-01): "os limites máximo e mínimo da
coima são reduzidos para metade". Returned in **quarter-UC** (so the halving is exact). -/
def attenuateQ (f : Frame) : Frame := ⟨f.lo, f.hi⟩

/-- The unattenuated frame in quarter-UC. -/
def toQ (f : Frame) : Frame := ⟨2 * f.lo, 2 * f.hi⟩

/-- **Finding**: special attenuation of a dolo frame takes its minimum below the (unattenuated)
negligence minimum only for leve infractions of ≥ 10 M€ firms. -/
theorem attenuated_dolo_below_neg_iff : ∀ g b,
    (attenuateQ (f554 g b .dolo)).lo < (toQ (f554 g b .neg)).lo ↔ (g = .leve ∧ b = .b4) := by
  intro g b; cases g <;> cases b <;> decide

/-- Source: DL 433/1982 [corpo] art. 19 n.ºs 1–3 (vigor 1995-10-01): maximum = sum of the concrete
coimas, ≤ "o dobro do limite máximo mais elevado", ≥ "a mais elevada das coimas concretamente
aplicadas". Returns the admissible upper limit. -/
def rgco19Max (fines : List Nat) (topMax : Nat) : Nat := min (fines.foldr (· + ·) 0) (2 * topMax)

/-- Source: Lei 107/2009 [corpo] art. 25 n.º 2 (vigor 2023-05-01): "As sanções aplicadas às
contraordenações em concurso são sempre objeto de cúmulo material." -/
def cumuloMaterial (fines : List Nat) : Nat := fines.foldr (· + ·) 0

theorem cumulo_ge_rgco19 : ∀ fines topMax, rgco19Max fines topMax ≤ cumuloMaterial fines := by
  intro fines topMax; unfold rgco19Max cumuloMaterial; omega

theorem cumulo_strict_iff : ∀ fines topMax,
    rgco19Max fines topMax < cumuloMaterial fines ↔ 2 * topMax < cumuloMaterial fines := by
  intro fines topMax; unfold rgco19Max cumuloMaterial; omega

theorem sum_replicate (n x : Nat) : (List.replicate n x).foldr (· + ·) 0 = n * x := by
  induction n with
  | zero => simp
  | succ k ih => simp only [List.replicate_succ, List.foldr_cons, ih, Nat.succ_mul]; omega

/-- **Finding**: n distinct infractions of one frame fined at the maximum (25 n.º 2) vs one
violation affecting n workers (CT 558 n.º 3, capped). -/
theorem plurality_vs_concurso : ∀ (f : Frame) (n : Nat), 0 < f.hi → 3 ≤ n →
    cap558 f < cumuloMaterial (List.replicate n f.hi) := by
  intro f n hf hn
  unfold cumuloMaterial cap558
  rw [sum_replicate]
  have : 3 * f.hi ≤ n * f.hi := Nat.mul_le_mul_right _ hn
  omega

/-! ## Lei 107/2009 — procedure -/

/-- Source: Lei 107/2009 [corpo] art. 17 n.º 1 (vigor 2023-05-01) and art. 18 n.º 1 (vigor
1900-01-01): "no prazo de 15 dias, proceder ao pagamento voluntário da coima". -/
def vpDays : Nat := 15

/-- Source: Lei 107/2009 [corpo] art. 17 n.ºs 2–3 (vigor 2023-05-01), art. 18 n.ºs 1–2 (vigor
1900-01-01): "até ao máximo de duas por cada infração"; "Quando tiver praticado três ou mais
contra-ordenações a que seja aplicável uma coima única, o arguido pode arrolar até ao máximo de cinco
testemunhas por todas as infracções". Reading A: n.º 3 is a cap. -/
def witA (n : Nat) : Nat := if 3 ≤ n then min (2 * n) 5 else 2 * n

/-- Reading B: n.º 3 is an extension (the larger of the two allowances). -/
def witB (n : Nat) : Nat := if 3 ≤ n then max (2 * n) 5 else 2 * n

/-- **Finding**: as an extension, n.º 3 is dead text. -/
theorem witB_dead : ∀ n, witB n = 2 * n := by intro n; unfold witB; split <;> omega

theorem witA_lt : ∀ n, 3 ≤ n → witA n < 2 * n := by intro n h; unfold witA; split <;> omega

theorem witA_mono : ∀ n m, n ≤ m → witA n ≤ witA m := by
  intro n m h; unfold witA; split <;> split <;> omega

/-- Source: Lei 107/2009 [corpo] art. 19 n.º 1 (vigor 1900-01-01): voluntary payment allowed "nos
casos em que a infracção seja qualificada como leve, grave ou muito grave praticada com negligência".
Reading A: "praticada com negligência" qualifies all three. -/
def vpScopeA (_g : Grav) (c : Culpa) : Bool := c == .neg

/-- Reading B: it qualifies only "muito grave". -/
def vpScopeB (g : Grav) (c : Culpa) : Bool := g != .mg || c == .neg

/-- Source: Lei 107/2009 [corpo] art. 19 n.º 1 a)–b) (vigor 1900-01-01): "a coima é liquidada pelo
valor mínimo que corresponda à contra-ordenação praticada com negligência, devendo ter em conta o
agravamento a título de reincidência", b) "acrescido das devidas custas processuais". In thirds of
half-UC (×3); `costs` in half-UC. -/
def vpAmount (f : Frame) (reinc onTime : Bool) (costs : Nat) : Nat :=
  (if reinc then 4 else 3) * f.lo + (if onTime then 0 else 3 * costs)

/-- Minimum of a decision for the actual culpa, same units (art. 554 + 561 n.º 2). -/
def decisionMin (f : Frame) (reinc : Bool) : Nat := (if reinc then 4 else 3) * f.lo

theorem vp_onTime_le_late : ∀ f r k, vpAmount f r true k ≤ vpAmount f r false k := by
  intro f r k; unfold vpAmount; cases r <;> simp

/-- **Finding**: voluntary payment never exceeds the minimum of a decision for the actual culpa. -/
theorem vp_le_decision_floor : ∀ (nw : Bool) g b c r,
    vpAmount (frameOf nw g b .neg) r true 0 ≤ decisionMin (frameOf nw g b c) r := by
  intro nw g b c r
  unfold vpAmount decisionMin frameOf
  cases nw <;> cases g <;> cases b <;> cases c <;> cases r <;> decide

/-- Source: Lei 107/2009 [corpo] art. 19 n.º 4 (vigor 1900-01-01): "a coima pode ser elevada até ao
valor mínimo do grau que corresponda à infracção praticada com dolo". Same units. -/
def vpN4Ceiling (nw : Bool) (g : Grav) (b : Band) : Nat := 3 * (frameOf nw g b .dolo).lo

/-- **Finding**: the n.º 4 ceiling is ≥ the (even reincident) voluntary payment in every cell. -/
theorem vp_n4_ceiling_coherent : ∀ (nw : Bool) g b r,
    vpAmount (frameOf nw g b .neg) r true 0 ≤ vpN4Ceiling nw g b := by
  intro nw g b r
  unfold vpAmount vpN4Ceiling frameOf
  cases nw <;> cases g <;> cases b <;> cases r <;> decide

/-- **Finding**: under reading A, the reincidence clause of 19 n.º 1 only bites for muito graves. -/
theorem vpA_reinc_only_mg : ∀ g c, vpScopeA g c = true → reincEligible g c = true → g = .mg := by
  intro g c; cases g <;> cases c <;> decide

theorem vpB_reinc_cases : ∀ g c, vpScopeB g c = true → reincEligible g c = true →
    g = .mg ∨ (g = .grave ∧ c = .dolo) := by
  intro g c; cases g <;> cases c <;> decide

theorem vp_readings_differ : vpScopeA .grave .dolo ≠ vpScopeB .grave .dolo := by decide

/-- Source: Lei 107/2009 [corpo] art. 30 (vigor 1900-01-01): "O valor da coima … corresponde a 75 %
do montante mínimo legal aplicável" (special process, art. 29 n.º 2: "no prazo de cinco dias").
×4 to stay in ℕ: `4 · special = 3 · minimum`. Reading N: negligence minimum; reading K: the minimum
of the actual culpa. Returned ×4 (half-UC). -/
def special4 (minimum : Nat) : Nat := 3 * minimum

/-- **Finding**: reading K makes the "reduction" dearer than art. 19 voluntary payment (×4) for every
leve/grave dolo cell. -/
theorem art30_K_worse_than_art19 : ∀ (nw : Bool) g b, g ≠ .mg →
    special4 (frameOf nw g b .dolo).lo > 4 * (frameOf nw g b .neg).lo := by
  intro nw g b hg
  unfold special4 frameOf
  cases nw <;> cases g <;> cases b <;> simp_all <;> decide

theorem art30_N_better : ∀ (nw : Bool) g b,
    special4 (frameOf nw g b .neg).lo < 4 * (frameOf nw g b .neg).lo := by
  intro nw g b
  unfold special4 frameOf
  cases nw <;> cases g <;> cases b <;> decide

/-- Source: Lei 107/2009 [corpo] art. 49 n.º 1 a) (vigor 1900-01-01): appeal when "For aplicada ao
arguido uma coima superior a 25 UC" (50 half-UC). -/
def appealable (x : Nat) : Prop := 50 < x

theorem leve_single_never_appealable : ∀ (nw : Bool) b c x,
    x ≤ (frameOf nw .leve b c).hi → ¬ appealable x := by
  intro nw b c x hx
  have : (frameOf nw .leve b c).hi ≤ 30 := by
    unfold frameOf; cases nw <;> cases b <;> cases c <;> decide
  unfold appealable; omega

/-- **Finding**: a 558 n.º 3 single coima for leve can be appealable only for dolo in ≥ 10 M€ firms. -/
theorem leve_plural_appealable_iff : ∀ b c,
    appealable (cap558 (f554 .leve b c)) ↔ (b = .b4 ∧ c = .dolo) := by
  intro b c; unfold appealable cap558; cases b <;> cases c <;> decide

theorem mg_appealable_iff : ∀ b c,
    appealable (f554 .mg b c).lo ↔ ¬ (b = .b0 ∧ c = .neg) := by
  intro b c; unfold appealable; cases b <;> cases c <;> decide

theorem grave_neg_appealable_iff : ∀ b,
    appealable (f554 .grave b .neg).hi ↔ b = .b4 := by
  intro b; unfold appealable; cases b <;> decide

theorem f555_mg_neg_never_appealable : ∀ x, x ≤ (f555 .mg .neg).hi → ¬ appealable x := by
  intro x hx; simp only [f555] at hx; unfold appealable; omega

/-- Source: Lei 107/2009 [corpo] art. 48 (vigor 1900-01-01): admoestação only "se a infracção
consistir em contra-ordenação classificada como leve e a reduzida culpa do arguido o justifique". -/
def admoestacao (g : Grav) (reducedCulpa : Bool) : Bool := g == .leve && reducedCulpa

/-- Source: Lei 107/2009 [corpo] art. 24 n.º 1 (60 days), art. 25 n.º 4 (vigor 2023-05-01: pay "no
prazo máximo de 10 dias"), art. 33 n.º 2 (impugnação "no prazo de 20 dias"), art. 50 n.º 1 (recurso
"no prazo de 20 dias"). -/
def instrucaoDays : Nat := 60
def payAfterDefinitiveDays : Nat := 10
def impugnacaoDays : Nat := 20
def recursoDays : Nat := 20

/-! ### Art. 27-A — August -/

/-- Days to add to reach the first working day (weekends only; holidays not modelled). -/
def offWorking (t : Date) : Nat :=
  if t.weekday = 5 then 2 else if t.weekday = 6 then 1 else 0

/-- Source: Lei 107/2009 [corpo] art. 27-A (vigor 2023-01-01): deadlines "que terminem no decurso do
mês de agosto, são transferidos para o primeiro dia útil do mês seguinte". -/
def shift27A (t : Date) : Date :=
  if t.m = 8 then ⟨t.y, 9, 1 + offWorking ⟨t.y, 9, 1⟩⟩ else t

theorem offWorking_le (t : Date) : offWorking t ≤ 2 := by
  unfold offWorking
  repeat' split
  all_goals omega

theorem toDays_sep (y k : Nat) : Date.toDays ⟨y, 9, 1 + k⟩ = Date.toDays ⟨y, 9, 1⟩ + k := by
  simp only [Date.toDays]; simp

theorem toDays_sep1_minus_aug (y d : Nat) (h1 : 1 ≤ d) (h2 : d ≤ 31) :
    Date.toDays ⟨y, 9, 1⟩ = Date.toDays ⟨y, 8, d⟩ + (32 - d) := by
  simp only [Date.toDays]; simp; omega

/-- **Finding**: a deadline ending on August d moves to 1–3 September, i.e. 32 − d (+ ≤ 2) days
later: at least 1 and at most 33 days. -/
theorem august_shift : ∀ y d, 1 ≤ d → d ≤ 31 →
    (shift27A ⟨y, 8, d⟩).m = 9 ∧ (shift27A ⟨y, 8, d⟩).d ≤ 3 ∧
    1 ≤ (shift27A ⟨y, 8, d⟩).toDays - Date.toDays ⟨y, 8, d⟩ ∧
    (shift27A ⟨y, 8, d⟩).toDays - Date.toDays ⟨y, 8, d⟩ ≤ 33 ∧
    (shift27A ⟨y, 8, d⟩).toDays - Date.toDays ⟨y, 8, d⟩ = 32 - d + offWorking ⟨y, 9, 1⟩ := by
  intro y d h1 h2
  have ho := offWorking_le ⟨y, 9, 1⟩
  have hs := toDays_sep y (offWorking ⟨y, 9, 1⟩)
  have ha := toDays_sep1_minus_aug y d h1 h2
  have e : shift27A ⟨y, 8, d⟩ = ⟨y, 9, 1 + offWorking ⟨y, 9, 1⟩⟩ := by simp [shift27A]
  rw [e]
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩
  · show 1 + offWorking ⟨y, 9, 1⟩ ≤ 3; omega
  · omega
  · omega
  · omega

theorem shift27A_other : ∀ t : Date, t.m ≠ 8 → shift27A t = t := by
  intro t h; unfold shift27A; simp [h]

/-- Source: Lei 107/2009 [corpo] art. 6 n.º 2 (vigor 1900-01-01): "A contagem … não se suspende
durante as férias judiciais" — the end date is plain calendar addition (then 27-A). -/
def deadlineEnd (start : Date) (days : Nat) : Date := shift27A (start.addDays days)

/-! ### Prescription (months) -/

/-- Source: Lei 107/2009 [corpo] art. 52 (vigor 1900-01-01): "hajam decorrido cinco anos". -/
def prescProc : Nat := 60

/-- Source: Lei 107/2009 [corpo] art. 54 n.º 3 (vigor 1900-01-01): "tenha decorrido o prazo da
prescrição acrescido de metade", "ressalvado o tempo de suspensão". -/
def absProc (susp : Nat) : Nat := prescProc + prescProc / 2 + susp

/-- Source: Lei 107/2009 [corpo] art. 53 n.ºs 1–2 (vigor 1900-01-01): causes a)–d); "Nos casos
previstos nas alíneas b), c) e d) … a suspensão não pode ultrapassar seis meses". Reading Each: per
cause; reading Total: jointly. -/
def suspEach (sa sb sc sd : Nat) : Nat := sa + min sb 6 + min sc 6 + min sd 6
def suspTotal (sa sb sc sd : Nat) : Nat := sa + min (sb + sc + sd) 6

theorem procTotal_le_procEach : ∀ sa sb sc sd,
    absProc (suspTotal sa sb sc sd) ≤ absProc (suspEach sa sb sc sd) := by
  intro sa sb sc sd; unfold absProc suspTotal suspEach; omega

theorem procEach_bound : ∀ sa sb sc sd, absProc (suspEach sa sb sc sd) ≤ 90 + sa + 18 := by
  intro sa sb sc sd; unfold absProc suspEach prescProc; omega

theorem procTotal_bound : ∀ sa sb sc sd, absProc (suspTotal sa sb sc sd) ≤ 90 + sa + 6 := by
  intro sa sb sc sd; unfold absProc suspTotal prescProc; omega

/-- **Finding**: the readings differ by up to 12 months. -/
theorem proc_readings_differ :
    absProc (suspEach 0 6 6 6) = absProc (suspTotal 0 6 6 6) + 12 := by decide

/-- Source: Lei 107/2009 [corpo] art. 55 (vigor 1900-01-01) "as coimas prescrevem no prazo de cinco
anos", art. 57 n.º 2 "acrescido de metade", art. 56 c) suspension "Esteja em curso plano de pagamento
em prestações", art. 27 n.º 1 "não podendo a última delas ir além de um ano subsequente ao carácter
definitivo da decisão". -/
def absCoima (susp : Nat) : Nat := 60 + 60 / 2 + susp

theorem coima_abs_with_instalments : ∀ planMonths other, planMonths ≤ 12 →
    absCoima (planMonths + other) ≤ 102 + other := by
  intro p o h; unfold absCoima; omega

/-- Source: Lei 107/2009 [corpo] art. 28 n.º 2 (vigor 2023-05-01): special process excluded when
previously condemned for the same infraction and the coima's prescription (5 years, art. 55) "contado a
partir da data da decisão condenatória" has not run (dates by key). -/
def specialProcessExcluded (sameInfraction : Bool) (prevDecision now : Date) : Prop :=
  sameInfraction = true ∧ now.key ≤ prevDecision.key + 50000

/-! ## Lei 7/2009 [decreto] — approving law -/

/-- Source: Lei 7/2009 [decreto] art. 3 n.º 1 (vigor 2012-09-03): "O menor com idade inferior a 16
anos não pode ser contratado para realizar uma atividade remunerada prestada com autonomia, exceto caso
tenha concluído a escolaridade obrigatória ou esteja matriculado e a frequentar o nível secundário de
educação e se trate de trabalhos leves." Modelling choice: "e se trate de trabalhos leves" is read as
qualifying both alternatives ((school ∨ secondary) ∧ light); the reading where it qualifies only the
secondary-school branch is not formalized. -/
def autonomousMinorOk (age : Nat) (school secondary light : Bool) : Bool :=
  16 ≤ age || ((school || secondary) && light)

theorem autonomousMinor_mono_age : ∀ a a' s e l, a ≤ a' →
    autonomousMinorOk a s e l = true → autonomousMinorOk a' s e l = true := by
  intro a a' s e l h; unfold autonomousMinorOk
  cases s <;> cases e <;> cases l <;> simp <;> omega

/-- Source: Lei 7/2009 [decreto] art. 7 n.º 6 (vigor 1900-01-01): for pre-existing term-incerto
contracts "contando-se o período de seis anos aí previsto a partir da data de entrada em vigor da
presente lei" (months; `entry` = entry into force). Contracts started after entry into force fall
under CT art. 148 directly, whose current text (n.º 5, vigor 2019-10-01) is "não pode ser superior a
quatro anos" (48 months; the "n.º 4 … seis anos" cross-reference of art. 7 n.º 6 is to the original
numbering). The code limit is a parameter `codeLimit` (months) since it changed over time. -/
def termIncertoLimit (codeLimit start entry : Nat) : Nat :=
  if start < entry then entry + 72 else start + codeLimit

theorem termIncerto_preexisting_longer : ∀ k s e, s < e → termIncertoLimit k s e > s + 72 := by
  intro k s e h; unfold termIncertoLimit; simp [h]

/-- Source: Lei 7/2009 [decreto] art. 10 n.ºs 2–3 (vigor 1900-01-01): caducity when a) the last full
publication entered into force "há, pelo menos, seis anos e meio" (78 months), b) valid denúncia under
the Code, c) "pelo menos 18 meses a contar da denúncia", d) no revision; n.º 3: "também caduca,
verificando-se todos os outros factos, logo que decorram 18 meses a contar da denúncia".
Reading E: a) is checked at entry into force `e`; reading L: at the caducity date. Months. -/
def caducE (pub den e : Nat) (b d : Bool) : Option Nat :=
  if b && d && decide (pub + 78 ≤ e) then some (max e (den + 18)) else none

def caducL (pub den e : Nat) (b d : Bool) : Option Nat :=
  if b && d then some (max e (max (den + 18) (pub + 78))) else none

theorem caduc_readings_agree : ∀ pub den e b d, pub + 78 ≤ e →
    caducE pub den e b d = caducL pub den e b d := by
  intro pub den e b d h
  unfold caducE caducL
  cases b <;> cases d <;> simp [h] <;> try omega

/-- **Finding**: the readings differ exactly when a) fails at entry into force. -/
theorem caduc_readings_differ : ∀ pub den e, e < pub + 78 →
    caducE pub den e true true ≠ caducL pub den e true true := by
  intro pub den e h
  unfold caducE caducL
  simp
  omega

theorem caduc_after_18 : ∀ pub den e b d t, caducL pub den e b d = some t → den + 18 ≤ t := by
  intro pub den e b d t h
  unfold caducL at h
  cases b <;> cases d <;> simp at h <;> omega

end Law.Trabalho.Contraordenacoes
