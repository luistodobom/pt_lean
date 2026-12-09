import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S847
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 29/2013 art. 45 (decreto): O acordo de mediação celebrado em processo remetido para mediação nos termos do artigo 279.º-A do Código de Processo Civil é homologado nos termos previstos no artigo 14.º -/
theorem MissingRef_16169 : citesMissing a254568 "decreto" "45" a3679 { act := "Lei 41/2013", art := "279-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings