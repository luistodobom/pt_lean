import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S141
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45737/1964 art. 59 (decreto): to do Tribunal Militar por delito a que corresponda pena superior à referida no artigo 461.º do Código de Justiça Militar será posto à disposição do Comando Territorial Ind -/
theorem StaleCodeRef_3891 : citesMissing a90031 "decreto" "59" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings