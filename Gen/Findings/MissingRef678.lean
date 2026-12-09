import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S678
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 41/2001 art. 7 (decreto): ação de objectos roubados seja punível pelo direito dinamarquês, nomeadamente o artigo 191.º-A do Código Penal dinamarquês, relativo à receptação de estupefacientes associada -/
theorem MissingRef_12836 : citesMissing a217727 "decreto" "7" a1040 { act := "DL 48/1995", art := "191-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings