import PtLaw.Basic
import Gen.Acts.S138
import Gen.Acts.S153
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 21283/1965 art. único (decreto): Obras Públicas e Transportes deve ser ouvida nos casos indicados no n.º 27.º do artigo 1.º e na alínea b) do artigo 45.º do Decreto n.º 45575, de 26 de Fevereiro de 1964. -/
theorem DeadRef_3917 : citesRevoked a91981 "decreto" "único" a89539 { act := "Decreto 45575/1964", art := "1", sub := "n27", ctx := "" } := by decide +kernel

/-- Portaria 21283/1965 art. único (decreto): deve ser ouvida nos casos indicados no n.º 27.º do artigo 1.º e na alínea b) do artigo 45.º do Decreto n.º 45575, de 26 de Fevereiro de 1964. VI) Poderão ser feitas conces -/
theorem DeadRef_3918 : citesRevoked a91981 "decreto" "único" a89539 { act := "Decreto 45575/1964", art := "45", sub := "b", ctx := "" } := by decide +kernel

end PtLaw.Findings