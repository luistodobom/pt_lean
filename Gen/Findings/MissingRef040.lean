import PtLaw.Basic
import Gen.Acts.S032
import Gen.Acts.S040
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 83/2023 art. 43 (anexo): ecimento abrangido pelo presente decreto-lei aplicam-se os prazos previstos nos artigos 20.º a 29.º do Decreto-Lei n.º 154/2013, de 5 de novembro. -/
theorem MissingRef_1393 : citesMissing a2636 "anexo" "43" a2131 { act := "DL 154/2013", art := "20", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings