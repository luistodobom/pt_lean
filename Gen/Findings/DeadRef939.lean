import PtLaw.Basic
import Gen.Acts.S038
import Gen.Acts.S074
import Gen.Acts.S770
import Gen.Acts.S939
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 122-A/2021 art. 4 (decreto):  27 de agosto, salvo o disposto no número seguinte. 2 - A alteração do n.º 5 do artigo 26.º da Portaria n.º 206/2020, de 27 de agosto, prevista no artigo 2.º, produz efeit -/
theorem DeadRef_17145 : citesRevoked a266854 "decreto" "4" a5265 { act := "Portaria 206/2020", art := "26", sub := "n5", ctx := "" } := by decide +kernel

/-- DL 53-A/2021 art. 4 (decreto): 1 - O artigo 13.º-A do Decreto-Lei n.º 10-A/2020, de 13 de março, na redação introduzida pelo prese -/
theorem DeadRef_17146 : citesRevoked a266872 "decreto" "4" a2492 { act := "DL 10-A/2020", art := "13-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 53-A/2021 art. 4 (decreto):  na alínea a) do artigo anterior, no que respeita à revogação dos n.os 2 e 6 do artigo 9.º do Decreto-Lei n.º 10-A/2020, de 13 de março, na sua redação atual, produz efei -/
theorem DeadRef_17147 : citesRevoked a266872 "decreto" "4" a2492 { act := "DL 10-A/2020", art := "9", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 53-A/2021 art. 4 (decreto):  na alínea a) do artigo anterior, no que respeita à revogação dos n.os 2 e 6 do artigo 9.º do Decreto-Lei n.º 10-A/2020, de 13 de março, na sua redação atual, produz efei -/
theorem DeadRef_17148 : citesRevoked a266872 "decreto" "4" a2492 { act := "DL 10-A/2020", art := "9", sub := "n6", ctx := "" } := by decide +kernel

/-- DLR 15/2021/M art. 44 (anexo): ências, ou risco de ocorrências, de factos mencionados na alínea a) do n.º 1 do artigo 2.º da Lei n.º 54/2008, de 4 de setembro. 2 - O relatório referido no número anteri -/
theorem DeadRef_17149 : citesRevoked a266944 "anexo" "44" a242362 { act := "Lei 54/2008", art := "2", sub := "n1/a", ctx := "" } := by decide +kernel

end PtLaw.Findings