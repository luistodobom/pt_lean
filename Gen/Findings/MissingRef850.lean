import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S850
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 237/2013 art. 10 (decreto): ria aplica-se, subsidiariamente e com as necessárias adaptações, o previsto nos artigos 20.º-B e 21.º do Decreto-Lei n.º 172/2006, de 23 de agosto. 9 - Uma vez emitido o certificado -/
theorem MissingRef_16244 : citesMissing a255075 "decreto" "10" a1631 { act := "DL 172/2006", art := "20-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings