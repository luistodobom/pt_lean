import PtLaw.Basic
import Gen.Acts.S697
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 318/2002 art. 6 (decreto): A comercialização das moedas cunhadas ao abrigo do presente diploma é feita de acordo com as disposições aplicáveis do Decreto-Lei n.º 178/88, de 19 de Maio, até à publicação do novo regime legal das moedas de colecção.  -/
theorem Spent_21626 : dateBefore 20 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1-A/2003/M art. 37 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2004 que digam respeito a cobranças efectuadas em 2003 poderão, excepcionalmente, ser consideradas com referência a 31 de Dezembro de 2003. -/
theorem Spent_21628 : dateBefore 31 3 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings