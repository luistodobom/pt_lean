import PtLaw.Basic
import Gen.Acts.S525
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 352/1989 art. 10 (decreto): 2 - Os diplomas regulamentares publicados em execução do Decreto-Lei n.º 154/85, de 9 de Maio, mantêm-se em vigor até à sua substituição pelos diplomas a publicar em execução do presente decreto-lei. Visto e aprovado em  -/
theorem Spent_20960 : dateBefore 2 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings