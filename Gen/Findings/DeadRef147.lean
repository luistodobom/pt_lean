import PtLaw.Basic
import Gen.Acts.S092
import Gen.Acts.S147
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46031/1964 art. 1 (decreto): uárias serão calculadas de modo que, além de cobrirem os encargos enumerados no artigo 122.º do Decreto-Lei n.º 43335, de 19 de Novembro de 1960: a) Suportem os complemento -/
theorem DeadRef_3908 : citesRevoked a90943 "decreto" "1" a82223 { act := "DL 43335/1960", art := "122", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings