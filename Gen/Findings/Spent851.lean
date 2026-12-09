import PtLaw.Basic
import Gen.Acts.S851
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 255/2013 art. 3 (decreto): 1 - Mantém-se em vigor o modelo aprovado pela Portaria n.º 988/2009, de 7 de setembro, para períodos de tributação até setembro de 2013. 2 - Os modelos aprovados pela presente portaria devem ser utilizados para períodos  -/
theorem Spent_22124 : dateBefore 1 10 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 264/2013 art. 2 (decreto): 1 - Os Boletins Sanitários de Cães e Gatos, emitidos ao abrigo do Programa Nacional de Luta e Vigilância Epidemiológica da Raiva Animal e Outras Zoonoses (PNLVERAZ), aprovado pela Portaria n.º 81/2002, de 24 de janeiro,  -/
theorem Spent_22125 : dateBefore 18 5 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 271/2013 art. 40 (decreto): 1 - A presente Portaria é aplicável ao Programa Anual de 2011 e dos anos seguintes, com as necessárias adaptações, salvaguardando os interesses nacionais e em respeito pelos princípios comunitários na matéria em apreço.  -/
theorem Spent_22126 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 268/2013 art. 40 (decreto): 1 - A presente Portaria é aplicável às candidaturas admitidas a partir do Programa Anual de 2011 e dos anos seguintes, com as necessárias adaptações, salvaguardando os interesses nacionais e em respeito pelos princípios  -/
theorem Spent_22127 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 269/2013 art. 40 (decreto): 1 - A presente Portaria é aplicável às candidaturas admitidas a partir do Programa Anual de 2011 e dos anos seguintes, com as necessárias adaptações, salvaguardando os interesses nacionais e em respeito pelos princípios  -/
theorem Spent_22128 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 270/2013 art. 40 (decreto): 1 - A presente portaria é aplicável ao Programa Anual de 2011 e dos anos seguintes, com as necessárias adaptações, salvaguardando os interesses nacionais e em respeito pelos princípios comunitários na matéria em apreço.  -/
theorem Spent_22129 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings