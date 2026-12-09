import PtLaw.Basic
import Gen.Acts.S246
import Gen.Acts.S257
import Gen.Acts.S264
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 520/1973 art. 10 (decreto): em os artigos 26.º do Decreto-Lei n.º 408/71, de 27 de Setembro, e o n.º 3.º do artigo 22.º do Decreto-Lei n.º 201/72, de 19 de Junho. 2. O quadro referido no número anter -/
theorem DeadRef_4585 : citesRevoked a111278 "decreto" "10" a107751 { act := "DL 201/1972", art := "22", sub := "n3", ctx := "" } := by decide +kernel

/-- DL 520/1973 art. 17 (decreto): te, do quadro anexo ao presente diploma, nos termos das regras estabelecidas no artigo 39.º do Decreto-Lei n.º 201/72. 2. O disposto no número anterior é extensivo ao pess -/
theorem DeadRef_4586 : citesRevoked a111278 "decreto" "17" a107751 { act := "DL 201/1972", art := "39", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 733/1973 art. 38 (decreto): Centro e mediante prévia autorização do Ministro respectivo e de harmonia com o artigo 29.º do Decreto-Lei n.º 180/73, de 19 de Abril. -/
theorem DeadRef_4587 : citesRevoked a111349 "decreto" "38" a110039 { act := "DL 180/1973", art := "29", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 733/1973 art. 40 (decreto):  por intermédio do Instituto Nacional de Investigação Industrial, nos termos do artigo 31.º do Decreto-Lei n.º 180/73, de 19 de Abril. -/
theorem DeadRef_4588 : citesRevoked a111349 "decreto" "40" a110039 { act := "DL 180/1973", art := "31", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings