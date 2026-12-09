import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S069
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 343/2015 art. 1 (decreto): rados (RNCCI), estas últimas designadas por equipas domiciliárias, previstas no artigo 12.º do Decreto-Lei n.º 101/2006, de 6 de junho, alterado pelo Decreto-Lei n.º 136/2 -/
theorem MissingRef_2609 : citesMissing a4930 "decreto" "1" a1645 { act := "DL 101/2006", art := "12", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings