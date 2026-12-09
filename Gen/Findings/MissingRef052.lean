import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S052
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 113/2009 art. 2 (corpo): , e), f) e g) do n.º 1 do artigo 21.º, verificados os pressupostos previstos no artigo 21.º-A do mesmo diploma. 9 - A negligência é punível. 10 - A instrução dos processos d -/
theorem MissingRef_2384 : citesMissing a3598 "corpo" "2" a1040 { act := "DL 48/1995", art := "21-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings