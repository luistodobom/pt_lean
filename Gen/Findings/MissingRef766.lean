import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S766
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 27/2008/M art. 9 (anexo): -se reportadas à secretaria regional da tutela. 5 - A referência legal feita no artigo 56.º-D, n.º 6, alínea g), do Estatuto dos Benefícios Fiscais, aprovado pelo Decreto-Lei n.º 215/89, de 1 -/
theorem MissingRef_14771 : citesMissing a241532 "anexo" "9" a846 { act := "DL 215/1989", art := "56-D", sub := "n6/g", ctx := "" } := by decide +kernel

end PtLaw.Findings