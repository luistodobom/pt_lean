import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S453
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 394-B/1984 art. 50 (decreto): r. 3 - Os livros a que se referem os n.os 1 e 2 substituirão os mencionados nos artigos 133.º e 133.º-A do Código da Contribuição Industrial e alínea b) do artigo 8.º do Código do Imp -/
theorem MissingRef_6947 : citesMissing a155215 "decreto" "50" a567 { act := "DL 45103/1963", art := "133-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 394-B/1984 art. 65 (decreto): o anterior substitui o livro de registo de compras modelo n.º 18, mencionado no artigo 133.º-A do Código da Contribuição Industrial. 4 - Os livros referidos no n.º 2 deverão, -/
theorem MissingRef_6948 : citesMissing a155215 "decreto" "65" a567 { act := "DL 45103/1963", art := "133-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings