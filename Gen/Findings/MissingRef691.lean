import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S691
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 468/2002 art. 10 (anexo): ora. 2 - No caso previsto no número anterior, e como previsto nos n.os 4 e 5 do artigo 22.º do Decreto-Lei n.º 374/89, com a redacção do Decreto-Lei n.º 8/2000, o titular  -/
theorem MissingRef_13246 : citesMissing a220647 "anexo" "10" a849 { act := "DL 374/1989", art := "22", sub := "n4", ctx := "" } := by decide +kernel

/-- Portaria 468/2002 art. 10 (anexo): ora. 2 - No caso previsto no número anterior, e como previsto nos n.os 4 e 5 do artigo 22.º do Decreto-Lei n.º 374/89, com a redacção do Decreto-Lei n.º 8/2000, o titular  -/
theorem MissingRef_13247 : citesMissing a220647 "anexo" "10" a849 { act := "DL 374/1989", art := "22", sub := "n5", ctx := "" } := by decide +kernel

end PtLaw.Findings