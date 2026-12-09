import PtLaw.Basic
import Gen.Acts.S862
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 188-A/2014 art. 1 (decreto): É proibida a captura de sardinha (Sardina pilchardus) nas divisões VIIIc e IX do Conselho Internacional para a Exploração do Mar (CIEM), bem como a manutenção a bordo, transbordo e descarga das capturas desta espécie, da -/
theorem Spent_22182 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 208/2014 art. 3 (decreto): O prazo de entrega do presente modelo, previsto no n.º 1 do artigo 7.º do regime da contribuição extraordinária sobre o setor energético, aprovado pelo artigo 228.º da Lei n.º 83-C/2013, de 31 de dezembro, é prorrogado a -/
theorem Spent_22183 : dateBefore 15 11 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings