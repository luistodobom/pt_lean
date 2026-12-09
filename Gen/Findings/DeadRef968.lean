import PtLaw.Basic
import Gen.Acts.S075
import Gen.Acts.S077
import Gen.Acts.S968
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 390/2023 art. 3 (decreto): 024. 2 - Sem prejuízo do disposto no número anterior, as alterações ao n.º 2 do artigo 11.º da Portaria n.º 187/2023, de 3 de julho, produzem efeitos no dia seguinte à pub -/
theorem DeadRef_17295 : citesRevoked a270221 "decreto" "3" a5430 { act := "Portaria 187/2023", art := "11", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 418/2023 art. 2 (decreto): reduções previstas nos números anteriores revogam e substituem as previstas nos artigos 2.º e 3.º da Portaria n.º 138-D/2021, de 30 de junho, para as mesmas autoestradas. -/
theorem DeadRef_17296 : citesRevoked a270307 "decreto" "2" a5295 { act := "Portaria 138-D/2021", art := "3", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings