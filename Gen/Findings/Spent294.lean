import PtLaw.Basic
import Gen.Acts.S294
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 412/1975 art. único (decreto): É autorizada a Santa Casa da Misericórdia de Lisboa, quer para a sua própria gerência, quer para as gerências da lotaria nacional e das apostas mútuas desportivas, a escriturar a receita de cada ano económico até 14 de F -/
theorem Spent_20212 : dateBefore 29 7 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings