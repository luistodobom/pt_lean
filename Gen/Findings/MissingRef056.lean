import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S056
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 75-B/2020 art. 236 (decreto):  de se verificar. 5 - Até à implementação da plataforma informática prevista no artigo 18.º-A da Lei n.º 45/2011, de 24 de junho, é utilizada pelo GAB e pelas autoridades ju -/
theorem MissingRef_3120 : citesMissing a3855 "decreto" "236" a3635 { act := "Lei 45/2011", art := "18-A", sub := "", ctx := "" } := by decide +kernel

/-- Lei 75-B/2020 art. 236 (decreto): o da plataforma informática referida no número anterior aplica-se o previsto no artigo 18.º-A da Lei n.º 45/2011, de 24 de junho, com as necessárias adaptações. 7 - O IGFEJ, -/
theorem MissingRef_3121 : citesMissing a3855 "decreto" "236" a3635 { act := "Lei 45/2011", art := "18-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings