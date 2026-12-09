import PtLaw.Basic
import Gen.Acts.S084
import Gen.Acts.S100
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 18510/1961 art. 2 (decreto): A concessão dos fardamentos será feita de acordo com o § 2.º do artigo 7.º do Decreto-Lei n.º 43705, de 22 de Maio de 1961. -/
theorem DeadRef_3787 : citesRevoked a83592 "decreto" "2" a83518 { act := "DL 43705/1961", art := "7", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 18520/1961 art. 15 (decreto): As declarações serão preenchidas com rigorosa observância do disposto no artigo 2.º do Decreto-Lei n.º 42947, de 27 de Abril de 1960, e devem ser encerradas em sob -/
theorem DeadRef_3788 : citesRevoked a83617 "decreto" "15" a80997 { act := "DL 42947/1960", art := "2", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings