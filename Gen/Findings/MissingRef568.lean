import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S568
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Assento 6/1993 art. 24 (decreto): o artigo 24.º, a responsabilidade civil do sacador do cheque, quando conhecia o artigo 2361.º do Código Civil de 1867, donde já resultava que «todo aquele que viola ou ofend -/
theorem MissingRef_9686 : citesMissing a186993 "decreto" "24" a569 { act := "DL 47344/1966", art := "2361", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings