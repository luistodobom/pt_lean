import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S153
import Gen.Acts.S270
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 74/1974 art. 14 (decreto): angidas pelos planos sectoriais de reorganização ou de reconversão referidos no artigo 10.º, ou cuja localização favoreça a realização dos objectivos de ordenamento do ter -/
theorem DeadRef_4631 : citesRevoked a112391 "decreto" "14" a112391 { act := "DL 74/1974", art := "10", sub := "", ctx := "decreto" } := by decide +kernel

/-- DL 75/1974 art. 44 (decreto):  quebra dos selos será punida nos termos do § 4.º do artigo 185.º e do § 2.º do artigo 310.º do Código Penal. 6. Proferido o despacho ordenando a desselagem, deverão os ser -/
theorem DeadRef_4632 : citesRevoked a112398 "decreto" "44" a1040 { act := "DL 48/1995", art := "310", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 90/1974 art. 5 (decreto):  artigo 110.º do Código Comercial Português, sendo-lhes aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o -/
theorem DeadRef_4633 : citesRevoked a112448 "decreto" "5" a91911 { act := "DL 46312/1965", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 90/1974 art. 5 (decreto): omercial Português, sendo-lhes aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o despacho do Conselho de M -/
theorem DeadRef_4634 : citesRevoked a112448 "decreto" "5" a91911 { act := "DL 46312/1965", art := "21", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings