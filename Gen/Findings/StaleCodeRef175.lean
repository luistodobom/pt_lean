import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S175
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 22396/1966 art. 29 (decreto): ntudo, ser instaurado auto de corpo de delito pelo crime previsto e punido pelo artigo 218.º do Código de Justiça Militar, se de tal utilização tiver resultado um consumo d -/
theorem StaleCodeRef_3975 : citesMissing a95530 "decreto" "29" a3476 { act := "Lei 100/2003", art := "218", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings