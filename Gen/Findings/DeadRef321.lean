import PtLaw.Basic
import Gen.Acts.S308
import Gen.Acts.S313
import Gen.Acts.S321
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRg 4/1976 art. 1 (decreto): 1. O delegado do Governo Regional, previsto no n.º 1 do artigo 38.º do Estatuto Provisório da Região Autónoma dos Açores, será nomeado, exonerado o -/
theorem DeadRef_5023 : citesRevoked a122264 "decreto" "1" a119623 { act := "DL 318-B/1976", art := "38", sub := "n1", ctx := "" } := by decide +kernel

/-- Decreto 906/1976 art. 33 (decreto): , comissários e agentes da Polícia de Segurança Pública, nos termos do n.º 3 do artigo 1.º do Decreto-Lei n.º 533/76, de 8 de Julho ... 62000000$00 -/
theorem DeadRef_5024 : citesRevoked a122296 "decreto" "33" a120459 { act := "DL 533/1976", art := "1", sub := "n3", ctx := "" } := by decide +kernel

end PtLaw.Findings