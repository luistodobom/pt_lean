import PtLaw.Basic
import Gen.Acts.S015
import Gen.Acts.S737
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 36/2006/M art. 3 (decreto): Regional com a tutela dos transportes terrestres. 2 - O regulamento previsto no artigo 182.º do Código da Estrada é aprovado por portaria conjunta dos membros do Governo Re -/
theorem MissingRef_14176 : citesMissing a235226 "decreto" "3" a1159 { act := "DL 2/1998", art := "182", sub := "", ctx := "" } := by decide +kernel

/-- DLR 36/2006/M art. 5 (decreto): o até que entre em vigor a portaria prevista no artigo 3.º, que regulamentará o artigo 182.º do Código da Estrada. -/
theorem MissingRef_14177 : citesMissing a235226 "decreto" "5" a1159 { act := "DL 2/1998", art := "182", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings