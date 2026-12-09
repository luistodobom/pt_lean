import PtLaw.Basic
import Gen.Acts.S590
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 884/1994 art. 115-A (decreto): 1 - Até ao fim do ano de 1994, os beneficiários, independentemente da idade, poderão optar livremente, entre todos os previstos, pelo escalão de remuneração convencional para base de incidência das contribuições a vigora -/
theorem Spent_21220 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 701/1994 art. 4 (decreto): 1 - Os pedidos de financiamento serão sempre anuais. 2 - Quando se trate de planos de formação com incidência financeira com mais de um ano económico, deverão as entidades promotoras formular os pedidos de financiamento  -/
theorem Spent_21221 : dateBefore 9 9 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 263/1994 art. 3 (decreto): Fica o INAG excepcionalmente autorizado a proceder, até 31 de Dezembro de 1994, ao ajuste directo de trabalhos cuja estimativa de custo global, não considerando o IVA, seja inferior a 150 milhões de escudos, mediante con -/
theorem Spent_21222 : dateBefore 31 12 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings