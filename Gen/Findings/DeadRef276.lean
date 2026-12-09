import PtLaw.Basic
import Gen.Acts.S014
import Gen.Acts.S203
import Gen.Acts.S276
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 407/1974 art. 2 (decreto): anescente, no valor de 9465000$00, foi adiantado ao adjudicatário nos termos do artigo 188.º do Decreto-Lei n.º 48871, de 19 de Fevereiro de 1969. 2. A importância fixada p -/
theorem DeadRef_4667 : citesRevoked a113538 "decreto" "2" a100252 { act := "DL 48871/1969", art := "188", sub := "", ctx := "" } := by decide +kernel

/-- DL 410/1974 art. 1 (decreto):  mensal legalmente fixado para o cargo de Ministro das normas a que se refere o artigo 3.º 2. O disposto no número anterior refere-se à soma dos quantitativos resultantes -/
theorem DeadRef_4668 : citesRevoked a113584 "decreto" "1" a113584 { act := "DL 410/1974", art := "3", sub := "", ctx := "decreto" } := by decide +kernel

/-- DL 412/1974 art. 3 (decreto): rriéis graduados nos termos do número anterior aplica-se o disposto no n.º 3 do artigo 2.º 3. A transição referida no n.º 1 deste artigo processa-se mediante publicação n -/
theorem DeadRef_4669 : citesRevoked a113595 "decreto" "3" a113595 { act := "DL 412/1974", art := "2", sub := "n3", ctx := "decreto" } := by decide +kernel

/-- DL 419/1974 art. 3 (decreto): 1. Sem prejuízo do disposto no n.º 1 do artigo 25.º do Código do Registo Civil, em cada conservatória do registo civil serão organi -/
theorem DeadRef_4671 : citesRevoked a113622 "decreto" "3" a1045 { act := "DL 131/1995", art := "25", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings