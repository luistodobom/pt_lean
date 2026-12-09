import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S213
import Gen.Acts.S237
import Gen.Acts.S325
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 77/1977 art. 13 (decreto): el. 4. Não é aplicável ao concurso previsto neste artigo o disposto no n.º 2 do artigo 7.º do Decreto-Lei n.º 260-A/75, de 26 de Maio. -/
theorem DeadRef_5052 : citesRevoked a122960 "decreto" "13" a600 { act := "DL 260-A/1975", art := "7", sub := "n2", ctx := "" } := by decide +kernel

/-- DR 16/1977 art. 23 (decreto): ção do curso geral dos liceus ou equiparada aplicar-se-á o disposto no n.º 2 do artigo 27.º do Decreto-Lei n.º 49410, de 24 de Novembro de 1969. 4. O Ministro do Comércio  -/
theorem DeadRef_5053 : citesRevoked a123001 "decreto" "23" a101887 { act := "DL 49410/1969", art := "27", sub := "n2", ctx := "" } := by decide +kernel

/-- DR 18/1977 art. 5 (decreto): ares dos funcionários referidos nos números anteriores obedecerá ao disposto no artigo 38.º do Decreto-Lei n.º 414/71, de 27 de Setembro, com a redacção que lhe é dada por -/
theorem DeadRef_5054 : citesRevoked a123062 "decreto" "5" a106089 { act := "DL 414/1971", art := "38", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings