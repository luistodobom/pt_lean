import PtLaw.Basic
import Gen.Acts.S655
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 353/1999 art. 27 (decreto): Até 31 de Dezembro de 2005, podem continuar a ser atribuídas equivalências ao grau de bacharel e ao diploma de estudos superiores especializados ao abrigo do disposto no artigo 10.º do Decreto-Lei n.º 480/88, de 23 de De -/
theorem Spent_21466 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 373/1999 art. 1 (decreto): O valor do índice 100 das escalas salariais das carreiras do pessoal docente do ensino superior mencionado no artigo 1.º do Decreto-Lei n.º 408/89, de 18 de Novembro, depois de actualizado nos termos do n.º 2.º da Portar -/
theorem Spent_21467 : dateBefore 1 10 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings