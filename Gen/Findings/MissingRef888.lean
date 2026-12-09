import PtLaw.Basic
import Gen.Acts.S032
import Gen.Acts.S888
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 37/2016 art. 2 (decreto): ento abrangidos pelo decreto-lei a autorizar se aplicam os prazos previstos nos artigos 20.º a 29.º do Decreto-Lei n.º 154/2013, de 5 de novembro, que institui o sistema de acompa -/
theorem MissingRef_16672 : citesMissing a260400 "decreto" "2" a2131 { act := "DL 154/2013", art := "20", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings