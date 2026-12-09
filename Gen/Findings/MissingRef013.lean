import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S013
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 204/1995 art. 7 (corpo): 1 - Sem prejuízo do disposto no n.º 4 do artigo 21.º-A do Estatuto dos Benefícios Fiscais, aditado pelo presente diploma, o reembolso  -/
theorem MissingRef_386 : citesMissing a1042 "corpo" "7" a846 { act := "DL 215/1989", art := "21-A", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings