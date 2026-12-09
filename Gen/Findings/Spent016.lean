import PtLaw.Basic
import Gen.Acts.S016
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 289/1999 art. 27 (decreto): Os pedidos de autorização de colocação em circulação dos grupos dos antibióticos, coccidiostáticos e substâncias de efeitos específicos e dos factores de crescimento apresentados entre a data de entrada em vigor do prese -/
theorem Spent_17604 : dateBefore 30 9 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 452/1999 art. 4 (decreto): Os técnicos oficiais de contas que, na data da entrada em vigor do Estatuto dos Técnicos Oficiais de Contas, aprovado pelo Decreto-Lei n.º 265/95, de 17 de Outubro, se encontrassem identificados por entidades cuja pontua -/
theorem Spent_17605 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings