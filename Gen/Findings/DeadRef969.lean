import PtLaw.Basic
import Gen.Acts.S040
import Gen.Acts.S485
import Gen.Acts.S969
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 424/2023 art. 12 (decreto): 1 - As pensões de invalidez e de velhice, calculadas ao abrigo do artigo 27.º do Decreto Regulamentar n.º 75/86, de 30 de dezembro, que atinjam montante igua -/
theorem DeadRef_17297 : citesRevoked a270313 "decreto" "12" a162884 { act := "DR 75/1986", art := "27", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 424/2023 art. 12 (decreto):  1 do artigo 4.º 2 - As pensões de invalidez e velhice, calculadas no âmbito do artigo 27.º do Decreto Regulamentar n.º 75/86, de 30 de dezembro, que não atinjam montante  -/
theorem DeadRef_17298 : citesRevoked a270313 "decreto" "12" a162884 { act := "DR 75/1986", art := "27", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 441/2023 art. 1 (decreto): e fevereiro, na sua redação atual, a preencher no concurso previsto no n.º 9 do artigo 54.º do Decreto-Lei n.º 32-A/2023, de 8 de maio, e do artigo 3.º da Portaria n.º 345 -/
theorem DeadRef_17299 : citesRevoked a270354 "decreto" "1" a2628 { act := "DL 32-A/2023", art := "54", sub := "n9", ctx := "" } := by decide +kernel

end PtLaw.Findings