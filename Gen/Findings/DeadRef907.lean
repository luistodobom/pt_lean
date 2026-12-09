import PtLaw.Basic
import Gen.Acts.S429
import Gen.Acts.S864
import Gen.Acts.S907
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 201/2018 art. 2 (decreto): ntidades promotoras de estágios da 1.ª fase da 6.ª edição do PEPAL, previsto no artigo 2.º da Portaria n.º 254/2014, de 9 de dezembro, inicia-se no prazo de 5 dias da ent -/
theorem DeadRef_16805 : citesRevoked a262855 "decreto" "2" a257585 { act := "Portaria 254/2014", art := "2", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 216/2018 art. 1 (decreto): e dela faz parte integrante. 2 - É ainda aprovado, em obediência ao disposto no artigo 92.º do Decreto-Lei n.º 204/83, de 20 de maio, o modelo de cartão de livre-trânsito, -/
theorem DeadRef_16806 : citesRevoked a262905 "decreto" "1" a149006 { act := "DL 204/1983", art := "92", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings