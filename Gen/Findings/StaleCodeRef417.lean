import PtLaw.Basic
import Gen.Acts.S057
import Gen.Acts.S417
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 380/1982 art. 116 (decreto): regulamento previsto no artigo 90.º, subsistirá em vigor o disposto no n.º 2 do artigo 172.º do Regulamento de Disciplina Militar. -/
theorem StaleCodeRef_6276 : citesMissing a145784 "decreto" "116" a3920 { act := "LO 2/2009", art := "172", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 381/1982 art. 119 (decreto): sendo aplicadas em cada estabelecimento e, nomeadamente, o disposto no n.º 2 do artigo 172.º do Regulamento de Disciplina Militar. -/
theorem StaleCodeRef_6277 : citesMissing a145785 "decreto" "119" a3920 { act := "LO 2/2009", art := "172", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings