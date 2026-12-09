import PtLaw.Basic
import Gen.Acts.S021
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 287/2003 art. 52 (anexo3): i um anexo à declaração anual de informação contabilística e fiscal prevista no artigo 96.º-A do Código do IRC e no artigo 105.º-A do Código do IRS, devendo ser apresentada  -/
theorem StaleCodeRef_634 : citesMissing a1473 "anexo3" "52" a3707 { act := "Lei 2/2014", art := "96-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 287/2003 art. 52 (anexo3): ormação contabilística e fiscal prevista no artigo 96.º-A do Código do IRC e no artigo 105.º-A do Código do IRS, devendo ser apresentada nos prazos aí previstos. 3 - Sempre q -/
theorem StaleCodeRef_635 : citesMissing a1473 "anexo3" "52" a3711 { act := "Lei 82-E/2014", art := "105-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings