import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S774
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 42/2008/M art. 26 (decreto): iro. 4 - Os benefícios fiscais previstos no n.º 1 obedecem aos pressupostos dos artigos 11.º-A e 12.º do Estatuto dos Benefícios Fiscais. 5 - Em caso de suspensão ou cancelamento do -/
theorem MissingRef_14996 : citesMissing a243428 "decreto" "26" a846 { act := "DL 215/1989", art := "11-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings