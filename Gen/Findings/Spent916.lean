import PtLaw.Basic
import Gen.Acts.S916
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 150-A/2019 art. 9 (decreto): Os IU são vendidos pela INCM, pelo montante correspondente ao preço unitário, fixado anualmente até ao final do mês de junho do ano precedente, por despacho do Ministro das Finanças, sendo o mesmo fixado em (euro) 0,0019 -/
theorem Spent_22450 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 34/2019 art. 12 (decreto): De forma a assegurar uma transição gradual para o novo regime, durante os anos de 2020 e 2021, os valores referidos no n.º 3 do artigo 4.º e nos n.os 2 e 4 do artigo 5.º são os seguintes: a) 6 pontos percentuais para os  -/
theorem Spent_22451 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 75/2019 art. 15 (decreto): 1 - O conselho de administração do Hospital de Braga, E. P. E., pode, numa fase inicial e anterior à transmissão da gestão do estabelecimento hospitalar, ser composto por um número de membros inferior ao previsto no arti -/
theorem Spent_22452 : dateBefore 31 8 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings