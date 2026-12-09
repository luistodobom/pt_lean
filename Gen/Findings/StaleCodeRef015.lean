import PtLaw.Basic
import Gen.Acts.S015
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 269/1998 art. 2 (decreto):  sujeita, com as necessárias adaptações, ao regime de oponibilidade do n.º 2 do artigo 237.º-A do Código de Processo Civil. -/
theorem StaleCodeRef_737 : citesMissing a1135 "decreto" "2" a3679 { act := "Lei 41/2013", art := "237-A", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 269/1998 art. 1-A (anexo): go 2.º do diploma preambular, a citação efectua-se nos termos dos n.os 3 a 5 do artigo 237.º-A do Código de Processo Civil, com o efeito disposto no n.º 2 do artigo 238.º do  -/
theorem StaleCodeRef_738 : citesMissing a1135 "anexo" "1-A" a3679 { act := "Lei 41/2013", art := "237-A", sub := "n3", ctx := "" } := by decide +kernel

/-- DL 269/1998 art. 1-A (anexo): go 2.º do diploma preambular, a citação efectua-se nos termos dos n.os 3 a 5 do artigo 237.º-A do Código de Processo Civil, com o efeito disposto no n.º 2 do artigo 238.º do  -/
theorem StaleCodeRef_739 : citesMissing a1135 "anexo" "1-A" a3679 { act := "Lei 41/2013", art := "237-A", sub := "n5", ctx := "" } := by decide +kernel

end PtLaw.Findings