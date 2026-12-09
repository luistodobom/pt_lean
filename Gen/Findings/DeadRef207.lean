import PtLaw.Basic
import Gen.Acts.S172
import Gen.Acts.S207
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 49120/1969 art. 13 (decreto): rtuguesa ou aos centros de actividades circum-escolares, nos termos do n.º 3 do artigo 52.º do Decreto-Lei n.º 47311, de 12 de Novembro de 1966, aplicável à Mocidade Portu -/
theorem DeadRef_4127 : citesRevoked a101052 "decreto" "13" a95203 { act := "DL 47311/1966", art := "52", sub := "n3", ctx := "" } := by decide +kernel

/-- Decreto 49120/1969 art. 13 (decreto): e 12 de Novembro de 1966, aplicável à Mocidade Portuguesa Feminina por força do artigo 62.º do mesmo diploma. 2. Em igualdade de classificação profissional constituem cond -/
theorem DeadRef_4128 : citesRevoked a101052 "decreto" "13" a95203 { act := "DL 47311/1966", art := "62", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings