import PtLaw.Basic
import Gen.Acts.S639
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 275/1998 art. 5 (decreto): 1 - A alteração ao disposto no artigo 38.º do Código da Publicidade entra em vigor a 1 de Janeiro de 1999. 2 - Os processos que tenham dado entrada na Inspecção-Geral das Actividades Económicas para instrução até à data  -/
theorem Spent_21418 : dateBefore 1 1 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 277/1998 art. 1 (decreto): O valor do índice 100 das escalas salariais das carreiras do pessoal docente do ensino superior mencionado no artigo 1.º do Decreto-Lei n.º 408/89, de 18 de Novembro, depois de actualizado nos termos do n.º 2.º da Portar -/
theorem Spent_21419 : dateBefore 1 10 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 278/1998 art. único (decreto): O prazo para requerer o reconhecimento dos períodos contributivos estabelecido no n.º 1 do artigo 4.º do Decreto-Lei n.º 335/90, de 29 de Outubro, é alargado até 31 de Dezembro de 1998. Visto e aprovado em Conselho de Mi -/
theorem Spent_21420 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings