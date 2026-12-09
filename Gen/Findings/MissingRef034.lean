import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S034
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 68-A/2015 art. 20 (anexo11): es e nomeadamente as decorrentes do previsto no artigo anterior, o disposto nos artigos 15.º, 18.º, 20.º-A, 20.º-B, 21.º, 23.º, 24.º, 25.º, 26.º, 27.º, 28.º e 30.º do Decreto-Lei n.º 172/2006, de 23 de agosto. -/
theorem MissingRef_1197 : citesMissing a2285 "anexo11" "20" a1631 { act := "DL 172/2006", art := "20-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings