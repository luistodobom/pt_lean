import PtLaw.Basic
import Gen.Acts.S000
import Gen.Acts.S726
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 14/2005/M art. 16 (decreto): É eliminado o artigo 36.º-C do Decreto Legislativo Regional n.º 24/89/M, de 7 de Setembro, com as alteraçõe -/
theorem MissingRef_13934 : citesMissing a231504 "decreto" "16" a258 { act := "DLR 24/1989/M", art := "36-C", sub := "", ctx := "" } := by decide +kernel

/-- DLR 14/2005/M art. 23 (decreto): O artigo 36.º-J do Decreto Legislativo Regional n.º 24/89/M, de 7 de Setembro, com as alteraçõe -/
theorem MissingRef_13935 : citesMissing a231504 "decreto" "23" a258 { act := "DLR 24/1989/M", art := "36-J", sub := "", ctx := "" } := by decide +kernel

/-- DLR 14/2005/M art. 25 (decreto): O artigo 36.º-K do Decreto Legislativo Regional n.º 24/89/M, de 7 de Setembro, com as alteraçõe -/
theorem MissingRef_13936 : citesMissing a231504 "decreto" "25" a258 { act := "DLR 24/1989/M", art := "36-K", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings