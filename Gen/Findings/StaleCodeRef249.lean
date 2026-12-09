import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S249
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 368/1972 art. 94 (decreto): a está sujeito à jurisdição dos tribunais militares, nos termos da alínea e) do artigo 365.º do Código de Justiça Militar, goza de garantia administrativa, nos termos previ -/
theorem StaleCodeRef_4440 : citesMissing a108429 "decreto" "94" a3476 { act := "Lei 100/2003", art := "365", sub := "e", ctx := "" } := by decide +kernel

/-- DL 368/1972 art. 94 (decreto): tribunais militares por infracção a que corresponda pena superior à referida no artigo 461.º do Código de Justiça Militar será posto à disposição do comandante da região mi -/
theorem StaleCodeRef_4441 : citesMissing a108429 "decreto" "94" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

/-- DL 368/1972 art. 94 (decreto): o das suas funções, quando à infracção corresponder pena superior à referida no artigo 461.º do Código de Justiça Militar. 10. A perda de vencimentos será totalmente repara -/
theorem StaleCodeRef_4442 : citesMissing a108429 "decreto" "94" a3476 { act := "Lei 100/2003", art := "461", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings