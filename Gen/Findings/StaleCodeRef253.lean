import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S253
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 572/1972 art. 102 (decreto): ribunais militares, nos termos, respectivamente, do artigo 364.º e alínea e) do artigo 365.º do Código de Justiça Militar. 2. São também aplicáveis aos agentes de polícia a -/
theorem StaleCodeRef_4473 : citesMissing a109146 "decreto" "102" a3476 { act := "Lei 100/2003", art := "365", sub := "e", ctx := "" } := by decide +kernel

/-- Decreto 572/1972 art. 103 (decreto): to do Tribunal Militar por delito a que corresponda pena superior à referida no artigo 461.º do Código de Justiça Militar será posto à disposição do Comando da Região Milit -/
theorem StaleCodeRef_4474 : citesMissing a109146 "decreto" "103" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings