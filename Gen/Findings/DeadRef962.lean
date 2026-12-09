import PtLaw.Basic
import Gen.Acts.S055
import Gen.Acts.S962
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 31/2023 art. 3 (decreto): ncia dos respetivos atos legislativos. 3 - A revogação da alínea a) do n.º 7 do artigo 6.º-E da Lei n.º 1-A/2020, de 19 de março: a) Determina o início da contagem dos praz -/
theorem DeadRef_17274 : citesRevoked a269630 "decreto" "3" a3833 { act := "Lei 1-A/2020", art := "6-E", sub := "n7/a", ctx := "" } := by decide +kernel

/-- Lei 31/2023 art. 4 (decreto): A revogação das alíneas b) a e) do n.º 7 e do n.º 8 do artigo 6.º-E da Lei n.º 1-A/2020, de 19 de março, produz efeitos 30 dias após a publicação d -/
theorem DeadRef_17275 : citesRevoked a269630 "decreto" "4" a3833 { act := "Lei 1-A/2020", art := "6-E", sub := "n8", ctx := "" } := by decide +kernel

end PtLaw.Findings