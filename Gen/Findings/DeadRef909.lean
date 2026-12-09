import PtLaw.Basic
import Gen.Acts.S018
import Gen.Acts.S668
import Gen.Acts.S909
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 238/2018 art. 2 (decreto): ham entregado o registo da produção dos últimos 3 anos, nos termos previstos no artigo 3.º do Decreto Regulamentar n.º 14/2000, de 21 de setembro e no artigo 32.º do Decr -/
theorem DeadRef_16814 : citesRevoked a263105 "decreto" "2" a215043 { act := "DR 14/2000", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- DL 76/2018 art. 26 (anexo): e Investigação Criminal da Polícia Judiciária, observado o disposto no n.º 3 do artigo 124.º do Decreto-Lei n.º 275-A/2000, de 9 de novembro, na sua redação atual; k) 30 %  -/
theorem DeadRef_16815 : citesRevoked a263227 "anexo" "26" a1334 { act := "DL 275-A/2000", art := "124", sub := "n3", ctx := "" } := by decide +kernel

end PtLaw.Findings