import PtLaw.Basic
import Gen.Acts.S107
import Gen.Acts.S124
import Gen.Acts.S125
import Gen.Acts.S172
import Gen.Acts.S178
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47562/1967 art. 46 (decreto): ue se referem o artigos 16.º do Decreto-Lei n.º 22804, de 6 de Julho de 1933, o artigo 3.º do Decreto-Lei n.º 44882, de 14 de Fevereiro de 1963, o artigo 4.º do Decreto-L -/
theorem DeadRef_3987 : citesRevoked a95938 "decreto" "46" a87347 { act := "DL 44882/1963", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 47562/1967 art. 46 (decreto): o de 1933, o artigo 3.º do Decreto-Lei n.º 44882, de 14 de Fevereiro de 1963, o artigo 4.º do Decreto-Lei n.º 44949, de 30 de Março de 1963, e o artigo 3.º do Decreto-Lei -/
theorem DeadRef_3988 : citesRevoked a95938 "decreto" "46" a87595 { act := "DL 44949/1963", art := "4", sub := "", ctx := "" } := by decide +kernel

/-- DL 47601/1967 art. único (decreto): e 1966, do artigo 20.º do Decreto-Lei n.º 47303, de 7 de Novembro de 1966, e do artigo 52.º do Decreto-Lei n.º 47311, de 12 de Novembro de 1966, devem ser interpretadas no -/
theorem DeadRef_3989 : citesRevoked a96067 "decreto" "único" a95203 { act := "DL 47311/1966", art := "52", sub := "", ctx := "" } := by decide +kernel

/-- DL 47611/1967 art. 5 (decreto): O disposto no n.º 2 do artigo 20.º do Decreto-Lei n.º 44063, de 28 de Novembro de 1961, é aplicável aos primeiros- -/
theorem DeadRef_3990 : citesRevoked a96091 "decreto" "5" a84648 { act := "DL 44063/1961", art := "20", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 47611/1967 art. 288 (decreto): ra do dia da apresentação. ARTIGO 18.º Para reembolso das despesas referidas no artigo 49.º do Decreto-Lei n.º 44063, de 28 de Novembro de 1961, os conservadores podem cob -/
theorem DeadRef_3991 : citesRevoked a96091 "decreto" "288" a84648 { act := "DL 44063/1961", art := "49", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings