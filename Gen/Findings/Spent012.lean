import PtLaw.Basic
import Gen.Acts.S012
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 349/1993 art. 10 (corpo): As entidades patronais devem tomar todas as medidas necessárias para que, até 31 de Dezembro de 1996, os postos de trabalho já existentes à data da entrada em vigor do presente diploma estejam adaptados por forma a obede -/
theorem Spent_17575 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 281/1993 art. 7 (corpo): 1 - O disposto nos artigos 1.º a 5.º do presente diploma vigora até 31 de Dezembro de 1993. 2 - Enquanto vigorarem as disposições referidas no número anterior ficam suspensas as disposições dos n.os 3 e 5 do artigo 13.º  -/
theorem Spent_17576 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings