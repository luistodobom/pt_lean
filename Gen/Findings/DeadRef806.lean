import PtLaw.Basic
import Gen.Acts.S058
import Gen.Acts.S682
import Gen.Acts.S706
import Gen.Acts.S806
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 655/2010 art. 1 (decreto): nchorra, por motivos biológicos, em cada uma das zonas de operação previstas no artigo 11.º do Regulamento da Pesca por Arte de Arrasto, aprovado pela Portaria n.º 1102-E/ -/
theorem DeadRef_15539 : citesRevoked a248404 "decreto" "1" a4174 { act := "Portaria 1102-E/2000", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- DL 98/2010 art. 24 (anexo): . 2 - Exceptuam-se do disposto no número anterior as alterações introduzidas ao artigo 2.º do Decreto-Lei n.º 196/2003, de 23 de Agosto, e ao artigo 7.º do Decreto-Lei n. -/
theorem DeadRef_15540 : citesRevoked a248425 "anexo" "24" a224940 { act := "DL 196/2003", art := "2", sub := "", ctx := "" } := by decide +kernel

/-- DL 98/2010 art. 24 (anexo): s introduzidas ao artigo 2.º do Decreto-Lei n.º 196/2003, de 23 de Agosto, e ao artigo 7.º do Decreto-Lei n.º 242/2001, de 31 de Agosto, que apenas entram em vigor no dia -/
theorem DeadRef_15541 : citesRevoked a248425 "anexo" "24" a218626 { act := "DL 242/2001", art := "7", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings