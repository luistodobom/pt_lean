import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S729
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 211/2005 art. 11 (decreto): stas no n.º 3, aos pedidos apresentados a partir de 1 de Janeiro de 2006. 2 - O artigo 90.º-A do Código do IRC, a este aditado pelo presente decreto-lei, bem como o artigo 1 -/
theorem StaleCodeRef_14005 : citesMissing a232686 "decreto" "11" a3707 { act := "Lei 2/2014", art := "90-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings