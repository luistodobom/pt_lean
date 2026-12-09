import PtLaw.Basic
import Gen.Acts.S272
import Gen.Acts.S869
import Gen.Acts.S911
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 106/2018 art. 1 (decreto): blico abrangido pelas seguintes disposições jurídicas: a) 2.ª parte do n.º 1 do artigo 1.º da Lei Orgânica n.º 6/2015, de 18 de maio, que aprova a lei das infraestruturas -/
theorem DeadRef_16819 : citesRevoked a263391 "decreto" "1" a258235 { act := "LO 6/2015", art := "1", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 112/2018 art. 1 (decreto): unções dos militares e ex-militares que se encontram nas situações previstas no artigo 2.º do Decreto-Lei n.º 173/74, de 26 de abril, e o regime de produção dos seus efei -/
theorem DeadRef_16820 : citesRevoked a263430 "decreto" "1" a112790 { act := "DL 173/1974", art := "2", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings