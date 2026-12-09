import PtLaw.Basic
import Gen.Acts.S256
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 78/1973 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 300000 contos a importância das obrigações a emitir no ano de 1973 pelo Governador-Geral de Moçambique, ao abrigo do n.º  -/
theorem Spent_20002 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings