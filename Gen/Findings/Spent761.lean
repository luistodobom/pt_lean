import PtLaw.Basic
import Gen.Acts.S761
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 2-A/2008/M art. 39 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2009 que digam respeito a cobranças efectuadas em 2008 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2008. -/
theorem Spent_21819 : dateBefore 31 3 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 13/2008 art. 1 (decreto): O presente decreto-lei introduz alterações ao Estatuto dos Benefícios Fiscais, aprovado pelo Decreto-Lei n.º 215/89, de 1 de Julho, de modo a prorrogar o regime fiscal especial aplicável às entidades que se licenciem par -/
theorem Spent_21820 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/2008/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio, por conta das dotações inscrit -/
theorem Spent_21821 : dateBefore 31 1 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 19/2008 art. 1 (decreto): É prorrogado o âmbito de vigência do Decreto-Lei n.º 28/2006, de 15 de Fevereiro, até 31 de Dezembro de 2008. -/
theorem Spent_21822 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 4/2008/M art. 6 (decreto): O complemento de pensão terá cabimento orçamental no ano de 2009. -/
theorem Spent_21823 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 118/2008 art. 1 (decreto): As regras sobre a determinação do vencimento de exercício dos conservadores, notários e oficiais dos registos e do notariado fixadas transitoriamente para o ano de 2002 pela Portaria n.º 1448/2001, de 22 de Dezembro, man -/
theorem Spent_21824 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings