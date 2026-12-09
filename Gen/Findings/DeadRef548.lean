import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S174
import Gen.Acts.S524
import Gen.Acts.S548
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 255/1991 art. 2 (decreto): regional de 1.ª e de 2 ª classes é contado para efeitos do disposto no n.º 1 do artigo 5.º do Decreto-Lei n.º 323/89, de 26 de Setembro. -/
theorem DeadRef_9212 : citesRevoked a180514 "decreto" "2" a173412 { act := "DL 323/1989", art := "5", sub := "n1", ctx := "" } := by decide +kernel

/-- Lei 30/1991 art. 2 (decreto): dos artigos 89.º a 98.º do Decreto-Lei n.º 42641, de 12 de Novembro de 1959, do artigo 8.º do Decreto-Lei n.º 47413, de 23 de Dezembro de 1966, e dos Decretos-Leis n.os 2 -/
theorem DeadRef_9213 : citesRevoked a180523 "decreto" "2" a95504 { act := "DL 47413/1966", art := "8", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 748/1991 art. 15 (anexo): de serviço público de telecomunicações, entendidos estes nos termos do n.º 2 do artigo 8.º da Lei n.º 88/89, de 11 de Setembro, que directa ou indirectamente, já explorem -/
theorem DeadRef_9214 : citesRevoked a180601 "anexo" "15" a173275 { act := "Lei 88/1989", art := "8", sub := "n2", ctx := "" } := by decide +kernel

/-- Lei 50/1991 art. 4 (decreto): ados no artigo 3.º, constituem contra-ordenação prevista e punida nos termos do artigo 35.º do Regime Jurídico das Infracções Fiscais Aduaneiras, aprovado pelo Decreto-Lei -/
theorem DeadRef_9215 : citesRevoked a180606 "decreto" "4" a833 { act := "DL 376-A/1989", art := "35", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings