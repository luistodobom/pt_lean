import PtLaw.Basic
import Gen.Acts.S329
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 29/1977 art. 3 (decreto): Não serão tomadas em consideração, para efeitos do n.º 3 do corpo deste artigo, as carreiras concedidas nos termos do § 4.º do artigo 147.º e ainda as que à data do pedido da nova concessão não tenham em exploração ou re -/
theorem Spent_20352 : dateBefore 3 5 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 305/1977 art. 120 (decreto): Pelos comandantes de unidade podem ser concedidos aos sargentos, cabos e soldados, em cada trimestre, a contar do começo do ano, até cinco dias de licença, com vencimentos e sem prejuízo do serviço, quando dela careçam p -/
theorem Spent_20353 : dateBefore 29 4 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings