import PtLaw.Basic
import Gen.Acts.S868
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 104/2015 art. 3 (decreto): 1 - No âmbito do estudo previsto na presente portaria, não se aplica, entre abril e novembro de 2015, o disposto no artigo 7.º da Portaria n.º 1102-F/2000, de 22 de novembro, alterado pela Portaria n.º 244/2005, de 8 de  -/
theorem Spent_22204 : dateBefore 27 3 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 109/2015 art. 21 (decreto): Até à entrada em vigor no Catálogo Nacional de Qualificações da formação exigida para o acesso ao exame para a obtenção de título profissional de perito-classificador-avaliador, podem candidatar-se a exame as pessoas sin -/
theorem Spent_22205 : dateBefore 16 4 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings