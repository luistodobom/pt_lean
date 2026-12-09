import PtLaw.Basic
import Gen.Acts.S000
import Gen.Acts.S861
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 10/2014/M art. 2 (decreto): É eliminado o n.º 4 do artigo 26.º-C do Decreto Legislativo Regional n.º 24/89/M, de 7 de setembro, com as alteraçõe -/
theorem MissingRef_16435 : citesMissing a256988 "decreto" "2" a258 { act := "DLR 24/1989/M", art := "26-C", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings