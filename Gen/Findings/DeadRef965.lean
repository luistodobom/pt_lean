import PtLaw.Basic
import Gen.Acts.S919
import Gen.Acts.S965
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 54/2023 art. 31 (decreto): er de sigilo a que se refere o número anterior é punida nos termos previstos no artigo 51.º da Lei n.º 58/2019, de 8 de agosto. -/
theorem DeadRef_17286 : citesRevoked a269921 "decreto" "31" a264426 { act := "Lei 58/2019", art := "51", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings