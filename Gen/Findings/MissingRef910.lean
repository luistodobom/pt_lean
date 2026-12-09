import PtLaw.Basic
import Gen.Acts.S027
import Gen.Acts.S910
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 101/2018 art. 5 (decreto): om as demais entidades com competências nesta área, sem prejuízo do disposto no artigo 80.º do Decreto-Lei n.º 112/2009, de 16 de setembro; c) Participar na promoção, cons -/
theorem MissingRef_16818 : citesMissing a263386 "decreto" "5" a1854 { act := "DL 112/2009", art := "80", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings