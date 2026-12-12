import Law.Common

/-!
# Lei 83/2017 (prevenção e combate ao branqueamento de capitais e ao financiamento do terrorismo)

## What is formalized (sources: `Lei 83/2017 [decreto]`, consolidated text in `data/dre.sqlite3`,
vigor per article in each docstring; `Lei 58/2020` is the amending law whose changes are already in
that consolidated text, so it is not double counted)

* **Thresholds** of the duty of identification and due diligence and of subjection to the law:
  art. 23 n.º 1 b) i)–ii) (occasional transactions ≥ 15 000 €, transfers / crypto > 1 000 €,
  aggregation of related operations), art. 23 n.º 2 and art. 78 n.ºs 1–3 (gaming / prizes ≥ 2 000 €,
  mediators < 5 000 €), art. 6 n.º 2 c) (Reg. 2023/1113 exemption ≤ 1 000 €), art. 4 n.º 1 j), m), n)
  (dealers: cash ≥ 3 000 €, other means ≥ 10 000 €), art. 46 n.º 3 (rents ≥ 2 500 €/month),
  art. 146 n.º 1 e) (NPO donations ≥ 100 €), art. 24 n.º 1 b) v) (holders ≥ 5 %), art. 30 n.º 2 a)–b)
  (beneficial-ownership indicator > 25 %), art. 30 n.ºs 6–8 (2 % / 5 %). Cross-act: LGT
  (`DL 398/1998 [anexo]`) art. 63-E n.ºs 1, 3 (cash-payment ban ≥ 3 000 € / 10 000 €), to which
  Lei 83 art. 10 refers ("limites à utilização de numerário previstos em legislação específica").
* **Time limits**: art. 51 n.ºs 1–2, 144 n.º 3, 146 n.º 1 h) (7-year retention), art. 188 n.º 2
  (extension capped at 25 June 2025), art. 40 n.º 2 (≤ 5 years), art. 166 n.ºs 1, 4–6 (prescription:
  5 years; suspension caps 30 months / 5 years by the 1 000 000 € line, doubled with a TC appeal),
  art. 175 n.º 3 (suspension of execution 2–5 years), art. 178 n.º 5 (5 years online), art. 172 n.º 1
  b)–d) (accessory sanctions ≤ 2 / 3 / 3 years) with art. 174 n.º 5 (discount of preventive
  suspension); arts. 47 n.ºs 4–5, 48 n.º 1, 49 n.º 1 (business-day chain 3 + 4 = 7, + 2), on a
  weekday-correct business-day calendar (holidays not modelled).
* **Coima frames**: art. 170 n.º 1 a)–e) (sector × legal/natural person) and n.º 2 (art. 169 →
  maxima halved), art. 164 n.ºs 1–3 (negligence halves the maximum; attempt = special attenuation),
  art. 171 n.ºs 1–4 (elevation to 2× benefit / 10 % of turnover; the higher prevails), art. 167 n.º 4
  (coima should exceed the benefit), art. 184 n.º 1 (disciplinary fine doubled above 500 000 €);
  the sector map of art. 4 / art. 170 incl. the carve-out of contabilistas certificados, advogados,
  solicitadores and notários (170 n.º 1 d), mirrored in 173 n.º 1 h) i)).
* **General part re-stated locally**: RGCO (`DL 433/1982 [corpo]`) arts. 17 n.ºs 1–4, 18 n.ºs 2–3,
  21 n.º 2, 27, 28 n.º 3, 29 n.º 1; Código Penal (`DL 48/1995 [corpo]`) arts. 23 n.º 1, 41 n.º 1,
  47 n.º 1, 90-B n.ºs 2–3 — used for arts. 157/158 (crimes) and the frame-coherence checks.
* **Classification table** of art. 169 a)–k) (contraordenações) vs art. 169-A (especialmente graves):
  which (article, número) each alínea cites, and a disjointness check.

## FINDINGS (all proved below)
* `aggregation_needed`, `aggregation_needed_dealers`: for **every** amount there is a split into
  operations (1 cent each) each below every threshold of art. 23 n.ºs 1–2 and of art. 4 n.º 1 j), m),
  n), so the "várias operações aparentemente relacionadas" clause is what makes the thresholds
  effective (a simple observation: the witness is trivial); `agg_mono`: the aggregated predicate of
  art. 23 n.º 1 b) i) cannot be escaped by adding operations.
* `dealer_r1_not_monotone`, `dealer_r3_gap`, `dealer_r2_least_monotone`: art. 4 n.º 1 m)/j) do not say
  how a mixed cash + card payment is classified. Reading R1 (the transaction is "em numerário" only
  if wholly in cash) is non-monotone: for every cash amount in [3 000 €, 9 999,99 €) adding one cent
  by card removes the dealer from the law. Reading R3 (each means separately) leaves totals ≥ 10 000 €
  uncovered. Reading R2 (cash part ≥ 3 000 € or total ≥ 10 000 €) is monotone and is **exactly the
  least monotone predicate containing R1**. It is not the only monotone repair: `dealer_r4_mono_wider`
  shows that R4 (any cash and total ≥ 3 000 €, or total ≥ 10 000 €), which measures "valor da
  transação" on the total, is also monotone, contains R1 and is strictly wider than R2.
* `art4n_lawful_iff`: combined with the LGT art. 63-E cash ban, art. 4 n.º 1 n) ("pagamento … em
  numerário e o valor … igual ou superior a 3000 €") reaches a *lawful* transaction only when the
  payer is a non-resident private individual and the amount is in [3 000 €, 10 000 €); for every
  other payer it only covers transactions that are already prohibited. Modelling limit: the LGT
  63-E n.º 6 exceptions (operations with deposit-taking / payment / e-money / exchange entities,
  payments under judicial decisions, special-law exceptions) are not modelled; in those cases a cash
  payment ≥ 3 000 € can be lawful for any payer.
* `count_above_le`, `at_most_three_direct_bo`, `at_most_twenty_holders`: at most 3 natural persons can
  meet the > 25 % direct-ownership indicator of art. 30 n.º 2 a), and at most 20 holders the ≥ 5 %
  identification line of art. 24 n.º 1 b) v); `bo_indicator_identified`: every > 25 % holder is among
  the ≥ 5 % holders that art. 24 already requires to be identified.
* `leap_plus_period_invalid`, `feb29_periods_invalid`: every fixed multi-year period of the act and
  every endpoint of its year ranges (2, 3, 5, 7 years: arts. 40, 51, 144, 146, 166, 172, 175, 178) is
  not a multiple of 4, so, counted by same-day-and-month (`plusYears`), from 29 February it always lands
  on a non-existent date; the act gives no rule (the Código Civil art. 279 c) fallback is needed).
  The ranges themselves ("até", "entre dois e cinco anos", "não … superior a cinco anos") also allow a
  4-year period, which does not have this problem.
* `art188_total_cap_shortens`, `art188_ext_reading_ok`: read literally as a cap on the whole retention
  period, art. 188 n.º 2's "data limite de 25 de junho de 2025" would *shorten* the 7-year retention of
  art. 51 for every record (of a pending process, the scope of 188 n.º 2) whose period started after
  25 June 2018; under the reading "cap on the extension" the end is never before the 7 years
  (`art188_ext_reading_ok`, which holds by construction of that reading).
* `addBD_add`, `art47_chain_exact`, `art47_receipt_delay_overrun`, `span7`: the UIF's 3 business days
  (47 n.º 4) plus the DCIAP's 4 business days (48 n.º 1) end *exactly* on the 7th business day of
  47 n.º 5 a) — zero slack; and since 47 n.º 4 counts from *receipt* while 47 n.º 5 counts from the
  *communication*, any receipt at least one business day late makes the DCIAP's window end strictly
  after the entity is free to execute. 7 business days span 9–11 calendar days depending on the weekday.
* `frame_coherent`, `frame_ratio_tight`: across all 10 sector/person frames of art. 170 and every
  combination of art. 170 n.º 2 (169 vs 169-A), negligence (164 n.º 2) and attempt (164 n.º 3 with
  RGCO 18 n.º 3), max ≥ 5 × min (tight for casinos/bingo legal persons) — the frames never collapse.
* `legal_dominates_natural`, `natural_max_lower_iff_e`: the legal-person frame dominates the natural
  one in every sector; maxima differ only in 170 n.º 1 e) (500 000 € vs 1 000 000 €).
* `sectors_b_c_incomparable`: the sector frames are not a chain: "outra entidade financeira" (b) has a
  lower minimum but higher maximum than casinos/lotteries (c).
* `carveout_milder`, `carveout_splits_alineas`: the 170 n.º 1 d) carve-out sends contabilistas,
  advogados, solicitadores and notários to the residual e) frame, which is strictly milder; it splits
  art. 4 n.º 1 e) (auditors vs contabilistas) and f) (advogados vs other legal professionals).
* `rgco27_would_give_five_years`: every Lei 83 maximum, after any combination of halvings (lowest:
  62 500 €), is ≥ 49 879,79 €, so RGCO art. 27 a) would already give the 5 years of art. 166 n.º 1.
* `long_susp_iff`: on the abstract maximum, the 5-year suspension cap of 166 n.º 4 b) applies exactly
  to sector a) with ≤ 2 halvings and sector b) with ≤ 1; `d_boundary_inclusive`: sector d)'s 169-A
  maximum is exactly 1 000 000 € and falls on the 30-month side. `susp_readings_differ`: if the
  maximum elevated by art. 171 counts, any benefit above 500 000 € moves sectors c)–e) to 5 years.
* `seq_readings_conflict`, `n4_is_max_of_orders`, `lim171_mono`: applying 171 n.ºs 1 and 2 literally
  ("elevado para aquele montante") in sequence is order-dependent whenever base < 10 % turnover < 2×
  benefit; n.º 4 is exactly the maximum of the two orders. `turnover_c_exceeds_b`: since n.º 2 reaches
  "instituições de crédito ou instituições financeiras" and the a)–c) gaming entities but not "outra
  entidade financeira" (170 b)), a casino with turnover ≥ 25 000 000,10 € (so that 10 % of it, in whole cents, exceeds 2 500 000 €; and 2× benefit below 10 % of it) faces a strictly higher
  maximum than a b)-entity with the same turnover and benefit.
* `art167_4_always_possible` vs `rgco18_benefit_unreachable`: with 171 n.º 1 the maximum is ≥ 2×
  benefit, so "sempre que possível" in 167 n.º 4 is always satisfiable; under RGCO 18 n.º 2 (+⅓ cap)
  a benefit above 4/3 of the maximum can never be exceeded.
* `exec_window_iff`: 175 n.º 3 (suspension up to 5 years) and 166 n.º 6 (coima prescribes in 5 years)
  run from the same day; without a suspension of the coima's prescription (RGCO 30 a)) a 5-year
  suspended coima is already prescribed when its execution could be ordered (175 n.º 5).
* `cls_disjoint`: no (article, número) cited in art. 169 a)–k) is also cited in art. 169-A, so the
  two classes of contraordenação do not overlap (for the explicitly cited provisions; a finite check
  over the transcribed citation table).

## Cross-provision constant checks (proved, but arithmetic on statutory constants — not findings)
* `transfer_partition`: art. 23 n.º 1 b) ii) ("exceda 1000 €") and art. 6 n.º 2 c) ("não exceder
  1 000 €") use complementary lines at 1 000 € (art. 23 n.º 1 b) i), by contrast, uses "igual ou
  superior"). The two provisions govern different things (due diligence vs a cumulative-condition
  exemption from Reg. 2023/1113), so this only records that the numeric lines do not overlap.
  `thresholds_monotone`: every amount line is upward closed.
* `art184_cliff`: one cent of benefit above 500 000 € doubles the disciplinary fine maximum.
* `discount_sound`: the 174 n.º 5 discount never yields a negative remainder and is exact whenever
  the preventive suspension is not longer than the sanction.
* `art78_1_redundant`, `art78_window`: art. 78 n.º 1's 2 000 € line restates art. 23 n.º 2 (which
  already covers art. 4 n.º 1 b)); mediators may do due diligence exactly in [2 000 €, 5 000 €).
* `accessory_exceeds_rgco21`: 172 n.º 1 c)–d) (3 years) exceed the RGCO 21 n.º 2 cap of 2 years
  (lex specialis). `d_boundary_inclusive`, `lowest_max`, `frame_ratio_tight`.
* `attempt_crime_vs_coima`: attempted illegitimate disclosure (157) is not punishable as a crime (max
  exactly 3 years; CP 23 n.º 1 requires > 3), while the breach of 54 n.º 1 (to which 157 refers) is
  cited in 169-A (gg)) and the attempt coima frame (164 n.ºs 1, 3) is non-empty in every case. `cp90B_dolo_agree`, `cp90B_negl_differ`: for legal persons the CP 90-B n.º 2 and n.º 3
  readings agree (50–360 days) for dolo, but for negligence give 50–120 vs 50–360 days (the 360 assumes
  that 157 n.º 2's reduction of "a pena prevista na alínea a)" does not reach the alternative multa
  days carried over by 90-B n.º 3 — a stated reading, not a theorem about the text).

## Deliberately left out
* Qualitative duties (arts. 11–22, 25–29, 31–45, 50, 52–61 contents), the supervisory/competence
  chapters (81–156) except the deadlines above, art. 2 definitions except as used, annexes I–III.
* Holidays in business-day counting; the "relacionadas" judgement itself (we take the set of related
  operations as given); concrete measure of the coima (art. 167 factors are qualitative).
* Which subsidiary regime (182) applies to suspension/interruption of prescription; RGCO 28 n.º 3 and
  30 a) are used only as stated readings.
-/

namespace Law.Financeiro.Branqueamento

/-! ## 1. Thresholds (amounts in cents) -/

/-- Source: Lei 83/2017 [decreto] art. 23 n.º 1 b) i) (vigor 2025-12-27)
"De montante igual ou superior a 15 000 (euro)". -/
abbrev OccDD (v : Nat) : Prop := 1500000 ≤ v

/-- Source: Lei 83/2017 [decreto] art. 23 n.º 1 b) ii) (vigor 2025-12-27)
"transferência de fundos ou … criptoativos, sempre que o montante das mesmas exceda 1000 €". -/
abbrev TransferDD (v : Nat) : Prop := 100000 < v

/-- Source: Lei 83/2017 [decreto] art. 23 n.º 2 (vigor 2025-12-27)
"transações de montante igual ou superior a (euro) 2 000" (gaming, art. 4 n.º 1 a)–c)). -/
abbrev GamingDD (v : Nat) : Prop := 200000 ≤ v

/-- Source: Lei 83/2017 [decreto] art. 6 n.º 2 c) (vigor 2025-12-27)
"O montante da transferência de fundos não exceder (euro) 1 000." -/
abbrev Reg6Exempt (v : Nat) : Prop := v ≤ 100000

/-- Source: Lei 83/2017 [decreto] art. 78 n.º 1 (vigor 1900-01-01)
"pagamentos de prémios de montante igual ou superior a (euro) 2 000". -/
abbrev PrizeDD (v : Nat) : Prop := 200000 ≤ v

/-- Source: Lei 83/2017 [decreto] art. 78 n.º 3 (vigor 1900-01-01)
"prémios de apostas e lotarias de montante inferior a (euro) 5 000". -/
abbrev MediatorMay (v : Nat) : Prop := v < 500000

/-- Source: Lei 83/2017 [decreto] art. 46 n.º 3 (vigor 2020-09-01)
"montante de renda seja igual ou superior a (euro) 2 500 mensais". -/
abbrev RentReported (v : Nat) : Prop := 250000 ≤ v

/-- Source: Lei 83/2017 [decreto] art. 146 n.º 1 e) (vigor 2020-09-01)
"sempre que as doações sejam de valor igual ou superior a (euro) 100". -/
abbrev DonationChecked (v : Nat) : Prop := 10000 ≤ v

theorem transfer_partition (v : Nat) : TransferDD v ↔ ¬ Reg6Exempt v := by
  simp only [TransferDD, Reg6Exempt]; omega

/-- All amount thresholds of the act are monotone (upward closed). -/
theorem thresholds_monotone (v w : Nat) (h : v ≤ w) :
    (OccDD v → OccDD w) ∧ (TransferDD v → TransferDD w) ∧ (GamingDD v → GamingDD w) ∧
    (RentReported v → RentReported w) ∧ (DonationChecked v → DonationChecked w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intro h' <;> simp only [OccDD, TransferDD, GamingDD,
    RentReported, DonationChecked] at * <;> omega

def sumL : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumL xs

/-- Aggregated reading of "única operação ou … várias operações aparentemente relacionadas".
Source: Lei 83/2017 [decreto] art. 23 n.º 1 b) (vigor 2025-12-27). -/
abbrev AggOccDD (ops : List Nat) : Prop := OccDD (sumL ops)

theorem agg_mono (op : Nat) (ops : List Nat) (h : AggOccDD ops) : AggOccDD (op :: ops) := by
  simp only [AggOccDD, OccDD, sumL] at *; omega

theorem sumL_replicate (n : Nat) : sumL (List.replicate n 1) = n := by
  induction n with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, sumL, ih]; omega

/-- Without aggregation every threshold is evadable: any amount splits into operations each below
all thresholds of art. 23 n.ºs 1–2 (for art. 4 n.º 1 j), m), n) see `aggregation_needed_dealers`). -/
theorem aggregation_needed (v : Nat) :
    ∃ ops : List Nat, sumL ops = v ∧ ∀ o ∈ ops, ¬ OccDD o ∧ ¬ TransferDD o ∧ ¬ GamingDD o := by
  refine ⟨List.replicate v 1, sumL_replicate v, ?_⟩
  intro o ho
  have := List.eq_of_mem_replicate ho
  subst this
  simp only [OccDD, TransferDD, GamingDD]; omega

/-! ### Dealers, art. 4 n.º 1 j), m): mixed cash/other payments (c = cash part, o = other part)

Source: Lei 83/2017 [decreto] art. 4 n.º 1 m) i)–ii) (vigor 2025-12-27)
"i) Em numerário, se o valor da transação for igual ou superior a 3000 (euro);
ii) Através de outro meio de pagamento, se o valor da transação for igual ou superior a 10 000 (euro)" -/

/-- R1: the transaction is "em numerário" only if wholly paid in cash. -/
abbrev DealerR1 (c o : Nat) : Prop := (o = 0 ∧ 300000 ≤ c) ∨ (0 < o ∧ 1000000 ≤ c + o)
/-- R2: cash part ≥ 3 000 € or total ≥ 10 000 €. -/
abbrev DealerR2 (c o : Nat) : Prop := 300000 ≤ c ∨ 1000000 ≤ c + o
/-- R3: each means measured separately. -/
abbrev DealerR3 (c o : Nat) : Prop := 300000 ≤ c ∨ 1000000 ≤ o

theorem dealer_r1_not_monotone (c : Nat) (h1 : 300000 ≤ c) (h2 : c < 999999) :
    DealerR1 c 0 ∧ ¬ DealerR1 c 1 := by
  constructor
  · exact Or.inl ⟨rfl, h1⟩
  · rintro (⟨h, _⟩ | ⟨_, h⟩) <;> omega

theorem dealer_r3_gap (c o : Nat) (hc : c < 300000) (ho : o < 1000000) : ¬ DealerR3 c o := by
  simp only [DealerR3]; omega

theorem dealer_r3_gap_nonempty : ∃ c o, 1000000 ≤ c + o ∧ ¬ DealerR3 c o :=
  ⟨299999, 999999, by decide, by simp only [DealerR3]; omega⟩

/-- Monotone in both components (more cash or more card never removes subjection). -/
def Mono2 (P : Nat → Nat → Prop) : Prop := ∀ c o c' o', c ≤ c' → o ≤ o' → P c o → P c' o'

theorem dealer_r2_mono : Mono2 DealerR2 := by
  intro c o c' o' h1 h2 h; simp only [DealerR2] at *; omega

theorem dealer_r2_contains (c o : Nat) : (DealerR1 c o → DealerR2 c o) ∧ (DealerR3 c o → DealerR2 c o) := by
  simp only [DealerR1, DealerR2, DealerR3]; omega

/-- R2 is the least monotone predicate that contains the literal R1. -/
theorem dealer_r2_least_monotone (P : Nat → Nat → Prop) (hm : Mono2 P)
    (h1 : ∀ c o, DealerR1 c o → P c o) (c o : Nat) (h : DealerR2 c o) : P c o := by
  rcases h with h | h
  · exact hm c 0 c o (Nat.le_refl _) (Nat.zero_le _) (h1 c 0 (Or.inl ⟨rfl, h⟩))
  · by_cases ho : o = 0
    · subst ho; exact h1 c 0 (Or.inl ⟨rfl, by omega⟩)
    · exact h1 c o (Or.inr ⟨by omega, h⟩)

/-- LGT cash ban.
Source: DL 398/1998 [anexo] art. 63-E n.ºs 1 e 3 (vigor 2017-08-23)
"É proibido pagar ou receber em numerário em transações … iguais ou superiores a (euro) 3 000";
"O limite … é de (euro) 10 000 … pagamento … realizado por pessoas singulares não residentes … desde
que não atuem na qualidade de empresários ou comerciantes."
Not modelled: n.º 6 ("não é aplicável nas operações com entidades financeiras cujo objeto legal
compreenda a receção de depósitos, … nos pagamentos decorrentes de decisões ou ordens judiciais e em
situações excecionadas em lei especial") and the stricter n.º 2 (invoices ≥ 1 000 € of 63-C
taxpayers, which only shrinks the lawful set further for non-`nonresPrivate` payers). -/
abbrev CashLawful (nonresPrivate : Bool) (x : Nat) : Prop :=
  if nonresPrivate then x < 1000000 else x < 300000

/-- Source: Lei 83/2017 [decreto] art. 4 n.º 1 n) (vigor 2025-12-27)
"quando o pagamento da transação seja realizado em numerário e o valor daquelas seja igual ou
superior a 3000 (euro)". -/
abbrev Art4n (x : Nat) : Prop := 300000 ≤ x

theorem art4n_lawful_iff (r : Bool) (x : Nat) :
    (CashLawful r x ∧ Art4n x) ↔ (r = true ∧ 300000 ≤ x ∧ x < 1000000) := by
  cases r <;> simp [CashLawful, Art4n] <;> omega

/-- The same 1-cent split defeats the dealer lines of art. 4 n.º 1 j), m) (under R2, cash or other
means) and n), absent the "única operação ou … várias operações" clause. -/
theorem aggregation_needed_dealers (v : Nat) :
    ∃ ops : List Nat, sumL ops = v ∧ ∀ o ∈ ops, ¬ Art4n o ∧ ¬ DealerR2 o 0 ∧ ¬ DealerR2 0 o := by
  refine ⟨List.replicate v 1, sumL_replicate v, ?_⟩
  intro o ho
  have := List.eq_of_mem_replicate ho
  subst this
  simp only [Art4n, DealerR2]; omega

/-- R4: "valor da transação" measured on the total; the cash line applies whenever some cash is used. -/
abbrev DealerR4 (c o : Nat) : Prop := (0 < c ∧ 300000 ≤ c + o) ∨ 1000000 ≤ c + o

/-- R2 is the least monotone repair of R1, but not the only one: R4 is also monotone, contains R1 and
is strictly wider than R2 (e.g. 1 cent cash + 2 999,99 € card). -/
theorem dealer_r4_mono_wider :
    Mono2 DealerR4 ∧ (∀ c o, DealerR1 c o → DealerR4 c o) ∧ (∀ c o, DealerR2 c o → DealerR4 c o) ∧
    (DealerR4 1 299999 ∧ ¬ DealerR2 1 299999) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro c o c' o' h1 h2 h; simp only [DealerR4] at *; omega
  · intro c o h; simp only [DealerR1, DealerR4] at *; omega
  · intro c o h; simp only [DealerR2, DealerR4] at *; omega
  · simp only [DealerR4, DealerR2]; omega

theorem art78_1_redundant (v : Nat) : PrizeDD v ↔ GamingDD v := Iff.rfl

theorem art78_window (v : Nat) : (PrizeDD v ∧ MediatorMay v) ↔ (200000 ≤ v ∧ v < 500000) := Iff.rfl

/-! ### Ownership lines (milli-percent, 100 % = 100000) -/

/-- Source: Lei 83/2017 [decreto] art. 30 n.º 2 a) (vigor 2020-09-01)
"participações representativas de mais de 25 % do capital social". -/
abbrev BoIndicator (p : Nat) : Prop := 25000 < p

/-- Source: Lei 83/2017 [decreto] art. 24 n.º 1 b) v) (vigor 1900-01-01)
"titulares de participações no capital e nos direitos de voto de valor igual ou superior a 5 %". -/
abbrev Identified5 (p : Nat) : Prop := 5000 ≤ p

/-- Source: Lei 83/2017 [decreto] art. 30 n.ºs 6–8 (vigor 2020-09-01): pension funds count when
"pelo menos 2 %" (n.º 6) or "pelo menos 5 %" (n.ºs 7–8). -/
def pensionLine (n : Nat) : Nat := if n = 6 then 2000 else 5000

theorem bo_indicator_identified (p : Nat) (h : BoIndicator p) : Identified5 p := by
  simp only [BoIndicator, Identified5] at *; omega

theorem count_above_le (t : Nat) (xs : List Nat) :
    (t + 1) * (xs.filter (fun x => decide (t < x))).length ≤ sumL xs := by
  induction xs with
  | nil => simp [sumL]
  | cons x xs ih =>
    by_cases h : t < x
    · simp [h, sumL, Nat.mul_succ]; omega
    · simp [h, sumL]; omega

theorem count_atleast_le (t : Nat) (xs : List Nat) :
    t * (xs.filter (fun x => decide (t ≤ x))).length ≤ sumL xs := by
  induction xs with
  | nil => simp [sumL]
  | cons x xs ih =>
    by_cases h : t ≤ x
    · simp [h, sumL, Nat.mul_succ]; omega
    · simp [h, sumL]; omega

theorem at_most_three_direct_bo (xs : List Nat) (h : sumL xs ≤ 100000) :
    (xs.filter (fun x => decide (25000 < x))).length ≤ 3 := by
  have := count_above_le 25000 xs; omega

theorem at_most_twenty_holders (xs : List Nat) (h : sumL xs ≤ 100000) :
    (xs.filter (fun x => decide (5000 ≤ x))).length ≤ 20 := by
  have := count_atleast_le 5000 xs; omega

/-! ## 2. Time limits -/

/-- Same day and month, `k` years later (the act counts in whole years and gives no 29 February rule). -/
def plusYears (t : Date) (k : Nat) : Date := ⟨t.y + k, t.m, t.d⟩

/-- Multi-year periods of the act, in years.
Source: Lei 83/2017 [decreto] art. 51 n.ºs 1–2 (vigor 2020-09-01) "por um período de sete anos";
art. 144 n.º 3, art. 146 n.º 1 h) (vigor 2020-09-01) "sete anos"; art. 40 n.º 2 (vigor 2020-09-01)
"não devendo ser superior a cinco anos"; art. 166 n.ºs 1, 6 (vigor 1900-01-01) "cinco anos";
art. 172 n.º 1 b)–d) (vigor 1900-01-01) "dois anos", "três anos"; art. 175 n.º 3 (vigor 1900-01-01)
"entre dois e cinco anos"; art. 178 n.º 5 (vigor 1900-01-01) "durante cinco anos".
For the ranges (40 n.º 2, 172, 175 n.º 3) only the endpoints are listed; a 4-year value inside a range
is permitted by the text and is not covered by `feb29_periods_invalid`. -/
def actPeriods : List Nat := [7, 5, 2, 3]

theorem leap_plus_period_invalid (y k : Nat) (hk : k % 4 ≠ 0) (h : Date.isLeap y = true) :
    Date.valid ⟨y + k, 2, 29⟩ = false := by
  have hy : y % 4 = 0 := by
    unfold Date.isLeap at h
    by_cases h4 : y % 4 = 0
    · exact h4
    · have h400 : y % 400 ≠ 0 := by omega
      simp [h4, h400] at h
  have hk4 : (y + k) % 4 ≠ 0 := by omega
  have hk400 : (y + k) % 400 ≠ 0 := by omega
  simp [Date.valid, Date.daysInMonth, Date.isLeap, hk4, hk400]

theorem feb29_periods_invalid (y : Nat) (h : Date.isLeap y = true) :
    ∀ k ∈ actPeriods, Date.valid (plusYears ⟨y, 2, 29⟩ k) = false := by
  intro k hk
  simp only [actPeriods, List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl <;>
    exact leap_plus_period_invalid y _ (by decide) h

/-- Source: Lei 83/2017 [decreto] art. 188 n.º 2 (vigor 2020-09-01)
"os prazos previstos no artigo 51.º são ampliados pelo tempo da duração do processo, com a data
limite de 25 de junho de 2025." -/
def cap188 : Date := ⟨2025, 6, 25⟩

/-- Reading T: the cap bounds the whole (extended) retention period, which otherwise runs to the later
of the 7-year end and the end of the pending process `proc` ("ampliados pelo tempo da duração do
processo"). Dates compared by `Date.key`. -/
def endTotal (start proc : Date) : Nat := min (max (plusYears start 7).key proc.key) cap188.key
/-- Reading E: the cap bounds only the extension; the 7 years of art. 51 are untouched. -/
def endExt (start proc : Date) : Nat :=
  max (plusYears start 7).key (min (max (plusYears start 7).key proc.key) cap188.key)

theorem art188_total_cap_shortens (start proc : Date) (h : (⟨2018, 6, 25⟩ : Date).key < start.key) :
    endTotal start proc < (plusYears start 7).key := by
  simp [endTotal, plusYears, Date.key, cap188] at *; omega

/-- Holds by construction of reading E (stated for contrast with `art188_total_cap_shortens`). -/
theorem art188_ext_reading_ok (start proc : Date) :
    (plusYears start 7).key ≤ endExt start proc ∧
      endExt start proc ≤ max (plusYears start 7).key cap188.key := by
  simp only [endExt]; omega

/-! ### Business days (day numbers as in `Date.toDays`; `Date.weekday` is `(n + 2) % 7`, so
`(n + 3) % 7 = 5` means `n` is a Friday and `(n + 3) % 7 = 6` that `n` is a Saturday) -/

/-- The next business day strictly after day `n` (holidays ignored). -/
def nextBD (n : Nat) : Nat :=
  if (n + 3) % 7 = 5 then n + 3 else if (n + 3) % 7 = 6 then n + 2 else n + 1

-- Sanity: Fri 11 Dec 2026 → Mon 14 Dec; Sat 12 → Mon 14; Wed 9 → Thu 10.
example : Date.ofDays (nextBD (Date.toDays ⟨2026, 12, 11⟩)) = ⟨2026, 12, 14⟩ := by decide
example : Date.ofDays (nextBD (Date.toDays ⟨2026, 12, 12⟩)) = ⟨2026, 12, 14⟩ := by decide
example : Date.ofDays (nextBD (Date.toDays ⟨2026, 12, 9⟩)) = ⟨2026, 12, 10⟩ := by decide

def addBD (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextBD (addBD n k)

theorem nextBD_shift (n : Nat) : nextBD (n + 7) = nextBD n + 7 := by
  unfold nextBD
  have : (n + 7 + 3) % 7 = (n + 3) % 7 := by omega
  rw [this]; split <;> (try split) <;> omega

theorem nextBD_mono (n m : Nat) (h : n ≤ m) : nextBD n ≤ nextBD m := by
  unfold nextBD; split <;> split <;> (try split) <;> (try split) <;> omega

theorem nextBD_gt (n : Nat) : n < nextBD n := by
  unfold nextBD; split <;> (try split) <;> omega

theorem addBD_shift (n k : Nat) : addBD (n + 7) k = addBD n k + 7 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [addBD, ih, nextBD_shift]

theorem addBD_add (n a b : Nat) : addBD (addBD n a) b = addBD n (a + b) := by
  induction b with
  | zero => rfl
  | succ b ih => simp [addBD, ih]

theorem addBD_mono (n m k : Nat) (h : n ≤ m) : addBD n k ≤ addBD m k := by
  induction k with
  | zero => exact h
  | succ k ih => exact nextBD_mono _ _ ih

theorem addBD_strict (n k : Nat) : addBD n k < addBD n (k + 1) := nextBD_gt _

theorem addBD_red (n k : Nat) : addBD n k = addBD (n % 7) k + 7 * (n / 7) := by
  have key : ∀ q r, addBD (r + 7 * q) k = addBD r k + 7 * q := by
    intro q r
    induction q with
    | zero => rfl
    | succ q ih =>
      rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega, addBD_shift, ih]; omega
  have := key (n / 7) (n % 7)
  rw [show n % 7 + 7 * (n / 7) = n by omega] at this
  exact this

/-- Source: Lei 83/2017 [decreto] art. 47 n.º 4 (vigor 2020-09-01) "no prazo de três dias úteis a
contar do recebimento das comunicações". -/
def uifDays : Nat := 3
/-- Source: Lei 83/2017 [decreto] art. 48 n.º 1 (vigor 2020-09-01) "Nos quatro dias úteis seguintes à
remessa da informação". -/
def dciapDays : Nat := 4
/-- Source: Lei 83/2017 [decreto] art. 47 n.º 5 a) (vigor 2020-09-01) "no prazo de sete dias úteis a
contar da comunicação referida no n.º 2". -/
def releaseDays : Nat := 7
/-- Source: Lei 83/2017 [decreto] art. 49 n.º 1 (vigor 2020-09-01) "no prazo de dois dias úteis após
a sua prolação". -/
def confirmDays : Nat := 2

/-- UIF uses its full window, DCIAP uses its full window: ends exactly at the release day. -/
theorem art47_chain_exact (n : Nat) :
    addBD (addBD n uifDays) dciapDays = addBD n releaseDays := by
  simp [addBD_add, uifDays, dciapDays, releaseDays]

/-- Any earlier use of the windows stays within the release day. -/
theorem art47_chain_within (n u d : Nat) (hu : u ≤ uifDays) (hd : d ≤ dciapDays) :
    addBD (addBD n u) d ≤ addBD n releaseDays := by
  rw [addBD_add]
  have : ∀ a b, a ≤ b → addBD n a ≤ addBD n b := by
    intro a b hab
    induction b with
    | zero => have : a = 0 := by omega
              subst this; exact Nat.le_refl _
    | succ b ih =>
      by_cases h : a = b + 1
      · subst h; exact Nat.le_refl _
      · exact Nat.le_trans (ih (by omega)) (Nat.le_of_lt (addBD_strict n b))
  exact this _ _ (by simp [uifDays, dciapDays, releaseDays] at *; omega)

/-- If the UIF receives the communication on or after the next business day, the DCIAP's full window
ends strictly after the entity is free to execute. -/
theorem art47_receipt_delay_overrun (n r : Nat) (h : addBD n 1 ≤ r) :
    addBD n releaseDays < addBD (addBD r uifDays) dciapDays := by
  rw [addBD_add]
  have h1 : addBD (addBD n 1) 7 ≤ addBD r 7 := addBD_mono _ _ _ h
  rw [addBD_add] at h1
  have h2 := addBD_strict n 7
  simp [releaseDays, uifDays, dciapDays] at *
  omega

/-- 7 business days span 9 to 11 calendar days. -/
theorem span7 (n : Nat) : n + 9 ≤ addBD n 7 ∧ addBD n 7 ≤ n + 11 := by
  rw [addBD_red]
  have h : n % 7 < 7 := Nat.mod_lt _ (by decide)
  have : ∀ r, r < 7 → r + 9 ≤ addBD r 7 ∧ addBD r 7 ≤ r + 11 := by decide
  have := this _ h
  omega

/-- Latest day a temporary suspension (decided on the last DCIAP day) can stand unconfirmed. -/
theorem art49_latest_confirmation (n : Nat) :
    addBD (addBD n releaseDays) confirmDays = addBD n 9 := by
  simp [addBD_add, releaseDays, confirmDays]

/-! ## 3. Coima frames (art. 170) -/

/-- Sectors of art. 170 n.º 1 a)–e). -/
inductive Sector | a | b | c | d | e
  deriving DecidableEq, Repr

inductive Person | legal | natural
  deriving DecidableEq, Repr

/-- (min, max) in cents.
Source: Lei 83/2017 [decreto] art. 170 n.º 1 a)–e) (vigor 2020-09-01)
"a) … instituição de crédito ou instituição financeira: i) … (euro) 50 000 a (euro) 5 000 000, se o
agente for uma pessoa coletiva …; ii) … (euro) 25 000 a (euro) 5 000 000, se … pessoa singular;
b) … outra entidade financeira: i) (euro) 25 000 a (euro) 2 500 000 …; ii) (euro) 12 500 a (euro)
2 500 000 …; c) … alíneas a) a c) do n.º 1 do artigo 4.º: i) (euro) 50 000 a (euro) 1 000 000 …;
ii) (euro) 25 000 a (euro) 1 000 000 …; d) … outra entidade não financeira, com exceção dos
contabilistas certificados, dos advogados, dos solicitadores e dos notários: i) (euro) 5 000 a (euro)
1 000 000 …; ii) (euro) 2 500 a (euro) 1 000 000 …; e) … que não se enquadre nas situações previstas
nas alíneas anteriores: i) 3000 (euro) a 1 000 000 (euro) …; ii) 1000 (euro) a 500 000 (euro) …" -/
def frame170 : Sector → Person → Nat × Nat
  | .a, .legal => (5000000, 500000000)
  | .a, .natural => (2500000, 500000000)
  | .b, .legal => (2500000, 250000000)
  | .b, .natural => (1250000, 250000000)
  | .c, .legal => (5000000, 100000000)
  | .c, .natural => (2500000, 100000000)
  | .d, .legal => (500000, 100000000)
  | .d, .natural => (250000, 100000000)
  | .e, .legal => (300000, 100000000)
  | .e, .natural => (100000, 50000000)

/-- Applicable frame.
`grave = true`: art. 169-A; `false`: art. 169, "sendo os valores máximos reduzidos a metade"
(Source: Lei 83/2017 [decreto] art. 170 n.º 2, vigor 2020-09-01).
`negl`: "o limite máximo da coima … é reduzido para metade" (art. 164 n.º 2, vigor 1900-01-01).
`att`: "especialmente atenuada" (art. 164 n.º 3) read with RGCO art. 18 n.º 3 (DL 433/1982 [corpo],
vigor 1995-10-01) "os limites máximo e mínimo da coima são reduzidos para metade".
Modelling choice: the three reductions are applied cumulatively (the act does not say whether they
stack), with integer division on cents (exact for all constants of `frame170`). -/
def frame (s : Sector) (p : Person) (grave negl att : Bool) : Nat × Nat :=
  let (lo, hi) := frame170 s p
  let hi1 := if grave then hi else hi / 2
  let hi2 := if negl then hi1 / 2 else hi1
  if att then (lo / 2, hi2 / 2) else (lo, hi2)

def halvings (grave negl att : Bool) : Nat :=
  (if grave then 0 else 1) + (if negl then 1 else 0) + (if att then 1 else 0)

theorem frame_coherent (s : Sector) (p : Person) (g n a : Bool) :
    5 * (frame s p g n a).1 ≤ (frame s p g n a).2 := by
  cases s <;> cases p <;> cases g <;> cases n <;> cases a <;> decide

theorem frame_ratio_tight : 5 * (frame .c .legal false true true).1 = (frame .c .legal false true true).2 := by
  decide

theorem legal_dominates_natural (s : Sector) (g n a : Bool) :
    (frame s .natural g n a).1 < (frame s .legal g n a).1 ∧
    (frame s .natural g n a).2 ≤ (frame s .legal g n a).2 := by
  cases s <;> cases g <;> cases n <;> cases a <;> decide

theorem natural_max_lower_iff_e (s : Sector) :
    (frame170 s .natural).2 < (frame170 s .legal).2 ↔ s = .e := by
  cases s <;> decide

theorem sectors_b_c_incomparable (p : Person) :
    (frame170 .b p).1 < (frame170 .c p).1 ∧ (frame170 .c p).2 < (frame170 .b p).2 := by
  cases p <;> decide

/-- Strict domination of the residual e) frame by the d) frame, for every person and combination. -/
theorem carveout_milder (p : Person) (g n a : Bool) :
    (frame .e p g n a).1 < (frame .d p g n a).1 ∧ (frame .e p g n a).2 ≤ (frame .d p g n a).2 := by
  cases p <;> cases g <;> cases n <;> cases a <;> decide

/-- Entities of art. 4 n.º 1 (and the financial categories of art. 3) as they map to 170 n.º 1. -/
inductive Entity
  | creditInst | finInst | otherFin
  | casinoBingo | betting | online
  | realEstate | auditor | contabilista | taxConsultant
  | advogado | solicitador | notario | otherLegalProf
  | tcsp | sportsAgent | auctioneer | artDealer | diamonds | cashTransport | hvDealer | cashTrader
  | outsider
  deriving DecidableEq, Repr

/-- Source: Lei 83/2017 [decreto] art. 170 n.º 1 a)–e) (vigor 2020-09-01) with art. 4 n.º 1 a)–n)
(vigor 2025-12-27). -/
def sectorOf : Entity → Sector
  | .creditInst | .finInst => .a
  | .otherFin => .b
  | .casinoBingo | .betting | .online => .c
  | .contabilista | .advogado | .solicitador | .notario | .outsider => .e
  | _ => .d

/-- Art. 4 n.º 1 alínea (as a letter index) of the non-financial entities. -/
def art4Alinea : Entity → Option Char
  | .casinoBingo => some 'a' | .betting => some 'b' | .online => some 'c' | .realEstate => some 'd'
  | .auditor | .contabilista | .taxConsultant => some 'e'
  | .advogado | .solicitador | .notario | .otherLegalProf => some 'f'
  | .tcsp => some 'g' | .sportsAgent => some 'h' | .auctioneer => some 'i' | .artDealer => some 'j'
  | .diamonds => some 'k' | .cashTransport => some 'l' | .hvDealer => some 'm' | .cashTrader => some 'n'
  | _ => none

theorem carveout_splits_alineas :
    art4Alinea .auditor = art4Alinea .contabilista ∧ sectorOf .auditor ≠ sectorOf .contabilista ∧
    art4Alinea .otherLegalProf = art4Alinea .advogado ∧ sectorOf .otherLegalProf ≠ sectorOf .advogado := by
  decide

/-- RGCO art. 27 a) threshold. Source: DL 433/1982 [corpo] art. 27 a) (vigor 2001-12-29)
"Cinco anos, quando se trate de contra-ordenação a que seja aplicável uma coima de montante máximo
igual ou superior a (euro) 49879,79". -/
def rgco27a : Nat := 4987979

theorem rgco27_would_give_five_years (s : Sector) (p : Person) (g n a : Bool) :
    rgco27a ≤ (frame s p g n a).2 := by
  cases s <;> cases p <;> cases g <;> cases n <;> cases a <;> decide

theorem lowest_max : (frame .e .natural false true true).2 = 6250000 := by decide

/-- RGCO defaults (for comparison). Source: DL 433/1982 [corpo] art. 17 n.ºs 1–2 (vigor 2002-01-01)
"o montante mínimo da coima aplicável às pessoas singulares é de (euro) 3,74 e o máximo de (euro)
3740,98"; "o montante máximo da coima aplicável às pessoas colectivas é de (euro) 44891,81". -/
def rgcoMaxNat : Nat := 374098
def rgcoMaxLeg : Nat := 4489181

/-- Lei 83 minima that already exceed the RGCO default maxima: exactly sectors a), c) for legal
persons and a), b), c) for natural persons. -/
theorem minimum_exceeds_rgco_max (s : Sector) :
    (rgcoMaxLeg < (frame170 s .legal).1 ↔ (s = .a ∨ s = .c)) ∧
    (rgcoMaxNat < (frame170 s .natural).1 ↔ (s = .a ∨ s = .b ∨ s = .c)) := by
  cases s <;> decide

/-! ### Prescription (art. 166) -/

/-- Suspension cap in months.
Source: Lei 83/2017 [decreto] art. 166 n.ºs 4–5 (vigor 1900-01-01)
"a) 30 meses, quando as infrações sejam puníveis com coima até (euro) 1 000 000; b) Cinco anos,
quando … superior a (euro) 1 000 000."; "elevado para o dobro se tiver havido recurso para o
Tribunal Constitucional." -/
def suspCap (maxC : Nat) (tc : Bool) : Nat :=
  (if maxC ≤ 100000000 then 30 else 60) * (if tc then 2 else 1)

theorem long_susp_iff (s : Sector) (p : Person) (g n a : Bool) :
    100000000 < (frame s p g n a).2 ↔
      ((s = .a ∧ halvings g n a ≤ 2) ∨ (s = .b ∧ halvings g n a ≤ 1)) := by
  cases s <;> cases p <;> cases g <;> cases n <;> cases a <;> decide

theorem d_boundary_inclusive (p : Person) :
    (frame .d p true false false).2 = 100000000 ∧ suspCap (frame .d p true false false).2 false = 30 := by
  cases p <;> decide

/-- Art. 171 elevation (benefit `b`, turnover `T`, all in cents; eligibility = 171 n.º 2).
Source: Lei 83/2017 [decreto] art. 171 n.ºs 1, 2, 4 (vigor 2020-09-01)
"este limite é elevado para aquele montante" (dobro do benefício); "elevados para o montante
correspondente a 10 % do volume de negócios anual total"; "prevalece como limite máximo o montante
mais elevado." -/
def lim171 (base b T : Nat) (elig : Bool) : Nat :=
  max base (max (2 * b) (if elig then T / 10 else 0))

/-- Literal sequential application, n.º 1 then n.º 2 (each compares to the art. 170 limit). -/
def seq12 (base b T : Nat) (elig : Bool) : Nat :=
  let l1 := if base < 2 * b then 2 * b else base
  if elig ∧ base < T / 10 then T / 10 else l1

/-- Literal sequential application, n.º 2 then n.º 1. -/
def seq21 (base b T : Nat) (elig : Bool) : Nat :=
  let l2 := if elig ∧ base < T / 10 then T / 10 else base
  if base < 2 * b then 2 * b else l2

theorem seq_readings_conflict (base b T : Nat) (h1 : base < T / 10) (h2 : T / 10 < 2 * b) :
    seq12 base b T true = T / 10 ∧ seq21 base b T true = 2 * b ∧ seq12 base b T true < seq21 base b T true := by
  have h3 : base < 2 * b := by omega
  simp [seq12, seq21, h1, h3]; omega

theorem n4_is_max_of_orders (base b T : Nat) (elig : Bool) :
    lim171 base b T elig = max (seq12 base b T elig) (seq21 base b T elig) := by
  cases elig <;> simp only [lim171, seq12, seq21, Nat.max_def] <;> simp <;> (repeat' split) <;> omega

theorem lim171_mono (base b b' T T' : Nat) (elig : Bool) (hb : b ≤ b') (hT : T ≤ T') :
    lim171 base b T elig ≤ lim171 base b' T' elig := by
  have : T / 10 ≤ T' / 10 := Nat.div_le_div_right hT
  cases elig <;> simp only [lim171, Nat.max_def] <;> simp <;> (repeat' split) <;> omega

theorem lim171_ge (base b T : Nat) (elig : Bool) :
    base ≤ lim171 base b T elig ∧ 2 * b ≤ lim171 base b T elig := by
  simp only [lim171]
  exact ⟨Nat.le_max_left _ _, Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)⟩

/-- Under the "elevated maximum" reading of 166 n.º 4, any benefit above 500 000 € moves sectors
c)–e) (abstract cap 30 months) to the 5-year cap. -/
theorem susp_readings_differ (s : Sector) (p : Person) (g n a : Bool) (b T : Nat) (elig tc : Bool)
    (hs : s = .c ∨ s = .d ∨ s = .e) (hb : 50000000 < b) :
    suspCap (frame s p g n a).2 tc < suspCap (lim171 (frame s p g n a).2 b T elig) tc := by
  have h1 : (frame s p g n a).2 ≤ 100000000 := by
    rcases hs with rfl | rfl | rfl <;> cases p <;> cases g <;> cases n <;> cases a <;> decide
  have h2 : 100000000 < lim171 (frame s p g n a).2 b T elig := by
    have := (lim171_ge (frame s p g n a).2 b T elig).2; omega
  have h3 : ¬ lim171 (frame s p g n a).2 b T elig ≤ 100000000 := by omega
  simp only [suspCap]
  cases tc <;> simp [h1, h3]

/-- 171 n.º 2 eligibility: legal persons in sectors a) and c) only. -/
def elig171 (s : Sector) (p : Person) : Bool :=
  p == .legal && (s == .a || s == .c)

theorem turnover_c_exceeds_b (b T : Nat) (hT : 2500000010 ≤ T) (hb : 2 * b < T / 10) :
    lim171 (frame170 .b .legal).2 b T (elig171 .b .legal) <
    lim171 (frame170 .c .legal).2 b T (elig171 .c .legal) := by
  have : 250000000 < T / 10 := by omega
  simp only [lim171, frame170, elig171, Nat.max_def]; simp; (repeat' split) <;> omega

/-- Art. 167 n.º 4: "A coima deve, sempre que possível, exceder o benefício económico". With 171 n.º 1
this is always possible when the benefit is determinable and positive. -/
theorem art167_4_always_possible (lo base b T : Nat) (elig : Bool) (hlo : lo ≤ base) (hb : 0 < b) :
    ∃ c, lo ≤ c ∧ c ≤ lim171 base b T elig ∧ b < c :=
  ⟨lim171 base b T elig, Nat.le_trans hlo (lim171_ge base b T elig).1, Nat.le_refl _,
    by have := (lim171_ge base b T elig).2; omega⟩

/-- RGCO art. 18 n.º 2 (DL 433/1982 [corpo], vigor 1995-10-01): "pode este elevar-se até ao montante
do benefício, não devendo todavia a elevação exceder um terço do limite máximo". -/
def lim18 (base b : Nat) : Nat := max base (min b (base + base / 3))

theorem rgco18_benefit_unreachable (base b c : Nat) (hb : base + base / 3 < b) (hc : c ≤ lim18 base b) :
    c < b := by
  simp only [lim18, Nat.max_def, Nat.min_def] at hc; (repeat' split at hc) <;> omega

/-- Source: Lei 83/2017 [decreto] art. 184 n.º 1 (vigor 1900-01-01) "o limite máximo desta é elevado
para o dobro, no caso do montante correspondente ao benefício económico … ser determinável e
superior a (euro) 500 000." -/
def lim184 (m b : Nat) : Nat := if 50000000 < b then 2 * m else m

theorem art184_cliff (m : Nat) : lim184 m 50000000 = m ∧ lim184 m 50000001 = 2 * m := by
  simp [lim184]

/-! ### Accessory sanctions, suspension of execution -/

/-- Months. Source: Lei 83/2017 [decreto] art. 172 n.º 1 b)–d) (vigor 1900-01-01)
"b) Encerramento, por um período até dois anos …; c) Interdição, por um período até três anos …;
d) Inibição, por um período até três anos …". -/
def acc172 : Char → Nat
  | 'b' => 24 | 'c' => 36 | 'd' => 36 | _ => 0

/-- Source: DL 433/1982 [corpo] art. 21 n.º 2 (vigor 1995-10-01) "têm a duração máxima de dois anos". -/
def rgco21Max : Nat := 24

theorem accessory_exceeds_rgco21 :
    acc172 'b' = rgco21Max ∧ rgco21Max < acc172 'c' ∧ rgco21Max < acc172 'd' := by decide

/-- Source: Lei 83/2017 [decreto] art. 174 n.º 5 (vigor 1900-01-01) "é descontado no cumprimento da
sanção acessória o tempo de duração da suspensão preventiva." -/
def remaining174 (sanction prev : Nat) : Nat := sanction - prev

theorem discount_sound (s p : Nat) :
    remaining174 s p ≤ s ∧ s ≤ remaining174 s p + p ∧ (p ≤ s → remaining174 s p + p = s) := by
  simp only [remaining174]; omega

/-- Source: Lei 83/2017 [decreto] art. 175 n.º 3 (vigor 1900-01-01) "O tempo de suspensão é fixado
entre dois e cinco anos, contando-se o seu início a partir da data em que a decisão condenatória se
torne definitiva"; art. 166 n.º 6 "O prazo de prescrição das coimas … é de cinco anos, a contar do dia
em que a decisão administrativa se torne definitiva". Months from the same day. -/
def suspMin : Nat := 24
def suspMax : Nat := 60
def coimaPresc : Nat := 60

/-- Execution after a failed suspension is possible at some month `t` with `s ≤ t` and (without a
suspension of the coima's prescription) `t < 60`. -/
theorem exec_window_iff (s : Nat) (_h : suspMin ≤ s ∧ s ≤ suspMax) :
    (∃ t, s ≤ t ∧ t < coimaPresc) ↔ s < suspMax := by
  simp only [coimaPresc, suspMax]
  constructor
  · rintro ⟨t, h1, h2⟩; omega
  · intro h; exact ⟨s, Nat.le_refl _, h⟩

/-- With RGCO art. 30 a) ("A prescrição da coima suspende-se durante o tempo em que: a) Por força da
lei a execução não pode começar", DL 433/1982 [corpo], vigor 1900-01-01) the window always exists. -/
theorem exec_window_with_rgco30 (s : Nat) : ∃ t, s ≤ t ∧ t < s + coimaPresc :=
  ⟨s, Nat.le_refl _, by simp [coimaPresc]⟩

/-- Longest procedure life (months) under RGCO 28 n.º 3 (DL 433/1982 [corpo], vigor 2001-12-29:
"o prazo da prescrição acrescido de metade") plus the 166 n.º 4–5 suspension cap. -/
def maxProcMonths (maxC : Nat) (tc : Bool) : Nat := 60 + 30 + suspCap maxC tc

theorem maxProc_bounds (maxC : Nat) (tc : Bool) :
    120 ≤ maxProcMonths maxC tc ∧ maxProcMonths maxC tc ≤ 210 := by
  cases tc <;> simp only [maxProcMonths, suspCap] <;> split <;> simp

/-! ## 4. Crimes (arts. 157–158) against the Código Penal general part -/

/-- Months of prison. Source: Lei 83/2017 [decreto] art. 157 n.º 1 a) and art. 158 n.º 1 a)
(vigor 2025-12-27) "com pena de prisão até três anos ou com pena de multa, nos termos gerais". -/
def crimeMax : Nat := 36
/-- Source: art. 157 n.º 2 / 158 n.º 2 "a pena prevista na alínea a) … é reduzida a 1/3 no seu limite
máximo". -/
def crimeMaxNegl : Nat := crimeMax / 3

/-- Source: DL 48/1995 [corpo] art. 23 n.º 1 (vigor 1900-01-01) "a tentativa só é punível se ao crime
consumado respectivo corresponder pena superior a 3 anos de prisão". -/
def attemptPunishable (maxMonths : Nat) : Prop := 36 < maxMonths

theorem attempt_crime_not_punishable : ¬ attemptPunishable crimeMax := by
  simp [attemptPunishable, crimeMax]

/-- Legal-person fine frames (days).
Source: DL 48/1995 [corpo] art. 90-B n.º 2 (vigor 2022-03-21) "Um mês de prisão corresponde … a 10
dias de multa"; n.º 3 "Sempre que a pena aplicável às pessoas singulares estiver determinada
exclusiva ou alternativamente em multa, são aplicáveis … os mesmos dias de multa"; art. 47 n.º 1
(vigor 2007-09-15) "o limite mínimo de 10 dias e o máximo de 360"; art. 41 n.º 1 minimum 1 month;
Lei 83/2017 art. 157 n.º 1 b) "pena de multa com um limite mínimo não inferior a 50 dias". -/
def legalFineConv (prisonMax : Nat) : Nat × Nat := (max 50 (10 * 1), 10 * prisonMax)
def legalFineSame : Nat × Nat := (max 50 10, 360)

theorem cp90B_dolo_agree : legalFineConv crimeMax = legalFineSame := by decide

/-- For negligence 157 n.º 2 reduces only "a pena prevista na alínea a)"; referenced through 90-B
n.º 2 the legal-person maximum follows (120 days), through n.º 3 it does not (360). -/
theorem cp90B_negl_differ :
    legalFineConv crimeMaxNegl = (50, 120) ∧ legalFineSame = (50, 360) := by decide

theorem legal_fine_coherent (m : Nat) (h : 5 ≤ m) :
    (legalFineConv m).1 ≤ (legalFineConv m).2 := by
  simp [legalFineConv]; omega

/-! ## 5. Classification table: art. 169 a)–k) vs art. 169-A (cited article, número; 0 = whole article;
    article N-A is encoded as 10·N + 1, e.g. 62-A = 621) -/

/-- Source: Lei 83/2017 [decreto] art. 169 a)–k) (vigor 2025-12-27), Lei 83 provisions only
(EU-regulation citations omitted). a) 14 n.º 3 c) [omitted: shared at número level with 169-A e),
14 n.º 3 a)–b); disjoint only at alínea level], 15 n.º 3; b) 20 n.ºs 1–4, 7; c) 45 n.º 1;
d) 46; e) 47 n.º 6, 52 n.º 4; f) 57 n.º 2; g) 59; h) 114 n.º 2; j) 152; k) 156. -/
def cites169 : List (Nat × Nat) :=
  [(15,3),(20,1),(20,2),(20,3),(20,4),(20,7),(45,1),(46,0),(47,6),(52,4),(57,2),(59,0),(114,2),
   (152,0),(156,0)]

/-- Source: Lei 83/2017 [decreto] art. 169-A a)–ffff) (vigor 2025-12-27), Lei 83 provisions only.
(14 n.º 3 a)–b) are recorded only through n.ºs 1–2 since (14,3) is shared at alínea level with 169 a);
169 a) cites alínea c), 169-A e) alíneas a)–b), so they too are disjoint.) -/
def cites169A : List (Nat × Nat) :=
  [(10,0),(11,3),(12,0),(13,2),(13,3),(14,1),(14,2),(15,2),(16,1),(16,7),(16,2),(16,3),(16,4),(16,5),
   (16,6),(16,8),(17,1),(17,2),(17,3),(18,0),(19,0),(20,6),(21,0),(22,1),(22,2),(22,3),(22,4),(22,5),
   (22,6),(22,8),(621,0),(23,0),(24,0),(25,0),(26,0),(27,0),(76,0),(77,0),(28,0),(29,1),(29,2),(29,3),
   (29,4),(29,6),(31,0),(32,0),(34,2),(34,3),(35,0),(36,0),(37,0),(38,0),(39,0),(40,0),(41,0),(42,0),
   (43,1),(43,2),(44,0),(47,1),(47,2),(47,3),(47,5),(48,0),(49,0),(50,1),(50,2),(50,3),(50,4),(50,6),
   (51,1),(51,2),(51,3),(51,5),(52,1),(53,0),(54,1),(54,5),(54,6),(55,1),(55,2),(55,3),(55,4),(75,0),
   (12,4),(14,4),(17,4),(20,5),(29,5),(43,3),(45,2),(47,7),(50,5),(52,5),(55,5),(56,3),(56,6),(63,0),
   (64,0),(65,0),(66,1),(66,2),(66,3),(68,0),(69,0),(70,0),(71,0),(72,2),(73,1),(78,0),(107,3),
   (108,4),(112,0),(144,0),(146,1),(147,1),(147,2),(148,0),(149,0),(150,0),(1501,0),(151,1),(151,2),
   (153,0),(54,0),(711,0)]

/-- Two citations overlap if same article and (same número, or one of them is the whole article). -/
def overlaps (x y : Nat × Nat) : Bool := x.1 == y.1 && (x.2 == y.2 || x.2 == 0 || y.2 == 0)

theorem cls_disjoint : cites169.all (fun x => cites169A.all (fun y => !overlaps x y)) = true := by
  decide

/-- Art. 157 n.º 1 punishes disclosure of the elements of "alíneas a) a d) do n.º 1 do artigo 54.º";
the breach of 54 n.º 1 is cited in 169-A (gg) "dever de não divulgação previsto no n.º 1 do artigo
54.º"), and by art. 164 n.ºs 1, 3 ("A tentativa … sempre puníveis"; "especialmente atenuada") the
attempt coima frame is non-empty in every sector, person, class and negligence combination. The
attempted crime itself is not punishable (CP 23 n.º 1). -/
theorem attempt_crime_vs_coima :
    ¬ attemptPunishable crimeMax ∧ (54, 1) ∈ cites169A ∧
    ∀ s p g n, 0 < (frame s p g n true).1 ∧ (frame s p g n true).1 ≤ (frame s p g n true).2 := by
  refine ⟨attempt_crime_not_punishable, by decide, ?_⟩
  intro s p g n
  cases s <;> cases p <;> cases g <;> cases n <;> decide

end Law.Financeiro.Branqueamento
