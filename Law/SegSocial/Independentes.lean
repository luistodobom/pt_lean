import Law.Common

/-!
# Self-employed workers (trabalhadores independentes): base and contribution

## (1) What is formalized (Código Contributivo, Lei 110/2009, anexo)

* art. 162 n.º 1: relevant income of a quarter = 70 % of services + 20 % of sales of goods.
* art. 163 n.º 1: monthly base = 1/3 of the quarter's relevant income;
  n.º 2: minimum contribution (the €20 of the text, an IAS-indexed parameter `minC` by n.º 8);
  n.º 4: accumulation with employment, relevant monthly average ≥ 4 × IAS → base = the excess;
  n.º 5: monthly base capped at 12 × IAS.
* art. 157 n.º 1 a): exemption below 4 × IAS when accumulating with employment paid ≥ 1 × IAS.
* art. 164 n.º 1–2: option ±25 % in 5 % steps, "sem prejuízo dos limites".
* art. 168 n.º 1, 4, 7: 21,4 % (TI), 25,2 % (ENI/EIRL), 10 % / 7 % contracting entities;
  art. 140 n.º 1–2 and art. 167 for when and on what the contracting entity pays.
* art. 163 n.º 3: organised-accounts base (1/12 of taxable profit, floor 1,5 × IAS).
* Employee comparison uses art. 53 (11 % worker, 23,75 % employer).

Units (exact): money in cents; relevant income `R` of a quarter in **10⁻⁵ cent** (cents × milli-%);
quarterly contributions in **10⁻¹⁰ cent** (rate × R). Since the monthly base is R/3 and applies to
three months (art. 163 n.º 1), *quarterly* contribution = rate × min(R, 36·IAS) — no division
needed. The IAS (`ias`) and the minimum contribution (`minC`) are parameters.

## (2) FINDINGS

* `ti_effective`: inside the band (minimum and cap not binding) the TI pays exactly 14,98 % of
  gross services and 4,28 % of sales; ENI/EIRL 17,64 % / 5,04 % (`eni_effective`).
* `quarter_mono`, `ti_lipschitz`: contribution is monotone and 21,4 %-Lipschitz in relevant
  income: **no jump** at the minimum or at the 12 × IAS cap.
* `ti_vs_employee_worker`: a TI pays *less* than an employee's own 11 % on the same monthly gross
  `g` iff `g > 23,345… × IAS` (77 040 000 000 · IAS < 3 300 000 000 · g) and the minimum is below
  it; below that it always pays at least as much (`ti_ge_employee_below_cap`).
* `opt_floor_effective`: even with the −25 % option the effective rate on services is 11,235 %,
  still above the employee's 11 % (`opt_floor_sharp`).
* Art. 164 n.º 1 order of operations: reading O1 (option, then limits) always respects the limits
  (`opt1_within_limits`); reading O2 (limits, then option) breaches the 12 × IAS cap for every
  positive option (`opt2_breaks_cap`) and the minimum for every negative one (`opt2_breaks_min`),
  so only O1 is coherent with "sem prejuízo dos limites"; they agree in the interior
  (`opt_readings_agree_interior`).
* Art. 163 n.º 4 + n.º 2 (accumulators): reading A (the €20 minimum also applies to the excess base)
  creates a jump of exactly `minC` per month at 4 × IAS (`accumA_jump`); reading B (n.º 2 is scoped
  "para efeitos do disposto no número anterior" = n.º 1 only) is continuous (`accumB_continuous`).
  Under B the 4 × IAS works as a deduction worth 0,856 × IAS/month (`accumB_saving`).
* Art. 157 n.º 1 a) iii): the 1 × IAS condition on the *employee* wage is a cliff: raising the wage
  by 1 cent from IAS − 0,01 to IAS lowers the worker's total contributions (`wage_cliff_nonmono`),
  by 0,856 × IAS per month minus 0,0033 € (+ 21400·10⁻¹⁰ c) per quarter at R just below 4 × IAS
  (`wage_cliff_top`; that this is the maximum follows from `wage_cliff` + `quarter_mono`).
* Contracting entities (arts. 140, 167, 168 n.º 7): three cliffs — at 50 % dependency 0 → 7 % of
  the whole annual value (`entity_jump50`), at 80 % +3 % of the whole value, ≥ 2,4 % of the TI's
  total activity (`entity_jump80`), and at the 6 × IAS income threshold ≥ 0,21 × IAS
  (`entity_jump_6ias`).
* Organised accounts (art. 163 n.º 3): floor binds iff annual profit ≤ 18 × IAS
  (`org_floor_binding`); then the TI pays 0,321 × IAS/month whatever its profit.

## (3) Left out

Art. 162 n.º 2–6 (hotel/restaurant services at 20 % is just `S` moved to `V`), art. 165 (start of
activity), art. 166 (spouses), art. 157 n.º 1 b)–d) exemptions, art. 164-A annual review, art. 168
n.º 7 when the TI is exempt (art. 140 n.º 2 requires the TI to be obliged to contribute: we assume
it), rounding of cents (the Code does not say how to round).
-/

namespace Law.SegSocial.Indep

/-- Relevant income of the quarter, in 10⁻⁵ cent; `S` = services, `V` = sales of goods (cents).
"70 % do valor total de prestação de serviços; 20 % dos rendimentos associados à produção e venda
de bens". Source: Lei 110/2009 [anexo] art. 162 n.º 1 (vigor 2018-01-10) -/
def relevant (S V : Int) : Int := 70000 * S + 20000 * V

/-- "A taxa contributiva a cargo dos trabalhadores independentes é fixada em 21,4 %".
Source: Lei 110/2009 [anexo] art. 168 n.º 1 (vigor 2018-01-10) -/
def tiRate : Int := 21400

/-- "É fixada em 25,2 % a taxa contributiva a cargo dos empresários em nome individual e dos
titulares de estabelecimento individual de responsabilidade limitada e respetivos cônjuges".
Source: Lei 110/2009 [anexo] art. 168 n.º 4 (vigor 2018-01-10) -/
def eniRate : Int := 25200

/-- "A base de incidência contributiva considerada em cada mês tem como limite máximo 12 vezes o
valor do IAS": three months × 12 IAS, in 10⁻⁵ cent.
Source: Lei 110/2009 [anexo] art. 163 n.º 5 (vigor 2019-01-01) -/
def capR (ias : Int) : Int := 3600000 * ias

/-- "quando se verifique a inexistência de rendimentos ou o valor das contribuições devidas ... seja
inferior a (euro) 20,00, é fixada a base de incidência que corresponda ao montante de contribuições
naquele valor": three months of `minC` cents, in 10⁻¹⁰ cent.
Source: Lei 110/2009 [anexo] art. 163 n.º 2 (vigor 2019-01-01) -/
def minQ (minC : Int) : Int := 30000000000 * minC

/-- Quarterly contribution (10⁻¹⁰ cent) for relevant income `R`: "A base de incidência
contributiva mensal corresponde a 1/3 do rendimento relevante ... produzindo efeitos no próprio mês
e nos dois meses seguintes". Source: Lei 110/2009 [anexo] art. 163 n.º 1 (vigor 2019-01-01) -/
def quarter (ias minC rate R : Int) : Int := max (minQ minC) (rate * min R (capR ias))

/-! ## Effective rates, monotonicity, continuity -/

theorem ti_effective (ias minC S V : Int) (hcap : relevant S V ≤ capR ias)
    (hmin : minQ minC ≤ tiRate * relevant S V) :
    quarter ias minC tiRate (relevant S V) = 1498000000 * S + 428000000 * V := by
  simp only [quarter, relevant, tiRate, capR, minQ] at *; omega

theorem eni_effective (ias minC S V : Int) (hcap : relevant S V ≤ capR ias)
    (hmin : minQ minC ≤ eniRate * relevant S V) :
    quarter ias minC eniRate (relevant S V) = 1764000000 * S + 504000000 * V := by
  simp only [quarter, relevant, eniRate, capR, minQ] at *; omega

/-- Outside the band the cap can only help: never more than 14,98 % / 4,28 % unless the minimum. -/
theorem ti_effective_le (ias minC S V : Int) :
    quarter ias minC tiRate (relevant S V) ≤ max (minQ minC) (1498000000 * S + 428000000 * V) := by
  simp only [quarter, relevant, tiRate, capR, minQ]; omega

theorem quarter_mono (ias minC rate R R' : Int) (hr : 0 ≤ rate) (h : R ≤ R') :
    quarter ias minC rate R ≤ quarter ias minC rate R' := by
  unfold quarter
  have : rate * min R (capR ias) ≤ rate * min R' (capR ias) :=
    Int.mul_le_mul_of_nonneg_left (by omega) hr
  omega

/-- No jump anywhere (minimum, cap): the increase is at most 21,4 % of the increase in R. -/
theorem ti_lipschitz (ias minC R R' : Int) (h : R ≤ R') :
    quarter ias minC tiRate R' - quarter ias minC tiRate R ≤ 21400 * (R' - R) := by
  simp only [quarter, tiRate]; omega

/-! ## Comparison with an employee (art. 53: worker 11 %) -/

/-- Worker's own 11 % over three months on monthly wage `g` (cents), in 10⁻¹⁰ cent.
Source: Lei 110/2009 [anexo] art. 53 (vigor 1900-01-01) -/
def empWorkerQ (g : Int) : Int := 3300000000 * g

/-- Crossover: a TI with monthly gross services `g` pays less than an employee with wage `g` iff the
cap binds hard enough (g > 23,345 IAS) and the minimum is below the employee's amount. -/
theorem ti_vs_employee_worker (ias minC g : Int) (hg : 0 ≤ g) :
    quarter ias minC tiRate (relevant (3 * g) 0) < empWorkerQ g ↔
      minQ minC < empWorkerQ g ∧ 77040000000 * ias < 3300000000 * g := by
  simp only [quarter, relevant, tiRate, capR, minQ, empWorkerQ]; omega

theorem ti_ge_employee_below_cap (ias minC g : Int) (hg : 0 ≤ g)
    (h : 3300000000 * g ≤ 77040000000 * ias) :
    empWorkerQ g ≤ quarter ias minC tiRate (relevant (3 * g) 0) := by
  apply Int.not_lt.mp
  intro hlt
  have := (ti_vs_employee_worker ias minC g hg).mp hlt
  omega

/-! ## Art. 164: option ±25 % in steps of 5 % -/

/-- "pode optar pela fixação de um rendimento superior ou inferior até 25 % ... efetuada em
intervalos de 5 %". Source: Lei 110/2009 [anexo] art. 164 n.º 1–2 (vigor 2018-01-10) -/
def allowedOpt (k : Int) : Prop := -25 ≤ k ∧ k ≤ 25 ∧ k % 5 = 0

theorem allowedOpt_cases (k : Int) (h : allowedOpt k) :
    k = -25 ∨ k = -20 ∨ k = -15 ∨ k = -10 ∨ k = -5 ∨ k = 0 ∨ k = 5 ∨ k = 10 ∨ k = 15 ∨ k = 20 ∨
      k = 25 := by
  unfold allowedOpt at h; omega

/-- Reading O1 ("sem prejuízo dos limites previstos no artigo anterior"): the option scales the
relevant income, then minimum and cap apply. Value = 100 × quarterly contribution. -/
def opt1 (ias minC k R : Int) : Int :=
  max (100 * minQ minC) (tiRate * min (R * (100 + k)) (100 * capR ias))

/-- Reading O2: limits first, then the option scales the result. Value = 100 × quarterly. -/
def opt2 (ias minC k R : Int) : Int := (100 + k) * quarter ias minC tiRate R

theorem opt1_within_limits (ias minC k R : Int) :
    100 * minQ minC ≤ opt1 ias minC k R ∧
      opt1 ias minC k R ≤ max (100 * minQ minC) (100 * (tiRate * capR ias)) := by
  simp only [opt1, tiRate, capR, minQ]; omega

theorem opt2_breaks_cap (ias minC k R : Int) (hk : allowedOpt k) (hpos : 0 < k) (hias : 0 < ias)
    (hR : capR ias ≤ R) (hm : minQ minC ≤ tiRate * capR ias) :
    100 * (tiRate * capR ias) < opt2 ias minC k R := by
  rcases allowedOpt_cases k hk with h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp only [opt2, quarter, tiRate, capR, minQ] at * <;> omega

theorem opt2_breaks_min (ias minC k R : Int) (hk : allowedOpt k) (hneg : k < 0) (hc : 0 < minC)
    (hbind : tiRate * min R (capR ias) ≤ minQ minC) :
    opt2 ias minC k R < 100 * minQ minC := by
  rcases allowedOpt_cases k hk with h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp only [opt2, quarter, tiRate, capR, minQ] at * <;> omega

theorem opt_readings_agree_interior (ias minC k R : Int) (hk : allowedOpt k)
    (h1 : R ≤ capR ias) (h2 : R * (100 + k) ≤ 100 * capR ias)
    (h3 : minQ minC ≤ tiRate * R) (h4 : 100 * minQ minC ≤ tiRate * (R * (100 + k))) :
    opt1 ias minC k R = opt2 ias minC k R := by
  rcases allowedOpt_cases k hk with h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp only [opt1, opt2, quarter, tiRate, capR, minQ] at * <;> omega

/-- With any allowed option, inside the band, the effective rate on gross services stays above the
employee's 11 % (×100 because `opt1` is ×100). -/
theorem opt_floor_effective (ias minC k S : Int) (hk : allowedOpt k) (hS : 0 < S)
    (h2 : relevant S 0 * (100 + k) ≤ 100 * capR ias)
    (h4 : 100 * minQ minC ≤ tiRate * (relevant S 0 * (100 + k))) :
    100 * (1100000000 * S) < opt1 ias minC k (relevant S 0) := by
  rcases allowedOpt_cases k hk with h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp only [opt1, relevant, tiRate, capR, minQ] at * <;> omega

/-- …and the bound is attained at −25 %: exactly 11,235 %. -/
theorem opt_floor_sharp (ias minC S : Int)
    (h2 : relevant S 0 * 75 ≤ 100 * capR ias)
    (h4 : 100 * minQ minC ≤ tiRate * (relevant S 0 * 75)) :
    opt1 ias minC (-25) (relevant S 0) = 100 * (1123500000 * S) := by
  simp only [opt1, relevant, tiRate, capR, minQ] at *; omega

/-! ## Accumulation with employment (art. 157 n.º 1 a), art. 163 n.º 4) -/

/-- 4 × IAS of monthly average relevant income, as a quarterly R (10⁻⁵ cent).
"rendimento relevante mensal médio ... de montante inferior a quatro vezes o valor do IAS".
Source: Lei 110/2009 [anexo] art. 157 n.º 1 a) (vigor 2019-01-01) -/
def thr (ias : Int) : Int := 1200000 * ias

/-- Reading A: the n.º 2 minimum applies also to the n.º 4 excess base.
"corresponde ao valor que ultrapasse aquele limite".
Source: Lei 110/2009 [anexo] art. 163 n.º 4 (vigor 2019-01-01) -/
def accumA (ias minC R : Int) : Int :=
  if R < thr ias then 0 else max (minQ minC) (tiRate * min (R - thr ias) (capR ias))

/-- Reading B: n.º 2 ("Para efeitos do disposto no número anterior") only concerns n.º 1. -/
def accumB (ias R : Int) : Int :=
  if R < thr ias then 0 else tiRate * min (R - thr ias) (capR ias)

theorem accumA_jump (ias minC : Int) (hias : 0 ≤ ias) (hc : 0 ≤ minC) :
    accumA ias minC (thr ias) - accumA ias minC (thr ias - 1) = minQ minC := by
  simp only [accumA, thr, tiRate, capR, minQ]; split <;> split <;> omega

theorem accumB_continuous (ias R R' : Int) (hias : 0 ≤ ias) (h : R ≤ R') :
    0 ≤ accumB ias R' - accumB ias R ∧ accumB ias R' - accumB ias R ≤ 21400 * (R' - R) := by
  simp only [accumB, thr, tiRate, capR]; split <;> split <;> omega

/-- Under reading B the threshold acts as a deduction of 4 × IAS: the accumulator saves exactly
21,4 % × 12 IAS per quarter = 0,856 × IAS per month, independent of income. -/
theorem accumB_saving (ias minC R : Int) (h1 : thr ias ≤ R) (h2 : R ≤ capR ias)
    (h3 : minQ minC ≤ tiRate * R) :
    quarter ias minC tiRate R - accumB ias R = 25680000000 * ias := by
  simp only [quarter, accumB, thr, tiRate, capR, minQ] at *; split <;> omega

/-- Total quarterly contributions of a person with employee wage `w` (own 11 %) and TI relevant
income `R`, assuming conditions i)–ii) of art. 157 n.º 1 a) hold; condition iii): "O valor da
remuneração mensal média considerada para o outro regime de proteção social seja igual ou
superior a 1 vez o valor do IAS". Source: Lei 110/2009 [anexo] art. 157 n.º 1 a) iii)
(vigor 2019-01-01). Reading B for the excess base. -/
def workerTotal (ias minC w R : Int) : Int :=
  empWorkerQ w + (if ias ≤ w then accumB ias R else quarter ias minC tiRate R)

theorem wage_cliff (ias minC R : Int) (hlt : R < thr ias) :
    workerTotal ias minC (ias - 1) R - workerTotal ias minC ias R =
      quarter ias minC tiRate R - 3300000000 := by
  simp only [workerTotal, accumB, empWorkerQ]; repeat' split
  all_goals omega

/-- A 1-cent wage rise *lowers* total contributions whenever the minimum is ≥ 1 cent. -/
theorem wage_cliff_nonmono (ias minC R : Int) (hlt : R < thr ias) (hc : 1 ≤ minC) :
    workerTotal ias minC ias R < workerTotal ias minC (ias - 1) R := by
  have := wage_cliff ias minC R hlt
  simp only [quarter, minQ] at this; omega

/-- The largest drop, just below 4 × IAS: 0,856 × IAS per month minus 0,33 cents per quarter. -/
theorem wage_cliff_top (ias minC : Int) (hias : 0 < ias)
    (hm : minQ minC ≤ tiRate * (thr ias - 1)) :
    workerTotal ias minC (ias - 1) (thr ias - 1) - workerTotal ias minC ias (thr ias - 1) =
      25680000000 * ias - 21400 - 3300000000 := by
  rw [wage_cliff ias minC _ (by omega)]
  simp only [quarter, thr, tiRate, capR, minQ] at *; omega

/-! ## Contracting entities (arts. 140, 167, 168 n.º 7) -/

/-- Annual contribution of a contracting entity, 10⁻⁵ cent. `A` = value of services it received
in the year (art. 167 base); `T` = total value of the TI's activity; `Sv` = TI's annual service
income. Dependency `A/T`: "> 50 %" (art. 140 n.º 1), "superior a 80 %" (art. 168 n.º 7 a)).
Source: Lei 110/2009 [anexo] art. 140 n.º 1–2 (vigor 2018-01-10): "mais de 50 %"; "igual ou superior
a seis vezes o valor do IAS". Source: Lei 110/2009 [anexo] art. 167 (vigor 1900-01-01).
Source: Lei 110/2009 [anexo] art. 168 n.º 7 (vigor 2018-01-10): "10 % ... superior a 80 %; 7 % nas
restantes situações". -/
def entity (ias A T Sv : Int) : Int :=
  if T < 2 * A ∧ 6 * ias ≤ Sv then (if 4 * T < 5 * A then 10000 * A else 7000 * A) else 0

/-- Crossing 80 % by one cent (moving 1 cent of the TI's work to this client) adds 3 % of the
*whole* annual value: at least 2,4 % of the TI's total activity. -/
theorem entity_jump80 (ias A T Sv : Int) (hS : 6 * ias ≤ Sv) (hT : T < 2 * A)
    (hlo : 5 * A ≤ 4 * T) (hhi : 4 * T < 5 * (A + 1)) :
    entity ias (A + 1) T Sv - entity ias A T Sv = 3000 * A + 10000 ∧
      5 * (entity ias (A + 1) T Sv - entity ias A T Sv) ≥ 12000 * T + 38000 := by
  simp only [entity]; split <;> split <;> (try split) <;> (try split) <;> omega

/-- Crossing 50 %: from nothing to 7 % of the whole annual value. -/
theorem entity_jump50 (ias A T Sv : Int) (hS : 6 * ias ≤ Sv) (hT4 : 4 ≤ T)
    (hlo : 2 * A ≤ T) (hhi : T < 2 * (A + 1)) :
    entity ias (A + 1) T Sv - entity ias A T Sv = 7000 * (A + 1) := by
  simp only [entity]; split <;> split <;> (try split) <;> (try split) <;> omega

/-- Crossing 6 × IAS of the TI's annual service income: at least 0,21 × IAS (21000·ias in 10⁻⁵ c). -/
theorem entity_jump_6ias (ias A T : Int) (hias : 0 ≤ ias) (hT : T < 2 * A) (hST : 6 * ias ≤ T) :
    entity ias A T (6 * ias) - entity ias A T (6 * ias - 1) ≥ 21000 * ias := by
  simp only [entity]; split <;> split <;> (try split) <;> (try split) <;> omega

/-! ## Organised accounts (art. 163 n.º 3) -/

/-- 12 × monthly base (10⁻⁵ cent) from annual taxable profit `L`: "duodécimo do lucro tributável,
com o limite mínimo de 1,5 vezes o valor do IAS"; cap 12 × IAS (n.º 5).
Source: Lei 110/2009 [anexo] art. 163 n.º 3 (vigor 2019-01-01) -/
def orgBase12 (ias L : Int) : Int := max (1800000 * ias) (min (100000 * L) (14400000 * ias))

theorem org_floor_binding (ias L : Int) (hias : 0 < ias) :
    orgBase12 ias L = 1800000 * ias ↔ L ≤ 18 * ias := by
  simp only [orgBase12]; omega

theorem org_mono (ias L L' : Int) (h : L ≤ L') : orgBase12 ias L ≤ orgBase12 ias L' := by
  simp only [orgBase12]; omega

end Law.SegSocial.Indep
