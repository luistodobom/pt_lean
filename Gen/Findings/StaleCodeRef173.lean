import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S173
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47360/1966 art. 111 (decreto): ribunais militares, nos termos, respectivamente, do artigo 364.º e alínea e) do artigo 365.º do Código de Justiça Militar. § 1.º São também aplicáveis aos agentes de políci -/
theorem StaleCodeRef_3968 : citesMissing a95362 "decreto" "111" a3476 { act := "Lei 100/2003", art := "365", sub := "e", ctx := "" } := by decide +kernel

/-- Decreto 47360/1966 art. 112 (decreto): to do tribunal militar por delito a que corresponda pena superior à referida no artigo 461.º do Código de Justiça Militar será posto à disposição do comando da região milit -/
theorem StaleCodeRef_3969 : citesMissing a95362 "decreto" "112" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings