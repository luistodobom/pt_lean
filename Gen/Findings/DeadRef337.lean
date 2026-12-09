import PtLaw.Basic
import Gen.Acts.S213
import Gen.Acts.S337
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 75/1977 art. único (decreto): egoria de terceiro-oficial sem a habilitação exigida pela alínea a) do n.º 1 do artigo 27.º do Decreto-Lei n.º 49410, de 24 de Novembro de 1969, não poderão ascender a cat -/
theorem DeadRef_5164 : citesRevoked a125535 "decreto" "único" a101887 { act := "DL 49410/1969", art := "27", sub := "n1/a", ctx := "" } := by decide +kernel

end PtLaw.Findings