import PtLaw.Basic
import Gen.Acts.S261
import Gen.Acts.S278
import Gen.Acts.S289
import Gen.Acts.S305
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 147/1976 art. 10 (decreto): Desde já, enquanto não forem fixados os quadros a que se refere o n.º 1 do artigo 40.º do Decreto-Lei n.º 402/73, de 11 de Agosto, é atribuído à Faculdade de Pedagogi -/
theorem DeadRef_4876 : citesRevoked a118768 "decreto" "10" a110837 { act := "DL 402/1973", art := "40", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 150/1976 art. 2 (decreto): to-Lei n.º 340/75, de 3 de Julho, e à actualização nos termos dos n.os 1 e 2 do artigo 2.º do Decreto-Lei n.º 498-E/74, de 30 de Setembro. -/
theorem DeadRef_4877 : citesRevoked a118802 "decreto" "2" a113836 { act := "DL 498-E/1974", art := "2", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 150/1976 art. 2 (decreto): to-Lei n.º 340/75, de 3 de Julho, e à actualização nos termos dos n.os 1 e 2 do artigo 2.º do Decreto-Lei n.º 498-E/74, de 30 de Setembro. -/
theorem DeadRef_4878 : citesRevoked a118802 "decreto" "2" a113836 { act := "DL 498-E/1974", art := "2", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 179/1976 art. único (decreto): soal dos Serviços de Apoio do Conselho da Revolução, a que se refere o n.º 1 do artigo 15.º do Decreto-Lei n.º 246-B/75, de 21 de Maio, passa a ter a composição que consta -/
theorem DeadRef_4879 : citesRevoked a118971 "decreto" "único" a116040 { act := "DL 246-B/1975", art := "15", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings