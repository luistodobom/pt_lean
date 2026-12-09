import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S285
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 67/1975 art. 2 (decreto): ada em vigor do presente diploma. 2. Nos arrendamentos contemplados no n.º 3 do artigo 1029.º do Código Civil, ainda que só verbais e anteriores a 1 de Junho de 1967, é conc -/
theorem DeadRef_4735 : citesRevoked a115202 "decreto" "2" a569 { act := "DL 47344/1966", art := "1029", sub := "n3", ctx := "" } := by decide +kernel

end PtLaw.Findings