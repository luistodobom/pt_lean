import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47344/1966 art. 1776 (anexo): -A. 2 - É aplicável o disposto no artigo 1420.º, no n.º 2 do artigo 1422.º e no artigo 1424.º do Código de Processo Civil, com as necessárias adaptações. 3 - As decisões pro -/
theorem StaleCodeRef_201 : citesMissing a569 "anexo" "1776" a3679 { act := "Lei 41/2013", art := "1424", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings