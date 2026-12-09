import PtLaw.Basic
import Gen.Acts.S043
import Gen.Acts.S076
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 167-B/2022 art. 5 (decreto): uir por gestor público não pode ultrapassar o previsto na alínea b) do n.º 1 do artigo 30.º do referido EGP. 5 - O montante total da soma dos prémios anuais de gestão a at -/
theorem MissingRef_3702 : citesMissing a5364 "decreto" "5" a2875 { act := "DR 1/2014", art := "30", sub := "n1/b", ctx := "" } := by decide +kernel

end PtLaw.Findings