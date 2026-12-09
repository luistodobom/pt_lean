import PtLaw.Basic
import Gen.Acts.S830
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 46/2012 art. 3 (decreto): A utilização nas receitas manuais dos novos modelos de vinhetas aprovados nos termos do disposto no artigo 7.º-B da Portaria n.º 198/2011, de 18 de maio, na redação dada pelo presente diploma, será efetuada a partir da d -/
theorem Spent_22051 : dateBefore 7 2 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 51/2012 art. 8 (decreto): 1 - A administração marítima nacional é responsável por desenvolver e gerir um sistema de gestão para a qualidade das actividades operacionais relacionadas com o Estado de bandeira. 2 - O sistema de gestão referido no nú -/
theorem Spent_22052 : dateBefore 17 6 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 51/2012 art. 9 (decreto): 1 - Compete ao membro do Governo responsável pela área do mar solicitar ao Secretário-Geral da OMI, até 1 de Janeiro de 2016, a realização de uma auditoria da OMI, cujo âmbito abranja as actividades previstas no presente -/
theorem Spent_22053 : dateBefore 1 1 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings