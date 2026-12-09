import PtLaw.Basic
import Gen.Acts.S017
import Gen.Acts.S672
import Gen.Acts.S783
import Gen.Acts.S844
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 21/2013 art. 2 (decreto): A presente portaria é aplicável a todos os concursos realizados ao abrigo do artigo 11.º da Portaria n.º 744/2009, de 13 de julho. O Secretário de Estado da Agricultura -/
theorem DeadRef_16133 : citesRevoked a253960 "decreto" "2" a245168 { act := "Portaria 744/2009", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 25/2013 art. 1 (decreto): utos do Petróleo, E.P.E. ("EGREP"), nos termos e para os efeitos do disposto no artigo 10.º do Decreto-Lei n.º 10/2001, de 23 de janeiro, alterado pelo Decreto-Lei n.º 339 -/
theorem DeadRef_16134 : citesRevoked a253987 "decreto" "1" a216344 { act := "DL 10/2001", art := "10", sub := "", ctx := "" } := by decide +kernel

/-- DL 18/2013 art. 14 (decreto): o regulamentado antes de 31 de dezembro de 2010, não é aplicável o disposto nos artigos 245.º, 246.º e 246.º-A do Código dos Valores Mobiliários durante o período correspondente ao prazo rem -/
theorem DeadRef_16135 : citesRevoked a254084 "decreto" "14" a1265 { act := "DL 486/1999", art := "245", sub := "", ctx := "" } := by decide +kernel

/-- DL 18/2013 art. 14 (decreto): o regulamentado antes de 31 de dezembro de 2010, não é aplicável o disposto nos artigos 245.º, 246.º e 246.º-A do Código dos Valores Mobiliários durante o período correspondente ao prazo rem -/
theorem DeadRef_16136 : citesRevoked a254084 "decreto" "14" a1265 { act := "DL 486/1999", art := "246", sub := "", ctx := "" } := by decide +kernel

/-- DL 18/2013 art. 14 (decreto): o regulamentado antes de 31 de dezembro de 2010, não é aplicável o disposto nos artigos 245.º, 246.º e 246.º-A do Código dos Valores Mobiliários durante o período correspondente ao prazo rem -/
theorem DeadRef_16137 : citesRevoked a254084 "decreto" "14" a1265 { act := "DL 486/1999", art := "246-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings