import PtLaw.Basic
import Gen.Acts.S107
import Gen.Acts.S180
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47678/1967 art. 404 (decreto): em no caso do artigo 253.º Artigo 41.º Para reembolso das despesas referidas no artigo 49.º do Decreto-Lei n.º 44063, de 28 de Novembro de 1961, os conservadores podem cob -/
theorem DeadRef_4000 : citesRevoked a96280 "decreto" "404" a84648 { act := "DL 44063/1961", art := "49", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings