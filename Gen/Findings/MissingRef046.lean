import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S046
import Gen.Acts.S047
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 12/2025/M art. 11 (decreto):  tributária, a exercer no âmbito da Região Autónoma da Madeira de acordo com os artigos 140.º e 141.º da Lei n.º 13/91, de 5 de junho, revista pelas Leis n.os 130/99, de 21 de agost -/
theorem MissingRef_2015 : citesMissing a3047 "decreto" "11" a3351 { act := "Lei 13/1991", art := "140", sub := "", ctx := "" } := by decide +kernel

/-- DRR 12/2025/M art. 11 (decreto):  tributária, a exercer no âmbito da Região Autónoma da Madeira de acordo com os artigos 140.º e 141.º da Lei n.º 13/91, de 5 de junho, revista pelas Leis n.os 130/99, de 21 de agost -/
theorem MissingRef_2016 : citesMissing a3047 "decreto" "11" a3351 { act := "Lei 13/1991", art := "141", sub := "", ctx := "" } := by decide +kernel

/-- Despacho 12678/2023 art. 1 (decreto): tenção (ULDM) e unidades de dia e de promoção da autonomia (UDPA), previstas no artigo 12.º do Decreto-Lei n.º 101/2006, de 6 de junho, alterado pelo Decreto-Lei n.º 136/2 -/
theorem MissingRef_2019 : citesMissing a3112 "decreto" "1" a1645 { act := "DL 101/2006", art := "12", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings