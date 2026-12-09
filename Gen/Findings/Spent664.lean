import PtLaw.Basic
import Gen.Acts.S664
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 106/2000 art. 36 (decreto): É revogado o Decreto-Lei n.º 295/93, de 25 de Agosto, mantendo-se em vigor o quadro de pessoal anexo à Portaria n.º 975/93, de 4 de Outubro, até à entrada em vigor da portaria prevista no n.º 2 do artigo 30.º Visto e apr -/
theorem Spent_21488 : dateBefore 8 6 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings