import PtLaw.Basic
import Gen.Acts.S847
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 153/2013 art. 2 (decreto): 1 - A partir da entrada em vigor da presente portaria e até 31 de dezembro de 2013 é aplicável à captura da espécie sarda (Scomber scombrus) atribuída a Portugal, nas zonas VIIIc, IX, X definidas pelo Conselho Internacio -/
theorem Spent_22103 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 2/2013/A art. 23 (decreto): O artigo 5.º do Decreto Legislativo Regional n.º 14/2009/A, de 29 de julho, na redação que lhe foi dada pelo artigo 23.º do Decreto Legislativo Regional n.º 3/2012/A, de 13 de janeiro, passa a ter a seguinte redação: "Ar -/
theorem Spent_22104 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 2/2013/A art. 28 (decreto): Fica suspensa durante o ano de 2013 a aplicação da Portaria n.º 87/2010, de 8 de setembro, relativamente à comparticipação das famílias pela utilização dos serviços de ama, creches, jardins de infância, nas vertentes de  -/
theorem Spent_22105 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 2/2013/A art. 37 (decreto): Fica suspensa, durante o ano de 2013, a obrigação de reembolso de incentivo prevista no n.º 3 do artigo 22.º, n.º 3 do artigo 27.º e n.º 4 do artigo 32.º do Decreto Legislativo Regional n.º 19/2007/A, de 23 de julho, alt -/
theorem Spent_22106 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 167/2013 art. 2 (decreto): O montante correspondente às taxas previstas no ponto 5 da Portaria n.º 403/86, de 26 de julho, arrecadado desde o início do ano de 2012 até à presente data, é afeto à Secretaria-Geral do Ministério da Administração Inte -/
theorem Spent_22107 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 62/2013 art. 12 (decreto): Até 31 de dezembro de 2015 o disposto no presente diploma não é aplicável às entidades públicas que façam parte do Serviço Nacional de Saúde, salvo quando o credor seja uma micro ou pequena empresa cujo estatuto esteja c -/
theorem Spent_22108 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings