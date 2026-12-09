import PtLaw.Basic
import Gen.Acts.S973
import Gen.Acts.S974
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 19/2024/M art. 1 (decreto): o Governo Regional é o departamento do Governo, a que se referem a alínea a) do artigo 1.º e o artigo 2.º do Decreto Regulamentar Regional n.º 13/2024/M, de 12 de julho,  -/
theorem DeadRef_17327 : citesRevoked a271264 "decreto" "1" a271042 { act := "DRR 13/2024/M", art := "1", sub := "a", ctx := "" } := by decide +kernel

/-- DRR 19/2024/M art. 1 (decreto): nal é o departamento do Governo, a que se referem a alínea a) do artigo 1.º e o artigo 2.º do Decreto Regulamentar Regional n.º 13/2024/M, de 12 de julho, que tem por mis -/
theorem DeadRef_17328 : citesRevoked a271264 "decreto" "1" a271042 { act := "DRR 13/2024/M", art := "2", sub := "", ctx := "" } := by decide +kernel

/-- DRR 27/2024/M art. 1 (decreto): do na Secretaria Regional das Finanças, a que se refere a alínea f) do n.º 1 do artigo 5.º do Decreto Regulamentar Regional n.º 14/2024/M, de 7 de agosto. -/
theorem DeadRef_17329 : citesRevoked a271441 "decreto" "1" a271109 { act := "DRR 14/2024/M", art := "5", sub := "n1/f", ctx := "" } := by decide +kernel

end PtLaw.Findings