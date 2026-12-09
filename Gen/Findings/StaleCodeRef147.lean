import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S147
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46048/1964 art. 97 (decreto): to do tribunal militar por delito a que corresponda pena superior à referida no artigo 461.º do Código de Justiça Militar será posto à disposição do comando da região milit -/
theorem StaleCodeRef_3909 : citesMissing a91026 "decreto" "97" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings