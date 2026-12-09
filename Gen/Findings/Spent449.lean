import PtLaw.Basic
import Gen.Acts.S449
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 282-B/1984 art. 12 (decreto): 1 - O operador portuário assumirá, nos termos da legislação em vigor, a integral responsabilidade pela operação a seu cargo e pelas perdas e danos provocados às mercadorias durante o período em que estas se encontrem à s -/
theorem Spent_20759 : dateBefore 1 2 1950 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 29/1984 art. 3 (decreto): 1 - O Governo fica ainda autorizado, ao abrigo da alínea i) do n.º 1 do artigo 168.º da Constituição, a isentar o Kreditanstal für Wiederaufbau, de Francoforte do Meno, de todos os impostos e demais encargos a que possa  -/
theorem Spent_20760 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings