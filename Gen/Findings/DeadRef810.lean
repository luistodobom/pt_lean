import PtLaw.Basic
import Gen.Acts.S659
import Gen.Acts.S810
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 887/2010 art. 3 (decreto): s de Oeiras 1, extinto pela presente portaria, aplica-se o disposto no n.º 1 do artigo 21.º do Decreto-Lei n.º 557/99, de 17 de Dezembro. 2 - Mantêm-se providos nos corres -/
theorem DeadRef_15545 : citesRevoked a248801 "decreto" "3" a212471 { act := "DL 557/1999", art := "21", sub := "n1", ctx := "" } := by decide +kernel

/-- Portaria 887/2010 art. 4 (decreto): ção sempre que tal se mostrar necessário e sem prejuízo do disposto no n.º 5 do artigo 32.º do Decreto-Lei n.º 557/99, de 17 de Dezembro. -/
theorem DeadRef_15546 : citesRevoked a248801 "decreto" "4" a212471 { act := "DL 557/1999", art := "32", sub := "n5", ctx := "" } := by decide +kernel

end PtLaw.Findings