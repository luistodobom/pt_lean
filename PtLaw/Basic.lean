/-!
# Portuguese consolidated law: core model

Every consolidated diploma from the Diário da República becomes an `Act`: its key
(e.g. `"DL 215/1989"`) and its articles. Each article records its label
(`"43-D"`), status, the date its current version entered into force, and the
provisions its text cites (resolved to act key + article label).

Findings are stated as theorems about this data and checked by the kernel
(`by decide`), e.g. "article 17 of A is in force, cites article 39 of B, and
article 39 of B is revoked".
-/
namespace PtLaw

inductive Status where
  | inForce     -- current version in force
  | revoked     -- revoked / lapsed (DRE "Revogado pelo …")
  | scheduled   -- current version enters into force after the snapshot date
  | toBeRevoked -- in force now, revocation already published with a later effective date
  deriving DecidableEq, Repr, Inhabited

/-- A cited provision: act key, article label, optional subdivision ("n3", "n3/a"). -/
structure Ref where
  act : String
  art : String
  sub : String := ""
  ctx : String := ""        -- target context when known (internal references); "" = main body
  deriving DecidableEq, Repr

structure Article where
  ctx    : String          -- "decreto", "corpo", "anexo", "anexo2", ...
  label  : String
  status : Status
  vigor  : String          -- YYYY-MM-DD, "" if unknown
  refs   : List Ref := []
  deriving Repr

structure Act where
  key      : String
  title    : String
  revoked  : Bool := false
  articles : List Article
  deriving Repr

namespace Act

/-- Status of an article (first match in the main body: `corpo`, else `anexo`, else `decreto`). -/
def statusOf (a : Act) (label : String) : Option Status :=
  let pick (c : String) := (a.articles.find? fun x => x.ctx == c && x.label == label).map (·.status)
  (pick "corpo" <|> pick "anexo" <|> pick "decreto")

def has (a : Act) (label : String) : Bool := (a.statusOf label).isSome

def refsOf (a : Act) (ctx label : String) : List Ref :=
  ((a.articles.find? fun x => x.ctx == ctx && x.label == label).map (·.refs)).getD []

def statusIn (a : Act) (ctx label : String) : Option Status :=
  (a.articles.find? fun x => x.ctx == ctx && x.label == label).map (·.status)

/-- Status of the article a reference points to (in its context if given). -/
def target (a : Act) (r : Ref) : Option Status :=
  if r.ctx = "" then a.statusOf r.art else a.statusIn r.ctx r.art

end Act

/-! ## Finding predicates -/

/-- An in-force article cites an article that is revoked. -/
def citesRevoked (src : Act) (ctx label : String) (tgt : Act) (r : Ref) : Prop :=
  src.statusIn ctx label = some .inForce ∧ r ∈ src.refsOf ctx label ∧ r.act = tgt.key ∧
    tgt.target r = some .revoked

/-- An in-force article cites an article whose revocation is already published and takes
effect later (`vigor` of the target = effective date): the reference will break then. -/
def citesSoonRevoked (src : Act) (ctx label : String) (tgt : Act) (r : Ref) : Prop :=
  src.statusIn ctx label = some .inForce ∧ r ∈ src.refsOf ctx label ∧ r.act = tgt.key ∧
    tgt.target r = some .toBeRevoked

instance (src : Act) (c l : String) (tgt : Act) (r : Ref) : Decidable (citesSoonRevoked src c l tgt r) := by
  unfold citesSoonRevoked; infer_instance

/-- An in-force article cites an article the target act does not have. -/
def citesMissing (src : Act) (ctx label : String) (tgt : Act) (r : Ref) : Prop :=
  src.statusIn ctx label = some .inForce ∧ r ∈ src.refsOf ctx label ∧ r.act = tgt.key ∧
    tgt.target r = none

instance (src : Act) (c l : String) (tgt : Act) (r : Ref) : Decidable (citesRevoked src c l tgt r) := by
  unfold citesRevoked; infer_instance
instance (src : Act) (c l : String) (tgt : Act) (r : Ref) : Decidable (citesMissing src c l tgt r) := by
  unfold citesMissing; infer_instance

/-! ## Calendar -/

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def daysIn (y m : Nat) : Nat :=
  match m with
  | 2 => if isLeap y then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- A day/month/year that does not exist (e.g. 31 April). -/
def impossibleDate (d m y : Nat) : Prop := m < 1 ∨ m > 12 ∨ d < 1 ∨ d > daysIn y m

instance (d m y : Nat) : Decidable (impossibleDate d m y) := by unfold impossibleDate; infer_instance

end PtLaw

namespace PtLaw

/-! ## Text defects -/

/-- `pat` occurs in `s` (structural recursion, so the kernel can evaluate it). -/
def occursIn : List Char → List Char → Bool
  | pat, [] => pat.isEmpty
  | pat, c :: cs => pat.isPrefixOf (c :: cs) || occursIn pat cs

/-- `w w` occurs in `s` as separate words (a word repeated by mistake). -/
def repeatedWord (s w : String) : Prop :=
  occursIn (" " ++ w ++ " " ++ w ++ " ").toList s.toList = true

instance (s w : String) : Decidable (repeatedWord s w) := by unfold repeatedWord; infer_instance

/-- Date (d, m, y) is strictly before (d', m', y'). -/
def dateBefore (d m y d' m' y' : Nat) : Prop := y < y' ∨ (y = y' ∧ (m < m' ∨ (m = m' ∧ d < d')))

instance (d m y d' m' y' : Nat) : Decidable (dateBefore d m y d' m' y') := by unfold dateBefore; infer_instance

/-- Snapshot date of the consolidated texts. -/
def snapshot : Nat × Nat × Nat := (9, 12, 2026)

end PtLaw

namespace PtLaw

namespace Act
/-- Entry-into-force date of the current version of an article. -/
def vigorIn (a : Act) (ctx label : String) : Option String :=
  (a.articles.find? fun x => x.ctx == ctx && x.label == label).map (·.vigor)
end Act

/-! ## Tax-specific predicates -/

/-- EBF art. 3.º n.º 3: benefits excluded from the five-year sunset of n.º 1. -/
def ebfSunsetExceptions : List String :=
  ["16", "17", "18", "21", "22", "22-A", "23", "24", "27", "32", "44", "60", "66-A"]

/-- An EBF benefit article (Parts II–III, not excepted) whose current version has been in
force for more than five years: art. 3.º n.º 1 says such norms last five years
"salvo quando disponham em contrário". `y m d` is its entry into force. -/
def ebfPastSunset (ebf : Act) (label : String) (y m d : Nat) : Prop :=
  ebf.statusIn "anexo" label = some .inForce ∧ label ∉ ebfSunsetExceptions ∧
    dateBefore d m (y + 5) snapshot.1 snapshot.2.1 snapshot.2.2

instance (ebf : Act) (l : String) (y m d : Nat) : Decidable (ebfPastSunset ebf l y m d) := by
  unfold ebfPastSunset; infer_instance

/-- An in-force article whose text (excerpt `s`) still uses the obsolete term `t`. -/
def mentionsObsolete (a : Act) (ctx label s t : String) : Prop :=
  a.statusIn ctx label = some .inForce ∧ occursIn t.toList s.toList = true

instance (a : Act) (c l s t : String) : Decidable (mentionsObsolete a c l s t) := by
  unfold mentionsObsolete; infer_instance

end PtLaw
