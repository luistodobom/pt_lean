import Law.Common

/-!
# Código de Processo Civil — ação executiva para pagamento de quantia certa (arts. 703–858)

## (1) What is formalized
Source: `Lei 41/2013 [anexo]` (Código de Processo Civil), consolidated text of `data/dre.sqlite3`
(most articles carry the original-text vigor `1900-01-01`; 724, 725, 750 and 824 the 2026-12-01
version; 738 the 2022-06-28 version). The alçadas are re-stated locally from `Lei 62/2013 [decreto]`
art. 44 n.º 1. Money is in integer cents; UC, RMMG (salário mínimo nacional) and the pensão social
are *parameters*, theorems hold for all (nonnegative) values.

* **Penhora limit and presumed expenses** (735 n.º 3, used again by 779 n.º 3 and 780 n.ºs 2–3, 13).
* **Impenhorabilidade** (736, 737 as predicates; 738 n.ºs 1, 3, 4, 5, 8 a) numerically).
* **Order of penhora** (751 n.ºs 3–4, 752 n.º 1), **prior diligences** (748 n.º 3 vs 727 n.º 2),
  **sanção pecuniária compulsória** (750 n.º 1).
* **Deadlines** of the whole procedure: 720 n.º 7, 721 n.º 3, 723 n.ºs 1–2, 724 n.º 5, 725 n.º 6,
  726 n.º 6, 728 n.º 1, 732 n.ºs 2, 5, 733 n.º 3, 738 n.º 8 d), 740 n.º 1, 741 n.ºs 2, 6, 745 n.º 1,
  746 n.º 3, 748 n.º 3, 749 n.ºs 1, 5, 750 n.ºs 1–2, 4, 753 n.º 4, 763 n.ºs 1, 4, 773 n.º 3,
  775 n.º 1, 776 n.º 1, 780 n.ºs 8–9, 785 n.º 1, 786 n.ºs 8–9, 787 n.º 1, 788 n.º 2, 789 n.ºs 2–3,
  790, 792 n.ºs 2, 7, 794 n.º 2, 796 n.º 1, 797, 809 n.º 2, 810 n.º 3, 815 n.º 4, 817 n.º 1,
  820 n.º 4, 824 n.º 2, 825 n.º 3, 834 n.º 4, 838 n.º 3, 839 n.º 3, 840 n.º 2, 850 n.º 2,
  856 n.ºs 1–2; and the **deadline chains** penhora → reclamação de créditos in the ordinary
  (753/785/786/788) and summary (856/786/788) forms against the 3-month payment window of 796 n.º 1.
* **Reclamação and graduação** (788 n.ºs 4, 6; 796 n.ºs 3–4): admissibility of general-privilege
  claims (25 UC / 190 UC thresholds) and the 50 %-of-remainder / 250 UC reduction rule.
* **Sale** (812 n.º 3, 816 n.º 2, 821 n.º 3, 799 n.º 3, 824 n.º 1, 815 n.ºs 1–4, 829 n.º 1,
  832 g), 843 n.º 2, 845).
* **Instalments and global agreement** (806–810: acceleration, the 809 choice).

## (2) FINDINGS
* `limite_not_mono`, `limite_drop_alcada_iff`, `limite_drop_4R_iff`: the 735 n.º 3 presumption
  (20 % / 10 % / 5 % of the execution value) makes the penhora limit — also the amount blocked on
  bank accounts (780 n.º 3 b)) — **non-monotone**: every execution value in (5 000 €; 5 454,54 €]
  has a *lower* limit than a 5 000 € execution, and every value in (120 000 €; 125 714,28 €] a
  lower limit than a 120 000 € one. `limite_mono_band`: monotone inside each band.
* `penhoravel_bounds`, `penhoravel_mono_net`, `penhoravel_lipschitz`, `penhoravel_antitone_R`:
  under 738 n.ºs 1, 3 the seizable part of a wage is ≥ 0, ≥ net − 3 RMMG, monotone in the wage,
  rises by at most one cent per cent (no cliff in the wage), and does not increase when the RMMG
  rises —
  for every wage and every RMMG ≥ 0. `clamp_readings_agree`: "limite máximo … limite mínimo" can be
  applied in either order (floor ≤ cap), so the clamp is unambiguous.
* `penhoravel_piecewise`: for a debtor with no other income the seizable part is exactly
  0 / net − RMMG / net ⁄ 3 / net − 3 RMMG on the bands [0, R], [R, 1,5 R], [1,5 R, 4,5 R], [4,5 R, ∞);
  `marginal_100pct_band`: **between 1 and 1,5 RMMG every extra cent of wage is seized in full**
  (marginal rate 100 %, while it is 1/3 just above) — the floor creates a confiscatory band.
* `cliff_outro_rendimento`: the floor depends on "não tenha outro rendimento": with any other income
  a wage equal to the RMMG becomes 1/3-seizable (a cliff in the boolean condition, not in the wage).
* `alim_ge_geral_semOutro`, `alim_lt_geral_comOutro_iff`: 738 n.º 4 (alimentos: only the pensão
  social P is exempt) is not uniformly harsher than the general rule: with P ≤ RMMG it always lets
  the alimony creditor seize at least as much from a debtor without other income, but from a debtor
  *with* other income it seizes **less** exactly when 0 < net < 1,5 P.
* `indep_scale`, `indep_zero_iff`: 738 n.º 8 a) (net = 0,75 × gross for self-employed income) moves
  the full exemption, for a debtor with no other income, up to 4/3 RMMG of gross.
* `habitacao_implies_outro`, `habitacao_mono_valor`: 751 n.ºs 3–4 are consistent — whenever the
  debtor's own home may be seized, any other immovable may also be; and the home becomes *easier*
  to seize as the execution value grows.
* `fraco748_implies_727`, `727_not_implies_748`: a frustrated prior execution in the registo
  triggers 727 n.º 2's presumption without time limit, while 748 n.º 3 needs one ended in the last 3
  years without full payment: the second implies the first, not conversely. Assumes the registo
  records frustration exactly when the prior execution was not fully paid; years are completed years.
* `spc_floor_iff`, `spc_mono`: the 750 n.º 1 sanção (5 % of the debt per month, global minimum
  10 UC) equals its floor exactly when debt × months ≤ 200 UC; it is monotone in the months.
* `ordinaria_window_safe`, `sumaria_window_can_fail`, `sumaria_window_safe_if_suspended`: in the
  ordinary form the reclamação deadline falls at most 35 days after the penhora, so the 796 n.º 1
  three-month payment window survives any single suspension of ≤ 53 days (the summer férias are 47);
  in the summary form (856: 20-day opposition) it falls up to 45 days after, and a 47-day summer
  suspension of the parties' deadlines can push it past an 89-day window if that window itself
  runs uninterrupted — the conflict disappears if the 796 window is suspended too.
* `oposicao_penhora_asymmetry`: the executado has 10 days to oppose the penhora (785 n.º 1) but
  his spouse (787 n.º 1) and the executado in the summary form (856 n.º 1) have 20.
* `exeqA_ge_0`, `exeqA_le_cap`, `privA_floor`, `graduacao_preservada_A`, `graduacao_invertida_B`,
  `readings_agree_if_absorbs`: of the two readings of 796 n.º 3 "reduzida até 50 % do remanescente",
  only "reduced down to 50 %" keeps a reduced privileged creditor at or above the exequente; the
  reading "reduced by up to 50 %" lets the unprivileged exequente receive more than the creditor
  graduated before it. The readings coincide when the privileged claim absorbs the whole remainder.
* `cliff_190UC`: 788 n.º 4 b) + 796 n.º 3: with cash seized and a large general-privilege claim, an
  exequente owed 190 UC − 1 cent is paid in full, one owed 190 UC only 95 UC — **raising the claim
  by one cent loses ~95 UC**, for every UC ≥ 1 cent (stated for a remainder of exactly 190 UC).
* `trabalhador_sempre_admitido`, `negociacao4UC_implies_exclusao25UC`: workers' privileges are never
  excluded (788 n.º 6); every movable cheap enough for direct private sale (832 g), < 4 UC) is
  also below the 25 UC exclusion of 788 n.º 4 a).
* `minimo_acima_mercado_iff`: with a recent VPT, the 85 % floor of 816 n.º 2 / 821 n.º 3 rejects
  every bid at or below market value exactly when 85 % · VPT > market value (VPT > 117,6 % of market):
  unless someone bids above market value or the interested parties agree unanimously, the
  sealed-bid sale then fails and goes to negociação particular (822 n.º 2).
  `minimo_mono`, `recente_ge`: the floor is monotone in VPT and market value.
* `caucao_eq`: the 824 n.º 1 caução is 4,25 % of the base value (5 % of 85 %).
* `dep815_covers_prior`, `dep815_2_le_1`: the 815 deposit dispensation always leaves enough to pay
  creditors graduated before the purchasing exequente; the pre-graduation deposit (n.º 2) is never
  larger than the post-graduation one (n.º 1), the difference being the n.º 4 top-up.
* `acordo809_exclusive`: in 809 n.º 2 the exequente can never keep both the instalment plan and the
  converted guarantee; silence counts as giving up the guarantee.
* `acceleration_total`: 808 n.º 1 acceleration makes paid + immediately due = the whole plan.
* `remicao_trans`, `conjuge_beats`: the 845 order is transitive and the spouse beats any
  descendant or ascendant whatever the price.

## (3) Deliberately left out
* Requirements that are lists of documents or identifications (703–719, 724 n.ºs 1–4, 725 n.ºs 1–3,
  726 n.º 2, 729–731 grounds, 736–737 as named categories only), registos (717–718, 755), ship and
  credit-title specifics (746, 769–770, 774), and the content of portarias (fees, eletronic sale).
* Calendar computation of deadlines (CPC 138: continuity, férias suspension, roll-forward) is in
  `Law.Prazos` / `Law.Processo.Civil`; here deadlines are day counts and the férias suspension is a
  parameter. "3 meses" is bounded below by 89 days.
* Rounding: the statute does not round; 738 amounts are kept exactly in thirds of a cent, 735 and
  816 amounts in 10⁻⁵ cent; 796 n.º 3 halves with floor division (the privileged creditor keeps the
  odd cent).
* 738 n.º 5 (bank balances) is stated but not combined with wages (n.º 7 non-cumulation not
  modelled); 739 (proceeds of unseizable credits) is not formalized;
  738 n.º 8 f) (self-employed regime only when no wages that month) is not modelled.
* Deadline chains count a citation/notification as effective on the day the agente de execução
  performs it (no postal-citation presumption or dilação, CPC 230/245); the férias suspension `s` is
  added to the whole chain, including the agente's own 5-day periods.
* 751 n.º 4 cliff and 722, 58, 858 are in `Law.Processo.Civil`; not repeated.
-/

namespace Law.Processo.Executiva

/-! ## 0. Alçadas (re-stated) -/

/-- First-instance alçada, 5 000 €.
Source: Lei 62/2013 [decreto] art. 44 n.º 1 (vigor 1900-01-01) -/
def alcada1 : Int := 500000

/-- Relação alçada, 30 000 €.
Source: Lei 62/2013 [decreto] art. 44 n.º 1 (vigor 1900-01-01) -/
def alcadaR : Int := 3000000

/-! ## 1. Penhora limit (735 n.º 3) -/

/-- Presumed expenses, in milli-percent of the execution value: 20 % if it "caiba na alçada do
tribunal da comarca", 10 % up to four times the Relação alçada, 5 % above.
Source: Lei 41/2013 [anexo] art. 735 n.º 3 (vigor 1900-01-01) -/
def taxaDespesas (v : Int) : Int :=
  if v ≤ alcada1 then 20000 else if v ≤ 4 * alcadaR then 10000 else 5000

/-- Presumed expenses (10⁻⁵ cent). Source: Lei 41/2013 [anexo] art. 735 n.º 3 (vigor 1900-01-01) -/
def despesas (v : Int) : Int := v * taxaDespesas v

/-- Penhora limit = debt + presumed expenses (10⁻⁵ cent); also the bank-block limit of 780 n.º 3 b).
Source: Lei 41/2013 [anexo] art. 735 n.º 3 (vigor 1900-01-01); art. 780 n.ºs 2, 3 b) (vigor 2013-09-01) -/
def limite (v : Int) : Int := v * 100000 + despesas v

theorem taxa_b1 {v : Int} (h : v ≤ 500000) : taxaDespesas v = 20000 := by
  simp [taxaDespesas, alcada1, h]
theorem taxa_b2 {v : Int} (h1 : 500000 < v) (h2 : v ≤ 12000000) : taxaDespesas v = 10000 := by
  simp only [taxaDespesas, alcada1, alcadaR]
  rw [if_neg (by omega), if_pos (by omega)]
theorem taxa_b3 {v : Int} (h : 12000000 < v) : taxaDespesas v = 5000 := by
  simp only [taxaDespesas, alcada1, alcadaR]
  rw [if_neg (by omega), if_neg (by omega)]

/-- **Finding**: the penhora limit is not monotone in the execution value. -/
theorem limite_not_mono : ¬ ∀ a b : Int, a ≤ b → limite a ≤ limite b := by
  intro h
  have := h 500000 500001 (by omega)
  simp only [limite, despesas, taxa_b1 (show (500000:Int) ≤ 500000 by omega),
    taxa_b2 (show (500000:Int) < 500001 by omega) (by omega)] at this
  omega

/-- **Finding**: just above the first-instance alçada, the limit is lower than at 5 000 € exactly
for values below 5 454,5454… € (11 v < 6 000 000 cents·11). -/
theorem limite_drop_alcada_iff (v : Int) (h1 : 500000 < v) (h2 : v ≤ 12000000) :
    limite v < limite 500000 ↔ 11 * v < 6000000 := by
  simp only [limite, despesas, taxa_b2 h1 h2, taxa_b1 (show (500000:Int) ≤ 500000 by omega)]
  omega

/-- **Finding**: just above 4 × the Relação alçada (120 000 €) the limit is lower than at
120 000 € exactly for values below 125 714,2857… €. -/
theorem limite_drop_4R_iff (v : Int) (h1 : 12000000 < v) :
    limite v < limite 12000000 ↔ 21 * v < 264000000 := by
  simp only [limite, despesas, taxa_b3 h1,
    taxa_b2 (show (500000:Int) < 12000000 by omega) (show (12000000:Int) ≤ 12000000 by omega)]
  omega

/-- Monotone inside each band. -/
theorem limite_mono_band (a b : Int) (hab : a ≤ b) (h : taxaDespesas a = taxaDespesas b) :
    limite a ≤ limite b := by
  simp only [limite, despesas, h]
  have : taxaDespesas b = 20000 ∨ taxaDespesas b = 10000 ∨ taxaDespesas b = 5000 := by
    unfold taxaDespesas; split <;> (try split) <;> simp
  rcases this with h' | h' | h' <;> rw [h'] <;> omega

/-- The limit always covers at least 105 % of the debt (v ≥ 0). -/
theorem limite_ge_105 (v : Int) (hv : 0 ≤ v) : limite v ≥ v * 105000 := by
  have : taxaDespesas v = 20000 ∨ taxaDespesas v = 10000 ∨ taxaDespesas v = 5000 := by
    unfold taxaDespesas; split <;> (try split) <;> simp
  simp only [limite, despesas]
  rcases this with h' | h' | h' <;> rw [h'] <;> omega

/-! ## 2. Impenhorabilidade (736–739) -/

/-- Absolutely unseizable goods (736 a)–g)) and relatively unseizable ones (737).
Source: Lei 41/2013 [anexo] art. 736 (vigor 2017-05-01); art. 737 (vigor 1900-01-01) -/
inductive Bem
  | inalienavel | dominioPublico | semValorVenal | culto | tumulo | deficientes | animalCompanhia
  | afetoUtilidadePublica  -- 737 n.º 1
  | instrumentoTrabalho    -- 737 n.º 2
  | domesticoImprescindivel -- 737 n.º 3
  | outro
  deriving DecidableEq, Repr

/-- Is the good seizable? `garantiaReal`: execution for a debt with real guarantee (737 n.º 1);
`indicado`: the executado indicated it (737 n.º 2 a)); `precoOuReparacao`: debt is its price or
repair (737 n.º 2 b), n.º 3); `estabelecimento`: seized as part of a commercial establishment (737
n.º 2 c)). Source: Lei 41/2013 [anexo] art. 736 (vigor 2017-05-01); art. 737 (vigor 1900-01-01) -/
def penhoravelBem (b : Bem) (garantiaReal indicado precoOuReparacao estabelecimento : Bool) : Bool :=
  match b with
  | .afetoUtilidadePublica => garantiaReal
  | .instrumentoTrabalho => indicado || precoOuReparacao || estabelecimento
  | .domesticoImprescindivel => precoOuReparacao
  | .outro => true
  | _ => false

/-- 736 goods are unseizable whatever the circumstances; every 737 good (and any other good) is
seizable in some circumstance (real guarantee for 737 n.º 1, own price/repair for n.ºs 2–3). -/
theorem absoluta_vs_relativa (b : Bem) :
    ((∀ g i p e, penhoravelBem b g i p e = false) ↔
      b ≠ .afetoUtilidadePublica ∧ b ≠ .instrumentoTrabalho ∧ b ≠ .domesticoImprescindivel ∧
        b ≠ .outro) := by
  cases b <;> simp [penhoravelBem] <;> first | exact ⟨true, true, true, true, rfl⟩ | skip
  all_goals first | exact ⟨true, rfl⟩ | exact ⟨true, true, true, rfl⟩ | skip
  all_goals (refine ⟨true, ?_⟩; simp)

/-- Exempt part of a periodic income, in **thirds of a cent**: two thirds of the net amount, at most
3 RMMG, at least 1 RMMG when the debtor has no other income, never more than the income itself.
Source: Lei 41/2013 [anexo] art. 738 n.ºs 1, 3 (vigor 2022-06-28) -/
def isento3 (net R : Int) (semOutro : Bool) : Int :=
  min (3 * net) (min (9 * R) (if semOutro then max (2 * net) (3 * R) else 2 * net))

/-- The other order of applying the "limite máximo" and "limite mínimo". -/
def isento3' (net R : Int) (semOutro : Bool) : Int :=
  min (3 * net) (if semOutro then max (min (2 * net) (9 * R)) (3 * R) else min (2 * net) (9 * R))

/-- Seizable part, thirds of a cent. Source: Lei 41/2013 [anexo] art. 738 n.ºs 1, 3 (vigor 2022-06-28) -/
def penhoravel3 (net R : Int) (s : Bool) : Int := 3 * net - isento3 net R s

theorem clamp_readings_agree (net R : Int) (s : Bool) (hR : 0 ≤ R) :
    isento3 net R s = isento3' net R s := by
  cases s <;> simp [isento3, isento3'] <;> omega

theorem penhoravel_bounds (net R : Int) (s : Bool) (hn : 0 ≤ net) (hR : 0 ≤ R) :
    0 ≤ penhoravel3 net R s ∧ penhoravel3 net R s ≤ 3 * net ∧
      3 * net - 9 * R ≤ penhoravel3 net R s := by
  cases s <;> simp [penhoravel3, isento3] <;> omega

theorem penhoravel_mono_net (n m R : Int) (s : Bool) (h : n ≤ m) (hn : 0 ≤ n) (hR : 0 ≤ R) :
    penhoravel3 n R s ≤ penhoravel3 m R s := by
  cases s <;> simp [penhoravel3, isento3] <;> omega

/-- No cliff in the wage: one more cent of net income raises the seizable part by at most one cent
(3 thirds). -/
theorem penhoravel_lipschitz (n R : Int) (s : Bool) (hn : 0 ≤ n) (hR : 0 ≤ R) :
    penhoravel3 (n + 1) R s - penhoravel3 n R s ≤ 3 := by
  cases s <;> simp [penhoravel3, isento3] <;> omega

theorem penhoravel_antitone_R (n R R' : Int) (s : Bool) (h : R ≤ R') (hR : 0 ≤ R) (hn : 0 ≤ n) :
    penhoravel3 n R' s ≤ penhoravel3 n R s := by
  cases s <;> simp [penhoravel3, isento3] <;> omega

/-- The four bands for a debtor with no other income (values ×3). -/
theorem penhoravel_piecewise (n R : Int) (hn : 0 ≤ n) (hR : 0 ≤ R) :
    (n ≤ R → penhoravel3 n R true = 0) ∧
    (R ≤ n → 2 * n ≤ 3 * R → penhoravel3 n R true = 3 * (n - R)) ∧
    (3 * R ≤ 2 * n → 2 * n ≤ 9 * R → penhoravel3 n R true = n) ∧
    (9 * R ≤ 2 * n → penhoravel3 n R true = 3 * (n - 3 * R)) := by
  simp [penhoravel3, isento3]; omega

/-- **Finding**: between 1 and 1,5 RMMG the marginal seizure rate is 100 %. -/
theorem marginal_100pct_band (n R : Int) (h1 : R ≤ n) (h2 : 2 * (n + 1) ≤ 3 * R) :
    penhoravel3 (n + 1) R true - penhoravel3 n R true = 3 := by
  simp [penhoravel3, isento3]; omega

/-- … whereas in the next band it is one third. -/
theorem marginal_terco_band (n R : Int) (h1 : 3 * R ≤ 2 * n) (h2 : 2 * (n + 1) ≤ 9 * R) (hR : 0 ≤ R) :
    penhoravel3 (n + 1) R true - penhoravel3 n R true = 1 := by
  simp [penhoravel3, isento3]; omega

/-- **Cliff in "não tenha outro rendimento"**: for a wage up to the RMMG, having any other income
moves the seizable part from 0 to one third of the wage. -/
theorem cliff_outro_rendimento (n R : Int) (hn : 0 ≤ n) (h : n ≤ R) :
    penhoravel3 n R true = 0 ∧ penhoravel3 n R false = n := by
  simp [penhoravel3, isento3]; omega

/-- Alimony credit: only the pensão social `P` is exempt (thirds of a cent).
Source: Lei 41/2013 [anexo] art. 738 n.º 4 (vigor 2022-06-28) -/
def penhoravelAlim3 (net P : Int) : Int := 3 * max 0 (net - P)

theorem alim_ge_geral_semOutro (n R P : Int) (hP : 0 ≤ P) (hPR : P ≤ R) :
    penhoravel3 n R true ≤ penhoravelAlim3 n P := by
  simp [penhoravel3, isento3, penhoravelAlim3]; omega

/-- **Finding**: with other income, the alimony regime seizes *less* than the general one exactly
for 0 < net < 1,5 × pensão social. -/
theorem alim_lt_geral_comOutro_iff (n R P : Int) (hP : 0 ≤ P) (hPR : P ≤ R) (hn : 0 ≤ n) :
    penhoravelAlim3 n P < penhoravel3 n R false ↔ 0 < n ∧ 2 * n < 3 * P := by
  simp [penhoravel3, isento3, penhoravelAlim3]; omega

/-- Self-employed income (738 n.º 8 a)): net = 0,75 × gross. Value in twelfths of a cent:
`penhoravel3 (3 g) (4 R)` = 4 × (3 × seizable at net 0,75 g).
Source: Lei 41/2013 [anexo] art. 738 n.º 8 a) (vigor 2022-06-28) -/
def penhoravelIndep12 (g R : Int) (s : Bool) : Int := penhoravel3 (3 * g) (4 * R) s

/-- Homogeneity used to read `penhoravelIndep12` in twelfths. -/
theorem indep_scale (n R : Int) (s : Bool) :
    penhoravel3 (4 * n) (4 * R) s = 4 * penhoravel3 n R s := by
  cases s <;> simp [penhoravel3, isento3] <;> omega

theorem indep_zero_iff (g R : Int) (hR : 0 ≤ R) :
    penhoravelIndep12 g R true = 0 ↔ 3 * g ≤ 4 * R := by
  simp [penhoravelIndep12, penhoravel3, isento3]; omega

/-- Bank balance: the RMMG (or the pensão social for alimentos) is exempt.
Source: Lei 41/2013 [anexo] art. 738 n.ºs 5, 7 (vigor 2022-06-28) -/
def isentoSaldo (R P : Int) (alimentos : Bool) : Int := if alimentos then P else R

/-- 2 dias úteis for the agente de execução to confirm the self-employed computation.
Source: Lei 41/2013 [anexo] art. 738 n.º 8 d) (vigor 2022-06-28) -/
def prazoConfirmaIndep : Nat := 2

/-! ## 3. Order of penhora, prior diligences, sanção (748–752) -/

/-- Non-home immovable or establishment: if other goods presumably do not pay in 6 months (`m` =
months presumably needed). Source: Lei 41/2013 [anexo] art. 751 n.º 3 (vigor 2020-01-01) -/
def penhoraImovel (m : Nat) : Bool := decide (m > 6)

/-- Permanent home (re-stated). Source: Lei 41/2013 [anexo] art. 751 n.º 4 (vigor 2020-01-01) -/
def penhoraHabitacao (v : Int) (m : Nat) : Bool :=
  if v ≤ 2 * alcada1 then decide (m > 30) else decide (m > 12)

theorem habitacao_implies_outro (v : Int) (m : Nat) (h : penhoraHabitacao v m = true) :
    penhoraImovel m = true := by
  unfold penhoraHabitacao at h; unfold penhoraImovel
  split at h <;> simp_all <;> omega

theorem habitacao_mono_valor (v w : Int) (m : Nat) (hvw : v ≤ w)
    (h : penhoraHabitacao v m = true) : penhoraHabitacao w m = true := by
  unfold penhoraHabitacao at *
  by_cases hv : v ≤ 2 * alcada1 <;> by_cases hw : w ≤ 2 * alcada1 <;> simp_all <;> omega

/-- Record of a prior execution against the same debtor in the registo informático. -/
structure Anterior where
  anosDesdeFim : Nat        -- completed (whole) years since the prior execution ended
  integralPagamento : Bool  -- the registo (717) records frustration iff not fully paid
  deriving Repr

/-- 727 n.º 2: fear of loss of guarantee is presumed when the registo records a frustrated prior
execution (no time limit). Source: Lei 41/2013 [anexo] art. 727 n.º 2 (vigor 1900-01-01) -/
def presuncao727 (a : Option Anterior) : Bool :=
  match a with | some x => !x.integralPagamento | none => false

/-- 748 n.º 3: immediate asset search when a prior execution ended in the last three years without
full payment and the exequente indicated no assets.
Source: Lei 41/2013 [anexo] art. 748 n.º 3 (vigor 1900-01-01) -/
def imediata748 (a : Option Anterior) (indicouBens : Bool) : Bool :=
  match a with
  | some x => decide (x.anosDesdeFim < 3) && !x.integralPagamento && !indicouBens
  | none => false

theorem fraco748_implies_727 (a : Option Anterior) (i : Bool) (h : imediata748 a i = true) :
    presuncao727 a = true := by
  cases a with
  | none => simp [imediata748] at h
  | some x => simp_all [imediata748, presuncao727]

theorem «727_not_implies_748» :
    ∃ a, presuncao727 a = true ∧ imediata748 a false = false :=
  ⟨some ⟨10, false⟩, by decide, by decide⟩

/-- Sanção pecuniária compulsória: 5 % of the debt per month, global minimum 10 UC (10⁻⁵ cent).
Source: Lei 41/2013 [anexo] art. 750 n.º 1 (vigor 2026-12-01) -/
def spc (divida uc : Int) (meses : Nat) : Int := max (divida * 5000 * meses) (uc * 10 * 100000)

theorem spc_floor_iff (d uc : Int) (m : Nat) :
    spc d uc m = uc * 1000000 ↔ d * m ≤ 200 * uc := by
  simp only [spc]
  constructor <;> intro h
  · have : d * 5000 * (m : Int) ≤ uc * 10 * 100000 := by omega
    have e : d * 5000 * (m : Int) = 5000 * (d * m) := by
      rw [Int.mul_comm d 5000, Int.mul_assoc]
    omega
  · have e : d * 5000 * (m : Int) = 5000 * (d * m) := by
      rw [Int.mul_comm d 5000, Int.mul_assoc]
    omega

theorem spc_mono (d uc : Int) (m m' : Nat) (hd : 0 ≤ d) (h : m ≤ m') :
    spc d uc m ≤ spc d uc m' := by
  simp only [spc]
  have : d * 5000 * (m : Int) ≤ d * 5000 * (m' : Int) :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

/-! ## 4. Deadlines (days unless stated) -/

/-- Source: Lei 41/2013 [anexo] art. 720 n.º 7 (vigor 1900-01-01): AE notifications / other acts. -/
def aeNotificacao : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 720 n.º 7 (vigor 1900-01-01) -/
def aeOutrosAtos : Nat := 10
/-- Source: Lei 41/2013 [anexo] art. 721 n.º 3 (vigor 1900-01-01): unpaid AE fees → extinction. -/
def pagamentoAE : Nat := 30
/-- Judge: opposition / graduation within 3 months; reclamações 10 days; other questions 5 days.
Source: Lei 41/2013 [anexo] art. 723 n.º 1 b)–d) (vigor 1900-01-01) -/
def juizMesesOposicao : Nat := 3
def juizReclamacao : Nat := 10
def juizOutras : Nat := 5
/-- Fine 0,5–5 UC, in tenths of UC. Source: Lei 41/2013 [anexo] art. 723 n.º 2 (vigor 1900-01-01) -/
def multa723 (decimosUC : Nat) : Bool := decide (5 ≤ decimosUC ∧ decimosUC ≤ 50)
/-- Original credit title within 10 days. Source: Lei 41/2013 [anexo] art. 724 n.º 5 (vigor 2026-12-01) -/
def envioOriginal : Nat := 10
/-- New requerimento after refusal. Source: Lei 41/2013 [anexo] art. 725 n.º 6 (vigor 2026-12-01) -/
def novoRequerimento : Nat := 10
/-- Source: Lei 41/2013 [anexo] art. 726 n.º 6 (vigor 1900-01-01) -/
def pagarOuOpor : Nat := 20
/-- Source: Lei 41/2013 [anexo] art. 728 n.º 1 (vigor 1900-01-01) -/
def embargos : Nat := 20
/-- Source: Lei 41/2013 [anexo] art. 732 n.º 2 (vigor 2020-01-01) -/
def contestacaoEmbargos : Nat := 20
/-- Source: Lei 41/2013 [anexo] art. 732 n.º 5 (vigor 2020-01-01) -/
def renovacaoInstancia696 : Nat := 30
/-- Embargos stopped > 30 days → execution resumes. Source: Lei 41/2013 [anexo] art. 733 n.º 3 (vigor 2020-01-01) -/
def paragemEmbargos : Nat := 30
/-- Spouse: separação de bens. Source: Lei 41/2013 [anexo] art. 740 n.º 1; art. 741 n.ºs 2, 6 (vigor 1900-01-01) -/
def separacao : Nat := 20
/-- Benefício da excussão: within the 728 n.º 1 period. Source: Lei 41/2013 [anexo] art. 745 n.º 1 (vigor 1900-01-01) -/
def excussao : Nat := embargos
/-- Source: Lei 41/2013 [anexo] art. 746 n.º 3 (vigor 1900-01-01) -/
def capitaoCaucao : Nat := 5
/-- 748 n.º 3: 10 days to indicate assets; 3-year look-back. Source: Lei 41/2013 [anexo] art. 748 n.º 3 (vigor 1900-01-01) -/
def indicar748 : Nat := 10
/-- Source: Lei 41/2013 [anexo] art. 749 n.ºs 1, 5 (vigor 1900-01-01) -/
def diligenciasPrevias : Nat := 20
def servicosInformacao : Nat := 10
/-- 3 months without assets, then 10 days. Source: Lei 41/2013 [anexo] art. 750 n.ºs 1–2, 4 (vigor 2026-12-01) -/
def semBensMeses : Nat := 3
def indicar750 : Nat := 10
def igcp : Nat := 5
/-- Notification of penhora when absent. Source: Lei 41/2013 [anexo] art. 753 n.º 4 (vigor 2020-01-01) -/
def notifPenhora : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 763 n.ºs 1, 4 (vigor 1900-01-01) (months) -/
def levantamentoMeses : Nat := 6
def substituicaoCredorMeses : Nat := 3
/-- Source: Lei 41/2013 [anexo] art. 773 n.º 3 (vigor 2019-09-16); 775 n.º 1; 776 n.º 1 (vigor 1900-01-01) -/
def declaracaoDevedor : Nat := 10
def contestacaoCredito : Nat := 10
def prestacaoExecutado : Nat := 15
/-- Bank: 2 dias úteis to report; AE 5 days to convert. Source: Lei 41/2013 [anexo] art. 780 n.ºs 8–9 (vigor 2013-09-01) -/
def bancoComunica : Nat := 2
def aePenhoraSaldo : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 785 n.º 1 (vigor 1900-01-01) -/
def oposicaoPenhora : Nat := 10
/-- Source: Lei 41/2013 [anexo] art. 786 n.ºs 8–9 (vigor 1900-01-01) -/
def citacaoConjuge : Nat := 5
def citacaoCredores : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 787 n.º 1 (vigor 1900-01-01) -/
def oposicaoConjuge : Nat := 20
/-- Source: Lei 41/2013 [anexo] art. 788 n.º 2 (vigor 1900-01-01) -/
def reclamacao : Nat := 15
/-- Source: Lei 41/2013 [anexo] art. 789 n.ºs 2–3 (vigor 1900-01-01) -/
def impugnacao : Nat := 15
/-- Source: Lei 41/2013 [anexo] art. 790 (vigor 1900-01-01) -/
def resposta : Nat := 10
/-- Source: Lei 41/2013 [anexo] art. 792 n.ºs 2, 7 (vigor 1900-01-01) -/
def pronunciaExecutado792 : Nat := 10
def certidaoPendencia : Nat := 20
def paragemAcao792 : Nat := 30
def certidaoDecisao : Nat := 15
/-- Source: Lei 41/2013 [anexo] art. 794 n.º 2 (vigor 1900-01-01) -/
def reclamacaoSustacao : Nat := 15
/-- Payment diligences within 3 months of the penhora; 797: 3 months after partial payment.
Source: Lei 41/2013 [anexo] art. 796 n.º 1; art. 797 (vigor 1900-01-01) -/
def pagamentoMeses : Nat := 3
/-- Source: Lei 41/2013 [anexo] art. 809 n.º 2; art. 810 n.º 3; art. 815 n.º 4 (vigor 1900-01-01) -/
def declaracao809 : Nat := 10
def incumprimento810 : Nat := 10
def deposito815 : Nat := 10
/-- Advertising antecedence. Source: Lei 41/2013 [anexo] art. 817 n.º 1 (vigor 1900-01-01) -/
def antecedenciaAnuncio : Nat := 10
/-- Proposals may be withdrawn only if the opening is postponed by more than 90 days.
Source: Lei 41/2013 [anexo] art. 820 n.º 4 (vigor 1900-01-01) -/
def podeRetirar (adiamento : Nat) : Bool := decide (adiamento > 90)
/-- Source: Lei 41/2013 [anexo] art. 824 n.º 2 (vigor 2026-12-01); 825 n.º 3 (vigor 1900-01-01) -/
def depositoPreco : Nat := 15
def preferenteTardio : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 834 n.º 4 (vigor 1900-01-01) -/
def leiloeiraDeposito : Nat := 5
/-- Source: Lei 41/2013 [anexo] art. 838 n.º 3; 840 n.º 2 (vigor 1900-01-01); 839 n.º 3 (vigor 2020-01-01) -/
def acaoComprador : Nat := 30
def restituicao : Nat := 30
/-- Source: Lei 41/2013 [anexo] art. 850 n.º 2 (vigor 1900-01-01) -/
def renovacaoCredor : Nat := 10
/-- Summary form. Source: Lei 41/2013 [anexo] art. 856 n.ºs 1–2 (vigor 1900-01-01) -/
def oposicaoSumaria : Nat := 20
def citacaoSumaria : Nat := 5

/-- **Finding**: the executado has half the time of his spouse, and of a summary-form executado, to
oppose the same penhora. -/
theorem oposicao_penhora_asymmetry :
    oposicaoPenhora < oposicaoConjuge ∧ oposicaoConjuge = oposicaoSumaria ∧
      2 * oposicaoPenhora = oposicaoSumaria := by decide

/-- Ordinary form: day (after the penhora) on which the reclamação deadline ends; `a` = AE delay in
notifying the absent executado (≤ 753 n.º 4), `c` = delay in citing creditors (≤ 786 n.º 9),
`s` = days of suspension of the parties' deadlines (CPC 138, férias).
Source: Lei 41/2013 [anexo] arts. 753 n.º 4, 785 n.º 1, 786 n.º 9, 788 n.º 2 -/
def fimReclamacaoOrd (a c s : Nat) : Nat := a + oposicaoPenhora + c + reclamacao + s

/-- Summary form. Source: Lei 41/2013 [anexo] arts. 856 n.ºs 1–2, 786 n.º 9, 788 n.º 2 -/
def fimReclamacaoSum (a c s : Nat) : Nat := a + oposicaoSumaria + c + reclamacao + s

theorem cadeia_bounds (a c s : Nat) (ha : a ≤ notifPenhora) (hc : c ≤ citacaoCredores) :
    fimReclamacaoOrd a c s ≤ 35 + s ∧ fimReclamacaoSum a c s ≤ 45 + s ∧
      fimReclamacaoSum a c s = fimReclamacaoOrd a c s + 10 := by
  simp only [fimReclamacaoOrd, fimReclamacaoSum, notifPenhora, citacaoCredores, oposicaoPenhora,
    oposicaoSumaria, reclamacao] at *
  omega

/-- 796 n.º 1: payment diligences "só depois de findo o prazo para a sua reclamação" and within 3
months (≥ 89 days) of the penhora. Window nonempty iff reclamação ends before day `w`. -/
def janela (fim w : Nat) : Bool := decide (fim < w)

/-- **Finding** (ordinary form): with AE on time, the 796 window survives any suspension < 54 days
(the longest férias, summer, are 47 days). -/
theorem ordinaria_window_safe (a c s : Nat) (ha : a ≤ 5) (hc : c ≤ 5) (hs : s ≤ 53) (w : Nat)
    (hw : 89 ≤ w) : janela (fimReclamacaoOrd a c s) w = true := by
  simp [janela, fimReclamacaoOrd, oposicaoPenhora, reclamacao]; omega

/-- **Finding** (summary form): a 47-day summer suspension of the parties' deadlines can push the
reclamação deadline past an 89-day window that runs uninterrupted. -/
theorem sumaria_window_can_fail :
    ∃ a c, a ≤ 5 ∧ c ≤ 5 ∧ janela (fimReclamacaoSum a c 47) 89 = false :=
  ⟨5, 5, by decide, by decide, by decide⟩

/-- … but never if the 3-month window is itself suspended by at least as much. -/
theorem sumaria_window_safe_if_suspended (a c s s' : Nat) (ha : a ≤ 5) (hc : c ≤ 5) (hs : s ≤ s')
    (w : Nat) (hw : 89 ≤ w) : janela (fimReclamacaoSum a c s) (w + s') = true := by
  simp [janela, fimReclamacaoSum, oposicaoSumaria, reclamacao]; omega

/-- Exact threshold in the ordinary form, worst case. -/
theorem ordinaria_threshold (s : Nat) : janela (fimReclamacaoOrd 5 5 s) 89 = true ↔ s < 54 := by
  simp [janela, fimReclamacaoOrd, oposicaoPenhora, reclamacao]; omega

/-- 763: a reclaiming creditor may replace a negligent exequente after 3 months; the executado may
ask for the penhora to be lifted after 6 months of inactivity. -/
def podeSubstituir (mesesInercia : Nat) (levantamentoRequerido : Bool) : Bool :=
  decide (mesesInercia ≥ substituicaoCredorMeses) && !levantamentoRequerido
def podeLevantar (mesesInercia : Nat) : Bool := decide (mesesInercia ≥ levantamentoMeses)

/-- Creditors always get a window to act before the debtor can lift the penhora. -/
theorem credor_antes_levantamento (m : Nat) (h : podeLevantar m = true) :
    ∃ m', m' < m ∧ podeSubstituir m' false = true ∧ podeLevantar m' = false :=
  ⟨3, by simp [podeLevantar, levantamentoMeses] at h; omega, by decide, by decide⟩

/-! ## 5. Reclamação and graduação (788, 796) -/

/-- What the penhora fell on, for 788 n.º 4. -/
inductive Objeto
  | parcial738 | rendimentoPeriodico | veiculo | movel (valor : Int) | dinheiro | deposito | outro
  deriving Repr

/-- Admissibility of a claim with general (movable or immovable) privilege. `credExeq`: the
exequente's credit; `uc`: unidade de conta; `consigOuDacao`: 788 n.º 4 c) request before creditors
are convened; `trabalhador`: workers' privilege (n.º 6).
Source: Lei 41/2013 [anexo] art. 788 n.ºs 4, 6 (vigor 1900-01-01) -/
def admitePrivGeral (o : Objeto) (credExeq uc : Int) (consigOuDacao trabalhador : Bool) : Bool :=
  trabalhador ||
  !((match o with
      | .parcial738 | .rendimentoPeriodico | .veiculo => true
      | .movel v => decide (v < 25 * uc)
      | _ => false) ||
    (decide (credExeq < 190 * uc) && (match o with | .dinheiro | .deposito => true | _ => false)) ||
    (decide (credExeq < 190 * uc) && consigOuDacao))

theorem trabalhador_sempre_admitido (o : Objeto) (x uc : Int) (c : Bool) :
    admitePrivGeral o x uc c true = true := by simp [admitePrivGeral]

/-- Direct private sale for goods below 4 UC. Source: Lei 41/2013 [anexo] art. 832 g) (vigor 1900-01-01) -/
def negociacaoParticularValor (v uc : Int) : Bool := decide (v < 4 * uc)

theorem negociacao4UC_implies_exclusao25UC (v x uc : Int) (huc : 0 ≤ uc)
    (h : negociacaoParticularValor v uc = true) :
    admitePrivGeral (.movel v) x uc false false = false := by
  simp [negociacaoParticularValor, admitePrivGeral] at *; omega

/-- 796 n.º 3. `Rm`: remainder of the proceeds after costs and creditors graduated before the
exequente; `g`: general-privilege claim (graduated before the exequente); `x`: exequente's credit.
Without the rule the privileged creditor takes `min g Rm`. -/
def priv0 (Rm g : Int) : Int := min g Rm
def exeq0 (Rm g x : Int) : Int := min x (Rm - priv0 Rm g)
/-- Target: 50 % of the exequente's credit, up to 250 UC.
Source: Lei 41/2013 [anexo] art. 796 n.º 3 (vigor 1900-01-01) -/
def alvo (x uc : Int) : Int := min (x / 2) (250 * uc)
def reducao (Rm g x uc : Int) : Int := max 0 (alvo x uc - exeq0 Rm g x)

/-- Reading A: "reduzida até 50 % do remanescente" = may be reduced *down to* half the remainder
(the privileged creditor keeps the odd cent). Source: Lei 41/2013 [anexo] art. 796 n.º 3 (vigor 1900-01-01) -/
def privA (Rm g x uc : Int) : Int := max (priv0 Rm g - reducao Rm g x uc) (min (priv0 Rm g) (Rm - Rm / 2))
/-- Reading B: reduced *by* at most half the remainder. -/
def privB (Rm g x uc : Int) : Int := max (priv0 Rm g - reducao Rm g x uc) (priv0 Rm g - Rm / 2)
def exeqA (Rm g x uc : Int) : Int := min x (Rm - privA Rm g x uc)
def exeqB (Rm g x uc : Int) : Int := min x (Rm - privB Rm g x uc)

theorem exeqA_ge_0 (Rm g x uc : Int) (hx : 0 ≤ x) (hu : 0 ≤ uc) :
    exeq0 Rm g x ≤ exeqA Rm g x uc := by
  simp only [exeqA, privA, reducao, alvo, exeq0, priv0]; omega

theorem exeqA_le_cap (Rm g x uc : Int) (hx : 0 ≤ x) (hu : 0 ≤ uc) :
    exeqA Rm g x uc ≤ max (exeq0 Rm g x) (alvo x uc) := by
  simp only [exeqA, privA, reducao, alvo, exeq0, priv0]; omega

theorem privA_floor (Rm g x uc : Int) :
    min (min g Rm) (Rm - Rm / 2) ≤ privA Rm g x uc ∧ privA Rm g x uc ≤ min g Rm ∧
      privA Rm g x uc + exeqA Rm g x uc ≤ Rm := by
  simp only [exeqA, privA, reducao, alvo, exeq0, priv0]; omega

/-- **Finding**: under reading A, a privileged creditor whose share was reduced still receives at
least as much as the exequente. -/
theorem graduacao_preservada_A (Rm g x uc : Int) (hR : 0 ≤ Rm)
    (h : privA Rm g x uc < priv0 Rm g) : exeqA Rm g x uc ≤ privA Rm g x uc := by
  simp only [exeqA, privA, reducao, alvo, exeq0, priv0] at *; omega

/-- **Finding**: under reading B the exequente can end up with more than the creditor graduated
before it (100 € vs 900 € of a 1 000 € remainder). -/
theorem graduacao_invertida_B :
    privB 100000 60000 1000000 10000 < priv0 100000 60000 ∧
      privB 100000 60000 1000000 10000 < exeqB 100000 60000 1000000 10000 ∧
      privA 100000 60000 1000000 10000 = 50000 := by decide

theorem readings_agree_if_absorbs (Rm g x uc : Int) (hR : 0 ≤ Rm) (hg : Rm ≤ g) :
    privA Rm g x uc = privB Rm g x uc := by
  simp only [privA, privB, priv0]; omega

/-- Exequente's receipt when cash/deposits were seized and a general-privilege creditor ranks first:
excluded below 190 UC (788 n.º 4 b)), otherwise reduced per 796 n.º 3 (reading A).
Source: Lei 41/2013 [anexo] art. 788 n.º 4 b); art. 796 n.º 3 (vigor 1900-01-01) -/
def exeqDinheiro (Rm g x uc : Int) : Int :=
  if admitePrivGeral .dinheiro x uc false false then exeqA Rm g x uc else min x Rm

/-- **Finding**: one cent more of claim at 190 UC costs the exequente about 95 UC. Stated for a
remainder `Rm` of exactly 190 UC (after costs and creditors ranked before the exequente) and a
general-privilege claim `g ≥ 190 UC` that absorbs it. -/
theorem cliff_190UC (uc g : Int) (hu : 1 ≤ uc) (hg : 190 * uc ≤ g) :
    exeqDinheiro (190 * uc) g (190 * uc - 1) uc = 190 * uc - 1 ∧
      exeqDinheiro (190 * uc) g (190 * uc) uc = 95 * uc := by
  have h1 : admitePrivGeral .dinheiro (190 * uc - 1) uc false false = false := by
    simp [admitePrivGeral]; omega
  have h2 : admitePrivGeral .dinheiro (190 * uc) uc false false = true := by
    simp [admitePrivGeral]
  simp only [exeqDinheiro, h1, h2]
  simp only [exeqA, privA, reducao, alvo, exeq0, priv0, if_true, Bool.false_eq_true, if_false]
  omega

/-! ## 6. Sale (811–845) -/

/-- Base value of immovables: the larger of the VPT (if assessed less than 6 years ago) and the
market value. Source: Lei 41/2013 [anexo] art. 812 n.º 3 (vigor 1900-01-01) -/
def valorBase (vpt mercado : Int) (recente : Bool) : Int := if recente then max vpt mercado else mercado

/-- Announced value = 85 % of base (10⁻⁵ cent). Source: Lei 41/2013 [anexo] art. 816 n.º 2 (vigor 1900-01-01) -/
def anunciado (base : Int) : Int := base * 85000

/-- A proposal is acceptable if not below the announced value, unless exequente, executado and all
secured creditors agree; same floor for adjudication offers (799 n.º 3).
Source: Lei 41/2013 [anexo] art. 821 n.º 3; art. 799 n.º 3 (vigor 1900-01-01) -/
def aceitavel (preco base : Int) (unanimidade : Bool) : Bool :=
  unanimidade || decide (anunciado base ≤ preco * 100000)

theorem recente_ge (vpt m : Int) : valorBase vpt m false ≤ valorBase vpt m true := by
  simp [valorBase]; omega

theorem minimo_mono (v v' m m' : Int) (r : Bool) (hv : v ≤ v') (hm : m ≤ m') :
    anunciado (valorBase v m r) ≤ anunciado (valorBase v' m' r) := by
  cases r <;> simp [valorBase, anunciado] <;> omega

/-- **Finding**: with a recent VPT, no bid at or below market value is acceptable (without
unanimity) iff 85 % of the VPT exceeds the market value. -/
theorem minimo_acima_mercado_iff (vpt m : Int) (hm : 0 ≤ m) :
    (∀ p, p ≤ m → aceitavel p (valorBase vpt m true) false = false) ↔ 100 * m < 85 * vpt := by
  simp only [aceitavel, valorBase, anunciado, Bool.false_or, decide_eq_false_iff_not, if_true]
  constructor
  · intro h; have := h m (Int.le_refl m); omega
  · intro h p hp; omega

/-- Caução: 5 % of the announced value (10⁻¹⁰ cent).
Source: Lei 41/2013 [anexo] art. 824 n.º 1 (vigor 2026-12-01) -/
def caucao (base : Int) : Int := anunciado base * 5000

theorem caucao_eq (b : Int) : caucao b = (b * 4250) * 100000 := by
  simp [caucao, anunciado]; omega

/-- 815 n.º 1: an exequente-buyer deposits the price minus what is not needed for creditors ranked
before him and does not exceed what he is entitled to receive.
Source: Lei 41/2013 [anexo] art. 815 n.º 1 (vigor 1900-01-01) -/
def dep815_1 (preco anteriores direito : Int) : Int := preco - min direito (max 0 (preco - anteriores))
/-- 815 n.º 2: before graduation, only the excess over the quantia exequenda.
Source: Lei 41/2013 [anexo] art. 815 n.º 2 (vigor 1900-01-01) -/
def dep815_2 (preco quantia : Int) : Int := max 0 (preco - quantia)

theorem dep815_covers_prior (p a d : Int) (hd : 0 ≤ d) :
    min p a ≤ dep815_1 p a d ∧ dep815_1 p a d ≤ p := by
  simp [dep815_1]; omega

/-- The n.º 4 top-up is never negative when the exequente's entitlement does not exceed the
quantia exequenda. -/
theorem dep815_2_le_1 (p a d q : Int) (hp : 0 ≤ p) (ha : 0 ≤ a) (hdq : d ≤ q) :
    dep815_2 p q ≤ dep815_1 p a d := by
  simp [dep815_1, dep815_2]; omega

/-- Commercial establishments above 500 UC: sealed bids on proposal.
Source: Lei 41/2013 [anexo] art. 829 n.º 1 (vigor 1900-01-01) -/
def estabelecimentoCartaFechada (v uc : Int) : Bool := decide (v > 500 * uc)

theorem thresholds_disjoint (v uc : Int) (hu : 0 ≤ uc) :
    ¬ (estabelecimentoCartaFechada v uc = true ∧ negociacaoParticularValor v uc = true) := by
  simp [estabelecimentoCartaFechada, negociacaoParticularValor]; omega

/-- Remidor exercising after the proponent's deposit pays 5 % more (10⁻⁵ cent).
Source: Lei 41/2013 [anexo] art. 843 n.º 2 (vigor 1900-01-01) -/
def precoRemicao (preco : Int) (depositoFeito : Bool) : Int :=
  if depositoFeito then preco * 105000 else preco * 100000

/-- Remição order: spouse, then descendants, then ascendants; nearer degree; higher price.
Source: Lei 41/2013 [anexo] art. 845 n.ºs 1–2 (vigor 1900-01-01); art. 842 (vigor 1900-01-01) -/
inductive Remidor | conjuge | descendente (grau : Nat) | ascendente (grau : Nat)
  deriving Repr

def Remidor.classe : Remidor → Nat | .conjuge => 0 | .descendente _ => 1 | .ascendente _ => 2
def Remidor.grau : Remidor → Nat | .conjuge => 0 | .descendente g => g | .ascendente g => g

/-- `prefere a b`: `a` (with offered price) strictly preferred to `b`. -/
def prefere (a b : Remidor × Int) : Prop :=
  a.1.classe < b.1.classe ∨ (a.1.classe = b.1.classe ∧ (a.1.grau < b.1.grau ∨
    (a.1.grau = b.1.grau ∧ a.2 > b.2)))

theorem remicao_trans (a b c : Remidor × Int) (h1 : prefere a b) (h2 : prefere b c) :
    prefere a c := by
  unfold prefere at *; omega

theorem conjuge_beats (p : Int) (r : Remidor) (q : Int) (h : r.classe ≠ 0) :
    prefere (.conjuge, p) (r, q) := by
  unfold prefere; simp [Remidor.classe] at *; omega

/-! ## 7. Instalments and global agreement (806–810) -/

/-- 808 n.º 1: missing an instalment makes all the following ones due at once.
Source: Lei 41/2013 [anexo] art. 808 n.º 1 (vigor 1900-01-01) -/
def vencimentoImediato (plano : List Int) (pagas : Nat) : Int := (plano.drop pagas).sum

theorem acceleration_total (plano : List Int) (k : Nat) :
    (plano.take k).sum + vencimentoImediato plano k = plano.sum := by
  unfold vencimentoImediato
  induction plano generalizing k with
  | nil => simp
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k => simp [List.sum_cons]; have := ih k; omega

/-- The exequente's answer to 809 n.º 2 (silence = desistência, n.º 3). -/
inductive Resposta809 | desiste | renova | silencio
  deriving DecidableEq, Repr

/-- (instalment plan survives, converted guarantee survives).
Source: Lei 41/2013 [anexo] art. 809 n.ºs 2–4 (vigor 1900-01-01); art. 807 n.º 1 (vigor 1900-01-01) -/
def efeito809 : Resposta809 → Bool × Bool
  | .desiste => (true, false)
  | .silencio => (true, false)
  | .renova => (false, true)

theorem acordo809_exclusive (r : Resposta809) :
    ¬ ((efeito809 r).1 = true ∧ (efeito809 r).2 = true) ∧
      ((efeito809 r).1 = true ∨ (efeito809 r).2 = true) := by
  cases r <;> decide

theorem silencio_eq_desiste : efeito809 .silencio = efeito809 .desiste := rfl

end Law.Processo.Executiva
