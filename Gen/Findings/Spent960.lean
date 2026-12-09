import PtLaw.Basic
import Gen.Acts.S960
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 30/2023 art. 2 (decreto): O regime previsto no presente decreto-lei aplica-se aos processos pendentes que correm termos na jurisdição administrativa e fiscal e que terminam por extinção da instância, em razão de confissão, de desistência, de tran -/
theorem Spent_22747 : dateBefore 14 9 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 120/2023 art. 2 (decreto): Durante o ano de 2023, excecionalmente e com o limite de 20 viagens de pesca por ano, não é aplicável o disposto no n.º 2 do artigo 7.º da Portaria n.º 1102-G/2000, de 22 de novembro, na sua redação atual, podendo ser ca -/
theorem Spent_22748 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 120-A/2023 art. 7 (decreto): Beneficiam do apoio previsto na presente secção os agricultores detentores de explorações com efetivo de bovinos de carne e que tenham sido beneficiários no âmbito de uma candidatura apresentada no ano de 2022 ao prémio  -/
theorem Spent_22749 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 120-A/2023 art. 9 (decreto): Beneficiam do apoio previsto na presente secção os detentores de explorações com efetivo produtor de leite de vaca e que tenham sido beneficiários no âmbito de uma candidatura apresentada no ano de 2022 ao prémio à vaca  -/
theorem Spent_22750 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 120-A/2023 art. 11 (decreto): Beneficiam do apoio previsto na presente secção os agricultores detentores de explorações com um efetivo de ovinos ou caprinos que tenham sido beneficiários no âmbito de uma candidatura apresentada no ano de 2022 ao prém -/
theorem Spent_22751 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 22/2023/A art. único (decreto): O prazo para apresentação em Plenário do relatório final da Comissão Eventual para a Reforma do Regimento da Assembleia Legislativa da Região Autónoma dos Açores estabelecido pela Resolução da Assembleia Legislativa da R -/
theorem Spent_22752 : dateBefore 30 9 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 24/2023 art. 11 (decreto): 1 - O disposto na alínea a) do artigo 23.º-A do Decreto-Lei n.º 133/2009, de 2 de junho, e na alínea a) do n.º 1 do artigo 28.º-A do Decreto-Lei n.º 74-A/2017, de 23 de junho, é aplicável aos contratos de crédito por ele -/
theorem Spent_22753 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings