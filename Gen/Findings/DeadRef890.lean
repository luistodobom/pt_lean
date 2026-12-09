import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S600
import Gen.Acts.S863
import Gen.Acts.S890
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 15/2017 art. 4 (decreto): sição de pessoal nos termos do Decreto-Lei n.º 200/2006, de 25 de outubro, e do artigo 250.º da Lei Geral do Trabalho em Funções Públicas, aprovada em anexo à Lei n.º 35/20 -/
theorem DeadRef_16721 : citesRevoked a260554 "decreto" "4" a3706 { act := "Lei 35/2014", art := "250", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 20/2017 art. 1 (decreto):  pequena produção (UPP) que utilizam fontes de energia renovável, nos termos do artigo 31.º do Decreto-Lei n.º 153/2014, de 20 de outubro. -/
theorem DeadRef_16722 : citesRevoked a260564 "decreto" "1" a257273 { act := "DL 153/2014", art := "31", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 41/2017 art. 4 (decreto):  abrangidos por contratos de aquisição de energia (CAE) celebrados ao abrigo do artigo 15.º do Decreto-Lei n.º 182/95, de 27 de julho, ou similares a estes noutros Estados -/
theorem DeadRef_16723 : citesRevoked a260618 "decreto" "4" a196494 { act := "DL 182/1995", art := "15", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings