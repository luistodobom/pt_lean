import Law.Common

/-!
# Contribution rates of the *regime geral* (Código Contributivo, Lei 110/2009, anexo)

## (1) What is formalized

* Every rate article of Part II, Title I (employees and assimilated categories) currently in force,
  as a `Row` (global rate, employer part, worker part, material scope = set of *eventualidades*):
  arts. 53, 69 n.º 1–2, 73, 79, 83, 83.º-D, 88 n.º 2, 91 n.º 1–4, 91.º-C n.º 1–2, 96, 99, 107, 109,
  112, 121 n.º 1–2, 127 n.º 1–2, plus the revoked art. 115 (historical), and the four scope-indexed
  rates of the voluntary scheme, art. 184 n.º 1–4.
* The material scopes are transcribed from the *âmbito material* articles (28, 65, 72, 75, 81,
  83.º-B, 86, 90, 106, 118, 125).
* Art. 50/54 ("a taxa ... integra o custo correspondente a cada uma das eventualidades"; specific
  rates "fixadas por referência ao custo de protecção social de cada uma das eventualidades") read as
  an **additive cost model**: a vector `c : Ev → Rate`, the rate of a scope being `Σ_{e ∈ scope} c e`.
  Art. 56 n.º 3 adds rounding of favourable rates to one decimal; its *direction* is unspecified, so
  three readings (half-up, truncation, ceiling) are formalized.
* Art. 56 n.º 1 ("redução ... na parte imputável à entidade empregadora, ao trabalhador ou a
  ambos") formalized under three readings of *what* is reduced and *relative to what*.

## (2) FINDINGS

* `global_eq_employer_add_worker`: for **every** row (in force and revoked) employer + worker =
  global. No regime fails to add up. `rows_le_general`: every rate is ≤ the art. 53 rate.
* `no_exact_cost_model`: there is **no** additive cost vector (in any integer unit) reproducing the
  reduced-scope rates of Secção I exactly: art. 79 (sportspeople, 33,3 %) implies the cost of
  *doença* is 1,45 pp, while arts. 69/91 (29,6 % vs 28,2 %) imply 1,40 pp.
* `cost_model_half_up`, `cost_model_trunc`, `cost_model_ceil`: once art. 56 n.º 3 rounding is taken
  into account, a cost vector exists under *each* of the three rounding readings, and the same
  vector also explains the voluntary-scheme rates of art. 184 (`…_with_ssv`). So the rates are
  coherent *only because of* rounding, and the data cannot decide the rounding direction
  (`rounding_direction_undetermined`).
* `rate_not_function_of_scope`: arts. 83/83.º-D (very-short contracts, school-holiday youths: 26,1 %)
  and art. 88 n.º 2 (suspended pre-retirement: 26,9 %) have the *same* scope {invalidez, velhice,
  morte} but different rates, so no function of the scope (rounded or not) gives the rates —
  art. 54 alone does not explain 26,1 %.
* `split_not_function_of_scope`: same scope and same global rate but different employer/worker
  split: art. 69 n.º 1 (20,3 + 9,3) vs art. 91 n.º 3 (20,4 + 9,2); art. 107 (17,3 + 8) vs
  art. 91 n.º 4 (17,5 + 7,8).
* Art. 56 n.º 1 readings: `componentwise_art53_violators` — reading "each part ≤ the art. 53 part"
  is violated exactly by arts. 83 and 83.º-D (employer pays 26,1 % > 23,75 %);
  `domestic_worker_part_increases` — reading "each part ≤ the same-scope cost rate" is violated by
  art. 121 n.º 1 (worker 9,4 % > 9,3 % of art. 69/73, same scope, *lower* global rate);
  `global_reading_holds` — only the reading "the *global* rate is reduced" holds for every row.
* `nonprofit_deduction_consistent`: the non-profit deduction of art. 110 n.º 2 implied by the
  numbers is 1,45 pp for full scope (arts. 112, 121 n.º 2) and 1,30 pp for the scope without
  unemployment (arts. 121 n.º 1 and 127 n.º 2, two independent regimes that agree).
* `ssv_additive`: art. 184 n.º 3 = n.º 1 + n.º 4 (occupational disease costs 0,5 pp in both).

## (3) Left out

* The art. 51 n.º 1 per-eventualidade table: the DB renders it as "(ver documento original)", so
  it is **not** transcribed; our cost vectors are witnesses found by search, not the statute.
* Art. 55 (±1 / +3 pp by contract type) is revoked (vigor 2019-10-01, revoked) and left out;
  art. 55.º-A (rotatividade) and art. 60 complementary rates are not rate tables.
* Art. 184 n.º 5 (cuidador informal principal, 21,4 %) is not scope-indexed and is left out.
* `deduction` in §4 is *fitted* to the numbers (34,75 − 33,3; 29,6 − 28,3), not read from art. 110:
  the only non-definitional content of `nonprofit_deduction_consistent` is that arts. 121 n.º 1 and
  127 n.º 2 share 28,3 % and arts. 112 / 121 n.º 2 share 33,3 %.
* Art. 131 (rate = the one of the employment contract) and art. 88 n.º 1 (rate kept) are
  references, not numbers.  The bases of incidence (arts. 44–48) are out of scope here.
-/

namespace Law.SegSocial.Rates

/-- The *eventualidades* of art. 19 n.º 1 / art. 28 (parentalidade = maternidade, paternidade e
adopção, art. 19 n.º 3). -/
inductive Ev | doenca | parentalidade | desemprego | doencasProf | invalidez | velhice | morte
  deriving DecidableEq, Repr

/-- A material scope: which eventualidades are protected. -/
structure Scope where
  d : Bool   -- doença
  p : Bool   -- parentalidade
  u : Bool   -- desemprego
  dp : Bool  -- doenças profissionais
  i : Bool   -- invalidez
  v : Bool   -- velhice
  m : Bool   -- morte
  deriving DecidableEq, Repr

/-- Additive cost of a scope under a cost vector `c` (art. 50 / art. 54 reading). -/
def Scope.cost (s : Scope) (c : Ev → Int) : Int :=
  (if s.d then c .doenca else 0) + (if s.p then c .parentalidade else 0) +
  (if s.u then c .desemprego else 0) + (if s.dp then c .doencasProf else 0) +
  (if s.i then c .invalidez else 0) + (if s.v then c .velhice else 0) +
  (if s.m then c .morte else 0)

/-- Source: Lei 110/2009 [anexo] art. 28 (vigor 1900-01-01): "doença, parentalidade, desemprego,
doenças profissionais, invalidez, velhice e morte". -/
def full : Scope := ⟨true, true, true, true, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 65 n.º 1 (vigor 2013-01-01); art. 72 (vigor 1900-01-01);
art. 118 n.º 1; art. 125 n.º 2: "doença, parentalidade, doenças profissionais, invalidez, velhice e
morte" (= full minus desemprego). Also art. 90 n.º 1 + n.º 3 (pensionistas de invalidez em funções
públicas). -/
def noU : Scope := ⟨true, true, false, true, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 75 (vigor 1900-01-01): "parentalidade, desemprego, doenças
profissionais, invalidez, velhice e morte". -/
def sport : Scope := ⟨false, true, true, true, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 81, art. 83.º-B (vigor 2018-01-01): "invalidez, velhice e
morte"; art. 86 n.º 2 (suspension: no doença, doenças profissionais, parentalidade, desemprego);
art. 184 n.º 1. -/
def ivm : Scope := ⟨false, false, false, false, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 90 n.º 1 (vigor 2018-01-01): "parentalidade, doenças
profissionais, invalidez, velhice e morte". -/
def pensInv : Scope := ⟨false, true, false, true, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 90 n.º 2 (vigor 2018-01-01): "parentalidade, doenças
profissionais, velhice e morte". -/
def pensVel : Scope := ⟨false, true, false, true, false, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 106 (vigor 1900-01-01): "doença, parentalidade, doenças
profissionais, velhice e morte"; = art. 90 n.º 2 + n.º 3. -/
def noUI : Scope := ⟨true, true, false, true, false, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 125 n.º 1 (vigor 1900-01-01): "invalidez e velhice". -/
def iv : Scope := ⟨false, false, false, false, true, true, false⟩
/-- Source: Lei 110/2009 [anexo] art. 184 n.º 3 (vigor 2019-09-07): "doença profissional,
invalidez, velhice e morte". -/
def dpivm : Scope := ⟨false, false, false, true, true, true, true⟩
/-- Source: Lei 110/2009 [anexo] art. 184 n.º 4 (vigor 2019-09-07): "doenças profissionais". -/
def dpOnly : Scope := ⟨false, false, false, true, false, false, false⟩

/-- A rate row: global = employer + worker is what we *check*, not assume. -/
structure Row where
  art : String
  scope : Scope
  global : Int
  employer : Int
  worker : Int
  deriving Repr

/-- "A taxa contributiva global do regime geral ... é de 34,75 %, cabendo 23,75 % à entidade
empregadora e 11 % ao trabalhador".
Source: Lei 110/2009 [anexo] art. 53 (vigor 1900-01-01) -/
def r53 : Row := ⟨"53", full, 34750, 23750, 11000⟩
/-- "membros dos órgãos estatutários é de 29,6 %, sendo ... 20,3 % e de 9,3 %".
Source: Lei 110/2009 [anexo] art. 69 n.º 1 (vigor 2019-10-01) -/
def r69_1 : Row := ⟨"69.1", noU, 29600, 20300, 9300⟩
/-- "funções de gerência ou de administração é de 34,75 %, sendo ... 23,75 % e de 11 %"
(scope: art. 65 n.º 2 adds desemprego).
Source: Lei 110/2009 [anexo] art. 69 n.º 2 (vigor 2019-10-01) -/
def r69_2 : Row := ⟨"69.2", full, 34750, 23750, 11000⟩
/-- "trabalhadores no domicílio é de 29,6 %, sendo ... 20,3 % e de 9,3 %".
Source: Lei 110/2009 [anexo] art. 73 n.º 1 (vigor 2019-10-01) -/
def r73 : Row := ⟨"73.1", noU, 29600, 20300, 9300⟩
/-- "praticantes desportivos profissionais é de 33,3 %, sendo ... 22,3 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 79 n.º 1 (vigor 2019-10-01) -/
def r79 : Row := ⟨"79.1", sport, 33300, 22300, 11000⟩
/-- "trabalho de muito curta duração é de 26,1 % da responsabilidade das entidades empregadoras".
Source: Lei 110/2009 [anexo] art. 83 n.º 1 (vigor 2019-10-01) -/
def r83 : Row := ⟨"83.1", ivm, 26100, 26100, 0⟩
/-- "jovens em férias escolares é de 26,1 % da responsabilidade das entidades empregadoras".
Source: Lei 110/2009 [anexo] art. 83.º-D n.º 1 (vigor 2019-10-01) -/
def r83D : Row := ⟨"83-D.1", ivm, 26100, 26100, 0⟩
/-- "pré-reforma com o âmbito de protecção previsto no n.º 2 do artigo 86.º é de 26,9 %, sendo ...
18,3 % e de 8,6 %".
Source: Lei 110/2009 [anexo] art. 88 n.º 2 (vigor 2019-10-01) -/
def r88_2 : Row := ⟨"88.2", ivm, 26900, 18300, 8600⟩
/-- "pensionistas de invalidez é de 28,2 %, sendo ... 19,3 % e de 8,9 %".
Source: Lei 110/2009 [anexo] art. 91 n.º 1 (vigor 2019-10-01) -/
def r91_1 : Row := ⟨"91.1", pensInv, 28200, 19300, 8900⟩
/-- "pensionistas de velhice é de 23,9 %, sendo ... 16,4 % e de 7,5 %".
Source: Lei 110/2009 [anexo] art. 91 n.º 2 (vigor 2019-10-01) -/
def r91_2 : Row := ⟨"91.2", pensVel, 23900, 16400, 7500⟩
/-- "pensionistas de invalidez em exercício de funções públicas é de 29,6 %, sendo ... 20,4 % e
9,2 %". Source: Lei 110/2009 [anexo] art. 91 n.º 3 (vigor 2019-10-01) -/
def r91_3 : Row := ⟨"91.3", noU, 29600, 20400, 9200⟩
/-- "pensionistas de velhice em exercício de funções públicas é de 25,3 %, sendo ... 17,5 % e
7,8 %". Source: Lei 110/2009 [anexo] art. 91 n.º 4 (vigor 2019-10-01) -/
def r91_4 : Row := ⟨"91.4", noUI, 25300, 17500, 7800⟩
/-- "trabalhadores que exercem funções públicas é de 34,75 %, sendo ... 23,75 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 91.º-C n.º 1 (vigor 2019-10-01) -/
def r91C_1 : Row := ⟨"91-C.1", full, 34750, 23750, 11000⟩
/-- "abrangidos pelos n.os 2 e 3 do artigo anterior é de 29,6 %, sendo ... 18,6 % e de 11 %"
(scope is full, but unemployment benefits are paid by the employer, art. 91.º-B n.º 2; we record
the *funded* scope `noU`). Source: Lei 110/2009 [anexo] art. 91.º-C n.º 2 (vigor 2019-10-01) -/
def r91C_2 : Row := ⟨"91-C.2", noU, 29600, 18600, 11000⟩
/-- "actividades agrícolas é de 33,3 %, sendo ... 22,3 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 96 (vigor 1900-01-01) -/
def r96 : Row := ⟨"96", full, 33300, 22300, 11000⟩
/-- "corresponde a 29 %, sendo ... 21 % e de 8 %" (pesca local e costeira; scope not restricted).
Source: Lei 110/2009 [anexo] art. 99 n.º 1 (vigor 2014-01-01) -/
def r99 : Row := ⟨"99.1", full, 29000, 21000, 8000⟩
/-- "trabalhadores referidos no artigo 105.º é de 25,3 %, sendo ... 17,3 % e de 8 %".
Source: Lei 110/2009 [anexo] art. 107 n.º 1 (vigor 2019-10-01) -/
def r107 : Row := ⟨"107.1", noUI, 25300, 17300, 8000⟩
/-- "trabalhadores com deficiência é de 22,9 %, sendo ... 11,9 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 109 n.º 1 (vigor 2019-10-01) -/
def r109 : Row := ⟨"109.1", full, 22900, 11900, 11000⟩
/-- "entidades sem fins lucrativos é, quando referente a todas as eventualidades, de 33,3 %,
sendo ... 22,3 % e de 11 %". Source: Lei 110/2009 [anexo] art. 112 (vigor 1900-01-01) -/
def r112 : Row := ⟨"112", full, 33300, 22300, 11000⟩
/-- "serviço doméstico, quando o âmbito material da protecção não integre a eventualidade de
desemprego, é de 28,3 %, sendo ... 18,9 % e de 9,4 %".
Source: Lei 110/2009 [anexo] art. 121 n.º 1 (vigor 2019-10-01) -/
def r121_1 : Row := ⟨"121.1", noU, 28300, 18900, 9400⟩
/-- "Quando o âmbito material de protecção integrar a eventualidade de desemprego, a taxa
contributiva é de 33,3 %, sendo ... 22,3 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 121 n.º 2 (vigor 2019-10-01) -/
def r121_2 : Row := ⟨"121.2", full, 33300, 22300, 11000⟩
/-- "âmbito material de protecção previsto no n.º 1 do artigo 125.º é de 23,8 %, sendo ... 16,2 %
e de 7,6 %". Source: Lei 110/2009 [anexo] art. 127 n.º 1 (vigor 2019-10-01) -/
def r127_1 : Row := ⟨"127.1", iv, 23800, 16200, 7600⟩
/-- "previsto no n.º 2 do artigo 125.º é de 28,3 %, sendo ... 19,7 % e de 8,6 %".
Source: Lei 110/2009 [anexo] art. 127 n.º 2 (vigor 2019-10-01) -/
def r127_2 : Row := ⟨"127.2", noU, 28300, 19700, 8600⟩
/-- Revoked: "funções públicas é de 33,3 %, sendo ... 22,3 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 115 n.º 1 (vigor 2013-01-01, revoked) -/
def r115_1 : Row := ⟨"115.1(rev)", full, 33300, 22300, 11000⟩
/-- Revoked: "n.os 2 e 3 do artigo anterior é de 28,2 %, sendo ... 17,2 % e de 11 %".
Source: Lei 110/2009 [anexo] art. 115 n.º 2 (vigor 2013-01-01, revoked) -/
def r115_2 : Row := ⟨"115.2(rev)", noU, 28200, 17200, 11000⟩

/-- Every employee-side rate row of the Code (in force + revoked art. 115). -/
def allRows : List Row :=
  [r53, r69_1, r69_2, r73, r79, r83, r83D, r88_2, r91_1, r91_2, r91_3, r91_4, r91C_1, r91C_2,
   r96, r99, r107, r109, r112, r121_1, r121_2, r127_1, r127_2, r115_1, r115_2]

/-- Rows in force (vigor ≤ snapshot, not revoked). -/
def inForce : List Row := allRows.filter (fun r => !(r.art == "115.1(rev)" || r.art == "115.2(rev)"))

/-! ## 1. Does every regime add up? -/

/-- **Finding**: every rate stated in the Code satisfies global = employer + worker. -/
theorem global_eq_employer_add_worker : ∀ r ∈ allRows, r.employer + r.worker = r.global := by
  decide

/-- Every special rate is at most the general rate of art. 53 (art. 56 n.º 1: "mais favoráveis"). -/
theorem rows_le_general : ∀ r ∈ allRows, r.global ≤ r53.global := by decide

/-- Worker parts never exceed 11 % and are never negative. -/
theorem worker_part_bounds : ∀ r ∈ allRows, 0 ≤ r.worker ∧ r.worker ≤ 11000 := by decide

/-- Generic consequence: for any row, the worker share alone determines the employer share. -/
theorem employer_determined (r : Row) (h : r ∈ allRows) : r.employer = r.global - r.worker := by
  have := global_eq_employer_add_worker r h; omega

/-! ## 2. The art. 50/54 cost model -/

/-- Rows of Secção I (*âmbito material de protecção reduzido*, art. 56 n.º 1 a)), the rates that
art. 54 ties to the cost of the protected eventualidades, excluding arts. 83/83.º-D (see
`rate_not_function_of_scope`). Art. 91.º-C n.º 2 and art. 107 have the same character. -/
def scopeRows : List Row := [r69_1, r73, r79, r88_2, r91_1, r91_2, r91_3, r91_4, r91C_2, r107]

/-- Rates of the voluntary scheme indexed only by scope.
Source: Lei 110/2009 [anexo] art. 184 n.º 1–4 (vigor 2019-09-07):
"invalidez, velhice e morte é de 26,9 %"; "doença, doenças profissionais e parentalidade,
invalidez, velhice e morte é de 29,6 %"; "doença profissional, invalidez, velhice e morte é de
27,4 %"; "doenças profissionais é de 0,5 %". -/
def ssvRows : List (Scope × Int) :=
  [(ivm, 26900), (noU, 29600), (dpivm, 27400),
   (dpOnly, 500)]

/-- A *reading* of art. 56 n.º 3: relation between exact cost sum `s` and stated rate `r`. -/
abbrev Reading := Int → Int → Bool
/-- No rounding: the rate *is* the cost. -/
def exact : Reading := fun s r => decide (s = r)
/-- Round half-up to one decimal (0,1 pp = 100 milli-percent). -/
def halfUp : Reading := fun s r => decide (r - 50 ≤ s ∧ s < r + 50)
/-- Truncate to one decimal. -/
def trunc : Reading := fun s r => decide (r ≤ s ∧ s < r + 100)
/-- Round up to one decimal. -/
def ceil : Reading := fun s r => decide (r - 100 < s ∧ s ≤ r)

/-- A cost vector *fits* the Code under a reading: it reproduces art. 53 exactly (the general rate
carries hundredths, so it is not rounded) and every `scopeRows` rate up to the reading. -/
def Fits (rd : Reading) (c : Ev → Int) : Prop :=
  full.cost c = 34750 ∧ ∀ r ∈ scopeRows, rd (r.scope.cost c) r.global = true

/-- Same, also requiring the art. 184 voluntary-scheme rates. -/
def FitsSSV (rd : Reading) (c : Ev → Int) : Prop :=
  Fits rd c ∧ ∀ p ∈ ssvRows, rd (p.1.cost c) p.2 = true

instance (rd : Reading) (c : Ev → Int) : Decidable (Fits rd c) := by
  unfold Fits; infer_instance
instance (rd : Reading) (c : Ev → Int) : Decidable (FitsSSV rd c) := by
  unfold FitsSSV; infer_instance

/-- **Finding**: no additive cost vector reproduces the Secção I rates exactly. -/
theorem no_exact_cost_model (c : Ev → Int) : ¬ Fits exact c := by
  intro ⟨hfull, h⟩
  have h1 := h r69_1 (by simp [scopeRows])
  have h2 := h r91_1 (by simp [scopeRows])
  have h3 := h r79 (by simp [scopeRows])
  simp [exact, Scope.cost, full, r69_1, r91_1, r79, noU, pensInv, sport] at h1 h2 h3 hfull
  omega

/-- The quantitative core of the contradiction: arts. 69/91 price *doença* at 1,40 pp, art. 79 at
1,45 pp, for every additive cost vector matching them. -/
theorem doenca_priced_twice (c : Ev → Int)
    (hf : full.cost c = r53.global) (h69 : noU.cost c = r69_1.global)
    (h91 : pensInv.cost c = r91_1.global) (h79 : sport.cost c = r79.global) :
    noU.cost c - pensInv.cost c = 1400 ∧ full.cost c - sport.cost c = 1450 := by
  simp [Scope.cost, full, noU, pensInv, sport, r53, r69_1, r91_1, r79] at *
  omega

/-- Witness under half-up rounding (found by exhaustive search; NOT the art. 51 table, which the DB
does not contain). Units milli-percent. -/
def cHalf : Ev → Int
  | .doenca => 1410 | .parentalidade => 790 | .desemprego => 5110 | .doencasProf => 500
  | .invalidez => 4300 | .velhice => 20200 | .morte => 2440
def cTrunc : Ev → Int
  | .doenca => 1360 | .parentalidade => 800 | .desemprego => 5100 | .doencasProf => 500
  | .invalidez => 4300 | .velhice => 20250 | .morte => 2440
def cCeil : Ev → Int
  | .doenca => 1450 | .parentalidade => 750 | .desemprego => 5150 | .doencasProf => 500
  | .invalidez => 4300 | .velhice => 20160 | .morte => 2440

theorem cost_model_half_up : ∃ c, Fits halfUp c := ⟨cHalf, by decide⟩
theorem cost_model_trunc : ∃ c, Fits trunc c := ⟨cTrunc, by decide⟩
theorem cost_model_ceil : ∃ c, Fits ceil c := ⟨cCeil, by decide⟩
theorem cost_model_half_up_with_ssv : ∃ c, FitsSSV halfUp c := ⟨cHalf, by decide⟩
theorem cost_model_trunc_with_ssv : ∃ c, FitsSSV trunc c := ⟨cTrunc, by decide⟩
theorem cost_model_ceil_with_ssv : ∃ c, FitsSSV ceil c := ⟨cCeil, by decide⟩

/-- **Finding**: the rates are coherent with art. 54 only thanks to art. 56 n.º 3 rounding, and
all three rounding directions are compatible with the numbers. -/
theorem rounding_direction_undetermined :
    (∀ c, ¬ Fits exact c) ∧ (∃ c, FitsSSV halfUp c) ∧ (∃ c, FitsSSV trunc c) ∧
    (∃ c, FitsSSV ceil c) :=
  ⟨no_exact_cost_model, cost_model_half_up_with_ssv, cost_model_trunc_with_ssv,
   cost_model_ceil_with_ssv⟩

/-- Under *any* reading in which a scope determines its rate (rounded or not), arts. 83/83.º-D
cannot be explained together with art. 88 n.º 2: same scope, rates 26,1 % vs 26,9 %. -/
theorem rate_not_function_of_scope (f : Scope → Int) :
    ¬ (∀ r ∈ r83 :: scopeRows, f r.scope = r.global) := by
  intro h
  have a := h r83 (by simp)
  have b := h r88_2 (by simp [scopeRows])
  simp [r83, r88_2] at a b
  omega

/-- Even with rounding: any cost vector fitting art. 88 n.º 2 under any of the three readings
misprices arts. 83/83.º-D by at least 0,7 pp. -/
theorem mcd_mispriced (c : Ev → Int) (rd : Reading) (hrd : rd = halfUp ∨ rd = trunc ∨ rd = ceil)
    (h : rd (ivm.cost c) r88_2.global = true) : ivm.cost c - r83.global ≥ 700 := by
  rcases hrd with rfl | rfl | rfl <;> simp [halfUp, trunc, ceil, r88_2, r83] at h ⊢ <;> omega

/-- **Finding**: the employer/worker split is not a function of (scope, global rate). -/
theorem split_not_function_of_scope (f : Scope → Int → Int) :
    ¬ (∀ r ∈ allRows, f r.scope r.global = r.worker) := by
  intro h
  have a := h r69_1 (by simp [allRows])
  have b := h r91_3 (by simp [allRows])
  simp [r69_1, r91_3] at a b
  omega

/-- The second collision (art. 107 vs art. 91 n.º 4). -/
theorem split_collision_107 :
    r107.scope = r91_4.scope ∧ r107.global = r91_4.global ∧ r107.worker ≠ r91_4.worker := by
  decide

/-! ## 3. Art. 56 n.º 1: what does "redução ... na parte imputável" reduce? -/

/-- Favourable rates (strictly below art. 53). -/
def favRows : List Row := inForce.filter (fun r => decide (r.global < r53.global))

/-- Reading C: each part is reduced relative to the art. 53 part. Violated exactly by 83, 83.º-D. -/
theorem componentwise_art53_violators :
    (favRows.filter (fun r => !(decide (r.employer ≤ 23750) && decide (r.worker ≤ 11000)))).map
      Row.art = ["83.1", "83-D.1"] := by decide

/-- Reading S: each part is reduced relative to the same-scope *cost* rate (arts. 69/73).
Art. 121 n.º 1 lowers the global rate but *raises* the worker's part. -/
theorem domestic_worker_part_increases :
    r121_1.scope = r69_1.scope ∧ r121_1.global < r69_1.global ∧ r121_1.worker > r69_1.worker ∧
    r121_1.worker > r91_3.worker := by decide

/-- Reading G: only the global rate is reduced. Every row in force is either strictly below the
art. 53 global rate or is the art. 53 split itself; this is the only one of the three readings
consistent with the whole table. -/
theorem global_reading_holds :
    ∀ r ∈ inForce, r.global < r53.global ∨
      (r.global = r53.global ∧ r.employer = r53.employer ∧ r.worker = r53.worker) := by decide

/-! ## 4. Non-profit deduction (art. 110 n.º 2) -/

/-- Art. 110 n.º 2: rate = scope rate minus the solidarity share of that scope. The deduction
implied by the numbers is 1,45 pp for full scope and 1,30 pp without unemployment, and the two
non-profit regimes with the `noU` scope (domestic, religious) agree. -/
def nonProfitRows : List Row := [r112, r121_1, r121_2, r127_2]
def scopeBase (s : Scope) : Int := if s = full then 34750 else if s = noU then 29600 else 0
def deduction (s : Scope) : Int := if s = full then 1450 else if s = noU then 1300 else 0

theorem nonprofit_deduction_consistent :
    ∀ r ∈ nonProfitRows, r.global = scopeBase r.scope - deduction r.scope := by decide

/-- The deduction grows with the scope (adding unemployment adds 0,15 pp of solidarity). -/
theorem deduction_monotone : deduction noU < deduction full := by decide

/-- **Finding**: art. 184: n.º 3 (DP+IVM) = n.º 1 (IVM) + n.º 4 (DP): the scheme is additive. -/
theorem ssv_additive :
    (∀ c : Ev → Int, dpivm.cost c = ivm.cost c + dpOnly.cost c) ∧
    (27400 : Int) = 26900 + 500 ∧ (dpivm, 27400) ∈ ssvRows ∧ (ivm, 26900) ∈ ssvRows ∧ (dpOnly, 500) ∈ ssvRows := by
  refine ⟨fun c => ?_, by decide⟩
  simp [Scope.cost, dpivm, ivm, dpOnly]; omega

end Law.SegSocial.Rates
