import PtLaw.Basic
import Gen.Acts.S659
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 546/1999 art. 11 (decreto): 1 - É revogado o Decreto-Lei n.º 114/93, de 12 de Abril, incluindo o respectivo anexo, sem prejuízo de este continuar a produzir efeitos até à data da entrada em vigor da portaria prevista no artigo anterior. 2 - A revog -/
theorem Spent_21475 : dateBefore 25 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings