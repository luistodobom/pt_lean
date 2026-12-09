import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S172
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47284/1966 art. 4 (decreto): a está sujeito à jurisdição dos tribunais militares, nos termos da alínea e) do artigo 365.º do Código de Justiça Militar, goza de garantia administrativa, nos termos previ -/
theorem StaleCodeRef_3967 : citesMissing a95087 "decreto" "4" a3476 { act := "Lei 100/2003", art := "365", sub := "e", ctx := "" } := by decide +kernel

end PtLaw.Findings