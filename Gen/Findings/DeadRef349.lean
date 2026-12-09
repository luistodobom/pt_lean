import PtLaw.Basic
import Gen.Acts.S259
import Gen.Acts.S308
import Gen.Acts.S333
import Gen.Acts.S349
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 243/1978 art. 1 (decreto): ctivas de Trabalho no âmbito territorial da Região, com ressalva do cominado no artigo 4.º e daquelas que devam ser atribuídas a outros serviços; h) Elaborar e tratar inf -/
theorem DeadRef_5296 : citesRevoked a128405 "decreto" "1" a128405 { act := "DL 243/1978", art := "4", sub := "", ctx := "decreto" } := by decide +kernel

/-- DL 243/1978 art. 6 (decreto): ssoal integrado nos termos dos números anteriores ficará sujeito ao disposto no artigo 49.º do Decreto-Lei n.º 318-B/76, de 30 de Abril. -/
theorem DeadRef_5297 : citesRevoked a128405 "decreto" "6" a119623 { act := "DL 318-B/1976", art := "49", sub := "", ctx := "" } := by decide +kernel

/-- DRg 27/1978/M art. 9 (decreto):  aplica o disposto no n.º 1 do artigo 13.º do Código do Registo Predial, nem no artigo 27.º do Decreto-Lei n.º 289/73, de 6 de Junho. CAPÍTULO IV -/
theorem DeadRef_5298 : citesRevoked a128416 "decreto" "9" a110362 { act := "DL 289/1973", art := "27", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 81/1978 art. 3 (decreto): o ano de 1979 será englobada na dotação que for inscrita, ao abrigo do n.º 1 do artigo 41.º do Decreto-Lei n.º 346/77, de 20 de Agosto, no orçamento para aquele ano dos En -/
theorem DeadRef_5299 : citesRevoked a128459 "decreto" "3" a124745 { act := "DL 346/1977", art := "41", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings