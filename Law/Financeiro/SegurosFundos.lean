import Law.Common

/-!
# RJASR (insurance) and RJFP (pension funds): prudential thresholds, qualifying holdings,
# coimas, prescription and portability

## What is formalized (sources)

* `Lei 147/2015 [anexo]` — Regime jurídico de acesso e exercício da atividade seguradora e
  resseguradora (RJASR), consolidated text of the base act (latest vigor per article):
  art. 5.º n.º 2 (large risks; the garbled list "alíneas d), a f), g), k) e l)"), 8.º, 12.º
  (ramos and groups of ramos, used to decide the reading of 5.º), 17.º (five-yearly revision of
  euro amounts), 55.º–57.º (authorization deadlines, caducity), 60.º (minimum share capital),
  62.º (legal reserve), 115.º (tier limits), 119.º, 125.º n.º 4, 128.º n.º 4 (standard formula,
  symmetric adjustment, operational-risk cap), 147.º n.ºs 3, 6 (MCR floor and corridor),
  162.º, 163.º, 165.º, 168.º, 170.º (qualifying holdings), 306.º, 307.º (recovery deadlines),
  363.º–367.º, 369.º, 369.º-A, 370.º, 371.º, 372.º, 373.º, 374.º (contraordenações).
* `Lei 27/2020 [anexo]` — Regime jurídico da constituição e funcionamento dos fundos de pensões e
  das entidades gestoras (RJFP): art. 5.º n.º 1 f) (definition), 18.º n.ºs 2, 4, 19.º, 20.º n.ºs
  3–4, 32.º n.º 1 c), 33.º, 34.º, 36.º, 37.º, 60.º, 61.º, 65.º b), 71.º, 72.º, 77.º, 78.º, 80.º,
  83.º, 85.º, 97.º n.ºs 2 d)-e), 4 b), 98.º, 99.º, 218.º–222.º, 224.º–229.º, 230.º.
* General part re-stated locally (applicable via RJASR 374.º / RJFP 230.º): `DL 433/1982 [corpo]`
  art. 18.º n.ºs 2–3 (vigor 1995-10-01), 27.º and 28.º n.º 3 (vigor 2001-12-29).

Units: money in integer cents (ℕ); percentages of holdings in sixtieths (10 % = 6, 20 % = 12,
⅓ = 20, 50 % = 30); where a statute multiplies a frame by ⁴⁄₃ or ½ we work in twelfths of a cent
(`fator12`) so all values are exact; pension margins in thousandths of a cent (1 % = 10/1000,
1 ‰ = 1/1000); deadlines in abstract days or months (the statutes count them per the CPA, RJASR 13.º).

## FINDINGS (all proved below)

Coimas and prescription
* `molduras_coincidem`, `acessorias_coincidem`, `indice_coincide`: the six coima frames, the
  fixed euro amounts of the index-benchmark frames and the accessory-sanction durations of the RJFP
  (224.º–227.º, 229.º) are identical to the RJASR ones (369.º–371.º, 369.º-A, 373.º); the
  turnover base of the 10 % alternative is worded differently (RJASR: individual or consolidated
  accounts; RJFP: "últimas contas disponíveis") and is a parameter here. `prescricao` is a single
  rule (367.º = 222.º word for word; checked against the text, not proved).
* `moldura_mono_gravidade`, `moldura_mono_agente`, `moldura_nao_reticulado`,
  `moldura_escada`: frames grow with gravity and from natural to legal person, but the table is not
  a lattice — a legal person's *simple* maximum (500 000 €) exceeds a natural person's *grave*
  maximum (300 000 €), and a natural person's *muito grave* maximum (1 M€) is below a legal
  person's *grave* maximum (1,5 M€). The minima form an exact staircase: the legal-person minimum
  of each gravity equals the natural-person minimum of the next one.
* `beneficio_leituraA_excede`, `beneficio_leituraB_negligencia_frustra(_iff)`: 363.º n.º 6 / 218.º n.º 6
  raise "o limite máximo da coima aplicável" to 2 × benefit. If the raise is applied to the frame
  already halved for negligence (372.º n.º 3), the coima can always exceed the benefit (n.º 5);
  if the raise is applied first and then halved, n.º 5 becomes unattainable exactly in the cases
  the raise was designed for (2 × benefit ≥ maximum).
* `especial_domina_rgco`, `rgco_limitado`, `especial_ilimitado`: the special raise always allows at
  least the RGCO 18.º n.º 2 raise and is unbounded, whereas the RGCO raise never exceeds ⁴⁄₃ of
  the maximum — so the special rule "contraria" the RGCO and displaces it (374.º / 230.º).
* `indice_excede_muito_grave`: the benchmark infraction of 369.º-A / 227.º (legal person) has a
  higher maximum than a muito grave infraction iff the turnover exceeds 50 000 000 €.
* `prescricao_rgco_redundante`, `prescricao_rgco_diverge_iff`: the special 5-year period of 367.º
  n.º 1 coincides with the RGCO 27.º a) period for every frame, also after recidivism, negligence
  or attempt alone (the halved simple natural-person maximum, 50 000 €, clears the 49 879,79 € line
  by 120,21 €); it departs from the RGCO (which would give 3 years) only for a negligent attempt of
  a simple infraction by a natural person.
* `prescricao_limite_absoluto`, `prescricao_cap_mono`: with RGCO 28.º n.º 3 the procedure can last
  at most 90 months + the suspension cap of 367.º n.ºs 4–6, i.e. ≤ 120 / 150 months (simple) and
  ≤ 150 / 210 months (grave, muito grave), monotone in gravity. Only the 367.º n.º 3 suspension is
  modelled: 367.º n.º 3 keeps "outras causas de suspensão" (e.g. RGCO 27.º-A), which would add to
  these bounds.
* `ocultacao_nunca_encurta`, `ocultacao_ilimitada`: concealment (367.º n.º 2) never shortens the
  period and makes it unbounded in calendar time.
* `omissao_agrava`: the order-to-comply escalation (365.º n.º 3 / 220.º n.º 3) never lowers a frame.
* `acessoria_mono`: the inhibition durations of 373.º b) / 229.º b) are monotone in gravity.

Qualifying holdings
* `avisoRJ_iff_nivel`, `nivel_mono`, `aviso_fracionamento`: prior notice under 162.º n.º 1 is due
  exactly when the number of thresholds (10 %, 20 %, ⅓, 50 %) attained rises; hence any chain of
  partial acquisitions whose total triggers notice has a step that triggers it (n.º 2's
  anti-avoidance clause is implied for sequential steps).
* `avisoFP_implica_RJ`, `avisoRJ_nao_implica_FP`: the RJFP ladder (77.º: 10 %, 20 %, 50 %) omits the
  ⅓ threshold: every acquisition notifiable under the RJFP is notifiable under the RJASR but not
  conversely (25 % → 40 %).
* `inibicao_leituraB_definida`, `inibicao_leituraA_vazia`, `inibicao_exata`: 168.º n.º 1 inhibits
  votes down to "o mais baixo dos limiares estabelecidos no n.º 1 do artigo 162.º" crossed. If only
  the explicit thresholds (20 %, ⅓, 50 %) count, an unnotified acquisition of a 10–20 % holding
  (the commonest breach of 162.º) cannot be met by inhibition at all; counting the 10 % threshold
  makes the inhibition defined in every case where notice was due, and it then removes exactly the
  excess over the threshold, never touching votes held before the acquisition.
* `apreciacao_agregada_limite`, `apreciacao_por_pedido_ilimitada`: 163.º n.ºs 4–6 (= 78.º): the
  60-day assessment can end at most on day 90 (80) if the 30 (20)-day cap is on the aggregate
  suspension; read per request, the period is unbounded.

Solvency (RJASR)
* `mcr_ge_piso`, `mcr_leituras_coincidem`, `mcr_leituraR2_viola_piso`: the absolute floor of
  147.º n.º 3 must be applied after the 25–45 % corridor of n.º 6 ("Sem prejuízo do disposto no
  n.º 3"); the readings coincide whenever the floor is ≤ 45 % SCR, and the other order of operations
  yields an MCR below the absolute floor.
* `mcr_le_scr_iff`, `mcr_sem_scr`: the MCR exceeds the SCR iff the absolute floor does; then an
  insurer can breach the MCR (307.º) while covering the SCR (306.º not triggered) — the two
  recovery ladders invert.
* `capital_SA_cobre_piso`, `capital_mutua_piso_iff`: for every activity profile the minimum share
  capital of a sociedade anónima (60.º n.º 1) is ≥ the MCR absolute floor (147.º n.º 3); for a
  mútua de seguros (60.º n.º 3: 3 750 000 €) this holds iff it is not a composite. Both use the
  *base* amounts of 147.º n.º 3; `capital_SA_revisao_falha`: after any revision under 17.º (which
  moves the floors but not the capitals) the equality case (2 500 000 €, 60.º n.º 1 a) vs 147.º
  n.º 3 a)) breaks — the SA floor-coverage result does not survive revision.
* `fundos_elegiveis_lt`, `tiers_independentes`: under 115.º n.º 2 eligible own funds are < 3 ×
  tier 1, and under n.º 4 eligible basic own funds < 2 × tier 1 (direct restatements); the two
  conditions of n.º 2 are independent.
* `scr_cap_oper`: with the 30 % cap of 128.º n.º 4 and a non-positive 129.º adjustment, the
  standard-formula SCR is ≤ 1,3 × BSCR + the unit-linked expense charge.
* `revisao_leituras_sobem`, `revisao_leituras_diferem`: 17.º n.º 1 "arredondamentos até um múltiplo
  de 100 000 €" — under both the round-up and round-to-nearest readings, any triggered revision
  (≥ 5 %, n.º 2) of an amount ≥ 1 000 000 € raises it by ≥ 100 000 €; the readings differ.
* `grandes_riscos_leituraA`, `grandes_riscos_leituraB_incoerente`: in 5.º n.º 2 a) "alíneas d), a
  f), g), k) e l)" must mean d) to f): this makes a), b), c) a partition of ramos c) … p) and makes
  every ramo of the "Seguro aéreo" and "Seguro marítimo e transportes" groups of 12.º a large
  risk; the literal list {d, a, f, g, k, l} leaves aircraft hull (e) a mass risk while aircraft
  liability (k) and personal accident (a) are large risks.

Pension funds (RJFP)
* `piso98_le_1pct`, `piso98_redundante_a`, `piso98_redundante_bi`, `piso98_vincula_iff`: the floor of
  98.º n.º 2 (1 % up to 75 M€, 1 ‰ above) never exceeds 1 % of the funds, so it is redundant in
  cases n.º 1 a) and b) i); it can bind only in case b) ii) (25 % of expenses), and does
  (`piso98_vincula_possivel`). (`piso98_vincula_iff` is the "only if" direction.)
* `fundo_garantia_excede_margem`, `garantia_bi_iff`, `garantia_piso_iff`: 99.º says the guarantee
  fund is "parte integrante da margem de solvência", but its 800 000 € minimum exceeds the whole
  required margin of every manager with fixed fees (b) i)) and funds < 80 M€, and of every manager
  on the bare floor with funds < 125 M€; `garantia_terco_vincula`: the "um terço" rule only matters
  on the bare floor above 1 725 M€.
* `hibridos_inclusiva_iff`, `hibridos_exclusiva_mais_estrita`, `hibridos_partes`: the 50 % cap of
  97.º n.º 2 d)-e) on "a margem de solvência disponível" is circular; reading it on the margin
  including the instruments is equivalent to "hybrids ≤ core elements and ≤ ½ required margin",
  the exclusive reading caps them at ⅓ of the resulting available margin.
* `portabilidade_dc_40`, `portabilidade_bd_85`, `portabilidade_justo`: art. 33.º gives a maximum
  chain of 40 days (defined contribution) / 85 days (defined benefit) from the request to the
  participant's information, and the bounds are attained. `pedido_bd_viavel_iff`: the 10-day reply
  of the transferring manager (n.º 2) fits in the 45-day acceptance window iff it is requested by
  day 35.
* `comissao33_liquido`: the 0,5 % cap of 33.º n.º 6 leaves ≥ 99,5 % of the value.
* `resolucao_ge_renuncia`: the refund on resolução (36.º n.º 2) is never below the refund on
  renúncia (37.º n.ºs 2–4), in every scenario.
* `transferencia61_implica_pensao`: the funding condition for transferring vested rights (61.º n.º
  2) implies the one for paying new pensions (n.º 1).
* `aquisicao_leitura_inclusiva`, `aquisicao_leitura_exclusiva_ilimitada`: 20.º n.º 4 (waiting
  period counted in the vesting period) is what makes the 3-year cap of n.º 3 binding.
* `decisao56_limites`, `caducidade_fp_posterior`: authorization decisions (56.º = 71.º) are due
  within [6, 12] months; the RJFP caducity clock (from publication) never runs out before the
  RJASR one (from authorization).

## Deliberately left out
The correlation-matrix aggregation of the BSCR (annex to the RJASR) and the delegated-act
calibrations; qualitative conditions (governance, fit and proper, conduct); the list of conduct
infractions of 369.º–371.º / 224.º–226.º beyond their frames; the "filial" trigger of 162.º / 77.º
(control is not a percentage) and the "influência significativa" limb of the qualifying-holding
definition (6.º n.º 1 f) / 5.º n.º 1 f)) — holdings are a single percentage of capital or votes;
the day-50 cut-off for information requests (163.º n.º 5 / 78.º n.º 5), which does not affect the
bounds since suspended days do not run; the 7-year extension of 306.º n.º 6 (`prazosSCR` is the
ordinary schedule); the 25 % sub-cap for fixed-term instruments in 97.º n.º 2 d); in 17.º the
variation `v` serves both as the cumulative index variation (n.º 1) and as the trigger since the
last revision (n.º 2), i.e. a first revision is modelled; public holidays and CPA counting rules (deadlines are abstract day
counts); the 98.º n.º 3 recalculation is a parameter; RMMG and turnover are parameters; group
supervision (252.º ff.), liquidation and cross-border chapters.
-/

namespace Law.Financeiro.SegurosFundos

/-! ## 1. Coima frames -/

inductive Gravidade | simples | grave | muitoGrave
  deriving DecidableEq, Repr

inductive Agente | singular | coletiva
  deriving DecidableEq, Repr

def Gravidade.rank : Gravidade → Nat
  | .simples => 0 | .grave => 1 | .muitoGrave => 2

def Agente.rank : Agente → Nat
  | .singular => 0 | .coletiva => 1

/-- A coima frame, limits in cents. -/
structure Moldura where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

/-- RJASR coima frames.
Source: Lei 147/2015 [anexo] art. 369 (vigor 1900-01-01) — simples: 2 500 € a 100 000 € /
7 500 € a 500 000 €;
Source: Lei 147/2015 [anexo] art. 370 (vigor 2019-01-21) — graves: 7 500 € a 300 000 € /
15 000 € a 1 500 000 €;
Source: Lei 147/2015 [anexo] art. 371 (vigor 2019-01-21) — muito graves: 15 000 € a 1 000 000 € /
30 000 € a 5 000 000 €. -/
def molduraRJ : Gravidade → Agente → Moldura
  | .simples, .singular => ⟨250000, 10000000⟩
  | .simples, .coletiva => ⟨750000, 50000000⟩
  | .grave, .singular => ⟨750000, 30000000⟩
  | .grave, .coletiva => ⟨1500000, 150000000⟩
  | .muitoGrave, .singular => ⟨1500000, 100000000⟩
  | .muitoGrave, .coletiva => ⟨3000000, 500000000⟩

/-- RJFP coima frames (transcribed independently).
Source: Lei 27/2020 [anexo] art. 224 (vigor 1900-01-01) — "2500 (euro) a 100 000 (euro) ou de
7500 (euro) a 500 000 (euro)";
Source: Lei 27/2020 [anexo] art. 225 (vigor 1900-01-01) — "7500 (euro) a 300 000 (euro) ou de
15 000 (euro) a 1 500 000 (euro)";
Source: Lei 27/2020 [anexo] art. 226 (vigor 1900-01-01) — "15 000 (euro) a 1 000 000 (euro) ou de
30 000 (euro) a 5 000 000 (euro)". -/
def molduraFP : Gravidade → Agente → Moldura
  | .simples, .singular => ⟨2500 * 100, 100000 * 100⟩
  | .simples, .coletiva => ⟨7500 * 100, 500000 * 100⟩
  | .grave, .singular => ⟨7500 * 100, 300000 * 100⟩
  | .grave, .coletiva => ⟨15000 * 100, 1500000 * 100⟩
  | .muitoGrave, .singular => ⟨15000 * 100, 1000000 * 100⟩
  | .muitoGrave, .coletiva => ⟨30000 * 100, 5000000 * 100⟩

theorem molduras_coincidem : ∀ g a, molduraRJ g a = molduraFP g a := by
  intro g a; cases g <;> cases a <;> decide

theorem moldura_bem_formada : ∀ g a, (molduraRJ g a).lo < (molduraRJ g a).hi := by
  intro g a; cases g <;> cases a <;> decide

theorem moldura_mono_gravidade : ∀ g g' a, g.rank ≤ g'.rank →
    (molduraRJ g a).lo ≤ (molduraRJ g' a).lo ∧ (molduraRJ g a).hi ≤ (molduraRJ g' a).hi := by
  intro g g' a; cases g <;> cases g' <;> cases a <;> decide

theorem moldura_mono_agente : ∀ g a a', a.rank ≤ a'.rank →
    (molduraRJ g a).lo ≤ (molduraRJ g a').lo ∧ (molduraRJ g a).hi ≤ (molduraRJ g a').hi := by
  intro g a a'; cases g <;> cases a <;> cases a' <;> decide

/-- The frames are not monotone in the product order (gravity, agent) "crossed": a legal person's
simple maximum exceeds a natural person's grave maximum, and a natural person's muito grave
maximum is below a legal person's grave maximum. -/
theorem moldura_nao_reticulado :
    (molduraRJ .grave .singular).hi < (molduraRJ .simples .coletiva).hi ∧
    (molduraRJ .muitoGrave .singular).hi < (molduraRJ .grave .coletiva).hi ∧
    ¬ (∀ g g' a a', g.rank ≤ g'.rank → (molduraRJ g a).hi ≤ (molduraRJ g' a').hi) := by
  refine ⟨by decide, by decide, ?_⟩
  intro h
  have := h .simples .grave .coletiva .singular (by decide)
  exact absurd this (by decide)

/-- Staircase: legal-person minimum of each gravity = natural-person minimum of the next. -/
theorem moldura_escada :
    (molduraRJ .simples .coletiva).lo = (molduraRJ .grave .singular).lo ∧
    (molduraRJ .grave .coletiva).lo = (molduraRJ .muitoGrave .singular).lo := by decide

/-! ### Modifiers: recidivism (×4/3), negligence (×1/2), attempt (specially attenuated, ×1/2) -/

/-- Multiplier in twelfths applied to both limits.
Source: Lei 147/2015 [anexo] art. 364 n.º 2 (vigor 1900-01-01) — "elevados em um terço";
Source: Lei 147/2015 [anexo] art. 372 n.ºs 2–3 (vigor 1900-01-01) — "especialmente atenuada";
negligence "reduzidos a metade";
Source: DL 433/1982 [corpo] art. 18 n.º 3 (vigor 1995-10-01) — special attenuation halves both
limits; Source: Lei 27/2020 [anexo] art. 219 n.º 2, art. 228 n.ºs 2–3 (vigor 1900-01-01). -/
def fator12 (reinc negl tent : Bool) : Nat :=
  (if reinc then 16 else 12) / ((if negl then 2 else 1) * (if tent then 2 else 1))

/-- Frame maximum after modifiers, in twelfths of a cent. -/
def hi12 (g : Gravidade) (a : Agente) (r n t : Bool) : Nat := (molduraRJ g a).hi * fator12 r n t
/-- Frame minimum after modifiers, in twelfths of a cent. -/
def lo12 (g : Gravidade) (a : Agente) (r n t : Bool) : Nat := (molduraRJ g a).lo * fator12 r n t

theorem fator12_exato : ∀ r n t, fator12 r n t * ((if n then 2 else 1) * (if t then 2 else 1))
    = (if r then 16 else 12) := by
  intro r n t; cases r <;> cases n <;> cases t <;> decide

/-- Order-to-comply escalation: failing to comply incurs the muito grave sanction.
Source: Lei 147/2015 [anexo] art. 365 n.º 3 (vigor 1900-01-01);
Source: Lei 27/2020 [anexo] art. 220 n.º 3 (vigor 1900-01-01) -/
def molduraOmissao (_g : Gravidade) (a : Agente) : Moldura := molduraRJ .muitoGrave a

theorem omissao_agrava : ∀ g a, (molduraRJ g a).lo ≤ (molduraOmissao g a).lo ∧
    (molduraRJ g a).hi ≤ (molduraOmissao g a).hi := by
  intro g a; exact moldura_mono_gravidade g .muitoGrave a (by cases g <;> decide)

/-! ### Benefit raise (363.º n.º 6 / 218.º n.º 6) combined with negligence -/

/-- Reading A: the raise to 2 × benefit applies to the maximum already modified (twelfths).
Source: Lei 147/2015 [anexo] art. 363 n.º 6 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 218 n.º 6 -/
def maxBenefA (hi f B : Nat) : Nat := max (hi * f) (12 * (2 * B))

/-- Reading B: raise first, then the modifier.
Source: Lei 147/2015 [anexo] art. 363 n.º 6, art. 372 n.º 3 (vigor 1900-01-01) -/
def maxBenefB (hi f B : Nat) : Nat := max hi (2 * B) * f

/-- Reading A: the coima can always exceed the benefit (363.º n.º 5), for any modifier. -/
theorem beneficio_leituraA_excede (hi f B : Nat) (hB : 0 < B) : 12 * B < maxBenefA hi f B := by
  unfold maxBenefA; omega

/-- Reading B with negligence (f = 6/12): whenever the raise matters (2B ≥ max), the coima can
never exceed the benefit — 363.º n.º 5 becomes unattainable. -/
theorem beneficio_leituraB_negligencia_frustra (hi B : Nat) (h : hi ≤ 2 * B) :
    maxBenefB hi (fator12 false true false) B ≤ 12 * B := by
  have hf : fator12 false true false = 6 := by decide
  rw [hf]; simp only [maxBenefB]; rw [Nat.max_def]; split <;> omega

/-- …and conversely: under reading B with negligence, n.º 5 is attainable iff the raise does not
operate (hi > 2B), so the frustration happens exactly in the cases the raise exists for. -/
theorem beneficio_leituraB_negligencia_frustra_iff (hi B : Nat) :
    maxBenefB hi (fator12 false true false) B ≤ 12 * B ↔ hi ≤ 2 * B := by
  have hf : fator12 false true false = 6 := by decide
  rw [hf]; simp only [maxBenefB]; rw [Nat.max_def]; split <;> omega

/-- Reading B is the stricter one exactly in the opposite direction for recidivism: with a
multiplier ≥ 1 (f ≥ 12) it never yields less than reading A. -/
theorem beneficio_leituras_reincidencia (hi B f : Nat) (hf : 12 ≤ f) :
    maxBenefA hi f B ≤ maxBenefB hi f B := by
  simp only [maxBenefA, maxBenefB]
  apply Nat.max_le.mpr
  constructor
  · exact Nat.mul_le_mul_right _ (Nat.le_max_left _ _)
  · have h1 : 12 * (2 * B) ≤ 2 * B * f := by
      rw [Nat.mul_comm 12]; exact Nat.mul_le_mul_left _ hf
    exact Nat.le_trans h1 (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))

/-- RGCO raise: up to the benefit, but never more than one third above the maximum (in thirds of
a cent: `3·hi` is the maximum).
Source: DL 433/1982 [corpo] art. 18 n.º 2 (vigor 1995-10-01) -/
def maxRGCO3 (hi B : Nat) : Nat := if hi < B then min (3 * B) (4 * hi) else 3 * hi

/-- Special raise, in thirds of a cent.
Source: Lei 147/2015 [anexo] art. 363 n.º 6 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 218 n.º 6 -/
def maxEsp3 (hi B : Nat) : Nat := 3 * max hi (2 * B)

theorem especial_domina_rgco (hi B : Nat) : maxRGCO3 hi B ≤ maxEsp3 hi B := by
  unfold maxRGCO3 maxEsp3; rw [Nat.max_def]; split <;> split <;> omega

theorem rgco_limitado (hi B : Nat) : maxRGCO3 hi B ≤ 4 * hi := by
  unfold maxRGCO3; split <;> omega

theorem especial_ilimitado (hi M : Nat) : ∃ B, M < maxEsp3 hi B :=
  ⟨M + 1, by unfold maxEsp3; rw [Nat.max_def]; split <;> omega⟩

/-! ### Benchmark-index infractions (369.º-A / 227.º) -/

/-- Legal-person maximum ×10, as a function of turnover `V` (cents): the higher of 1 000 000 € and
10 % of turnover.
Source: Lei 147/2015 [anexo] art. 369-A n.º 1 (vigor 2018-08-01);
Source: Lei 27/2020 [anexo] art. 227 n.º 1 (vigor 1900-01-01) -/
def indiceHi10 (V : Nat) : Nat := max (10 * 100000000) V

/-- Natural-person frame of 369.º-A n.º 1 (RJASR) and of 227.º n.º 1 (RJFP).
Source: Lei 147/2015 [anexo] art. 369-A n.º 1 (vigor 2018-08-01) — "(euro) 7 500 a (euro) 500 000" -/
def indiceSingularRJ : Moldura := ⟨750000, 50000000⟩
/-- Source: Lei 27/2020 [anexo] art. 227 n.º 1 (vigor 1900-01-01) — "7500 (euro) a 500 000 (euro)" -/
def indiceSingularFP : Moldura := ⟨7500 * 100, 500000 * 100⟩

/-- Legal-person minimum of the index frame (both regimes): 15 000 €.
Source: Lei 147/2015 [anexo] art. 369-A n.º 1 (vigor 2018-08-01) — "de (euro) 15 000 a (euro)
1 000 000 ou correspondente a 10 %"; Lei 27/2020 [anexo] art. 227 n.º 1 — "de 15 000 (euro) a
1 000 000 (euro) ou correspondente a 10 %". -/
def indiceColetivaLoRJ : Nat := 1500000
def indiceColetivaLoFP : Nat := 15000 * 100

/-- The fixed parts of the index frames coincide. NOT proved (and not true textually): the
turnover base of the 10 % alternative differs — RJASR 369.º-A n.º 1 takes "as últimas contas
individuais, ou consolidadas caso esteja sujeita à sua elaboração", RJFP 227.º n.º 1 "as últimas
contas disponíveis aprovadas pelo órgão de administração" (no mention of consolidated accounts);
`indiceHi10` models the turnover `V` as a parameter, so this difference is outside the model. -/
theorem indice_coincide : indiceSingularRJ = indiceSingularFP ∧
    indiceColetivaLoRJ = indiceColetivaLoFP := by decide

/-- Benefit raise for index infractions: triple the benefit.
Source: Lei 147/2015 [anexo] art. 369-A n.º 3 (vigor 2018-08-01); Lei 27/2020 [anexo] art. 227 n.º 3 -/
def indiceRaise (hi B : Nat) : Nat := max hi (3 * B)

theorem indice_raise_domina (hi B : Nat) : max hi (2 * B) ≤ indiceRaise hi B := by
  unfold indiceRaise; rw [Nat.max_def, Nat.max_def]; split <;> split <;> omega

theorem indice_excede_muito_grave (V : Nat) :
    10 * (molduraRJ .muitoGrave .coletiva).hi < indiceHi10 V ↔ 5000000000 < V := by
  simp only [indiceHi10, molduraRJ]; rw [Nat.max_def]; split <;> omega

/-! ### Accessory sanctions: inhibition durations (months) -/

/-- Inhibition of functions for natural persons, (min, max) months.
Source: Lei 147/2015 [anexo] art. 373 n.º 1 b) (vigor 1900-01-01) — "até três anos, nos casos
previstos nos artigos 369.º e 370.º, ou de um a 10 anos, nos casos previstos no artigo 371.º" -/
def inibicaoRJ : Gravidade → Nat × Nat
  | .simples => (0, 36) | .grave => (0, 36) | .muitoGrave => (12, 120)
/-- Source: Lei 27/2020 [anexo] art. 229 n.º 1 b) (vigor 1900-01-01) -/
def inibicaoFP : Gravidade → Nat × Nat
  | .simples => (0, 3 * 12) | .grave => (0, 3 * 12) | .muitoGrave => (1 * 12, 10 * 12)

/-- Other accessory durations (months): c) interdiction with new clients ≤ 3 years, d) 1–10
years, e) vote suspension 6 months – 3 years.
Source: Lei 147/2015 [anexo] art. 373 n.º 1 c)-e) (vigor 1900-01-01);
Source: Lei 27/2020 [anexo] art. 229 n.º 1 c)-e) (vigor 1900-01-01) -/
def outrasRJ : List (Nat × Nat) := [(0, 36), (12, 120), (6, 36)]
def outrasFP : List (Nat × Nat) := [(0, 3 * 12), (1 * 12, 10 * 12), (6, 3 * 12)]

theorem acessorias_coincidem : (∀ g, inibicaoRJ g = inibicaoFP g) ∧ outrasRJ = outrasFP := by
  refine ⟨?_, by decide⟩; intro g; cases g <;> decide

theorem acessoria_mono : ∀ g g', g.rank ≤ g'.rank →
    (inibicaoRJ g).1 ≤ (inibicaoRJ g').1 ∧ (inibicaoRJ g).2 ≤ (inibicaoRJ g').2 := by
  intro g g'; cases g <;> cases g' <;> decide

/-! ## 2. Prescription -/

/-- Procedure prescription: 5 years (60 months) for every infraction.
Source: Lei 147/2015 [anexo] art. 367 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 222 n.º 1 -/
def prescricao : Nat := 60

/-- RGCO 27.º period (months) as a function of the frame maximum, given in twelfths of a cent.
Source: DL 433/1982 [corpo] art. 27 (vigor 2001-12-29) — 49 879,79 € / 2 493,99 € -/
def prazoRGCO12 (hi12 : Nat) : Nat :=
  if 12 * 4987979 ≤ hi12 then 60 else if 12 * 249399 ≤ hi12 then 36 else 12

/-- Without the special rule, the RGCO would give the same 5 years for every frame, also after
recidivism, negligence or attempt (one at a time, or recidivism with one of them). -/
theorem prescricao_rgco_redundante : ∀ g a r n t, ¬ (n = true ∧ t = true) →
    prazoRGCO12 (hi12 g a r n t) = prescricao := by
  intro g a r n t h
  cases g <;> cases a <;> cases r <;> cases n <;> cases t <;> simp_all <;> decide

/-- …and departs from it only for a negligent attempt of a simple infraction by a natural person. -/
theorem prescricao_rgco_diverge_iff : ∀ g a r n t,
    prazoRGCO12 (hi12 g a r n t) ≠ prescricao ↔
      (g = .simples ∧ a = .singular ∧ n = true ∧ t = true) := by
  intro g a r n t
  cases g <;> cases a <;> cases r <;> cases n <;> cases t <;> decide

/-- Suspension cap (months) of 367.º n.ºs 4–6: 30 months (simple) / 5 years, doubled with an
appeal to the Constitutional Court.
Source: Lei 147/2015 [anexo] art. 367 n.ºs 3–6 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 222 -/
def capSuspensao (g : Gravidade) (tc : Bool) : Nat :=
  (match g with | .simples => 30 | _ => 60) * (if tc then 2 else 1)

/-- Absolute limit (months) from the start, under RGCO 28.º n.º 3: period plus half, plus the time
of suspension `s`.
Source: DL 433/1982 [corpo] art. 28 n.º 3 (vigor 2001-12-29) -/
def limiteAbsoluto (s : Nat) : Nat := prescricao + prescricao / 2 + s

theorem prescricao_limite_absoluto (g : Gravidade) (tc : Bool) (s : Nat)
    (hs : s ≤ capSuspensao g tc) :
    limiteAbsoluto s ≤ 90 + capSuspensao g tc ∧ limiteAbsoluto s ≤ 210 := by
  cases g <;> cases tc <;> simp [capSuspensao, limiteAbsoluto, prescricao] at hs ⊢ <;> omega

theorem prescricao_cap_mono : ∀ g g' tc, g.rank ≤ g'.rank →
    capSuspensao g tc ≤ capSuspensao g' tc := by
  intro g g' tc; cases g <;> cases g' <;> cases tc <;> decide

/-- Start of the period: practice date, or the ASF's knowledge in case of concealment.
Source: Lei 147/2015 [anexo] art. 367 n.º 2 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 222 n.º 2 -/
def inicio (pratica conhecimento : Nat) (ocultacao : Bool) : Nat :=
  if ocultacao then conhecimento else pratica

theorem ocultacao_nunca_encurta (p k : Nat) (h : p ≤ k) :
    inicio p k false + prescricao ≤ inicio p k true + prescricao := by
  simp [inicio]; omega

theorem ocultacao_ilimitada (p M : Nat) : ∃ k, p ≤ k ∧ M < inicio p k true + prescricao :=
  ⟨p + M, by omega, by simp [inicio, prescricao]; omega⟩

/-- Prescription of coimas and accessory sanctions: 5 years from finality.
Source: Lei 147/2015 [anexo] art. 367 n.º 7 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 222 n.º 7 -/
def prescricaoCoima : Nat := 60

/-- Recidivism window: 5 years since the previous practice.
Source: Lei 147/2015 [anexo] art. 364 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 219 n.º 1 -/
def reincidente (praticaAnterior condenado praticaNova : Nat) : Prop :=
  condenado ≤ praticaNova ∧ praticaNova < praticaAnterior + 60

/-! ## 3. Qualifying holdings (RJASR 6.º f), 162.º–170.º; RJFP 5.º f), 77.º–85.º) -/

/-- Holding `h` out of total `T` attains `k`/60.
Source: Lei 147/2015 [anexo] art. 6 n.º 1 f) (vigor 1900-01-01) — participação qualificada
"pelo menos 10 %"; Lei 27/2020 [anexo] art. 5 n.º 1 f) (vigor 1900-01-01) -/
def atinge (h T k : Nat) : Prop := k * T ≤ 60 * h

instance (h T k : Nat) : Decidable (atinge h T k) := inferInstanceAs (Decidable (_ ≤ _))

/-- Indicator of a threshold. -/
def ind (k h T : Nat) : Nat := if k * T ≤ 60 * h then 1 else 0

theorem ind_mono (k T : Nat) {h h' : Nat} (hh : h ≤ h') : ind k h T ≤ ind k h' T := by
  unfold ind; split <;> split <;> omega

theorem ind_le_one (k h T : Nat) : ind k h T ≤ 1 := by unfold ind; split <;> omega

/-- RJASR ladder: 10 % (qualifying), 20 %, ⅓, 50 %.
Source: Lei 147/2015 [anexo] art. 162 n.º 1 (vigor 1900-01-01) -/
def nivelRJ (h T : Nat) : Nat := ind 6 h T + ind 12 h T + ind 20 h T + ind 30 h T

/-- RJFP ladder: 10 % (qualifying), 20 %, 50 % — no ⅓ threshold.
Source: Lei 27/2020 [anexo] art. 77 n.º 1 (vigor 1900-01-01) -/
def nivelFP (h T : Nat) : Nat := ind 6 h T + ind 12 h T + ind 30 h T

/-- Prior notice (RJASR 162.º n.º 1): acquiring a qualifying holding, or increasing it so that 20 %,
⅓ or 50 % is attained or exceeded.
Source: Lei 147/2015 [anexo] art. 162 n.º 1 (vigor 1900-01-01) -/
def avisoRJ (h1 h2 T : Nat) : Prop :=
  ∃ k ∈ [6, 12, 20, 30], ¬ atinge h1 T k ∧ atinge h2 T k

/-- Prior notice (RJFP 77.º n.º 1).
Source: Lei 27/2020 [anexo] art. 77 n.º 1 (vigor 1900-01-01) -/
def avisoFP (h1 h2 T : Nat) : Prop :=
  ∃ k ∈ [6, 12, 30], ¬ atinge h1 T k ∧ atinge h2 T k

theorem nivel_mono (T : Nat) {h h' : Nat} (hh : h ≤ h') : nivelRJ h T ≤ nivelRJ h' T := by
  have := ind_mono 6 T hh; have := ind_mono 12 T hh
  have := ind_mono 20 T hh; have := ind_mono 30 T hh
  unfold nivelRJ; omega

theorem avisoRJ_iff_nivel (h1 h2 T : Nat) (hh : h1 ≤ h2) :
    avisoRJ h1 h2 T ↔ nivelRJ h1 T < nivelRJ h2 T := by
  have m6 := ind_mono 6 T hh; have m12 := ind_mono 12 T hh
  have m20 := ind_mono 20 T hh; have m30 := ind_mono 30 T hh
  simp only [avisoRJ, atinge, List.mem_cons, List.mem_nil_iff, or_false, exists_eq_or_imp,
    exists_eq_left, nivelRJ]
  unfold ind at *
  constructor
  · rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩) <;> simp only [a, b, if_true, if_false] at * <;>
      omega
  · intro hlt
    by_cases a6 : 6 * T ≤ 60 * h1 <;> by_cases b6 : 6 * T ≤ 60 * h2 <;>
    by_cases a12 : 12 * T ≤ 60 * h1 <;> by_cases b12 : 12 * T ≤ 60 * h2 <;>
    by_cases a20 : 20 * T ≤ 60 * h1 <;> by_cases b20 : 20 * T ≤ 60 * h2 <;>
    by_cases a30 : 30 * T ≤ 60 * h1 <;> by_cases b30 : 30 * T ≤ 60 * h2 <;>
    simp only [a6, b6, a12, b12, a20, b20, a30, b30, if_true, if_false] at hlt ⊢ <;>
    simp_all

/-- Consecutive pairs of a chain of holdings starting at `a`. -/
def pares : Nat → List Nat → List (Nat × Nat)
  | _, [] => []
  | a, b :: l => (a, b) :: pares b l

/-- Last holding of a chain. -/
def ultimo : Nat → List Nat → Nat
  | a, [] => a
  | _, b :: l => ultimo b l

/-- A chain whose overall level rises has a step whose level rises. -/
theorem nivel_passo (T : Nat) : ∀ (l : List Nat) (a : Nat),
    nivelRJ a T < nivelRJ (ultimo a l) T → ∃ p ∈ pares a l, nivelRJ p.1 T < nivelRJ p.2 T := by
  intro l
  induction l with
  | nil => intro a h; simp [ultimo] at h
  | cons b l ih =>
    intro a h
    by_cases hab : nivelRJ a T < nivelRJ b T
    · exact ⟨(a, b), by simp [pares], hab⟩
    · obtain ⟨p, hp, hp'⟩ := ih b (by simp only [ultimo] at h; omega)
      exact ⟨p, by simp [pares, hp], hp'⟩

/-- Anti-avoidance (162.º n.º 2): if a non-decreasing chain of acquisitions triggers notice as a
whole, some single step triggers it. -/
theorem aviso_fracionamento (T a : Nat) (l : List Nat)
    (hmono : ∀ p ∈ pares a l, p.1 ≤ p.2) (hle : a ≤ ultimo a l)
    (h : avisoRJ a (ultimo a l) T) : ∃ p ∈ pares a l, avisoRJ p.1 p.2 T := by
  rw [avisoRJ_iff_nivel _ _ _ hle] at h
  obtain ⟨p, hp, hlt⟩ := nivel_passo T l a h
  exact ⟨p, hp, (avisoRJ_iff_nivel _ _ _ (hmono p hp)).mpr hlt⟩

theorem avisoFP_implica_RJ (h1 h2 T : Nat) : avisoFP h1 h2 T → avisoRJ h1 h2 T := by
  rintro ⟨k, hk, h⟩
  refine ⟨k, ?_, h⟩
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hk ⊢
  omega

theorem avisoRJ_nao_implica_FP : avisoRJ 25 40 100 ∧ ¬ avisoFP 25 40 100 := by
  refine ⟨⟨20, by simp, by decide, by decide⟩, ?_⟩
  rintro ⟨k, hk, a, b⟩
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hk
  rcases hk with rfl | rfl | rfl <;> simp_all [atinge]

/-- Lowest threshold of a ladder crossed by the acquisition `h1 → h2` (ladders listed in
increasing order).
Source: Lei 147/2015 [anexo] art. 168 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 83 n.º 1 -/
def menorLimiar : List Nat → Nat → Nat → Nat → Option Nat
  | [], _, _, _ => none
  | k :: ks, h1, h2, T => if ¬ atinge h1 T k ∧ atinge h2 T k then some k else menorLimiar ks h1 h2 T

/-- Reading A of 168.º n.º 1: only the thresholds written in 162.º n.º 1 (20 %, ⅓, 50 %). -/
def limiaresA : List Nat := [12, 20, 30]
/-- Reading B: the 10 % qualifying threshold also counts. -/
def limiaresB : List Nat := [6, 12, 20, 30]

/-- Largest number of votes strictly below threshold `k` (for `k*T ≥ 1`). -/
def abaixo (k T : Nat) : Nat := (k * T - 1) / 60

/-- Votes to inhibit: the excess of `h2` over the largest holding below the threshold. -/
def inibir (k h2 T : Nat) : Nat := h2 - abaixo k T

theorem inibicao_leituraB_definida (h1 h2 T : Nat) (h : avisoRJ h1 h2 T) :
    ∃ k, menorLimiar limiaresB h1 h2 T = some k := by
  obtain ⟨k, hk, a, b⟩ := h
  simp only [limiaresB, menorLimiar]
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl <;> simp_all <;> split <;> simp_all <;> split <;> simp_all <;>
    split <;> simp_all

theorem inibicao_leituraA_vazia :
    avisoRJ 5 15 100 ∧ menorLimiar limiaresA 5 15 100 = none := by
  refine ⟨⟨6, by simp, by decide, by decide⟩, by decide⟩

/-- Under either reading, when a threshold `k` is crossed the inhibition leaves the holder exactly
the largest holding below `k`, which is at least the pre-acquisition holding. -/
theorem inibicao_exata (k h1 h2 T : Nat) (hk : 0 < k) (hT : 0 < T)
    (a : ¬ atinge h1 T k) (b : atinge h2 T k) :
    h1 ≤ h2 - inibir k h2 T ∧ ¬ atinge (h2 - inibir k h2 T) T k ∧
    atinge (h2 - inibir k h2 T + 1) T k := by
  unfold atinge at *
  unfold inibir abaixo
  have hpos : 1 ≤ k * T := Nat.mul_pos hk hT
  refine ⟨?_, ?_, ?_⟩ <;> omega

/-- Assessment period: 60 days; information requests suspend it, capped at 30 (non-EU or
unsupervised acquirer) or 20 days.
Source: Lei 147/2015 [anexo] art. 163 n.ºs 4–6, 9 (vigor 1900-01-01);
Source: Lei 27/2020 [anexo] art. 78 n.ºs 4–6, 9 (vigor 1900-01-01) -/
def capSusp163 (foraUE : Bool) : Nat := if foraUE then 30 else 20

/-- Aggregate reading: the cap bounds the total suspension. -/
def fimAgregado (foraUE : Bool) (susp : List Nat) : Nat := 60 + min susp.sum (capSusp163 foraUE)

/-- Per-request reading: each suspension is capped separately. -/
def fimPorPedido (foraUE : Bool) (susp : List Nat) : Nat :=
  60 + (susp.map (fun s => min s (capSusp163 foraUE))).sum

theorem apreciacao_agregada_limite (f : Bool) (susp : List Nat) :
    fimAgregado f susp ≤ (if f then 90 else 80) := by
  cases f <;> simp [fimAgregado, capSusp163] <;> omega

theorem apreciacao_por_pedido_ilimitada (f : Bool) (M : Nat) :
    ∃ susp : List Nat, (∀ s ∈ susp, s ≤ capSusp163 f) ∧ M < fimPorPedido f susp := by
  refine ⟨List.replicate (M + 1) (capSusp163 f), ?_, ?_⟩
  · intro s hs; rw [List.eq_of_mem_replicate hs]; exact Nat.le_refl _
  · simp only [fimPorPedido, List.map_replicate, List.sum_replicate_nat, Nat.min_self]
    cases f <;> simp [capSusp163] <;> omega

theorem apreciacao_leituras_um_pedido (f : Bool) (s : Nat) :
    fimAgregado f [s] = fimPorPedido f [s] := by simp [fimAgregado, fimPorPedido]

/-- Ex-post communication of the facts: 15 days (both regimes); acknowledgement 2 days.
Source: Lei 147/2015 [anexo] art. 165, art. 162 n.º 4 (vigor 1900-01-01);
Source: Lei 27/2020 [anexo] art. 80, art. 77 n.º 4 (vigor 1900-01-01) -/
def prazoComunicacaoSubsequente : Nat := 15
def prazoAcusoRececao : Nat := 2

/-- Decrease (170.º / 85.º): prior information when falling below 20 %, ⅓ (RJASR only) or 50 %, or
ceasing to hold a qualifying holding.
Source: Lei 147/2015 [anexo] art. 170 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 85 n.º 1 -/
def diminuicaoRJ (h1 h2 T : Nat) : Prop := ∃ k ∈ [6, 12, 20, 30], atinge h1 T k ∧ ¬ atinge h2 T k
def diminuicaoFP (h1 h2 T : Nat) : Prop := ∃ k ∈ [6, 12, 30], atinge h1 T k ∧ ¬ atinge h2 T k

/-- The decrease ladder mirrors the increase ladder: a decrease `h1 → h2` is notifiable iff the
reverse increase `h2 → h1` is. -/
theorem diminuicao_espelho (h1 h2 T : Nat) :
    (diminuicaoRJ h1 h2 T ↔ avisoRJ h2 h1 T) ∧ (diminuicaoFP h1 h2 T ↔ avisoFP h2 h1 T) := by
  constructor <;> constructor <;> rintro ⟨k, hk, a, b⟩ <;> exact ⟨k, hk, b, a⟩

/-! ## 4. Solvency and capital (RJASR) -/

/-- MCR ×100 (cents): the linear MCR `lin` clamped to [25 %, 45 %] of the SCR `S`, then the absolute
floor `A` (147.º n.º 6 is "sem prejuízo do disposto no n.º 3").
Source: Lei 147/2015 [anexo] art. 147 n.ºs 3, 4, 6 (vigor 2020-07-28) -/
def mcr100 (A lin S : Nat) : Nat := max (100 * A) (min (max (100 * lin) (25 * S)) (45 * S))

/-- Alternative order: floor first, then corridor. -/
def mcrR2 (A lin S : Nat) : Nat := min (max (max (100 * lin) (100 * A)) (25 * S)) (45 * S)

theorem mcr_ge_piso (A lin S : Nat) : 100 * A ≤ mcr100 A lin S := Nat.le_max_left _ _

theorem mcr_leituras_coincidem (A lin S : Nat) (h : 100 * A ≤ 45 * S) :
    mcr100 A lin S = mcrR2 A lin S := by
  unfold mcr100 mcrR2
  simp only [Nat.max_def, Nat.min_def]
  repeat' split
  all_goals omega

theorem mcr_leituraR2_viola_piso : mcrR2 1 0 1 < 100 * 1 := by decide

theorem mcr_le_scr_iff (A lin S : Nat) : mcr100 A lin S ≤ 100 * S ↔ A ≤ S := by
  unfold mcr100; simp only [Nat.max_def, Nat.min_def]; repeat' split
  all_goals omega

theorem mcr_mono (A : Nat) {lin lin' S S' : Nat} (hl : lin ≤ lin') (hs : S ≤ S') :
    mcr100 A lin S ≤ mcr100 A lin' S' := by
  unfold mcr100; simp only [Nat.max_def, Nat.min_def]; repeat' split
  all_goals omega

/-- MCR breach (307.º) with SCR covered (306.º not triggered) is possible exactly when the absolute
floor exceeds the SCR. `F` = eligible (basic) own funds, taken equal for both tests. -/
theorem mcr_sem_scr (A lin S : Nat) :
    (∃ F, S ≤ F ∧ 100 * F < mcr100 A lin S) ↔ S < A := by
  constructor
  · rintro ⟨F, h1, h2⟩
    exact Nat.lt_of_not_le (fun hc => by
      have := (mcr_le_scr_iff A lin S).mpr hc
      omega)
  · intro h
    refine ⟨S, Nat.le_refl _, ?_⟩
    have := mcr_ge_piso A lin S; omega

/-- Recovery deadlines in months: SCR plan 2, restoration 6 (+3); MCR plan 1, restoration 3.
Source: Lei 147/2015 [anexo] art. 306 n.ºs 2–4 (vigor 2018-01-01);
Source: Lei 147/2015 [anexo] art. 307 n.º 2 (vigor 1900-01-01) -/
def prazosSCR : Nat × Nat := (2, 6 + 3)
def prazosMCR : Nat × Nat := (1, 3)

/-- Activity profile of an insurer: Vida; exclusively one of Doença / Proteção jurídica /
Assistência; other non-life ramos (or more than one of those three); ramos j) to o). -/
structure Perfil where
  vida : Bool
  nvUnico : Bool
  nvOutros : Bool
  nvJO : Bool
  deriving DecidableEq, Repr

def Perfil.valido (p : Perfil) : Prop := (p.nvUnico = true → p.nvOutros = false) ∧
  (p.nvJO = true → p.nvOutros = true)

instance (p : Perfil) : Decidable p.valido := inferInstanceAs (Decidable (_ ∧ _))

/-- Minimum share capital of a sociedade anónima de seguros (cents).
Source: Lei 147/2015 [anexo] art. 60 n.º 1 a)-d) (vigor 1900-01-01) -/
def capitalSA (p : Perfil) : Nat :=
  if p.vida && (p.nvUnico || p.nvOutros) then 1500000000
  else if p.vida then 750000000
  else if p.nvOutros then 750000000
  else if p.nvUnico then 250000000
  else 0

/-- Minimum capital of a mútua de seguros.
Source: Lei 147/2015 [anexo] art. 60 n.º 3 (vigor 1900-01-01) -/
def capitalMutua : Nat := 375000000

/-- Absolute MCR floor (cents); composites add the non-life and life amounts.
Source: Lei 147/2015 [anexo] art. 147 n.º 3 a), b), d) (vigor 2020-07-28) -/
def pisoMCR (p : Perfil) : Nat :=
  (if p.nvJO then 370000000 else if p.nvUnico || p.nvOutros then 250000000 else 0) +
  (if p.vida then 370000000 else 0)

theorem capital_SA_cobre_piso : ∀ p : Perfil, p.valido → pisoMCR p ≤ capitalSA p := by
  intro ⟨v, u, o, j⟩
  cases v <;> cases u <;> cases o <;> cases j <;> decide

theorem capital_mutua_piso_iff : ∀ p : Perfil, p.valido →
    (pisoMCR p ≤ capitalMutua ↔ ¬ (p.vida = true ∧ (p.nvUnico = true ∨ p.nvOutros = true))) := by
  intro ⟨v, u, o, j⟩
  cases v <;> cases u <;> cases o <;> cases j <;> decide

/-- Reinsurance: minimum capital (60.º n.º 2) vs MCR floor (147.º n.º 3 c)): SA one type, SA all
types, mutual; floor 3 600 000 € (captives 1 200 000 €).
Source: Lei 147/2015 [anexo] art. 60 n.º 2 (vigor 1900-01-01); art. 147 n.º 3 c) (vigor 2020-07-28) -/
def capitaisResseguro : List Nat := [750000000, 1500000000, 375000000]
def pisoResseguro : Nat := 360000000

theorem capital_resseguro_cobre_piso : ∀ c ∈ capitaisResseguro, pisoResseguro ≤ c := by decide

/-- Tier limits for the SCR (115.º n.º 2 a)-b)) and for the MCR (n.º 4), on eligible amounts.
Source: Lei 147/2015 [anexo] art. 115 n.ºs 1–4 (vigor 1900-01-01). 115.º n.º 2 a): tier 1 > ⅓ of
eligible own funds. -/
def okSCRa (t1 t2 t3 : Nat) : Prop := t1 + t2 + t3 < 3 * t1
/-- 115.º n.º 2 b): tier 3 < ⅓ of eligible own funds. -/
def okSCRb (t1 t2 t3 : Nat) : Prop := 3 * t3 < t1 + t2 + t3
def okSCR (t1 t2 t3 : Nat) : Prop := okSCRa t1 t2 t3 ∧ okSCRb t1 t2 t3
def okMCR (t1 t2 : Nat) : Prop := t1 + t2 < 2 * t1

theorem fundos_elegiveis_lt (t1 t2 t3 : Nat) :
    (okSCR t1 t2 t3 → t1 + t2 + t3 < 3 * t1 ∧ t3 < t1 + t2) ∧ (okMCR t1 t2 → t2 < t1) := by
  unfold okSCR okSCRa okSCRb okMCR; omega

/-- The two SCR tier conditions are independent (neither implies the other). -/
theorem tiers_independentes :
    (okSCRa 10 0 15 ∧ ¬ okSCRb 10 0 15) ∧ (¬ okSCRa 0 10 0 ∧ okSCRb 0 10 0) := by
  unfold okSCRa okSCRb; decide

/-- Standard-formula SCR: BSCR + operational (unit-linked part + other part) − adjustment, with the
other part ≤ 30 % of the BSCR.
Source: Lei 147/2015 [anexo] art. 119 (vigor 1900-01-01); art. 128 n.ºs 2–4 (vigor 2020-07-28) -/
def scr (bscr opUL opOutros adj : Nat) : Nat := bscr + opUL + opOutros - adj

theorem scr_cap_oper (bscr opUL opOutros adj : Nat) (h : 10 * opOutros ≤ 3 * bscr) :
    10 * scr bscr opUL opOutros adj ≤ 13 * bscr + 10 * opUL := by
  unfold scr; omega

/-- Symmetric adjustment of the equity charge (milli-percent): never more than 10 pp away from
the unadjusted charge.
Source: Lei 147/2015 [anexo] art. 125 n.º 4 (vigor 1900-01-01) -/
def cargaAcionista (base adj : Int) : Int := min (max (base + adj) (base - 10000)) (base + 10000)

theorem carga_limitada (base adj : Int) :
    base - 10000 ≤ cargaAcionista base adj ∧ cargaAcionista base adj ≤ base + 10000 := by
  unfold cargaAcionista; omega

theorem carga_identidade (base adj : Int) (h : -10000 ≤ adj ∧ adj ≤ 10000) :
    cargaAcionista base adj = base + adj := by
  unfold cargaAcionista; omega

/-- Five-yearly revision (euros): base × (1 + v), `v` in milli-percent, rounded to a multiple of
100 000 € — upward (reading U) or to the nearest (reading N); no revision below 5 %.
Source: Lei 147/2015 [anexo] art. 17 n.ºs 1–2 (vigor 1900-01-01) -/
def revisaoU (base v : Nat) : Nat :=
  if v < 5000 then base else (base * (100000 + v) + 9999999999) / 10000000000 * 100000
def revisaoN (base v : Nat) : Nat :=
  if v < 5000 then base else (base * (100000 + v) + 5000000000) / 10000000000 * 100000

theorem revisao_leituras_sobem (m v : Nat) (hm : 10 ≤ m) (hv : 5000 ≤ v) :
    100000 * m + 100000 ≤ revisaoN (100000 * m) v ∧
    revisaoN (100000 * m) v ≤ revisaoU (100000 * m) v := by
  have hmv : m * 5000 ≤ m * v := Nat.mul_le_mul_left _ hv
  have hx : 100000 * m * (100000 + v) = 10000000000 * m + 100000 * (m * v) := by
    rw [Nat.mul_add, Nat.mul_assoc 100000 m v]; omega
  have hnv : ¬ v < 5000 := by omega
  simp only [revisaoN, revisaoU, hnv, if_false, hx]
  constructor <;> omega

theorem revisao_leituras_diferem : revisaoN 1000000 41000 < revisaoU 1000000 41000 := by decide

/-- The coverage of `capital_SA_cobre_piso` is an artefact of the *base* amounts: 17.º n.º 1
revises the floors of 147.º n.º 3 (not the capitals of 60.º), and after any triggered revision
(≥ 5 %, under either rounding reading) the 2 500 000 € floor of 147.º n.º 3 a) rises above the
2 500 000 € minimum capital of 60.º n.º 1 a) (Doença / Proteção jurídica / Assistência only). -/
theorem capital_SA_revisao_falha (v : Nat) (hv : 5000 ≤ v) :
    capitalSA ⟨false, true, false, false⟩ < 100 * revisaoN 2500000 v ∧
    capitalSA ⟨false, true, false, false⟩ < 100 * revisaoU 2500000 v := by
  have h := revisao_leituras_sobem 25 v (by omega) hv
  simp only [show 100000 * 25 = 2500000 from rfl] at h
  have e : capitalSA ⟨false, true, false, false⟩ = 250000000 := by decide
  rw [e]; omega

/-- Legal reserve: at least 10 % of net profit, until it equals the share capital.
Source: Lei 147/2015 [anexo] art. 62 (vigor 1900-01-01) -/
def reservaMin (capital reserva lucro : Nat) : Nat := reserva + min (lucro / 10) (capital - reserva)

theorem reserva_limitada (c r l : Nat) (h : r ≤ c) :
    r ≤ reservaMin c r l ∧ reservaMin c r l ≤ c := by
  unfold reservaMin; omega

/-! ### Large risks (art. 5.º n.º 2) — deciding the garbled list -/

/-- Non-life ramos of art. 8.º a) … r).
Source: Lei 147/2015 [anexo] art. 8 (vigor 2018-01-01) -/
inductive Ramo | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o | p | q | r
  deriving DecidableEq, Repr

open Ramo in
/-- Reading A of 5.º n.º 2 a): "d) a f), g), k) e l)" = d, e, f, g, k, l.
Source: Lei 147/2015 [anexo] art. 5 n.º 2 a) (vigor 1900-01-01) -/
def grandesA : List Ramo := [d, e, f, g, k, l]
open Ramo in
/-- Reading B (literal list): d, a, f, g, k, l. -/
def grandesB : List Ramo := [d, a, f, g, k, l]
open Ramo in
/-- Source: Lei 147/2015 [anexo] art. 5 n.º 2 b) (vigor 1900-01-01) -/
def grandes2b : List Ramo := [n, o]
open Ramo in
/-- Source: Lei 147/2015 [anexo] art. 5 n.º 2 c) (vigor 1900-01-01) -/
def grandes2c : List Ramo := [c, h, i, j, m, p]
open Ramo in
/-- Groups "Seguro marítimo e transportes" and "Seguro aéreo" (without the modality of ramo a)).
Source: Lei 147/2015 [anexo] art. 12 c)-d) (vigor 1900-01-01) -/
def grupoMaritimoAereo : List Ramo := [d, f, g, l, e, k]

open Ramo in
theorem grandes_riscos_leituraA :
    (∀ x : Ramo, (x ∈ grandesA ∨ x ∈ grandes2b ∨ x ∈ grandes2c) ↔ x ∉ [a, b, q, r]) ∧
    (∀ x : Ramo, ¬ (x ∈ grandesA ∧ x ∈ grandes2c) ∧ ¬ (x ∈ grandesA ∧ x ∈ grandes2b) ∧
      ¬ (x ∈ grandes2b ∧ x ∈ grandes2c)) ∧
    (∀ x ∈ grupoMaritimoAereo, x ∈ grandesA) := by
  refine ⟨?_, ?_, by decide⟩ <;> intro x <;> cases x <;> decide

open Ramo in
theorem grandes_riscos_leituraB_incoerente :
    e ∈ grupoMaritimoAereo ∧ e ∉ grandesB ∧ e ∉ grandes2b ∧ e ∉ grandes2c ∧
    k ∈ grandesB ∧ a ∈ grandesB := by decide

/-- 5.º n.º 2 c): two of the three values must be exceeded (balance sheet 6 200 000 €, turnover
12 800 000 €, 250 employees). Source: Lei 147/2015 [anexo] art. 5 n.º 2 c) (vigor 1900-01-01) -/
def excedeDois (balanco vn empregados : Nat) : Prop :=
  (if 620000000 < balanco then 1 else 0) + (if 1280000000 < vn then 1 else 0) +
  (if 250 < empregados then 1 else 0) ≥ 2

theorem excedeDois_mono {b b' v v' e e' : Nat} (hb : b ≤ b') (hv : v ≤ v') (he : e ≤ e') :
    excedeDois b v e → excedeDois b' v' e' := by
  unfold excedeDois; split <;> split <;> split <;> split <;> split <;> split <;> omega

/-! ### Authorization deadlines (RJASR 56.º–57.º = RJFP 71.º–72.º), months -/

/-- Decision deadline: six months after the request or after the complementary information, never
later than 12 months after the initial request.
Source: Lei 147/2015 [anexo] art. 56 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 71 n.º 1 -/
def prazoDecisao (pedido info : Nat) : Nat := min (max pedido info + 6) (pedido + 12)

theorem decisao56_limites (p i : Nat) (h : p ≤ i) :
    p + 6 ≤ prazoDecisao p i ∧ prazoDecisao p i ≤ p + 12 ∧
    (prazoDecisao p i < i + 6 ↔ p + 6 < i) := by
  unfold prazoDecisao; omega

/-- Caducity: formal constitution within 6 months, start of activity within 12 months; RJASR from
the authorization, RJFP from its publication.
Source: Lei 147/2015 [anexo] art. 57 n.º 1 (vigor 1900-01-01); Lei 27/2020 [anexo] art. 72 n.º 1 -/
def caducidadeRJ (autorizacao : Nat) : Nat × Nat := (autorizacao + 6, autorizacao + 12)
def caducidadeFP (publicacao : Nat) : Nat × Nat := (publicacao + 6, publicacao + 12)

theorem caducidade_fp_posterior (aut pub : Nat) (h : aut ≤ pub) :
    (caducidadeRJ aut).1 ≤ (caducidadeFP pub).1 ∧ (caducidadeRJ aut).2 ≤ (caducidadeFP pub).2 := by
  simp [caducidadeRJ, caducidadeFP]; omega

/-! ## 5. Pension-fund managers: solvency margin and guarantee fund (RJFP 97.º–99.º, 65.º) -/

/-- 75 000 000 € in cents. -/
def L98 : Nat := 7500000000

/-- Floor of 98.º n.º 2, in thousandths of a cent: 1 % up to 75 M€, 1 ‰ on the excess.
Source: Lei 27/2020 [anexo] art. 98 n.º 2 (vigor 1900-01-01) -/
def piso98 (F : Nat) : Nat := 10 * min F L98 + (F - L98)

/-- The three cases of 98.º n.º 1. -/
inductive Caso98 | risco | semRiscoFixo | semRiscoVariavel
  deriving DecidableEq, Repr

/-- Base requirement of 98.º n.º 1 (thousandths of a cent): 4 % of funds; 1 % of funds; 25 % of
net administrative expenses `E`.
Source: Lei 27/2020 [anexo] art. 98 n.º 1 a), b) i)-ii) (vigor 1900-01-01) -/
def base98 : Caso98 → Nat → Nat → Nat
  | .risco, F, _ => 40 * F
  | .semRiscoFixo, F, _ => 10 * F
  | .semRiscoVariavel, _, E => 250 * E

/-- Required margin (thousandths of a cent), `r` = the n.º 3 recalculation (parameter).
Source: Lei 27/2020 [anexo] art. 98 n.ºs 1–3 (vigor 1900-01-01) -/
def margem98 (c : Caso98) (F E r : Nat) : Nat := max (max (base98 c F E) (piso98 F)) r

theorem piso98_le_1pct (F : Nat) : piso98 F ≤ 10 * F := by
  unfold piso98 L98; rw [Nat.min_def]; split <;> omega

theorem piso98_mono {F F' : Nat} (h : F ≤ F') : piso98 F ≤ piso98 F' := by
  unfold piso98 L98; rw [Nat.min_def, Nat.min_def]; split <;> split <;> omega

/-- No cliff at 75 M€: one more cent of funds raises the floor by 10 or 1 thousandths. -/
theorem piso98_continuo (F : Nat) : piso98 F + 1 ≤ piso98 (F + 1) ∧ piso98 (F + 1) ≤ piso98 F + 10 := by
  unfold piso98 L98; rw [Nat.min_def, Nat.min_def]; split <;> split <;> omega

theorem piso98_redundante_a (F E : Nat) : max (base98 .risco F E) (piso98 F) = 40 * F := by
  have := piso98_le_1pct F; simp only [base98]; rw [Nat.max_def]; split <;> omega

theorem piso98_redundante_bi (F E : Nat) : max (base98 .semRiscoFixo F E) (piso98 F) = 10 * F := by
  have := piso98_le_1pct F; simp only [base98]; rw [Nat.max_def]; split <;> omega

theorem piso98_vincula_iff (c : Caso98) (F E : Nat) :
    base98 c F E < piso98 F → c = .semRiscoVariavel := by
  have := piso98_le_1pct F
  cases c <;> simp [base98] <;> omega

/-- The floor does bind in case b) ii) (e.g. no administrative expenses). -/
theorem piso98_vincula_possivel : base98 .semRiscoVariavel 1 0 < piso98 1 := by decide

/-- Minimum guarantee fund: 800 000 €. Source: Lei 27/2020 [anexo] art. 99 n.º 1 (vigor 1900-01-01) -/
def G99 : Nat := 80000000

/-- Three times the guarantee fund (cents) for a margin `m` (cents): ⅓ of the margin, not below
800 000 €. Source: Lei 27/2020 [anexo] art. 99 n.º 1 (vigor 1900-01-01) -/
def garantia3 (m : Nat) : Nat := max m (3 * G99)

/-- The "part" exceeds the "whole" exactly when the margin is below 800 000 €. -/
theorem fundo_garantia_excede_margem (m : Nat) : 3 * m < garantia3 m ↔ m < G99 := by
  unfold garantia3 G99; rw [Nat.max_def]; split <;> omega

/-- Fixed-fee managers not bearing the investment risk (b) i)): required margin below 800 000 € iff
funds below 80 000 000 €. -/
theorem garantia_bi_iff (F E : Nat) :
    margem98 .semRiscoFixo F E 0 < 1000 * G99 ↔ F < 8000000000 := by
  unfold margem98
  rw [piso98_redundante_bi]
  unfold G99; rw [Nat.max_def]; split <;> omega

/-- Managers on the bare floor: required margin below 800 000 € iff funds below 125 000 000 €. -/
theorem garantia_piso_iff (F : Nat) : piso98 F < 1000 * G99 ↔ F < 12500000000 := by
  unfold piso98 L98 G99; rw [Nat.min_def]; split <;> omega

/-- The "um terço" rule exceeds the 800 000 € minimum on the bare floor iff funds > 1 725 M€. -/
theorem garantia_terco_vincula (F : Nat) : 3000 * G99 < piso98 F ↔ 172500000000 < F := by
  unfold piso98 L98 G99; rw [Nat.min_def]; split <;> omega

/-- Minimum share capital of a pension-fund management company (cents).
Source: Lei 27/2020 [anexo] art. 65 b) (vigor 1900-01-01) -/
def capital65 : Nat := 100000000

theorem capital65_cobre_garantia : G99 ≤ capital65 := by decide

/-! ### Hybrid instruments (97.º n.º 2 d)-e)): the circular 50 % cap -/

/-- Inclusive reading: `x` of hybrids (offered `H`) admitted when 2x ≤ min(available margin
including `x`, required margin `R`); `C` = core elements.
Source: Lei 27/2020 [anexo] art. 97 n.º 2 d)-e) (vigor 1900-01-01) -/
def admIncl (C H R x : Nat) : Prop := x ≤ H ∧ 2 * x ≤ min (C + x) R

/-- Exclusive reading: the 50 % is taken on the available margin without the hybrids. -/
def admExcl (C H R x : Nat) : Prop := x ≤ H ∧ 2 * x ≤ min C R

theorem hibridos_inclusiva_iff (C H R x : Nat) :
    admIncl C H R x ↔ x ≤ H ∧ x ≤ C ∧ 2 * x ≤ R := by
  unfold admIncl; rw [Nat.min_def]; split <;> omega

theorem hibridos_inclusiva_max (C H R : Nat) :
    admIncl C H R (min H (min C (R / 2))) ∧
    ∀ x, admIncl C H R x → x ≤ min H (min C (R / 2)) := by
  constructor
  · rw [hibridos_inclusiva_iff]; simp only [Nat.min_def]; repeat' split
    all_goals omega
  · intro x hx; rw [hibridos_inclusiva_iff] at hx; simp only [Nat.min_def]; repeat' split
    all_goals omega

theorem hibridos_exclusiva_mais_estrita (C H R x : Nat) :
    (admExcl C H R x → admIncl C H R x) ∧ (admIncl 10 10 100 10 ∧ ¬ admExcl 10 10 100 10) := by
  refine ⟨?_, by unfold admIncl; decide, by unfold admExcl; decide⟩
  unfold admExcl admIncl; simp only [Nat.min_def]; intro h; repeat' split
  all_goals (try split at h) <;> omega

/-- Share of the final available margin `C + x`: ≤ ½ under the inclusive reading, ≤ ⅓ under the
exclusive one. -/
theorem hibridos_partes (C H R x : Nat) :
    (admIncl C H R x → 2 * x ≤ C + x) ∧ (admExcl C H R x → 3 * x ≤ C + x) := by
  unfold admIncl admExcl; simp only [Nat.min_def]
  constructor <;> intro h <;> (try split at h) <;> omega

/-! ## 6. Portability, refunds, funding conditions (RJFP) -/

/-- Timeline of a transfer: day (from the written request) of the acceptance declaration, of the
execution, and of the information to the participant. -/
structure Cronograma where
  aceite : Nat
  execucao : Nat
  informacao : Nat
  deriving Repr

/-- Compliance with art. 33.º: acceptance within 15 days (45 for defined benefit); execution within
15 days (30) of the acceptance; information within 10 days of the execution.
Source: Lei 27/2020 [anexo] art. 33 n.ºs 1, 3, 4 (vigor 1900-01-01) -/
def cumpre33 (bd : Bool) (c : Cronograma) : Prop :=
  c.aceite ≤ (if bd then 45 else 15) ∧ c.aceite ≤ c.execucao ∧
  c.execucao ≤ c.aceite + (if bd then 30 else 15) ∧ c.execucao ≤ c.informacao ∧
  c.informacao ≤ c.execucao + 10

theorem portabilidade_dc_40 (c : Cronograma) (h : cumpre33 false c) : c.informacao ≤ 40 := by
  simp [cumpre33] at h; omega

theorem portabilidade_bd_85 (c : Cronograma) (h : cumpre33 true c) : c.informacao ≤ 85 := by
  simp [cumpre33] at h; omega

theorem portabilidade_justo :
    cumpre33 false ⟨15, 30, 40⟩ ∧ cumpre33 true ⟨45, 75, 85⟩ := by
  simp [cumpre33]

/-- Defined benefit: the receiving manager must ask the transferring one before accepting; the
latter answers within 10 days. The answer is guaranteed to arrive within the 45-day acceptance
window iff the request is made by day 35.
Source: Lei 27/2020 [anexo] art. 33 n.ºs 1–2 (vigor 1900-01-01) -/
theorem pedido_bd_viavel_iff (q : Nat) :
    (∀ resp, q ≤ resp → resp ≤ q + 10 → resp ≤ 45) ↔ q ≤ 35 := by
  constructor
  · intro h; have := h (q + 10) (by omega) (Nat.le_refl _); omega
  · intro h resp _ h2; omega

/-- Transfer fee: none without a guarantee; ≤ 0,5 % with one.
Source: Lei 27/2020 [anexo] art. 33 n.ºs 5–6 (vigor 1900-01-01); art. 34 n.º 2 -/
def comissaoOk (garantia : Bool) (valor comissao : Nat) : Prop :=
  if garantia then 1000 * comissao ≤ 5 * valor else comissao = 0

theorem comissao33_liquido (g : Bool) (v c : Nat) (h : comissaoOk g v c) :
    995 * v ≤ 1000 * (v - c) := by
  cases g <;> simp [comissaoOk] at h <;> omega

/-- Payment deadlines after the beneficiary's option: pension 45 days, capital 15 days.
Source: Lei 27/2020 [anexo] art. 19 n.º 2 (vigor 1900-01-01) -/
def prazoPagamento (capital : Bool) : Nat := if capital then 15 else 45

/-- Refund on resolução: the value of the units, but never less than the contributions paid.
Source: Lei 27/2020 [anexo] art. 36 n.º 2 (vigor 1900-01-01) -/
def reembolso36 (up contrib : Nat) : Nat := max up contrib

/-- Refund on renúncia: unit value; if the manager bears the investment risk, the contributions
less proven divestment costs and issue fee.
Source: Lei 27/2020 [anexo] art. 37 n.ºs 2–4 (vigor 1900-01-01) -/
def reembolso37 (risco : Bool) (up contrib custos : Nat) : Nat :=
  if risco then contrib - custos else up

theorem resolucao_ge_renuncia (risco : Bool) (up contrib custos : Nat) :
    reembolso37 risco up contrib custos ≤ reembolso36 up contrib := by
  unfold reembolso37 reembolso36; rw [Nat.max_def]; cases risco <;> simp <;> split <;> omega

/-- Funding conditions (present values, cents): paying new pensions (n.º 1, unless a financing plan
is being complied with) and transferring vested rights (n.º 2).
Source: Lei 27/2020 [anexo] art. 61 n.ºs 1–2 (vigor 1900-01-01) -/
def podePagarNovas (patr pag novas : Nat) (plano : Bool) : Prop := pag + novas ≤ patr ∨ plano = true
def podeTransferir (patr pag novas adq : Nat) : Prop := pag + novas + adq ≤ patr

theorem transferencia61_implica_pensao (patr pag novas adq : Nat) (p : Bool)
    (h : podeTransferir patr pag novas adq) : podePagarNovas patr pag novas p := by
  unfold podeTransferir at h; exact Or.inl (by omega)

/-- With a financing plan, new pensions may be paid while transfers of vested rights are barred. -/
theorem plano61_assimetria : podePagarNovas 0 1 1 true ∧ ¬ podeTransferir 0 1 1 1 := by
  simp [podePagarNovas, podeTransferir]

/-- Vesting: minimum age ≤ 21 and initial vesting period ≤ 3 years, the waiting period `W` being
counted in it (inclusive reading) or not (exclusive reading).
Source: Lei 27/2020 [anexo] art. 20 n.ºs 3–5 (vigor 1900-01-01) -/
def aquisicaoIncl (idade W V : Nat) : Prop := idade ≤ 21 ∧ W + V ≤ 3
def aquisicaoExcl (idade _W V : Nat) : Prop := idade ≤ 21 ∧ V ≤ 3

theorem aquisicao_leitura_inclusiva (i W V : Nat) (h : aquisicaoIncl i W V) : W + V ≤ 3 := h.2

theorem aquisicao_leitura_exclusiva_ilimitada (M : Nat) :
    ∃ W V, aquisicaoExcl 21 W V ∧ M < W + V ∧ ¬ aquisicaoIncl 21 W V :=
  ⟨M + 4, 0, ⟨Nat.le_refl _, by omega⟩, by omega, fun h => by have := h.2; omega⟩

/-- Remission and capital thresholds (cents, `rmmg` = retribuição mínima mensal garantida):
partial remission ≤ ⅓ of the present value; total remission when the monthly pension would not
exceed RMMG/10; capital payment on leaving when the value is < 2 × RMMG.
Source: Lei 27/2020 [anexo] art. 18 n.ºs 2, 4 (vigor 1900-01-01); art. 32 n.º 1 c) -/
def remicaoParcialOk (vp remido : Nat) : Prop := 3 * remido ≤ vp
def remicaoTotalOk (rmmg pensao : Nat) : Prop := 10 * pensao ≤ rmmg
def capital32Ok (rmmg valor : Nat) : Prop := valor < 2 * rmmg

theorem limiares_rmmg_mono {r r' : Nat} (h : r ≤ r') (p v : Nat) :
    (remicaoTotalOk r p → remicaoTotalOk r' p) ∧ (capital32Ok r v → capital32Ok r' v) := by
  unfold remicaoTotalOk capital32Ok; omega

/-- Underfunding: regularization within one year, then a financing plan; extinction if the
associate does not accept it within 90 days.
Source: Lei 27/2020 [anexo] art. 60 n.ºs 3, 5 (vigor 1900-01-01) -/
def extincaoMaisCedo (verificacao comunicacaoPlano : Nat) : Nat :=
  max (verificacao + 365) comunicacaoPlano + 90

theorem extincao_nao_antes (v c : Nat) : v + 455 ≤ extincaoMaisCedo v c := by
  unfold extincaoMaisCedo; rw [Nat.max_def]; split <;> omega

end Law.Financeiro.SegurosFundos
