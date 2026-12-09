import PtLaw.Basic
import Gen.Acts.S451
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 330/1984 art. 10 (decreto): O Chefe do Estado-Maior de cada ramo das Forças Armadas, até ao termo do prazo previsto no n.º 3 do artigo 1.º, deve, mediante despacho, determinar os procedimentos necessários à apreciação, pelos respectivos serviços, d -/
theorem Spent_20763 : dateBefore 8 10 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings