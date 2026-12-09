import PtLaw.Basic
import Gen.Acts.S621
import Gen.Acts.S739
import Gen.Acts.S749
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 57/2007 art. 11 (decreto): 5/93, de 24 de Maio; b) O Decreto-Lei n.º 234/99, de 25 de Junho; c) O n.º 1 do artigo 5.º do Decreto-Lei n.º 154/97, de 20 de Junho; d) O n.º 2 do artigo 10.º do Decreto -/
theorem DeadRef_14405 : citesRevoked a237829 "decreto" "11" a202929 { act := "DL 154/1997", art := "5", sub := "n1", ctx := "" } := by decide +kernel

/-- Portaria 504/2007 art. 5 (decreto): m dos serviços periféricos externos mencionados nas alíneas a) e b) do n.º 1 do artigo 15.º do Decreto-Lei n.º 204/2006, de 27 de Outubro. -/
theorem DeadRef_14406 : citesRevoked a237855 "decreto" "5" a235842 { act := "DL 204/2006", art := "15", sub := "n1/a", ctx := "" } := by decide +kernel

/-- Portaria 504/2007 art. 5 (decreto): m dos serviços periféricos externos mencionados nas alíneas a) e b) do n.º 1 do artigo 15.º do Decreto-Lei n.º 204/2006, de 27 de Outubro. -/
theorem DeadRef_14407 : citesRevoked a237855 "decreto" "5" a235842 { act := "DL 204/2006", art := "15", sub := "n1/b", ctx := "" } := by decide +kernel

end PtLaw.Findings