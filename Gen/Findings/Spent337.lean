import PtLaw.Basic
import Gen.Acts.S337
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 452/1977 art. 2 (decreto): A autorização concedida ao Governo pelo n.º 2 do artigo 11.º do Decreto-Lei n.º 43341, de 22 de Novembro de 1960, abrangerá todos os encargos inerentes à realização da participação de Portugal no capital social do Banco  -/
theorem Spent_20377 : dateBefore 22 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings