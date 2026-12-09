import PtLaw.Basic
import Gen.Acts.S698
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 24/2003 art. 3 (decreto): 1 - Podem ser objecto de moratória, mediante acordo entre as partes, as operações de crédito referidas no artigo 1.º cuja data de vencimento ocorra após 15 de Setembro de 2002. 2 - A moratória destina-se a permitir o dif -/
theorem Spent_21629 : dateBefore 15 9 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings