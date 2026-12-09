import PtLaw.Basic
import Gen.Acts.S009
import Gen.Acts.S915
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 49/2019 art. 3 (decreto): e revoga o § 3.º do artigo 63.º do Código Penal e adita um segundo parágrafo ao artigo 638.º do Código de Processo Penal; j) O Decreto-Lei n.º 142/81, de 3 de junho, que es -/
theorem MissingRef_16853 : citesMissing a263949 "decreto" "3" a801 { act := "DL 78/1987", art := "638", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings