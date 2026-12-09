import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S380
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 177/1980 art. 12 (decreto): em que sejam arguidos militares com os postos ou funções designados no n.º 3 do artigo 240.º do Código de Justiça Militar e que tenham de ser julgados perante os tribunais  -/
theorem StaleCodeRef_5714 : citesMissing a135772 "decreto" "12" a3476 { act := "Lei 100/2003", art := "240", sub := "n3", ctx := "" } := by decide +kernel

end PtLaw.Findings