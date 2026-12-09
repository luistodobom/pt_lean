import PtLaw.Basic
import Gen.Acts.S334
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 353-T/1977 art. 3 (decreto): 1. O Governo inscreverá no Orçamento Geral do Estado, em cada exercício, as verbas necessárias à satisfação do financiamento das infra-estruturas de longa duração já existentes ou a realizar, e definidas de acordo com o  -/
theorem Spent_20368 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 66/1977 art. 1 (decreto): Fica o Governo autorizado, através do Ministro das Finanças, a celebrar com o Banco Europeu de Investimentos empréstimos e outras operações de crédito até ao montante de 200 milhões de unidades de conta europeia, integra -/
theorem Spent_20369 : dateBefore 20 9 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings