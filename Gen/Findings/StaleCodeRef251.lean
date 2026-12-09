import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S251
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 464/1972 art. 80 (decreto): ou tenham completado o tempo necessário para constituir deserção, nos termos do artigo 163.º do Código de Justiça Militar, enquanto se não apresentem ou sejam capturados; b -/
theorem StaleCodeRef_4452 : citesMissing a108786 "decreto" "80" a3476 { act := "Lei 100/2003", art := "163", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings