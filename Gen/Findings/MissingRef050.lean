import PtLaw.Basic
import Gen.Acts.S010
import Gen.Acts.S017
import Gen.Acts.S050
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 53-A/2006 art. 41 (decreto): m termo, nas áreas beneficiárias do regime fiscal da interioridade, previsto no artigo 39.º-B do Estatuto dos Benefícios Fiscais. 2 - A isenção é estendida aos primeiros cin -/
theorem MissingRef_1561 : citesMissing a3521 "decreto" "41" a846 { act := "DL 215/1989", art := "39-B", sub := "", ctx := "" } := by decide +kernel

/-- Lei 53-A/2006 art. 42 (decreto): esso à pensão por velhice sem que lhes seja aplicável a penalização prevista no artigo 38.º-A do Decreto-Lei n.º 9/99, de 8 de Janeiro. -/
theorem MissingRef_1563 : citesMissing a3521 "decreto" "42" a1228 { act := "DL 9/1999", art := "38-A", sub := "", ctx := "" } := by decide +kernel

/-- Lei 53-A/2006 art. 88 (decreto): à interioridade previstos, respectivamente, no artigo 39.º da presente lei e no artigo 39.º-B do Estatuto dos Benefícios Fiscais são aplicáveis as regras estabelecidas pelo  -/
theorem MissingRef_1568 : citesMissing a3521 "decreto" "88" a846 { act := "DL 215/1989", art := "39-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings