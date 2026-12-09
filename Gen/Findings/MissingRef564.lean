import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S564
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 289/1992 art. 1 (decreto): ente diploma é regulado o regime de benefícios fiscais estabelecido no n.º 4 do artigo 49.º-A do Estatuto dos Benefícios Fiscais, na redacção que lhe é dada pelo artigo 14.º -/
theorem MissingRef_9591 : citesMissing a185972 "decreto" "1" a846 { act := "DL 215/1989", art := "49-A", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings