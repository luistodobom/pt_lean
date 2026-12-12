import Law.Common

/-!
# Regime Jurídico das Armas e Munições (Lei 5/2006) — classes, licences, crimes, coimas

## What is formalized (source: `Lei 5/2006 [decreto]`, the consolidated text in `data/dre.sqlite3`,
latest vigor 2019-08-23 / 2019-09-24 after Lei 50/2019; per-article vigor in each docstring)

* Art. 2.º n.º 1 f)–h), m), q), s), ag) (definitions used as thresholds: short/long firearm 30 cm /
  60 cm, air guns 5,5 mm / 24 J, recreational reproductions 1,3 J / 13 J, white weapons 10 cm).
* Art. 3.º n.ºs 1–9: the weapon classes A, B, B1, C, D, E, F, G; the class-A item list (n.º 2
  a)–aj)) and a decision procedure classifying a firearm configuration under n.º 2 b), p), ag), ah),
  ai), n.º 3 a)–b), n.º 4 a)–b), n.º 5 a), c), d), e), h), n.º 6 a)–d).
* Arts. 4.º–11.º (who may hold each class), art. 12.º (licence → classes), art. 19.º (licença
  especial), art. 19.º-A and arts. 11.º n.ºs 1, 3, 4, 10, 14.º–17.º (ages), art. 22.º (update
  courses), art. 23.º (medical certificate after 70; isentos at 65/70), art. 27.º (validity),
  art. 29.º and 99.º-A (lapse → coima → crime escalation), art. 32.º, 34.º, 35.º (holding limits).
* Crimes: art. 86.º n.º 1 a)–e), n.º 3 (+⅓ aggravation), n.º 4; art. 87.º n.ºs 1–3; art. 88.º;
  art. 89.º; art. 45.º n.º 2 (0,50 g/l) vs art. 88.º (1,2 g/l); accessory sanctions art. 90.º n.º 2,
  91.º n.º 2, 92.º n.º 2, 93.º n.º 2; legal persons art. 96.º n.ºs 2–4.
* Coimas: arts. 97.º, 97.º-A, 98.º, 99.º, 99.º-A, 100.º, 101.º, 102.º (22 frames), art. 103.º
  (×3 for legal persons), art. 104.º (attempt ½), art. 106.º n.º 4 (60/30/10 split).
* Licence cassation art. 108.º n.ºs 1, 3, 5 (grounds, 5-year bar, judicial-idoneity exception).
* General-part rules re-stated locally: Código Penal (`DL 48/1995`) arts. 41.º, 47.º n.º 1, 73.º
  n.º 1; RGCO (`DL 433/1982`) art. 17.º n.º 4; Código Civil (`DL 47344/1966`) art. 122.º.

Units: prison in *ticks* (1 tick = 1/60 month, so ⅓ and ⅕ of whole months are exact); fines in
days; coimas in integer cents (`Law.Cents`); blood alcohol in cg/l (0,50 g/l = 50); lengths in cm.

## FINDINGS (all proved below)
* `art12_vs_arts5to10_extra`, `art12_vs_arts5to10_missing`, `art19_vs_art12h`: the class-by-class
  authorizations of arts. 5.º–10.º n.º 2 and the licence table of art. 12.º n.º 1 disagree in
  exactly 7 (licence, class) pairs. Arts. 10.º n.º 2 b) lets B1, C and D licence holders hold class F
  although art. 12.º b)–d) does not cover F; art. 9.º n.º 2 b) refers to the (revoked, art. 12.º g)
  / art. 18.º) "licença de detenção de arma no domicílio"; conversely art. 12.º a)/h) give licence B
  and the licença especial class D (and licence B class B1) which arts. 6.º/8.º do not list.
  Art. 19.º n.º 1 limits the licença especial to classes B and B1, art. 12.º h) to B, B1, C, D, E, F.
* `maxDanger_never_B1`, `b1_inside_b`, `rimfire_pistol_B_and_C`, `smooth_short_barrel_A_and_C`,
  `bolt_rifle_11_A_and_C`: art. 3.º's classes overlap. Every B1 configuration (6,35 mm pistols,
  .32 revolvers) is also class B under n.º 3 a)/b) or, with a > 20-round magazine, class A
  (n.º 2 ag)), so under the reading "the most dangerous
  matching class wins" class B1 is *empty* (dead letter) — only a lex-specialis reading keeps n.º 4
  meaningful. Rimfire semi-automatic pistols are B (n.º 3 b)) and C (n.º 5 e)); smooth-bore long
  repeaters with barrel < 46 cm are A (n.º 2 p)) and C (n.º 5 c)); bolt-action rifles with an
  11-round magazine are A (n.º 2 ah), not restricted to semi-automatics) and C (n.º 5 a)).
  `classify_total`: every firearm configuration gets at least one class (no gap).
  Caveat (not modelled): art. 3.º n.º 5 i) itself places "armas de fogo longas semiautomáticas
  previstas na alínea ah) do n.º 2" with a removable magazine in class C, so an A/C overlap for
  ah) semi-automatics is expressly contemplated by the text; the bolt-action overlap
  (`bolt_rifle_11_A_and_C`) and the rimfire overlap are not covered by i).
* `ah_h_partition`, `ad_ag_aligned`, `ad_ah_aligned`: the capacity thresholds are coherent for
  centre-fire guns: n.º 5 h) ("carregador e câmara … mais de três mas menos de 12") and n.º 2 ah)
  ("mais de 11 munições sem recarga … carregador … mais de 10") partition long centre-fire
  semi-automatics with ≥ 3-round magazines exactly; a weapon is class A by ag)/ah) iff its magazine
  is class A by ad). `rimfire_ah_vs_ad`: for rimfire long guns they diverge (ah) has no ignition
  restriction, ad) and h) do): a rimfire semi-automatic with a 15-round magazine is class A (ah))
  and class C (n.º 5 e), h)) while its magazine is not class A.
* `airsoft_overlap`: a 6 mm gas-propelled recreational reproduction at 1 J is simultaneously an
  "arma de ar comprimido de aquisição condicionada" (art. 2.º g): calibre > 5,5 mm, any energy →
  class C, art. 3.º n.º 5 g)) and a "reprodução … para práticas recreativas" (art. 2.º ag) → class
  G, art. 3.º n.º 9 e)) — assuming gas-propelled reproductions are air guns under art. 2.º f); the
  proof is just the calibre limb of g). `airgun_partition`: g)/h) otherwise partition air guns exactly.
* `classA_below_classD`, `classA_coverage`: art. 3.º n.º 1 orders classes by danger, but the
  art. 86.º frame is not monotone in class: 17 of the 34 class-A items (knives, aerosols, silencers, magazines, muzzle
  brakes, buckshot cartridges, expanding ammunition …, and reproductions/convertible alarm weapons,
  which are only a coima under art. 97.º) are punished strictly less than any class D shotgun
  (86.º c), 1–5 years). `classes_BtoG_monotone` holds only weakly: B, B1, C, D share one frame.
  `aj_inversion` (reading R1; `aj_no_inversion_R2` shows it disappears if aj) is read as an
  "arma de fogo transformada ou modificada" under 86.º c)): a class-A automatic converted to fire blanks (n.º 2 aj)) is not in
  86.º c) ("ae) a ai)") and, as an "arma de alarme ou salva da classe A", is only a coima (97.º n.º 1,
  400–4000 €), whereas the converted class-B pistol (n.º 3 c)) is a crime (1–5 years).
* `fine_ratio_10`, `fine_ratio_88`: every alternative fine in arts. 86.º and 89.º is exactly 10 days
  per month of maximum prison — the conversion rate of art. 96.º n.º 3 — while art. 88.º gives 30.
  `exceeds_cp47`: 86.º c), d) and 89.º exceed the "em regra" 360-day fine ceiling of CP art. 47.º.
* `chain_86_87`: 87.º n.º 2 ≥ 87.º n.º 1 ≥ 86.º a) ≥ b) ≥ c) ≥ d) ≥ e) (total dominance chain).
  `att87_below_86a`: the special attenuation offered by 87.º n.º 3 (CP art. 73.º) brings trafficking
  (2–10 y) to 1 month – 6 y 8 m, strictly below mere unlicensed possession of the same automatic
  weapon (86.º a), 2–8 y); `att87_2_eq_max_86a`: aggravated trafficking attenuated keeps 86.º a)'s
  8-year maximum but its minimum falls to 9,6 months.
* `art89_displaced_iff`, `school_adds_nothing`: art. 89.º's subsidiarity clause displaces it exactly
  for unlicensed a)–c) items; for an unlicensed firearm of classes B–D carried into a school,
  stadium or demonstration the applicable maximum (5 years) is the same as at home — the place adds
  nothing (and 86.º n.º 3 cannot apply: carrying is an element of the offence).
* `interdiction_nonempty_iff`, `interdiction_nonempty_agg_iff` (∀ max; direct from the definition):
  art. 90.º n.º 2's interdiction frame [1 year, crime maximum] is empty for crimes whose maximum is
  < 12 months; with the 86.º n.º 3 +⅓ it is non-empty iff the unaggravated maximum is ≥ 9 months.
  `interdiction_own_crimes`: no crime of arts. 86.º–89.º is affected (88.º: frame [1 y, 1 y]); the
  gap only concerns other crimes reached by art. 90.º n.º 1.
* `negl_nonempty_iff`, `negl_degenerate_99_2`: art. 104.º n.º 1 makes negligence punishable without
  a separate frame, so RGCO art. 17.º n.º 4 halves the maximum only; the negligent frame [min, max/2]
  is non-empty iff max ≥ 2·min, and art. 99.º n.º 2 (500–1000 €) collapses to the single value
  500 €. `negl_within_attempt` (∀): the negligent frame always lies inside the attempt frame of
  art. 104.º n.º 2. `ops_commute` (∀): art. 103.º ×3 and art. 104.º n.º 2 ½ commute exactly.
* `coima_ratio_10`: 15 of the 22 coima frames have max = 10 × min; the exceptions are listed.
  `transmission_dominates`: 97.º-A ⊋ 97.º n.º 1 and 101.º n.º 3 ⊋ n.º 1, mirroring 87.º ⊋ 86.º.
* `alcohol_tier_mono` (∀): arts. 45.º n.º 2 / 98.º / 88.º n.º 1 give a monotone three-tier regime
  (< 0,50 lawful; 0,50–1,19 g/l coima; ≥ 1,2 g/l crime).
* `strict_reading_nonmonotone`, `inclusive_reading_monotone` (∀ ages): reading "maior de N anos"
  strictly (age > N) leaves 18-year-olds unable to buy recreational reproductions (art. 11.º n.ºs
  3–4) or to hunt with class D (arts. 15.º n.º 1 + 19.º-A) although 17- and 19-year-olds can; the
  inclusive reading (age ≥ N, i.e. completed N years, matching CC art. 122.º) is monotone.
* `medical_E2_matches_isentos`, `medical_T_quadruple`: art. 23.º n.º 4 "bianualmente" read as
  "every two years" coincides at every age ≠ 65 with the isentos' schedule of n.º 5; read literally
  ("twice a year") it imposes 4 certificates per 2 years versus 1.
* `b_licence_unbounded`: art. 32.º n.º 3 caps C/D firearms only for holders of licence C or D, so a
  licence-B holder (who may hold C and D, art. 12.º a)) has no numeric cap: the broader licence
  escapes the 25-firearm limit (likewise art. 35.º n.º 2's ammunition caps).
* `lapse_mono` (∀): the art. 29.º / 99.º-A / 86.º escalation after a licence lapses is monotone in
  time; `lapse_classF_never_crime`: for class F it never reaches a crime.
* `split_remainder` (∀ amounts): flooring the 60/30/10 split of art. 106.º n.º 4 loses at most 2 cents.

## Left out
* Arts. 2.º (most of the ~150 definitions), 30.º–31.º, 36.º–85.º (procedure, armeiros, carreiras,
  import/export, manifesto, fees) except the thresholds/deadlines used above; arts. 109.º–120.º
  (transitional), the annex (obsolete ammunition list).
* Arts. 18.º, 33.º, 79.º-A, 95.º-A, 116.º are revoked (Lei 50/2019 / Lei 12/2011) and are only used
  to show dangling references.
* Calibre lists are abstracted into a boolean (`b1cal`); "arma de fogo" vs "arma branca" status of
  class-A items is taken from the item text. The mapping of class-A items to art. 86.º alíneas is a
  modelling step (stated per item); n.º 2 aj) is formalized under three readings (R0–R2).
* Art. 3.º n.º 5 b), i), j), l) (g) is treated separately as air guns) and the conversion clauses n.º 3 c),
  n.º 4 c), n.º 6 e) are not part of the firearm decision procedure.
* The coima list deduplicates some identical frames of the same article (101.º n.ºs 2 and 9 under
  n.º 1, 100.º n.º 2, 102.º n.º 2) but not across articles; counts such as `coima_ratio_10`'s
  "15 of 22" depend on that choice.
* Concrete fine amounts per day of art. 96.º n.º 4 are applied only to frame endpoints.
-/

namespace Law.Armas

/-! ## Units and general-part rules -/

/-- Months in ticks (1 tick = 1/60 month). -/
def mo (n : Nat) : Nat := 60 * n
/-- Years in ticks. -/
def yr (n : Nat) : Nat := 720 * n
/-- Euros in cents. -/
def eur (n : Int) : Int := 100 * n

/-- Source: DL 48/1995 [corpo] art. 41 n.º 1 (vigor 2007-09-15)
"A pena de prisão tem, em regra, a duração mínima de 1 mês e a duração máxima de 20 anos." -/
def minPrison : Nat := mo 1
/-- Source: DL 48/1995 [corpo] art. 41 n.ºs 2–3 (vigor 2007-09-15)
"O limite máximo da pena de prisão é de 25 anos nos casos previstos na lei." -/
def absCap : Nat := yr 25
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15)
"sendo, em regra, o limite mínimo de 10 dias e o máximo de 360." -/
def fineMin : Nat := 10
/-- Source: DL 48/1995 [corpo] art. 47 n.º 1 (vigor 2007-09-15). -/
def fineMaxRule : Nat := 360

/-- A penalty frame: prison min/max in ticks, optional alternative fine (maximum days; the minimum
is CP art. 47.º's 10 days). -/
structure Frame where
  lo : Nat
  hi : Nat
  fine : Option Nat := none
  deriving DecidableEq, Repr

/-- No fine alternative is the most severe. -/
def fineGe : Option Nat → Option Nat → Bool
  | none, _ => true
  | some _, none => false
  | some a, some b => b ≤ a

/-- `q` dominates `b`. -/
def dominates (q b : Frame) : Bool := b.lo ≤ q.lo && b.hi ≤ q.hi && fineGe q.fine b.fine

/-- Strict dominance. -/
def sdom (q b : Frame) : Bool := dominates q b && q != b

/-! ## Crimes (arts. 86.º–89.º) -/

/-- Source: Lei 5/2006 [decreto] art. 86 n.º 1 a) (vigor 2019-08-23)
"Bens e tecnologias militares, arma biológica, … arma de fogo automática, arma com configuração para
uso militar … é punido com pena de prisão de 2 a 8 anos". -/
def f86a : Frame := ⟨yr 2, yr 8, none⟩
/-- Source: Lei 5/2006 [decreto] art. 86 n.º 1 b) (vigor 2019-08-23)
"Produtos ou substâncias … armas biológicas, armas químicas … é punido com pena de prisão de 2 a 5
anos". -/
def f86b : Frame := ⟨yr 2, yr 5, none⟩
/-- Source: Lei 5/2006 [decreto] art. 86 n.º 1 c) (vigor 2019-08-23)
"Arma das classes B, B1, C e D, … bem como as armas previstas nas alíneas ae) a ai) do n.º 2 do
artigo 3.º, é punido com pena de prisão de 1 a 5 anos ou com pena de multa até 600 dias". -/
def f86c : Frame := ⟨yr 1, yr 5, some 600⟩
/-- Source: Lei 5/2006 [decreto] art. 86 n.º 1 d) (vigor 2019-08-23)
"Arma branca dissimulada …, faca de abertura automática …, boxers, … aerossóis de defesa …, bem
assim as munições … constantes nas alíneas q) e r) do n.º 2 do artigo 3.º, é punido com pena de
prisão até 4 anos ou com pena de multa até 480 dias". -/
def f86d : Frame := ⟨minPrison, yr 4, some 480⟩
/-- Source: Lei 5/2006 [decreto] art. 86 n.º 1 e) (vigor 2019-08-23)
"Silenciador, moderador de som não homologado …, freio de boca …, carregador … bem como munições de
armas de fogo não constantes na alínea anterior, é punido com pena de prisão até 2 anos ou com pena
de multa até 240 dias." -/
def f86e : Frame := ⟨minPrison, yr 2, some 240⟩
/-- Source: Lei 5/2006 [decreto] art. 87 n.º 1 (vigor 2019-08-23)
"… é punido com uma pena de 2 a 10 anos de prisão." -/
def f87_1 : Frame := ⟨yr 2, yr 10, none⟩
/-- Source: Lei 5/2006 [decreto] art. 87 n.º 2 (vigor 2019-08-23)
"A pena referida no n.º 1 é de 4 a 12 anos de prisão se: a) … b) … c) …". -/
def f87_2 : Frame := ⟨yr 4, yr 12, none⟩
/-- Source: Lei 5/2006 [decreto] art. 88 n.º 1 (vigor 2009-06-05)
"… com uma taxa de álcool no sangue igual ou superior a 1,2 g/l é punido com pena de prisão até 1
ano ou com pena de multa até 360 dias." (n.º 2: "Na mesma pena incorre …"). -/
def f88 : Frame := ⟨minPrison, yr 1, some 360⟩
/-- Source: Lei 5/2006 [decreto] art. 89 (vigor 2019-08-23)
"… é punido com pena de prisão até 5 anos ou com pena de multa até 600 dias, se pena mais grave lhe
não couber por força de outra disposição legal." -/
def f89 : Frame := ⟨minPrison, yr 5, some 600⟩

/-- The crime catalogue. -/
def crimes : List (String × Frame) :=
  [("86.1.a", f86a), ("86.1.b", f86b), ("86.1.c", f86c), ("86.1.d", f86d), ("86.1.e", f86e),
   ("87.1", f87_1), ("87.2", f87_2), ("88", f88), ("89", f89)]

/-- Months of the maximum prison. -/
def hiMonths (f : Frame) : Nat := f.hi / 60

/-- Source: Lei 5/2006 [decreto] art. 96 n.º 3 (vigor 1900-01-01)
"Um mês de pena de prisão corresponde, para as entidades colectivas, a 10 dias de multa." -/
def lpDaysPerMonth : Nat := 10

/-- FINDING: all alternative fines of arts. 86.º and 89.º are exactly 10 days per month of
maximum prison (the art. 96.º n.º 3 rate). -/
theorem fine_ratio_10 :
    [f86c, f86d, f86e, f89].all (fun f => f.fine == some (lpDaysPerMonth * hiMonths f)) = true := by
  decide

/-- FINDING: art. 88.º's alternative fine is 30 days per month — three times the rate. -/
theorem fine_ratio_88 : f88.fine = some (3 * lpDaysPerMonth * hiMonths f88) := by decide

/-- FINDING: the alternative fines of 86.º c), d) and 89.º exceed CP art. 47.º n.º 1's
"em regra" 360-day maximum; 86.º e) and 88.º respect it. -/
theorem exceeds_cp47 :
    (crimes.filter (fun p => (p.2.fine.map (fun d => decide (d > fineMaxRule))).getD false)).map Prod.fst =
      ["86.1.c", "86.1.d", "89"] := by decide

/-- Every frame respects CP art. 41.º (min ≥ 1 month, max ≤ 20 years) and is well formed. -/
theorem crimes_wellformed :
    crimes.all (fun p => minPrison ≤ p.2.lo && p.2.lo < p.2.hi && p.2.hi ≤ yr 20) = true := by
  decide

/-- FINDING: a total dominance chain 87.º n.º 2 ≥ 87.º n.º 1 ≥ 86.º a) ≥ b) ≥ c) ≥ d) ≥ e), each
step strict. -/
theorem chain_86_87 :
    sdom f87_2 f87_1 && sdom f87_1 f86a && sdom f86a f86b && sdom f86b f86c &&
      sdom f86c f86d && sdom f86d f86e = true := by decide

/-- Trafficking dominates possession for every art. 86.º alínea (art. 87.º n.º 1 refers to "algum
dos comportamentos previstos no artigo anterior"). -/
theorem trafficking_dominates_all :
    [f86a, f86b, f86c, f86d, f86e].all (fun f => sdom f87_1 f) = true := by decide

/-! ### Aggravation (86.º n.º 3) and special attenuation (87.º n.º 3 → CP art. 73.º) -/

/-- Source: Lei 5/2006 [decreto] art. 86 n.º 3 (vigor 2019-08-23)
"As penas aplicáveis a crimes cometidos com arma são agravadas de um terço nos seus limites mínimo e
máximo, exceto se o porte ou uso de arma for elemento do respetivo tipo de crime …". -/
def agg3 (f : Frame) : Frame := ⟨f.lo * 4 / 3, f.hi * 4 / 3, f.fine.map (· * 4 / 3)⟩

/-- Special attenuation.
Source: DL 48/1995 [corpo] art. 73 n.º 1 a)–c) (vigor 2017-11-21)
"a) O limite máximo da pena de prisão é reduzido de um terço; b) O limite mínimo da pena de prisão é
reduzido a um quinto se for igual ou superior a 3 anos e ao mínimo legal se for inferior". -/
def att (f : Frame) : Frame :=
  ⟨if f.lo ≥ yr 3 then f.lo / 5 else minPrison, f.hi - f.hi / 3, f.fine.map (fun d => d - d / 3)⟩

theorem agg3_dominates (f : Frame) : dominates (agg3 f) f = true := by
  cases f with
  | mk lo hi fine =>
    cases fine <;> simp [agg3, dominates, fineGe] <;> omega

theorem agg3_mono (f g : Frame) (h1 : f.lo ≤ g.lo) (h2 : f.hi ≤ g.hi) :
    (agg3 f).lo ≤ (agg3 g).lo ∧ (agg3 f).hi ≤ (agg3 g).hi := by
  simp only [agg3]; omega

/-- The +⅓ breaches CP art. 41.º n.º 3's absolute 25-year cap iff the maximum exceeds 18 y 9 m. -/
theorem agg3_cap_iff (h : Nat) : h * 4 / 3 > absCap ↔ h > yr 18 + mo 9 := by
  simp only [absCap, yr, mo]; omega

theorem att_le (f : Frame) (hlo : minPrison ≤ f.lo) : (att f).lo ≤ f.lo ∧ (att f).hi ≤ f.hi := by
  simp only [att]; split <;> omega

/-- 87.º n.º 1 specially attenuated: 1 month – 6 years 8 months. -/
theorem att87_1 : att f87_1 = ⟨mo 1, yr 6 + mo 8, none⟩ := by decide
/-- 87.º n.º 2 specially attenuated: 9,6 months – 8 years. -/
theorem att87_2 : att f87_2 = ⟨576, yr 8, none⟩ ∧ 576 * 10 = mo 96 := by decide

/-- FINDING: the attenuated trafficking frame lies strictly below the possession frame of 86.º a)
in both limits. -/
theorem att87_below_86a : (att f87_1).lo < f86a.lo ∧ (att f87_1).hi < f86a.hi := by decide

/-- FINDING: attenuated aggravated trafficking keeps 86.º a)'s maximum but a lower minimum. -/
theorem att87_2_eq_max_86a : (att f87_2).hi = f86a.hi ∧ (att f87_2).lo < f86a.lo := by decide

/-! ### Art. 89.º subsidiarity -/

/-- Art. 89.º yields ("se pena mais grave lhe não couber") when the competing frame strictly
dominates it. -/
def art89Displaced (competing : Frame) : Bool := sdom competing f89

/-- FINDING: art. 89.º is displaced by 86.º a), b), c) and prevails over 86.º d), e). -/
theorem art89_displaced_iff :
    [f86a, f86b, f86c, f86d, f86e].map art89Displaced = [true, true, true, false, false] := by
  decide

/-- Maximum applicable for carrying an item in a prohibited place (art. 89.º) by someone who is also
unlicensed for it (art. 86.º alínea frame `f`): the graver of the two. -/
def placeMax (f : Frame) : Nat := if art89Displaced f then f.hi else max f.hi f89.hi

/-- FINDING: for an unlicensed class B–D firearm (86.º c)) the prohibited place adds nothing to the
maximum; for a knife (86.º d)) it lifts it from 4 to 5 years. -/
theorem school_adds_nothing : placeMax f86c = f86c.hi ∧ placeMax f86d = yr 5 ∧ f86d.hi = yr 4 := by
  decide

/-! ### Accessory sanctions -/

/-- Interdiction of arms (art. 90.º n.º 2): `[1 year, crime maximum]`.
Source: Lei 5/2006 [decreto] art. 90 n.º 2 (vigor 1900-01-01)
"O período de interdição tem o limite mínimo de um ano e o máximo igual ao limite superior da
moldura penal do crime em causa". -/
def interdiction (crimeHi : Nat) : Nat × Nat := (yr 1, crimeHi)

/-- The art. 90.º interdiction frame is non-empty iff the crime's maximum is ≥ 1 year. This is
immediate from the definition; its bite is for the *other* crimes of art. 90.º n.º 1 (those "em cuja
preparação ou execução tenha sido relevante a utilização … sobre a arma"), since every crime of this
law has a maximum ≥ 1 year (`interdiction_own_crimes`). -/
theorem interdiction_nonempty_iff (h : Nat) :
    (interdiction h).1 ≤ (interdiction h).2 ↔ h ≥ mo 12 := by
  simp [interdiction, yr, mo]

/-- For crimes committed with a weapon (86.º n.º 3, +⅓) it is non-empty iff the unaggravated
maximum is ≥ 9 months (floor arithmetic on ticks). -/
theorem interdiction_nonempty_agg_iff (h : Nat) :
    (interdiction (h * 4 / 3)).1 ≤ (interdiction (h * 4 / 3)).2 ↔ h ≥ mo 9 := by
  simp [interdiction, yr, mo]; omega

/-- For every crime of arts. 86.º–89.º the interdiction frame is non-empty (88.º is the boundary
case, maximum exactly 1 year). -/
theorem interdiction_own_crimes :
    crimes.all (fun p => decide ((interdiction p.2.hi).1 ≤ (interdiction p.2.hi).2)) = true ∧
      (interdiction f88.hi).1 = (interdiction f88.hi).2 := by decide

/-- Source: Lei 5/2006 [decreto] art. 91 n.º 2 (vigor 2013-07-29)
"duração mínima de um ano e máxima de oito anos nos casos relativos a estabelecimentos de ensino e a
duração mínima de três anos e máxima de oito anos nos restantes casos". -/
def interdLocal (school : Bool) : Nat × Nat := if school then (yr 1, yr 8) else (yr 3, yr 8)
/-- Source: Lei 5/2006 [decreto] art. 92 n.º 2 (vigor 2013-07-29)
"A interdição temporária tem a duração mínima de 1 ano e máxima de 10 anos". -/
def interdActivity : Nat × Nat := (yr 1, yr 10)
/-- Source: Lei 5/2006 [decreto] art. 93 n.º 2 (vigor 1900-01-01)
"A medida tem a duração mínima de 2 e máxima de 10 anos." -/
def securityMeasure : Nat × Nat := (yr 2, yr 10)

/-- The fixed accessory frames are well formed and within the 10-year maximum of 92.º/93.º. -/
theorem accessory_wellformed :
    [interdLocal true, interdLocal false, interdActivity, securityMeasure].all
      (fun p => p.1 < p.2 && p.2 ≤ yr 10) = true := by decide

/-! ### Legal persons (art. 96.º) -/

/-- Source: Lei 5/2006 [decreto] art. 96 n.º 2–3 (vigor 1900-01-01)
"Os limites mínimo e máximo da pena de multa aplicável às entidades colectivas … são determinados
tendo como referência a moldura abstracta da pena prevista para as pessoas singulares." "Um mês de
pena de prisão corresponde, para as entidades colectivas, a 10 dias de multa." -/
def lpDays (f : Frame) : Nat × Nat := (lpDaysPerMonth * (f.lo / 60), lpDaysPerMonth * (f.hi / 60))

/-- Source: Lei 5/2006 [decreto] art. 96 n.º 4 (vigor 1900-01-01)
"Cada dia de multa corresponde a uma quantia entre (euro) 25 e (euro) 5000." -/
def lpDayMin : Int := eur 25
/-- Source: Lei 5/2006 [decreto] art. 96 n.º 4 (vigor 1900-01-01). -/
def lpDayMax : Int := eur 5000

/-- For "até X anos" frames (minimum = CP's 1 month) the legal-person minimum is 10 days, exactly
CP art. 47.º n.º 1's general minimum — the conversion is coherent with the general part. -/
theorem lp_min_matches_cp47 (f : Frame) (h : f.lo = minPrison) : (lpDays f).1 = fineMin := by
  simp [lpDays, h, minPrison, mo, lpDaysPerMonth, fineMin]

theorem lp_mono (f g : Frame) (h1 : f.lo ≤ g.lo) (h2 : f.hi ≤ g.hi) :
    (lpDays f).1 ≤ (lpDays g).1 ∧ (lpDays f).2 ≤ (lpDays g).2 := by
  simp only [lpDays, lpDaysPerMonth]
  constructor
  · exact Nat.mul_le_mul_left _ (Nat.div_le_div_right h1)
  · exact Nat.mul_le_mul_left _ (Nat.div_le_div_right h2)

/-- 86.º a) for a legal person: 240–960 days, i.e. 6 000 € – 4 800 000 €. -/
theorem lp_86a : lpDays f86a = (240, 960) ∧ 240 * lpDayMin = eur 6000 ∧
    960 * lpDayMax = eur 4800000 := by decide

/-! ## Classes and licences (arts. 3.º–12.º, 19.º) -/

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 1 (vigor 2019-08-23)
"As armas e as munições são classificadas nas classes A, B, B1, C, D, E, F e G, de acordo com o grau
de perigosidade, o fim a que se destinam e a sua utilização." -/
inductive WClass | A | B | B1 | C | D | E | F | G
  deriving DecidableEq, Repr

def WClass.all : List WClass := [.A, .B, .B1, .C, .D, .E, .F, .G]

/-- Licence types. `Dom` is the "licença de detenção de arma no domicílio" (art. 12.º n.º 1 g)
"(Revogada.)", art. 18.º revoked by Lei 50/2019, vigor 2019-09-24), still referred to by
arts. 9.º n.º 2 b), 27.º n.º 5 and 108.º n.º 1 m). -/
inductive Lic | B | B1 | C | D | E | F | Esp | Dom
  deriving DecidableEq, Repr

def Lic.all : List Lic := [.B, .B1, .C, .D, .E, .F, .Esp, .Dom]

/-- Source: Lei 5/2006 [decreto] art. 12 n.º 1 a)–h) (vigor 2019-08-23)
"a) Licença B, para o uso e porte de armas das classes B, B1, C, D, E e F; b) Licença B1, … das classes
B1 e E; c) Licença C, … das classes C, D e E; d) Licença D, … das classes D e E; e) Licença E, … da
classe E; f) Licença F, … da classe F; g) (Revogada.) h) Licença especial … das classes B, B1, C, D,
E e F." -/
def art12 : Lic → WClass → Bool
  | .B, c => c ∈ [.B, .B1, .C, .D, .E, .F]
  | .B1, c => c ∈ [.B1, .E]
  | .C, c => c ∈ [.C, .D, .E]
  | .D, c => c ∈ [.D, .E]
  | .E, c => c == .E
  | .F, c => c == .F
  | .Esp, c => c ∈ [.B, .B1, .C, .D, .E, .F]
  | .Dom, _ => false

/-- Licence holders listed in the class articles.
Source: Lei 5/2006 [decreto] art. 5 n.º 3 b)–c) (vigor 2019-08-23) "Aos titulares da licença B; Aos
titulares de licença especial"; art. 6 n.º 2 a)–b) (B1: "licença … da classe B1", "licença
especial"); art. 7 n.º 2 a)–b) (C: "licença … da classe C", "licença … da classe B, licença
especial"); art. 8 n.º 2 a) (vigor 2019-08-23) (D: "Aos titulares de licença de uso e porte de
arma das classes C ou D"); art. 9 n.º 2 a)–b) (E: "classe E", "classes B, B1, C e D, licença de
detenção de arma no domicílio e licença especial"); art. 10 n.º 2 a)–b) (F: "classe F", "classes B,
B1, C, D e licença especial"). Class A: art. 4 n.º 1 (prohibited); G: art. 11 (no licence). -/
def classArts : Lic → WClass → Bool
  | l, .B => l ∈ [.B, .Esp]
  | l, .B1 => l ∈ [.B1, .Esp]
  | l, .C => l ∈ [.C, .B, .Esp]
  | l, .D => l ∈ [.C, .D]
  | l, .E => l ∈ [.E, .B, .B1, .C, .D, .Dom, .Esp]
  | l, .F => l ∈ [.F, .B, .B1, .C, .D, .Esp]
  | _, _ => false

def pairs : List (Lic × WClass) := Lic.all.flatMap fun l => WClass.all.map fun c => (l, c)

/-- FINDING: pairs authorized by arts. 5.º–10.º but not covered by art. 12.º. -/
theorem art12_vs_arts5to10_extra :
    pairs.filter (fun p => classArts p.1 p.2 && !art12 p.1 p.2) =
      [(.B1, .F), (.C, .F), (.D, .F), (.Dom, .E)] := by decide

/-- FINDING: pairs covered by art. 12.º but not listed in arts. 5.º–10.º. -/
theorem art12_vs_arts5to10_missing :
    pairs.filter (fun p => art12 p.1 p.2 && !classArts p.1 p.2) =
      [(.B, .B1), (.B, .D), (.Esp, .D)] := by decide

/-- Source: Lei 5/2006 [decreto] art. 19 n.º 1 (vigor 2011-05-02)
"Podem ser concedidas licenças especiais para o uso e porte de arma das classes B e B1 …". -/
def art19 (c : WClass) : Bool := c ∈ [.B, .B1]

/-- FINDING: art. 19.º n.º 1 and art. 12.º n.º 1 h) disagree on classes C, D, E, F. -/
theorem art19_vs_art12h :
    WClass.all.filter (fun c => art12 .Esp c != art19 c) = [.C, .D, .E, .F] := by decide

/-- Licence coverage inclusion per art. 12.º. -/
def covers (l1 l2 : Lic) : Bool := WClass.all.all fun c => !art12 l2 c || art12 l1 c

/-- Art. 12.º's licences form the lattice B = especial ⊇ C ⊇ D ⊇ E, B ⊇ B1 ⊇ E, B ⊇ F, with F
incomparable to B1, C, D, E. -/
theorem art12_lattice :
    covers .B .Esp && covers .Esp .B && covers .B .C && covers .C .D && covers .D .E &&
      covers .B .B1 && covers .B1 .E && covers .B .F &&
      [Lic.B1, .C, .D, .E].all (fun l => !covers l .F && !covers .F l) &&
      !covers .C .B1 && !covers .B1 .C = true := by decide

/-- Source: Lei 5/2006 [decreto] art. 27 n.ºs 3–5 (vigor 2019-08-23)
"3 - As licenças … das classes B, B1, C e D e a licença especial … são válidas por um período de
cinco anos. 4 - … das classes E e F são válidas por um período de cinco anos. 5 - As licenças de
detenção de arma no domicílio são válidas por um período de 10 anos." -/
def validityYears : Lic → Nat
  | .Dom => 10
  | _ => 5

/-- The only licence with a 10-year validity (art. 27.º n.º 5) is the one that can no longer be
granted (art. 12.º g) and art. 18.º revoked): every grantable licence is valid 5 years. -/
theorem validity_dangling :
    ((Lic.all.filter (fun l => WClass.all.any (art12 l))).all (fun l => validityYears l == 5)) = true ∧
      validityYears .Dom = 10 ∧ WClass.all.all (fun c => !art12 .Dom c) := by decide

/-- Update courses. Source: Lei 5/2006 [decreto] art. 22 n.ºs 1–2 (vigor 2019-08-23)
"1 - Os titulares de licença B1 devem submeter-se, em cada cinco anos, a um curso de atualização …
2 - Os titulares de licenças C e D devem submeter-se, em cada 10 anos …". -/
def updatePeriod : Lic → Option Nat
  | .B1 => some 5
  | .C | .D => some 10
  | _ => none

/-- Course due at the k-th renewal (year `5k`, art. 27.º n.º 3; art. 28.º n.º 2). -/
def courseAtRenewal (l : Lic) (k : Nat) : Bool :=
  match updatePeriod l with
  | some p => (validityYears l * k) % p == 0
  | none => false

/-- B1 holders need the update course at every renewal; C/D holders exactly at even renewals. -/
theorem course_schedule (k : Nat) :
    courseAtRenewal .B1 k = true ∧ (courseAtRenewal .C k = true ↔ k % 2 = 0) := by
  simp [courseAtRenewal, updatePeriod, validityYears]; omega

/-! ## Class-A items and the art. 86.º/97.º sanction they attract -/

/-- Art. 3.º n.º 2 alíneas (d) split into firearm / white weapon). -/
inductive AItem
  | a | b | c | dFogo | dBranca | e | f | g | h | i | j | l | m | n | o | p | q | r | s | t | u
  | v | x | z | aa | ab | ac | ad | ae | af | ag | ah | ai | aj
  deriving DecidableEq, Repr

def AItem.all : List AItem :=
  [.a, .b, .c, .dFogo, .dBranca, .e, .f, .g, .h, .i, .j, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u,
   .v, .x, .z, .aa, .ab, .ac, .ad, .ae, .af, .ag, .ah, .ai, .aj]

/-- A sanction: crime frame or coima (euros). -/
inductive Sanction
  | crime (f : Frame)
  | coima (lo hi : Int)
  | none
  deriving DecidableEq, Repr

/-- Source: Lei 5/2006 [decreto] art. 97 n.º 1 (vigor 2019-08-23)
"… reprodução de arma de fogo, arma de alarme ou salva da classe A, munições de salva ou alarme, ou
armas das classes E, F e G … é punido com coima de 400 (euro) a 4000 (euro)." -/
def c97_1 : Sanction := .coima 400 4000

/-- Readings of art. 3.º n.º 2 aj) (firearm of n.º 2 converted to fire blanks / irritants): R0 —
not covered by art. 86.º or 97.º; R1 — an "arma de alarme ou salva da classe A" (art. 97.º n.º 1);
R2 — an "arma de fogo transformada ou modificada" (art. 86.º n.º 1 c), cf. art. 3.º n.º 2 l)), so a
1–5 year crime like the converted class-B pistol. -/
inductive AjReading | R0 | R1 | R2
  deriving DecidableEq

/-- Sanction for unlicensed possession of a class-A item (modelling map, per item text).
Source: Lei 5/2006 [decreto] art. 86 n.º 1 a)–e) (vigor 2019-08-23); art. 97 n.º 1 (vigor
2019-08-23); art. 3 n.º 2 (vigor 2019-08-23). t) is included only "que sejam incluídas na Lista
Militar Comum" → "bens e tecnologias militares" (86.º a)). -/
def aSanction (rd : AjReading) : AItem → Sanction
  | .a | .b | .c | .t | .u | .aa => .crime f86a
  | .dFogo | .l | .m | .o | .p | .ae | .af | .ag | .ah | .ai => .crime f86c
  | .dBranca | .e | .f | .g | .h | .i | .j | .q | .r | .ab => .crime f86d
  | .s | .v | .z | .ac | .ad => .crime f86e
  | .n | .x => c97_1
  | .aj => match rd with
    | .R0 => .none
    | .R1 => c97_1
    | .R2 => .crime f86c

/-- Sanction for unlicensed possession of a weapon of classes B–G.
Source: Lei 5/2006 [decreto] art. 86 n.º 1 c) (vigor 2019-08-23) "Arma das classes B, B1, C e D";
art. 97 n.º 1 (vigor 2019-08-23) "armas das classes E, F e G". -/
def classSanction : WClass → Sanction
  | .B | .B1 | .C | .D => .crime f86c
  | .E | .F | .G => c97_1
  | .A => .none

/-- Strictly milder: any coima is milder than any crime; crimes by strict dominance. -/
def milder : Sanction → Sanction → Bool
  | .coima _ _, .crime _ => true
  | .crime f, .crime g => sdom g f
  | .coima a b, .coima c d => decide (a ≤ c ∧ b ≤ d ∧ (a, b) ≠ (c, d))
  | _, _ => false

/-- Weakly milder. -/
def milderEq (s t : Sanction) : Bool := s == t || milder s t

/-- FINDING: 17 of the 34 modelled class-A items are punished strictly less than a class D shotgun
(reading R0 of aj); item mapping per `aSanction`). -/
theorem classA_below_classD :
    AItem.all.filter (fun it => milder (aSanction .R0 it) (classSanction .D)) =
      [.dBranca, .e, .f, .g, .h, .i, .j, .n, .q, .r, .s, .v, .x, .z, .ab, .ac, .ad] ∧
    (AItem.all.filter (fun it => milder (aSanction .R0 it) (classSanction .D))).length = 17 := by
  decide

/-- Under reading R0 only aj) is unsanctioned; under R1 none is. -/
theorem classA_coverage :
    AItem.all.filter (fun it => aSanction .R0 it == .none) = [.aj] ∧
      AItem.all.all (fun it => aSanction .R1 it != .none) = true := by decide

/-- FINDING (reading R1): converting a class-A firearm to fire blanks (aj)) yields a coima, while
the converted class-B pistol (art. 3.º n.º 3 c), "arma da classe B") remains a 1–5 year crime. -/
theorem aj_inversion : milder (aSanction .R1 .aj) (classSanction .B) = true := by decide

/-- The inversion is reading-dependent: under R2 (aj) as a "transformed or modified firearm",
86.º n.º 1 c)) the converted class-A and class-B firearms get the same frame. -/
theorem aj_no_inversion_R2 : aSanction .R2 .aj = classSanction .B := by decide

/-- FINDING: along the art. 3.º n.º 1 order B, B1, C, D, E, F, G the sanction is only weakly
monotone (B…D share 86.º c); E…G share 97.º n.º 1). -/
theorem classes_BtoG_monotone :
    let o := [WClass.B, .B1, .C, .D, .E, .F, .G]
    (o.zip o.tail).all (fun p => milderEq (classSanction p.2) (classSanction p.1)) &&
      (o.zip o.tail).filter (fun p => milder (classSanction p.2) (classSanction p.1)) ==
        [(.D, .E)] = true := by decide

/-! ## Firearm classification decision procedure (art. 3.º n.ºs 2–6) -/

inductive Action | auto | semi | rep | single
  deriving DecidableEq, Repr

/-- A firearm configuration. `mag` = magazine/depósito capacity (the chamber adds one round);
`b1cal` = calibre listed in art. 3.º n.º 4 a)/b); `foldable` = reducible below 60 cm by a folding,
telescopic or tool-less removable stock (n.º 2 ai)); `smoothAmmo` = rifled but "unicamente aptas a
disparar munições próprias do cano de alma lisa" (n.º 6 b)). -/
structure Gun where
  action : Action
  rifled : Bool
  rimfire : Bool
  barrel : Nat
  total : Nat
  mag : Nat
  b1cal : Bool
  foldable : Bool
  smoothAmmo : Bool
  deriving DecidableEq, Repr

/-- Source: Lei 5/2006 [decreto] art. 2 n.º 1 q) (vigor 2019-08-23)
"«Arma de fogo curta» a arma de fogo cujo cano não exceda 30 cm ou cujo comprimento total não exceda
60 cm"; s) "«Arma de fogo longa» qualquer arma de fogo com exclusão das armas de fogo curtas". -/
def Gun.short (g : Gun) : Bool := g.barrel ≤ 30 || g.total ≤ 60

def Gun.semiOrRep (g : Gun) : Bool := g.action == .semi || g.action == .rep

/-- The ag) clause. Class A clauses. Source: Lei 5/2006 [decreto] art. 3 n.º 2 (vigor 2019-08-23)
"b) As armas de fogo automáticas; p) As espingardas cujo comprimento de cano seja inferior a 46 cm;
ag) As armas de fogo curtas semiautomáticas de percussão central que permitam disparar mais de 21
munições sem recarga, se … um carregador com capacidade para mais de 20 munições estiver inserido;
ah) As armas de fogo longas que permitam disparar mais de 11 munições sem recarga, com … carregador
com capacidade para mais de 10 munições …; ai) Armas de fogo longas suscetíveis de serem reduzidas a
um comprimento inferior a 60 cm …". Espingarda = long smooth-bore (art. 2 n.º 1 ar)). -/
def clA_ag (g : Gun) : Bool := g.short && g.action == .semi && !g.rimfire && g.mag + 1 > 21 && g.mag > 20
/-- The ah) clause alone (see `clA`). -/
def clA_ah (g : Gun) : Bool := !g.short && g.mag + 1 > 11 && g.mag > 10
/-- Class A (clauses b), p), ag), ah), ai)). -/
def clA (g : Gun) : Bool :=
  g.action == .auto || (!g.short && !g.rifled && g.barrel < 46) || clA_ag g || clA_ah g ||
  (!g.short && g.foldable)

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 3 a)–b) (vigor 2019-08-23)
"a) As armas de fogo curtas de repetição; b) As armas de fogo curtas semiautomáticas não constantes na
alínea ag) do número anterior". -/
def clB (g : Gun) : Bool :=
  (g.short && g.action == .rep) || (g.short && g.action == .semi && !clA_ag g)

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 4 a)–b) (vigor 2019-08-23)
"a) As pistolas semiautomáticas com os calibres denominados 6,35 mm Browning …; b) Os revólveres com
os calibres denominados .32 S & W …". (Pistol/revolver = short, art. 2 n.º 1 az), aad).) -/
def clB1 (g : Gun) : Bool := g.short && g.b1cal && (g.action == .semi || g.action == .rep)

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 5 a), c), d), e), h) (vigor 2019-08-23)
"a) As armas de fogo longas semiautomáticas, de repetição ou de tiro a tiro, de cano de alma
estriada; c) As armas de fogo longas semiautomáticas ou de repetição, de cano de alma lisa, em que este
não exceda 60 cm; d) As armas de fogo curtas de tiro a tiro unicamente aptas a disparar munições de
percussão central; e) As armas de fogo unicamente aptas a disparar munições de percussão anelar;
h) As armas de fogo longas semiautomáticas cujo carregador e cuja câmara possam conter mais de três
munições, no caso de … percussão anelar, e mais de três mas menos de 12 munições no caso de …
percussão central". -/
def clC (g : Gun) : Bool :=
  (!g.short && g.rifled && g.action != .auto) ||
  (!g.short && !g.rifled && g.semiOrRep && g.barrel ≤ 60) ||
  (g.short && g.action == .single && !g.rimfire) ||
  g.rimfire ||
  (!g.short && g.action == .semi &&
    ((g.rimfire && g.mag + 1 > 3) || (!g.rimfire && g.mag + 1 > 3 && g.mag + 1 < 12)))

/-- The n.º 5 h) clause alone. -/
def clC_h (g : Gun) : Bool :=
  !g.short && g.action == .semi &&
    ((g.rimfire && g.mag + 1 > 3) || (!g.rimfire && g.mag + 1 > 3 && g.mag + 1 < 12))

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 6 a)–d) (vigor 2019-08-23)
"a) As armas de fogo longas semiautomáticas ou de repetição, de cano de alma lisa com um comprimento
superior a 60 cm; b) As armas de fogo longas … de cano de alma estriada com um comprimento superior a
60 cm, unicamente aptas a disparar munições próprias do cano de alma lisa; c) As armas de fogo longas de
tiro a tiro de cano de alma lisa; d) As armas de fogo longas semiautomáticas não incluídas nos n.os 2
a 5". -/
def clD (g : Gun) : Bool :=
  (!g.short && !g.rifled && g.semiOrRep && g.barrel > 60) ||
  (!g.short && g.rifled && g.action != .auto && g.barrel > 60 && g.smoothAmmo) ||
  (!g.short && !g.rifled && g.action == .single) ||
  (!g.short && g.action == .semi && !clA g && !clB g && !clB1 g && !clC g)

/-- All classes matching a configuration, in art. 3.º n.º 1 order. -/
def classes (g : Gun) : List WClass :=
  [(WClass.A, clA g), (.B, clB g), (.B1, clB1 g), (.C, clC g), (.D, clD g)].filterMap
    fun p => if p.2 then some p.1 else none

/-- Reading "the most dangerous matching class wins" (first in art. 3.º n.º 1 order). -/
def maxDanger (g : Gun) : Option WClass := (classes g).head?

/-- FINDING: no firearm configuration escapes classification. -/
theorem classify_total (g : Gun) : clA g || clB g || clC g || clD g = true := by
  cases g with
  | mk act rif rim bar tot mag b1 fo sm =>
    cases act <;> cases rif <;> cases rim <;>
      simp [clA, clB, clC, clD, clA_ag, Gun.short, Gun.semiOrRep] <;> omega

/-- FINDING: every B1 configuration is also class B (n.º 3 a)/b)) or class A. -/
theorem b1_inside_b (g : Gun) (h : clB1 g = true) : clB g = true ∨ clA g = true := by
  cases hag : clA_ag g
  · left
    simp only [clB1, Bool.and_eq_true, Bool.or_eq_true] at h
    simp [clB, hag, h.1.1]
    rcases h.2 with h2 | h2 <;> simp_all
  · right; simp [clA, hag]

/-- FINDING: under the "most dangerous class wins" reading class B1 is empty. -/
theorem maxDanger_never_B1 (g : Gun) : maxDanger g ≠ some .B1 := by
  intro hm
  have key := b1_inside_b g
  cases hA : clA g <;> cases hB : clB g <;> cases hb1 : clB1 g <;> cases hC : clC g <;>
    cases hD : clD g <;> simp_all [maxDanger, classes]

/-- FINDING: rimfire semi-automatic pistols are both B (n.º 3 b)) and C (n.º 5 e)). -/
theorem rimfire_pistol_B_and_C (g : Gun) (hs : g.short = true) (ha : g.action = .semi)
    (hr : g.rimfire = true) : clB g = true ∧ clC g = true := by
  cases g; simp_all [clB, clC, clA_ag]

/-- FINDING: smooth-bore long repeaters/semi-automatics with barrel < 46 cm are A (p)) and C (c)). -/
theorem smooth_short_barrel_A_and_C (g : Gun) (hl : g.short = false) (hs : g.rifled = false)
    (ha : g.semiOrRep = true) (hb : g.barrel < 46) : clA g = true ∧ clC g = true := by
  cases g; simp_all [clA, clC]; omega

/-- FINDING: bolt-action (repetição) rifles with an 11-round magazine are A (ah)) and C (a)). -/
theorem bolt_rifle_11_A_and_C :
    let g : Gun := ⟨.rep, true, false, 60, 110, 11, false, false, false⟩
    clA g = true ∧ clC g = true := by decide

/-- FINDING: n.º 5 h) and n.º 2 ah) partition long centre-fire semi-automatics with ≥ 3-round
magazines exactly (no overlap, no gap). -/
theorem ah_h_partition (g : Gun) (hl : g.short = false) (ha : g.action = .semi)
    (hr : g.rimfire = false) (hm : g.mag ≥ 3) : (clC_h g = true) ≠ (clA_ah g = true) := by
  cases g; simp_all [clC_h, clA_ah]; omega

/-- Source: Lei 5/2006 [decreto] art. 3 n.º 2 ad) (vigor 2019-08-23)
"Os carregadores aptos a serem acoplados nas armas de fogo semiautomáticas ou … de repetição, de
percussão central, com capacidade para mais de 20 munições no caso das armas de fogo curtas ou
capacidade para mais de 10 munições, no caso de armas de fogo longas". -/
def magA (short rimfire : Bool) (m : Nat) : Bool :=
  !rimfire && (if short then m > 20 else m > 10)

/-- FINDING: a short centre-fire semi-automatic is class A by ag) iff its magazine is class A by ad). -/
theorem ad_ag_aligned (g : Gun) (hs : g.short = true) (ha : g.action = .semi)
    (hr : g.rimfire = false) : clA_ag g = magA true false g.mag := by
  cases g; simp_all [clA_ag, magA]; omega

/-- FINDING: same alignment for long centre-fire guns, ah) vs ad). -/
theorem ad_ah_aligned (g : Gun) (hs : g.short = false) (hr : g.rimfire = false) :
    clA_ah g = magA false false g.mag := by
  cases g; simp_all [clA_ah, magA]; omega

/-- FINDING: for rimfire long semi-automatics ah) and ad)/h) diverge. -/
theorem rimfire_ah_vs_ad :
    let g : Gun := ⟨.semi, true, true, 50, 100, 15, false, false, false⟩
    clA_ah g = true ∧ clC_h g = true ∧ clC g = true ∧ magA false true 15 = false := by decide

/-! ### Air guns and reproductions (art. 2.º n.º 1 g), h), ag)) -/

/-- Source: Lei 5/2006 [decreto] art. 2 n.º 1 g) (vigor 2019-08-23)
"«Arma de ar comprimido de aquisição condicionada» a arma de ar comprimido capaz de propulsar
projéteis de calibre superior a 5,5 mm e as de qualquer calibre … cuja energia cinética … seja igual ou
superior a 24 J". Calibre in 0,1 mm, energy in 0,1 J. -/
def airCond (cal en : Nat) : Bool := cal > 55 || en ≥ 240
/-- Source: Lei 5/2006 [decreto] art. 2 n.º 1 h) (vigor 2019-08-23)
"«Arma de ar comprimido de aquisição livre» a arma de ar comprimido, de calibre até 5,5 mm, … cuja
energia cinética … seja inferior a 24 J". -/
def airFree (cal en : Nat) : Bool := cal ≤ 55 && en < 240
/-- Source: Lei 5/2006 [decreto] art. 2 n.º 1 ag) (vigor 2019-08-23)
"… apto unicamente a disparar esfera não metálica cuja energia à saída da boca do cano não seja
superior a 1,3 J para calibres inferiores ou iguais a 6 mm … ou a 13 J para outros calibres". -/
def reproduction (cal en : Nat) : Bool := if cal ≤ 60 then en ≤ 13 else en ≤ 130

/-- `airgun_partition`: g) and h) partition all air guns. -/
theorem airgun_partition (cal en : Nat) : airCond cal en = !airFree cal en := by
  rw [Bool.eq_iff_iff]; simp [airCond, airFree]

/-- FINDING: a 6 mm gas-propelled reproduction at 1 J (or a 17 mm paintball-type device at 10 J)
is both an air gun "de aquisição condicionada" (class C, art. 3.º n.º 5 g)) and a recreational
reproduction (class G, art. 3.º n.º 9 e)); every gas-propelled reproduction above 5,5 mm is.
Modelling premise (not formalized): a gas-propelled recreational reproduction is an "arma de ar
comprimido" in the sense of art. 2.º n.º 1 f) ("acionada por ar ou outro gás comprimido"). Given
that premise the proof uses only the calibre limb of g); the hypothesis `_hr` only fixes the
domain. A lex-specialis reading of ag) would dissolve the overlap. -/
theorem airsoft_overlap (cal en : Nat) (h : 55 < cal) (_hr : reproduction cal en = true) :
    airCond cal en = true := by
  simp [airCond, h]

example : reproduction 60 10 = true ∧ airCond 60 10 = true := by decide

/-! ## Ages (arts. 11.º, 14.º–17.º, 19.º-A) and the readings of "maior de N anos" -/

inductive AgeReading | inclusive | strict
  deriving DecidableEq

/-- "maiores de N anos": inclusive = has completed N years; strict = older than N completed years. -/
def maiorDe : AgeReading → Nat → Nat → Bool
  | .inclusive, n, a => n ≤ a
  | .strict, n, a => n < a

/-- Source: DL 47344/1966 [anexo] art. 122 (vigor 1978-04-01)
"É menor quem não tiver ainda completado dezoito anos de idade." -/
def menor (a : Nat) : Bool := a < 18

/-- Source: Lei 5/2006 [decreto] art. 11 n.ºs 3–4 (vigor 2019-08-23)
"3 - A aquisição de reproduções de armas de fogo para práticas recreativas é permitida aos maiores de
18 anos … 4 - … aos menores de 18 anos e maiores de 16 anos é permitida a aquisição … desde que
autorizados … por quem exerça a responsabilidade parental." -/
def reproOK (r : AgeReading) (a : Nat) : Bool := maiorDe r 18 a || (menor a && maiorDe r 16 a)

/-- Source: Lei 5/2006 [decreto] art. 15 n.º 1 (vigor 2019-08-23) "As licenças C e D podem ser
concedidas a maiores de 18 anos …"; art. 19-A (vigor 2009-06-05) "aos menores com a idade mínima de
16 anos pode ser autorizado o uso e porte de armas da classe D, para a prática de actos venatórios". -/
def huntD (r : AgeReading) (a : Nat) : Bool := maiorDe r 18 a || (menor a && 16 ≤ a)

/-- Source: Lei 5/2006 [decreto] art. 17 n.ºs 1, 4 (vigor 2019-08-23) "A licença F é concedida a
maiores de 18 anos …"; "… a menores de 18 anos e maiores de 14 anos, sendo atletas federados." -/
def martialF (r : AgeReading) (a : Nat) : Bool := maiorDe r 18 a || (menor a && maiorDe r 14 a)

/-- FINDING: under the strict reading the age-18 gap makes all three regimes non-monotone. -/
theorem strict_reading_nonmonotone :
    (reproOK .strict 17, reproOK .strict 18, reproOK .strict 19) = (true, false, true) ∧
    (huntD .strict 17, huntD .strict 18, huntD .strict 19) = (true, false, true) ∧
    (martialF .strict 17, martialF .strict 18, martialF .strict 19) = (true, false, true) := by
  decide

/-- FINDING: under the inclusive reading the three regimes are monotone in age. -/
theorem inclusive_reading_monotone (a b : Nat) (h : a ≤ b) :
    (reproOK .inclusive a → reproOK .inclusive b) ∧ (huntD .inclusive a → huntD .inclusive b) ∧
      (martialF .inclusive a → martialF .inclusive b) := by
  simp [reproOK, huntD, martialF, maiorDe, menor]; omega

/-- Inclusive thresholds: reproductions from 16, class-D hunting from 16, martial-arts F from 14. -/
theorem inclusive_thresholds (a : Nat) :
    (reproOK .inclusive a ↔ 16 ≤ a) ∧ (huntD .inclusive a ↔ 16 ≤ a) ∧
      (martialF .inclusive a ↔ 14 ≤ a) := by
  simp [reproOK, huntD, martialF, maiorDe, menor]; omega

/-! ## Medical certificate (art. 23.º) -/

/-- Source: Lei 5/2006 [decreto] art. 23 n.º 4 (vigor 2019-08-23)
"A partir dos 70 anos de idade, o certificado médico dos titulares de licença B, B1, C, D, E, F deve
ser apresentado bianualmente." Reading E2: every two years (at 70, 72, …). -/
def dueLicE2 (a : Nat) : Bool := 70 ≤ a && (a - 70) % 2 == 0
/-- Reading T ("bianual" = twice a year): certificates per year of age. -/
def perYearLicT (a : Nat) : Nat := if 70 ≤ a then 2 else 0

/-- Source: Lei 5/2006 [decreto] art. 23 n.º 5 (vigor 2019-08-23)
"Os isentos ou dispensados de licença que tenham cessado funções devem apresentar exame médico:
a) Quando completarem 65 e 70 anos de idade; b) De dois em dois anos após os 70 anos de idade." -/
def dueIsento (a : Nat) : Bool := a == 65 || a == 70 || (70 < a && (a - 70) % 2 == 0)

/-- FINDING: reading E2 makes n.º 4 coincide with n.º 5 at every age except 65. -/
theorem medical_E2_matches_isentos (a : Nat) (h : a ≠ 65) :
    dueLicE2 a = true ↔ dueIsento a = true := by
  simp [dueLicE2, dueIsento]; omega

/-- FINDING: under reading T, every two-year window from 70 requires 4 certificates from licence
holders against 1 from isentos. -/
theorem medical_T_quadruple (a : Nat) (h : 70 ≤ a) :
    perYearLicT a + perYearLicT (a + 1) = 4 ∧ (dueIsento a = true ↔ dueIsento (a + 1) = false) := by
  have h1 : 70 ≤ a + 1 := by omega
  constructor
  · simp [perYearLicT, h, h1]
  · simp [dueIsento]; omega

/-! ## Holding limits (arts. 32.º, 34.º, 35.º) -/

/-- Maximum number of firearms of class `c` a holder of licence set `ls` may keep, `none` = no
numeric cap in the text.
Source: Lei 5/2006 [decreto] art. 32 n.ºs 1–3 (vigor 2019-08-23)
"1 - Aos titulares das licenças B só é permitida a detenção de um total de quatro armas de fogo, sejam
das classes B, B1 ou ambas. 2 - Aos titulares das licenças B1 só é permitida a detenção até duas armas
da classe respetiva. 3 - Aos titulares da licença C ou D só é permitida a detenção de um total de 25
armas de fogo, sejam da classe C, D ou ambas." -/
def holdCap (ls : List Lic) (c : WClass) : Option Nat :=
  if c == .B || c == .B1 then
    (if ls.contains .B then some 4 else if ls.contains .B1 && c == .B1 then some 2 else none)
  else if c == .C || c == .D then
    (if ls.contains .C || ls.contains .D then some 25 else none)
  else none

/-- Whether holding `n` firearms of class `c` is lawful under licences `ls` (coverage by art. 12.º
and the art. 32.º cap). -/
def holdOK (ls : List Lic) (c : WClass) (n : Nat) : Bool :=
  ls.any (fun l => art12 l c) && (match holdCap ls c with | some k => n ≤ k | none => true)

/-- FINDING: a licence-B holder may keep any number of class C or D firearms, while a licence-C
holder is capped at 25 — although licence B covers everything licence C does (`art12_lattice`). -/
theorem b_licence_unbounded (n : Nat) :
    holdOK [.B] .C n = true ∧ holdOK [.B] .D n = true ∧ (holdOK [.C] .C n = true ↔ n ≤ 25) := by
  simp [holdOK, holdCap, art12]

/-- Source: Lei 5/2006 [decreto] art. 34 n.º 1 (vigor 2019-09-22)
"O proprietário de uma arma das classes B e B1 não pode, em momento algum, ter em seu poder mais de
500 munições por cada uma das referidas classes." -/
def ammoCapB : Nat := 500
/-- Source: Lei 5/2006 [decreto] art. 35 n.º 2 (vigor 2011-05-02)
"Aos titulares das licenças C e D não é permitida a detenção de mais de 5000 munições para armas da
classe D ou de mais de 1000 munições para cada calibre de armas da classe C …". -/
def ammoCap (ls : List Lic) (c : WClass) : Option Nat :=
  if c == .B || c == .B1 then some ammoCapB
  else if ls.contains .C || ls.contains .D then
    (if c == .D then some 5000 else if c == .C then some 1000 else none)
  else none

/-- The same gap for ammunition: a licence-B-only holder has no cap on C/D ammunition. -/
theorem b_licence_ammo_unbounded : ammoCap [.B] .D = none ∧ ammoCap [.C] .D = some 5000 := by
  decide

/-! ## Alcohol (arts. 45.º, 88.º, 98.º) -/

/-- Source: Lei 5/2006 [decreto] art. 45 n.º 2 (vigor 2009-06-05)
"Entende-se estar sob o efeito do álcool quem apresentar uma taxa de álcool no sangue igual ou
superior a 0,50 g/l." (cg/l) -/
def tasInfluence : Nat := 50
/-- Source: Lei 5/2006 [decreto] art. 88 n.º 1 (vigor 2009-06-05)
"… com uma taxa de álcool no sangue igual ou superior a 1,2 g/l é punido com pena de prisão até 1 ano
…" (cg/l) -/
def tasCrime : Nat := 120

/-- Tier: 0 lawful; 1 art. 45.º n.º 1 prohibition, sanctioned for licence holders by art. 98.º
(coima 400–4000 €, "em violação das normas de conduta"); 2 crime art. 88.º.
Source: Lei 5/2006 [decreto] art. 98 (vigor 1900-01-01) "Quem, sendo titular de licença, … em
violação das normas de conduta previstas na presente lei é punido com uma coima de (euro) 400 a
(euro) 4000." -/
def alcoholTier (tas : Nat) : Nat :=
  if tas ≥ tasCrime then 2 else if tas ≥ tasInfluence then 1 else 0

/-- FINDING: the alcohol regime is monotone in TAS, with both thresholds effective. -/
theorem alcohol_tier_mono (t1 t2 : Nat) (h : t1 ≤ t2) : alcoholTier t1 ≤ alcoholTier t2 := by
  simp only [alcoholTier, tasCrime, tasInfluence]; split <;> split <;> (try split) <;> (try split) <;> omega

theorem alcohol_tiers (t : Nat) :
    (alcoholTier t = 0 ↔ t < 50) ∧ (alcoholTier t = 1 ↔ 50 ≤ t ∧ t < 120) ∧
      (alcoholTier t = 2 ↔ 120 ≤ t) := by
  simp only [alcoholTier, tasCrime, tasInfluence]; split <;> (try split) <;> omega

/-! ## Coimas (arts. 97.º–104.º) -/

/-- A coima frame in euros. -/
structure CFrame where
  lo : Int
  hi : Int
  deriving DecidableEq, Repr

/-- The 22 coima frames.
Source: Lei 5/2006 [decreto] art. 97 n.ºs 1–2 (vigor 2019-08-23) "coima de 400 (euro) a 4000
(euro)"; "coima de 600 (euro) a 6000 (euro)"; art. 97-A (vigor 2019-08-23) "coima de 1000 (euro) a
10 000 (euro)"; art. 98 (vigor 1900-01-01) "(euro) 400 a (euro) 4000"; art. 99 n.º 1 a)–e), n.ºs 2–3
(vigor 2019-08-23) "250 … a 2500", "400 … a 4000", "600 … a 6000", "700 … a 7000", "150 … a 1000",
"500 … a 1000", "400 … a 4000"; art. 99-A n.ºs 1–2 (vigor 2019-08-23) "250 … a 2500", "400 … a 4000";
art. 100 n.º 1 (vigor 1900-01-01) "(euro) 1000 a (euro) 20000"; art. 101 n.ºs 1–9 (vigor 2019-08-23)
"1000 … a 20 000" (n.ºs 1, 2, 9), "5000 … a 30 000" (n.º 3), "2 000 … a 20 000" (n.º 4), "1000 … a
10 000" (n.ºs 5, 7, 8), "500 … a 2000" (n.º 6); art. 102 n.ºs 1–2 (vigor 2019-08-23) "1000 … a
20 000". -/
def coimas : List (String × CFrame) :=
  [("97.1", ⟨400, 4000⟩), ("97.2", ⟨600, 6000⟩), ("97-A", ⟨1000, 10000⟩), ("98", ⟨400, 4000⟩),
   ("99.1.a", ⟨250, 2500⟩), ("99.1.b", ⟨400, 4000⟩), ("99.1.c", ⟨600, 6000⟩),
   ("99.1.d", ⟨700, 7000⟩), ("99.1.e", ⟨150, 1000⟩), ("99.2", ⟨500, 1000⟩), ("99.3", ⟨400, 4000⟩),
   ("99-A.1", ⟨250, 2500⟩), ("99-A.2", ⟨400, 4000⟩), ("100.1", ⟨1000, 20000⟩),
   ("101.1", ⟨1000, 20000⟩), ("101.3", ⟨5000, 30000⟩), ("101.4", ⟨2000, 20000⟩),
   ("101.5", ⟨1000, 10000⟩), ("101.6", ⟨500, 2000⟩), ("101.7", ⟨1000, 10000⟩),
   ("101.8", ⟨1000, 10000⟩), ("102.1", ⟨1000, 20000⟩)]

theorem coimas_count : coimas.length = 22 := by decide

theorem coimas_wellformed : coimas.all (fun p => 0 < p.2.lo && p.2.lo < p.2.hi) = true := by decide

/-- FINDING: 15 of the 22 frames have max = 10 × min; the exceptions. -/
theorem coima_ratio_10 :
    (coimas.filter (fun p => p.2.hi == 10 * p.2.lo)).length = 15 ∧
    (coimas.filter (fun p => p.2.hi != 10 * p.2.lo)).map Prod.fst =
      ["99.1.e", "99.2", "100.1", "101.1", "101.3", "101.6", "102.1"] ∧ True := by decide

def CFrame.sdom (q b : CFrame) : Bool := b.lo ≤ q.lo && b.hi ≤ q.hi && q != b

/-- FINDING: transmission dominates detention (97.º-A vs 97.º n.º 1), unlicensed exercise dominates
licensed misconduct (101.º n.º 3 vs n.º 1), and 99.º-A n.º 2 dominates n.º 1 — mirroring 87.º over
86.º (`trafficking_dominates_all`). -/
theorem transmission_dominates :
    CFrame.sdom ⟨1000, 10000⟩ ⟨400, 4000⟩ && CFrame.sdom ⟨5000, 30000⟩ ⟨1000, 20000⟩ &&
      CFrame.sdom ⟨400, 4000⟩ ⟨250, 2500⟩ = true := by decide

/-- In cents. -/
def CFrame.cents (f : CFrame) : CFrame := ⟨eur f.lo, eur f.hi⟩

/-- Source: Lei 5/2006 [decreto] art. 103 (vigor 1900-01-01)
"As coimas são agravadas nos seus limites mínimos e máximos para o triplo se o titular da licença ou
alvará, o organizador ou promotor, for uma entidade colectiva ou equiparada". -/
def triple (f : CFrame) : CFrame := ⟨3 * f.lo, 3 * f.hi⟩
/-- Source: Lei 5/2006 [decreto] art. 104 n.º 2 (vigor 1900-01-01)
"No caso de tentativa, as coimas previstas … são reduzidas para metade nos seus limites máximos e
mínimos." -/
def attempt (f : CFrame) : CFrame := ⟨f.lo / 2, f.hi / 2⟩
/-- Negligence. Source: Lei 5/2006 [decreto] art. 104 n.º 1 (vigor 1900-01-01) "A negligência e a
tentativa são puníveis."; DL 433/1982 [corpo] art. 17 n.º 4 (vigor 2002-01-01) "Em qualquer caso, se
a lei, relativamente ao montante máximo, não distinguir o comportamento doloso do negligente, este só
pode ser sancionado até metade daquele montante." -/
def negligence (f : CFrame) : CFrame := ⟨f.lo, f.hi / 2⟩

/-- FINDING: art. 103.º and art. 104.º n.º 2 commute exactly on cent amounts. -/
theorem ops_commute (lo hi : Int) :
    triple (attempt (CFrame.cents ⟨lo, hi⟩)) = attempt (triple (CFrame.cents ⟨lo, hi⟩)) := by
  simp only [triple, attempt, CFrame.cents, eur, CFrame.mk.injEq]; omega

/-- FINDING: the negligent frame is non-empty iff max ≥ 2 × min. -/
theorem negl_nonempty_iff (lo hi : Int) :
    (negligence (CFrame.cents ⟨lo, hi⟩)).lo ≤ (negligence (CFrame.cents ⟨lo, hi⟩)).hi ↔
      2 * lo ≤ hi := by
  simp only [negligence, CFrame.cents, eur]; omega

/-- FINDING: art. 99.º n.º 2 collapses under negligence to the single value 500 €; every other
frame keeps a proper range. -/
theorem negl_degenerate_99_2 :
    (coimas.filter (fun p => (negligence p.2.cents).lo == (negligence p.2.cents).hi)).map Prod.fst
      = ["99.2"] ∧ negligence (CFrame.cents ⟨500, 1000⟩) = ⟨eur 500, eur 500⟩ ∧
    coimas.all (fun p => (negligence p.2.cents).lo ≤ (negligence p.2.cents).hi) = true := by
  decide

/-- FINDING: the negligent frame always lies inside the attempt frame. -/
theorem negl_within_attempt (lo hi : Int) (_h0 : 0 ≤ lo) :
    (attempt (CFrame.cents ⟨lo, hi⟩)).lo ≤ (negligence (CFrame.cents ⟨lo, hi⟩)).lo ∧
      (negligence (CFrame.cents ⟨lo, hi⟩)).hi ≤ (attempt (CFrame.cents ⟨lo, hi⟩)).hi := by
  simp only [attempt, negligence, CFrame.cents, eur]; omega

/-- Source: Lei 5/2006 [decreto] art. 106 n.º 4 (vigor 2019-08-23)
"O produto das coimas previstas na presente lei reverte em 60 % para o Estado, 30 % para a PSP e 10 %
a repartir entre as demais entidades fiscalizadoras". Shares floored to the cent. -/
def split (c : Int) : Int × Int × Int := (c * 60 / 100, c * 30 / 100, c * 10 / 100)

/-- FINDING: flooring the split loses between 0 and 2 cents, for every amount. -/
theorem split_remainder (c : Int) :
    0 ≤ c - ((split c).1 + (split c).2.1 + (split c).2.2) ∧
      c - ((split c).1 + (split c).2.1 + (split c).2.2) ≤ 2 := by
  simp only [split]; omega

/-- On whole-euro coimas the split is exact. -/
theorem split_exact (e : Int) : (split (eur e)).1 + (split (eur e)).2.1 + (split (eur e)).2.2 = eur e := by
  simp only [split, eur]; omega

/-! ## Lapse of a licence: arts. 29.º, 99.º-A, 86.º -/

/-- Source: Lei 5/2006 [decreto] art. 29 n.º 1 (vigor 2019-08-23)
"Nos casos em que se verifique a caducidade da licença, o respetivo titular tem o prazo de 180 dias
para promover a sua renovação, solicitar outra licença … ou proceder à transmissão das respetivas
armas." -/
def lapseGrace : Nat := 180
/-- Source: Lei 5/2006 [decreto] art. 99-A n.º 4 (vigor 2019-08-23)
"… no prazo de 15 dias, sob pena de, findo esse prazo, a detenção de arma passar a ser considerada
detenção de arma fora das condições legais, para efeitos do disposto no n.º 1 do artigo 86.º" -/
def warnDays : Nat := 15

/-- Sanction level `d` days after the lapse, for a weapon of class `c`, if the holder regularized
(`promoted`) within the grace period, with the n.º 2 auto notified on day `notif`:
1 = coima 99.º-A n.º 1 (250–2500 €, "tendo ou não posteriormente promovido"), 2 = coima 99.º-A
n.º 2 (400–4000 €) or, for class F, 97.º n.º 1 via 99.º-A n.º 3 (400–4000 €), 3 = crime 86.º n.º 1.
Source: Lei 5/2006 [decreto] art. 99-A n.ºs 1–4 (vigor 2019-08-23). -/
def lapseLevel (c : WClass) (promoted : Bool) (notif d : Nat) : Nat :=
  if promoted || d ≤ lapseGrace then 1
  else if c == .F then 2
  else if d > max notif lapseGrace + warnDays then 3 else 2

/-- FINDING: the escalation is monotone in time. -/
theorem lapse_mono (c : WClass) (p : Bool) (n d1 d2 : Nat) (h : d1 ≤ d2) :
    lapseLevel c p n d1 ≤ lapseLevel c p n d2 := by
  unfold lapseLevel
  cases p <;> simp <;> split <;> split <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- FINDING: for class F the escalation never reaches a crime; letting a licence lapse is
sanctioned even if the holder regularizes within the 180 days. -/
theorem lapse_classF_never_crime (p : Bool) (n d : Nat) :
    lapseLevel .F p n d ≤ 2 ∧ 1 ≤ lapseLevel .F p n d := by
  unfold lapseLevel; cases p <;> simp <;> split <;> simp

/-- Grace deadline as a date (art. 29.º n.º 1). -/
def graceEnd (lapse : Date) : Date := lapse.addDays lapseGrace

example : graceEnd ⟨2026, 12, 9⟩ = ⟨2027, 6, 7⟩ := by decide

/-! ## Cassation (art. 108.º) -/

inductive Ground | a | b | c | d | e | f | g | h | i | j | l | m
  deriving DecidableEq, Repr

def Ground.all : List Ground := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .l, .m]

/-- Source: Lei 5/2006 [decreto] art. 108 n.º 3 (vigor 2019-08-23)
"Nos casos previstos nas alíneas f), h) e i) do n.º 1 … a concessão de nova licença só é autorizada
decorridos cinco anos após a cassação". -/
def fiveYearBar (x : Ground) : Bool := x ∈ [.f, .h, .i]
/-- Source: Lei 5/2006 [decreto] art. 108 n.º 5 (vigor 2019-08-23)
"Para efeitos do disposto nas alíneas a), c), d) e e) do n.º 1, a cassação não ocorrerá se, observado
o procedimento previsto no n.º 3 do artigo 14.º, … houver reconhecimento judicial da idoneidade". -/
def judicialRescue (x : Ground) : Bool := x ∈ [.a, .c, .d, .e]
/-- Grounds referring to a licence that art. 12.º no longer lists.
Source: Lei 5/2006 [decreto] art. 108 n.º 1 g) (vigor 2019-08-23) "Da licença de tiro desportivo …";
m) "De qualquer licença de detenção no domicílio …". -/
def danglingGround (x : Ground) : Bool := x ∈ [.g, .m]

/-- The rescue and bar sets are disjoint; dangling grounds are in neither. -/
theorem grounds_partition :
    Ground.all.all (fun x => !(fiveYearBar x && judicialRescue x)) &&
      Ground.all.all (fun x => !(danglingGround x && (fiveYearBar x || judicialRescue x))) &&
      ((Ground.all.filter (fun x => !fiveYearBar x && !judicialRescue x && !danglingGround x)) ==
        [.b, .j, .l]) = true := by decide

/-- Source: Lei 5/2006 [decreto] art. 14 n.º 2 (vigor 2019-08-23) "… condenado pela prática de crime
doloso, cometido com uso de violência, em pena superior a 1 ano de prisão"; art. 108 n.º 1 a)
(vigor 2019-08-23) "… condenado pela prática de crime doloso, cometido com uso de violência, em pena
superior a 1 ano de prisão". Sentence in ticks. -/
def idoneityFlag (doloso violent : Bool) (sentence : Nat) : Bool := doloso && violent && sentence > yr 1

/-- The licensing bar (14.º n.º 2) and cassation ground 108.º a) coincide; a 12-month sentence is
not enough, 12 months and 1 tick is. -/
theorem idoneity_threshold (s : Nat) : idoneityFlag true true s = true ↔ s > mo 12 := by
  simp [idoneityFlag, yr, mo]

end Law.Armas
