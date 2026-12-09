import PtLaw.Basic
import Gen.Acts.S550
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 307/1991 art. 8 (decreto): 1 - Todos os militares promovidos após 1 de Outubro de 1989 e até à entrada em vigor do presente diploma são posicionados no escalão 1 do posto a que tenham ascendido. 2 - Quando o índice do escalão detido for superior a -/
theorem Spent_21029 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings