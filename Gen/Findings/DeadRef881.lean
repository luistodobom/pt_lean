import PtLaw.Basic
import Gen.Acts.S639
import Gen.Acts.S863
import Gen.Acts.S881
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 7/2016/M art. 1 (decreto): mbito de aplicação do presente diploma as instalações identificadas no n.º 2 do artigo 2.º do Decreto-Lei n.º 295/98, de 22 de setembro, alterado pelo Decreto-Lei n.º 176 -/
theorem DeadRef_16610 : citesRevoked a259349 "decreto" "1" a207757 { act := "DL 295/1998", art := "2", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 42-A/2016 art. 1 (decreto):  pequena produção (UPP) que utilizam fontes de energia renovável, nos termos do artigo 31.º do Decreto-Lei n.º 153/2014, de 20 de outubro. -/
theorem DeadRef_16611 : citesRevoked a259404 "decreto" "1" a257273 { act := "DL 153/2014", art := "31", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings