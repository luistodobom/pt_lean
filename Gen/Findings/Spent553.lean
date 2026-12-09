import PtLaw.Basic
import Gen.Acts.S553
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 53/1991 art. 5 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21041 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 385/1991 art. 1 (decreto): 1 - Em representação do Governo, fica o Ministro das Finanças autorizado a dar o seu acordo ao aumento da quota de Portugal no Fundo Africano de Desenvolvimento (FAD) de 41,675 para 58,688 milhões de unidades de conta do -/
theorem Spent_21042 : dateBefore 31 1 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings