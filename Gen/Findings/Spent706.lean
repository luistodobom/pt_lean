import PtLaw.Basic
import Gen.Acts.S706
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 16-A/2003 art. 3 (decreto): A proposta de efectivos em RC e RV para o ano de 2004, devidamente fundamentada, será remetida ao Ministério da Defesa Nacional até 31 de Agosto de 2003. -/
theorem Spent_21650 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings