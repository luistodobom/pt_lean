import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S074
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 45/2021 art. 1 (decreto): da de Rede: a) Unidades de internamento e unidades de ambulatório, previstas no artigo 12.º do Decreto-Lei n.º 101/2006, de 6 de junho, na sua redação atual, e unidades de -/
theorem MissingRef_2752 : citesMissing a5281 "decreto" "1" a1645 { act := "DL 101/2006", art := "12", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings