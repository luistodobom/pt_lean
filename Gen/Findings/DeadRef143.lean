import PtLaw.Basic
import Gen.Acts.S103
import Gen.Acts.S143
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45825/1964 art. único (decreto): A Comissão Inter-Hospitalar de Coimbra, criada pelo artigo 8.º do Decreto-Lei n.º 43853, de 10 de Agosto de 1961, continuará a reger-se pelo d -/
theorem DeadRef_3903 : citesRevoked a90268 "decreto" "único" a83997 { act := "DL 43853/1961", art := "8", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings