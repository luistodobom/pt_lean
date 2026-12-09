import PtLaw.Basic
import Gen.Acts.S238
import Gen.Acts.S268
import Gen.Acts.S313
import Gen.Acts.S327
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 150/1977 art. 11 (decreto):  Ministro das Finanças, a apresentar em duplicado. 2. Ressalvado o disposto nos artigos 28.º e 29.º as assinaturas dos declarantes serão, sob pena de recusa de recebimento das dec -/
theorem DeadRef_5062 : citesRevoked a123422 "decreto" "11" a123422 { act := "DL 150/1977", art := "29", sub := "", ctx := "decreto" } := by decide +kernel

/-- DL 150/1977 art. 25 (decreto): registo ou depósito derivados da anterior transacção, salvo no caso previsto no artigo 77.º do Decreto-Lei n.º 8/74, de 14 de Janeiro. SECÇÃO II Transmissão fora de bolsa -/
theorem DeadRef_5063 : citesRevoked a123422 "decreto" "25" a112102 { act := "DL 8/1974", art := "77", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 52/1977 art. 17 (decreto):  impostos: a) Imposto de compensação (para os veículos a gasóleo) previsto pelo artigo 19.º do Decreto-Lei n.º 477/71, de 6 de Novembro, para os veículos utilizados no tra -/
theorem DeadRef_5064 : citesRevoked a123429 "decreto" "17" a106328 { act := "DL 477/1971", art := "19", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 52/1977 art. 17 (decreto):  utilizados no transporte de pessoas e de mercadorias; b) O imposto previsto no artigo 17.º do Decreto-Lei n.º 477/71, de 6 de Novembro, sobre os veículos utilizados no tr -/
theorem DeadRef_5065 : citesRevoked a123429 "decreto" "17" a106328 { act := "DL 477/1971", art := "17", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 52/1977 art. 17 (decreto):  O imposto para transportes regulares, não turísticos de pessoas, previsto pelo artigo 16.º do citado decreto-lei. 5.2 - Os veículos registados em Portugal passando pelo t -/
theorem DeadRef_5066 : citesRevoked a123429 "decreto" "17" a106328 { act := "DL 477/1971", art := "16", sub := "", ctx := "" } := by decide +kernel

/-- Lei 24/1977 art. 1 (decreto): autal e do imposto de venda de veículos automóveis; i) Alteração da redacção do artigo 7.º do Decreto-Lei n.º 540/76, de 9 de Julho, por forma a incluir novas isenções de -/
theorem DeadRef_5067 : citesRevoked a123478 "decreto" "1" a120473 { act := "DL 540/1976", art := "7", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings