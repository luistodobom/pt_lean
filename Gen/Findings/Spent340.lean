import PtLaw.Basic
import Gen.Acts.S340
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 534/1977 art. 3 (decreto): Fica a Imprensa Nacional-Casa da Moeda autorizada a cunhar até um limite de 20000 exemplares da emissão autorizada pelo Decreto n.º 847/76 da moeda de 25$00 com acabamento proof-like, destinada a comercialização, nas con -/
theorem Spent_20378 : dateBefore 20 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 90/1977 art. 1 (decreto): 2 - O disposto no número precedente aplicar-se-á igualmente às infra-estruturas de longa duração já existentes à data da entrada em vigor do presente diploma. 3 - Até 31 de Dezembro de 1980 este esquema de financiamento  -/
theorem Spent_20379 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 90/1977 art. 6 (decreto): O financiamento das infra-estruturas de longa duração a realizar nos anos de 1978, 1979 e 1980, com base em projectos devidamente aprovados por despacho conjunto dos Ministros das Finanças e dos Transportes e Comunicaçõe -/
theorem Spent_20380 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 563/1977 art. 10 (decreto): 1 - No ano de 1977, as entidades que não fizeram a remessa do mapa em anexo às entidades referidas no artigo 2.º deverão fazê-lo até 31 de Janeiro de 1978, sob pena de incorrerem nas penalidades previstas no artigo 8.º 2 -/
theorem Spent_20381 : dateBefore 31 1 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings