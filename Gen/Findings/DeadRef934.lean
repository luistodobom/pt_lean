import PtLaw.Basic
import Gen.Acts.S036
import Gen.Acts.S038
import Gen.Acts.S059
import Gen.Acts.S934
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 2/2021 art. 9 (decreto): pode fixar a sua cessação em razão das vicissitudes previstas nos n.os 2 a 5 do artigo 11.º do Decreto-Lei n.º 58/2018, de 23 de julho, assim como a caducidade da parte ap -/
theorem DeadRef_17077 : citesRevoked a266175 "decreto" "9" a2424 { act := "DL 58/2018", art := "11", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 2/2021 art. 9 (decreto): pode fixar a sua cessação em razão das vicissitudes previstas nos n.os 2 a 5 do artigo 11.º do Decreto-Lei n.º 58/2018, de 23 de julho, assim como a caducidade da parte ap -/
theorem DeadRef_17078 : citesRevoked a266175 "decreto" "9" a2424 { act := "DL 58/2018", art := "11", sub := "n5", ctx := "" } := by decide +kernel

/-- Portaria 14/2021 art. 2 (decreto): lmente, até 20 viagens de pesca por ano, não é aplicável o disposto no n.º 2 do artigo 7.º da Portaria n.º 1102-G/2000, de 22 de novembro, na sua redação atual, podendo s -/
theorem DeadRef_17079 : citesRevoked a266218 "decreto" "2" a4189 { act := "Portaria 1102-G/2000", art := "7", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 6-A/2021 art. 5 (decreto): Durante o estado de emergência, são derrogados os artigos 5.º-A e 5.º-B do Decreto-Lei n.º 79-A/2020, de 1 de outubro, na sua redação atual. -/
theorem DeadRef_17080 : citesRevoked a266227 "decreto" "5" a2528 { act := "DL 79-A/2020", art := "5-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 6-A/2021 art. 5 (decreto): Durante o estado de emergência, são derrogados os artigos 5.º-A e 5.º-B do Decreto-Lei n.º 79-A/2020, de 1 de outubro, na sua redação atual. -/
theorem DeadRef_17081 : citesRevoked a266227 "decreto" "5" a2528 { act := "DL 79-A/2020", art := "5-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings