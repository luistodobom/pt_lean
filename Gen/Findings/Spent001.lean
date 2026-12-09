import PtLaw.Basic
import Gen.Acts.S001
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 11/1994/M art. 36 (corpo): As receitas depositadas nos cofres da Região até 31 de Março de 1994 que digam respeito a cobranças efectuadas em 1993 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 1993. -/
theorem Spent_17436 : dateBefore 31 3 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 28-A/1999/M art. 4 (decreto): Até à entrada em vigor do Orçamento da Região Autónoma da Madeira para o ano de 2000, as despesas do IDE-RAM serão satisfeitas em conta das correspondentes dotações fixadas, no orçamento de 1999, para os diversos departa -/
theorem Spent_17437 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings