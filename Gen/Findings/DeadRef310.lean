import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S244
import Gen.Acts.S310
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 384/1976 art. 3 (decreto):  se situe a respectiva sede, com vista à sua inscrição no registo mencionado no artigo 15.º do Decreto-Lei n.º 594/74, de 7 de Novembro. -/
theorem DeadRef_4918 : citesRevoked a119850 "decreto" "3" a594 { act := "DL 594/1974", art := "15", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 425-D/1976 art. 3 (decreto): 2. Os professores a tempo parcial, contratados ao abrigo do artigo 3.º do Decreto-Lei n.º 92/72, de 18 de Março, receberão mensalmente x/18 do vencime -/
theorem DeadRef_4919 : citesRevoked a119979 "decreto" "3" a107242 { act := "DL 92/1972", art := "3", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings