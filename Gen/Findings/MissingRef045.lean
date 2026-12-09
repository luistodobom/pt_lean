import PtLaw.Basic
import Gen.Acts.S045
import Gen.Acts.S047
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 7/2018/M art. 12 (anexo):  tributária, a exercer no âmbito da Região Autónoma da Madeira de acordo com os artigos 140.º e 141.º da Lei n.º 13/91, de 5 de junho, revista pelas Leis n.os 130/99, de 21 de agost -/
theorem MissingRef_1996 : citesMissing a2970 "anexo" "12" a3351 { act := "Lei 13/1991", art := "140", sub := "", ctx := "" } := by decide +kernel

/-- DRR 7/2018/M art. 12 (anexo):  tributária, a exercer no âmbito da Região Autónoma da Madeira de acordo com os artigos 140.º e 141.º da Lei n.º 13/91, de 5 de junho, revista pelas Leis n.os 130/99, de 21 de agost -/
theorem MissingRef_1997 : citesMissing a2970 "anexo" "12" a3351 { act := "Lei 13/1991", art := "141", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings