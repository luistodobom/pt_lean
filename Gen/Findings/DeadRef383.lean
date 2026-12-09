import PtLaw.Basic
import Gen.Acts.S355
import Gen.Acts.S362
import Gen.Acts.S383
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 214/1980 art. 5 (decreto): so ou estágio para o qual foi concedida a bolsa e o documento a que se refere o artigo 3.º do Decreto-Lei n.º 437/78, de 28 de Dezembro; b) Para a segunda prestação, cópi -/
theorem DeadRef_5740 : citesRevoked a136365 "decreto" "5" a129833 { act := "DL 437/1978", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- DN 215/1980 art. 4 (decreto):  ministrar, aprovado pelos serviços competentes e o documento a que se refere o artigo 3.º do Decreto-Lei n.º 437/78, de 28 de Dezembro; b) Para as restantes, um parecer  -/
theorem DeadRef_5741 : citesRevoked a136366 "decreto" "4" a129833 { act := "DL 437/1978", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 441/1980 art. 15 (decreto): rutamento efectuado pela forma prevista na alínea b) do n.º 2, n.º 3 e n.º 4 do artigo 2.º do Decreto-Lei n.º 191-F/79, de 26 de Junho. 3 - O tempo de serviço prestado na -/
theorem DeadRef_5742 : citesRevoked a136407 "decreto" "15" a131564 { act := "DL 191-F/1979", art := "2", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings