import PtLaw.Basic
import Gen.Acts.S629
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 331/1997 art. único (decreto): Os contratos de trabalho a termo certo do pessoal auxiliar no exercício de funções de acção educativa na administração local autárquica são prorrogados, a título excepcional, até 30 de Setembro de 1998. Visto e aprovado  -/
theorem Spent_21380 : dateBefore 30 9 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 340/1997 art. 4 (decreto): 1 - Os pedidos de empréstimos deverão ser apresentados às instituições referidas no artigo anterior até 30 de Abril de 1998. 2 - O prazo para contratação dos empréstimos termina em 30 de Junho de 1998. -/
theorem Spent_21381 : dateBefore 30 6 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 347/1997 art. 4 (decreto): 1 - Os pedidos de empréstimos deverão ser apresentados às instituições referidas no artigo anterior até 30 de Abril de 1998. 2 - O prazo para contratação dos empréstimos termina em 30 de Junho de 1998. -/
theorem Spent_21382 : dateBefore 30 6 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings