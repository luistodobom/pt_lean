import Law.Common

/-!
# CPC — declarative process: mandate, court office, deserção, interim relief, petição, contestação,
# audiência prévia, witnesses, sentence (Lei 41/2013, anexo)

(1) **What is formalized.** From the consolidated CPC (`Lei 41/2013` [anexo], latest vigor):
* a specification-level deadline kernel re-stating arts. 138 n.ºs 1–3, 139 n.º 5 and 142
  (`cnt`, `IsTermo`, `IsRoll`) with monotonicity / uniqueness / composition lemmas, plus a
  computable counterpart (`walk`, `roll`, `termo138`) with the fixed judicial holidays of
  Lei 62/2013 art. 28;
* mandate: 44–47 (special powers, substabelecimento with/without reserve, renúncia), 46;
* acts of magistrates and court office: 155 (recording), 156 n.ºs 4–5, 162, 164 n.º 2 b), 165–166,
  171, 176;
* deserção (281) against the stoppage caducidade of interim relief (373 n.º 1 b));
* interim relief 362–409: 363, 365–366, 368–369, 371, 373 (all heads), 374, 376, 378, 380–381,
  385–386, 389, 393, 395–398;
* petição inicial and filing date: 552 n.ºs 6, 9, 10; 558 n.ºs 1–2; 560; 590 n.º 1; 565; with
  CC (DL 47344/1966) art. 323 n.ºs 1–2;
* revelia, contestação, réplica: 567–569, 572 d), 574, 575 n.º 2, 582, 584–585, 588;
* audiência prévia 591, 593 and the witness list 598 n.º 2; witness limits 511 n.ºs 1–3;
  sentence period 607 n.º 1.

(2) **FINDINGS** (all proved; days are counted with the re-stated 138/142 kernel where stated).
* `caducidade373_readings`, `leitura_urgente_mais_severa`: whether the 30 days of 373 n.º 1 a) run
  in the judicial holidays (cautelares are urgent) or not (the main action is not) is decisive —
  after a notification on 10 July 2026 the action is due on 10 Aug 2026 vs 25 Sep 2026; in
  general (any suspension calendar, any closed-day predicate) the urgent reading is never later,
  so every measure surviving it survives the other
  (`leitura_urgente_exemplo`: a filing on 1 Sep 2026 lapses only under the urgent reading).
* `sobrevive_iff_min`, `caduca_antitone_termo`: caducidade of the measure as a function of the
  main-action deadline — a filed measure survives iff the filing day ≤ min(373 term, substantive
  caducidade term of the main action); a later 373 term can only save measures.
* `deserta_implica_caduca`, `janela_caduca_nao_deserta`, `seis_meses_dias`: "mais de seis meses"
  (281) is 181–184 days; every stoppage deserting the instance has already lapsed the measure, and
  there is a window of 31 days … six months where the measure is gone but the action alive (one
  stoppage for both rules, i.e. attributable to the requerente).
* `cap366_binds_iff`, `oposicao_vs_contestacao`: the 10-day cap on the dilação in interim relief
  binds exactly for service in the Autonomous Regions or abroad; the opposition always ends ≥ 20
  days before the corresponding contestação.
* `recusa381_mais_ampla`: the refusal test for suspension of resolutions (381 n.º 2) is laxer than
  the common one (368 n.º 2) for every margin of "consideravelmente".
* `inversao_sem_audiencia`: restituição provisória de posse is the only procedure that is ex parte
  by statute and still allows inversão do contencioso.
* `embargo_leituras`: the literal and cumulative readings of 397 n.º 3 coincide iff the
  extrajudicial embargo is made within 25 days of knowledge; otherwise the extrajudicial route
  stretches the 30-day period to up to 35.
* `separate_ge_joint`: counting dilação and peremptory period separately (rolling forward in
  between) can only be later than the joint count of 142.
* `gravacao_antes_do_recurso`, `gravacao_tardia`: a recording defect must be raised before the
  first-instance court whenever the recording is made available on time; only availability ≥ 30
  days after the notification of the decision lets it reach the end of even the 40-day appeal
  (plain calendar days).
* `renuncia_assimetria`, `cadeia_um_mandatario`, `vincula46_mono`: 47 n.º 6 asymmetry between the
  defendant's and the plaintiff's default; chains of substabelecimento sem reserva leave exactly one
  lawyer; acceptance locks a lawyer's confession (46).
* `filtros_ignoram_pedido`: neither the filing system (558 n.º 1) nor the court office (558 n.º 2)
  checks the causa de pedir, the pedido or the agente de execução — an inept petition is caught
  only by the judge.
* `salva560_iff`, `reclamacao_alarga`: 560 rescues a refused petition against caducidade exactly
  when the new one comes within the 10-day window, and contesting the refusal (559) can only widen
  that window.
* `garantia323_iff`, `n9_e_complemento_323`: the "menos de cinco dias" of 552 n.º 9 is exactly the
  complement of the zone where CC 323 n.º 2 guarantees interruption by the term whatever the date of
  the actual citação (an interpretive link: 323 concerns prescrição, 552 n.º 9 caducidade).
* `citacao_cedo_protege`: under 552 n.º 10 an earlier citação only protects the petition.
* `confessado_antitone`, `incapaz_protege_todos`: 568 a) works fact by fact, 568 b) globally — one
  incapable co-defendant prevents every confession by default of every co-defendant.
* `revelia_cadeia`: if the sentence in revelia follows 156 n.º 1 (10 days), the whole 567 n.º 2
  chain ends exactly when a single 30-day period would — the period 607 gives after a full trial;
  if 607 applies instead the chain is 50 counting days, strictly later (no notification lag and no
  roll-forward of the intermediate terms).
* `contestacao_max`: the defence never exceeds 95 days, reached only with the 30-day dilação of
  245 n.º 3 plus service on a third person and the full 569 extension.
* `leituraS_coerente`, `leituraC_incoerente`: in 569 n.º 2 "o prazo que começou a correr em último
  lugar" must be read from the end of each dilação (569 n.º 1): reading it from the citação date
  can make the "extension" end 20 days before a co-defendant's own term.
* `litispendencia_exatamente_uma`, `litispendencia_transitiva`: 582 always designates exactly one
  "second" action (strict total order) when the petitions have distinct entries.
* `naoSabe_pior_iff`: on personal facts, "não sei" (574 n.º 3) is a confession even where silence
  would not admit the fact (opposition to the defence as a whole, written-document facts): the
  opposition and written-document escapes of n.º 2 are not repeated in n.º 3 (the inadmissible-
  confession escape is applied to both, a modelling choice).
* `dispensa_lacuna`: 593 n.º 1 lets the judge dispense only hearings for d), e), f) of 591 n.º 1, yet
  the replacing orders of 593 n.º 2 also cover g) (programming); the lists differ exactly on
  hearings that include programming.
* `dispensa_atrasa`: with a reclamação, the dispensa route (20 + 10 + 20 days) puts the hearing
  strictly later than the latest date of the ordinary route (30 days), for every calendar (absent
  590 n.º 2 diligências).
* `aditamento_ineficaz`: once the witness list is full, an aditamento under 598 n.º 2 is void (511
  n.º 3); only alterations matter.
* `limite511_leituras`, `limite511_mono`: if the halving of 511 n.º 1 does not reach the 10
  counterclaim witnesses of n.º 2 (literal reading), every small action with a counterclaim triples
  each side's budget and gives the counterclaim twice the witnesses of the claim; the readings agree
  exactly above the alçada or without counterclaim; both are monotone in the value.
* `inversao_nao_encurta`, `arresto_mais_fragil`, `tdc_menos_caducidade`: requesting inversão never
  shortens the right's deadline (369 n.º 3); arresto lapses in more cases (395); the TdC arresto in
  fewer (396 n.º 2).

(3) **Left out.** The movable Easter judicial holidays and municipal holidays (calendars are
parameters); the alçada amounts and UC (parameters `A`, `M`); the content of pleadings, witness
examination (516: no numeric limit exists in the 2013 CPC — the old "3 per fact" rule was not
carried over), 512 order of depositions, 576–581 classification of exceptions, 594 conciliation,
595–596 saneador and temas da prova (no formal content beyond what is above), 597 (formalized in
`Law/Processo/Civil.lean`), the fines of 570 (also in `Civil.lean`), 386 n.º 1 (`inicioAlimentos`
is transcribed but its day-gap theorem was dropped for proof cost).
-/


namespace Law.Processo.Declarativo
open Law

/-! ## 1. Deadline kernel (CPC 138, 139, 142), specification-based -/

/-- Number of *counting* days in the half-open interval `(a, t]`; `p n = true` means day `n` is
suspended (does not count). Re-statement of the continuity rule.
Source: Lei 41/2013 [anexo] art. 138 n.º 1 (vigor 1900-01-01) -/
def cnt (p : Nat → Bool) (a : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => if t + 1 ≤ a then 0 else cnt p a t + (if p (t + 1) then 0 else 1)

theorem cnt_of_le (p : Nat → Bool) (a t : Nat) (h : t ≤ a) : cnt p a t = 0 := by
  cases t with
  | zero => rfl
  | succ t => simp [cnt, h]

theorem cnt_succ (p : Nat → Bool) (a t : Nat) (h : a ≤ t) :
    cnt p a (t + 1) = cnt p a t + (if p (t + 1) then 0 else 1) := by
  simp only [cnt]; rw [if_neg (by omega)]

theorem cnt_add (p : Nat → Bool) (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) :
    cnt p a c = cnt p a b + cnt p b c := by
  induction c with
  | zero =>
    have hb : b = 0 := by omega
    subst hb; simp [cnt]
  | succ c ih =>
    by_cases hb : b = c + 1
    · subst hb; rw [cnt_of_le p (c + 1) (c + 1) (Nat.le_refl _)]; simp
    · rw [cnt_succ p a c (by omega), cnt_succ p b c (by omega), ih (by omega)]; omega

theorem cnt_le_len (p : Nat → Bool) (a t : Nat) : cnt p a t ≤ t - a := by
  induction t with
  | zero => simp [cnt]
  | succ t ih =>
    simp only [cnt]; split
    · omega
    · split <;> omega

/-- More suspension never yields more counted days. -/
theorem cnt_anti (p q : Nat → Bool) (hpq : ∀ n, p n = true → q n = true) (a t : Nat) :
    cnt q a t ≤ cnt p a t := by
  induction t with
  | zero => simp [cnt]
  | succ t ih =>
    simp only [cnt]; split
    · omega
    · have := hpq (t + 1)
      cases hp : p (t + 1) <;> cases hq : q (t + 1) <;> simp_all <;> omega

/-- `t` is the last day of a `k`-day period starting after event day `d` (before roll-forward):
exactly `k` counting days in `(d, t]` and `t` itself counts.
Source: Lei 41/2013 [anexo] art. 138 n.º 1 (vigor 1900-01-01) -/
def IsTermo (p : Nat → Bool) (d k t : Nat) : Prop :=
  d ≤ t ∧ cnt p d t = k ∧ (k = 0 → t = d) ∧ (0 < k → p t = false)

instance (p : Nat → Bool) (d k t : Nat) : Decidable (IsTermo p d k t) := by
  unfold IsTermo; infer_instance

/-- Before the term fewer than `k` days have counted. -/
theorem cnt_before_termo (p : Nat → Bool) (d k t s : Nat) (h : IsTermo p d k t)
    (hds : d ≤ s) (hst : s < t) : cnt p d s < k := by
  obtain ⟨hdt, hc, h0, hpos⟩ := h
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with hk | hk
    · have := h0 hk; omega
    · exact hk
  have ht := hpos hk
  have e1 := cnt_add p d s t hds (by omega)
  have e2 := cnt_add p s (t - 1) t (by omega) (by omega)
  have e3 : cnt p (t - 1) t = 1 := by
    obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    rw [cnt_succ p u u (Nat.le_refl _), cnt_of_le p u u (Nat.le_refl _), ht]; rfl
  omega

theorem termo_unique (p : Nat → Bool) (d k t t' : Nat) (h : IsTermo p d k t)
    (h' : IsTermo p d k t') : t = t' := by
  rcases Nat.lt_trichotomy t t' with hl | he | hg
  · have := cnt_before_termo p d k t' t h' h.1 hl; have := h.2.1; omega
  · exact he
  · have := cnt_before_termo p d k t t' h h'.1 hg; have := h'.2.1; omega

/-- Monotone in the length. -/
theorem termo_mono_k (p : Nat → Bool) (d k k' t t' : Nat) (hk : k ≤ k')
    (h : IsTermo p d k t) (h' : IsTermo p d k' t') : t ≤ t' := by
  rcases Nat.lt_or_ge t' t with hl | hge
  · have := cnt_before_termo p d k t t' h h'.1 hl; have := h'.2.1; omega
  · exact hge

/-- Monotone in the starting event. -/
theorem termo_mono_start (p : Nat → Bool) (d d' k t t' : Nat) (hd : d ≤ d')
    (h : IsTermo p d k t) (h' : IsTermo p d' k t') : t ≤ t' := by
  rcases Nat.lt_or_ge t' t with hl | hge
  · have h1 := cnt_before_termo p d k t t' h (by have := h'.1; omega) hl
    have h2 := cnt_add p d d' t' hd h'.1
    have := h'.2.1; omega
  · exact hge

/-- **More suspension only delays**: if every day suspended under `p` is suspended under `q`, the
`q`-term is not earlier. (Urgent processes, where 138 n.º 1 suspends nothing, end first.) -/
theorem termo_mono_susp (p q : Nat → Bool) (hpq : ∀ n, p n = true → q n = true) (d k t t' : Nat)
    (h : IsTermo p d k t) (h' : IsTermo q d k t') : t ≤ t' := by
  rcases Nat.lt_or_ge t' t with hl | hge
  · have h1 := cnt_before_termo p d k t t' h h'.1 hl
    have h2 := cnt_anti p q hpq d t'
    have := h'.2.1; omega
  · exact hge

/-- 142: a dilatory period followed by a peremptory one counted **as one** equals counting them
back to back (when there is no roll-forward in between).
Source: Lei 41/2013 [anexo] art. 142 (vigor 1900-01-01) -/
theorem termo_add (p : Nat → Bool) (d a b t1 t2 : Nat) (h1 : IsTermo p d a t1)
    (h2 : IsTermo p t1 b t2) : IsTermo p d (a + b) t2 := by
  obtain ⟨h1a, h1b, h1c, h1d⟩ := h1
  obtain ⟨h2a, h2b, h2c, h2d⟩ := h2
  refine ⟨by omega, ?_, ?_, ?_⟩
  · rw [cnt_add p d t1 t2 h1a h2a]; omega
  · intro h; have := h1c (by omega); have := h2c (by omega); omega
  · intro hpos
    rcases Nat.eq_zero_or_pos b with hb | hb
    · have := h2c hb; subst this; exact h1d (by omega)
    · exact h2d hb

/-- Roll-forward to the first day the courts are open, `c n = true` meaning closed.
Source: Lei 41/2013 [anexo] art. 138 n.ºs 2–3 (vigor 1900-01-01) -/
def IsRoll (c : Nat → Bool) (t r : Nat) : Prop :=
  t ≤ r ∧ c r = false ∧ ∀ x, t ≤ x → x < r → c x = true

theorem roll_mono (c : Nat → Bool) (t t' r r' : Nat) (ht : t ≤ t') (h : IsRoll c t r)
    (h' : IsRoll c t' r') : r ≤ r' := by
  rcases Nat.lt_or_ge r' r with hl | hge
  · have := h.2.2 r' (by have := h'.1; omega) hl; rw [h'.2.1] at this; contradiction
  · exact hge

/-- **Why 142 matters.** If the dilatory period were counted separately — its end rolled forward
to an open day (138 n.º 2) before the peremptory period starts — the final term could only be
later than with 142's joint count. -/
theorem separate_ge_joint (p c : Nat → Bool) (d a b t1 r1 t2 t2' : Nat)
    (h1 : IsTermo p d a t1) (hr : IsRoll c t1 r1) (h2' : IsTermo p r1 b t2')
    (h : IsTermo p d (a + b) t2) : t2 ≤ t2' := by
  rcases Nat.lt_or_ge t2' t2 with hl | hge
  · have hd : d ≤ t2' := by have := h1.1; have := hr.1; have := h2'.1; omega
    have hc := cnt_before_termo p d (a + b) t2 t2' h hd hl
    have e1 := cnt_add p d t1 t2' h1.1 (by have := hr.1; have := h2'.1; omega)
    have e2 := cnt_add p t1 r1 t2' hr.1 h2'.1
    have := h1.2.1; have := h2'.2.1; omega
  · exact hge

/-! ### Computable counterparts (for concrete calendars) -/

/-- Walk `k` counting days from `d`. -/
def walk (p : Nat → Bool) : (fuel d k : Nat) → Nat
  | 0, d, _ => d
  | _ + 1, d, 0 => d
  | f + 1, d, k + 1 => if p (d + 1) then walk p f (d + 1) (k + 1) else walk p f (d + 1) k

def roll (c : Nat → Bool) : (fuel x : Nat) → Nat
  | 0, x => x
  | f + 1, x => if c x then roll c f (x + 1) else x

/-- Weekend (Saturday/Sunday) in `Date.toDays` numbering (weekday = (n+2) % 7). -/
def fimDeSemana (n : Nat) : Bool := (n + 2) % 7 ≥ 5

/-- Judicial holidays without the movable Easter block (kept out: see module docstring).
Source: Lei 62/2013 [decreto] art. 28 (vigor 1900-01-01) -/
def feriasFixas (n : Nat) : Bool :=
  let t := Date.ofDays n
  (t.m == 12 && t.d ≥ 22) || (t.m == 1 && t.d ≤ 3) || (t.m == 7 && t.d ≥ 16) || t.m == 8

/-- 138 n.º 1: suspension in the férias unless urgent or the period is ≥ 6 months. -/
def susp138 (urgente : Bool) (n : Nat) : Bool := !urgente && feriasFixas n

/-- Last day of a `k`-day period from event `d`, counted under 138 n.ºs 1–2 (closed = weekends +
a holiday predicate `fer`). -/
def termo138 (fer : Nat → Bool) (urgente : Bool) (d k : Nat) : Nat :=
  roll (fun n => fimDeSemana n || fer n) 10 (walk (susp138 urgente) 90 d k)

/-- Grace period: the act may still be practised on the first three business days after the term,
against a fine. Here: the `j`-th open day after `t` (`j ≤ 3`).
Source: Lei 41/2013 [anexo] art. 139 n.º 5 (vigor 1900-01-01) -/
def diaUtilApos (c : Nat → Bool) (t : Nat) : Nat → Nat
  | 0 => t
  | j + 1 => roll c 40 (diaUtilApos c t j + 1)

/-! ### Concrete calendar: the urgency of the 373 n.º 1 a) period is decisive -/

/-- Notification of the trânsito em julgado on Friday 10 July 2026. -/
def notif : Nat := Date.toDays ⟨2026, 7, 10⟩

/-- Under the "urgent" reading (cautelares are urgent, 363 n.º 1, so the 30-day period of 373 a)
runs through the férias) the action must be filed by Monday 10 August 2026; under the "ordinary"
reading (138 n.º 4: periods for filing actions follow n.ºs 1–3, the main action is not urgent) by
Friday 25 September 2026 — a 46-day difference. Weekends only as closed days (no holiday falls in
the relevant windows other than 15 August, which is not the term in either reading). -/
theorem caducidade373_readings :
    Date.ofDays (termo138 (fun _ => false) true notif 30) = ⟨2026, 8, 10⟩ ∧
    Date.ofDays (termo138 (fun _ => false) false notif 30) = ⟨2026, 9, 25⟩ ∧
    IsTermo (fun n => susp138 true (notif + n)) 0 30
      (walk (fun n => susp138 true (notif + n)) 90 0 30) ∧
    IsTermo (fun n => susp138 false (notif + n)) 0 30
      (walk (fun n => susp138 false (notif + n)) 90 0 30) := by
  decide +kernel

/-! ## 2. Mandate (CPC 44–48) -/

inductive AtoMandato
  | forense | confessar | transigir | desistirPedido | desistirInstancia
  deriving DecidableEq, Repr

/-- Acts for which an express authorization is required.
Source: Lei 41/2013 [anexo] art. 45 n.º 2 (vigor 1900-01-01) -/
def exigePoderEspecial : AtoMandato → Bool
  | .forense => false
  | _ => true

structure Procuracao where
  forenses : Bool                -- 45 n.º 1: "poderes forenses" / "qualquer ação"
  especiais : List AtoMandato    -- acts expressly authorized

/-- Source: Lei 41/2013 [anexo] art. 44 n.º 1, art. 45 n.ºs 1–2 (vigor 1900-01-01) -/
def autoriza (p : Procuracao) (a : AtoMandato) : Bool :=
  if exigePoderEspecial a then p.especiais.contains a else p.forenses || !p.especiais.isEmpty

/-- General forensic powers never cover confession, transaction or withdrawal, however broad. -/
theorem forenses_nao_dispoem (a : AtoMandato) (h : exigePoderEspecial a = true) :
    autoriza ⟨true, []⟩ a = false := by
  cases a <;> simp_all [autoriza, exigePoderEspecial]

/-- Substabelecimento: with reserve the new lawyer is added; without reserve the previous one is
excluded. Source: Lei 41/2013 [anexo] art. 44 n.ºs 2–3 (vigor 1900-01-01) -/
def substabelecer (ativos : List Nat) (de para : Nat) (reserva : Bool) : List Nat :=
  if reserva then para :: ativos else para :: ativos.filter (· ≠ de)

theorem sem_reserva_exclui (ativos : List Nat) (de para : Nat) (h : para ≠ de) :
    de ∉ substabelecer ativos de para false := by
  simp [substabelecer, List.mem_filter]; omega

/-- A chain of substabelecimentos sem reserva, each by the last appointed lawyer, starting from a
single mandatário, always leaves exactly one active mandatário. -/
def cadeiaSemReserva : List Nat → Nat → List Nat
  | [], m => [m]
  | n :: ns, m => substabelecer (cadeiaSemReserva ns m) (ns.headD m) n false

theorem cadeia_um_mandatario (ns : List Nat) (m : Nat) (hnd : (ns ++ [m]).Nodup) :
    cadeiaSemReserva ns m = [ns.headD m] := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    have hnd' : (ns ++ [m]).Nodup := (List.nodup_cons.mp hnd).2
    have hn : n ∉ ns ++ [m] := (List.nodup_cons.mp hnd).1
    simp only [cadeiaSemReserva, ih hnd', substabelecer, Bool.false_eq_true, ↓reduceIte,
      List.headD_cons]
    have : n ≠ ns.headD m := by
      intro he; apply hn; rw [he]
      cases ns with
      | nil => simp
      | cons x xs => simp
    simp [List.filter]

/-- Who fails to appoint a new lawyer within 20 days of the renúncia.
Source: Lei 41/2013 [anexo] art. 47 n.º 3 (vigor 1900-01-01) -/
inductive Posicao
  | autor | exequente | reu | executado | requerido | requerente | opoente | embargante
  deriving DecidableEq, Repr

inductive Efeito47 | suspendeInstancia | segue | extingueIncidente
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 47 n.º 3 a)–c) (vigor 1900-01-01) -/
def efeito47 : Posicao → Efeito47
  | .autor | .exequente => .suspendeInstancia
  | .reu | .executado | .requerido => .segue
  | .requerente | .opoente | .embargante => .extingueIncidente

/-- Period to appoint a new lawyer; exam period of the appointed lawyer; delay before the
counterclaim proceeds alone. Source: Lei 41/2013 [anexo] art. 47 n.ºs 3, 5, 6 (vigor 1900-01-01) -/
def prazo47 : Nat := 20
def exame47 : Nat := 10
def esperaReconvencao : Nat := 10

/-- Fate of a counterclaim when one side's lawyer renounced and no new one was appointed:
`some k` = proceeds (alone, after `k` days of suspension), `none` = loses effect.
Source: Lei 41/2013 [anexo] art. 47 n.º 6 (vigor 1900-01-01) -/
def reconvencao47 (faltoso : Posicao) : Option Nat :=
  match faltoso with
  | .reu => none
  | .autor => some esperaReconvencao
  | _ => some 0

/-- **Asymmetry of 47 n.º 6**: the defendant's own default kills his counterclaim (while his
defence in the main claim simply proceeds, n.º 3 b)), whereas the plaintiff's default only suspends
the main claim and the counterclaim against him proceeds 30 days after the renúncia was notified. -/
theorem renuncia_assimetria :
    efeito47 .reu = .segue ∧ reconvencao47 .reu = none ∧
    efeito47 .autor = .suspendeInstancia ∧ (reconvencao47 .autor).map (prazo47 + ·) = some 30 := by
  decide


/-- Factual statements and confessions by the lawyer in the pleadings bind the party unless
rectified or withdrawn while the other party has not specifically accepted them (days; `none` =
never). Source: Lei 41/2013 [anexo] art. 46 (vigor 1900-01-01) -/
def vincula46 (retirada aceitacao : Option Nat) : Bool :=
  match retirada, aceitacao with
  | none, _ => true
  | some _, none => false
  | some r, some a => decide (a ≤ r)

/-- **Acceptance locks the confession**: once the other side has accepted, no later withdrawal
helps; and a withdrawal before any acceptance always frees the party. -/
theorem vincula46_aceite (r a : Nat) : vincula46 (some r) (some a) = true ↔ a ≤ r := by
  simp [vincula46]

theorem vincula46_mono (r r' a : Nat) (h : r ≤ r') (hv : vincula46 (some r) (some a) = true) :
    vincula46 (some r') (some a) = true := by
  simp [vincula46] at *; omega

/-! ## 3. Acts of the magistrates and of the court office (CPC 155–176) -/

/-- Recording: available within 2 days; defects invoked within 10 days of availability.
Transcription within 5 days; nonconformity of the transcription within 5 days.
Source: Lei 41/2013 [anexo] art. 155 n.ºs 3, 4, 6 (vigor 2019-09-16) -/
def prazoDisponibilizarGravacao : Nat := 2
def prazoArguirGravacao : Nat := 10
def prazoTranscricao : Nat := 5
def prazoDesconformidadeTranscricao : Nat := 5

/-- Last day to invoke a recording defect, given the day the recording was made available. -/
def limiteArguicaoGravacao (disponibilizada : Nat) : Nat := disponibilizada + prazoArguirGravacao

/-- Appeal period (re-stated for the comparison): 30 days (15 reduced) + 10 when the appeal
concerns recorded evidence. Source: Lei 41/2013 [anexo] art. 638 n.ºs 1, 7 (vigor 1900-01-01) -/
def prazoRecurso (reduzido gravada : Bool) : Nat :=
  (if reduzido then 15 else 30) + (if gravada then 10 else 0)

/-- **The recording defect cannot be saved for the appeal.** If the court office makes the recording
available on time (155 n.º 3), the 10-day period of 155 n.º 4 expires at most 12 days after the
hearing, strictly before the end of any appeal period (≥ 15 days from the later notification of
the decision); hence a defect in the recording must be raised before the 1st-instance court, not
in the appeal — unless the recording is made available late.
Modelling: all periods are plain calendar-day offsets (no 138 suspension or roll-forward), and the
hearing is taken to be the act from which 155 n.º 3 counts. -/
theorem gravacao_antes_do_recurso (audiencia disp notifSentenca : Nat) (red grav : Bool)
    (hdisp : disp ≤ audiencia + prazoDisponibilizarGravacao) (hs : audiencia ≤ notifSentenca) :
    limiteArguicaoGravacao disp < notifSentenca + prazoRecurso red grav := by
  simp only [limiteArguicaoGravacao, prazoArguirGravacao, prazoDisponibilizarGravacao,
    prazoRecurso] at *
  split <;> split <;> omega

/-- When the recording is made available late, the window can extend into the appeal period:
the 155 n.º 4 deadline reaches (ends on or after) the end of even the 40-day appeal iff the
recording is made available at least 30 days after the notification of the decision (calendar days,
as above; strictly *beyond* the appeal needs ≥ 31). -/
theorem gravacao_tardia (notifSentenca disp : Nat) :
    limiteArguicaoGravacao disp ≥ notifSentenca + prazoRecurso false true ↔
      disp ≥ notifSentenca + 30 := by
  simp [limiteArguicaoGravacao, prazoArguirGravacao, prazoRecurso] <;> omega

/-- Judges: 10 days by default (156 n.ºs 1–3 already formalized elsewhere); after 3 months past the
term the judge must state the reason (n.º 4); president forwards within 10 days (n.º 5).
Court office: 5 days for ordinary acts (162 n.º 1); after 10 days past the term, conclusão with the
reason (162 n.º 4). Source: Lei 41/2013 [anexo] art. 156 n.ºs 4–5, art. 162 n.ºs 1, 4–5
(vigor 1900-01-01) -/
def prazoSecretaria : Nat := 5
def toleranciaSecretaria : Nat := 10
def toleranciaJuizMeses : Nat := 3
def prazoPresidente : Nat := 10

/-- Confiança do processo: 5 days; justification for late return: 2 days; fine (maximum `M`)
doubled if not returned within 5 days after notice of the fine; then crime of disobedience.
Source: Lei 41/2013 [anexo] art. 165 n.º 3, art. 166 n.ºs 1–3 (vigor 2019-09-16) -/
def prazoConfianca : Nat := 5
def prazoJustificar166 : Nat := 2
def multa166 (M : Nat) (justificado entregueEm5 : Bool) : Nat :=
  if justificado then 0 else if entregueEm5 then M else 2 * M
def desobediencia166 (justificado entregueEm5 : Bool) : Bool := !justificado && !entregueEm5

/-- The sanctions of 166 only escalate: whenever there is a crime referral, the fine is doubled. -/
theorem sancao166_escala (M : Nat) (j e : Bool) (h : desobediencia166 j e = true) :
    multa166 M j e = 2 * M := by
  cases j <;> cases e <;> simp_all [desobediencia166, multa166]

/-- Certificates: 5 days. Source: Lei 41/2013 [anexo] art. 171 n.º 1 (vigor 1900-01-01) -/
def prazoCertidao : Nat := 5

/-- Letters (cartas): 2 months (evidence), 3 months abroad; reason reported 15 days after the term.
Source: Lei 41/2013 [anexo] art. 176 n.ºs 1, 2, 4 (vigor 1900-01-01) -/
def prazoCartaMeses (estrangeiro : Bool) : Nat := if estrangeiro then 3 else 2
def toleranciaCarta : Nat := 15

/-! ## 4. Deserção (281) vs. stoppage-caducidade of interim relief (373 n.º 1 b), 371 n.º 2, 395) -/

def mesSeg (y m : Nat) : Nat × Nat := if m = 12 then (y + 1, 1) else (y, m + 1)

/-- Length in days of `k` consecutive months starting with month `m` of year `y`. -/
def diasMeses : Nat → Nat → Nat → Nat
  | _, _, 0 => 0
  | y, m, k + 1 => Date.daysInMonth y m + diasMeses (mesSeg y m).1 (mesSeg y m).2 k

/-- **"Mais de seis meses" is between 181 and 184 days**, whatever the starting month and year
(the shortest window is September–February of a common year, the longest July–December). -/
theorem seis_meses_dias (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    181 ≤ diasMeses y m 6 ∧ diasMeses y m 6 ≤ 184 := by
  have : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨
      m = 11 ∨ m = 12 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [diasMeses, mesSeg, Date.daysInMonth] <;> split <;> omega

/-- Deserção: awaiting procedural impulse, by negligence, for more than six months (`D` days).
Source: Lei 41/2013 [anexo] art. 281 n.ºs 1–3, 5 (vigor 1900-01-01) -/
def deserta (D paragem : Nat) : Bool := decide (paragem > D)

/-- Caducidade by stoppage of the main action for more than 30 days by the requerente's negligence.
Source: Lei 41/2013 [anexo] art. 373 n.º 1 b) (vigor 1900-01-01) -/
def caducaParagem (paragem : Nat) : Bool := decide (paragem > 30)

/-- Every stoppage that makes the main instance deserted has already caducated the interim
measure (for any six-month window, by `seis_meses_dias`).
Modelling: one `paragem` serves both rules, i.e. the stoppage is assumed to be due to the
*requerente's* negligence (373 n.º 1 b)); 281 also counts stoppages due to the negligence of the
other party ("das partes"), which do not trigger 373 n.º 1 b). -/
theorem deserta_implica_caduca (D p : Nat) (hD : 181 ≤ D) (h : deserta D p = true) :
    caducaParagem p = true := by
  simp [deserta, caducaParagem] at *; omega

/-- …but there is a window of at least 151 days of stoppage (31 days up to six months) in which
the providência has lapsed while the main action is still alive. -/
theorem janela_caduca_nao_deserta (D p : Nat) :
    (caducaParagem p = true ∧ deserta D p = false) ↔ 31 ≤ p ∧ p ≤ D := by
  simp [deserta, caducaParagem]; omega

/-! ## 5. Interim relief (CPC 362–409) -/

/-- Decision at 1st instance: 2 months; 15 days if the respondent was not cited.
Source: Lei 41/2013 [anexo] art. 363 n.º 2 (vigor 1900-01-01) -/
inductive Duracao | dias (n : Nat) | meses (n : Nat)
  deriving DecidableEq, Repr
def prazoDecisaoCautelar (requeridoCitado : Bool) : Duracao :=
  if requeridoCitado then .meses 2 else .dias 15

/-- Where the defendant was served (re-stated from 245 for the cap of 366 n.º 3). -/
inductive LocalCitacao | comarca | foraComarca | regioes | estrangeiro
  deriving DecidableEq, Repr

/-- Source: Lei 41/2013 [anexo] art. 245 n.ºs 1, 2, 3, 5 (vigor 2024-11-10) -/
def dilacao (pessoaDiversa : Bool) (l : LocalCitacao) : Nat :=
  (if pessoaDiversa then 5 else 0) +
  match l with
  | .comarca => 0 | .foraComarca => 5 | .regioes => 15 | .estrangeiro => 30

/-- Dilação in interim relief, capped at 10 days.
Source: Lei 41/2013 [anexo] art. 366 n.º 3 (vigor 1900-01-01) -/
def dilacaoCautelar (pd : Bool) (l : LocalCitacao) : Nat := min (dilacao pd l) 10

/-- Opposition period of incidents, applied subsidiarily to interim relief (365 n.º 3); 142 joins
it to the dilação. Source: Lei 41/2013 [anexo] art. 293 n.º 2 (vigor 1900-01-01); art. 365 n.º 3
(vigor 1900-01-01) -/
def prazoOposicaoCautelar (pd : Bool) (l : LocalCitacao) : Nat := dilacaoCautelar pd l + 10

/-- Contestação period of the main action (re-stated). Source: Lei 41/2013 [anexo] art. 569 n.º 1
(vigor 1900-01-01) -/
def prazoContestacao (pd : Bool) (l : LocalCitacao) : Nat := dilacao pd l + 30

/-- The cap of 366 n.º 3 binds exactly for service in/between the Autonomous Regions or abroad
(whether or not on a third person); in the comarca or outside it the dilação is at most 5 + 5 = 10
(third person *and* outside the comarca, 245 n.º 5) and the cap never binds. (`.estrangeiro` also
stands for the other 30-day cases of 245 n.º 3, e.g. edital service, which 366 n.º 4 excludes in
interim relief anyway.) -/
theorem cap366_binds_iff (pd : Bool) (l : LocalCitacao) :
    dilacaoCautelar pd l < dilacao pd l ↔ (l = .regioes ∨ l = .estrangeiro) := by
  cases pd <;> cases l <;> simp [dilacaoCautelar, dilacao]

/-- The opposition in interim relief always ends within 20 days, and at least 20 days before the
corresponding contestação would. -/
theorem oposicao_vs_contestacao (pd : Bool) (l : LocalCitacao) :
    prazoOposicaoCautelar pd l ≤ 20 ∧ prazoOposicaoCautelar pd l + 20 ≤ prazoContestacao pd l := by
  cases pd <;> cases l <;> simp [prazoOposicaoCautelar, prazoContestacao, dilacaoCautelar, dilacao]

/-- The nominated procedures and the common one.
Source: Lei 41/2013 [anexo] arts. 362, 377, 380, 384, 388, 391, 397, 403 (vigor 1900-01-01) -/
inductive Procedimento
  | comum | restituicaoPosse | suspensaoDeliberacoes | alimentosProvisorios
  | arbitramentoReparacao | arresto | embargoObraNova | arrolamento
  deriving DecidableEq, Repr

/-- Prior hearing of the respondent: `some true` = always, `some false` = never, `none` = unless it
endangers the measure. Source: Lei 41/2013 [anexo] art. 366 n.º 1, art. 378, art. 381 n.º 1,
art. 385 n.º 1, art. 389 n.º 1, art. 393 n.º 1 (vigor 1900-01-01) -/
def audienciaPrevia : Procedimento → Option Bool
  | .restituicaoPosse | .arresto => some false
  | .suspensaoDeliberacoes | .alimentosProvisorios | .arbitramentoReparacao => some true
  | _ => none

/-- Inversão do contencioso available. Source: Lei 41/2013 [anexo] art. 369 n.º 1, art. 376 n.º 4
(vigor 1900-01-01) -/
def inversaoAdmissivel : Procedimento → Bool
  | .comum | .restituicaoPosse | .suspensaoDeliberacoes | .alimentosProvisorios
  | .embargoObraNova => true
  | _ => false

/-- Judge may require a guarantee from the applicant. Source: Lei 41/2013 [anexo] art. 374 n.º 2,
art. 376 n.º 2 (vigor 1900-01-01) -/
def caucaoRequerente : Procedimento → Bool
  | .comum | .arresto | .embargoObraNova => true
  | _ => false

/-- Inversion is never available where the measure is adopted without hearing the respondent
by law, except for restituição provisória de posse: the only *ex parte by statute* measure that can
become a definitive composition of the dispute. -/
theorem inversao_sem_audiencia (pr : Procedimento) (h : audienciaPrevia pr = some false)
    (hi : inversaoAdmissivel pr = true) : pr = .restituicaoPosse := by
  cases pr <;> simp_all [audienciaPrevia, inversaoAdmissivel]


/-- Who may consult a *pending* interim-relief file: the applicant always; the respondent only when
he must be heard before the measure is ordered; nobody else.
Source: Lei 41/2013 [anexo] art. 164 n.º 2 b) (vigor 2019-09-16) -/
inductive Interessado164 | requerente | requerido | terceiro
  deriving DecidableEq, Repr

def acesso164 (q : Interessado164) (ouvidoAntes : Bool) : Bool :=
  match q with
  | .requerente => true
  | .requerido => ouvidoAntes
  | .terceiro => false

/-- **Secrecy follows the hearing rule (164 × 366/378/381/385/389/393)**: taking "devam ser ouvidos"
as a *legal* duty to hear, the respondent can consult the pending file exactly in the three nominated
procedures with mandatory prior hearing; in the common procedure, embargo and arrolamento access
depends on the judge's case-by-case decision under 366 n.º 1. -/
theorem sigilo_segue_audiencia (pr : Procedimento) :
    acesso164 .requerido (audienciaPrevia pr == some true) = true ↔
      (pr = .suspensaoDeliberacoes ∨ pr = .alimentosProvisorios ∨ pr = .arbitramentoReparacao) := by
  cases pr <;> simp [audienciaPrevia, acesso164]

/-- Refusal on proportionality, common procedure: the respondent's loss "exceda consideravelmente"
the applicant's — modelled with an unspecified margin `μ ≥ 0`.
Source: Lei 41/2013 [anexo] art. 368 n.º 2 (vigor 1900-01-01) -/
def recusa368 (μ prejuizoRequerido danoRequerente : Nat) : Bool :=
  decide (prejuizoRequerido > danoRequerente + μ)

/-- Suspension of company resolutions: refusal when the loss from suspension is "superior" to the
loss from execution. (376 n.º 1 excludes 368 n.º 2 from nominated procedures; 381 n.º 2 has its
own test.) Source: Lei 41/2013 [anexo] art. 381 n.º 2 (vigor 1900-01-01) -/
def recusa381 (prejuizoSuspensao prejuizoExecucao : Nat) : Bool :=
  decide (prejuizoSuspensao > prejuizoExecucao)

/-- **The nominated test is laxer for refusing**: whatever "consideravelmente" means (any margin
μ), a measure the common procedure would refuse is also refusable as a suspension of resolutions,
and for μ > 0 there are cases refusable only under 381 n.º 2. -/
theorem recusa381_mais_ampla (μ a b : Nat) :
    (recusa368 μ a b = true → recusa381 a b = true) ∧
    (0 < μ → recusa381 (b + 1) b = true ∧ recusa368 μ (b + 1) b = false) := by
  simp [recusa368, recusa381]; omega

/-- State of an interim-relief procedure for 373 (days as `Nat`). -/
structure Cautelar where
  termo373 : Nat            -- last day (after 138) to file the main action, 373 n.º 1 a)
  hoje : Nat
  propositura : Option Nat
  paragem : Nat             -- longest negligent stoppage of the main action (days)
  improcedente : Bool
  absolvidoSemNova : Bool
  direitoExtinto : Bool
  inversao : Bool
  acaoRequeridoProcede : Bool

/-- Caducidade. With inversão do contencioso (369) the onus of a)–d) does not apply; the measure
lapses only if the right is extinguished or the respondent's own action succeeds (371 n.º 3).
Source: Lei 41/2013 [anexo] art. 373 n.º 1 a)–e) (vigor 1900-01-01); art. 371 n.º 3
(vigor 1900-01-01) -/
def caduca (s : Cautelar) : Bool :=
  if s.inversao then s.direitoExtinto || s.acaoRequeridoProcede
  else
    (match s.propositura with
     | none => decide (s.hoje > s.termo373)
     | some a => decide (a > s.termo373)) ||
    caducaParagem s.paragem || s.improcedente || s.absolvidoSemNova || s.direitoExtinto

/-- A later 373 a) term can only save measures, never lapse them. -/
theorem caduca_antitone_termo (s : Cautelar) (T : Nat) (hT : s.termo373 ≤ T)
    (h : caduca { s with termo373 := T } = true) : caduca s = true := by
  simp only [caduca] at h ⊢
  cases hi : s.inversao
  · simp only [hi, Bool.false_eq_true, if_false, Bool.or_eq_true] at h ⊢
    rcases h with ((((h | h) | h) | h) | h)
    · left; left; left; left
      cases hp : s.propositura <;> simp only [hp, decide_eq_true_eq] at h ⊢ <;> omega
    all_goals simp [h]
  · simp_all

/-- **Caducidade as a function of the main-action deadline.** Suppose the only possible ground of
improcedência is that the main action was filed after its own (substantive) caducidade date `M`
(e.g. the 30 days to challenge a resolution). Then, absent other grounds, a filed measure survives
iff the filing day is ≤ min(373 term, M): when `M` is earlier, the 30 days of 373 a) are illusory. -/
theorem sobrevive_iff_min (s : Cautelar) (a M : Nat) (hp : s.propositura = some a)
    (hinv : s.inversao = false) (hpar : s.paragem ≤ 30) (habs : s.absolvidoSemNova = false)
    (hext : s.direitoExtinto = false) (himp : s.improcedente = decide (a > M)) :
    caduca s = false ↔ a ≤ min s.termo373 M := by
  simp [caduca, hp, hinv, hpar, habs, hext, himp, caducaParagem, Nat.le_min] <;> omega

/-- **Urgent vs ordinary reading of the 373 a) term**: whatever calendar of suspended days `q` the
ordinary reading uses (fixed férias, Easter, …) and whatever closed-day predicate `fer` is used for
the roll-forward (the same for both readings), the urgent reading (no suspension) yields a term no
later than the ordinary one, so every measure that survives under the urgent reading survives under
the ordinary one. -/
theorem leitura_urgente_mais_severa (fer q : Nat → Bool) (d tU tN rU rN : Nat)
    (hU : IsTermo (susp138 true) d 30 tU) (hN : IsTermo q d 30 tN)
    (hrU : IsRoll (fun n => fimDeSemana n || fer n) tU rU)
    (hrN : IsRoll (fun n => fimDeSemana n || fer n) tN rN) (s : Cautelar)
    (hs : caduca { s with termo373 := rN } = true) : caduca { s with termo373 := rU } = true := by
  have h1 : tU ≤ tN := termo_mono_susp (susp138 true) q
    (by intro n h; simp [susp138] at h) d 30 tU tN hU hN
  have h2 := roll_mono _ tU tN rU rN h1 hrU hrN
  exact caduca_antitone_termo { s with termo373 := rU } rN h2 hs

/-- Concretely (notification 10 July 2026): filing on 1 September 2026 lapses the measure under the
urgent reading but not under the ordinary one. -/
theorem leitura_urgente_exemplo :
    let base : Cautelar := ⟨0, 0, some (Date.toDays ⟨2026, 9, 1⟩), 0, false, false, false, false, false⟩
    caduca { base with termo373 := termo138 (fun _ => false) true notif 30 } = true ∧
    caduca { base with termo373 := termo138 (fun _ => false) false notif 30 } = false := by
  decide

/-- Interruption of the substantive caducidade by the request for inversão: the period restarts in
full from the trânsito of the decision denying it.
Source: Lei 41/2013 [anexo] art. 369 n.º 3 (vigor 1900-01-01) -/
def termoAposInversaoNegada (P transitoNegacao : Nat) : Nat := transitoNegacao + P

/-- **Asking for inversão never hurts the right's deadline**: if the request is made before the
right lapses (start + P), the new deadline is at least the old one, and strictly later as soon as
the denial becomes final after the original start. -/
theorem inversao_nao_encurta (P inicio pedido transito : Nat) (h1 : inicio ≤ pedido)
    (h2 : pedido ≤ transito) :
    inicio + P ≤ termoAposInversaoNegada P transito ∧
      (inicio < transito → inicio + P < termoAposInversaoNegada P transito) := by
  simp [termoAposInversaoNegada]; omega

/-- Respondent's action after inversão: 30 days; consolidation also if it stops > 30 days.
Source: Lei 41/2013 [anexo] art. 371 n.ºs 1–2 (vigor 1900-01-01) -/
def prazoAcaoRequerido : Nat := 30
def consolida (proposta : Bool) (paragem : Nat) : Bool := !proposta || decide (paragem > 30)

/-- Arresto: also lapses if no execution within 2 months (`D2` days) of the final judgment, or if
the execution stops > 30 days. Source: Lei 41/2013 [anexo] art. 395 (vigor 1900-01-01) -/
def caducaArresto (D2 : Nat) (s : Cautelar) (execucaoApos : Option Nat) (paragemExec : Nat) : Bool :=
  caduca s ||
  (match execucaoApos with
   | none => decide (s.hoje > D2)   -- `hoje` here counted from the trânsito of the judgment
   | some e => decide (e > D2)) ||
  decide (paragemExec > 30)

theorem arresto_mais_fragil (D2 : Nat) (s : Cautelar) (e : Option Nat) (pe : Nat)
    (h : caduca s = true) : caducaArresto D2 s e pe = true := by
  simp [caducaArresto, h]

/-- Arresto against public officials found "em alcance" where the Tribunal de Contas is competent:
373 n.º 1 a)–b) do not apply. Source: Lei 41/2013 [anexo] art. 396 n.º 2 (vigor 1900-01-01) -/
def caducaTdC (s : Cautelar) : Bool :=
  s.improcedente || s.absolvidoSemNova || s.direitoExtinto

/-- Compared with the common `caduca` (without inversão). The arresto-specific grounds of 395 are
not included in `caducaTdC`; 396 n.º 2 does not exclude them. -/
theorem tdc_menos_caducidade (s : Cautelar) (hinv : s.inversao = false)
    (h : caducaTdC s = true) : caduca s = true := by
  simp [caducaTdC, caduca, hinv] at *; rcases h with (h | h) | h <;> simp [h]

/-- Suspension of resolutions: 10 days from the meeting (or from knowledge if not duly convened);
the board must hand over the minutes within 24 hours.
Source: Lei 41/2013 [anexo] art. 380 n.ºs 1–3 (vigor 1900-01-01) -/
def inicioPrazo380 (assembleia conhecimento : Nat) (convocado : Bool) : Nat :=
  if convocado then assembleia else conhecimento
def prazo380 : Nat := 10

/-- Embargo de obra nova: judicial request within 30 days of knowledge; an extrajudicial embargo
lapses unless ratification is requested within 5 days; public entities are not bound by the 30 days.
Source: Lei 41/2013 [anexo] art. 397 n.ºs 1–3, art. 398 n.º 2 (vigor 1900-01-01) -/
def ratificacaoLiteral (embargoExtra pedido : Nat) : Bool := decide (pedido ≤ embargoExtra + 5)
/-- Cumulative reading: the ratification request is also a request under n.º 1 and must respect
the 30 days from knowledge. -/
def ratificacaoCumulativa (conhecimento embargoExtra pedido : Nat) : Bool :=
  decide (pedido ≤ embargoExtra + 5) && decide (pedido ≤ conhecimento + 30)

/-- **The two readings of 397 n.º 3 coincide iff the extrajudicial embargo is made within 25 days
of knowledge.** Late extrajudicial embargoes (days 26–30, or even after 30) get up to 5 extra days
under the literal reading, i.e. the extrajudicial route can stretch the 30-day period to 35. -/
theorem embargo_leituras (k e : Nat) :
    (∀ r, ratificacaoLiteral e r = ratificacaoCumulativa k e r) ↔ e ≤ k + 25 := by
  constructor
  · intro h
    have := h (e + 5)
    simp [ratificacaoLiteral, ratificacaoCumulativa] at this; omega
  · intro h r
    simp only [ratificacaoLiteral, ratificacaoCumulativa]
    by_cases hr : r ≤ e + 5 <;> simp [hr] <;> omega

/-- Provisional maintenance is due from the 1st day of the month after the request.
Source: Lei 41/2013 [anexo] art. 386 n.º 1 (vigor 1900-01-01) -/
def inicioAlimentos (t : Date) : Date :=
  if t.m = 12 then ⟨t.y + 1, 1, 1⟩ else ⟨t.y, t.m + 1, 1⟩

/-! ## 6. Petição inicial, refusal and the filing date (CPC 552, 558–560; CC 323) -/

/-- The 552 n.º 1 requirements that can be checked by the filing system or the court office. -/
inductive Req552 | a | b | c | d | e | f | g
  deriving DecidableEq, Repr

/-- The electronic system refuses submission only if the fields of a), b), c), f) are empty.
Source: Lei 41/2013 [anexo] art. 558 n.º 1 (vigor 2026-12-01) -/
def submissivel (preenchido : Req552 → Bool) : Bool :=
  preenchido .a && preenchido .b && preenchido .c && preenchido .f

/-- 552 n.º 9: the author may file without proof of the taxa (only proof of the pending legal-aid
request) when citação urgente (561) is requested and fewer than five days remain to the caducidade
term, or there is another reason of urgency.
Source: Lei 41/2013 [anexo] art. 552 n.º 9 (vigor 2026-12-01) -/
def excecao552n9 (citacaoUrgente : Bool) (apresentacao termoCaducidade : Nat)
    (outraUrgencia : Bool) : Bool :=
  citacaoUrgente && (decide (termoCaducidade < apresentacao + 5) || outraUrgencia)

/-- State of a submitted petition for the court office's control. -/
structure Peticao where
  preenchido : Req552 → Bool
  taxaComprovada : Bool   -- prior payment or legal aid granted (552 n.º 7)
  excecaoN9 : Bool        -- 552 n.º 9 applies
  assinada : Bool
  portugues : Bool

/-- Refusal by the court office.
Source: Lei 41/2013 [anexo] art. 558 n.º 2 a)–c) (vigor 2026-12-01) -/
def recusa558 (p : Peticao) : Bool :=
  (!p.taxaComprovada && !p.excecaoN9) || !p.assinada || !p.portugues

/-- **Neither filter looks at the claim.** Whatever else the petition contains, the absence of the
causa de pedir (d)), of the pedido (e)) or of the agente de execução (g)) blocks neither the system
(558 n.º 1) nor the court office (558 n.º 2): a petition with no pedido at all passes both filters
whenever a), b), c), f) are filled, it is signed, in Portuguese and the taxa is proven. Such a
petition is inepta (186 n.º 2 a)) and is caught only by the judge (590 n.º 1). -/
theorem filtros_ignoram_pedido (p : Peticao) (r : Req552) (hr : r = .d ∨ r = .e ∨ r = .g)
    (hs : submissivel p.preenchido = true) (hrec : recusa558 p = false) :
    submissivel (fun x => if x = r then false else p.preenchido x) = true ∧
    recusa558 { p with preenchido := fun x => if x = r then false else p.preenchido x } = false := by
  rcases hr with rfl | rfl | rfl <;> simp_all [submissivel, recusa558]

/-- Filing date after a refusal (558) or an indeferimento liminar (590 n.º 1): a new petition (or the
missing document) presented within 10 days of the refusal — or of the notification of the judicial
decision confirming it (559) — counts as filed on the date of the first petition. `inicio` is the
day the 10-day window starts (refusal or notification of the confirming decision).
Source: Lei 41/2013 [anexo] art. 560 n.º 1 (vigor 2026-12-01); art. 590 n.º 1 (vigor 2026-12-01) -/
def propositura560 (primeira inicio nova : Nat) : Nat :=
  if nova ≤ inicio + 10 then primeira else nova

/-- Timeliness against a substantive caducidade term `M` (CC 331: only filing impedes caducidade). -/
def tempestiva560 (M primeira inicio nova : Nat) : Bool := decide (propositura560 primeira inicio nova ≤ M)

/-- **The rescue of 560 is exact**: a first petition filed in time and refused is saved, even when the
second one is filed after the caducidade term, iff the second comes within the 10-day window. -/
theorem salva560_iff (M f i n : Nat) (hf : f ≤ M) (hn : M < n) :
    tempestiva560 M f i n = true ↔ n ≤ i + 10 := by
  simp only [tempestiva560, propositura560, decide_eq_true_eq]; split <;> omega

/-- **Contesting the refusal can only help**: since the 10-day window starts at the notification of
the decision confirming the refusal (559/560 n.º 1), a later start of the window (a reclamação to the
judge, then an appeal) never turns a timely action into an untimely one. -/
theorem reclamacao_alarga (M f i i' n : Nat) (hi : i ≤ i') (hfn : f ≤ n)
    (h : tempestiva560 M f i n = true) : tempestiva560 M f i' n = true := by
  simp only [tempestiva560, propositura560, decide_eq_true_eq] at *
  split at h <;> split <;> omega

/-- Interruption of prescription by citação: if the citação is not made within 5 days of being
requested for a reason not attributable to the requester, prescription is interrupted when the five
days elapse. Source: DL 47344/1966 [anexo] art. 323 n.ºs 1–2 (vigor 1900-01-01) -/
def interrupcao323 (requerimento citacao : Nat) (imputavel : Bool) : Nat :=
  if imputavel then citacao else min citacao (requerimento + 5)

/-- **Why "menos de cinco dias" in 552 n.º 9.** Filing with at least 5 days left guarantees, whatever
the date of the actual citação (if the delay is not the author's fault), interruption by the term
`T`; filing with fewer than 5 days left guarantees nothing: exactly the situation 552 n.º 9 singles
out for urgent citação without prior proof of the taxa.
Caveat: CC 323 governs *prescrição*, while 552 n.º 9 speaks of a *caducidade* term (which CC 331
says is impeded only by the act itself); the theorem is about `interrupcao323` and the shared
5-day threshold, and the link to 552 n.º 9 is an interpretive reading, not a consequence. -/
theorem garantia323_iff (r T : Nat) :
    (∀ c, interrupcao323 r c false ≤ T) ↔ r + 5 ≤ T := by
  constructor
  · intro h; have := h (r + 5); simp [interrupcao323] at this; omega
  · intro h c; simp [interrupcao323]; omega

theorem n9_e_complemento_323 (r T : Nat) :
    excecao552n9 true r T false = true ↔ ¬ ∀ c, interrupcao323 r c false ≤ T := by
  rw [garantia323_iff]; simp [excecao552n9]

/-- 552 n.º 10: after 552 n.º 9, the taxa must be paid within 10 days of the notification of the
final refusal of legal aid, on pain of the petition being removed — unless that refusal is notified
only after the defendant was cited. `pagamento = none`: never paid.
Source: Lei 41/2013 [anexo] art. 552 n.º 10 (vigor 2026-12-01) -/
def desentranha552 (citacao notifIndeferimento : Nat) (pagamento : Option Nat) : Bool :=
  decide (notifIndeferimento ≤ citacao) &&
  (match pagamento with
   | none => true
   | some q => decide (q > notifIndeferimento + 10))

/-- **An earlier citação only protects** (hence the point of the urgent citação, 561): if the
petition survives with citação on day `c`, it survives with any earlier citação. -/
theorem citacao_cedo_protege (c c' n : Nat) (q : Option Nat) (hc : c' ≤ c)
    (h : desentranha552 c n q = false) : desentranha552 c' n q = false := by
  cases q <;> simp_all [desentranha552] <;> omega

/-- Effects of an annulled citação (other than the interruption of prescription, which survives by
CC 323 n.º 3) subsist only if the defendant is validly cited again within 30 days of the trânsito
of the annulment. Source: Lei 41/2013 [anexo] art. 565 (vigor 1900-01-01) -/
def efeitosSubsistem565 (transitoAnulacao novaCitacao : Nat) : Bool :=
  decide (novaCitacao ≤ transitoAnulacao + 30)

/-! ## 7. Revelia, contestação, réplica (CPC 567–589) -/

/-- Defendant-level data for 567/568. -/
structure Reu where
  contestou : Bool
  citadoPessoalOuProcuracao : Bool   -- 567 n.º 1
  incapazNoAmbito : Bool             -- 568 b) first part
  editalReveliaAbsoluta : Bool       -- 568 b) second part

/-- A fact alleged by the author is confessed by the default of defendant `r` (567 n.º 1) unless
one of the exceptions of 568 applies: a) another defendant contested *and impugned that fact*;
b) *any* defendant is incapable (within the scope of the incapacity) or was cited by edital and
stays in absolute default; c) the parties' will is ineffective; d) written document required.
Source: Lei 41/2013 [anexo] art. 567 n.º 1 (vigor 2019-09-16); art. 568 a)–d) (vigor 1900-01-01) -/
def confessado (reus : List Reu) (r : Reu) (impugnadoPorOutro vontadeIneficaz docEscrito : Bool) :
    Bool :=
  !r.contestou && r.citadoPessoalOuProcuracao &&
  !(impugnadoPorOutro ||
    reus.any (fun x => x.incapazNoAmbito || x.editalReveliaAbsoluta) ||
    vontadeIneficaz || docEscrito)

/-- **568 a) is per fact, 568 b) is global**: adding a co-defendant can only remove confessions;
and one incapable (or edital-cited, absent) co-defendant protects *every* defaulting defendant on
*every* fact, while a contesting co-defendant protects only the facts he impugns. -/
theorem confessado_antitone (reus : List Reu) (x r : Reu) (i v d : Bool)
    (h : confessado (x :: reus) r i v d = true) : confessado reus r i v d = true := by
  unfold confessado at *
  simp only [List.any_cons] at h
  revert h
  cases r.contestou <;> cases r.citadoPessoalOuProcuracao <;> cases i <;> cases v <;> cases d <;>
    cases reus.any (fun x => x.incapazNoAmbito || x.editalReveliaAbsoluta) <;> simp

theorem incapaz_protege_todos (reus : List Reu) (x r : Reu) (i v d : Bool)
    (hx : x ∈ reus) (hinc : x.incapazNoAmbito = true) : confessado reus r i v d = false := by
  have : reus.any (fun x => x.incapazNoAmbito || x.editalReveliaAbsoluta) = true :=
    List.any_eq_true.mpr ⟨x, hx, by simp [hinc]⟩
  simp [confessado, this]

/-- Revelia operante: 10 days for the author's lawyer, then 10 for the defendant's, then judgment.
Source: Lei 41/2013 [anexo] art. 567 n.º 2 (vigor 2019-09-16) -/
def alegacoesRevelia : Nat × Nat := (10, 10)

/-- Sentence after the final hearing: 30 days. Source: Lei 41/2013 [anexo] art. 607 n.º 1
(vigor 1900-01-01) -/
def prazoSentenca607 : Nat := 30

/-- Default period of judicial acts (re-stated). Source: Lei 41/2013 [anexo] art. 156 n.º 1
(vigor 1900-01-01) -/
def prazoJuiz156 : Nat := 10

/-- **Which period binds the sentence in revelia?** 567 n.º 2 says only "em seguida é proferida
sentença". Reading A applies the general 10 days of 156 n.º 1, reading B the 30 days of 607 n.º 1.
For any calendar of suspended days, the sequential chain author → defendant → judge (counted with
138, 142) ends on the same day as a single 30- (reading A) or 50-day (reading B) period from the
end of the contestação period — so under reading A an undefended case is decided no later than the
judge alone may take after a full trial (607), and under reading B strictly later.
Modelling: each period starts on the last day of the previous one — no notification lag and no
roll-forward (138 n.º 2) of the intermediate terms, which 142 does not cover for successive party
periods and which can only push the chain later (cf. `separate_ge_joint`); so the exact equality
`sA = u` holds only when no intermediate term falls on a closed day. -/
theorem revelia_cadeia (p : Nat → Bool) (e tA tR sA sB u : Nat)
    (h1 : IsTermo p e alegacoesRevelia.1 tA) (h2 : IsTermo p tA alegacoesRevelia.2 tR)
    (hA : IsTermo p tR prazoJuiz156 sA) (hB : IsTermo p tR prazoSentenca607 sB)
    (h30 : IsTermo p e 30 u) :
    sA = u ∧ IsTermo p e 50 sB ∧ u < sB := by
  have hAR : IsTermo p e 20 tR := termo_add p e 10 10 tA tR h1 h2
  have hsA : IsTermo p e 30 sA := termo_add p e 20 10 tR sA hAR hA
  have hsB : IsTermo p e 50 sB := termo_add p e 20 30 tR sB hAR hB
  refine ⟨termo_unique p e 30 sA u hsA h30, hsB, ?_⟩
  have hle := termo_mono_k p e 30 50 u sB (by omega) h30 hsB
  rcases Nat.lt_or_eq_of_le hle with h | h
  · exact h
  · subst h; have := h30.2.1; have := hsB.2.1; omega

/-- Contestação period (re-stated) with the dilação of 245 (`dilacao` above) and the extension of
569 n.ºs 4–5 (at most 30 days). Source: Lei 41/2013 [anexo] art. 569 n.ºs 1, 4–5 (vigor 1900-01-01) -/
def prazoContestacaoMax (pd : Bool) (l : LocalCitacao) (prorrogacao : Nat) : Nat :=
  prazoContestacao pd l + min prorrogacao 30

/-- **Outer bound of the defence**: whatever the place of service and the extension asked for, the
defendant never has more than 95 days (35 of dilação + 30 + 30), reached only when the 30-day
dilação of 245 n.º 3 (service abroad; `.estrangeiro` also stands for edital service, though edital
service cannot be "em pessoa diversa") is cumulated with the 5 days of service on a third person
(245 n.º 5) and the full extension is granted. -/
theorem contestacao_max (pd : Bool) (l : LocalCitacao) (x : Nat) :
    prazoContestacaoMax pd l x ≤ 95 ∧
    (prazoContestacaoMax pd l x = 95 ↔ pd = true ∧ l = .estrangeiro ∧ 30 ≤ x) := by
  cases pd <;> cases l <;> simp [prazoContestacaoMax, prazoContestacao, dilacao] <;> omega

/-- 569 n.º 2: several defendants may all contest until the end of "o prazo que começou a correr em
último lugar". Each defendant `i` is cited on `citacao i` with dilação `dil i`; by 569 n.º 1 the 30
days start at the end of the dilação. Reading S ("start"): the period that started last is the one
with the latest `citacao + dil`; reading C ("citação"): the one of the last-cited defendant.
Source: Lei 41/2013 [anexo] art. 569 n.ºs 1–2 (vigor 1900-01-01) -/
def inicioPrazo (citacao dil : Nat) : Nat := citacao + dil

/-- **Reading S is coherent**: the common term is never earlier than any defendant's own term, for any
calendar of suspensions (138) — so it really is an extension for everybody. -/
theorem leituraS_coerente (p : Nat → Bool) (c1 d1 c2 d2 t1 t2 : Nat)
    (hlast : inicioPrazo c1 d1 ≤ inicioPrazo c2 d2)
    (h1 : IsTermo p (inicioPrazo c1 d1) 30 t1) (h2 : IsTermo p (inicioPrazo c2 d2) 30 t2) :
    t1 ≤ t2 :=
  termo_mono_start p _ _ 30 t1 t2 hlast h1 h2

/-- **Reading C is incoherent**: a defendant cited abroad on day 0 (dilação 30, own term day 60) and
one cited in the comarca on day 10 (term day 40): the period of the last-cited defendant ends 20
days *before* the first defendant's own term, so the "extension" would shorten his defence. -/
theorem leituraC_incoerente :
    IsTermo (fun _ => false) (inicioPrazo 0 30) 30 60 ∧
    IsTermo (fun _ => false) (inicioPrazo 10 0) 30 40 := by
  decide

/-- Which of two identical actions is the second one (where litispendência is raised): the one in
which the defendant was cited later; same-day citations are ordered by the entry of the petitions.
Source: Lei 41/2013 [anexo] art. 582 n.ºs 1–3 (vigor 1900-01-01) -/
structure Acao where
  citacao : Nat
  entrada : Nat
  deriving DecidableEq

def propostaDepois (a b : Acao) : Bool :=
  decide (a.citacao > b.citacao) || (decide (a.citacao = b.citacao) && decide (a.entrada > b.entrada))

/-- **582 always designates exactly one action**, provided the two petitions did not enter at the
same moment (distinct entry numbers): the criterion is a strict total order. -/
theorem litispendencia_exatamente_uma (a b : Acao) (he : a.entrada ≠ b.entrada) :
    (propostaDepois a b = true ∨ propostaDepois b a = true) ∧
    ¬ (propostaDepois a b = true ∧ propostaDepois b a = true) := by
  simp [propostaDepois]; omega

theorem litispendencia_transitiva (a b c : Acao) (h1 : propostaDepois a b = true)
    (h2 : propostaDepois b c = true) : propostaDepois a c = true := by
  simp [propostaDepois] at *; omega

/-- Defendant's position on an alleged fact. -/
inductive Tomada | impugna | silencio | naoSabe
  deriving DecidableEq, Repr

/-- Ónus de impugnação. Silence admits the fact unless it is opposed to the defence as a whole,
confession is inadmissible, or only a written document can prove it; "não sei" equals confession for
personal facts (or facts the defendant must know) and impugnação otherwise; none of this applies to
incapable/absent/unknown parties represented by the MP or an appointed lawyer.
Modelling choice: the "confissão inadmissível" escape of n.º 2 is also applied to "não sei"
(n.º 3 does not say so; a declaration cannot equal an inadmissible confession), while the other two
escapes (opposition to the defence, written document) are not.
Source: Lei 41/2013 [anexo] art. 574 n.ºs 2–4 (vigor 1900-01-01) -/
def admitido574 (t : Tomada) (pessoalOuDeveConhecer oposicaoDefesa semConfissao docEscrito
    representadoMP : Bool) : Bool :=
  !representadoMP &&
  match t with
  | .impugna => false
  | .silencio => !(oposicaoDefesa || semConfissao || docEscrito)
  | .naoSabe => pessoalOuDeveConhecer && !semConfissao

/-- **"Não sei" can be worse than silence.** On a personal fact, saying "I don't know" counts as a
confession even where plain silence would *not* admit the fact because it contradicts the defence
taken as a whole (or needs a written document): the escape clauses of n.º 2 are not repeated in
n.º 3. Exactly characterised: -/
theorem naoSabe_pior_iff (p o s d m : Bool) :
    (admitido574 .naoSabe p o s d m = true ∧ admitido574 .silencio p o s d m = false) ↔
      (m = false ∧ p = true ∧ s = false ∧ (o = true ∨ d = true)) := by
  cases p <;> cases o <;> cases s <;> cases d <;> cases m <;> simp [admitido574]

/-- …and on facts that are neither personal nor ones the defendant must know, "não sei" is always
at least as good as silence. -/
theorem naoSabe_impessoal (o s d m : Bool) :
    admitido574 .naoSabe false o s d m = false := by
  cases m <;> simp [admitido574]

/-- Alteration of the evidence request: the author in the réplica or within 10 days of the
notification of the contestação; the defendant only if there was a counterclaim and the author
replied, within 10 days of the notification of the réplica.
Source: Lei 41/2013 [anexo] art. 552 n.º 6 (vigor 2026-12-01); art. 572 d) (vigor 1900-01-01) -/
def podeAlterarAutor (reuContestou : Bool) : Bool := reuContestou
def podeAlterarReu (reconvencao autorReplicou : Bool) : Bool := reconvencao && autorReplicou
def prazoAlteracaoProva : Nat := 10

/-- Réplica only to answer a counterclaim (and, in negative declaratory actions, to answer the
defendant's constitutive facts); 30 days from the notification of the contestação, which, with
several defendants, is made only after the last contestação or the end of its period.
Source: Lei 41/2013 [anexo] art. 584 n.ºs 1–2, art. 585, art. 575 n.º 2 (vigor 1900-01-01) -/
def admiteReplica (reconvencao apreciacaoNegativa : Bool) : Bool := reconvencao || apreciacaoNegativa

/-- **The defendant's evidence can be altered only after the author's**: whenever the defendant may
alter (572 d)), the author could too (552 n.º 6); the converse fails in every contested action
without counterclaim. (Both conjuncts are immediate from the definitions — a restatement, not a
derived property.) -/
theorem alteracao_assimetria (rec rep : Bool) (hrep : rep = true → admiteReplica rec false = true) :
    (podeAlterarReu rec rep = true → podeAlterarAutor true = true) ∧
    (rec = false → podeAlterarReu rec rep = false) := by
  cases rec <;> cases rep <;> simp_all [podeAlterarReu, podeAlterarAutor, admiteReplica]

/-- Superveniente facts: at the audiência prévia if known before its end; otherwise within 10 days of
the notification of the date of the final hearing (no audiência prévia); otherwise at the final
hearing. The other party answers within 10 days. Returns the last admissible day, `none` = at the
final hearing. Source: Lei 41/2013 [anexo] art. 588 n.ºs 3–4 (vigor 1900-01-01) -/
def limite588 (houveAP : Bool) (fimAP notifDataAF conhecimento : Nat) : Option Nat :=
  if houveAP then (if conhecimento ≤ fimAP then some fimAP else none)
  else (if conhecimento ≤ notifDataAF + 10 then some (notifDataAF + 10) else none)

/-- **No superveniente fact is ever left without a moment**: whenever a deadline exists it is not
earlier than the knowledge of the fact. -/
theorem limite588_apos_conhecimento (h : Bool) (f n k t : Nat) (ht : limite588 h f n k = some t) :
    k ≤ t := by
  unfold limite588 at ht; split at ht <;> split at ht <;> simp at ht <;> omega

/-! ## 8. Audiência prévia and saneamento (CPC 591–598) -/

/-- Purposes of the audiência prévia. Source: Lei 41/2013 [anexo] art. 591 n.º 1 a)–g)
(vigor 2013-09-01) -/
inductive Fim591 | conciliacao | discussaoExcecoes | delimitacao | saneador | adequacao
  | temasProva | programacao
  deriving DecidableEq, Repr

/-- Dispensable only if intended solely for d), e), f).
Source: Lei 41/2013 [anexo] art. 593 n.º 1 (vigor 1900-01-01) -/
def dispensavel593 (fins : List Fim591) : Bool :=
  fins.all (fun x => x == .saneador || x == .adequacao || x == .temasProva)

/-- Purposes replaced by the written orders of 593 n.º 2 a)–d) (saneador, adequação, temas da prova,
programação). Source: Lei 41/2013 [anexo] art. 593 n.º 2 a)–d) (vigor 1900-01-01) -/
def substituivel593 (x : Fim591) : Bool :=
  x == .saneador || x == .adequacao || x == .temasProva || x == .programacao

/-- **593 n.º 1 vs n.º 2 d)**: the written orders that replace a dispensed hearing include the
programming of the final hearing (591 n.º 1 g)), but the literal list of n.º 1 does not let the judge
dispense a hearing that would serve g). The two lists differ exactly on hearings whose purposes are
all replaceable and include programming — which is every ordinary dispensable case, since g) is
needed in every action that proceeds to trial. -/
theorem dispensa_lacuna (fins : List Fim591) :
    (fins.all substituivel593 = true ∧ dispensavel593 fins = false) ↔
      (fins.all substituivel593 = true ∧ Fim591.programacao ∈ fins) := by
  simp only [dispensavel593]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    rw [List.all_eq_true] at h1
    rw [List.all_eq_false] at h2
    obtain ⟨y, hy, hny⟩ := h2
    have := h1 y hy
    cases y <;> simp_all [substituivel593]
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    rw [List.all_eq_false]; exact ⟨_, h2, by decide⟩

/-- Ordinary route: hearing within 30 days after the 590 n.º 2 measures. Dispensa route: orders
within 20 days of the end of the pleadings; 10 days to request a hearing; hearing within the next
20 days. Source: Lei 41/2013 [anexo] art. 591 n.º 1 (vigor 2013-09-01); art. 593 n.ºs 2–3
(vigor 1900-01-01) -/
def prazoAP591 : Nat := 30
def prazoDespachos593 : Nat := 20
def prazoReclamar593 : Nat := 10
def prazoAP593 : Nat := 20

/-- **Dispensing the hearing can delay it.** If a party reclaims against the written orders, the
hearing may lawfully take place up to 50 counting days after the end of the pleadings (plus the time
the notification takes, `lag`), strictly later than the latest date of the ordinary route (30 days),
for every calendar of suspensions. Modelling: the ordinary route is counted from the end of the
pleadings `e`, i.e. there are no 590 n.º 2 diligências (otherwise 591 counts from their conclusion
and the comparison depends on how long they take). -/
theorem dispensa_atrasa (p : Nat → Bool) (e lag t1 t2 t3 u : Nat)
    (h1 : IsTermo p e prazoDespachos593 t1) (h2 : IsTermo p (t1 + lag) prazoReclamar593 t2)
    (h3 : IsTermo p t2 prazoAP593 t3) (hu : IsTermo p e prazoAP591 u) : u < t3 := by
  obtain ⟨a1, c1, -, -⟩ := h1
  obtain ⟨a2, c2, -, -⟩ := h2
  obtain ⟨a3, c3, -, -⟩ := h3
  obtain ⟨au, cu, -, -⟩ := hu
  simp only [prazoDespachos593, prazoReclamar593, prazoAP593, prazoAP591] at *
  have e1 := cnt_add p e t1 t3 a1 (by omega)
  have e2 := cnt_add p t1 t2 t3 (by omega) a3
  have e3 := cnt_add p t1 (t1 + lag) t2 (by omega) a2
  rcases Nat.lt_or_ge u t3 with h | h
  · exact h
  · have e4 := cnt_add p e t3 u (by omega) h
    omega

/-- Witness list: names beyond the legal number are deemed not written; the list may be added to or
altered until 20 days before the final hearing (the other party then has 5 days).
Source: Lei 41/2013 [anexo] art. 511 n.º 3 (vigor 1900-01-01); art. 598 n.º 2 (vigor 1900-01-01) -/
def rolEfetivo {α : Type} (limite : Nat) (rol : List α) : List α := rol.take limite

def podeAditar598 (diaAditamento audienciaFinal : Nat) : Bool := decide (diaAditamento + 20 ≤ audienciaFinal)

/-- **Adding names to a full list is void**: once the list reaches the legal number, any aditamento
under 598 n.º 2 is ineffective (511 n.º 3); only an *alteração* replacing earlier names can change
who is heard. -/
theorem aditamento_ineficaz {α : Type} (limite : Nat) (rol extra : List α)
    (h : limite ≤ rol.length) : rolEfetivo limite (rol ++ extra) = rolEfetivo limite rol := by
  simp [rolEfetivo, List.take_append_of_le_length h]

theorem rolEfetivo_le {α : Type} (limite : Nat) (rol : List α) :
    (rolEfetivo limite rol).length ≤ limite := by
  simp only [rolEfetivo, List.length_take]; omega

/-- Witness limits: 10 per side for the action (halved in actions of value ≤ the 1st-instance
alçada `A`); with a counterclaim each party may *also* offer up to 10 for it and its defence.
Literal reading (L): the halving of n.º 1 does not reach n.º 2. Proportional reading (P): it does.
Source: Lei 41/2013 [anexo] art. 511 n.ºs 1–2 (vigor 1900-01-01) -/
def limiteAcao (A valor : Nat) : Nat := if valor ≤ A then 5 else 10
def limiteL (A valor : Nat) (reconv : Bool) : Nat := limiteAcao A valor + (if reconv then 10 else 0)
def limiteP (A valor : Nat) (reconv : Bool) : Nat :=
  limiteAcao A valor + (if reconv then limiteAcao A valor else 0)

/-- **Literal reading anomaly**: in every small action (value ≤ alçada) with a counterclaim, the
counterclaim — however small — has twice the witnesses of the main claim, and each side's total
triples (5 → 15). Under the proportional reading the counterclaim never has more witnesses than the
claim. The readings agree exactly above the alçada or without counterclaim. -/
theorem limite511_leituras (A v : Nat) (r : Bool) :
    (limiteL A v r = limiteP A v r ↔ (A < v ∨ r = false)) ∧
    (v ≤ A → r = true → limiteL A v r = 3 * limiteAcao A v) ∧
    limiteP A v r ≤ 2 * limiteAcao A v := by
  cases r <;> simp [limiteL, limiteP, limiteAcao] <;> split <;> omega

/-- Both readings are monotone in the value of the action (no reverse cliff): the only jump is +5
(or +10 under P with counterclaim) when the value crosses the alçada. -/
theorem limite511_mono (A v v' : Nat) (r : Bool) (h : v ≤ v') :
    limiteL A v r ≤ limiteL A v' r ∧ limiteP A v r ≤ limiteP A v' r := by
  by_cases h1 : v ≤ A <;> by_cases h2 : v' ≤ A <;> cases r <;>
    simp [limiteL, limiteP, limiteAcao, h1, h2] <;> omega

end Law.Processo.Declarativo
