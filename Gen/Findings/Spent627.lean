import PtLaw.Basic
import Gen.Acts.S627
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 298/1997 art. 2 (decreto): 1 - A moratória destina-se a permitir a prorrogação, por dois anos, do plano de reembolso das operações contratadas com as instituições de crédito ao abrigo das linhas de crédito de curto prazo para a agricultura, silvic -/
theorem Spent_21377 : dateBefore 1 7 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings