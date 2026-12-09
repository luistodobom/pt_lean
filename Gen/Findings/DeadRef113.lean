import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S113
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44309/1962 art. 326 (decreto): os funcionários que tenham imposto o seu pagamento serão punidos nos termos dos artigos 315.º e 316.º do Código Penal. -/
theorem DeadRef_3827 : citesRevoked a85503 "decreto" "326" a1040 { act := "DL 48/1995", art := "315", sub := "", ctx := "" } := by decide +kernel

/-- DL 44329/1962 art. 108 (decreto): , recurso ou incidente, salvo o disposto no n.º 4 do artigo 104.º e no n.º 2 do artigo 107.º 2. O preparo para diligências a efectuar por carta precatória é calculado e efe -/
theorem DeadRef_3835 : citesRevoked a85558 "decreto" "108" a85558 { act := "DL 44329/1962", art := "107", sub := "n2", ctx := "decreto" } := by decide +kernel

end PtLaw.Findings