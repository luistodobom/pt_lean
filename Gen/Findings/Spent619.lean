import PtLaw.Basic
import Gen.Acts.S619
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 4-A/1997/M art. 3 (decreto): 1 - Fica o Governo Regional autorizado, no âmbito do apoio extraordinário, a transferir para os municípios da Região até ao montante de 1,3 milhões de contos. 2 - A distribuição por cada município das verbas previstas no -/
theorem Spent_21355 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 4-A/1997/M art. 34 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 1998 que digam respeito a cobranças efectuadas em 1997 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 1997. -/
theorem Spent_21356 : dateBefore 31 3 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 103-A/1997 art. 1 (decreto): São prorrogados até 31 de Julho de 1997 os contratos a termo certo cuja prorrogação ou celebração foi permitida pelo Decreto-Lei n.º 81-A/96, de 21 de Junho, incluindo os contratos de pessoal que, tendo desempenhado funç -/
theorem Spent_21357 : dateBefore 31 7 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 103-A/1997 art. 3 (decreto): 1 - A data limite para afixação das listas nominativas a que se refere a parte final do n.º 5 da Resolução do Conselho de Ministros n.º 23-A/97, de 14 de Fevereiro, é fixada em 16 de Junho de 1997, sem prejuízo de aquela -/
theorem Spent_21358 : dateBefore 30 6 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 20/1997 art. 14 (decreto): O presente Tratado entrará em vigor na data em que ambas as Partes Contratantes tiverem notificado, por via diplomática, o cumprimento dos processos constitucionais vigentes em cada país. O presente Tratado será válido a -/
theorem Spent_21359 : dateBefore 30 5 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings